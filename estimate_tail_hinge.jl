"""
This code estimates the location of the tail hinge point from tail data for the article
"Tuning for feather loss: wing–tail kinematic adjustments of a moulting red-tailed hawk during perching flight".

Input:
Download dataset from https://doi.org/10.6084/m9.figshare.30370573
(modify the path to where you save this script).

Output:
- Coordinates of tail hinge point.
- Animated graph with trajectories of tracked points.
"""

using CSV, DataFrames, LinearAlgebra, Statistics, Optim, Random, GLMakie, GeometryBasics, Printf
using Colors: RGBA


#Type case for which to estimate the tail hinge coordinates
feathering = "full"
flight = "4"
save_file = false       #set to 'true' to save .csv file (these files are already provided in the above link)

#Measures taken on the hawk
d_left = 0.219
d_right = 0.219
d_mid = 0.225
d_beak = 0.221

frame_start = 1


# -------------------------
# PART 1 - Hinge estimation
# -------------------------

#Define helper functions
function plane_basis(p1, p2, p3)
    origin = (p1 + p2 + p3) / 3
    v1 = p2 - p1
    v2 = p3 - p1
    normal = normalize(cross(v1, v2))
    e1 = normalize(v1)
    e2 = normalize(cross(normal, e1))

    return origin, e1, e2
end

marker_is_moving(prev, curr; tol=1e-8) = maximum(abs.(prev - curr)) > tol

#Load data
in_file = "../data/data-computed/markersCoords/$(feathering)/markersCoords_flight$(flight).csv"
df = CSV.read(in_file, DataFrame)
n = nrow(df)

beak_pts   = [[df[i,1], df[i,2], df[i,3]]    for i in 1:n]
left_pts   = [[df[i,4], df[i,5], df[i,6]]    for i in 1:n]
right_pts  = [[df[i,7], df[i,8], df[i,9]]    for i in 1:n]
mid_pts    = [[df[i,10], df[i,11], df[i,12]] for i in 1:n]
wristl_pts = [[df[i,13], df[i,14], df[i,15]] for i in 1:n]
wristr_pts = [[df[i,16], df[i,17], df[i,18]] for i in 1:n]

