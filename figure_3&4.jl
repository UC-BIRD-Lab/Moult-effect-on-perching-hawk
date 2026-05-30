"""
This code reproduces figures 3, 4 and S4 from the article
"Tuning for feather loss: wing–tail kinematic adjustments of a moulting red-tailed hawk during perching flight".

Input:
Download dataset from https://doi.org/10.6084/m9.figshare.30370573
(modify the path to where you save this script).

Output:
Time series of control parameters (wrist span, tail span and tail incidence angle).
"""

using DelimitedFiles, CSV, DataFrames, Dierckx, LinearAlgebra, Statistics, PyPlot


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


#Video frames of take-off & touch-down (extracted visually: 2nd leg off the glove & legs contact perch)
        moult_TO = [231, 241, 101, 211, 291, 191, 131, 155, 131, 183, 243, 235]
        moult_TD = [821, 831, 721, 771, 841, 761, 763, 759, 723, 739, 775, 811]

        full_TO = [65, 209, 97, 85, 65, 49, 101, 165, 121, 217, 105, 141, 101, 89]
        full_TD = [625, 825, 721, 717, 689, 705, 721, 725, 697, 781, 701, 701, 669, 701]


#Create a dictionary with all cases: each entry is a different flight cropped to its corresponding take-off and touch-down frames
        moultDat = Dict("1" => moult_flight1[moult_TO[1]:moult_TD[1],:], "2" => moult_flight2[moult_TO[2]:moult_TD[2],:], "3" => moult_flight3[moult_TO[3]:moult_TD[3],:], "4" => moult_flight4[moult_TO[4]:moult_TD[4],:], "5" => moult_flight5[moult_TO[5]:moult_TD[5],:], "6" => moult_flight6[moult_TO[6]:moult_TD[6],:], "7" => moult_flight7[moult_TO[7]:moult_TD[7],:], "8" => moult_flight8[moult_TO[8]:moult_TD[8],:], "9" => moult_flight9[moult_TO[9]:moult_TD[9],:], "10" => moult_flight10[moult_TO[10]:moult_TD[10],:], "11" => moult_flight11[moult_TO[11]:moult_TD[11],:], "12" => moult_flight12[moult_TO[12]:moult_TD[12],:])
        fullDat = Dict("1" => full_flight1[full_TO[1]:full_TD[1],:], "2" => full_flight2[full_TO[2]:full_TD[2],:], "3" => full_flight3[full_TO[3]:full_TD[3],:], "4" => full_flight4[full_TO[4]:full_TD[4],:], "5" => full_flight5[full_TO[5]:full_TD[5],:], "6" => full_flight6[full_TO[6]:full_TD[6],:], "7" => full_flight7[full_TO[7]:full_TD[7],:], "8" => full_flight8[full_TO[8]:full_TD[8],:], "9" => full_flight9[full_TO[9]:full_TD[9],:], "10" => full_flight10[full_TO[10]:full_TD[10],:], "11" => full_flight11[full_TO[11]:full_TD[11],:], "12" => full_flight12[full_TO[12]:full_TD[12],:], "13" => full_flight13[full_TO[13]:full_TD[13],:], "14" => full_flight14[full_TO[14]:full_TD[14],:])

        
#Define color-gradient palette
        perch_grad = [[0.12, 0.55, 0.36], [0.8, 0.53, 0.18], [0.18, 0.19, 0.56]]


