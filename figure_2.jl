"""
Figure 2: trajetories ('body', wing & tail)
"""

using DelimitedFiles, Dierckx, LinearAlgebra, Statistics, StatsBase, FFTW, Bootstrap, Random, PyPlot, PyCall, Latexify, LaTeXStrings 

#Read flight data (including 95CI data)
        #Molt tail
        molt_flight1 = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight1_xyzpts.csv", ',', skipstart=1)
        molt_flight2 = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight2_xyzpts.csv", ',', skipstart=1)
        molt_flight3 = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight3_xyzpts.csv", ',', skipstart=1)
        molt_flight4 = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight4_xyzpts.csv", ',', skipstart=1)
        molt_flight5 = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight5_xyzpts.csv", ',', skipstart=1)
        molt_flight6 = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight6_xyzpts.csv", ',', skipstart=1)
        molt_flight7 = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight7_xyzpts.csv", ',', skipstart=1)
        molt_flight8 = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight8_xyzpts.csv", ',', skipstart=1)
        molt_flight9 = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight9_xyzpts.csv", ',', skipstart=1)
        molt_flight10 = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight10_xyzpts.csv", ',', skipstart=1)
        molt_flight11 = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight11_xyzpts.csv", ',', skipstart=1)
        molt_flight12 = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight12_xyzpts.csv", ',', skipstart=1)

        molt_flight1_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight1_xyzCI.csv", ',', skipstart=1)
        molt_flight2_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight2_xyzCI.csv", ',', skipstart=1)
        molt_flight3_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight3_xyzCI.csv", ',', skipstart=1)
        molt_flight4_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight4_xyzCI.csv", ',', skipstart=1)
        molt_flight5_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight5_xyzCI.csv", ',', skipstart=1)
        molt_flight6_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight6_xyzCI.csv", ',', skipstart=1)
        molt_flight7_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight7_xyzCI.csv", ',', skipstart=1)
        molt_flight8_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight8_xyzCI.csv", ',', skipstart=1)
        molt_flight9_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight9_xyzCI.csv", ',', skipstart=1)
        molt_flight10_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight10_xyzCI.csv", ',', skipstart=1)
        molt_flight11_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight11_xyzCI.csv", ',', skipstart=1)
        molt_flight12_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/8F/8F_flight12_xyzCI.csv", ',', skipstart=1)

        #Full tail
        full_flight1 = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight1_xyzpts.csv", ',', skipstart=1)
        full_flight2 = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight2_xyzpts.csv", ',', skipstart=1)
        full_flight3 = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight3_xyzpts.csv", ',', skipstart=1)
        full_flight4 = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight4_xyzpts.csv", ',', skipstart=1)
        full_flight5 = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight5_xyzpts.csv", ',', skipstart=1)
        full_flight6 = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight6_xyzpts.csv", ',', skipstart=1)
        full_flight7 = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight7_xyzpts.csv", ',', skipstart=1)
        full_flight8 = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight8_xyzpts.csv", ',', skipstart=1)
        full_flight9 = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight9_xyzpts.csv", ',', skipstart=1)
        full_flight10 = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight10_xyzpts.csv", ',', skipstart=1)
        full_flight11 = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight11_xyzpts.csv", ',', skipstart=1)
        full_flight12 = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight12_xyzpts.csv", ',', skipstart=1)
        full_flight13 = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight13_xyzpts.csv", ',', skipstart=1)
        full_flight16 = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight16_xyzpts.csv", ',', skipstart=1)

        full_flight1_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight1_xyzCI.csv", ',', skipstart=1)
        full_flight2_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight2_xyzCI.csv", ',', skipstart=1)
        full_flight3_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight3_xyzCI.csv", ',', skipstart=1)
        full_flight4_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight4_xyzCI.csv", ',', skipstart=1)
        full_flight5_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight5_xyzCI.csv", ',', skipstart=1)
        full_flight6_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight6_xyzCI.csv", ',', skipstart=1)
        full_flight7_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight7_xyzCI.csv", ',', skipstart=1)
        full_flight8_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight8_xyzCI.csv", ',', skipstart=1)
        full_flight9_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight9_xyzCI.csv", ',', skipstart=1)
        full_flight10_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight10_xyzCI.csv", ',', skipstart=1)
        full_flight11_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight11_xyzCI.csv", ',', skipstart=1)
        full_flight12_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight12_xyzCI.csv", ',', skipstart=1)
        full_flight13_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight13_xyzCI.csv", ',', skipstart=1)
        full_flight16_95ci = readdlm("../../../data/Phantom/Perching/digitized_95CI/12F/12F_flight16_xyzCI.csv", ',', skipstart=1)


