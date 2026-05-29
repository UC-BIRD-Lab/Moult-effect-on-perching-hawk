"""
This code reproduces figure S2 from the article
"Tuning for feather loss: wing–tail kinematic adjustments of a moulting red-tailed hawk during perching flight".

Input:
Download dataset from https://doi.org/10.6084/m9.figshare.30370573
(modify the path to where you save this script).

Output:
Sensitivity analysis of tail hinge estimation (& tail incidence angle).
"""

using DelimitedFiles, Dierckx, LinearAlgebra, Statistics, PyPlot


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


#Define a function to estimate tail hinge point and tail incidence angle
function hinge_incidence(feathering::String, perch::String, graphpos::Int64)

        #group trials per feathering condition & perch height
                if feathering == "moult"
                        if perch == "high"
                                trials = [2, 3, 8, 9]
                                shade_incidence = perch_grad[3]
                        elseif perch == "mid"
                                trials = [4, 5, 10, 11]
                                shade_incidence = perch_grad[2]
                        elseif perch == "low"
                                trials = [1, 6, 7, 12]
                                shade_incidence = perch_grad[1]
                        end
                elseif feathering == "full"
                        if perch == "high"
                                trials = [5, 7, 10, 11]
                                shade_incidence = perch_grad[3]
                        elseif perch == "mid"
                                trials = [1, 4, 8, 9, 12, 13]
                                shade_incidence = perch_grad[2]
                        elseif perch == "low"
                                trials = [2, 3, 6, 14]
                                shade_incidence = perch_grad[1]
                        end
                end

                ntrials = length(trials)          

        #define function to get ID of columns of interest from digitized flight data
                function get_id(marker::String, coord::String)
                        if marker == "keel"
                                point = 1
                        elseif marker == "beak"
                                point = 2
                        elseif marker == "R6_l"
                                point = 3
                        elseif marker == "R6_r"
                                point = 4
                        elseif marker == "wrist_l"
                                point = 5
                        elseif marker == "wrist_r"
                                point = 6
                        elseif marker == "R1"
                                point = 11
                        end

                        if coord == "x"
                                col = 1
                        elseif coord == "y"
                                col = 2
                        elseif coord == "z"
                                col = 3
                        end

                        idcol = (point-1)*3 + col

                        return idcol
                end

        #define function to create an Nx3 matrix of coordinates (x-y-z for beak, R1, R6_l and R6_r)
                function marker_coordinates(flight_id::Int64, marker::String)
                        if feathering == "moult"
                                col_x = moultDat[string(flight_id)][:, get_id(marker, "x")]
                                col_y = moultDat[string(flight_id)][:, get_id(marker, "y")]
                                col_z = moultDat[string(flight_id)][:, get_id(marker, "z")]
                        elseif feathering == "full"
                                col_x = fullDat[string(flight_id)][:, get_id(marker, "x")]
                                col_y = fullDat[string(flight_id)][:, get_id(marker, "y")]
                                col_z = fullDat[string(flight_id)][:, get_id(marker, "z")]
                        end

                        marker_coords = [col_x, col_y, col_z]

                        return marker_coords
                end

        #define time range
                range_time = collect(range(0, 1, length=600))

        #define filtering function to discard frames/rows with no data collected, NaN
                function filter_data(in_dat::Vector{Vector{Float64}})

                        clean_x = Float64[]
                        clean_y = Float64[]
                        clean_z = Float64[]
                        clean_t = Float64[]

                        x_coord = in_dat[1]
                        y_coord = in_dat[2]
                        z_coord = in_dat[3]

                        frames_flight = length(x_coord)         #each flight has a different number of frames

                        for i in 1:frames_flight
                                if !isnan(x_coord[i])
                                        push!(clean_x, x_coord[i])
                                        push!(clean_y, y_coord[i])
                                        push!(clean_z, z_coord[i])
                                        push!(clean_t, i/frames_flight)
                                end
                        end

                        #fit splines and evaluate them in the normalized time range (0 to 1 with selected discretization step)
                        spline_x = Spline1D(clean_t, clean_x; k = 3)
                        spline_y = Spline1D(clean_t, clean_y; k = 3)
                        spline_z = Spline1D(clean_t, clean_z; k = 3)

                        out_x = evaluate(spline_x, range_time)
                        out_y = evaluate(spline_y, range_time)
                        out_z = evaluate(spline_z, range_time)

                        #store time of first and last data points (each marker has a different number of valid frames)
                        t_start = minimum(clean_t)
                        t_end = maximum(clean_t)
                        t_limits = [t_start, t_end] 

                        out_dat = [out_x, out_y, out_z]

                        return out_dat, t_limits
                end

        #define function to change inertial frame of reference: filming coords --> perch-relative coords: [x, y, z] --> [-(x+1), -y, z+1.5]
                function change_reference(coords::Vector{Vector{Float64}})

                        new_coords = [-(coords[1] .+ 1), -coords[2], (coords[3] .+ 1.5)]

                        return new_coords 
                end

        #define function to get the range of valid frames common to all markers in a set
                function get_delimiting_frames(markers_set)
                        t_i = maximum(f -> f[1], markers_set)        #maximum of first elements
                        t_f = minimum(f -> f[2], markers_set)        #minimum of second elements

                        first_frame = findfirst(t -> t > t_i, range_time)
                        last_frame  = findlast(t -> t < t_f, range_time)

                        return [first_frame, last_frame]
                end

        #define function to compute normal vector to plane defined with three known points
                function normal_to_plane_3pts(pt1::Vector{Vector{Float64}}, pt2::Vector{Vector{Float64}}, pt3::Vector{Vector{Float64}})
                        vec1 = reduce(hcat, (pt2 .- pt1))
                        vec2 = reduce(hcat, (pt3 .- pt1))

                        vec_norm = zeros(length(vec1[:,1]), 3)
                        for i = 1:length(vec1[:,1])
                                vec_norm[i,1], vec_norm[i,2], vec_norm[i,3] = cross(vec1[i,:], vec2[i,:])
                        end

                        return vec_norm
                end

        #define function to make a new figure (3D)
                function make_figure(title::String)
                        fig = PyPlot.figure("$(title)")
                        ax = fig.add_subplot(projection="3d")
                        ax.set_xlabel("x [m]", fontsize=20, labelpad=15), ax.set_ylabel("y [m]", fontsize=20, labelpad=15), ax.set_zlabel("z [m]", fontsize=20, labelpad=15)
                        axis([-3,0, -0.25,0.25, 1,2])
                        xticks(-3:1:0)
                        yticks(-0.2:0.2:0.2)
                        zticks(1:0.5:2)
                        ax.tick_params(axis="x", labelsize=20)
                        ax.tick_params(axis="y", labelsize=20)
                        ax.tick_params(axis="z", labelsize=20)
                        ax.xaxis.pane.set_facecolor((1.0, 1.0, 1.0, 0.0))
                        ax.yaxis.pane.set_facecolor((1.0, 1.0, 1.0, 0.0))
                        ax.zaxis.pane.set_facecolor((1.0, 1.0, 1.0, 0.0))
                end
        
        #estimate variability of tail hinge point and tail incidence angle
                for trial = 1:ntrials

                        println("\n -- Results for $(feathering) hawk - $(perch) perch - trial $trial --")
                        
                        make_figure("$(feathering) hawk - flight $(trials[trial])")

                        #raw data
                        beak_coords_raw = marker_coordinates(trials[trial], "beak")
                        R6l_coords_raw = marker_coordinates(trials[trial], "R6_l")
                        R6r_coords_raw = marker_coordinates(trials[trial], "R6_r")
                        R1_coords_raw = marker_coordinates(trials[trial], "R1")

                        #clean data
                        beak_coords_clean, beak_time = filter_data(beak_coords_raw)
                        R6l_coords_clean, R6l_time = filter_data(R6l_coords_raw)
                        R6r_coords_clean, R6r_time = filter_data(R6r_coords_raw)
                        R1_coords_clean, R1_time = filter_data(R1_coords_raw)

                        #transformed data
                        beak_coords = change_reference(beak_coords_clean)
                        R6l_coords = change_reference(R6l_coords_clean)
                        R6r_coords = change_reference(R6r_coords_clean)
                        R1_coords = change_reference(R1_coords_clean)

                        #compute tail incidence angle for the measured case ("real") and N=20 random variations per trial
                        variations = ["random1", "random2", "random3", "random4", "random5", "random6", "random7", "random8", "random9", "random10",
                                        "random11", "random12", "random13", "random14", "random15", "random16", "random17", "random18", "random19", "random20", "real"]
                        
                        hinge_all = []
                        incidence_all = []

                        for variation in variations

                                #read data containing tail hinge coordinates (estimated with optimization code)
                                hinge_dat = readdlm("../data/data-computed/hingeCoords/$(variation)/$(feathering)/hingeCoords_flight$(trials[trial]).csv", ',', skipstart=1)
                                hinge_coords = [hinge_dat[:,1], hinge_dat[:,2], hinge_dat[:,3]]

                                push!(hinge_all, hinge_coords)

                                plot3D(hinge_coords[1], hinge_coords[2], hinge_coords[3], "k", linewidth=1)

                                #compute tail incidence angle (positive downward)
                                body_vec = reduce(hcat, (hinge_coords .- beak_coords))
                                tail_vec = reduce(hcat, (R1_coords .- hinge_coords))

                                z_inertial = [0.0, 0.0, 1.0]
                                n_sag = normalize.(cross.(eachrow(body_vec), Ref(z_inertial)))                           
                                crossp = cross.(eachrow(body_vec), eachrow(tail_vec))
                                dotp = sum(body_vec .* tail_vec, dims=2)
                                signed_area = dot.(crossp, n_sag)

                                tail_incidence = -atan.(signed_area, dotp) .* 180 ./ π

                                push!(incidence_all, tail_incidence)

                                if variation == "real"
                                        hinge_real = hinge_coords
                                        incidence_real = tail_incidence

                                        plot3D(hinge_real[1], hinge_real[2], hinge_real[3], "--g", linewidth=2)

                                        global hinge_real, incidence_real
                                end
                        end

                        #compute the mean value and the standard deviation of all random variations
                        nvariations = length(hinge_all)
                        ncoords = length(hinge_all[1])
                        nframes = length(hinge_all[1][1])

                          #(i) for the tail hinge point (where data is available: ~t*=0.2 to t*=0.85)
                        mean_hinge = [mean(hinge_all[v][c][f] for v in 1:nvariations) for c in 1:ncoords, f in 1:nframes]
                        std_hinge = [std(hinge_all[v][c][f] for v in 1:nvariations) for c in 1:ncoords, f in 1:nframes]

                                println("σx = ", round(maximum(std_hinge[1,120:510])*100, digits=2), " [cm] ", "\n",
                                        "σy = ", round(maximum(std_hinge[2,120:510])*100, digits=2), " [cm] ", "\n", 
                                        "σz = ", round(maximum(std_hinge[3,120:510])*100, digits=2), " [cm] ")

                                plot3D(mean_hinge[1,:], mean_hinge[2,:], mean_hinge[3,:], "-k", linewidth=2)
                                plot3D(mean_hinge[1,:] .+ std_hinge[1,:], mean_hinge[2,:] .+ std_hinge[2,:], mean_hinge[3,:] .+ std_hinge[3,:], "--r", linewidth=1)
                                plot3D(mean_hinge[1,:] .- std_hinge[1,:], mean_hinge[2,:] .- std_hinge[2,:], mean_hinge[3,:] .- std_hinge[3,:], "--r", linewidth=1)

                          #(ii) for the tail incidence angle (around 1st peak: ~t*=0.2 to t*=0.35)
                        mean_inc = [mean(incidence_all[v][f] for v in 1:nvariations) for f in 1:nframes]
                        std_inc = [std(incidence_all[v][f] for v in 1:nvariations) for f in 1:nframes]

                        frame_peak = 120 + argmax(mean_inc[120:210]) - 1

                        #compute variability as the larger value of (max - min) tail incidence angle among all random variations
                        function var_of_row_comp(vec_of_vecs, row_index)
                                #extract the element at 'row_index' from each sub-vector
                                row_elements = [v[row_index] for v in vec_of_vecs]
    
                                return (maximum(row_elements) - minimum(row_elements))
                        end

                        err_ref = 0

                        for frame = frame_peak          #to compute at 1st peak
                        # for frame = 120:1:510         #to compute between t*=0.2 and t*=0.85
                                err_frame = var_of_row_comp(incidence_all, frame)
                                if err_frame >= err_ref
                                        err_ref = err_frame
                                end
                        end
                        var_inc = err_ref

                        println("Variability of tail incidence angle: ", round(var_inc, digits=2))

                end
end

hinge_incidence("full", "high", 1)
hinge_incidence("full", "mid", 2)
hinge_incidence("full", "low", 3)
hinge_incidence("moult", "high", 1)
hinge_incidence("moult", "mid", 2)
hinge_incidence("moult", "low", 3)
