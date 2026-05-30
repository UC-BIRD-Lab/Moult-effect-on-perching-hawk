"""
This code reproduces figure S1 from the article
"Tuning for feather loss: wing–tail kinematic adjustments of a moulting red-tailed hawk during perching flight".

Input:
Download dataset from https://doi.org/10.6084/m9.figshare.30370573
(modify the path to where you save this script).

Output:
Beak and keel trajectories.
"""

using DelimitedFiles, Dierckx, PyPlot, PyCall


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


#Video frames of take-off & touch-down (extracted visually)
        moult_TO = [231, 241, 101, 211, 291, 191, 131, 155, 131, 183, 243, 235]
        moult_TD = [821, 831, 721, 771, 841, 761, 763, 759, 723, 739, 775, 811]


#Create a dictionary with all cases: each entry is a different flight cropped to its corresponding take-off and touch-down frames
        moultDat = Dict("1" => moult_flight1[moult_TO[1]:moult_TD[1],:], "2" => moult_flight2[moult_TO[2]:moult_TD[2],:], "3" => moult_flight3[moult_TO[3]:moult_TD[3],:], "4" => moult_flight4[moult_TO[4]:moult_TD[4],:], "5" => moult_flight5[moult_TO[5]:moult_TD[5],:], "6" => moult_flight6[moult_TO[6]:moult_TD[6],:], "7" => moult_flight7[moult_TO[7]:moult_TD[7],:], "8" => moult_flight8[moult_TO[8]:moult_TD[8],:], "9" => moult_flight9[moult_TO[9]:moult_TD[9],:], "10" => moult_flight10[moult_TO[10]:moult_TD[10],:], "11" => moult_flight11[moult_TO[11]:moult_TD[11],:], "12" => moult_flight12[moult_TO[12]:moult_TD[12],:])


#Define color-gradient palette
        perch_grad = [[0.12, 0.55, 0.36], [0.8, 0.53, 0.18], [0.18, 0.19, 0.56]]


#Define a function to plot trajectories
function coordinates_time(marker::LaTeXString, coord::String)  

        #select one trial representing each take-off height
                trials = [1, 5, 3]
                ntrials = length(trials)

        #find the column ID from the digitized flight data (coordinate of marker tracked)
                if marker == L"keel"
                        point = 1
                        linestyle = ":"
                        color_grad = perch_grad
                elseif marker == L"beak"
                        point = 2
                        linestyle = "-"
                        color_grad = perch_grad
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

        #define time range
                range_time = collect(range(0, 1, length=600))

        #define filtering function to discard frames/rows with no data collected (NaN)
                #inputs: column with the data of the marker-coordinate chosen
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
                for trial = 1:ntrials
                        data_raw = moultDat[string(trials[trial])][:, idcol]

                        data_filt = filter_data(data_raw)

                        push!(filtDat, data_filt)  

                end

        #define the variable to plot, 'var'
                var = filtDat*sgn

        #plot data                
                #---Axis
                ax = gca()
                ax.spines["top"].set_visible(false)
                ax.spines["right"].set_visible(false)

                sizedef = 16

                #only display x-axis on bottom subplot
                xlim(0, 1)
                if coord == "x"         
                        ax.spines["bottom"].set_visible(true)
                        xticks(0:1:1, fontsize=sizedef)
                        tick_params(axis="x", direction="in")
                        xlabel("t*", fontsize=sizedef)
                else
                        ax.spines["bottom"].set_visible(false)
                        ax.set_xticks([])
                end

                #set bounds for y-axis
                if coord == "x"
                        ylim(-3, 0)
                        ytickmin = -3
                        ytickmax = 0
                        yticks(ytickmin:3:ytickmax, fontsize=sizedef)
                elseif coord == "y"
                        ylim(-0.5, 0.5)
                        ytickmin = -0.5
                        ytickmax = 0.5
                        yticks(ytickmin:1:ytickmax, fontsize=sizedef)
                elseif coord == "z"
                        ylim(1, 2.5)
                        ytickmin = 1
                        ytickmax = 2.5
                        yticks(ytickmin:1.5:ytickmax, fontsize=sizedef)
                end

                tick_params(axis="y", direction="in")
                ylabel("$coord [m] \n", fontsize=sizedef)

                #---Curves
                for trial = 1:ntrials
                        plot(range_time, var[trial] .+ off, color=color_grad[trial], "$linestyle", linewidth=2)
                end

                if coord == "y"
                        plot([0, 1], [0, 0], "--k", linewidth=0.5)
                end

                #---Legend
                Line2D = pyimport("matplotlib.lines").Line2D
                custom_lines = [Line2D([0], [0], color="k",  linestyle="-"), Line2D([0], [0], color="k", linestyle=":")]

                if coord == "x"
                        legend(loc = "lower right", 
                                fontsize=sizedef,
                                ncols = 1, 
                                handlelength = 1.5,
                                handletextpad = 0.5,
                                custom_lines, ["beak", "keel"],
                                frameon=false)
                end
end

##Figure S1 (supplementary material): Temporal evolution of beak and keel coordinates
figure("Figure S1", figsize=[8,6])

subz = subplot(3, 1, 1)
[coordinates_time(L"beak", "z") coordinates_time(L"keel", "z")]

suby = subplot(3, 1, 2)
[coordinates_time(L"beak", "y") coordinates_time(L"keel", "y")]

subx = subplot(3, 1, 3)
[coordinates_time(L"beak", "x") coordinates_time(L"keel", "x")]