#Define function to estimate hinge coordinates
function hinge_estimation(beak_pts, left_pts, right_pts, mid_pts; d_left, d_right, d_mid, d_beak)
    
    n = length(beak_pts)
    hinge_positions = zeros(n,3)
    hinge_positions .= NaN

    moving_flags = Dict(:left=>falses(n), :right=>falses(n), :mid=>falses(n))
    
    #provide sigma values for each factor included in the objective function
    global σ_body  = 0.002         #body length (hinge-beak)
    global σ_tail  = 0.005         #tail feathers length (hinge-tail markers)
    global σ_plane = 0.008         #tail points coplanarity (3 tail markers)
    global σ_time  = 0.003         #hinge position continuity
    global σ_accel = 0.006         #hinge acceleration continuity

    #define objective/cost function
    function hinge_objective(h, markers, beak, d_beak, origin, normal, h_prev, h_prevprev, σ_time_eff, σ_accel_eff)

        cost = 0.0

        #1. BODY constraint (hinge anchored to body)
        body_err = norm(h - beak) - d_beak      #physical error [m]
        body_res = body_err / σ_body            #dimensionless
        cost += body_res^2

        #2. TAIL DISTANCE constraints
        for (p, d) in markers
            tail_err = norm(h - p) - d
            tail_res = tail_err / σ_tail
            cost += tail_res^2
        end

        #3. PLANE constraint (all tail markers coplanar)
        if !isnothing(normal)
            plane_err = dot(h - origin, normal)
            plane_res = plane_err / σ_plane
            cost += plane_res^2
        end

        #4. VELOCITY constraint (position continuity)
        if !isnothing(h_prev)
            time_err = norm(h - h_prev)
            time_res = time_err / σ_time_eff
            cost += time_res^2
        end

        #5. ACCELERATION constraint (acceleration smoothness)
        if !isnothing(h_prev) && !isnothing(h_prevprev)
            v_prev = h_prev - h_prevprev
            accel_err = norm((h - h_prev) - v_prev)
            accel_res = accel_err / σ_accel_eff
            cost += accel_res^2
        end

        return cost

    end

    #define optimization routine that minimizes the objective function
    for i in frame_start:n
        left = left_pts[i]
        right = right_pts[i]
        mid = mid_pts[i]
        beak = beak_pts[i]

        #determine number of tail markers 'moving' (being tracked)
        moving = Dict(
            :left => i==1 ? true : marker_is_moving(left_pts[i-1], left),
            :right => i==1 ? true : marker_is_moving(right_pts[i-1], right),
            :mid => i==1 ? true : marker_is_moving(mid_pts[i-1], mid)
        )
        moving_flags[:left][i] = moving[:left]
        moving_flags[:right][i] = moving[:right]
        moving_flags[:mid][i] = moving[:mid]

        get_marker(sym) = sym==:left ? (left, d_left) :
                          sym==:right ? (right, d_right) :
                                         (mid, d_mid)
        reliable = filter(k -> moving[k], keys(moving))
        markers = [get_marker(sym) for sym in reliable]
        n_markers = length(markers)

        if isempty(markers)
            hinge_positions[i,:] .= i==1 ? (left + right + mid)/3 : hinge_positions[i-1,:]
            continue
        end

        if n_markers >= 3
            p1,_ = markers[1]; p2,_ = markers[2]; p3,_ = markers[3]
            origin, e1, e2 = plane_basis(p1, p2, p3)
            normal = normalize(cross(e1, e2))
        else
            origin = i==1 ? (left + right + mid)/3 : hinge_positions[i-1,:]
            normal = nothing
        end

        #define initial hinge point (at selected 'starting frame')
        is_first = (i == frame_start)

        h0 = if is_first
            (left + right + mid) / 3
        else
            hinge_positions[i-1, :]
        end

        h_prev = i > frame_start ? hinge_positions[i-1, :] : nothing
        h_prevprev = i > frame_start + 1 ? hinge_positions[i-2, :] : nothing

        #scale regularization with data quality: increase sigma when data is weak (less markers tracked)
        if n_markers == 3
            σ_time_eff  = σ_time
            σ_accel_eff = σ_accel
        else
            σ_time_eff  = σ_time / 2
            σ_accel_eff = σ_accel / 20
        end

        res = optimize(h -> hinge_objective(h, markers, beak, d_beak, origin, normal, h_prev, h_prevprev, σ_time_eff, σ_accel_eff), h0, BFGS())
        hinge_positions[i,:] .= Optim.minimizer(res)
    end

    return hinge_positions, moving_flags

end

#Run optimization routine
hinge_positions, moving_flags = hinge_estimation(beak_pts, left_pts, right_pts, mid_pts; d_left, d_right, d_mid, d_beak)

hinge_df = DataFrame(
    x = hinge_positions[frame_start:end,1],
    y = hinge_positions[frame_start:end,2],
    z = hinge_positions[frame_start:end,3],
    frame = frame_start:n
)

#Save results
out_file = "../data/data-computed/hingeCoords/real/$(feathering)/hingeCoords_flight"*flight*".csv"       #can change 'real' with 'randomXX'

if save_file == true
    CSV.write(out_file, hinge_df)
end

println("Hinge estimation completed.")


# -------------------------
# PART 2 - Animated graph
# -------------------------

beak_plot  = [Point3f(v...) for v in beak_pts]
left_plot  = [Point3f(v...) for v in left_pts]
right_plot = [Point3f(v...) for v in right_pts]
mid_plot   = [Point3f(v...) for v in mid_pts]
wristl_plot   = [Point3f(v...) for v in wristl_pts]
wristr_plot   = [Point3f(v...) for v in wristr_pts]
hinge_plot = [isnan(v[1]) ? Point3f(NaN,NaN,NaN) : Point3f(v...) for v in eachrow(hinge_positions)]

frame_obs = Observable(1)
traj_obs = lift(frame_obs) do f
    hinge_plot[1:f]
end

#Create figure with explicit GridLayout
fig_3d = Figure(resolution = (1800, 1500), layout = GridLayout(rows=7, columns=8))

