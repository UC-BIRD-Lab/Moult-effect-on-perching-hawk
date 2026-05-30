"""
This code reproduces figure S3 from the article
"Tuning for feather loss: wing–tail kinematic adjustments of a moulting red-tailed hawk during perching flight".

Input:
Download dataset from https://doi.org/10.6084/m9.figshare.30370573
(modify the path to where you save this script).

Output:
Beak tip trajectories (variability of flight path).
"""

using DelimitedFiles, Dierckx, Statistics, PyPlot, PyCall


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
        color_grad = [[0.1, 0.1, 0.1], [0.2, 0.2, 0.2], [0.3, 0.3, 0.3], [0.4, 0.4, 0.4], [0.5, 0.5, 0.5], [0.6, 0.6, 0.6], [0.7, 0.7, 0.7], [0.8, 0.8, 0.8], [0.9, 0.9, 0.9]]


#Define a function to plot beak trajectories
function beak_trajectory(coord::String, feathering::String, perch::String)  
        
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
                        if perch == "high"
                                trials = [5, 7, 10, 11]
                        elseif perch == "mid"
                                trials = [1, 4, 8, 9, 12, 13]
                        elseif perch == "low"
                                trials = [2, 3, 6, 14]
                        end
                end

                ntrials = length(trials)

        #find the column ID of the beak from the digitized flight data
                point = 2               #the beak was the second point defined (after the keel)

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

        #define time range
                range_time = collect(range(0, 1, length=600))

        #define filtering function to discard frames/rows with no data collected (NaN)
                function filter_data(in_dat::Vector{Float64})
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
                        ref_filt = filter_data(ref_raw)
                        x_filt = filter_data(x_raw)

                        push!(filtDat, data_filt)  
                        push!(filtRef, ref_filt)
                        push!(filtx, x_filt)

                end

        #define the variable to plot, 'var', and compute the mean value of all trials, 'avg', and two standard deviations, 'sdv'
                var = filtDat*sgn

                avg = mean(var, dims=1)[1]
                sdv = std(var)*1.96

                avgx = mean(filtx, dims=1)[1]
                avgx = -avgx .- ones(length(avgx))

        #plot data
                #---Axis
                ax = gca()
                ax.spines["top"].set_visible(false)
                ax.spines["right"].set_visible(false)

                sizedef = 16

                #set bounds for axes
                xlim(-2.5, 0)
                
                if coord == "y"
                        ylim(-1, 1)
                        ytickmin = -1
                        ytickmax = 1
                        yticks(ytickmin:2:ytickmax, fontsize=sizedef)
                        gca().set_aspect(1)
                elseif coord == "z"
                        ylim(1, 2.5)
                        ytickmin = 1
                        ytickmax = 2.5
                        yticks(ytickmin:1.5:ytickmax, fontsize=sizedef)
                        gca().set_aspect(1)
                end

                #only display x-axis on bottom subplots
                if coord == "z"
                        ax.spines["bottom"].set_visible(true)
                        xtickmin = -2.5
                        xtickmax = 0
                        xticks(xtickmin:2.5:xtickmax, fontsize=sizedef)
                        tick_params(axis="x", direction="in")
                        xlabel("x [m]", fontsize=sizedef)
                else
                        ax.spines["bottom"].set_visible(false)
                        ax.set_xticks([])
                end

                #only display y-axis on left subplots
                if perch == "low"
                        ax.spines["left"].set_visible(true)
                        tick_params(axis="y", direction="in")
                        ylabel("$coord [m]", fontsize=sizedef)
                else
                        ax.spines["left"].set_visible(false)
                        ax.set_yticks([])
                end

                #---Curves
                plot([-3, 1], [0, 0], "--k", linewidth=0.5)

                if feathering == "moult"
                        plot(avgx, avg .+ off, color=color_grad[5], "--", linewidth=2)
                        fill_between(avgx, avg .+ off, avg .+ sdv .+ off, color=color_grad[5], alpha=0.1)
                        fill_between(avgx, avg .+ off, avg .- sdv .+ off, color=color_grad[5], alpha=0.1)
                elseif feathering == "full"
                        plot(avgx, avg .+ off, color=color_grad[1], "-", linewidth=2)
                        fill_between(avgx, avg .+ off, avg .+ sdv .+ off, color=color_grad[1], alpha=0.3)
                        fill_between(avgx, avg .+ off, avg .- sdv .+ off, color=color_grad[1], alpha=0.3)
                end

                #---Legend
                Line2D = pyimport("matplotlib.lines").Line2D
                custom_lines = [Line2D([0], [0], color="k",  linestyle="-"), Line2D([0], [0], color="k", linestyle="--")]

                if coord == "z" && perch == "mid"
                        legend(loc = "upper center", 
                                fontsize=sizedef,
                                ncols = 1, 
                                handlelength = 1.5,
                                handletextpad = 0.5,
                                custom_lines, ["full", "moult"],
                                frameon=false)
                end
end

#Figure S3 (supplementary material): spatial evolution of beak tip
figure("Figure S3", figsize=[12,6])

suby_low = subplot(2, 3, 1)
[beak_trajectory("y", "full", "low") beak_trajectory("y", "moult", "low")]

subz_low = subplot(2, 3, 4)
[beak_trajectory("z", "full", "low") beak_trajectory("z", "moult", "low")]

suby_mid = subplot(2, 3, 2)
[beak_trajectory("y", "full", "mid") beak_trajectory("y", "moult", "mid")]

subz_mid = subplot(2, 3, 5)
[beak_trajectory("z", "full", "mid") beak_trajectory("z", "moult", "mid")]

suby_high = subplot(2, 3, 3)
[beak_trajectory("y", "full", "high") beak_trajectory("y", "moult", "high")]

subz_high = subplot(2, 3, 6)
[beak_trajectory("z", "full", "high") beak_trajectory("z", "moult", "high")]
