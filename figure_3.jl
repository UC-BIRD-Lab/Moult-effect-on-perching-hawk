"""
Figure 3: span (wrist and tail) & tail incidence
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
        green_grad = [[0.06, 0.32, 0.24], [0.11, 0.37, 0.29], [0.17, 0.42, 0.33], [0.23, 0.47, 0.37], [0.29, 0.52, 0.41], [0.34, 0.56, 0.45], [0.4, 0.62, 0.49], [0.45, 0.66, 0.53], [0.51, 0.71, 0.57], [0.57, 0.76, 0.62], [0.63, 0.81, 0.65], [0.68, 0.86, 0.7]]
        blue_grad = [[0.0, 0.0, 0.28], [0.0, 0.08, 0.34], [0.03, 0.15, 0.4], [0.08, 0.21, 0.46], [0.14, 0.27, 0.52], [0.19, 0.34, 0.58], [0.25, 0.41, 0.64], [0.31, 0.47, 0.71], [0.38, 0.55, 0.77], [0.44, 0.61, 0.84], [0.51, 0.69, 0.9], [0.57, 0.76, 0.97]]
        red_grad = [[0.24, 0.02, 0.02], [0.3, 0.09, 0.09], [0.37, 0.15, 0.15], [0.44, 0.22, 0.22], [0.5, 0.28, 0.28], [0.57, 0.34, 0.34], [0.64, 0.41, 0.41], [0.71, 0.47, 0.47], [0.77, 0.53, 0.53], [0.84, 0.6, 0.6], [0.91, 0.66, 0.66], [0.97, 0.73, 0.73]]
        grey_grad = [[0.9, 0.9, 0.9], [0.8, 0.8, 0.8], [0.6, 0.6, 0.6], [0.4, 0.4, 0.4], [0.2, 0.2, 0.2], [0.1, 0.1, 0.1]]
        purple_grad = [[0.25, 0.08, 0.44], [0.35, 0.14, 0.54], [0.62, 0.31, 0.87]]
        orange_grad = [[1, 0.44, 0], [1, 0.52, 0], [1, 0.62, 0]] #0.98, 0.69, 0.27
        # perch_grad = [[0.03, 0.67, 0.45], [0.65, 0.35, 0], [0, 0, 0.25]]
        perch_grad = [[0.12, 0.55, 0.36], [0.8, 0.53, 0.18], [0.18, 0.19, 0.56]]


#-------------------------------------------------------------------------------
function span_incidence_time(feathering::String, perch::String, graphpos::Int64)

        #Group trials per feathering condition & perch height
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
                                trials = [1, 4, 8, 9, 12, 13]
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

        #Define function to get ID of columns of interest from digitized flight data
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

        #Define functions to create an Nx3 matrix of coordinates (x-y-z for beak, R1, R6_l and R6_r) and respective 95% CI from flight data 
                function marker_coordinates(flight_id::Int64, marker::String)
                        if feathering == "molt"
                                col_x = moltDat[string(flight_id)][:, get_id(marker, "x")]
                                col_y = moltDat[string(flight_id)][:, get_id(marker, "y")]
                                col_z = moltDat[string(flight_id)][:, get_id(marker, "z")]
                        elseif feathering == "full"
                                col_x = fullDat[string(flight_id)][:, get_id(marker, "x")]
                                col_y = fullDat[string(flight_id)][:, get_id(marker, "y")]
                                col_z = fullDat[string(flight_id)][:, get_id(marker, "z")]
                        end

                        marker_coords = [col_x, col_y, col_z]

                        return marker_coords
                end
                function marker_deviation(flight_id::Int64, marker::String)
                        if feathering == "molt"
                                col_x = molt95CI[string(flight_id)][:, get_id(marker, "x")]
                                col_y = molt95CI[string(flight_id)][:, get_id(marker, "y")]
                                col_z = molt95CI[string(flight_id)][:, get_id(marker, "z")]
                        elseif feathering == "full"
                                col_x = full95CI[string(flight_id)][:, get_id(marker, "x")]
                                col_y = full95CI[string(flight_id)][:, get_id(marker, "y")]
                                col_z = full95CI[string(flight_id)][:, get_id(marker, "z")]
                        end

                        marker_dev = [col_x, col_y, col_z]

                        return marker_dev
                end

        #Define time range
                nframes = 600
                range_time = collect(range(0,1, length=nframes))

        #Define filtering function to discard frames/rows with no data collected (NaN)
                function filter_data(in_dat::Vector{Vector{Float64}})   #input: column with the data of the marker-coordinate chosen
                        #create lists to store valid data for the 3 coordinates of each marker and the flight time
                        clean_x = []
                        clean_y = []
                        clean_z = []
                        clean_t = []

                        x_coord = in_dat[1]
                        y_coord = in_dat[2]
                        z_coord = in_dat[3]
                        for i = 1:1:length(x_coord)
                                if x_coord[i] !== NaN
                                        push!(clean_x, x_coord[i])
                                        push!(clean_y, y_coord[i])
                                        push!(clean_z, z_coord[i])
                                        push!(clean_t, i/length(x_coord))
                                end
                        end
                        #fit spline to data points stored in each list
                        spline_x = Spline1D(clean_t, clean_x; k=3)
                        spline_y = Spline1D(clean_t, clean_y; k=3)
                        spline_z = Spline1D(clean_t, clean_z; k=3)
                        out_x = evaluate(spline_x, range_time)
                        out_y = evaluate(spline_y, range_time)
                        out_z = evaluate(spline_z, range_time)

                        out_dat = [out_x, out_y, out_z]

                        return out_dat
                end

        #Calculate biomechanics variables: tail incidence, tail span and wing span
                var0 = []; var1 = []; var2 = [];
                dev0 = []; dev1 = []; dev2 = [];

                for trial = 1:ntrials

                        #raw data
                        beak_coords_raw = marker_coordinates(trials[trial], "beak")
                        R1_coords_raw = marker_coordinates(trials[trial], "R1")
                        R6l_coords_raw = marker_coordinates(trials[trial], "R6_l")
                        R6r_coords_raw = marker_coordinates(trials[trial], "R6_r")
                        wl_coords_raw = marker_coordinates(trials[trial], "wrist_l")
                        wr_coords_raw = marker_coordinates(trials[trial], "wrist_r")

                        beak_dev_raw = marker_deviation(trials[trial], "beak")
                        R1_dev_raw = marker_deviation(trials[trial], "R1")
                        R6l_dev_raw = marker_deviation(trials[trial], "R6_l")
                        R6r_dev_raw = marker_deviation(trials[trial], "R6_r")
                        wl_dev_raw = marker_deviation(trials[trial], "wrist_l")
                        wr_dev_raw = marker_deviation(trials[trial], "wrist_r")

                        #clean data
                        beak_coords = filter_data(beak_coords_raw)
                        R1_coords = filter_data(R1_coords_raw)
                        R6l_coords = filter_data(R6l_coords_raw)
                        R6r_coords = filter_data(R6r_coords_raw)
                        wl_coords = filter_data(wl_coords_raw)
                        wr_coords = filter_data(wr_coords_raw)

                        beak_dev = filter_data(beak_dev_raw)
                        R1_dev = filter_data(R1_dev_raw)
                        R6l_dev = filter_data(R6l_dev_raw)
                        R6r_dev = filter_data(R6r_dev_raw)
                        wl_dev = filter_data(wl_dev_raw)
                        wr_dev = filter_data(wr_dev_raw)

                        #(from Python) Read data containing tail hinge coordinates generated with Python
                        if feathering == "molt"
                                hinge_py = readdlm("hingeCoords/real/molt/hingeCoords_flight$(trials[trial]).csv", ',', skipstart=1)
                        elseif feathering == "full"
                                hinge_py = readdlm("hingeCoords/real/full/hingeCoords_flight$(trials[trial]).csv", ',', skipstart=1)
                        end
                        hinge_py_off = [-(hinge_py[:,1] .+ 1), -hinge_py[:,2], hinge_py[:,3] .- 1.5]    #correct coordinates with filming axis
                        hinge_coords = filter_data(hinge_py_off)

                        #Define function to get normal vector to plane defined with three known points
                        function normal_to_plane_3pts(pt1::Vector{Vector{Float64}}, pt2::Vector{Vector{Float64}}, pt3::Vector{Vector{Float64}})
                                vec1 = reduce(hcat, (pt2 .- pt1))
                                vec2 = reduce(hcat, (pt3 .- pt1))

                                vec_norm = zeros(length(vec1[:,1]), 3)
                                for i = 1:length(vec1[:,1])
                                        vec_norm[i,1], vec_norm[i,2], vec_norm[i,3] = cross(vec1[i,:], vec2[i,:])
                                end

                                return vec_norm
                        end


                        #1. Compute tail incidence
                        n_tail = normal_to_plane_3pts(R1_coords, R6l_coords, R6r_coords)
                        n_ref = reduce(hcat, (hinge_coords .- beak_coords))

                        tail_incidence = acosd.((dot.(eachrow(n_tail), eachrow(n_ref))) ./ (norm.(eachrow(n_tail), 2) .* norm.(eachrow(n_ref), 2))) .- 90

                        push!(var0, tail_incidence)
                        # push!(dev0, tail_incidence_dev)

                        # Extract values for statistical analysis
                                # Extract the maximum value just after takeoff (~ 0.2 < t* < 0.3)
                        max_ind_TO = maximum(tail_incidence[120:180])
                        # println(max_ind_TO)

                                # Extract the maximum value just before touchdown (~ t* > 0.95)
                        max_ind_TD = maximum(tail_incidence[findlast(a -> a <= 0, tail_incidence):end])
                        # println(max_ind_TD)

                                # Extract mean value and standard deviation during the flapping phase (~ 1st peak < t* < 0.9)
                        flap_frames = 120+argmax(tail_incidence[120:180]):540
                        mean_ind_flap = mean(tail_incidence[flap_frames])
                        # println(mean_ind_flap)


                        #2. Compute span (tail & wing)
                        tailspan = sqrt.((R6l_coords[1] .- R6r_coords[1]).^2 .+ (R6l_coords[2] .- R6r_coords[2]).^2 .+ (R6l_coords[3] .- R6r_coords[3]).^2)
                        wristspan = sqrt.((wl_coords[1] .- wr_coords[1]).^2 .+ (wl_coords[2] .- wr_coords[2]).^2 .+ (wl_coords[3] .- wr_coords[3]).^2)
                       
                        tailspan_dev = sqrt.((R6l_dev[1] .- R6r_dev[1]).^2 .+ (R6l_dev[2] .- R6r_dev[2]).^2 .+ (R6l_dev[3] .- R6r_dev[3]).^2)
                        wristspan_dev = sqrt.((wl_dev[1] .- wr_dev[1]).^2 .+ (wl_dev[2] .- wr_dev[2]).^2 .+ (wl_dev[3] .- wr_dev[3]).^2)

                        push!(var1, tailspan)
                        push!(var2, wristspan)

                        push!(dev1, tailspan_dev)
                        push!(dev2, wristspan_dev)

                end

        #Compute the mean value of all trials, 'avg', and of all deviations, 'avgci'; compute the standard deviation, 'sdv', from the mean
                avg0 = mean(var0, dims=1)[1]
                avg1 = mean(var1, dims=1)[1]
                avg2 = mean(var2, dims=1)[1]
                
                # avgci0 = mean(dev0, dims=1)[1]
                avgci1 = mean(dev1, dims=1)[1]
                avgci2 = mean(dev2, dims=1)[1]

                sdv0 = std(var0)*1.96
                sdv1 = std(var1)*1.96
                sdv2 = std(var2)*1.96

                #compute mean value and standard deviation (2SD) of tail incidence during the flapping phase of the flight (from 1st peak to t*=0.9)
                flap_frames = 120+argmax(avg0[120:180]):540
                flap_time = range_time[flap_frames]
                mean_flap = mean(avg0[flap_frames])
                sd_flap = stdm(avg0[flap_frames], mean_flap)*1.96
                println("Mean tail incidence ± 2SD for "*"$(feathering) tail"*" and "*"$(perch) perch"*" is: ", mean_flap, " ± ", sd_flap, " deg")

                #compute mean value and standard deviation (2SD) of tail span during the second half of the flight (t*>0.5)
                mean_2half = mean(avg1[round(Int,length(range_time)/2):end])
                sd_2half = stdm(avg1[round(Int,length(range_time)/2):end], mean_2half)*1.96
                println("Mean tail span ± 2SD for "*"$(feathering) tail"*" and "*"$(perch) perch"*" is: ", mean_2half, " ± ", sd_2half, " m")
                println("RSD for "*"$(feathering) tail"*" and "*"$(perch) perch"*" is: ", (sd_2half/1.96)/mean_2half*100)      #Relative SD, RSD = (Standard Deviation / Mean) * 100


        #Plot data
                alpha_custom = 0.25
                sizedef = 16

        #1. Tail span
                figure("Tail", figsize=[12,4])
                subl = subplot(3, 2, graphpos)
                
                #Axis
                axis([0, 1, 0.15, 0.45])
                xticks(0:0.25:1, fontsize=sizedef)
                yticks(0.2:0.1:0.4, fontsize=sizedef)
                subl.spines["left"].set_visible(true)
                subl.spines["top"].set_visible(false) 
                subl.spines["right"].set_visible(false)
                if perch == "low"
                        xlabel("t*\n\n(a)", fontsize=sizedef)
                        subl.spines["bottom"].set_visible(true)                     
                elseif perch == "mid"
                        ylabel("Tail span [m] \n", fontsize=sizedef)
                        subl.spines["bottom"].set_visible(false)
                        subl.set_xticks([])
                elseif perch == "high"
                        subl.spines["bottom"].set_visible(false)
                        subl.set_xticks([])
                end

                #Curves
                if feathering == "molt"
                        plot(range_time, avg1, color=shade_tail, "--", linewidth=2)
                        plot(range_time, var1[1], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var1[2], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var1[3], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var1[4], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plt.text(0.88, 0.25, L"n_m = "*"$(ntrials)")
                elseif feathering == "full"
                        plot(range_time, avg1, color=shade_tail, "-", linewidth=2)
                        plot(range_time, var1[1], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var1[2], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var1[3], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var1[4], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plt.text(0.88, 0.45, L"n_f = "*"$(ntrials)")
                        if perch == "mid"
                                plot(range_time, var1[5], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                                plot(range_time, var1[6], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        end
                end
                # fill_between(range_time, avg1, avg1 .+ sdv1, color=shade_tail, alpha=0.2)
                # fill_between(range_time, avg1, avg1 .- sdv1, color=shade_tail, alpha=0.2)


        #1B. Tail span during 2nd half --> Supplementary material
                figure("Tail 2nd half", figsize=[12,4])

                subl = subplot(3, 2, graphpos)
                #Axis
                axis([0.5, 1, 0.15, 0.45])
                xticks(0.5:0.25:1, fontsize=sizedef)
                yticks(0.2:0.1:0.4, fontsize=sizedef)
                subl.spines["left"].set_visible(true)
                subl.spines["top"].set_visible(false) 
                subl.spines["right"].set_visible(false)
                if perch == "low"
                        xlabel("t*", fontsize=sizedef)
                        subl.spines["bottom"].set_visible(true)                     
                elseif perch == "mid"
                        ylabel("Tail span [m] \n", fontsize=sizedef)
                        subl.spines["bottom"].set_visible(false)
                        subl.set_xticks([])
                elseif perch == "high"
                        subl.spines["bottom"].set_visible(false)
                        subl.set_xticks([])
                end
                #Curves
                if feathering == "full"
                        plot(range_time, avg1, color=shade_tail, "-", linewidth=2)
                        plot(range_time, var1[1], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var1[2], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var1[3], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var1[4], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        plt.text(0.55, 0.45, "RSD = "*string(round((sd_2half/1.96)/mean_2half*100, digits=1))*"% "*L"(n = "*"$(ntrials))")
                        if perch == "mid"
                                plot(range_time, var1[5], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                                plot(range_time, var1[6], color=shade_tail, "-", linewidth=1, alpha=alpha_custom)
                        end
                        plot([range_time[round(Int,length(range_time)/2)], range_time[end]], [mean_2half, mean_2half], "-k", linewidth=2)
                        fill_between(range_time[round(Int,length(range_time)/2):end], mean_2half, mean_2half .+ sd_2half, color=shade_tail, alpha=0.2)
                        fill_between(range_time[round(Int,length(range_time)/2):end], mean_2half, mean_2half .- sd_2half, color=shade_tail, alpha=0.2)
                end

                subr = subplot(3, 2, graphpos+1)
                #Axis
                axis([0.5, 1, 0.15, 0.45])
                xticks(0.5:0.25:1, fontsize=sizedef)
                yticks(0.2:0.1:0.4, fontsize=sizedef)
                subr.spines["left"].set_visible(false)
                subr.spines["top"].set_visible(false) 
                subr.spines["right"].set_visible(true)
                if perch == "low"
                        xlabel("t*", fontsize=sizedef)
                        subr.yaxis.tick_right()
                        subr.spines["bottom"].set_visible(true)                     
                elseif perch == "mid"
                        subr.set_xticks([])
                        subr.yaxis.tick_right()
                        ylabel("\n Tail span [m] \n", fontsize=sizedef)
                        subr.yaxis.set_label_position("right")
                        subr.spines["bottom"].set_visible(false)
                elseif perch == "high"
                        subr.set_xticks([])
                        subr.yaxis.tick_right()
                        subr.spines["bottom"].set_visible(false)
                end
                #Curves
                if feathering == "molt"
                        plot(range_time, avg1, color=shade_tail, "--", linewidth=2)
                        plot(range_time, var1[1], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var1[2], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var1[3], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var1[4], color=shade_tail, "--", linewidth=1, alpha=alpha_custom)
                        plt.text(0.55, 0.4, "RSD = "*string(round((sd_2half/1.96)/mean_2half*100, digits=1))*"% "*L"(n = "*"$(ntrials))")
                        plot([range_time[round(Int,length(range_time)/2)], range_time[end]], [mean_2half, mean_2half], "--k", linewidth=2)
                        fill_between(range_time[round(Int,length(range_time)/2):end], mean_2half, mean_2half .+ sd_2half, color=shade_tail, alpha=0.2)
                        fill_between(range_time[round(Int,length(range_time)/2):end], mean_2half, mean_2half .- sd_2half, color=shade_tail, alpha=0.2)
                end


        #2. Tail incidence
                figure("Tail")
                subr = subplot(3, 2, graphpos+1)

                #Axis
                axis([0, 1, -90, 90])
                xticks(0:0.25:1, fontsize=sizedef)
                yticks(-45:45:90, fontsize=sizedef)
                subr.spines["left"].set_visible(false)
                subr.spines["top"].set_visible(false) 
                subr.spines["right"].set_visible(true)
                if perch == "low"
                        xlabel("t*\n\n(b)", fontsize=sizedef)
                        subr.yaxis.tick_right()
                        subr.spines["bottom"].set_visible(true)                     
                elseif perch == "mid"
                        subr.set_xticks([])
                        subr.yaxis.tick_right()
                        ylabel("\n Tail incidence "*L"[^{\circ}]", fontsize=sizedef)
                        subr.yaxis.set_label_position("right")
                        subr.spines["bottom"].set_visible(false)
                elseif perch == "high"
                        subr.set_xticks([])
                        subr.yaxis.tick_right()
                        subr.spines["bottom"].set_visible(false)
                end

                #Curves
                plot([0,1], [0,0], "--k", linewidth=1)

                if feathering == "molt"
                        plot(range_time, avg0, color=shade_incidence, "--", linewidth=2)
                        plot(range_time, var0[1], color=shade_incidence, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var0[2], color=shade_incidence, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var0[3], color=shade_incidence, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var0[4], color=shade_incidence, "--", linewidth=1, alpha=alpha_custom)
                        plt.text(0.88, 90, L"n_m = "*"$(ntrials)")
                        plot([flap_time[1], flap_time[end]], [mean_flap, mean_flap], "--k", linewidth=2)
                elseif feathering == "full"
                        plot(range_time, avg0, color=shade_incidence, "-", linewidth=2)
                        plot(range_time, var0[1], color=shade_incidence, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var0[2], color=shade_incidence, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var0[3], color=shade_incidence, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var0[4], color=shade_incidence, "-", linewidth=1, alpha=alpha_custom)
                        plt.text(0.88, -60, L"n_f = "*"$(ntrials)")
                        plot([flap_time[1], flap_time[end]], [mean_flap, mean_flap], "-k", linewidth=2)
                        if perch == "mid"
                                plot(range_time, var0[5], color=shade_incidence, "-", linewidth=1, alpha=alpha_custom)
                                plot(range_time, var0[6], color=shade_incidence, "-", linewidth=1, alpha=alpha_custom)
                        end
                end
                # fill_between(range_time, avg0, avg0 .+ sdv0, color=shade_incidence, alpha=0.1)
                # fill_between(range_time, avg0, avg0 .- sdv0, color=shade_incidence, alpha=0.1)


        #3. Wing span
                figure("Wing", figsize=[12,4])
                # subplot(3, 1, graphpos)

                # avg2 = avg2/maximum(avg2)
                if feathering == "molt"
                        plot(range_time, avg2, color=shade_wrist, "--", linewidth=2)
                        plot(range_time, var2[1], color=shade_wrist, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var2[2], color=shade_wrist, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var2[3], color=shade_wrist, "--", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var2[4], color=shade_wrist, "--", linewidth=1, alpha=alpha_custom)
                elseif feathering == "full"
                        plot(range_time, avg2, color=shade_wrist, "-", linewidth=2)
                        plot(range_time, var2[1], color=shade_wrist, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var2[2], color=shade_wrist, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var2[3], color=shade_wrist, "-", linewidth=1, alpha=alpha_custom)
                        plot(range_time, var2[4], color=shade_wrist, "-", linewidth=1, alpha=alpha_custom)
                        if perch == "mid"
                                plot(range_time, var2[5], color=shade_wrist, "-", linewidth=1, alpha=alpha_custom)
                                plot(range_time, var2[6], color=shade_wrist, "-", linewidth=1, alpha=alpha_custom)
                        end
                end
                # fill_between(range_time, avg2, avg2 .+ sdv2, color=shade_wrist, alpha=0.2)
                # fill_between(range_time, avg2, avg2 .- sdv2, color=shade_wrist, alpha=0.2)

                axis([0, 1, 0.05, 0.55])
                xticks(0:0.2:1, fontsize=sizedef)
                yticks(0.1:0.1:0.5, fontsize=sizedef)
                xlabel("t*", fontsize=sizedef)
                ylabel("Wing span [m]", fontsize=sizedef)
                
                legend(loc="lower right", 
                        fontsize=sizedef+2,
                        ncols = 1, 
                        handlelength=1.75,
                        handletextpad=0.5,
                        frameon=false)

end

span_incidence_time("full", "high", 1)
span_incidence_time("full", "mid", 3)
span_incidence_time("full", "low", 5)
span_incidence_time("molt", "high", 1)
span_incidence_time("molt", "mid", 3)
span_incidence_time("molt", "low", 5)