#--- Subplots settings ---
    #XY view (looking along +Z)
    ax_xy = Axis3(fig_3d[1:2, 1:6];
        xlabel = "X [m]", ylabel = "Y [m]", zlabel = "Z [m]",
        aspect = :data)

    ax_xy.zticksvisible = false
    ax_xy.zticklabelsvisible = false
    ax_xy.zlabelvisible = false

    ax_xy.azimuth[] = -π/2
    ax_xy.elevation[] = π/2

    Label(fig_3d[1:2, 1:6], "Top view";
        tellwidth=false, tellheight=false,
        halign=:left, valign=:bottom, fontsize=20)

    #XZ view (looking along +Y)
    ax_xz = Axis3(fig_3d[4:6, 1:6];
        xlabel = "X [m]", ylabel = "Y [m]", zlabel = "Z [m]",
        aspect = :data)

    ax_xz.yticksvisible = false
    ax_xz.yticklabelsvisible = false
    ax_xz.ylabelvisible = false

    ax_xz.azimuth[] = -π/2
    ax_xz.elevation[] = 0

    Label(fig_3d[4:6, 1:6], "Side view";
        tellwidth=false, tellheight=false,
        halign=:left, valign=:bottom, fontsize=20)

    #YZ view (looking along +X)
    ax_yz = Axis3(fig_3d[4:6, 6:7];
        xlabel = "X [m]", ylabel = "Y [m]", zlabel = "Z [m]",
        aspect = :data)

    ax_yz.xticksvisible = false
    ax_yz.xticklabelsvisible = false
    ax_yz.xlabelvisible = false

    ax_yz.azimuth[] = 0
    ax_yz.elevation[] = 0

    Label(fig_3d[4:6, 6:7], "Front view";
        tellwidth=false, tellheight=false,
        halign=:left, valign=:bottom, fontsize=20)

    #axes dimensions
    for ax in (ax_xy, ax_xz, ax_yz)
        limits!(ax, -3, 0, -0.5, 0.5, 1.0, 2.5)
        ax.xticks = -3:0.5:0
        ax.yticks = -0.5:0.5:0.5
        ax.zticks = 1:0.5:2.5
        ax.xgridvisible = false
        ax.ygridvisible = false
        ax.zgridvisible = false
    end  

#Create a dedicated cell for the legend
ax_legend_cell = fig_3d[1:2, 7]