#Video frames of take-off & touch-down (extracted visually)
        #Molt tail
        molt_TO = [231, 241, 101, 211, 291, 191, 131, 155, 131, 183, 243, 235]
        molt_TD = [821, 831, 721, 771, 841, 761, 763, 759, 723, 739, 775, 811]

        #Full tail
        full_TO = [65, 209, 97, 85, 65, 49, 101, 165, 121, 217, 105, 141, 101, 1, 1, 89]
        full_TD = [625, 825, 721, 717, 689, 705, 721, 725, 697, 781, 701, 701, 669, 1, 1, 701]


#Create a dictionary with all cases: each entry is a different flight cropped to its corresponding take-off and touch-down frames
        #Molt tail
        moltDat = Dict("1" => molt_flight1[molt_TO[1]:molt_TD[1],:], "2" => molt_flight2[molt_TO[2]:molt_TD[2],:], "3" => molt_flight3[molt_TO[3]:molt_TD[3],:], "4" => molt_flight4[molt_TO[4]:molt_TD[4],:], "5" => molt_flight5[molt_TO[5]:molt_TD[5],:], "6" => molt_flight6[molt_TO[6]:molt_TD[6],:], "7" => molt_flight7[molt_TO[7]:molt_TD[7],:], "8" => molt_flight8[molt_TO[8]:molt_TD[8],:], "9" => molt_flight9[molt_TO[9]:molt_TD[9],:], "10" => molt_flight10[molt_TO[10]:molt_TD[10],:], "11" => molt_flight11[molt_TO[11]:molt_TD[11],:], "12" => molt_flight12[molt_TO[12]:molt_TD[12],:])
        molt95CI = Dict("1" => molt_flight1_95ci[molt_TO[1]:molt_TD[1],:], "2" => molt_flight2_95ci[molt_TO[2]:molt_TD[2],:], "3" => molt_flight3_95ci[molt_TO[3]:molt_TD[3],:], "4" => molt_flight4_95ci[molt_TO[4]:molt_TD[4],:], "5" => molt_flight5_95ci[molt_TO[5]:molt_TD[5],:], "6" => molt_flight6_95ci[molt_TO[6]:molt_TD[6],:], "7" => molt_flight7_95ci[molt_TO[7]:molt_TD[7],:], "8" => molt_flight8_95ci[molt_TO[8]:molt_TD[8],:], "9" => molt_flight9_95ci[molt_TO[9]:molt_TD[9],:], "10" => molt_flight10_95ci[molt_TO[10]:molt_TD[10],:], "11" => molt_flight11_95ci[molt_TO[11]:molt_TD[11],:], "12" => molt_flight12_95ci[molt_TO[12]:molt_TD[12],:])

        #Full tail
        fullDat = Dict("1" => full_flight1[full_TO[1]:full_TD[1],:], "2" => full_flight2[full_TO[2]:full_TD[2],:], "3" => full_flight3[full_TO[3]:full_TD[3],:], "4" => full_flight4[full_TO[4]:full_TD[4],:], "5" => full_flight5[full_TO[5]:full_TD[5],:], "6" => full_flight6[full_TO[6]:full_TD[6],:], "7" => full_flight7[full_TO[7]:full_TD[7],:], "8" => full_flight8[full_TO[8]:full_TD[8],:], "9" => full_flight9[full_TO[9]:full_TD[9],:], "10" => full_flight10[full_TO[10]:full_TD[10],:], "11" => full_flight11[full_TO[11]:full_TD[11],:], "12" => full_flight12[full_TO[12]:full_TD[12],:], "13" => full_flight13[full_TO[13]:full_TD[13],:], "16" => full_flight16[full_TO[16]:full_TD[16],:])
        full95CI = Dict("1" => full_flight1_95ci[full_TO[1]:full_TD[1],:], "2" => full_flight2_95ci[full_TO[2]:full_TD[2],:], "3" => full_flight3_95ci[full_TO[3]:full_TD[3],:], "4" => full_flight4_95ci[full_TO[4]:full_TD[4],:], "5" => full_flight5_95ci[full_TO[5]:full_TD[5],:], "6" => full_flight6_95ci[full_TO[6]:full_TD[6],:], "7" => full_flight7_95ci[full_TO[7]:full_TD[7],:], "8" => full_flight8_95ci[full_TO[8]:full_TD[8],:], "9" => full_flight9_95ci[full_TO[9]:full_TD[9],:], "10" => full_flight10_95ci[full_TO[10]:full_TD[10],:], "11" => full_flight11_95ci[full_TO[11]:full_TD[11],:], "12" => full_flight12_95ci[full_TO[12]:full_TD[12],:], "13" => full_flight13_95ci[full_TO[13]:full_TD[13],:], "16" => full_flight16_95ci[full_TO[16]:full_TD[16],:])


