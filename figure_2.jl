"""
This code reproduces figure 2 from the article
"Tuning for feather loss: wing–tail kinematic adjustments of a moulting red-tailed hawk during perching flight".

Input:
Download dataset from https://doi.org/10.6084/m9.figshare.30370573
(modify the path to where you save this script).

Output:
Trajetories of tracked points (inertial or body-frame coordinates).
"""

using DelimitedFiles, Dierckx, Statistics, PyPlot, LaTeXStrings 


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
        blue_grad = [[0.0, 0.0, 0.28], [0.0, 0.08, 0.34], [0.03, 0.15, 0.4], [0.08, 0.21, 0.46], [0.14, 0.27, 0.52], [0.19, 0.34, 0.58], [0.25, 0.41, 0.64], [0.31, 0.47, 0.71], [0.38, 0.55, 0.77], [0.44, 0.61, 0.84], [0.51, 0.69, 0.9], [0.57, 0.76, 0.97]]
        red_grad = [[0.24, 0.02, 0.02], [0.3, 0.09, 0.09], [0.37, 0.15, 0.15], [0.44, 0.22, 0.22], [0.5, 0.28, 0.28], [0.57, 0.34, 0.34], [0.64, 0.41, 0.41], [0.71, 0.47, 0.47], [0.77, 0.53, 0.53], [0.84, 0.6, 0.6], [0.91, 0.66, 0.66], [0.97, 0.73, 0.73]]
        grey_grad = [[0.9, 0.9, 0.9], [0.8, 0.8, 0.8], [0.6, 0.6, 0.6], [0.4, 0.4, 0.4], [0.2, 0.2, 0.2], [0.1, 0.1, 0.1]]