#Define function to generate individual view plots
function plot_frame!(ax)
    
    #add transparency (fading occluded markers)
    alpha_for_marker(sym, i) = moving_flags[sym][i] ? 1.0 : 0.25

    # --- Scatter markers ---
    scatter!(ax, lift(frame_obs) do i
        [beak_plot[i]]
    end; color=RGBA(0,0,0, 1.0), marker = :rtriangle, markersize=14, label="Beak")

    scatter!(ax, lift(frame_obs) do i
        [wristl_plot[i]]
    end; color=RGBA(0.31,0.47,0.71, 1.0), marker = :rect, markersize=14, label="Left Wrist")

    scatter!(ax, lift(frame_obs) do i
        [wristr_plot[i]]
    end; color=RGBA(0.31,0.47,0.71, 1.0), marker = :rect, markersize=14, label="Right Wrist")

    scatter!(ax, lift(frame_obs) do i
        [left_plot[i]]
    end; color=lift(frame_obs) do i RGBA(0.71,0.47,0.47, alpha_for_marker(:left,i)) end, markersize=14, label="Left R6")

    scatter!(ax, lift(frame_obs) do i
        [right_plot[i]]
    end; color=lift(frame_obs) do i RGBA(0.71,0.47,0.47, alpha_for_marker(:right,i)) end, markersize=14, label="Right R6")

    scatter!(ax, lift(frame_obs) do i
        [mid_plot[i]]
    end; color=lift(frame_obs) do i RGBA(0.71,0.47,0.47, alpha_for_marker(:mid,i)) end, marker = :diamond, markersize=14, label="Mid Tail")

    scatter!(ax, lift(frame_obs) do i
        [hinge_plot[i]]
    end; color=RGBA(0.8,0.8,0.8, 1.0), marker = :star8, markersize=14, label="Hinge")

    # --- Connecting lines  ---
    lines!(ax, lift(frame_obs) do i
        [hinge_plot[i], beak_plot[i]]
    end; color=RGBA(0,0,0, 1.0))

    lines!(ax, lift(frame_obs) do i             #Note this link is not biological (would be wrist-shoulder), but simply illustrative
        [beak_plot[i], wristl_plot[i]]
    end; color=RGBA(0.31,0.47,0.71, 1.0))

    lines!(ax, lift(frame_obs) do i             #same
        [beak_plot[i], wristr_plot[i]]
    end; color=RGBA(0.31,0.47,0.71, 1.0))

    lines!(ax, lift(frame_obs) do i
        [hinge_plot[i], left_plot[i]]
    end; color=lift(frame_obs) do i RGBA(0.71,0.47,0.47, alpha_for_marker(:left,i)) end)

    lines!(ax, lift(frame_obs) do i
        [hinge_plot[i], right_plot[i]]
    end; color=lift(frame_obs) do i RGBA(0.71,0.47,0.47, alpha_for_marker(:right,i)) end)

    lines!(ax, lift(frame_obs) do i
        [hinge_plot[i], mid_plot[i]]
    end; color=lift(frame_obs) do i RGBA(0.71,0.47,0.47, alpha_for_marker(:mid,i)) end)

    lines!(ax, lift(frame_obs) do i
        [left_plot[i], mid_plot[i]]
    end; color=lift(frame_obs) do i RGBA(0.71,0.47,0.47, alpha_for_marker(:mid,i)) end)

    lines!(ax, lift(frame_obs) do i
        [right_plot[i], mid_plot[i]]
    end; color=lift(frame_obs) do i RGBA(0.71,0.47,0.47, alpha_for_marker(:mid,i)) end)

    # --- Surface ---
    poly!(ax,
        lift(frame_obs) do i
            [
                hinge_plot[i],
                left_plot[i],
                mid_plot[i],
                right_plot[i],
            ]
        end;
        color = (0.71,0.47,0.47, 0.3)
    )

    # --- Trajectories ---
    lines!(ax, lift(frame_obs) do i
        beak_plot[frame_start:i]
    end; color=RGBA(0,0,0, 0.5), linewidth=1)

    lines!(ax, lift(frame_obs) do i
        wristl_plot[frame_start:i]
    end; color=RGBA(0.31,0.47,0.71, 0.5), linewidth=1, linestyle=:dash)

    lines!(ax, lift(frame_obs) do i
        wristr_plot[frame_start:i]
    end; color=RGBA(0.31,0.47,0.71, 0.5), linewidth=1, linestyle=:dash)

    lines!(ax, lift(frame_obs) do i
        left_plot[frame_start:i]
    end; color=RGBA(0.71,0.47,0.47, 0.5), linewidth=1, linestyle=:dash)

    lines!(ax, lift(frame_obs) do i
        right_plot[frame_start:i]
    end; color=RGBA(0.71,0.47,0.47, 0.5), linewidth=1, linestyle=:dash)

    lines!(ax, lift(frame_obs) do i
        mid_plot[frame_start:i]
    end; color=RGBA(0.71,0.47,0.47, 0.5), linewidth=1, linestyle=:dash)

    lines!(ax, lift(frame_obs) do i
        hinge_plot[frame_start:i]
    end; color=RGBA(0.8,0.8,0.8, 0.5), linewidth=1, linestyle=:dash)

end

plot_frame!(ax_xy)
plot_frame!(ax_xz)
plot_frame!(ax_yz)

#Place legend in dedicated cell
legend_obj = axislegend(ax_yz)
fig_3d[1:2, 6] = legend_obj

#Add a slider for frame control
slider = Slider(fig_3d[7, 3]; range=1:n, startvalue=1)
connect!(frame_obs, slider.value)
frame_label = Label(
    fig_3d[7,3],
    lift(frame_obs) do f
        "Frame: $f"
    end
)