#Define a function to plot time series of control parameters
function control_parameters_time(feathering::String, perch::String, graphpos::Int64)

        #group trials per feathering condition & perch height
                if feathering == "moult"
                        if perch == "high"
                                trials = [2, 3, 8, 9]
                                shade_wrist = perch_grad[3]
                                shade_tail = perch_grad[3]
                                shade_incidence = perch_grad[3]
                        elseif perch == "mid"
                                trials = [4, 5, 10, 11]
                                shade_wrist = perch_grad[2]
                                shade_tail = perch_grad[2]
                                shade_incidence = perch_grad[2]
                        elseif perch == "low"
                                trials = [1, 6, 7, 12]
                                shade_wrist = perch_grad[1]
                                shade_tail = perch_grad[1]
                                shade_incidence = perch_grad[1]
                        end
                elseif feathering == "full"
                        if perch == "high"
                                trials = [5, 7, 10, 11]
                                shade_wrist = perch_grad[3]
                                shade_tail = perch_grad[3]
                                shade_incidence = perch_grad[3]
                        elseif perch == "mid"
                                trials = [1, 4, 8, 9, 12, 13]
                                shade_wrist = perch_grad[2]
                                shade_tail = perch_grad[2]
                                shade_incidence = perch_grad[2]
                        elseif perch == "low"
                                trials = [2, 3, 6, 14]
                                shade_wrist = perch_grad[1]
                                shade_tail = perch_grad[1]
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

        #define function to find local maxima/minima
                function find_local_maxima(signal::Vector)
                        inds = Int[]
                        if length(signal) > 1
                                if signal[1] > signal[2]
                                        push!(inds, 1)
                                end
                                for i = 2:length(signal)-1
                                        if signal[i-1] < signal[i] > signal[i+1]
                                                push!(inds, i)
                                        end
                                end
                                if signal[end] > signal[end-1]
                                        push!(inds, length(signal))
                                end
                        end

                        return inds
                end                

                function find_local_minima(signal::Vector)
                        inds = Int[]
                        if length(signal) > 1
                                if signal[1] < signal[2]
                                        push!(inds, 1)
                                end
                                for i = 2:length(signal)-1
                                        if signal[i-1] > signal[i] < signal[i+1]
                                                push!(inds, i)
                                        end
                                end
                                if signal[end] < signal[end-1]
                                        push!(inds, length(signal))
                                end
                        end

                        return inds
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

        #calculate biomechanics variables: tail incidence angle, tail span and wrist span
                var0 = []; var1 = []; var2 = [];
                lim0 = []; lim1 = [];

                for trial = 1:ntrials

                        #raw data
                        beak_coords_raw = marker_coordinates(trials[trial], "beak")
                        R6l_coords_raw = marker_coordinates(trials[trial], "R6_l")
                        R6r_coords_raw = marker_coordinates(trials[trial], "R6_r")
                        R1_coords_raw = marker_coordinates(trials[trial], "R1")
                        wl_coords_raw = marker_coordinates(trials[trial], "wrist_l")
                        wr_coords_raw = marker_coordinates(trials[trial], "wrist_r")

                        #clean data
                        beak_coords_clean, beak_time = filter_data(beak_coords_raw)
                        R6l_coords_clean, R6l_time = filter_data(R6l_coords_raw)
                        R6r_coords_clean, R6r_time = filter_data(R6r_coords_raw)
                        R1_coords_clean, R1_time = filter_data(R1_coords_raw)
                        wl_coords_clean, wl_time = filter_data(wl_coords_raw)
                        wr_coords_clean, wr_time = filter_data(wr_coords_raw)

                        #transformed data
                        beak_coords = change_reference(beak_coords_clean)
                        R6l_coords = change_reference(R6l_coords_clean)
                        R6r_coords = change_reference(R6r_coords_clean)
                        R1_coords = change_reference(R1_coords_clean)
                        wl_coords = change_reference(wl_coords_clean)
                        wr_coords = change_reference(wr_coords_clean)

                        #export data of markers coordinates
                        outDat = hcat(beak_coords..., R6l_coords..., R6r_coords..., R1_coords..., wl_coords..., wr_coords...)
                        df = DataFrame(outDat, [:beak_x, :beak_y, :beak_z, :R6l_x, :R6l_y, :R6l_z, :R6r_x, :R6r_y, :R6r_z, :R1_x, :R1_y, :R1_z, :wl_x, :wl_y, :wl_z, :wr_x, :wr_y, :wr_z])
                        out_file = "../data/data-computed/markersCoords/$(feathering)/markersCoords_flight$(trials[trial]).csv"
                        # CSV.write(out_file, df)       #uncomment to save data file

                        #read data containing tail hinge coordinates (estimated with optimization code)
                        hinge_dat = readdlm("../data/data-computed/hingeCoords/real/$(feathering)/hingeCoords_flight$(trials[trial]).csv", ',', skipstart=1)
                        hinge_coords = [hinge_dat[:,1], hinge_dat[:,2], hinge_dat[:,3]]

                        #identify frames at which markers are lost
                        start_span = get_delimiting_frames([R6l_time, R6r_time])[1]
                        end_span = get_delimiting_frames([R6l_time, R6r_time])[2]
                        start_incidence = get_delimiting_frames([R1_time])[1]
                        end_incidence = get_delimiting_frames([R1_time])[2]

                        #1. Compute tail incidence angle (positive downward)
                        function compute_tail_incidence(method::String)

                                body_vec = reduce(hcat, (hinge_coords .- beak_coords))

                                if method == "plane"            #plane defined by hinge-R6r-R6l
                                        n_tail = normal_to_plane_3pts(hinge_coords, R6r_coords, R6l_coords)
                                        
                                        θ = acosd.((dot.(eachrow(n_tail), eachrow(body_vec))) ./ (norm.(eachrow(n_tail), 2) .* norm.(eachrow(body_vec), 2))) .- 90

                                elseif method == "axis"         #hinge-R1 axis projected into bird sagittal plane

                                        tail_vec = reduce(hcat, (R1_coords .- hinge_coords))
                                        z_inertial = [0.0, 0.0, 1.0]
                                        n_sag = normalize.(cross.(eachrow(body_vec), Ref(z_inertial)))  #reference normal (body-attached sagittal plane)
                                        crossp = cross.(eachrow(body_vec), eachrow(tail_vec))
                                        dotp = sum(body_vec .* tail_vec, dims=2)
                                        signed_area = dot.(crossp, n_sag)                               #project cross onto reference normal to get sign

                                        θ = -atan.(signed_area, dotp) .* 180 ./ π
                                end

                                return θ
                        end

                        θ_plane = compute_tail_incidence("plane")
                        θ_axis = compute_tail_incidence("axis")

                        tail_incidence = θ_axis         #read article (supplementary material) to see why θ_axis is preferred over θ_plane

                        push!(var0, tail_incidence)
                        push!(lim0, [start_incidence, end_incidence])


                        #2. Compute span (tail & wing)
                        tailspan = sqrt.((R6l_coords[1] .- R6r_coords[1]).^2 .+ (R6l_coords[2] .- R6r_coords[2]).^2 .+ (R6l_coords[3] .- R6r_coords[3]).^2)
                        wristspan = sqrt.((wl_coords[1] .- wr_coords[1]).^2 .+ (wl_coords[2] .- wr_coords[2]).^2 .+ (wl_coords[3] .- wr_coords[3]).^2)

                        push!(var1, tailspan)
                        push!(lim1, [start_span, end_span])

                        push!(var2, wristspan)


                        #Uncomment to extract values for statistical analysis (verify visually on the plots):
                                #A. Extract max and min wrist span per cycle
                        time_wrist_max = find_local_maxima(var2[trial])
                        # println("max amplitude of wrist span for flight $(trials[trial]): ", round.(var2[trial][time_wrist_max], digits=3))
                        time_wrist_min = find_local_minima(var2[trial])
                        # println("min amplitude of wrist span for flight $(trials[trial]): ", round.(var2[trial][time_wrist_min], digits=3))

                                #B. Extract max tail incidence angle just after takeoff (~ 0.2 < t* < 0.3) --> 1st peak
                        max_ind_TO = maximum(tail_incidence[120:180])
                        # println(max_ind_TO)
                        
                                #C. Extract mean value and standard deviation of tail incidence angle during the flapping phase (~ 1st peak < t* < 0.9)
                        flap_frames = 120+argmax(tail_incidence[120:180]):540
                        mean_ind_flap = mean(tail_incidence[flap_frames])
                        # println(mean_ind_flap)

                                #D. Extract max tail incidence just before touchdown (~ t* > 0.9)
                        max_ind_TD = maximum(tail_incidence[540:end])
                        # println(max_ind_TD)

                end

        #compute the mean value of all trials, 'avg', and two standard deviations, 'sdv'
                avg0 = mean(var0, dims=1)[1]
                avg1 = mean(var1, dims=1)[1]
                avg2 = mean(var2, dims=1)[1]
                
                sdv0 = std(var0)*1.96
                sdv1 = std(var1)*1.96
                sdv2 = std(var2)*1.96

        #define the time range to compute the mean value: most restrictive between trials (from the highest lower limit to the lowest higher limit)
                lower0, upper0 = maximum(first, lim0), minimum(last, lim0)
                lower1, upper1 = maximum(first, lim1), minimum(last, lim1)

        #extra calculations. Uncomment to print values.
                #A. Compute mean value and standard deviation (2SD) of tail incidence angle during the flapping phase of the flight (from 1st peak to t*=0.9)
                flap_frames = 120+argmax(avg0[120:180]):540
                flap_time = range_time[flap_frames]
                mean_flap = mean(avg0[flap_frames])
                sd_flap = stdm(avg0[flap_frames], mean_flap)*1.96
                # println("Mean tail incidence angle for "*"$(feathering) tail"*" and "*"$(perch) perch"*" is: ", mean_flap, " deg")

                #B1. Compute mean value and standard deviation (2SD) of tail span during the second half of the flight (t*>0.5)
                mean_2half = mean(avg1[round(Int,length(range_time)/2):upper1])
                sd_2half = stdm(avg1[round(Int,length(range_time)/2):upper1], mean_2half)*1.96
                # println("Mean tail span ± 2SD for "*"$(feathering) tail"*" and "*"$(perch) perch"*" is: ", mean_2half, " ± ", sd_2half, " m")
                
                #B2. Compute relative SD (RSD) during the second half of the flight (t*>0.5): RSD = (Standard Deviation / Mean) * 100
                rsd_2half = (sd_2half/1.96)/mean_2half*100
                # println("RSD for "*"$(feathering) tail"*" and "*"$(perch) perch"*" is: ", round(rsd_2half, digits=1), " %")

                #C. Compute maximum mean value and standard deviation (2SD) of wrist span per cycle
                avg2_max = find_local_maxima(avg2)
                avg2_min = find_local_minima(avg2)
                # println("max amplitude of wrist span: ", round.(avg2[avg2_max], digits=3))
                # println("min amplitude of wrist span: ", round.(avg2[avg2_min], digits=3))
                # println("wingbeat amplitude (max - min): ", round.(avg2[avg2_max] - avg2[avg2_min], digits=3))


        #plot data
                alpha_custom = 0.25
                sizedef = 16

          ##Figure 3: Wrist span
                figure("Figure 3", figsize=[9,6])
                subp = subplot(3, 1, Int((graphpos+1)/2))
                subplots_adjust(left=0.12, right=0.97, bottom=0.15, top=0.95)
                
                #---Axis
                xmin = 0
                xmax = 1
                xlim(xmin, xmax)
                xtickmin = 0
                xtickmax = 1
                xticks(xtickmin:0.25:xtickmax, fontsize=sizedef, ["0", "0.25", "0.5", "0.75", "1"])
                tick_params(axis="x", direction="in")

                ymin = 0.05
                ymax = 0.55
                ylim(ymin, ymax)
                ytickmin = 0.1
                ytickmax = 0.5
                yticks(ytickmin:0.2:ytickmax, fontsize=sizedef)
                tick_params(axis="y", direction="in")

                subp.spines["bottom"].set_visible(false) 
                subp.spines["left"].set_visible(false)
                subp.spines["top"].set_visible(false) 
                subp.spines["right"].set_visible(false)
                subp.plot([0, 0], [ytickmin, ytickmax], color="black", linewidth=1.0, clip_on=false, transform=subp.get_yaxis_transform())

                #only display x-axis on bottom subplot
                if perch == "low"
                        xlabel("\n t*", fontsize=sizedef)
                        subp.spines["bottom"].set_visible(true)
                        subp.plot([xtickmin, xtickmax], [0, 0], color="black", linewidth=1.0, clip_on=false, transform=subp.get_xaxis_transform())                 
                elseif perch == "mid"
                        ylabel("Wrist span [m] \n", fontsize=sizedef)
                        subp.set_xticks([])
                elseif perch == "high"
                        subp.set_xticks([])
                end

                #---Curves
                if feathering == "moult"
                        plot(range_time, avg2, color=shade_wrist, "--", linewidth=2)
                        plot(range_time, var2[1], color=shade_wrist, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var2[2], color=shade_wrist, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var2[3], color=shade_wrist, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var2[4], color=shade_wrist, "--", linewidth=1, alpha=alpha_custom)
                        plt.text(0.92, 0.12, L"n_m = "*"$(ntrials)")
                elseif feathering == "full"
                        plot(range_time, avg2, color=shade_wrist, "-", linewidth=2)
                        plot(range_time, var2[1], color=shade_wrist, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var2[2], color=shade_wrist, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var2[3], color=shade_wrist, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var2[4], color=shade_wrist, "-", linewidth=1, alpha=alpha_custom)
                        plt.text(0.92, 0.48, L"n_f = "*"$(ntrials)")
                        if perch == "mid"
                                plot(range_time, var2[5], color=shade_wrist, "-", linewidth=1, alpha=alpha_custom)
                                plot(range_time, var2[6], color=shade_wrist, "-", linewidth=1, alpha=alpha_custom)
                        end
                end
                
                #---Legend
                legend(loc="lower right", 
                        fontsize=sizedef+2,
                        ncols = 1, 
                        handlelength=1.75,
                        handletextpad=0.5,
                        frameon=false)

          ##Figure 4a: Tail span
                figure("Figure 4", figsize=[18,6])
                subl = subplot(3, 2, graphpos)
                
                #---Axis
                xmin = 0
                xmax = 1
                xlim(xmin, xmax)
                xtickmin = 0
                xtickmax = 1
                xticks(xtickmin:0.25:xtickmax, fontsize=sizedef, ["0", "0.25", "0.5", "0.75", "1"])
                tick_params(axis="x", direction="in")

                ymin = 0.1
                ymax = 0.5
                ylim(ymin, ymax)
                ytickmin = 0.2
                ytickmax = 0.4
                yticks(ytickmin:0.1:ytickmax, fontsize=sizedef)
                tick_params(axis="y", direction="in")

                subl.spines["bottom"].set_visible(false) 
                subl.spines["left"].set_visible(false)
                subl.spines["top"].set_visible(false) 
                subl.spines["right"].set_visible(false)
                subl.plot([0, 0], [ytickmin, ytickmax], color="black", linewidth=1.0, clip_on=false, transform=subl.get_yaxis_transform())

                #only display x-axis on bottom subplot
                if perch == "low"
                        xlabel("\n t*\n\n(a)", fontsize=sizedef)
                        subl.spines["bottom"].set_visible(true)
                        subl.plot([xtickmin, xtickmax], [0, 0], color="black", linewidth=1.0, clip_on=false, transform=subl.get_xaxis_transform())                     
                elseif perch == "mid"
                        ylabel("Tail span [m] \n", fontsize=sizedef)
                        subl.set_xticks([])
                elseif perch == "high"
                        subl.set_xticks([])
                end

                #---Curves
                if feathering == "moult"
                        plot(range_time[lower1:upper1], avg1[lower1:upper1], color=shade_tail, "--", linewidth=2)
                        plot(range_time[lim1[1][1]:lim1[1][2]], var1[1][lim1[1][1]:lim1[1][2]], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim1[2][1]:lim1[2][2]], var1[2][lim1[2][1]:lim1[2][2]], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim1[3][1]:lim1[3][2]], var1[3][lim1[3][1]:lim1[3][2]], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim1[4][1]:lim1[4][2]], var1[4][lim1[4][1]:lim1[4][2]], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plt.text(0.88, 0.25, L"n_m = "*"$(ntrials)")
                elseif feathering == "full"
                        plot(range_time[lower1:upper1], avg1[lower1:upper1], color=shade_tail, "-", linewidth=2)
                        plot(range_time[lim1[1][1]:lim1[1][2]], var1[1][lim1[1][1]:lim1[1][2]], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim1[2][1]:lim1[2][2]], var1[2][lim1[2][1]:lim1[2][2]], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim1[3][1]:lim1[3][2]], var1[3][lim1[3][1]:lim1[3][2]], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim1[4][1]:lim1[4][2]], var1[4][lim1[4][1]:lim1[4][2]], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plt.text(0.88, 0.45, L"n_f = "*"$(ntrials)")
                        if perch == "mid"
                                plot(range_time[lim1[5][1]:lim1[5][2]], var1[5][lim1[5][1]:lim1[5][2]], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                                plot(range_time[lim1[6][1]:lim1[6][2]], var1[6][lim1[6][1]:lim1[6][2]], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        end
                end

          ##Figure 4b: Tail incidence angle
                figure("Figure 4", figsize=[18,6])
                subr = subplot(3, 2, graphpos+1)
                subplots_adjust(left=0.08, right=0.92, bottom=0.15, top=0.95, wspace=0.1)

                #---Axis
                xmin = 0
                xmax = 1
                xlim(xmin, xmax)
                xtickmin = 0
                xtickmax = 1
                xticks(xtickmin:0.25:xtickmax, fontsize=sizedef, ["0", "0.25", "0.5", "0.75", "1"])
                tick_params(axis="x", direction="in")

                ymin = -90
                ymax = 90
                ylim(ymin, ymax)
                ytickmin = -45
                ytickmax = 90
                yticks(ytickmin:45:ytickmax, fontsize=sizedef)
                tick_params(axis="y", direction="in")
                subr.yaxis.tick_right()

                subr.spines["bottom"].set_visible(false) 
                subr.spines["left"].set_visible(false)
                subr.spines["top"].set_visible(false) 
                subr.spines["right"].set_visible(false)
                subr.plot([1, 1], [ytickmin, ytickmax], color="black", linewidth=1.0, clip_on=false, transform=subr.get_yaxis_transform())

                #only display x-axis on bottom subplot
                if perch == "low"
                        xlabel("\n t*\n\n(b)", fontsize=sizedef)
                        subr.spines["bottom"].set_visible(true)
                        subr.plot([xtickmin, xtickmax], [0, 0], color="black", linewidth=1.0, clip_on=false, transform=subr.get_xaxis_transform())                     
                elseif perch == "mid"
                        subr.set_xticks([])
                        subr.yaxis.set_label_position("right")
                        ylabel("\n Tail incidence "*L"[^{\circ}]", fontsize=sizedef)
                elseif perch == "high"
                        subr.set_xticks([])
                end

                #---Curves
                plot([0,1], [0,0], "--k", linewidth=1)

                if feathering == "moult"
                        plot(range_time[lower0:upper0], avg0[lower0:upper0], color=shade_incidence, "--", linewidth=2)
                        plot(range_time[lim0[1][1]:lim0[1][2]], var0[1][lim0[1][1]:lim0[1][2]], color=shade_incidence, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim0[2][1]:lim0[2][2]], var0[2][lim0[2][1]:lim0[2][2]], color=shade_incidence, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim0[3][1]:lim0[3][2]], var0[3][lim0[3][1]:lim0[3][2]], color=shade_incidence, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim0[4][1]:lim0[4][2]], var0[4][lim0[4][1]:lim0[4][2]], color=shade_incidence, "--", linewidth=1, alpha=alpha_custom)
                        plt.text(0.88, -40, L"n_m = "*"$(ntrials)")
                        # plot([flap_time[1], flap_time[end]], [mean_flap, mean_flap], "--k", linewidth=2)
                elseif feathering == "full"
                        plot(range_time[lower0:upper0], avg0[lower0:upper0], color=shade_incidence, "-", linewidth=2)
                        plot(range_time[lim0[1][1]:lim0[1][2]], var0[1][lim0[1][1]:lim0[1][2]], color=shade_incidence, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim0[2][1]:lim0[2][2]], var0[2][lim0[2][1]:lim0[2][2]], color=shade_incidence, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim0[3][1]:lim0[3][2]], var0[3][lim0[3][1]:lim0[3][2]], color=shade_incidence, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim0[4][1]:lim0[4][2]], var0[4][lim0[4][1]:lim0[4][2]], color=shade_incidence, "-", linewidth=1, alpha=alpha_custom)
                        plt.text(0.88, 80, L"n_f = "*"$(ntrials)")
                        # plot([flap_time[1], flap_time[end]], [mean_flap, mean_flap], "-k", linewidth=2)
                        if perch == "mid"
                                plot(range_time[lim0[5][1]:lim0[5][2]], var0[5][lim0[5][1]:lim0[5][2]], color=shade_incidence, "-", linewidth=1, alpha=alpha_custom)
                                plot(range_time[lim0[6][1]:lim0[6][2]], var0[6][lim0[6][1]:lim0[6][2]], color=shade_incidence, "-", linewidth=1, alpha=alpha_custom)
                        end
                end

          ##Figure S4 (supplementary material): Tail span during 2nd half of the flight
                figure("Figure S4", figsize=[12,4])

                #Full
                subl = subplot(3, 2, graphpos)

                #---Axis
                xmin = 0.5
                xmax = 1
                xlim(xmin, xmax)
                xtickmin = 0.5
                xtickmax = 1
                xticks(xtickmin:0.25:xtickmax, fontsize=sizedef, ["0.5", "0.75", "1"])
                tick_params(axis="x", direction="in")

                ymin = 0.15
                ymax = 0.55
                ylim(ymin, ymax)
                ytickmin = 0.2
                ytickmax = 0.5
                yticks(ytickmin:0.1:ytickmax, fontsize=sizedef)
                tick_params(axis="y", direction="in")

                subl.spines["bottom"].set_visible(false) 
                subl.spines["left"].set_visible(false)
                subl.spines["top"].set_visible(false) 
                subl.spines["right"].set_visible(false)
                subl.plot([0, 0], [ytickmin, ytickmax], color="black", linewidth=1.0, clip_on=false, transform=subl.get_yaxis_transform())

                #only display x-axis on bottom subplot
                if perch == "low"
                        xlabel("\n t*\n\n(a)", fontsize=sizedef)
                        subl.spines["bottom"].set_visible(true)
                        subl.plot([xtickmin, xtickmax], [0, 0], color="black", linewidth=1.0, clip_on=false, transform=subl.get_xaxis_transform())                     
                elseif perch == "mid"
                        ylabel("Tail span [m] \n", fontsize=sizedef)
                        subl.set_xticks([])
                elseif perch == "high"
                        subl.set_xticks([])
                end

                #---Curves
                if feathering == "full"
                        plot(range_time[lower1:upper1], avg1[lower1:upper1], color=shade_tail, "-", linewidth=2)
                        plot(range_time[lim1[1][1]:lim1[1][2]], var1[1][lim1[1][1]:lim1[1][2]], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim1[2][1]:lim1[2][2]], var1[2][lim1[2][1]:lim1[2][2]], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim1[3][1]:lim1[3][2]], var1[3][lim1[3][1]:lim1[3][2]], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim1[4][1]:lim1[4][2]], var1[4][lim1[4][1]:lim1[4][2]], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plt.text(0.55, 0.44, "RSD = "*string(round((sd_2half/1.96)/mean_2half*100, digits=1))*"% ("*L"n"*"=$(ntrials))")
                        if perch == "mid"
                                plot(range_time[lim1[5][1]:lim1[5][2]], var1[5][lim1[5][1]:lim1[5][2]], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                                plot(range_time[lim1[6][1]:lim1[6][2]], var1[6][lim1[6][1]:lim1[6][2]], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        end
                        plot([range_time[round(Int,length(range_time)/2)], range_time[upper1]], [mean_2half, mean_2half], "-k", linewidth=2)
                        fill_between(range_time[round(Int,length(range_time)/2):upper1], mean_2half, mean_2half .+ sd_2half, color=shade_tail, alpha=0.2)
                        fill_between(range_time[round(Int,length(range_time)/2):upper1], mean_2half, mean_2half .- sd_2half, color=shade_tail, alpha=0.2)
                end

                #Moult
                subr = subplot(3, 2, graphpos+1)

                #---Axis
                xmin = 0.5
                xmax = 1
                xlim(xmin, xmax)
                xtickmin = 0.5
                xtickmax = 1
                xticks(xtickmin:0.25:xtickmax, fontsize=sizedef, ["0.5", "0.75", "1"])
                tick_params(axis="x", direction="in")

                ymin = 0.15
                ymax = 0.55
                ylim(ymin, ymax)
                ytickmin = 0.2
                ytickmax = 0.5
                yticks(ytickmin:0.1:ytickmax, fontsize=sizedef)
                tick_params(axis="y", direction="in")
                subr.yaxis.tick_right()

                subr.spines["bottom"].set_visible(false) 
                subr.spines["left"].set_visible(false)
                subr.spines["top"].set_visible(false) 
                subr.spines["right"].set_visible(false)
                subr.plot([1, 1], [ytickmin, ytickmax], color="black", linewidth=1.0, clip_on=false, transform=subr.get_yaxis_transform())

                #only display x-axis on bottom subplot
                if perch == "low"
                        xlabel("\n t*\n\n(b)", fontsize=sizedef)
                        subr.spines["bottom"].set_visible(true)
                        subr.plot([xtickmin, xtickmax], [0, 0], color="black", linewidth=1.0, clip_on=false, transform=subr.get_xaxis_transform())                     
                elseif perch == "mid"
                        subr.set_xticks([])
                        subr.yaxis.set_label_position("right")
                        ylabel("\n Tail span [m]", fontsize=sizedef)
                elseif perch == "high"
                        subr.set_xticks([])
                end

                #---Curves
                if feathering == "moult"
                        plot(range_time[lower1:upper1], avg1[lower1:upper1], color=shade_tail, "--", linewidth=2)
                        plot(range_time[lim1[1][1]:lim1[1][2]], var1[1][lim1[1][1]:lim1[1][2]], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim1[2][1]:lim1[2][2]], var1[2][lim1[2][1]:lim1[2][2]], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim1[3][1]:lim1[3][2]], var1[3][lim1[3][1]:lim1[3][2]], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time[lim1[4][1]:lim1[4][2]], var1[4][lim1[4][1]:lim1[4][2]], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plt.text(0.55, 0.4, "RSD = "*string(round((sd_2half/1.96)/mean_2half*100, digits=1))*"% ("*L"n"*"=$(ntrials))")
                        plot([range_time[round(Int,length(range_time)/2)], range_time[upper1]], [mean_2half, mean_2half], "--k", linewidth=2)
                        fill_between(range_time[round(Int,length(range_time)/2):upper1], mean_2half, mean_2half .+ sd_2half, color=shade_tail, alpha=0.2)
                        fill_between(range_time[round(Int,length(range_time)/2):upper1], mean_2half, mean_2half .- sd_2half, color=shade_tail, alpha=0.2)
                end
end

control_parameters_time("full", "high", 1)
control_parameters_time("full", "mid", 3)
control_parameters_time("full", "low", 5)
control_parameters_time("moult", "high", 1)
control_parameters_time("moult", "mid", 3)
control_parameters_time("moult", "low", 5)
