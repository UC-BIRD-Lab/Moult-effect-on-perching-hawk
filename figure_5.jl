"""
This code reproduces figure 5 from the article
"Tuning for feather loss: wing–tail kinematic adjustments of a moulting red-tailed hawk during perching flight".

Input:
Download dataset from https://doi.org/10.6084/m9.figshare.30370573
(modify the path to where you save this script).

Output:
Frequency spectra of control parameters (wrist span, tail span and tail incidence angle).
"""

using DelimitedFiles, CSV, Dierckx, LinearAlgebra, Statistics, FFTW, PyPlot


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


#Define a function to plot frequency spectra of control parameters
function control_parameters_freq(feathering::String, perch::String)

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

        #define functions to create an Nx3 matrix of coordinates (x-y-z for beak, R1, R6_l and R6_r)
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

                        # fit splines and evaluate them in the normalized time range (0 to 1 with selected discretization step)
                        spline_x = Spline1D(clean_t, clean_x; k = 3)
                        spline_y = Spline1D(clean_t, clean_y; k = 3)
                        spline_z = Spline1D(clean_t, clean_z; k = 3)

                        out_x = evaluate(spline_x, range_time)
                        out_y = evaluate(spline_y, range_time)
                        out_z = evaluate(spline_z, range_time)

                        # store time of first and last data points (each marker has a different number of valid frames)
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

        #calculate biomechanics variables in frequency domain: tail incidence angle, tail span and wrist span
                freq = [];
                sgn0 = []; sgn1 = []; sgn2 = [];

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


                        #2. Compute span (tail & wing)
                        tailspan = sqrt.((R6l_coords[1] .- R6r_coords[1]).^2 .+ (R6l_coords[2] .- R6r_coords[2]).^2 .+ (R6l_coords[3] .- R6r_coords[3]).^2)
                        wristspan = sqrt.((wl_coords[1] .- wr_coords[1]).^2 .+ (wl_coords[2] .- wr_coords[2]).^2 .+ (wl_coords[3] .- wr_coords[3]).^2)


                        #3. Compute Fast Fourier Transform
                        t0 = range_time[1]              # Start time 
                        fs = length(range_time)         # Sampling rate (Hz)
                        tmax = range_time[end]          # End time    

                        t_range = collect(range(t0, tmax, length=fs));

                        freq_range = fftfreq(length(t_range), fs) |> fftshift

                        signal0 = zeros(length(t_range))
                        signal0[start_incidence:end_incidence] = tail_incidence[start_incidence:end_incidence]
                        signal1 = tailspan
                        signal2 = wristspan

                        F0 = fft(signal0) |> fftshift                       
                        F1 = fft(signal1) |> fftshift
                        F2 = fft(signal2) |> fftshift

                        F0 = F0/fs
                        F1 = F1/fs
                        F2 = F2/fs

                        #display only positive frequencies
                        freq_range_sing = freq_range[Int(fs/2)+1:end]

                        F0_sing = F0[Int(fs/2)+1:end]
                        F0_sing[2:end-1] = 2*F0_sing[2:end-1]
                        F1_sing = F1[Int(fs/2)+1:end]
                        F1_sing[2:end-1] = 2*F1_sing[2:end-1]
                        F2_sing = F2[Int(fs/2)+1:end]
                        F2_sing[2:end-1] = 2*F2_sing[2:end-1]

                        #show only first 15 frequencies (plus 0 Hz)
                        push!(freq, freq_range_sing[1:16])
                        push!(sgn0, F0_sing[1:16])
                        push!(sgn1, F1_sing[1:16])
                        push!(sgn2, F2_sing[1:16])

                end


        #plot data
                alpha_custom = 0.25
                ind_mark_size = 5
                avg_mark_size = 10
                line_width = 1.25
                sizedef = 30
                cap_size = 4

          ##Figure 5a: FFT of wrist span (amplitude)
                figure("Figure 5a", figsize=[9,6])
                sub1l = subplot(1, 1, 1)
                subplots_adjust(left=0.15, right=0.9, bottom=0.1, top=0.95)

                #---Axis
                axis([0, 15, -0.02, 0.4])

                xlim(-1, 15)
                xticks(0:5:15, fontsize=sizedef)
                sub1l.tick_params(axis="x", direction="in")
                xlabel("f [Hz]", fontsize=sizedef)

                ylim(-0.02, 0.4)
                yticks(0:0.1:0.4, fontsize=sizedef)
                sub1l.tick_params(axis="y", direction="in")
                ylabel("amplitude [m]\n", fontsize=sizedef)

                sub1l.spines["bottom"].set_visible(true)
                sub1l.spines["left"].set_visible(true)
                sub1l.spines["top"].set_visible(false)
                sub1l.spines["right"].set_visible(false)

                #---Curves
                amp_sgn2 = map(x -> abs.(x), sgn2)
                avg_amp_sgn2 = mean(amp_sgn2, dims=1)[1]
                sd_amp_sgn2 = 1.96*std(amp_sgn2)

                if feathering == "moult"
                        if perch == "low"
                                plot(freq, amp_sgn2, ms=ind_mark_size, "s", markeredgecolor=perch_grad[1], markerfacecolor=[1,1,1], markeredgewidth=1, alpha=alpha_custom)
                                errorbar(freq[1], avg_amp_sgn2, yerr=sd_amp_sgn2, ms=avg_mark_size, fmt="s", markeredgecolor=perch_grad[1], markerfacecolor=[1,1,1], markeredgewidth=1.5, ecolor=perch_grad[1], capsize=cap_size, clip_on=false)
                                #Write to file
                                mat = vcat([freq[1] amp_sgn2[1] amp_sgn2[2] amp_sgn2[3] amp_sgn2[4] avg_amp_sgn2])
                                f = open("../data/data-computed/FFT/amp_wristspan_moult_low", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        elseif perch == "mid"
                                plot(freq, amp_sgn2, ms=ind_mark_size, "s", markeredgecolor=perch_grad[2], markerfacecolor=[1,1,1], markeredgewidth=1, alpha=alpha_custom)
                                errorbar(freq[1], avg_amp_sgn2, yerr=sd_amp_sgn2, ms=avg_mark_size, fmt="s", markeredgecolor=perch_grad[2], markerfacecolor=[1,1,1], markeredgewidth=1.5, ecolor=perch_grad[2], capsize=cap_size, clip_on=false)
                                #Write to file
                                mat = vcat([freq[1] amp_sgn2[1] amp_sgn2[2] amp_sgn2[3] amp_sgn2[4] avg_amp_sgn2])
                                f = open("../data/data-computed/FFT/amp_wristspan_moult_mid", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        elseif perch == "high"
                                plot(freq, amp_sgn2, ms=ind_mark_size, "s", markeredgecolor=perch_grad[3], markerfacecolor=[1,1,1], markeredgewidth=1, alpha=alpha_custom)
                                errorbar(freq[1], avg_amp_sgn2, yerr=sd_amp_sgn2, ms=avg_mark_size, fmt="s", markeredgecolor=perch_grad[3], markerfacecolor=[1,1,1], markeredgewidth=1.5, ecolor=perch_grad[3], capsize=cap_size, clip_on=false)
                                #Write to file
                                mat = vcat([freq[1] amp_sgn2[1] amp_sgn2[2] amp_sgn2[3] amp_sgn2[4] avg_amp_sgn2])
                                f = open("../data/data-computed/FFT/amp_wristspan_moult_high", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        end

                elseif feathering == "full"
                        if perch == "low"
                                plot(freq, amp_sgn2, ms=ind_mark_size, "s", color=perch_grad[1], markeredgecolor="k", alpha=alpha_custom)
                                errorbar(freq[1], avg_amp_sgn2, yerr=sd_amp_sgn2, ms=avg_mark_size, fmt="s", color=perch_grad[1], markeredgecolor="k", ecolor=perch_grad[1], capsize=cap_size, clip_on=false)
                                #Write to file
                                mat = vcat([freq[1] amp_sgn2[1] amp_sgn2[2] amp_sgn2[3] amp_sgn2[4] avg_amp_sgn2])
                                f = open("../data/data-computed/FFT/amp_wristspan_full_low", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        elseif perch == "mid"
                                plot(freq, amp_sgn2, ms=ind_mark_size, "s", color=perch_grad[2], markeredgecolor="k", alpha=alpha_custom)
                                errorbar(freq[1], avg_amp_sgn2, yerr=sd_amp_sgn2, ms=avg_mark_size, fmt="s", color=perch_grad[2], markeredgecolor="k", ecolor=perch_grad[2], capsize=cap_size, clip_on=false)
                                #Write to file
                                mat = vcat([freq[1] amp_sgn2[1] amp_sgn2[2] amp_sgn2[3] amp_sgn2[4] amp_sgn2[5] amp_sgn2[6] avg_amp_sgn2])
                                f = open("../data/data-computed/FFT/amp_wristspan_full_mid", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "flight5 \t", "flight6 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        elseif perch == "high"
                                plot(freq, amp_sgn2, ms=ind_mark_size, "s", color=perch_grad[3], markeredgecolor="k", alpha=alpha_custom)
                                errorbar(freq[1], avg_amp_sgn2, yerr=sd_amp_sgn2, ms=avg_mark_size, fmt="s", color=perch_grad[3], markeredgecolor="k", ecolor=perch_grad[3], capsize=cap_size, clip_on=false)
                                #Write to file
                                mat = vcat([freq[1] amp_sgn2[1] amp_sgn2[2] amp_sgn2[3] amp_sgn2[4] avg_amp_sgn2])
                                f = open("../data/data-computed/FFT/amp_wristspan_full_high", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        end
                end

                #---Legend
                L2D = PyPlot.matplotlib.lines.Line2D
                custom_markers = [L2D([0], [0], marker="s", linestyle="-", color="k", markersize=avg_mark_size),
                                L2D([0], [0], marker="s", linestyle="--", color="k", markerfacecolor=[1,1,1], markeredgecolor="k", markersize=avg_mark_size)]

                legend(loc="upper right", 
                        fontsize=sizedef,
                        ncols = 1, 
                        handlelength=2.4,
                        handletextpad=0.5,
                        custom_markers, ["Full", "Moult"],
                        frameon=false)

                ax = gca()
                ax.tick_params(axis="x", which="major", length=10)
                ax.tick_params(axis="y", which="major", length=10)
                ax.spines["bottom"].set_bounds(0, 15)
                ax.spines["left"].set_bounds(0, 0.4)

          ##Figure 5b: FFT of tail span (amplitude)
                figure("Figure 5b", figsize=[9,6])
                sub2l = subplot(1, 1, 1)
                subplots_adjust(left=0.15, right=0.9, bottom=0.1, top=0.95)

                #---Axis
                axis([0, 15, -0.02, 0.4])

                xlim(-1, 15)
                xticks(0:5:15, fontsize=sizedef)
                sub2l.tick_params(axis="x", direction="in")
                xlabel("f [Hz]", fontsize=sizedef)

                ylim(-0.02, 0.4)
                yticks(0:0.1:0.4, fontsize=sizedef)
                sub2l.tick_params(axis="y", direction="in")
                ylabel("amplitude [m]\n", fontsize=sizedef)

                sub2l.spines["bottom"].set_visible(true)
                sub2l.spines["left"].set_visible(true)
                sub2l.spines["top"].set_visible(false)
                sub2l.spines["right"].set_visible(false)

                #---Curves
                amp_sgn1 = map(x -> abs.(x), sgn1)
                avg_amp_sgn1 = mean(amp_sgn1, dims=1)[1]
                sd_amp_sgn1 = 1.96*std(amp_sgn1)

                #print the dominant frequency and corresponding amplitude (for statistical analysis)
                println("\n -- Case "*feathering*" hawk - "*perch*" perch -- \n",
                        "\t Dominant frequency component for tail span: ", 
                        "\n\t\t", argmax([amp_sgn1[1][5] amp_sgn1[1][6]])[2] +3, " Hz", 
                        "\n\t\t", argmax([amp_sgn1[2][5] amp_sgn1[2][6]])[2] +3, " Hz", 
                        "\n\t\t", argmax([amp_sgn1[3][5] amp_sgn1[3][6]])[2] +3, " Hz", 
                        "\n\t\t", argmax([amp_sgn1[4][5] amp_sgn1[4][6]])[2] +3, " Hz",
                        # "\n\t\t", argmax([amp_sgn1[5][5] amp_sgn1[5][6]])[2] +3, " Hz",
                        # "\n\t\t", argmax([amp_sgn1[6][5] amp_sgn1[6][6]])[2] +3, " Hz",
                        "")

                println("\t Amplitude of tail span for dominant frequency: ", 
                        "\n\t\t", round(maximum([amp_sgn1[1][5] amp_sgn1[1][6]]), digits=3), " m", 
                        "\n\t\t", round(maximum([amp_sgn1[2][5] amp_sgn1[2][6]]), digits=3), " m", 
                        "\n\t\t", round(maximum([amp_sgn1[3][5] amp_sgn1[3][6]]), digits=3), " m", 
                        "\n\t\t", round(maximum([amp_sgn1[4][5] amp_sgn1[4][6]]), digits=3), " m",
                        # "\n\t\t", round(maximum([amp_sgn1[5][5] amp_sgn1[5][6]]), digits=3), " m",
                        # "\n\t\t", round(maximum([amp_sgn1[6][5] amp_sgn1[6][6]]), digits=3), " m",
                        "")

                if feathering == "moult"
                        if perch == "low"
                                plot(freq, amp_sgn1, ms=ind_mark_size, "^", markeredgecolor=perch_grad[1], markerfacecolor=[1,1,1], markeredgewidth=1, alpha=alpha_custom)
                                plot(freq[1], avg_amp_sgn1, ms=avg_mark_size, "^", markeredgecolor=perch_grad[1], markerfacecolor=[1,1,1], markeredgewidth=1.5, clip_on=false)
                                errorbar(freq[1], avg_amp_sgn1, yerr=sd_amp_sgn1, ms=avg_mark_size, fmt="^", markeredgecolor=perch_grad[1], markerfacecolor=[1,1,1], markeredgewidth=1.5, ecolor=perch_grad[1], capsize=cap_size)
                                #Write to file
                                mat = vcat([freq[1] amp_sgn1[1] amp_sgn1[2] amp_sgn1[3] amp_sgn1[4] avg_amp_sgn1])
                                f = open("../data/data-computed/FFT/amp_tailspan_moult_low", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        elseif perch == "mid"
                                plot(freq, amp_sgn1, ms=ind_mark_size, "^", markeredgecolor=perch_grad[2], markerfacecolor=[1,1,1], markeredgewidth=1, alpha=alpha_custom)
                                plot(freq[1], avg_amp_sgn1, ms=avg_mark_size, "^", markeredgecolor=perch_grad[2], markerfacecolor=[1,1,1], markeredgewidth=1.5, clip_on=false)
                                errorbar(freq[1], avg_amp_sgn1, yerr=sd_amp_sgn1, ms=avg_mark_size, fmt="^", markeredgecolor=perch_grad[2], markerfacecolor=[1,1,1], markeredgewidth=1.5, ecolor=perch_grad[2], capsize=cap_size)
                                #Write to file
                                mat = vcat([freq[1] amp_sgn1[1] amp_sgn1[2] amp_sgn1[3] amp_sgn1[4] avg_amp_sgn1])
                                f = open("../data/data-computed/FFT/amp_tailspan_moult_mid", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        elseif perch == "high"
                                plot(freq, amp_sgn1, ms=ind_mark_size, "^", markeredgecolor=perch_grad[3], markerfacecolor=[1,1,1], markeredgewidth=1, alpha=alpha_custom)
                                plot(freq[1], avg_amp_sgn1, ms=avg_mark_size, "^", markeredgecolor=perch_grad[3], markerfacecolor=[1,1,1], markeredgewidth=1.5, clip_on=false)
                                errorbar(freq[1], avg_amp_sgn1, yerr=sd_amp_sgn1, ms=avg_mark_size, fmt="^", markeredgecolor=perch_grad[3], markerfacecolor=[1,1,1], markeredgewidth=1.5, ecolor=perch_grad[3], capsize=cap_size)
                                #Write to file
                                mat = vcat([freq[1] amp_sgn1[1] amp_sgn1[2] amp_sgn1[3] amp_sgn1[4] avg_amp_sgn1])
                                f = open("../data/data-computed/FFT/amp_tailspan_moult_high", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        end

                elseif feathering == "full"
                        if perch == "low"
                                plot(freq, amp_sgn1, ms=ind_mark_size, "^", color=perch_grad[1], markeredgecolor="k", alpha=alpha_custom)
                                plot(freq[1], avg_amp_sgn1, ms=avg_mark_size, "^", color=perch_grad[1], markeredgecolor="k", clip_on=false)
                                errorbar(freq[1], avg_amp_sgn1, yerr=sd_amp_sgn1, ms=avg_mark_size, fmt="^", color=perch_grad[1], markeredgecolor="k", ecolor=perch_grad[1], capsize=cap_size)
                                #Write to file
                                mat = vcat([freq[1] amp_sgn1[1] amp_sgn1[2] amp_sgn1[3] amp_sgn1[4] avg_amp_sgn1])
                                f = open("../data/data-computed/FFT/amp_tailspan_full_low", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        elseif perch == "mid"
                                plot(freq, amp_sgn1, ms=ind_mark_size, "^", color=perch_grad[2], markeredgecolor="k", alpha=alpha_custom)
                                plot(freq[1], avg_amp_sgn1, ms=avg_mark_size, "^", color=perch_grad[2], markeredgecolor="k", clip_on=false)
                                errorbar(freq[1], avg_amp_sgn1, yerr=sd_amp_sgn1, ms=avg_mark_size, fmt="^", color=perch_grad[2], markeredgecolor="k", ecolor=perch_grad[2], capsize=cap_size)
                                #Write to file
                                mat = vcat([freq[1] amp_sgn1[1] amp_sgn1[2] amp_sgn1[3] amp_sgn1[4] amp_sgn1[5] amp_sgn1[6] avg_amp_sgn1])
                                f = open("../data/data-computed/FFT/amp_tailspan_full_mid", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "flight5 \t", "flight6 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        elseif perch == "high"
                                plot(freq, amp_sgn1, ms=ind_mark_size, "^", color=perch_grad[3], markeredgecolor="k", alpha=alpha_custom)
                                plot(freq[1], avg_amp_sgn1, ms=avg_mark_size, "^", color=perch_grad[3], markeredgecolor="k", clip_on=false)
                                errorbar(freq[1], avg_amp_sgn1, yerr=sd_amp_sgn1, ms=avg_mark_size, fmt="^", color=perch_grad[3], markeredgecolor="k", ecolor=perch_grad[3], capsize=cap_size, clip_on=false)
                                #Write to file
                                mat = vcat([freq[1] amp_sgn1[1] amp_sgn1[2] amp_sgn1[3] amp_sgn1[4] avg_amp_sgn1])
                                f = open("../data/data-computed/FFT/amp_tailspan_full_high", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        end
                end
                
                #---Legend
                L2D = PyPlot.matplotlib.lines.Line2D
                custom_markers = [L2D([0], [0], marker="^", linestyle="-", color="k", markersize=avg_mark_size),
                                  L2D([0], [0], marker="^", linestyle="--", color="k", markerfacecolor=[1,1,1], markeredgecolor="k", markersize=avg_mark_size)]

                legend(loc="upper right", 
                        fontsize=sizedef,
                        ncols = 1, 
                        handlelength=2.4,
                        handletextpad=0.5,
                        custom_markers, ["Full", "Moult"],
                        frameon=false)

                ax = gca()
                ax.tick_params(axis="x", which="major", length=10)
                ax.tick_params(axis="y", which="major", length=10)
                ax.spines["bottom"].set_bounds(0, 15)
                ax.spines["left"].set_bounds(0, 0.4)

          ##Figure 5c: FFT of tail incidence angle (amplitude)
                figure("Figure 5c", figsize=[9,6])
                sub3l = subplot(1, 1, 1)
                subplots_adjust(left=0.15, right=0.95, bottom=0.15, top=0.95)

                #---Axis
                axis([-1, 15, -10, 40])

                xlim(-1, 15)
                xticks(0:5:15, fontsize=sizedef)
                sub3l.tick_params(axis="x", direction="in")
                xlabel("f [Hz]", fontsize=sizedef)

                ylim(-10, 40)
                yticks(0:10:40, fontsize=sizedef)
                sub3l.tick_params(axis="y", direction="in")
                ylabel("amplitude "*L"[^{\circ}]"*"\n", fontsize=sizedef)      

                sub3l.spines["bottom"].set_visible(true)
                sub3l.spines["left"].set_visible(true)
                sub3l.spines["top"].set_visible(false)
                sub3l.spines["right"].set_visible(false)

                #---Curves
                amp_sgn0 = map(x -> abs.(x), sgn0)
                avg_amp_sgn0 = mean(amp_sgn0, dims=1)[1]
                sd_amp_sgn0 = 1.96*std(amp_sgn0)

                #print the dominant frequency and corresponding amplitude (for statistical analysis)
                println("\t Dominant frequency component for tail incidence angle: ", 
                        "\n\t\t", argmax([amp_sgn0[1][5] amp_sgn0[1][6]])[2] +3, " Hz", 
                        "\n\t\t", argmax([amp_sgn0[2][5] amp_sgn0[2][6]])[2] +3, " Hz", 
                        "\n\t\t", argmax([amp_sgn0[3][5] amp_sgn0[3][6]])[2] +3, " Hz", 
                        "\n\t\t", argmax([amp_sgn0[4][5] amp_sgn0[4][6]])[2] +3, " Hz",
                        # "\n\t\t", argmax([amp_sgn0[5][5] amp_sgn0[5][6]])[2] +3, " Hz",
                        # "\n\t\t", argmax([amp_sgn0[6][5] amp_sgn0[6][6]])[2] +3, " Hz",
                        "")

                println("\t Amplitude of tail incidence angle for dominant frequency: ", 
                        "\n\t\t", round(maximum([amp_sgn0[1][5] amp_sgn0[1][6]]), digits=2), " deg", 
                        "\n\t\t", round(maximum([amp_sgn0[2][5] amp_sgn0[2][6]]), digits=2), " deg", 
                        "\n\t\t", round(maximum([amp_sgn0[3][5] amp_sgn0[3][6]]), digits=2), " deg", 
                        "\n\t\t", round(maximum([amp_sgn0[4][5] amp_sgn0[4][6]]), digits=2), " deg",
                        # "\n\t\t", round(maximum([amp_sgn0[5][5] amp_sgn0[5][6]]), digits=2), " deg",
                        # "\n\t\t", round(maximum([amp_sgn0[6][5] amp_sgn0[6][6]]), digits=2), " deg",
                        "")

                if feathering == "moult"
                        if perch == "low"
                                plot(freq, amp_sgn0, ms=ind_mark_size, "o", markeredgecolor=perch_grad[1], markerfacecolor=[1,1,1], markeredgewidth=1, alpha=alpha_custom)
                                plot(freq[1], avg_amp_sgn0, ms=avg_mark_size, "o", markeredgecolor=perch_grad[1], markerfacecolor=[1,1,1], markeredgewidth=1.5, clip_on=false)
                                errorbar(freq[1], avg_amp_sgn0, yerr=sd_amp_sgn0, ms=avg_mark_size, fmt="o", markeredgecolor=perch_grad[1], markerfacecolor=[1,1,1], markeredgewidth=1.5, ecolor=perch_grad[1], capsize=cap_size, clip_on=false)                                
                                #Write to file
                                mat = vcat([freq[1] amp_sgn0[1] amp_sgn0[2] amp_sgn0[3] amp_sgn0[4] avg_amp_sgn0])
                                f = open("../data/data-computed/FFT/amp_tailincidence_moult_low", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        elseif perch == "mid"
                                plot(freq, amp_sgn0, ms=ind_mark_size, "o", markeredgecolor=perch_grad[2], markerfacecolor=[1,1,1], markeredgewidth=1, alpha=alpha_custom)
                                plot(freq[1], avg_amp_sgn0, ms=avg_mark_size, "o", markeredgecolor=perch_grad[2], markerfacecolor=[1,1,1], markeredgewidth=1.5, clip_on=false)
                                errorbar(freq[1], avg_amp_sgn0, yerr=sd_amp_sgn0, ms=avg_mark_size, fmt="o", markeredgecolor=perch_grad[2], markerfacecolor=[1,1,1], markeredgewidth=1.5, ecolor=perch_grad[2], capsize=cap_size, clip_on=false)                                                               
                                #Write to file
                                mat = vcat([freq[1] amp_sgn0[1] amp_sgn0[2] amp_sgn0[3] amp_sgn0[4] avg_amp_sgn0])
                                f = open("../data/data-computed/FFT/amp_tailincidence_moult_mid", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        elseif perch == "high"
                                plot(freq, amp_sgn0, ms=ind_mark_size, "o", markeredgecolor=perch_grad[3], markerfacecolor=[1,1,1], markeredgewidth=1, alpha=alpha_custom)
                                plot(freq[1], avg_amp_sgn0, ms=avg_mark_size, "o", markeredgecolor=perch_grad[3], markerfacecolor=[1,1,1], markeredgewidth=1.5, clip_on=false)
                                errorbar(freq[1], avg_amp_sgn0, yerr=sd_amp_sgn0, ms=avg_mark_size, fmt="o", markeredgecolor=perch_grad[3], markerfacecolor=[1,1,1], markeredgewidth=1.5, ecolor=perch_grad[3], capsize=cap_size, clip_on=false)                                                                
                                #Write to file
                                mat = vcat([freq[1] amp_sgn0[1] amp_sgn0[2] amp_sgn0[3] amp_sgn0[4] avg_amp_sgn0])
                                f = open("../data/data-computed/FFT/amp_tailincidence_moult_high", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        end

                elseif feathering == "full"
                        if perch == "low"
                                plot(freq, amp_sgn0, ms=ind_mark_size, "o", color=perch_grad[1], markeredgecolor="k", alpha=alpha_custom)
                                plot(freq[1], avg_amp_sgn0, ms=avg_mark_size, "o", color=perch_grad[1], markeredgecolor="k", clip_on=false)
                                errorbar(freq[1], avg_amp_sgn0, yerr=sd_amp_sgn0, ms=avg_mark_size, fmt="o", color=perch_grad[1], markeredgecolor="k", ecolor=perch_grad[1], capsize=cap_size, clip_on=false)                                
                                #Write to file
                                mat = vcat([freq[1] amp_sgn0[1] amp_sgn0[2] amp_sgn0[3] amp_sgn0[4] avg_amp_sgn0])
                                f = open("../data/data-computed/FFT/amp_tailincidence_full_low", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        elseif perch == "mid"
                                plot(freq, amp_sgn0, ms=ind_mark_size, "o", color=perch_grad[2], markeredgecolor="k", alpha=alpha_custom)
                                plot(freq[1], avg_amp_sgn0, ms=avg_mark_size, "o", color=perch_grad[2], markeredgecolor="k", clip_on=false)
                                errorbar(freq[1], avg_amp_sgn0, yerr=sd_amp_sgn0, ms=avg_mark_size, fmt="o", color=perch_grad[2], markeredgecolor="k", ecolor=perch_grad[2], capsize=cap_size, clip_on=false)                                                               
                                #Write to file
                                mat = vcat([freq[1] amp_sgn0[1] amp_sgn0[2] amp_sgn0[3] amp_sgn0[4] amp_sgn0[5] amp_sgn0[6] avg_amp_sgn0])
                                f = open("../data/data-computed/FFT/amp_tailincidence_full_mid", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "flight5 \t", "flight6 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        elseif perch == "high"
                                plot(freq, amp_sgn0, ms=ind_mark_size, "o", color=perch_grad[3], markeredgecolor="k", alpha=alpha_custom)
                                plot(freq[1], avg_amp_sgn0, ms=avg_mark_size, "o", color=perch_grad[3], markeredgecolor="k", clip_on=false)
                                errorbar(freq[1], avg_amp_sgn0, yerr=sd_amp_sgn0, ms=avg_mark_size, fmt="o", color=perch_grad[3], markeredgecolor="k", ecolor=perch_grad[3], capsize=cap_size, clip_on=false)                                                                
                                #Write to file
                                mat = vcat([freq[1] amp_sgn0[1] amp_sgn0[2] amp_sgn0[3] amp_sgn0[4] avg_amp_sgn0])
                                f = open("../data/data-computed/FFT/amp_tailincidence_full_high", "w")
                                println(f, "freq \t", "flight1 \t", "flight2 \t", "flight3 \t", "flight4 \t", "mean")
                                DelimitedFiles.writedlm(f, mat)
                                close(f)
                        end
                end
                
                #---Legend
                L2D = PyPlot.matplotlib.lines.Line2D
                custom_markers = [L2D([0], [0], marker="o", linestyle="-", color="k", markersize=avg_mark_size),
                                  L2D([0], [0], marker="o", linestyle="--", color="k", markerfacecolor=[1,1,1], markeredgecolor="k", markersize=avg_mark_size)]

                legend(loc="upper right", 
                        fontsize=sizedef,
                        ncols = 1, 
                        handlelength=2.4,
                        handletextpad=0.5,
                        custom_markers, ["Full", "Moult"],
                        frameon=false)

                ax = gca()
                ax.tick_params(axis="x", which="major", length=10)
                ax.tick_params(axis="y", which="major", length=10)
                ax.spines["bottom"].set_bounds(0, 15)
                ax.spines["left"].set_bounds(0, 40)

end

#Note: comment/uncomment as needed to generate each of the different subplots in figure 5
control_parameters_freq("full", "high")
# control_parameters_freq("full", "mid")
# control_parameters_freq("full", "low")
control_parameters_freq("moult", "high")
# control_parameters_freq("moult", "mid")
# control_parameters_freq("moult", "low")