#Add distance computation in real-time 
dist_label = Label(fig_3d[7, 6], "")
on(frame_obs) do f
    #Hinge → Beak
    dist_beak = norm(hinge_positions[f,:] - beak_pts[f])

    #Hinge → Tail plane
    left = left_pts[f]
    right = right_pts[f]
    mid = mid_pts[f]
    origin, e1, e2 = plane_basis(left, right, mid)
    normal = normalize(cross(e1, e2))
    dist_plane = abs(dot(hinge_positions[f,:] - origin, normal))

    #update label with two rows
    dist_label.text = "Hinge → Beak: $( @sprintf("%.1f", dist_beak*100) ) cm\n" *
                      "Hinge → Tail plane: $( @sprintf("%.1f", dist_plane*100) ) cm"
end

#Animate the frames
animating = Observable(false)
anim_timer = Ref{Union{Timer, Nothing}}(nothing)

function start_animation!(frame_obs, animating, anim_timer; fps=60)
    animating[] = true

    #immediate first frame
    frame_obs[] = frame_obs[] % n + 1

    #timer for subsequent frames
    anim_timer[] = Timer(1/fps, interval = 1/fps) do _
        animating[] || return
        frame_obs[] = frame_obs[] % n + 1
    end
end

function stop_animation!(animating, anim_timer)
    animating[] = false
    if anim_timer[] !== nothing
        close(anim_timer[])
        anim_timer[] = nothing
    end
end

play_btn  = Button(fig_3d[7, 1], label="▶ Play")
pause_btn = Button(fig_3d[7, 2], label="|| Pause")

on(play_btn.clicks) do _
    animating[] || start_animation!(frame_obs, animating, anim_timer; fps=60)
end

on(pause_btn.clicks) do _
    stop_animation!(animating, anim_timer)
end

#Display figure
display(fig_3d)


# -------------------------
# EXTRA - Residuals graph
# -------------------------

n = size(hinge_positions, 1)

#Initialize arrays to store residuals
body_res_vec   = zeros(n)
tail_res_vec   = zeros(n)
plane_res_vec  = zeros(n)
pos_res_vec    = zeros(n)
accel_res_vec  = zeros(n)

#Loop through frames to compute residuals
for i in 1:n
    h = hinge_positions[i, :]
    beak = beak_pts[i]
    left = left_pts[i]
    right = right_pts[i]
    mid = mid_pts[i]
    
    markers = [[left, d_left], [right, d_right], [mid, d_mid]]
    
    #1. BODY residual
    body_res_vec[i] = (norm(h - beak) - d_beak) / σ_body
    
    #2. TAIL residual (average of three markers)
    tail_res_vec[i] = mean([(norm(h - p) - d) / σ_tail for (p,d) in markers])
    
    #3. PLANE residual
    if i >= 3
        origin, e1, e2 = plane_basis(left, right, mid)
        normal = normalize(cross(e1, e2))
        plane_res_vec[i] = dot(h - origin, normal) / σ_plane
    else
        plane_res_vec[i] = 0.0
    end
    
    #4. POSITION residual
    if i > 1
        n_markers = 3
        σ_time_eff = n_markers == 3 ? σ_time : n_markers == 2 ? σ_time/2 : σ_time/2
        pos_res_vec[i] = norm(h - hinge_positions[i-1,:]) / σ_time_eff
    end
    
    #5.ACCELERATION residual
    if i > 2
        σ_accel_eff = n_markers == 3 ? σ_accel : n_markers == 2 ? σ_accel/20 : σ_accel/20
        v_prev = hinge_positions[i-1,:] - hinge_positions[i-2,:]
        accel_res_vec[i] = norm((h - hinge_positions[i-1,:]) - v_prev) / σ_accel_eff
    end
end

#Plot residuals
fig_res = Figure(resolution=(1200,600))
ax = Axis(fig_res[1,1]; xlabel="Frame", ylabel="Residual (dimensionless)", title="Hinge estimation residuals")

lines!(ax, 1:n, body_res_vec, color=:black, label="Body")
lines!(ax, 1:n, tail_res_vec, color=:red, label="Tail")
lines!(ax, 1:n, plane_res_vec, color=:green, label="Plane")
lines!(ax, 1:n, pos_res_vec, color=:orange, label="Position")
lines!(ax, 1:n, accel_res_vec, color=:blue, label="Acceleration")

hlines!(ax, [-2.0, -1.0, 1.0, 2.0], linestyle=:dash, color=:black)      #horizontal threshold at residual values of ±1 and ±2

axislegend(ax)

# display(fig_res)
