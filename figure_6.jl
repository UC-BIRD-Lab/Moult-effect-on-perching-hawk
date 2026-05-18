"""
This code reproduces figure 6 from the article
"Tuning for feather loss: wing–tail kinematic adjustments of a moulting red-tailed hawk during perching flight".

Input:
Download dataset from https://doi.org/10.6084/m9.figshare.30370573
(modify the path to where you save this script).

Output:
Aerodynamic forces (normalized apparent drag and lift).
"""

using DelimitedFiles, Dierckx, LinearAlgebra, ForwardDiff, Statistics, NaNStatistics, PyPlot


#Read flight data
        #Moult
        moult_flight1 = readdlm("../data/data-collected/post-processed/moult/moult_flight1_xyzpts.csv", ',', skipstart=1)
        moult_flight2 = readdlm("../data/data-collected/post-processed/moult/moult_flight2_xyzpts.csv", ',', skipstart=1)
        moult_flight3 = readdlm("../data/data-collected/post-processed/moult/moult_flight3_xyzpts.csv", ',', skipstart=1)
        moult_flight4 = readdlm("../data/data-collected/post-processed/moult/moult_flight4_xyzpts.csv", ',', skipstart=1)
        moult_flight5 = readdlm("../data/data-collected/post-processed/moult/moult_flight5_xyzpts.csv", ',', skipstart=1)
        moult_flight6 = readdlm("../data/data-collected/post-processed/moult/moult_flight6_xyzpts.csv", ',', skipstart=1)
        moult_flight7 = readdlm("../data/data-collected/post-processed/moult/moult_flight7_xyzpts.csv", ',', skipstart=1)
        moult_flight8 = readdlm("../data/data-collected/post-processed/moult/moult_flight8_xyzpts.csv", ',', skipstart=1)
        moult_flight9 = readdlm("../data/data-collected/post-processed/moult/moult_flight9_xyzpts.csv", ',', skipstart=1)
        moult_flight10 = readdlm("../data/data-collected/post-processed/moult/moult_flight10_xyzpts.csv", ',', skipstart=1)
        moult_flight11 = readdlm("../data/data-collected/post-processed/moult/moult_flight11_xyzpts.csv", ',', skipstart=1)
        moult_flight12 = readdlm("../data/data-collected/post-processed/moult/moult_flight12_xyzpts.csv", ',', skipstart=1)

        #Full
        full_flight1 = readdlm("../data/data-collected/post-processed/full/full_flight1_xyzpts.csv", ',', skipstart=1)
        full_flight2 = readdlm("../data/data-collected/post-processed/full/full_flight2_xyzpts.csv", ',', skipstart=1)
        full_flight3 = readdlm("../data/data-collected/post-processed/full/full_flight3_xyzpts.csv", ',', skipstart=1)
        full_flight4 = readdlm("../data/data-collected/post-processed/full/full_flight4_xyzpts.csv", ',', skipstart=1)
        full_flight5 = readdlm("../data/data-collected/post-processed/full/full_flight5_xyzpts.csv", ',', skipstart=1)
        full_flight6 = readdlm("../data/data-collected/post-processed/full/full_flight6_xyzpts.csv", ',', skipstart=1)
        full_flight7 = readdlm("../data/data-collected/post-processed/full/full_flight7_xyzpts.csv", ',', skipstart=1)
        full_flight8 = readdlm("../data/data-collected/post-processed/full/full_flight8_xyzpts.csv", ',', skipstart=1)
        full_flight9 = readdlm("../data/data-collected/post-processed/full/full_flight9_xyzpts.csv", ',', skipstart=1)
        full_flight10 = readdlm("../data/data-collected/post-processed/full/full_flight10_xyzpts.csv", ',', skipstart=1)
        full_flight11 = readdlm("../data/data-collected/post-processed/full/full_flight11_xyzpts.csv", ',', skipstart=1)
        full_flight12 = readdlm("../data/data-collected/post-processed/full/full_flight12_xyzpts.csv", ',', skipstart=1)
        full_flight13 = readdlm("../data/data-collected/post-processed/full/full_flight13_xyzpts.csv", ',', skipstart=1)
        full_flight14 = readdlm("../data/data-collected/post-processed/full/full_flight14_xyzpts.csv", ',', skipstart=1)