#Define a function to plot trajectories
function trajectories_time(marker::LaTeXString, coord::String, feathering::String, perch::String, reference::String)  
        
        #group trials per feathering condition & perch height
                if feathering == "moult"
                        if perch == "high"
                                trials = [2, 3, 8, 9]
                        elseif perch == "mid"
                                trials = [4, 5, 10, 11]
                        elseif perch == "low"
                                trials = [1, 6, 7, 12]
                        end
                elseif feathering == "full"
                        #Note: Flight 4 (from the mid perch) was out of phase. 
                        #It was included in all calculations/stats (n = 6) but excluded for visualization (n = 5),
                        #as the only purpose of Figure 2 is to illustrate the control variables using a clean representative example.
                        if perch == "high"
                                trials = [5, 7, 10, 11]
                        elseif perch == "mid"
                                trials = [1, 8, 9, 12, 13] #4
                        elseif perch == "low"
                                trials = [2, 3, 6, 14]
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
                        off = 1         #calibration axis is 1m off in the longitudinal coordinate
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

        #define time range   
                range_time = collect(range(0,1, length=600))    #filmed at 600fps

        #define filtering function to discard frames/rows with no data collected (NaN)
                function filter_data(in_dat::Vector{Float64})
                        #input: column with the data of the marker-coordinate chosen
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

        #define function to change inertial frame of reference: filming coords --> perch-relative coords: [x, y, z] --> [-(x+1), -y, z+1.5]
                function change_reference(coords::Vector{Float64})

                        new_coords = (coords .+ off)*sgn

                        return new_coords 
                end

        #apply filtering function and change frame of reference
                filtDat = Array{Float64}[]
                filtRef = Array{Float64}[]
                filtx = Array{Float64}[]
                for trial = 1:ntrials
                        if feathering == "moult"
                                data_raw = moultDat[string(trials[trial])][:, idcol]
                                ref_raw = moultDat[string(trials[trial])][:, 3+col]
                                x_raw = moultDat[string(trials[trial])][:, (point-1)*3 + 1]
                        elseif feathering == "full"
                                data_raw = fullDat[string(trials[trial])][:, idcol]
                                ref_raw = fullDat[string(trials[trial])][:, 3+col]
                                x_raw = fullDat[string(trials[trial])][:, (point-1)*3 + 1]
                        end

                        data_filt = filter_data(data_raw)
                        data_conv = change_reference(data_filt)
                        ref_filt = filter_data(ref_raw)
                        ref_conv = change_reference(ref_filt)
                        x_filt = filter_data(x_raw)

                        push!(filtDat, data_conv)  
                        push!(filtRef, ref_conv)
                        push!(filtx, x_filt)
                end

        #define the variable to plot, 'var', and compute the mean value of all trials & two standard deviations
                if reference == "inertial"
                        var = filtDat
                elseif reference == "body"
                        var = (filtDat .- filtRef)
                end
                
                avg = mean(var, dims=1)[1]
                twoσ = std(var)*1.96
                
                avgx = mean(filtx, dims=1)[1]
                avgx = -avgx .- ones(length(avgx))

        #import hinge coordinates of desired flights and compute the mean value
                hinges_x = Array{Float64}[]
                hinges_y = Array{Float64}[]
                hinges_z = Array{Float64}[]
                for trial = 1:ntrials
                        if feathering == "full"
                                hinge_i = readdlm("../data/data-computed/hingeCoords/real/full/hingeCoords_flight$(trials[trial]).csv", ',', skipstart=1)
                        elseif feathering == "moult"
                                hinge_i = readdlm("../data/data-computed/hingeCoords/real/moult/hingeCoords_flight$(trials[trial]).csv", ',', skipstart=1)
                        end
                        push!(hinges_x, hinge_i[:,1])
                        push!(hinges_y, hinge_i[:,2])
                        push!(hinges_z, hinge_i[:,3])
                end

                avgxhg = mean(hinges_x, dims=1)[1]

                if reference == "body"
                        hinges_x = (hinges_x .- filtRef)
                        hinges_y = (hinges_y .- filtRef)
                        hinges_z = (hinges_z .- filtRef)
                end

                hg_x_avg = mean(hinges_x, dims=1)[1]
                hg_y_avg = mean(hinges_y, dims=1)[1]
                hg_z_avg = mean(hinges_z, dims=1)[1]

                if coord == "x"
                        hg_avg = hg_x_avg
                elseif coord == "y"
                        hg_avg = hg_y_avg
                elseif coord == "z"
                        hg_avg = hg_z_avg
                end


        #Plot data
        #---Axis
                ax = gca()
                ax.spines["top"].set_visible(false)
                ax.spines["right"].set_visible(false)

                sizedef = 16

                xmin = -3.1
                xmax = 0
                xlim(xmin, xmax)
                xtickmin = -3
                xtickmax = 0
                xticks(xtickmin:0.5:xtickmax, fontsize=sizedef)

                tick_params(axis="y", direction="in")

                #only display x-axis on bottom subplot
                if coord == "z"         
                        xlabel("\n x [m]", fontsize=sizedef)
                        ax.spines["bottom"].set_visible(true)
                        tick_params(axis="x", direction="in", length=4, labelbottom=true)
                else
                        ax.spines["bottom"].set_visible(false)
                        ax.set_xticks([])
                end

                #set bounds for y-axis
                if reference == "inertial"
                        if coord == "x"
                                ylim(-3, 0)
                                ytickmin = -2.5
                                ytickmax = 0
                                yticks(ytickmin:0.5:ytickmax, fontsize=sizedef)
                        elseif coord == "y"
                                ylim(-0.7, 0.7)
                                ytickmin = -0.6
                                ytickmax = 0.6
                                yticks(ytickmin:0.3:ytickmax, fontsize=sizedef)
                        elseif coord == "z"
                                ylim(0, 2.5)
                                ytickmin = 0
                                ytickmax = 2
                                yticks(ytickmin:0.5:ytickmax, fontsize=sizedef)
                        end

                        ylabel("$coord [m]", fontsize=sizedef)

                elseif reference == "body"
                        ylim(-0.6, 0.6)
                        ytickmin = -0.5
                        ytickmax = 0.5
                        yticks(ytickmin:0.25:ytickmax, fontsize=sizedef)
                        ylabel("$coord"*L"^b"*" [m]", fontsize=sizedef) 
                end

                ax.spines["bottom"].set_bounds(xtickmin, xtickmax)
                ax.spines["left"].set_bounds(ytickmin, ytickmax)

        #---Curves
                plot([-3, 1], [0, 0], "--k", linewidth=0.5)

                if feathering == "moult"
                        plot(avgx, avg, color=color_grad[6], "$linestyle", linewidth=2)
                        plot(avgx[snapshot], avg[snapshot], color=color_grad[6], markerstyle, label="$marker")
                        fill_between(avgx, avg, avg .+ twoσ, color=color_grad[6], alpha=0.1)
                        fill_between(avgx, avg, avg .- twoσ, color=color_grad[6], alpha=0.1)
                elseif feathering == "full"
                        plot(avgx, avg, color=color_grad[1], "$linestyle", linewidth=2)
                        plot(avgx[snapshot], avg[snapshot], color=color_grad[1], markerstyle, label="$marker")
                        fill_between(avgx, avg, avg .+ twoσ, color=color_grad[1], alpha=0.1)
                        fill_between(avgx, avg, avg .- twoσ, color=color_grad[1], alpha=0.1)
                end

                plot(avgxhg, hg_avg, "--k")
                plot(avgxhg[snapshot], hg_avg[snapshot], "ok")

        #---Legend
                if coord == "z"
                        legend(loc="upper center", 
                                fontsize=sizedef,
                                ncols = 7, 
                                handlelength=2.4,
                                handletextpad=0.5,
                                frameon=false)
                end