#Define color-gradient palette
        blue_grad = [[0.0, 0.0, 0.28], [0.0, 0.08, 0.34], [0.03, 0.15, 0.4], [0.08, 0.21, 0.46], [0.14, 0.27, 0.52], [0.19, 0.34, 0.58], [0.25, 0.41, 0.64], [0.31, 0.47, 0.71], [0.38, 0.55, 0.77], [0.44, 0.61, 0.84], [0.51, 0.69, 0.9], [0.57, 0.76, 0.97]]
        red_grad = [[0.24, 0.02, 0.02], [0.3, 0.09, 0.09], [0.37, 0.15, 0.15], [0.44, 0.22, 0.22], [0.5, 0.28, 0.28], [0.57, 0.34, 0.34], [0.64, 0.41, 0.41], [0.71, 0.47, 0.47], [0.77, 0.53, 0.53], [0.84, 0.6, 0.6], [0.91, 0.66, 0.66], [0.97, 0.73, 0.73]]
        grey_grad = [[0.9, 0.9, 0.9], [0.8, 0.8, 0.8], [0.6, 0.6, 0.6], [0.4, 0.4, 0.4], [0.2, 0.2, 0.2], [0.1, 0.1, 0.1]]


#-----------------------------------------------------------------------------------------------------
function trajectories_time(marker::LaTeXString, coord::String, feathering::String, perch::String, reference::String)  
        
        #group trials per feathering condition & perch height
                if feathering == "molt"
                        if perch == "all"
                                trials = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
                                shade_incidence = purple_grad[1]
                                shade_tail = orange_grad[1]
                                shade_wrist = green_grad[1]
                        elseif perch == "high"
                                trials = [2, 3, 8, 9]
                                shade_incidence = perch_grad[3]
                                shade_tail = perch_grad[3]
                                shade_wrist = perch_grad[3]
                        elseif perch == "mid"
                                trials = [4, 5, 10, 11]
                                shade_incidence = perch_grad[2]
                                shade_tail = perch_grad[2]
                                shade_wrist = perch_grad[2]
                        elseif perch == "low"
                                trials = [1, 6, 7, 12]
                                shade_incidence = perch_grad[1]
                                shade_tail = perch_grad[1]
                                shade_wrist = perch_grad[1]
                        end
                elseif feathering == "full"
                        if perch == "all"
                                trials = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 16]
                                shade_incidence = purple_grad[1]
                                shade_tail = orange_grad[1]
                                shade_wrist = green_grad[1]
                        elseif perch == "high"
                                trials = [5, 7, 10, 11]
                                shade_incidence = perch_grad[3]
                                shade_tail = perch_grad[3]
                                shade_wrist = perch_grad[3]
                        elseif perch == "mid"
                                trials = [1, 8, 9, 12, 13] #4
                                shade_incidence = perch_grad[2]
                                shade_tail = perch_grad[2]
                                shade_wrist = perch_grad[2]
                        elseif perch == "low"
                                trials = [2, 3, 6, 16]
                                shade_incidence = perch_grad[1]
                                shade_tail = perch_grad[1]
                                shade_wrist = perch_grad[1]
                        end
                end

                ntrials = length(trials)

        #find the column ID from the digitized flight data (coordinate of marker tracked)
                if marker == L"keel"
                        point = 1
                elseif marker == L"beak"
                        point = 2
                        linestyle = "-"
                        markerstyle = ">"
                        color_grad = grey_grad
                elseif marker == L"R6_l"
                        point = 3
                        color_grad = red_grad
                        linestyle = "-"
                        markerstyle = "^"
                elseif marker == L"R6_r"
                        point = 4
                        color_grad = red_grad
                        linestyle = "-"
                        markerstyle = "v"
                elseif marker == L"wrist_l"
                        point = 5
                        color_grad = blue_grad
                        linestyle = "-"
                        markerstyle = "s"
                elseif marker == L"wrist_r"
                        point = 6
                        color_grad = blue_grad
                        linestyle = "-"
                        markerstyle = "s"
                elseif marker == L"P8_l"
                        point = 9
                        color_grad = green_grad
                        linestyle = "-"
                elseif marker == L"P8_r"
                        point = 10
                        color_grad = green_grad
                        linestyle = "--"
                elseif marker == L"R1"
                        point = 11
                        color_grad = red_grad
                        linestyle = ":"
                        markerstyle = "<"
                end

                if coord == "x"
                        col = 1
                        sgn = -1        #data for x-coordinate has opposite sign
                        off = -1        #calibration axis is 1m off in the longitudinal coordinate
                elseif coord == "y"
                        col = 2
                        sgn = -1        #data for y-coordinate has opposite sign
                        off = 0
                elseif coord == "z"
                        col = 3
                        sgn = 1
                        off = 1.5       #calibration axis is 1.5m off in the vertical coordinate
                end
                idcol = (point-1)*3 + col

        if method == 1
                #user-defined discretization of the distance to perch (N points)
                        xrange = collect(range(-2.3, -0.15, length=600))  

                #define filtering function to discard frames/rows with no data collected (NaN)
                        #input data: marker (x, y or z), body frame of reference (beak x, y or z) and distance to perch (beak x)
                        function filter_data(in_marker::Vector{Float64}, in_bodyframe::Vector{Float64}, in_distance::Vector{Float64})
                                #create lists and store valid data
                                list_marker = []
                                list_bodyframe = []
                                list_distance = []
                                for i = 1:1:length(in_marker)
                                        if in_marker[i] !== NaN
                                                push!(list_marker, in_marker[i])
                                                push!(list_bodyframe, in_bodyframe[i])
                                                push!(list_distance, in_distance[i])
                                        end
                                end
                                #fit spline to data points stored in the lists
                                spline_marker = Spline1D(list_distance, list_marker; k=3)
                                spline_bodyframe = Spline1D(list_distance, list_bodyframe; k=3)
                                out_marker = evaluate(spline_marker, xrange)
                                out_bodyframe = evaluate(spline_bodyframe, xrange)

                                return out_marker, out_bodyframe
                        end

                #apply filtering function
                        filt_marker = Array{Float64}[]
                        filt_bodyframe = Array{Float64}[]
                        for trial = 1:ntrials
                                if feathering == "molt"
                                        markerDat = moltDat[string(trials[trial])][:, idcol]
                                        refDat = moltDat[string(trials[trial])][:, 3+col]
                                        distDat = - (moltDat[string(trials[trial])][:, 3+1] .+1)
                                elseif feathering == "full"
                                        markerDat = fullDat[string(trials[trial])][:, idcol]
                                        refDat = fullDat[string(trials[trial])][:, 3+col]
                                        distDat = - (fullDat[string(trials[trial])][:, 3+1] .+1)
                                end

                                # f1 = filter_data(markerDat, refDat, distDat)[1]
                                # f2 = filter_data(markerDat, refDat, distDat)[2]
                                f1, f2 = filter_data(markerDat, refDat, distDat)
                                push!(filt_marker, f1)  
                                push!(filt_bodyframe, f2)
                        end

                #define the variable to plot, 'var', and compute the mean value of all trials, 'avg', and standard deviation, 'std'
                        if reference == "inertial"
                                var = filt_marker*sgn
                        elseif reference == "body"
                                var = (filt_marker .- filt_bodyframe)*sgn
                                off = 0
                        end
                        avg = mean(var, dims=1)[1]
                        sdv = std(var)

                #plot data
                        snapshot = 270
                        if feathering == "molt"
                                plot(xrange, avg .+ off, color=color_grad[12], "$linestyle", linewidth=2, label="$marker")
                                fill_between(xrange, avg .+ off, avg .+ sdv .+ off, color=color_grad[12], alpha=0.1)
                                fill_between(xrange, avg .+ off, avg .- sdv .+ off, color=color_grad[12], alpha=0.1)
                        elseif feathering == "full"
                                plot(xrange, avg .+ off, color=color_grad[1], "$linestyle", linewidth=2, label="$marker")
                                plot(xrange[snapshot], avg[snapshot] .+ off, color=color_grad[1], markerstyle)
                                fill_between(xrange, avg .+ off, avg .+ sdv .+ off, color=color_grad[1], alpha=0.1)
                                fill_between(xrange, avg .+ off, avg .- sdv .+ off, color=color_grad[1], alpha=0.1)
                        end
                        # plot(xrange, avg .+ sdv .+ off, "-k", linewidth=0.5)
                        # plot(xrange, avg .- sdv .+ off, "-k", linewidth=0.5)

                        plot([-2.5, 0], [0, 0], "--k", linewidth=0.5)

                        sizedef = 16
                        if reference == "inertial"
                                if coord == "x"
                                        axis([-2.5, 0, -3, 0])
                                        yticks(-2.5:0.5:0, fontsize=sizedef)
                                elseif coord == "y"
                                        axis([-2.5, 0, -0.6, 0.6])
                                        yticks(-0.5:0.25:0.5, fontsize=sizedef)
                                        ylabel("$coord [m]", fontsize=sizedef)
                                elseif coord == "z"
                                        axis([-2.5, 0, 0, 2.5])
                                        yticks(0:0.5:2, fontsize=sizedef)
                                end
                        elseif reference == "body"
                                axis([-2.5, 0, -0.6, 0.6])
                                yticks(-0.5:0.25:0.5, fontsize=sizedef)
                                ylabel(L"\Delta"*"$coord [m]", fontsize=sizedef)
                        end
                        xticks(-2.5:0.5:0, fontsize=sizedef)
                        
                        if coord == "z"
                                xlabel("x [m]", fontsize=sizedef)
                        end

                        if coord == "y"
                                legend(loc="upper center", 
                                        fontsize=sizedef-2,
                                        ncols = 6, 
                                        handlelength=1.75,
                                        handletextpad=0.5,
                                        frameon=false)
                        end


        elseif method == 2
                #find number of frames of the shortest flight
                        # frames = []
                        # for i in trials
                        #         push!(frames, length(dicDat["$i"][:,3+col]))
                        # end
                        # nframes = minimum(frames)

                #define time range
                        # range_time = collect(1:1:nframes) ./ 600     #filmed at 600fps
                        range_time = collect(range(0,1, length=600))

                #crop data - all flights to the above number of frames, matching either take-off/landing frame for all fligths
                        # cropDat = zeros(nframes, ntrials)
                        # cropRef = zeros(nframes, ntrials)        #needed if calculating variables in the body frame of reference (origin at the beak)
                        # cropDist = zeros(nframes, ntrials)       #needed to plot against distance beak-to-perch (instead of time of flight)
                        # for trial = 1:ntrials
                        #         #if matching TO frames (first nframes)
                        #         for frame = 1:1:nframes
                        #                 cropDat[frame, trial] = dicDat[string(trials[trial])][frame, idcol]           #coordinates of marker tracked
                        #                 cropRef[frame, trial] = dicDat[string(trials[trial])][frame, 3+col]           #coordinates of beak
                        #                 cropDist[frame, trial] = - (dicDat[string(trials[trial])][frame, 3+1] .+1)    #x-coordinated of beak (distance to perch)
                        #         end
                        #         #if matching TD frames (last nframes)
                        #         # for frame = nframes:-1:1
                        #         #         cropDat[frame, trial] = dicDat[string(trials[trial])][frame+end-nframes, idcol]
                        #         #         cropRef[frame, trial] = dicDat[string(trials[trial])][frame+end-nframes, 3+col]
                        #         #         cropDist[frame, trial] = - (dicDat[string(trials[trial])][frame+end-nframes, 3+1] .+1)
                        #         # end
                        # end

                #define filtering function to discard frames/rows with no data collected (NaN)
                        #inputs: column with the data of the marker-coordinate chosen
                        function filter_data2(in_dat::Vector{Float64})
                                clean_t = []
                                clean_y = []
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

                #apply filtering function
                        filtDat = Array{Float64}[]
                        filtRef = Array{Float64}[]
                        filtx = Array{Float64}[]
                        for trial = 1:ntrials
                                if feathering == "molt"
                                        data_raw = moltDat[string(trials[trial])][:, idcol]
                                        ref_raw = moltDat[string(trials[trial])][:, 3+col]
                                        x_raw = moltDat[string(trials[trial])][:, (point-1)*3 + 1]
                                elseif feathering == "full"
                                        data_raw = fullDat[string(trials[trial])][:, idcol]
                                        ref_raw = fullDat[string(trials[trial])][:, 3+col]
                                        x_raw = fullDat[string(trials[trial])][:, (point-1)*3 + 1]
                                end

                                data_filt = filter_data2(data_raw)
                                ref_filt = filter_data2(ref_raw)
                                x_filt = filter_data2(x_raw)

                                push!(filtDat, data_filt)  
                                push!(filtRef, ref_filt)
                                push!(filtx, x_filt)

                        end

                #define the variable to plot, 'var', and compute the mean value of all trials, 'avg', and standard deviation, 'std'
                        if reference == "inertial"
                                var = filtDat*sgn
                        elseif reference == "body"
                                var = (filtDat .- filtRef)*sgn
                                off = 0
                        end
                        avg = mean(var, dims=1)[1]
                        sdv = std(var)*1.96
                        avgx = mean(filtx, dims=1)[1]
                        avgx = -avgx .- ones(length(avgx))

                ###TEST: import hinge coordinates of desired flights and compute the mean value
                        hinges_x = Array{Float64}[]
                        hinges_y = Array{Float64}[]
                        hinges_z = Array{Float64}[]
                        for trial = 1:ntrials
                                if feathering == "full"
                                        hinge_i = readdlm("hingeCoords/real/full/hingeCoords_flight$(trials[trial]).csv", ',', skipstart=1)
                                elseif feathering == "molt"
                                        hinge_i = readdlm("hingeCoords/real/molt/hingeCoords_flight$(trials[trial]).csv", ',', skipstart=1)
                                end
                                push!(hinges_x, hinge_i[:,1])
                                push!(hinges_y, hinge_i[:,2])
                                push!(hinges_z, hinge_i[:,3])
                        end

                        snapshot = 270
                        if coord == "y"
                                hg_x_avg = mean(hinges_x, dims=1)[1]
                                hg_y = (-hinges_y .- filtRef)*sgn
                                hg_y_avg = mean(hg_y, dims=1)[1]
                                plot(hg_x_avg, hg_y_avg, "-.k")
                                plot(hg_x_avg[snapshot], hg_y_avg[snapshot], "ok")
                        elseif coord == "z"
                                hg_x_avg = mean(hinges_x, dims=1)[1]
                                hg_z = (hinges_z .- filtRef)*sgn
                                hg_z_avg = mean(hg_z, dims=1)[1]
                                plot(hg_x_avg, hg_z_avg .- 1.5, "-.k")
                                plot(hg_x_avg[snapshot], hg_z_avg[snapshot] .- 1.5, "ok")
                        end 

                #Plot data
                        #---Curves
                        plot([-3, 1], [0, 0], "--k", linewidth=0.5)

                        if feathering == "molt"
                                plot(avgx, avg .+ off, color=color_grad[12], "$linestyle", linewidth=2)
                                plot(avgx[snapshot], avg[snapshot] .+ off, color=color_grad[12], markerstyle, label="$marker")
                                fill_between(avgx, avg .+ off, avg .+ sdv .+ off, color=color_grad[12], alpha=0.1)
                                fill_between(avgx, avg .+ off, avg .- sdv .+ off, color=color_grad[12], alpha=0.1)
                        elseif feathering == "full"
                                plot(avgx, avg .+ off, color=color_grad[1], "$linestyle", linewidth=2)
                                plot(avgx[snapshot], avg[snapshot] .+ off, color=color_grad[1], markerstyle, label="$marker")
                                fill_between(avgx, avg .+ off, avg .+ sdv .+ off, color=color_grad[1], alpha=0.1)
                                fill_between(avgx, avg .+ off, avg .- sdv .+ off, color=color_grad[1], alpha=0.1)
                        end
                        # plot(range_time, avg .+ sdv .+ off, "-k", linewidth=0.5)
                        # plot(range_time, avg .- sdv .+ off, "-k", linewidth=0.5)

                        #---Axis
                        sizedef = 16
                        if reference == "inertial"
                                if coord == "x"
                                        # axis([0, 1, -3, 0])
                                        axis([-3, 0, -3, 0])
                                        yticks(-2.5:0.5:0, fontsize=sizedef)
                                elseif coord == "y"
                                        # axis([0, 1, -0.6, 0.6])
                                        axis([-3, 0, -0.6, 0.6])
                                        yticks(-0.5:0.25:0.5, fontsize=sizedef)
                                        ylabel("$coord [m]", fontsize=sizedef)
                                elseif coord == "z"
                                        # axis([0, 1, 0, 2.5])
                                        axis([-3, 0, 0, 2.5])
                                        yticks(0:0.5:2, fontsize=sizedef)
                                end
                        elseif reference == "body"
                                # axis([0, 1, -0.6, 0.6])
                                axis([-3, 0, -0.6, 0.6])
                                yticks(-0.5:0.25:0.5, fontsize=sizedef)
                                ylabel("$coord"*L"^b"*" [m]", fontsize=sizedef)
                        end
                        # xticks(0:0.25:1, fontsize=sizedef)
                        xticks(-3:0.5:0, fontsize=sizedef)

                        if coord == "z"
                                # xlabel("t*", fontsize=sizedef)
                                xlabel("x [m]", fontsize=sizedef)
                        end

                        #---Legend
                        # if coordplot == "all"
                        #         if coord == "x"
                        #                 legend(loc="upper center", 
                        #                         fontsize=sizedef-4,
                        #                         ncols = 4, 
                        #                         handlelength=1.5,
                        #                         handletextpad=0.25,
                        #                         frameon=false)
                        #         end
                        # elseif coordplot == "two"
                        #         if coord == "y"
                        #                 legend(loc="upper center", 
                        #                         fontsize=sizedef-2,
                        #                         ncols = 7, 
                        #                         handlelength=1.75,
                        #                         handletextpad=0.5,
                        #                         frameon=false)
                        #         end
                        # end
        end