#Video frames of take-off & touch-down (extracted visually)
        moult_TO = [231, 241, 101, 211, 291, 191, 131, 155, 131, 183, 243, 235]
        moult_TD = [821, 831, 721, 771, 841, 761, 763, 759, 723, 739, 775, 811]

        full_TO = [65, 209, 97, 85, 65, 49, 101, 165, 121, 217, 105, 141, 101, 89]
        full_TD = [625, 825, 721, 717, 689, 705, 721, 725, 697, 781, 701, 701, 669, 701]


#Create a dictionary with all cases: each entry is a different flight cropped to its corresponding take-off and touch-down frames
        moultDat = Dict("1" => moult_flight1[moult_TO[1]:moult_TD[1],:], "2" => moult_flight2[moult_TO[2]:moult_TD[2],:], "3" => moult_flight3[moult_TO[3]:moult_TD[3],:], "4" => moult_flight4[moult_TO[4]:moult_TD[4],:], "5" => moult_flight5[moult_TO[5]:moult_TD[5],:], "6" => moult_flight6[moult_TO[6]:moult_TD[6],:], "7" => moult_flight7[moult_TO[7]:moult_TD[7],:], "8" => moult_flight8[moult_TO[8]:moult_TD[8],:], "9" => moult_flight9[moult_TO[9]:moult_TD[9],:], "10" => moult_flight10[moult_TO[10]:moult_TD[10],:], "11" => moult_flight11[moult_TO[11]:moult_TD[11],:], "12" => moult_flight12[moult_TO[12]:moult_TD[12],:])
        fullDat = Dict("1" => full_flight1[full_TO[1]:full_TD[1],:], "2" => full_flight2[full_TO[2]:full_TD[2],:], "3" => full_flight3[full_TO[3]:full_TD[3],:], "4" => full_flight4[full_TO[4]:full_TD[4],:], "5" => full_flight5[full_TO[5]:full_TD[5],:], "6" => full_flight6[full_TO[6]:full_TD[6],:], "7" => full_flight7[full_TO[7]:full_TD[7],:], "8" => full_flight8[full_TO[8]:full_TD[8],:], "9" => full_flight9[full_TO[9]:full_TD[9],:], "10" => full_flight10[full_TO[10]:full_TD[10],:], "11" => full_flight11[full_TO[11]:full_TD[11],:], "12" => full_flight12[full_TO[12]:full_TD[12],:], "13" => full_flight13[full_TO[13]:full_TD[13],:], "14" => full_flight14[full_TO[14]:full_TD[14],:])


#Define color-gradient palette
        perch_grad = [[0.12, 0.55, 0.36], [0.8, 0.53, 0.18], [0.18, 0.19, 0.56]]


