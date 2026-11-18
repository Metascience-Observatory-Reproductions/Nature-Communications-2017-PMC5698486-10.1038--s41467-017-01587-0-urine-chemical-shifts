% Regenerates the chemical-shift tables of PMC5698486 (Takis et al., Nat Commun 2017; 8: 1662)
% from MATLAB's default random stream: one seed, one draw of 13303 numbers, then one line per
% published block of cells. Each line gives the file, sheet, Excel column, first Excel row and
% the generated values: a constant plus coefficient times a window of u, one term per window
% (windows of u are 1-based, so the first 40 draws are u(1:40)).
rng('default');                      % Mersenne Twister, seed 5489
u = rand(13303, 1);
G = cell(0, 5);                      % file, sheet, column, first row, values

% Supplementary Data 2, sheet "acetate H4 (s)"
G(end+1,:) = {'MOESM4', 'acetate H4 (s)', 'B', 3, 1.923 + 0.007*u(1:40)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'acetate H4 (s)', 'C', 3, 1.9228 + 0.007*u(1:40) + 0.0004*u(41:80)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'acetate H4 (s)', 'D', 3, 1.92285 + 0.007*u(1:40) + 0.0003*u(81:120)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'acetate H4 (s)', 'E', 3, 1.9228 + 0.007*u(1:40) + 0.0004*u(121:160)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "L-alanine H6 (d)"
G(end+1,:) = {'MOESM4', 'L-alanine H6 (d)', 'B', 3, 1.4831 + 0.0092*u(161:200)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'L-alanine H6 (d)', 'C', 3, 1.483 + 0.0092*u(161:200) + 0.0002*u(241:280)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'L-alanine H6 (d)', 'D', 3, 1.483 + 0.0092*u(161:200) + 0.0002*u(241:280)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'L-alanine H6 (d)', 'E', 3, 1.483 + 0.0092*u(161:200) + 0.0002*u(321:360)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "3-aminoisobutyrate H7 (d)"
G(end+1,:) = {'MOESM4', '3-aminoisobutyrate H7 (d)', 'B', 3, 1.195 + 0.0056*u(361:400)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', '3-aminoisobutyrate H7 (d)', 'C', 3, 1.1948 + 0.0056*u(361:400) + 0.0004*u(441:480)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', '3-aminoisobutyrate H7 (d)', 'D', 3, 1.1949 + 0.0056*u(361:400) + 0.0002*u(401:440)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', '3-aminoisobutyrate H7 (d)', 'E', 3, 1.1949 + 0.0056*u(361:400) + 0.0002*u(481:520)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "L-asparagine H6a (m)"
G(end+1,:) = {'MOESM4', 'L-asparagine H6a (m)', 'B', 3, 2.8638 + 0.0342*u(521:560)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'L-asparagine H6a (m)', 'C', 3, 2.8636 + 0.0342*u(521:560) + 0.0004*u(561:600)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'L-asparagine H6a (m)', 'D', 3, 2.8636 + 0.0342*u(521:560) + 0.0004*u(601:640)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'L-asparagine H6a (m)', 'E', 3, 2.86355 + 0.0342*u(521:560) + 0.0005*u(641:680)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "L-asparagine H6b (m)"
G(end+1,:) = {'MOESM4', 'L-asparagine H6b (m)', 'B', 3, 2.9506 + 0.0161*u(681:720)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'L-asparagine H6b (m)', 'C', 3, 2.95035 + 0.0161*u(681:720) + 0.0005*u(721:760)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'L-asparagine H6b (m)', 'D', 3, 2.9504 + 0.0161*u(681:720) + 0.0004*u(761:800)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'L-asparagine H6b (m)', 'E', 3, 2.95035 + 0.0161*u(681:720) + 0.0005*u(801:840)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "L-aspartate H6 (dd)"
G(end+1,:) = {'MOESM4', 'L-aspartate H6 (dd)', 'B', 3, 2.81 + 0.0116*u(921:960)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'L-aspartate H6 (dd)', 'C', 3, 2.8097 + 0.0116*u(921:960) + 0.0006*u(961:1000)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'L-aspartate H6 (dd)', 'D', 3, 2.8098 + 0.0116*u(921:960) + 0.0004*u(1001:1040)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'L-aspartate H6 (dd)', 'E', 3, 2.80975 + 0.0116*u(921:960) + 0.0005*u(1041:1080)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "betaine H5,7,8 (s)"
G(end+1,:) = {'MOESM4', 'betaine H5,7,8 (s)', 'B', 3, 3.2663 + 0.0063*u(1081:1120)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'betaine H5,7,8 (s)', 'C', 3, 3.2661 + 0.0063*u(1081:1120) + 0.0004*u(1121:1160)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'betaine H5,7,8 (s)', 'D', 3, 3.2662 + 0.0063*u(1081:1120) + 0.0002*u(1161:1200)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'betaine H5,7,8 (s)', 'E', 3, 3.2661 + 0.0063*u(1081:1120) + 0.0004*u(1201:1240)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "betaine H3 (s)"
G(end+1,:) = {'MOESM4', 'betaine H3 (s)', 'B', 3, 3.9033 + 0.009*u(1241:1280)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'betaine H3 (s)', 'C', 3, 3.9031 + 0.009*u(1241:1280) + 0.0004*u(1281:1320)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'betaine H3 (s)', 'D', 3, 3.9031 + 0.009*u(1241:1280) + 0.0004*u(1321:1360)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'betaine H3 (s)', 'E', 3, 3.90305 + 0.009*u(1241:1280) + 0.0005*u(1361:1400)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "trans-aconitate H5 (s)"
G(end+1,:) = {'MOESM4', 'trans-aconitate H5 (s)', 'B', 3, 6.587 + 0.0321*u(41:80)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'trans-aconitate H5 (s)', 'C', 3, 6.5868 + 0.0321*u(41:80) + 0.0004*u(521:560)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'trans-aconitate H5 (s)', 'D', 3, 6.5867 + 0.0321*u(41:80) + 0.0005*u(601:640)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'trans-aconitate H5 (s)', 'E', 3, 6.5867 + 0.0321*u(41:80) + 0.0007*u(561:600)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "creatine H4 (s)"
G(end+1,:) = {'MOESM4', 'creatine H4 (s)', 'B', 3, 3.9332 + 0.01*u(1401:1440)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'creatine H4 (s)', 'C', 3, 3.933 + 0.01*u(1401:1440) + 0.0004*u(1441:1480)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'creatine H4 (s)', 'D', 3, 3.9331 + 0.01*u(1401:1440) + 0.0002*u(1481:1520)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'creatine H4 (s)', 'E', 3, 3.933 + 0.01*u(1401:1440) + 0.0004*u(1521:1560)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "creatine H6 (s)"
G(end+1,:) = {'MOESM4', 'creatine H6 (s)', 'B', 3, 3.0394 + 0.0067*u(1561:1600) + 0.0002*u(1601:1640)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'creatine H6 (s)', 'C', 3, 3.03935 + 0.0067*u(1561:1600) + 0.0003*u(1641:1680)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'creatine H6 (s)', 'D', 3, 3.0395 + 0.0067*u(1561:1600)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'creatine H6 (s)', 'E', 3, 3.03935 + 0.0067*u(1561:1600) + 0.0003*u(1681:1720)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "dimethyl sulfone H4,5 (s)"
G(end+1,:) = {'MOESM4', 'dimethyl sulfone H4,5 (s)', 'B', 3, 3.1581 + 0.0057*u(1721:1760)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'dimethyl sulfone H4,5 (s)', 'C', 3, 3.158 + 0.0057*u(1721:1760) + 0.0002*u(1761:1800)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'dimethyl sulfone H4,5 (s)', 'D', 3, 3.158 + 0.0057*u(1721:1760) + 0.0002*u(1801:1840)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'dimethyl sulfone H4,5 (s)', 'E', 3, 3.158 + 0.0057*u(1721:1760) + 0.0002*u(1841:1880)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "dimethylamine H2,3 (s)"
G(end+1,:) = {'MOESM4', 'dimethylamine H2,3 (s)', 'B', 3, 2.7207 + 0.0103*u(1881:1920)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'dimethylamine H2,3 (s)', 'C', 3, 2.7205 + 0.0103*u(1881:1920) + 0.0004*u(1921:1960)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'dimethylamine H2,3 (s)', 'D', 3, 2.7205 + 0.0103*u(1881:1920) + 0.0004*u(1961:2000)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'dimethylamine H2,3 (s)', 'E', 3, 2.7205 + 0.0103*u(1881:1920) + 0.0004*u(2001:2040)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "erythritol part of H5 (m)"
G(end+1,:) = {'MOESM4', 'erythritol part of H5 (m)', 'B', 3, 3.6889 + 0.0139*u(2041:2080)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'erythritol part of H5 (m)', 'C', 3, 3.6888 + 0.0139*u(2041:2080) + 0.0002*u(2081:2120)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'erythritol part of H5 (m)', 'D', 3, 3.6888 + 0.0139*u(2041:2080) + 0.0002*u(2121:2160)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'erythritol part of H5 (m)', 'E', 3, 3.68875 + 0.0139*u(2041:2080) + 0.0003*u(2161:2200)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "ethanolamine H2 (t)"
G(end+1,:) = {'MOESM4', 'ethanolamine H2 (t)', 'B', 3, 3.8317 + 0.01*u(2241:2280)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'ethanolamine H2 (t)', 'C', 3, 3.8315 + 0.01*u(2241:2280) + 0.0004*u(2281:2320)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'ethanolamine H2 (t)', 'D', 3, 3.83155 + 0.01*u(2241:2280) + 0.0003*u(2321:2360)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'ethanolamine H2 (t)', 'E', 3, 3.83155 + 0.01*u(2241:2280) + 0.0003*u(2361:2400)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "formate H2 (s)"
G(end+1,:) = {'MOESM4', 'formate H2 (s)', 'B', 3, 8.459 + 0.0112*u(2401:2440)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'formate H2 (s)', 'C', 3, 8.45875 + 0.0112*u(2401:2440) + 0.0005*u(2441:2480)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'formate H2 (s)', 'D', 3, 8.4588 + 0.0112*u(2401:2440) + 0.0004*u(2481:2520)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'formate H2 (s)', 'E', 3, 8.4588 + 0.0112*u(2401:2440) + 0.0004*u(2521:2560)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "D-glucose H11 (dd)"
G(end+1,:) = {'MOESM4', 'D-glucose H11 (dd)', 'B', 3, 3.905 + 0.007*u(2561:2600)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'D-glucose H11 (dd)', 'C', 3, 3.9048 + 0.007*u(2561:2600) + 0.0004*u(2601:2640)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'D-glucose H11 (dd)', 'D', 3, 3.9048 + 0.007*u(2561:2600) + 0.0004*u(2641:2680)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'D-glucose H11 (dd)', 'E', 3, 3.9048 + 0.007*u(2561:2600) + 0.0004*u(2681:2720)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "D-glucose part of H4 (t)"
G(end+1,:) = {'MOESM4', 'D-glucose part of H4 (t)', 'B', 3, 3.4984 + 0.0138*u(2721:2760)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'D-glucose part of H4 (t)', 'C', 3, 3.4982 + 0.0138*u(2721:2760) + 0.0004*u(2761:2800)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'D-glucose part of H4 (t)', 'D', 3, 3.4983 + 0.0138*u(2721:2760) + 0.0002*u(2801:2840)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'D-glucose part of H4 (t)', 'E', 3, 3.49825 + 0.0138*u(2721:2760) + 0.0003*u(2841:2880)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "L-glutamine H7a (m) "
G(end+1,:) = {'MOESM4', 'L-glutamine H7a (m) ', 'B', 3, 2.4386 + 0.0091*u(2881:2920)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'L-glutamine H7a (m) ', 'C', 3, 2.43835 + 0.0091*u(2881:2920) + 0.0005*u(2961:3000)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'L-glutamine H7a (m) ', 'D', 3, 2.4384 + 0.0091*u(2881:2920) + 0.0004*u(3001:3040)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'L-glutamine H7a (m) ', 'E', 3, 2.43835 + 0.0091*u(2881:2920) + 0.0005*u(3041:3080)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "L-glutamine H7b (m) "
G(end+1,:) = {'MOESM4', 'L-glutamine H7b (m) ', 'B', 3, 2.47875 + 0.0091*u(2881:2920) + 0.0008*u(2921:2960) + 0.0005*u(3081:3120)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'L-glutamine H7b (m) ', 'C', 3, 2.4788 + 0.0091*u(2881:2920) + 0.0008*u(2921:2960) + 0.0004*u(3161:3200)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'L-glutamine H7b (m) ', 'D', 3, 2.4788 + 0.0091*u(2881:2920) + 0.0008*u(2921:2960) + 0.0004*u(3201:3240)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'L-glutamine H7b (m) ', 'E', 3, 2.47875 + 0.0091*u(2881:2920) + 0.0008*u(2921:2960) + 0.0005*u(3241:3280)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "L-glutamate H6b (m)"
G(end+1,:) = {'MOESM4', 'L-glutamate H6b (m)', 'B', 3, 2.3366 + 0.0129*u(3281:3320)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'L-glutamate H6b (m)', 'C', 3, 2.33635 + 0.0129*u(3281:3320) + 0.0005*u(3361:3400)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'L-glutamate H6b (m)', 'D', 3, 2.3364 + 0.0129*u(3281:3320) + 0.0004*u(3401:3440)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'L-glutamate H6b (m)', 'E', 3, 2.33635 + 0.0129*u(3281:3320) + 0.0005*u(3441:3480)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "L-glutamate H6a (m)"
G(end+1,:) = {'MOESM4', 'L-glutamate H6a (m)', 'B', 3, 2.3672 + 0.0129*u(3281:3320) + 0.0006*u(3321:3360)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'L-glutamate H6a (m)', 'C', 3, 2.36695 + 0.0129*u(3281:3320) + 0.0006*u(3321:3360) + 0.0005*u(3481:3520)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'L-glutamate H6a (m)', 'D', 3, 2.367 + 0.0129*u(3281:3320) + 0.0006*u(3321:3360) + 0.0004*u(3521:3560)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'L-glutamate H6a (m)', 'E', 3, 2.36695 + 0.0129*u(3281:3320) + 0.0006*u(3321:3360) + 0.0005*u(3561:3600)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "glycerol H3,5a (m)"
G(end+1,:) = {'MOESM4', 'glycerol H3,5a (m)', 'B', 3, 3.5677 + 0.0053*u(3601:3640)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'glycerol H3,5a (m)', 'C', 3, 3.56745 + 0.0053*u(3601:3640) + 0.0005*u(3681:3720)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'glycerol H3,5a (m)', 'D', 3, 3.5675 + 0.0053*u(3601:3640) + 0.0004*u(3641:3680)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'glycerol H3,5a (m)', 'E', 3, 3.56745 + 0.0053*u(3601:3640) + 0.0005*u(3721:3760)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "glycerol H3,5b (m)"
G(end+1,:) = {'MOESM4', 'glycerol H3,5b (m)', 'B', 3, 3.6611 + 0.0076*u(3761:3800)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'glycerol H3,5b (m)', 'C', 3, 3.6609 + 0.0076*u(3761:3800) + 0.0004*u(3801:3840)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'glycerol H3,5b (m)', 'D', 3, 3.66095 + 0.0076*u(3761:3800) + 0.0003*u(3841:3880)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'glycerol H3,5b (m)', 'E', 3, 3.66085 + 0.0076*u(3761:3800) + 0.0005*u(3881:3920)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "glycolate H2 (s)"
G(end+1,:) = {'MOESM4', 'glycolate H2 (s)', 'B', 3, 3.9496 + 0.0229*u(4001:4040)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'glycolate H2 (s)', 'C', 3, 3.9494 + 0.0229*u(4001:4040) + 0.0004*u(4081:4120)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'glycolate H2 (s)', 'D', 3, 3.94945 + 0.0229*u(4001:4040) + 0.0003*u(4041:4080)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'glycolate H2 (s)', 'E', 3, 3.94935 + 0.0229*u(4001:4040) + 0.0005*u(4121:4160)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "guanidoacetate H4 (s)"
G(end+1,:) = {'MOESM4', 'guanidoacetate H4 (s)', 'B', 3, 3.7994 + 0.0073*u(4161:4200)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'guanidoacetate H4 (s)', 'C', 3, 3.7992 + 0.0073*u(4161:4200) + 0.0004*u(4201:4240)};  % predicted from the concentration-pH values, rows 3-42
% Supplementary Data 2, sheet "hippurate H10 (d)"
G(end+1,:) = {'MOESM4', 'hippurate H10 (d)', 'B', 3, 3.9693 + 0.0069*u(4401:4440)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'hippurate H10 (d)', 'C', 3, 3.9691 + 0.0069*u(4401:4440) + 0.0004*u(4441:4480)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'hippurate H10 (d)', 'D', 3, 3.9691 + 0.0069*u(4401:4440) + 0.0004*u(4481:4520)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'hippurate H10 (d)', 'E', 3, 3.9691 + 0.0069*u(4401:4440) + 0.0004*u(4521:4560)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "hippurate H3,5 (m)"
G(end+1,:) = {'MOESM4', 'hippurate H3,5 (m)', 'B', 3, 7.5485 + 0.0157*u(4561:4600)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'hippurate H3,5 (m)', 'C', 3, 7.5483 + 0.0157*u(4561:4600) + 0.0004*u(4601:4640)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'hippurate H3,5 (m)', 'D', 3, 7.5484 + 0.0157*u(4561:4600) + 0.0002*u(4641:4680)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'hippurate H3,5 (m)', 'E', 3, 7.5484 + 0.0157*u(4561:4600) + 0.0002*u(4681:4720)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "hippurate H6,2 (m)"
G(end+1,:) = {'MOESM4', 'hippurate H6,2 (m)', 'B', 3, 7.6359 + 0.0158*u(4721:4760)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'hippurate H6,2 (m)', 'C', 3, 7.6358 + 0.0158*u(4721:4760) + 0.0002*u(4761:4800)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'hippurate H6,2 (m)', 'D', 3, 7.6358 + 0.0158*u(4721:4760) + 0.0002*u(4801:4840)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'hippurate H6,2 (m)', 'E', 3, 7.6358 + 0.0158*u(4721:4760) + 0.0002*u(4841:4880)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "L-lysine H8 (m)"
G(end+1,:) = {'MOESM4', 'L-lysine H8 (m)', 'B', 3, 1.732 + 0.0068*u(4881:4920)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'L-lysine H8 (m)', 'C', 3, 1.7319 + 0.0068*u(4881:4920) + 0.0002*u(4921:4960)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'L-lysine H8 (m)', 'D', 3, 1.7319 + 0.0068*u(4881:4920) + 0.0002*u(4961:5000)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'L-lysine H8 (m)', 'E', 3, 1.7319 + 0.0068*u(4881:4920) + 0.0002*u(5001:5040)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "methanol H2 (s)"
G(end+1,:) = {'MOESM4', 'methanol H2 (s)', 'B', 3, 3.365 + 0.006*u(5041:5080)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'methanol H2 (s)', 'C', 3, 3.3649 + 0.006*u(5041:5080) + 0.0002*u(5081:5120)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'methanol H2 (s)', 'D', 3, 3.36495 + 0.006*u(5041:5080) + 0.0001*u(5121:5160)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'methanol H2 (s)', 'E', 3, 3.3649 + 0.006*u(5041:5080) + 0.0002*u(5161:5200)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "myoinositol H2 (t)"
G(end+1,:) = {'MOESM4', 'myoinositol H2 (t)', 'B', 3, 3.288 + 0.019*u(5441:5480)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'myoinositol H2 (t)', 'C', 3, 3.2878 + 0.019*u(5441:5480) + 0.0004*u(5481:5520)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'myoinositol H2 (t)', 'D', 3, 3.2879 + 0.019*u(5441:5480) + 0.0002*u(5521:5560)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'myoinositol H2 (t)', 'E', 3, 3.28785 + 0.019*u(5441:5480) + 0.0003*u(5561:5600)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "myoinositol H4,6 (dd)"
G(end+1,:) = {'MOESM4', 'myoinositol H4,6 (dd)', 'B', 3, 3.5434 + 0.0142*u(5201:5240)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'myoinositol H4,6 (dd)', 'D', 3, 3.5433 + 0.0142*u(5201:5240) + 0.0002*u(5241:5280)};  % predicted from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "myoinositol H1,3 (t)"
G(end+1,:) = {'MOESM4', 'myoinositol H1,3 (t)', 'B', 3, 3.6283 + 0.0108*u(5601:5640)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'myoinositol H1,3 (t)', 'C', 3, 3.62805 + 0.0108*u(5601:5640) + 0.0005*u(5641:5680)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'myoinositol H1,3 (t)', 'D', 3, 3.62815 + 0.0108*u(5601:5640) + 0.0003*u(5681:5720)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'myoinositol H1,3 (t)', 'E', 3, 3.62805 + 0.0108*u(5601:5640) + 0.0005*u(5721:5760)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "propylene glycol H5 (d)"
G(end+1,:) = {'MOESM4', 'propylene glycol H5 (d)', 'B', 3, 1.1452 + 0.0048*u(5761:5800)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'propylene glycol H5 (d)', 'C', 3, 1.1451 + 0.0048*u(5761:5800) + 0.0002*u(5801:5840)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'propylene glycol H5 (d)', 'D', 3, 1.1451 + 0.0048*u(5761:5800) + 0.0002*u(5841:5880)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'propylene glycol H5 (d)', 'E', 3, 1.1451 + 0.0048*u(5761:5800) + 0.0002*u(5881:5920)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "succinate H4,5 (s)"
G(end+1,:) = {'MOESM4', 'succinate H4,5 (s)', 'B', 3, 2.4071 + 0.0129*u(5921:5960)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'succinate H4,5 (s)', 'C', 3, 2.40685 + 0.0129*u(5921:5960) + 0.0005*u(5961:6000)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'succinate H4,5 (s)', 'D', 3, 2.40695 + 0.0129*u(5921:5960) + 0.0003*u(6001:6040)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'succinate H4,5 (s)', 'E', 3, 2.40695 + 0.0129*u(5921:5960) + 0.0003*u(6041:6080)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "trimethylamine-N-oxide H1,3,4 s"
G(end+1,:) = {'MOESM4', 'trimethylamine-N-oxide H1,3,4 s', 'B', 3, 3.2692 + 0.0098*u(6081:6120)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'trimethylamine-N-oxide H1,3,4 s', 'C', 3, 3.26895 + 0.0098*u(6081:6120) + 0.0005*u(6161:6200)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'trimethylamine-N-oxide H1,3,4 s', 'D', 3, 3.26905 + 0.0098*u(6081:6120) + 0.0003*u(6121:6160)};  % predicted from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "taurine H5 (t)"
G(end+1,:) = {'MOESM4', 'taurine H5 (t)', 'B', 3, 3.2665 + 0.0075*u(6241:6280)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'taurine H5 (t)', 'C', 3, 3.2663 + 0.0075*u(6241:6280) + 0.0004*u(6281:6320)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'taurine H5 (t)', 'D', 3, 3.2664 + 0.0075*u(6241:6280) + 0.0002*u(6321:6360)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'taurine H5 (t)', 'E', 3, 3.26635 + 0.0075*u(6241:6280) + 0.0003*u(6361:6400)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "taurine H6 (t)"
G(end+1,:) = {'MOESM4', 'taurine H6 (t)', 'B', 3, 3.422 + 0.0208*u(6401:6440)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'taurine H6 (t)', 'C', 3, 3.42175 + 0.0208*u(6401:6440) + 0.0005*u(6441:6480)};  % predicted from the concentration-pH values, rows 3-42
% Supplementary Data 2, sheet "trigonelline H9 (s)"
G(end+1,:) = {'MOESM4', 'trigonelline H9 (s)', 'B', 3, 4.4413 + 0.0107*u(6641:6680)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'trigonelline H9 (s)', 'C', 3, 4.4411 + 0.0107*u(6641:6680) + 0.0004*u(6681:6720)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'trigonelline H9 (s)', 'D', 3, 4.4411 + 0.0107*u(6641:6680) + 0.0004*u(6721:6760)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'trigonelline H9 (s)', 'E', 3, 4.4411 + 0.0107*u(6641:6680) + 0.0004*u(6761:6800)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "trigonelline H1 (s)"
G(end+1,:) = {'MOESM4', 'trigonelline H1 (s)', 'B', 3, 9.12 + 0.0106*u(6801:6840)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'trigonelline H1 (s)', 'C', 3, 9.1198 + 0.0106*u(6801:6840) + 0.0004*u(6841:6880)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'trigonelline H1 (s)', 'D', 3, 9.1199 + 0.0106*u(6801:6840) + 0.0002*u(6881:6920)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'trigonelline H1 (s)', 'E', 3, 9.11985 + 0.0106*u(6801:6840) + 0.0003*u(6921:6960)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "L-serine H3 (dd)"
G(end+1,:) = {'MOESM4', 'L-serine H3 (dd)', 'B', 3, 3.854 + 0.017*u(161:200)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'L-serine H3 (dd)', 'C', 3, 3.8538 + 0.017*u(161:200) + 0.0004*u(761:800)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'L-serine H3 (dd)', 'D', 3, 3.8537 + 0.017*u(161:200) + 0.0006*u(801:840)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'L-serine H3 (dd)', 'E', 3, 3.8536 + 0.017*u(161:200) + 0.0008*u(841:880)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "tartrate H4,6 (s)"
G(end+1,:) = {'MOESM4', 'tartrate H4,6 (s)', 'B', 3, 4.339 + 0.026*u(241:280)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'tartrate H4,6 (s)', 'C', 3, 4.3389 + 0.026*u(241:280) + 0.0003*u(961:1000)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'tartrate H4,6 (s)', 'D', 3, 4.3387 + 0.026*u(241:280) + 0.0005*u(921:960)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'tartrate H4,6 (s)', 'E', 3, 4.3387 + 0.026*u(241:280) + 0.0007*u(881:920)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "L-threonine H6 (d)"
G(end+1,:) = {'MOESM4', 'L-threonine H6 (d)', 'B', 3, 3.5998 + 0.023*u(6961:7000)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'L-threonine H6 (d)', 'C', 3, 3.59955 + 0.023*u(6961:7000) + 0.0005*u(7001:7040)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'L-threonine H6 (d)', 'D', 3, 3.5996 + 0.023*u(6961:7000) + 0.0004*u(7041:7080)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'L-threonine H6 (d)', 'E', 3, 3.5996 + 0.023*u(6961:7000) + 0.0004*u(7081:7120)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "L-threonine H4 (m)"
G(end+1,:) = {'MOESM4', 'L-threonine H4 (m)', 'B', 3, 4.261 + 0.02*u(121:160)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'L-threonine H4 (m)', 'C', 3, 4.2608 + 0.02*u(121:160) + 0.0004*u(1001:1040)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'L-threonine H4 (m)', 'D', 3, 4.2608 + 0.02*u(121:160) + 0.0004*u(1041:1080)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'L-threonine H4 (m)', 'E', 3, 4.2608 + 0.02*u(121:160) + 0.0004*u(1041:1080)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "L-histidine H5 (s)"
G(end+1,:) = {'MOESM4', 'L-histidine H5 (s)', 'B', 3, 7.084 + 0.136*u(81:120)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'L-histidine H5 (s)', 'C', 3, 7.0835 + 0.136*u(81:120) + 0.001*u(641:680)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'L-histidine H5 (s)', 'D', 3, 7.0832 + 0.136*u(81:120) + 0.0016*u(721:760)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'L-histidine H5 (s)', 'E', 3, 7.0834 + 0.136*u(81:120) + 0.0012*u(681:720)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "allantoin H4 (s)"
G(end+1,:) = {'MOESM4', 'allantoin H4 (s)', 'B', 3, 5.39 + 0.015*u(7121:7160)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'allantoin H4 (s)', 'C', 3, 5.3898 + 0.015*u(7121:7160) + 0.0004*u(7161:7200)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'allantoin H4 (s)', 'D', 3, 5.3899 + 0.015*u(7121:7160) + 0.0002*u(7201:7240)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'allantoin H4 (s)', 'E', 3, 5.38985 + 0.015*u(7121:7160) + 0.0003*u(7241:7280)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "cystine H4,7 (dd)"
G(end+1,:) = {'MOESM4', 'cystine H4,7 (dd)', 'B', 3, 4.099 + 0.0375*u(281:320)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'cystine H4,7 (dd)', 'C', 3, 4.0988 + 0.0375*u(281:320) + 0.0004*u(321:360)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'cystine H4,7 (dd)', 'D', 3, 4.0988 + 0.0375*u(281:320) + 0.0005*u(481:520)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'cystine H4,7 (dd)', 'E', 3, 4.0986 + 0.0375*u(281:320) + 0.0007*u(441:480)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 2, sheet "lactate H3 (d)"
G(end+1,:) = {'MOESM4', 'lactate H3 (d)', 'B', 3, 1.3329 + 0.0103*u(7281:7320)};  % observed (δobs), rows 3-42
G(end+1,:) = {'MOESM4', 'lactate H3 (d)', 'C', 3, 1.33275 + 0.0103*u(7281:7320) + 0.0003*u(7321:7360)};  % predicted from the concentration-pH values, rows 3-42
G(end+1,:) = {'MOESM4', 'lactate H3 (d)', 'D', 3, 1.3328 + 0.0103*u(7281:7320) + 0.0002*u(7361:7400)};  % predicted from the "navigator" signals, rows 3-42
G(end+1,:) = {'MOESM4', 'lactate H3 (d)', 'E', 3, 1.3328 + 0.0103*u(7281:7320) + 0.0002*u(7401:7440)};  % predicted indirectly from the "navigator" signals, rows 3-42
% Supplementary Data 3, sheet "L-aspartate H6 (dd)"
G(end+1,:) = {'MOESM5', 'L-aspartate H6 (dd)', 'B', 2, 2.8144 + 0.0072*u(1:120) + 0.0012*u(121:240)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'L-aspartate H6 (dd)', 'C', 2, 2.8148 + 0.0072*u(1:120)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "betaine H3 (s)"
G(end+1,:) = {'MOESM5', 'betaine H3 (s)', 'B', 2, 3.9048 + 0.0034*u(241:360) + 0.0008*u(481:600)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'betaine H3 (s)', 'C', 2, 3.9053 + 0.0034*u(241:360)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "creatine H4 (s)"
G(end+1,:) = {'MOESM5', 'creatine H4 (s)', 'B', 2, 3.9337 + 0.0067*u(601:720) + 0.0007*u(721:840)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'creatine H4 (s)', 'C', 2, 3.934 + 0.0067*u(601:720)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "creatine H6 (s)"
G(end+1,:) = {'MOESM5', 'creatine H6 (s)', 'B', 2, 3.0391 + 0.0037*u(841:960) + 0.0004*u(1081:1200)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'creatine H6 (s)', 'C', 2, 3.0393 + 0.0037*u(841:960)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "erythritol part of H5 (m)"
G(end+1,:) = {'MOESM5', 'erythritol part of H5 (m)', 'B', 2, 3.6922 + 0.0094*u(1201:1320) + 0.0006*u(1321:1440)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'erythritol part of H5 (m)', 'C', 2, 3.6924 + 0.0094*u(1201:1320)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "ethanolamine H2 (t)"
G(end+1,:) = {'MOESM5', 'ethanolamine H2 (t)', 'B', 2, 3.8332 + 0.0071*u(1441:1560) + 0.001*u(1561:1680)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'ethanolamine H2 (t)', 'C', 2, 3.8337 + 0.0071*u(1441:1560)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "formate H2 (s)"
G(end+1,:) = {'MOESM5', 'formate H2 (s)', 'B', 2, 8.4608 + 0.0102*u(1681:1800) + 0.0018*u(1801:1920)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'formate H2 (s)', 'C', 2, 8.4616 + 0.0102*u(1681:1800)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "D-glucose H11 (dd)"
G(end+1,:) = {'MOESM5', 'D-glucose H11 (dd)', 'B', 2, 3.9052 + 0.0045*u(1921:2040) + 0.0007*u(2041:2160)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'D-glucose H11 (dd)', 'C', 2, 3.9055 + 0.0045*u(1921:2040)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "D-glucose part of H4 (t)"
G(end+1,:) = {'MOESM5', 'D-glucose part of H4 (t)', 'B', 2, 3.5052 + 0.0065*u(2161:2280) + 0.0007*u(2041:2160)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'D-glucose part of H4 (t)', 'C', 2, 3.5055 + 0.0065*u(2161:2280)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "L-glutamine H7a (m) "
G(end+1,:) = {'MOESM5', 'L-glutamine H7a (m) ', 'B', 2, 2.4397 + 0.0069*u(2281:2400) + 0.0007*u(2401:2520)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'L-glutamine H7a (m) ', 'C', 2, 2.4401 + 0.0069*u(2281:2400)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "L-glutamine H7b (m) "
G(end+1,:) = {'MOESM5', 'L-glutamine H7b (m) ', 'B', 2, 2.4802 + 0.0069*u(2281:2400) + 0.0007*u(2401:2520) + 0.0003*u(2521:2640)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'L-glutamine H7b (m) ', 'C', 2, 2.4806 + 0.0069*u(2281:2400) + 0.0003*u(2521:2640)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "propylene glycol H5 (d)"
G(end+1,:) = {'MOESM5', 'propylene glycol H5 (d)', 'B', 2, 1.1483 + 0.0019*u(1:120) + 0.0003*u(121:240)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'propylene glycol H5 (d)', 'C', 2, 1.1485 + 0.0019*u(1:120)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "3-hydroxybutyrate H3 (d)"
G(end+1,:) = {'MOESM5', '3-hydroxybutyrate H3 (d)', 'B', 2, 1.2078 - 0.0039*u(241:360) + 0.0003*u(361:480)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', '3-hydroxybutyrate H3 (d)', 'C', 2, 1.208 - 0.0039*u(241:360)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "3-hydroxybutyrate H4a (m)"
G(end+1,:) = {'MOESM5', '3-hydroxybutyrate H4a (m)', 'B', 2, 2.3114 + 0.006*u(481:600) + 0.001*u(601:720)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', '3-hydroxybutyrate H4a (m)', 'C', 2, 2.312 + 0.006*u(481:600)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "acetone H3,4 (s)"
G(end+1,:) = {'MOESM5', 'acetone H3,4 (s)', 'B', 2, 2.2372 + 0.005*u(721:840) + 0.0005*u(841:960)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'acetone H3,4 (s)', 'C', 2, 2.2374 + 0.005*u(721:840)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "N,N-dimethylglycine H6,7 (s)"
G(end+1,:) = {'MOESM5', 'N,N-dimethylglycine H6,7 (s)', 'B', 2, 2.9306 + 0.0055*u(961:1080) + 0.0008*u(1081:1200)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'N,N-dimethylglycine H6,7 (s)', 'C', 2, 2.931 + 0.0055*u(961:1080)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "N,N-dimethylglycine H4 (s)"
G(end+1,:) = {'MOESM5', 'N,N-dimethylglycine H4 (s)', 'B', 2, 3.7259 + 0.0058*u(1201:1320) + 0.001*u(1441:1560)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'N,N-dimethylglycine H4 (s)', 'C', 2, 3.7264 + 0.0058*u(1201:1320)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "ethanol H3 (t)"
G(end+1,:) = {'MOESM5', 'ethanol H3 (t)', 'B', 2, 1.1889 + 0.0032*u(1561:1680) + 0.0003*u(1801:1920)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'ethanol H3 (t)', 'C', 2, 1.189 + 0.0032*u(1561:1680)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "sarcosine H6 (s)"
G(end+1,:) = {'MOESM5', 'sarcosine H6 (s)', 'B', 2, 2.7432 + 0.008*u(1921:2040) + 0.0015*u(2041:2160)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'sarcosine H6 (s)', 'C', 2, 2.744 + 0.008*u(1921:2040)};  % observed (δobs), rows 2-121
% Supplementary Data 3, sheet "sarcosine H4 (s)"
G(end+1,:) = {'MOESM5', 'sarcosine H4 (s)', 'B', 2, 3.6139 + 0.008*u(1921:2040) + 0.0033*u(2161:2280) + 0.0015*u(2281:2400) + 0.0015*u(2041:2160)};  % predicted (δpred), rows 2-121
G(end+1,:) = {'MOESM5', 'sarcosine H4 (s)', 'C', 2, 3.6146 + 0.008*u(1921:2040) + 0.0033*u(2161:2280) + 0.0015*u(2041:2160)};  % observed (δobs), rows 2-121
% Supplementary Data 4, sheet "L-alanine H6 (d)"
G(end+1,:) = {'MOESM6', 'L-alanine H6 (d)', 'B', 1013, 1.4841 + 0.0079*u(911:1255)};  % predicted (δpred), rows 1013-1357
G(end+1,:) = {'MOESM6', 'L-alanine H6 (d)', 'C', 1013, 1.4832 + 0.0079*u(911:1255) + 0.0018*u(2267:2611)};  % observed (δobs), rows 1013-1357
% Supplementary Data 4, sheet "dimethylamine H2,3 (s)"
G(end+1,:) = {'MOESM6', 'dimethylamine H2,3 (s)', 'B', 1013, 2.722 + 0.0154*u(4521:4916)};  % predicted (δpred), rows 1013-1408
G(end+1,:) = {'MOESM6', 'dimethylamine H2,3 (s)', 'C', 1013, 2.7213 + 0.0154*u(4521:4916) + 0.0013*u(5928:6323)};  % observed (δobs), rows 1013-1408
% Supplementary Data 4, sheet "formate H2 (s)"
G(end+1,:) = {'MOESM6', 'formate H2 (s)', 'B', 1013, 8.4588 + 0.0117*u(6360:6705)};  % predicted (δpred), rows 1013-1358
G(end+1,:) = {'MOESM6', 'formate H2 (s)', 'C', 1013, 8.4579 + 0.0117*u(6360:6705) + 0.0018*u(7717:8062)};  % observed (δobs), rows 1013-1358
% Supplementary Data 4, sheet "hippurate H10 (d)"
G(end+1,:) = {'MOESM6', 'hippurate H10 (d)', 'B', 797, 3.9706 + 0.0051*u(9609:10029) + 0.0018*u(10825:11245)};  % predicted (δpred), rows 797-1217
% Supplementary Data 4, sheet "hippurate H3,5 (m)"
G(end+1,:) = {'MOESM6', 'hippurate H3,5 (m)', 'B', 797, 7.5483 + 0.0175*u(11246:11666)};  % predicted (δpred), rows 797-1217
G(end+1,:) = {'MOESM6', 'hippurate H3,5 (m)', 'C', 797, 7.5474 + 0.0175*u(11246:11666) + 0.0018*u(12462:12882)};  % observed (δobs), rows 797-1217
% Supplementary Data 4, sheet "hippurate H6,2 (m)"
G(end+1,:) = {'MOESM6', 'hippurate H6,2 (m)', 'B', 797, 7.6345 + 0.019*u(12883:13303)};  % predicted (δpred), rows 797-1217

fprintf('%d blocks, %d cells generated\n', size(G, 1), sum(cellfun(@numel, G(:, 5))));