end


##GRAPHS
method = 2     #distance to perch (1) or flight time (2)
feathering = "full"
perch = "mid"

reference = "body"
coordplot = "two"

range_time = collect(range(0,1, length=600))

figure("Trajectories", figsize=[12,6])
if coordplot == "all"
        #Tail
        subplot(3, 2, 1)
        [trajectories_time(L"R6_l", "x", feathering, perch, reference) trajectories_time(L"R6_r", "x", feathering, perch, reference)]
        # plot(range_time, hinge_coords[1], "--k")
        [trajectories_time(L"R1", "x", feathering, perch, reference)]
        subplot(3, 2, 3)
        [trajectories_time(L"R6_l", "y", feathering, perch, reference) trajectories_time(L"R6_r", "y", feathering, perch, reference)]
        # plot(range_time, hinge_coords[2], "--k")
        [trajectories_time(L"R1", "y", feathering, perch, reference)]
        subplot(3, 2, 5)
        [trajectories_time(L"R6_l", "z", feathering, perch, reference) trajectories_time(L"R6_r", "z", feathering, perch, reference)]
        # plot(range_time, hinge_coords[3], "--k")
        [trajectories_time(L"R1", "z", feathering, perch, reference)]

        #Wing
        subplot(3, 2, 2)
        [trajectories_time(L"wrist_l", "x", feathering, perch, reference) trajectories_time(L"wrist_r", "x", feathering, perch, reference)]
        subplot(3, 2, 4)
        [trajectories_time(L"wrist_l", "y", feathering, perch, reference) trajectories_time(L"wrist_r", "y", feathering, perch, reference)]
        subplot(3, 2, 6)
        [trajectories_time(L"wrist_l", "z", feathering, perch, reference) trajectories_time(L"wrist_r", "z", feathering, perch, reference)]

elseif coordplot == "two"
        #Tail
        subplot(2, 1, 1)
        [trajectories_time(L"R6_l", "y", feathering, perch, reference) trajectories_time(L"R6_r", "y", feathering, perch, reference)]
        # plot(range_time, hinge_coords[2], "--k")
        [trajectories_time(L"R1", "y", feathering, perch, reference)]
        [trajectories_time(L"beak", "y", feathering, perch, reference)]
        [trajectories_time(L"wrist_l", "y", feathering, perch, reference) trajectories_time(L"wrist_r", "y", feathering, perch, reference)]
        subplot(2, 1, 2)
        [trajectories_time(L"R6_l", "z", feathering, perch, reference) trajectories_time(L"R6_r", "z", feathering, perch, reference)]
        # plot(range_time, hinge_coords[3] .-1.5, "--k")
        [trajectories_time(L"R1", "z", feathering, perch, reference)]
        [trajectories_time(L"beak", "z", feathering, perch, reference)]
        [trajectories_time(L"wrist_l", "z", feathering, perch, reference) trajectories_time(L"wrist_r", "z", feathering, perch, reference)]
end