#Define a function to compute aerodynamic forces
function aerodynamic_forces(feathering::String, perch::String, graphpos::Int)  
        
        #define bird mass and group trials per feathering condition & perch height
                if feathering == "moult"

                        mass = 0.895

                        if perch == "high"
                                trials = [2, 3, 8, 9]
                        elseif perch == "mid"
                                trials = [4, 5, 10, 11]
                        elseif perch == "low"
                                trials = [1, 6, 7, 12]
                        end

                        linestyle = "--"

                elseif feathering == "full"

                        mass = 0.980

                        if perch == "high"
                                trials = [5, 7, 10, 11]
                        elseif perch == "mid"
                                trials = [1, 4, 8, 9, 12, 13]
                        elseif perch == "low"
                                trials = [2, 3, 6, 14]
                        end

                        linestyle = "-"

                end

                ntrials = length(trials)

        #locate in the digitized flight data the columns containing the coordinates of the beak
                col_x = 4
                sgn_x = -1        #data for x-coordinate has opposite sign
                off_x = -1        #calibration axis is 1m off in the longitudinal coordinate

                col_y = 5
                sgn_y = -1        #data for y-coordinate has opposite sign
                off_y = 0

                col_z = 6
                sgn_z = 1
                off_z = 1.5       #calibration axis is 1.5m off in the vertical coordinate

        #define time range
                frames = 150
                range_time = collect(range(0, 1, length=frames))

        #define filtering function to discard frames with no data collected (row w/ NaN elements) for any marker-coordinate
                function filter_data(in_dat::Vector{Float64})
                        clean_t = Float64[]
                        clean_y = Float64[]
                        for i = 1:1:length(in_dat)
                                if in_dat[i] !== NaN
                                        push!(clean_y, in_dat[i])
                                        push!(clean_t, i/length(in_dat))
                                end
                        end
                        fitSpl = Spline1D(clean_t, clean_y; k=3)
                        out_dat = evaluate(fitSpl, range_time)

                        return out_dat
                end

        #define time derivative function
                function derivative(t::AbstractVector, x::AbstractVector)
                        @assert length(t) == length(x)
                        n = length(x)
                        dxdt = similar(x)

                        # interior: central difference
                        for i in 2:n-1
                                dxdt[i] = (x[i+1] - x[i-1]) / (t[i+1] - t[i-1])
                        end

                        # edges: one-sided differences
                        dxdt[1] = (x[2] - x[1]) / (t[2] - t[1])
                        dxdt[n] = (x[n] - x[n-1]) / (t[n] - t[n-1])

                        return dxdt
                end
        
        #define boundary-aware moving average function (no cropping at edges)
                function smooth(x, window)
                        n = length(x)
                        k = div(window, 2)
                        y = similar(x, Float64)

                        for i in 1:n
                                lo = max(1, i - k)
                                hi = min(n, i + k)
                                y[i] = nanmean(view(x, lo:hi))
                        end

                        y
                end

        #calculate parameters: position, velocity, acceleration and forces
                pos_x = Array{Float64}[]; pos_y = Array{Float64}[]; pos_z = Array{Float64}[];
                vel_x = Array{Float64}[]; vel_y = Array{Float64}[]; vel_z = Array{Float64}[];
                acc_x = Array{Float64}[]; acc_y = Array{Float64}[]; acc_z = Array{Float64}[];

                hinge_x = Array{Float64}[]; hinge_y = Array{Float64}[]; hinge_z = Array{Float64}[];
                body_angle = Array{Float64}[];
                flow_vel = Array{Float64}[];

                force_x = Array{Float64}[]; force_y = Array{Float64}[]; force_z = Array{Float64}[];
                drag = Array{Float64}[]; lift = Array{Float64}[];

                for trial = 1:ntrials

                        #I) Position
                        #read raw data
                        if feathering == "moult"
                                x_raw = moultDat[string(trials[trial])][:, col_x]
                                y_raw = moultDat[string(trials[trial])][:, col_y]
                                z_raw = moultDat[string(trials[trial])][:, col_z]
                        elseif feathering == "full"
                                x_raw = fullDat[string(trials[trial])][:, col_x]
                                y_raw = fullDat[string(trials[trial])][:, col_y]
                                z_raw = fullDat[string(trials[trial])][:, col_z]
                        end

                        #apply filtering function
                        x_filt = filter_data(x_raw)
                        y_filt = filter_data(y_raw)
                        z_filt = filter_data(z_raw)

                        #correct w/ location of the frame of reference for data collection
                        x_crct = x_filt*sgn_x .+ ones(length(x_filt))*off_x
                        y_crct = y_filt*sgn_y .+ ones(length(y_filt))*off_y
                        z_crct = z_filt*sgn_z .+ ones(length(z_filt))*off_z

                        global x = x_crct
                        global y = y_crct
                        global z = z_crct

                        push!(pos_x, x) 
                        push!(pos_y, y)   
                        push!(pos_z, z)
                        

                        #II) Velocity
                        #compute time derivatives
                        x_dot = derivative(range_time, x)
                        y_dot = derivative(range_time, y)
                        z_dot = derivative(range_time, z)

                        #smooth (moving average) with window size ~5% of total collected data (8 out of 150 points)
                        avg_window = round(Int, 0.05*frames)
                        x_dot_smooth = smooth(x_dot, avg_window)
                        y_dot_smooth = smooth(y_dot, avg_window)
                        z_dot_smooth = smooth(z_dot, avg_window)

                        push!(vel_x, x_dot_smooth) 
                        push!(vel_y, y_dot_smooth) 
                        push!(vel_z, z_dot_smooth)
                        

                        #III) Acceleration
                        #compute time derivatives
                        x_dotdot = derivative(range_time, x_dot_smooth)
                        y_dotdot = derivative(range_time, y_dot_smooth)
                        z_dotdot = derivative(range_time, z_dot_smooth)

                        #smooth
                        x_dotdot_smooth = smooth(x_dotdot, avg_window)
                        y_dotdot_smooth = smooth(y_dotdot, avg_window)
                        z_dotdot_smooth = smooth(z_dotdot, avg_window)

                        push!(acc_x, x_dotdot_smooth)
                        push!(acc_y, y_dotdot_smooth)
                        push!(acc_z, z_dotdot_smooth)


                        #IV) Forces
                        #apply Newton's second law in inertial frame: F_tot = F_aero + F_g (where F_tot=ma and F_g=-mg)
                        F_aero_x = mass*x_dotdot_smooth
                        F_aero_y = mass*y_dotdot_smooth
                        F_aero_z = mass*(z_dotdot_smooth .+ 9.81)
                        F_aero = [F_aero_x F_aero_y F_aero_z]

                        push!(force_x, F_aero_x)
                        push!(force_y, F_aero_y)
                        push!(force_z, F_aero_z)

                        #Option 1: project aerodynamic forces relative to the bird (using orientation of beak-to-hinge body axis)
                                #import hinge coordinates
                                hinge_coords = readdlm("../data/data-computed/hingeCoords/real/$(feathering)/hingeCoords_flight$(trials[trial]).csv", ',', skipstart=1)
                                global hinge_coords = hinge_coords[1:Int(600/frames):end,:]

                                push!(hinge_x, hinge_coords[:,1])
                                push!(hinge_y, hinge_coords[:,2])
                                push!(hinge_z, hinge_coords[:,3])
                        
                                #define function to compute Euler angles of a vector
                                function orientation_angles(front, back)
                                        #Forward body axis
                                        r = front .- back
                                        r̄ = r / norm(r)
                                        rx, ry, rz = r̄

                                        #Yaw (ψ) - angle in horizontal plane
                                        ψ = atand.(ry, rx)

                                        #Pitch (θ) - angle w/ respect to the horizontal plane
                                        θ = atand.(rz, sqrt.(rx.^2 .+ ry.^2))

                                        #Roll (φ) - assumed negligible
                                        φ = 0.0

                                        return φ, θ, ψ
                                end

                                φ, θ, ψ = orientation_angles([x, y, z], [hinge_coords[:,1], hinge_coords[:,2], hinge_coords[:,3]])

                                push!(body_angle, θ)

                                #define unit vectors
                                # e_D = -[cosd.(θ).*cosd.(ψ) -cosd.(θ).*sind.(ψ) sind.(θ)]
                                # e_Y = -[sind.(ψ) cosd.(ψ) zeros(length(range_time))]
                                # e_L = -[-sind.(θ).*cosd.(ψ) sind.(θ).*sind.(ψ) cosd.(θ)]

                        #Option 2: project aerodynamic forces relative to the airflow (using velocity direction)
                                #compute flow velocity
                                U_f = sqrt.(x_dot_smooth.^2 .+ y_dot_smooth.^2 .+ z_dot_smooth.^2)

                                push!(flow_vel, U_f)

                                #define unit vectors: drag opposite to velocity & lift perpendicular to velocity
                                e_D = - [x_dot_smooth y_dot_smooth z_dot_smooth] ./ U_f
                                z_ref = [0.0, 0.0, 1.0]
                                e_Y = reduce(vcat, [norm(cross(z_ref, d)) < 1e-12 ? [1.0 0.0 0.0] : cross(z_ref, d)' / norm(cross(z_ref, d)) for d in eachrow(e_D)])
                                e_L = reduce(vcat, [cross(d, f)' for (d, f) in zip(eachrow(e_D), eachrow(e_Y))])

                        D = sum(F_aero .* e_D, dims=2)
                        L = sum(F_aero .* e_L, dims=2)

                        #normalized w/ weight
                        D_norm = D/(9.81*mass)
                        L_norm = L/(9.81*mass)
                
                        push!(drag, D_norm)
                        push!(lift, L_norm)


                        #Uncomment to extract values for statistical analysis (verify visually on the plots):
                                #A. Extract local minima in drag force just after takeoff (~ 0.2 < t* < 0.3) --> 1st valley
                        min_drag_TO = minimum(D_norm[35:50])
                        # println("1st valley: ", round(min_drag_TO, digits=2))
                        
                                #B. Extract time-averaged drag force
                        mean_drag = mean(D_norm)
                        # println("mean drag: ", round(mean_drag, digits=2))

                                #C. Extract time-averaged lift force
                        mean_lift = mean(L_norm)
                        # println("mean lift: ", round(mean_lift, digits=2))

                end
               
        #compute the mean value of all trials, '_avg', and two standard deviations, '_sdv'
                pos_x_avg = mean(pos_x, dims=1)[1];     pos_x_sdv = std(pos_x)*1.96;
                pos_y_avg = mean(pos_y, dims=1)[1];     pos_y_sdv = std(pos_y)*1.96;
                pos_z_avg = mean(pos_z, dims=1)[1];     pos_z_sdv = std(pos_z)*1.96;

                vel_x_avg = mean(vel_x, dims=1)[1];     vel_x_sdv = std(vel_x)*1.96;
                vel_y_avg = mean(vel_y, dims=1)[1];     vel_y_sdv = std(vel_y)*1.96;
                vel_z_avg = mean(vel_z, dims=1)[1];     vel_z_sdv = std(vel_z)*1.96;

                acc_x_avg = mean(acc_x, dims=1)[1];     acc_x_sdv = std(acc_x)*1.96;
                acc_y_avg = mean(acc_y, dims=1)[1];     acc_y_sdv = std(acc_y)*1.96;
                acc_z_avg = mean(acc_z, dims=1)[1];     acc_z_sdv = std(acc_z)*1.96;
                
                hg_x_avg = mean(hinge_x, dims=1)[1];
                hg_y_avg = mean(hinge_y, dims=1)[1];
                hg_z_avg = mean(hinge_z, dims=1)[1];

                body_angle_avg = mean(body_angle, dims=1)[1];
                
                force_x_avg = mean(force_x, dims=1)[1];
                force_y_avg = mean(force_y, dims=1)[1];
                force_z_avg = mean(force_z, dims=1)[1];

                drag_avg = mean(drag, dims=1)[1];
                lift_avg = mean(lift, dims=1)[1];

                        println("Mean drag = ", string(round(mean(drag_avg), digits=2)), " for case $(feathering)-$(perch)")
                        println("Mean lift = ", string(round(mean(lift_avg), digits=2)), " for case $(feathering)-$(perch)")


        #plot data
                sizedef = 16        
                alpha_custom = 0.25

                if perch == "low"
                        linecolor = perch_grad[1]
                elseif perch == "mid"
                        linecolor = perch_grad[2]
                elseif perch == "high"
                        linecolor = perch_grad[3]
                end

          ##Figure: Kinematics
                figure("Kinematics")

            ##(a) Position
                subplot(3, 1, 1)
                xlabel("t*")
                ylabel(L"p [m]")
                plot(range_time, pos_z_avg, color=linecolor, ls=linestyle)
                plot(range_time, hg_z_avg, color=linecolor, ls=":")

            ##(b) Velocity
                subplot(3, 1, 2)
                xlabel("t*")
                ylabel(L"v [m/s]")
                ylim(-1, 3)
                plot(range_time, vel_z_avg, color=linecolor, ls=linestyle)

            ##(c) Acceleration
                subplot(3, 1, 3)
                xlabel("t*")
                ylabel(L"a [m/s^2]")
                ylim(-10, 10)
                plot(range_time, acc_z_avg, color=linecolor, ls=linestyle)

          ##Figure: Body angle
                figure("Body angle", figsize=(6, 8))

                xlabel("t*")
                ylabel(L"\theta_b [^\circ]")
                ylim(-45, 90)
                plot(range_time, body_angle_avg, color=linecolor, ls=linestyle, lw=3)

          ##Figure: Net forces
                figure("Net forces")
                
                subplot(2, 1, 1)
                xlabel("t*")
                ylabel(L"F_x [N]")
                ylim(-10, 10)
                plot(range_time, force_x_avg, color=linecolor, ls=linestyle)

                subplot(2, 1, 2)
                xlabel("t*")
                ylabel(L"F_z [N]")
                ylim(-10, 10)
                plot(range_time, force_z_avg, color=linecolor, ls=linestyle)

          ##Figure 6: Aerodynamic forces
                figure("Figure 6", figsize=[18,6])

            ##(a) Drag-to-weight ratio
                subl = subplot(3, 2, graphpos)
                subplots_adjust(left=0.12, right=0.97, bottom=0.15, top=0.95)
                
                #---Axis
                xmin = 0
                xmax = 1
                xlim(xmin, xmax)
                xtickmin = 0
                xtickmax = 1
                xticks(xtickmin:0.25:xtickmax, fontsize=sizedef, ["0", "0.25", "0.5", "0.75", "1"])
                tick_params(axis="x", direction="in")

                ymin = -1.5
                ymax = 1.5
                ylim(ymin, ymax)
                ytickmin = -1.0
                ytickmax = 1.0
                yticks(ytickmin:0.5:ytickmax, fontsize=sizedef)
                tick_params(axis="y", direction="in")

                subl.spines["bottom"].set_visible(false) 
                subl.spines["left"].set_visible(false)
                subl.spines["top"].set_visible(false) 
                subl.spines["right"].set_visible(false)
                subl.plot([0, 0], [ytickmin, ytickmax], color="black", linewidth=1.0, clip_on=false, transform=subl.get_yaxis_transform())

                #only display x-axis on bottom subplot
                if perch == "low"
                        xlabel("\n t* \n\n (a)", fontsize=sizedef)
                        subl.spines["bottom"].set_visible(true)
                        subl.plot([xtickmin, xtickmax], [0, 0], color="black", linewidth=1.0, clip_on=false, transform=subl.get_xaxis_transform())                 
                elseif perch == "mid"
                        yl = ylabel(L"$\frac{D}{W}$"*"\t", rotation=0, va="center", labelpad=15, fontsize=sizedef)
                        subl.set_xticks([])
                elseif perch == "high"
                        subl.set_xticks([])
                end

                #---Curves
                if feathering == "moult"
                        plot(range_time, drag_avg, color=linecolor, "--", linewidth=2)
                        plot(range_time, drag[1], color=linecolor, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, drag[2], color=linecolor, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, drag[3], color=linecolor, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, drag[4], color=linecolor, "--", linewidth=1, alpha=alpha_custom)
                        plt.text(0.02, 0.5, L"n_m = "*"$(ntrials)")
                elseif feathering == "full"
                        plot(range_time, drag_avg, color=linecolor, "-", linewidth=2)
                        plot(range_time, drag[1], color=linecolor, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, drag[2], color=linecolor, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, drag[3], color=linecolor, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, drag[4], color=linecolor, "-", linewidth=1, alpha=alpha_custom)
                        plt.text(0.02, 0.8, L"n_f = "*"$(ntrials)")
                        if perch == "mid"
                                plot(range_time, drag[5], color=linecolor, "-", linewidth=1, alpha=alpha_custom)
                                plot(range_time, drag[6], color=linecolor, "-", linewidth=1, alpha=alpha_custom)
                        end
                end

                plot([0,1], [0,0], "--k", linewidth=1)

            ##(b) Lift-to-weight ratio
                subr = subplot(3, 2, graphpos+1)
                subplots_adjust(left=0.12, right=0.97, bottom=0.15, top=0.95)
                
                #---Axis
                xmin = 0
                xmax = 1
                xlim(xmin, xmax)
                xtickmin = 0
                xtickmax = 1
                xticks(xtickmin:0.25:xtickmax, fontsize=sizedef, ["0", "0.25", "0.5", "0.75", "1"])
                tick_params(axis="x", direction="in")

                ymin = -0.5
                ymax = 2.0
                ylim(ymin, ymax)
                ytickmin = 0
                ytickmax = 1.5
                yticks(ytickmin:0.5:ytickmax, fontsize=sizedef)
                tick_params(axis="y", direction="in")

                subr.spines["bottom"].set_visible(false) 
                subr.spines["left"].set_visible(false)
                subr.spines["top"].set_visible(false) 
                subr.spines["right"].set_visible(false)
                subr.plot([0, 0], [ytickmin, ytickmax], color="black", linewidth=1.0, clip_on=false, transform=subr.get_yaxis_transform())

                #only display x-axis on bottom subplot
                if perch == "low"
                        xlabel("\n t* \n\n (b)", fontsize=sizedef)
                        subr.spines["bottom"].set_visible(true)
                        subr.plot([xtickmin, xtickmax], [0, 0], color="black", linewidth=1.0, clip_on=false, transform=subr.get_xaxis_transform())                 
                elseif perch == "mid"
                        ylabel(L"$\frac{L}{W}$"*"\t", rotation=0, va="center", labelpad=15, fontsize=sizedef)
                        subr.set_xticks([])
                elseif perch == "high"
                        subr.set_xticks([])
                end

                #---Curves
                if feathering == "moult"
                        plot(range_time, lift_avg, color=linecolor, "--", linewidth=2)
                        plot(range_time, lift[1], color=linecolor, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, lift[2], color=linecolor, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, lift[3], color=linecolor, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, lift[4], color=linecolor, "--", linewidth=1, alpha=alpha_custom)
                elseif feathering == "full"
                        plot(range_time, lift_avg, color=linecolor, "-", linewidth=2)
                        plot(range_time, lift[1], color=linecolor, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, lift[2], color=linecolor, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, lift[3], color=linecolor, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, lift[4], color=linecolor, "-", linewidth=1, alpha=alpha_custom)
                        if perch == "mid"
                                plot(range_time, lift[5], color=linecolor, "-", linewidth=1, alpha=alpha_custom)
                                plot(range_time, lift[6], color=linecolor, "-", linewidth=1, alpha=alpha_custom)
                        end
                end

end

aerodynamic_forces("full", "high", 1)
aerodynamic_forces("full", "mid", 3)
aerodynamic_forces("full", "low", 5)
aerodynamic_forces("moult", "high", 1)
aerodynamic_forces("moult", "mid", 3)
aerodynamic_forces("moult", "low", 5)