end


#Apply to selected case
#---------------------
feathering = "full"
perch = "mid"
reference = "body"
coordplot = "two"
snapshot = 270
#---------------------

figure("Figure 2", figsize=[12,6])
if coordplot == "all"
        #Tail
        subplot(3, 2, 1)
        [trajectories_time(L"R6_l", "x", feathering, perch, reference) trajectories_time(L"R6_r", "x", feathering, perch, reference)]
        [trajectories_time(L"R1", "x", feathering, perch, reference)]

        subplot(3, 2, 3)
        [trajectories_time(L"R6_l", "y", feathering, perch, reference) trajectories_time(L"R6_r", "y", feathering, perch, reference)]
        [trajectories_time(L"R1", "y", feathering, perch, reference)]

        subplot(3, 2, 5)
        [trajectories_time(L"R6_l", "z", feathering, perch, reference) trajectories_time(L"R6_r", "z", feathering, perch, reference)]
        [trajectories_time(L"R1", "z", feathering, perch, reference)]

        #Wing
        subplot(3, 2, 2)
        [trajectories_time(L"wrist_l", "x", feathering, perch, reference) trajectories_time(L"wrist_r", "x", feathering, perch, reference)]
        
        subplot(3, 2, 4)
        [trajectories_time(L"wrist_l", "y", feathering, perch, reference) trajectories_time(L"wrist_r", "y", feathering, perch, reference)]
        
        subplot(3, 2, 6)
        [trajectories_time(L"wrist_l", "z", feathering, perch, reference) trajectories_time(L"wrist_r", "z", feathering, perch, reference)]

elseif coordplot == "two"
        subu = subplot(2, 1, 1)
        [trajectories_time(L"R6_l", "y", feathering, perch, reference) trajectories_time(L"R6_r", "y", feathering, perch, reference)]
        [trajectories_time(L"R1", "y", feathering, perch, reference)]
        [trajectories_time(L"beak", "y", feathering, perch, reference)]
        [trajectories_time(L"wrist_l", "y", feathering, perch, reference) trajectories_time(L"wrist_r", "y", feathering, perch, reference)]
        
        subb = subplot(2, 1, 2)
        [trajectories_time(L"R6_l", "z", feathering, perch, reference) trajectories_time(L"R6_r", "z", feathering, perch, reference)]
        [trajectories_time(L"R1", "z", feathering, perch, reference)]
        [trajectories_time(L"beak", "z", feathering, perch, reference)]
        [trajectories_time(L"wrist_l", "z", feathering, perch, reference) trajectories_time(L"wrist_r", "z", feathering, perch, reference)]
end
