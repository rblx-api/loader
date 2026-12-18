-- Removed Logger {By Weekly}
-- {discord.gg/czsources}
local Players=game:GetService("Players")
local UIS=game:GetService("UserInputService")
local RunService=game:GetService("RunService")
local player=Players.LocalPlayer
local env=getgenv and getgenv() or _G
if env.TsvClonerStandaloneCleanup then pcall(env.TsvClonerStandaloneCleanup) end
if env.TsvClonerTenSlotRecorderCleanup then pcall(env.TsvClonerTenSlotRecorderCleanup) end
if env.TsvClonerSlotRecorderCleanup then pcall(env.TsvClonerSlotRecorderCleanup) end
local ROUTE_SPEED=85
local FINAL_TOLERANCE=0.85
local FINAL_STALL_TOLERANCE=1.5
local TURN_SECONDS=0.14
local TURN_TOLERANCE=math.cos(math.rad(2))
local TURN_CONFIRM_FRAMES=2
local PASS_RADIUS=2.2
local FINAL_BRAKE_ZONE=3.0
local function validNumbers(v,n)
    if type(v)~="table" or #v~=n then return false end
    for _,x in ipairs(v) do if type(x)~="number" or x~=x or math.abs(x)==math.huge then return false end end
    return true
end
local presetSlots = {
[1] = {
positions={{-351.260132,-7.29999638,86.7772369},{-347.391632,-7.29999638,-7.11375523},{-344.702423,-7.29999638,-29.4718304},{-332,-7.29999638,-30.7536831},{-331.941498,0.199624062,-17.5155277},{-332.510742,-4.33527565,-17.4021835}},
root={-332.510742,-4.33527565,-17.4021835,-0.999968946,-8.24660162e-08,-0.00788144395,-8.24999091e-08,1,3.97583078e-09,0.00788144395,4.62592586e-09,-0.999968946},
cloneRoot={-332.510742,-4.33527565,-17.4021835,-0.999968946,3.22157483e-08,-0.00788146351,3.21352545e-08,1,1.03396323e-08,0.00788146351,1.00860378e-08,-0.999968946},
camera={-334.358154,-1.11808753,-29.7552147,-0.999969006,0.00114567671,-0.00779711409,0,0.989376783,0.145375043,0.00788083486,0.145370543,-0.989345968}},
[2] = {
positions={{-351.263336,-7.29999638,62.6156425},{-351.90799,-6.83528805,4.1360898},{-354.36319,-7.29999638,-35.1451225},{-324.587463,-7.29999638,-34.1344261},{-326.006134,-5.1906352,-27.4736729},{-325.370483,-1.92621112,-17.467001},{-325.131195,-4.33527565,-17.4131794}},
root={-325.131195,-4.33527565,-17.4131794,-0.999514818,-1.84119369e-08,-0.0311473198,-1.73751591e-08,1,-3.35569261e-08,0.0311473198,-3.29994556e-08,-0.999514818},
cloneRoot={-325.133728,-4.33527565,-17.463028,-0.999316692,-4.78584994e-08,-0.036961183,-4.98336021e-08,1,5.25159969e-08,0.036961183,5.43220189e-08,-0.999316692},
camera={-327.34198,-1.61843503,-29.8202972,-0.999316692,0.00389380124,-0.0367559157,0,0.994435608,0.105347246,0.0369615853,0.105275258,-0.993756056}},
[3] = {
positions={{-358.197144,-7.29999638,54.862175},{-359.930908,-7.29999638,-27.383419},{-316.306183,-7.29999638,-27.1824436},{-317.056946,-3.00784707,-17.3520164},{-316.890839,0.577554107,-17.5630188}},
root={-316.890839,0.577554107,-17.5630188,-0.999954164,0.00174999342,0.00941095315,-5.01842234e-10,0.983146608,-0.182818964,-0.00957227778,-0.18281059,-0.983101547},
cloneRoot={-316.13858,-4.33527565,-17.5451527,-0.997295201,2.46759235e-08,0.0735004768,3.19182121e-08,1,9.73592975e-08,-0.0735004768,9.94419622e-08,-0.997295201},
camera={-317.131989,4.24878645,-27.8754444,-0.997295082,-0.0422433577,0.0601500012,0,0.81834662,0.574724972,-0.0735018626,0.573170364,-0.816133082}},
[4] = {
positions={{-358.461761,-7.29999638,54.3429642},{-358.352417,-7.29999638,-8.67323971},{-357.946747,-7.29999638,-29.5518818},{-310.493805,-7.29999638,-29.1145515},{-310.176453,-1.39186192,-25.6772385},{-309.252197,-2.67880869,-17.3894806},{-309.003418,-3.83527541,-17.520071}},
root={-309.003418,-3.83527541,-17.520071,-0.999881566,-8.82994513e-08,0.0153887346,-8.71924044e-08,1,7.26093035e-08,-0.0153887346,7.12589241e-08,-0.999881566},
cloneRoot={-309.003418,-3.83527541,-17.520071,-0.999881566,-8.27704199e-08,0.0153887346,-8.1637026e-08,1,7.42789013e-08,-0.0153887346,7.30138154e-08,-0.999881566},
camera={-310.561584,-1.33933592,-29.9973927,-0.999881625,-0.00134932215,0.0153307496,0,0.996149242,0.0876751691,-0.0153900143,0.0876647905,-0.996031225}},
[5] = {
positions={{-356.41098,-7.29999638,40.8786774},{-355.065247,-7.29999638,-33.7640305},{-301.571167,-7.29999638,-33.5877151},{-301.372955,1.83877969,-17.7632675},{-300.892273,-4.33527565,-17.4763527}},
root={-300.892273,-4.33527565,-17.4763527,-0.998186052,-4.23176196e-08,-0.0602050386,-4.30557101e-08,1,1.09623306e-08,0.0602050386,1.35346161e-08,-0.998186052},
cloneRoot={-300.892273,-4.33527565,-17.4763527,-0.998186052,1.04051802e-10,-0.0602050386,7.21444593e-09,1,-1.17885605e-07,0.0602050386,-1.18106115e-07,-0.998186052},
camera={-303.386627,-4.37860489,-29.7648678,-0.998186052,-0.00695154164,-0.0598013848,0,0.993311405,-0.115466326,0.0602040589,-0.115256876,-0.991509676}},
[6] = {
positions={{-354.930237,-7.29999542,79.5564041},{-313.330414,-7.29999542,59.1486282},{-305.591705,-7.29999542,42.1327019},{-298.471893,0.0456711948,30.8373127},{-298.305511,-4.3352747,30.7690849}},
root={-298.305511,-4.3352747,30.7690849,0.999614239,5.0830149e-08,0.0277734399,-5.05787234e-08,1,-9.75523218e-09,-0.0277734399,8.3467242e-09,0.999614239},
cloneRoot={-300.948517,-4.33527565,30.5662537,0.996427715,-1.16960223e-07,0.0844500363,1.16531972e-07,1,1.00003783e-08,-0.0844500363,-1.23524704e-10,0.996427715},
camera={-298.408264,5.26793909,39.8164902,0.996427774,-0.0554207675,0.0637205094,0,0.754537404,0.656257153,-0.0844497755,-0.653912842,0.751841962}},
[7] = {
positions={{-355.240662,-7.29999638,69.229332},{-311.320435,-7.29999638,38.8818665},{-308.272705,-0.254211336,30.8863087},{-308.440002,-4.33527565,30.648037}},
root={-308.440002,-4.33527565,30.648037,0.999960244,7.96525441e-08,0.00891978107,-8.00777329e-08,1,4.73109445e-08,-0.00891978107,-4.80233382e-08,0.999960244},
cloneRoot={-308.440002,-4.33527565,30.648037,0.999494314,5.31170263e-09,-0.0317984931,-5.30546629e-09,1,2.80491519e-10,0.0317984931,-1.11643854e-10,0.999494314},
camera={-307.086121,-1.60773766,43.1267052,0.999494255,0.0033771852,-0.0316194892,0,0.994344413,0.106203027,0.0317993313,-0.106149316,0.993841588}},
[8] = {
positions={{-354.819,-7.29999638,71.6347122},{-316.92746,-7.29999638,37.244278},{-316.514313,-0.234487891,30.814579},{-316.116882,-4.33527565,30.6226673}},
root={-316.116882,-4.33527565,30.6226673,0.999277711,-1.05665755e-07,0.0380003266,1.05709049e-07,1,8.69913475e-10,-0.0380003266,3.14769344e-09,0.999277711},
cloneRoot={-316.116882,-4.33527565,30.6226673,0.999277711,4.07627851e-08,0.0380003266,-4.07923899e-08,1,3.76777732e-12,-0.0380003266,-1.55388924e-09,0.999277711},
camera={-313.932343,2.03794861,42.0159683,0.999277711,-0.0151187601,0.0348633528,0,0.917446971,0.397857934,-0.0380003974,-0.39757058,0.916784346}},
[9] = {
positions={{-353.59314,-7.29999638,76.5250015},{-327.110901,-7.29999638,44.4308586},{-324.021454,-7.29999638,37.457695},{-323.797974,-2.14219809,30.9560795},{-321.819824,-4.33527565,31.3692741}},
root={-321.819824,-4.33527565,31.3692741,0.99812299,4.19437072e-08,0.061241176,-4.13894519e-08,1,-1.03189439e-08,-0.061241176,7.76483589e-09,0.99812299},
cloneRoot={-321.802795,-4.33527565,30.8593407,0.99812299,1.07941851e-07,0.061241176,-1.06517085e-07,1,2.65295164e-08,-0.061241176,1.99564898e-08,0.99812299},
camera={-319.310455,-0.105161905,42.9047165,0.998122931,-0.0138657484,0.0596516989,0,0.974032283,0.226409093,-0.0612420104,-0.225984111,0.97220403}},
[10] = {
positions={{-353.706482,-7.29999638,74.9095764},{-334.660736,-7.29999638,36.3989334},{-331.913239,-4.33527565,30.6380482}},
root={-331.913239,-4.33527565,30.6380482,0.999494374,-8.44170245e-08,-0.0317965746,8.35858316e-08,1,-2.74702963e-08,0.0317965746,2.47986627e-08,0.999494374},
cloneRoot={-331.913239,-4.33527565,30.6380482,0.999494374,1.21318507e-07,-0.031796582,-1.2107769e-07,1,9.49903534e-09,0.031796582,-5.64437563e-09,0.999494374},
camera={-330.455505,5.56603479,39.8529968,0.999494374,0.0216260105,-0.0233116262,0,0.733114898,0.680104852,0.0317980535,-0.679760993,0.732744157}},
[11] = {
positions={{-360.552948,-7.29999542,51.0104561},{-361.105072,-7.29999542,-11.272193},{-344.343628,-7.29999542,-37.0142937},{-329.920074,-7.29999542,-38.3526459},{-330.046539,14.069519,-44.4018974},{-331.71875,12.5989285,-17.4649658}},
root={-331.71875,12.5989285,-17.4649658,-0.99862957,1.16860335e-07,-0.0523347743,1.14122379e-07,1,5.53045396e-08,0.0523347743,4.92561831e-08,-0.99862957},
cloneRoot={-331.890198,12.5989275,-17.3741646,-0.999983072,1.46268997e-08,0.00581802102,1.5151814e-08,1,9.01779273e-08,-0.00581802102,9.02645567e-08,-0.999983072},
camera={-333.575012,19.5516891,-28.5831242,-0.999983072,-0.00258454797,0.00521258917,0,0.895917416,0.44422099,-0.00581815839,0.44421348,-0.895902216}},
[12] = {
positions={{-357.493073,-7.29999638,26.5175858},{-361.717194,-7.29999638,-39.0702553},{-323.22171,-7.29999638,-37.6606293},{-324.418884,12.4771852,-45.8595276},{-324.358337,12.9989271,-17.5463982},{-324.122986,12.9989271,-17.4027882}},
root={-324.122986,12.9989271,-17.4027882,-0.999576867,-9.9178024e-08,0.0290868711,-9.8483973e-08,1,2.52940655e-08,-0.0290868711,2.24187726e-08,-0.999576867},
cloneRoot={-324.123962,12.9989281,-17.4185448,-0.999576867,9.24199384e-08,0.0290870164,9.31041981e-08,1,2.21701022e-08,-0.0290870164,2.48688448e-08,-0.999576867},
camera={-325.60907,22.9879456,-26.5473843,-0.999576867,-0.0199851282,0.0211317018,0,0.726542532,0.687121511,-0.0290852897,0.686830759,-0.726235211}},
[13] = {
positions={{-358.53421,-7.29999638,37.6383629},{-359.899902,-7.29999638,-12.5294743},{-364.046753,-7.29999638,-32.9481888},{-317.746124,-7.29999638,-33.3434944},{-317.361115,19.0722961,-38.7531471},{-316.171844,12.5989275,-17.5728283},{-316.526703,12.5989275,-17.3860474}},
root={-316.526703,12.5989275,-17.3860474,-0.99984771,3.09534514e-08,-0.0174507052,3.07545811e-08,1,1.16644809e-08,0.0174507052,1.11260157e-08,-0.99984771},
cloneRoot={-316.526703,12.5989275,-17.3860474,-0.99984771,-8.69140919e-08,-0.0174507964,-8.70819719e-08,1,8.8603942e-09,0.0174507964,1.03786952e-08,-0.99984771},
camera={-318.442383,22.1113586,-26.8639717,-0.99984771,0.0113263847,-0.0132775186,0,0.760793149,0.648994446,0.0174522065,0.648895621,-0.760677278}},
[14] = {
positions={{-357.456146,-7.29999638,49.3743896},{-352.140228,-3.14524531,-35.6589661},{-307.243408,0.669766724,-47.5488777},{-308.611176,20.5921001,-36.1167259},{-309.031921,12.5989265,-17.3872147}},
root={-309.031921,12.5989265,-17.3872147,-0.999576926,-6.41186162e-08,0.029084539,-6.46297096e-08,1,-1.66326846e-08,-0.029084539,-1.85053732e-08,-0.999576926},
cloneRoot={-309.033905,12.5989275,-17.4181843,-0.999983072,8.8285903e-09,-0.00581802288,8.78429063e-09,1,7.63987629e-09,0.00581802288,7.58863994e-09,-0.999983072},
camera={-310.84082,21.773901,-27.1955719,-0.999983132,0.00361949857,-0.00455650361,0,0.783018947,0.621997893,0.00581914932,0.621987402,-0.783005655}},
[15] = {
positions={{-354.79718,-7.29999638,41.3071136},{-354.659943,-7.29999638,-17.927393},{-352.716736,-7.29999638,-49.7819748},{-298.255981,-7.29999638,-48.0696449},{-302.106567,10.5600433,-57.8541222},{-300.93042,12.5989275,-17.3677807}},
root={-300.93042,12.5989275,-17.3677807,-0.99917084,1.93366922e-08,-0.0407136455,2.01224335e-08,1,-1.88894287e-08,0.0407136455,-1.96930241e-08,-0.99917084},
cloneRoot={-300.937805,12.5989275,-17.5342617,-1,4.66617358e-08,-3.35011059e-08,4.66617358e-08,1,-8.59672777e-09,3.35011059e-08,-8.59672866e-09,-1},
camera={-302.687805,22.6873131,-26.5210266,-1,4.99202486e-07,-5.16346404e-07,0,0.718941331,0.695070803,7.18203808e-07,0.695070803,-0.718941331}},
[16] = {
positions={{-351.515015,-7.29999638,84.2478561},{-333.45459,-7.29999638,58.2472496},{-333.607086,8.88939667,62.0734711},{-332.067535,14.4686241,45.3609772},{-331.85556,12.5989275,30.6101627}},
root={-331.85556,12.5989275,30.6101627,1,1.76731838e-08,7.4236027e-11,-1.76731838e-08,1,-5.3828999e-09,-7.42361242e-11,5.3828999e-09,1},
cloneRoot={-331.653809,12.5989275,30.5959454,0.99984771,7.93312793e-08,-0.0174509641,-8.02199835e-08,1,-5.02258892e-08,0.0174509641,5.16181551e-08,0.99984771},
camera={-330.083679,21.0941315,40.9160843,0.999847651,0.00990565214,-0.0143675478,0,0.82329309,0.567616403,0.0174513143,-0.567529917,0.823167741}},
[17] = {
positions={{-353.422577,-7.29999638,69.0828781},{-329.282074,-7.29999638,58.2292328},{-325.248077,14.1356888,48.5565033},{-324.34494,12.9989271,30.6158314}},
root={-324.34494,12.9989271,30.6158314,0.999891222,-1.97984527e-08,-0.0147489421,1.98071533e-08,1,4.43824533e-10,0.0147489421,-7.35910832e-10,0.999891222},
cloneRoot={-324.344513,12.9989157,30.6221333,0.9998914,6.33031334e-08,-0.0147376442,-6.55269661e-09,1,3.85076146e-06,0.0147376442,-3.85024669e-06,0.9998914},
camera={-322.783508,15.9009333,43.4482956,0.999891162,0.00171867164,-0.0146480901,0,0.99318701,0.116531394,0.0147485714,-0.116518714,0.993079007}},
[18] = {
positions={{-362.482178,-7.29999638,70.5530396},{-314.072144,14.8441286,56.2437859},{-313.980804,12.5988579,30.5894108}},
root={-313.980804,12.5988579,30.5894108,0.999996662,1.0113903e-05,-0.00259359577,-1.04565852e-05,1,-0.000132112895,0.00259359437,0.000132139568,0.999996603},
cloneRoot={-313.979187,12.5989275,30.6137581,0.999995172,9.53166719e-08,-0.00311511685,-9.54293853e-08,1,-3.60347485e-08,0.00311511685,3.63318478e-08,0.999995172},
camera={-312.269226,14.9706163,43.4720154,0.999995232,0.000234772902,-0.00310542271,0,0.997154593,0.0753858238,0.00311428448,-0.0753854662,0.997149706}},
[19] = {
positions={{-356.521271,-7.29999638,37.0554657},{-349.300659,-7.29999638,-31.8298855},{-330.400726,-7.29999638,-35.4091644},{-328.561615,32.7264824,-45.3236771},{-330.003418,29.5989075,-17.7254524}},
root={-330.003418,29.5989075,-17.7254524,-0.999995172,-2.5785365e-08,0.0031131641,-2.56995936e-08,1,2.75912395e-08,-0.0031131641,2.75110992e-08,-0.999995172},
cloneRoot={-330.003418,29.5989075,-17.7254524,-0.999796808,-7.32427949e-08,-0.0201570895,-7.47096109e-08,1,7.20159932e-08,0.0201570895,7.35072874e-08,-0.999796808},
camera={-331.980377,37.2403336,-28.9655228,-0.999796808,0.00976050925,-0.0176362731,0,0.87494427,0.484223723,0.0201570243,0.484125346,-0.874766529}},
[20] = {
positions={{-356.96756,-7.29999638,-28.5182762},{-324.410919,-7.29999638,-33.4754105},{-325.105621,33.4555359,-39.869236},{-323.640564,29.5989075,-17.7898121}},
root={-323.640564,29.5989075,-17.7898121,-0.999441803,-3.69051278e-08,-0.0334079675,-3.56904053e-08,1,-3.69566386e-08,0.0334079675,-3.5743664e-08,-0.999441803},
cloneRoot={-323.640564,29.5989075,-17.7898121,-0.999337673,1.22138903e-08,0.0363901407,1.27205118e-08,1,1.36904132e-08,-0.0363901407,1.41442467e-08,-0.999337673},
camera={-324.964661,35.4726944,-29.5177479,-0.999337733,-0.0130242277,0.0339798294,0,0.933758855,0.357903093,-0.0363903753,0.357666075,-0.933140278}},
[21] = {
positions={{-347.023773,-7.29999638,-33.8604317},{-317.010742,-7.29999638,-32.6893692},{-319.796844,25.8996506,-41.6461639},{-319.600464,36.8517342,-17.54533},{-316.733124,29.5989075,-17.9094448}},
root={-316.733124,29.5989075,-17.9094448,-0.99910903,-1.17276908e-08,0.0422034636,-1.13561782e-08,1,9.04262709e-09,-0.0422034636,8.55530047e-09,-0.99910903},
cloneRoot={-316.988678,29.9989109,-17.4108906,-0.99982053,2.01068371e-08,0.0189443082,2.00339798e-08,1,-4.03561673e-09,-0.0189443082,-3.65536246e-09,-0.99982053},
camera={-318.467255,38.8764343,-31.7527866,-0.99982059,-0.00877284352,0.016790444,0,0.886311769,0.463089228,-0.0189441759,0.463006139,-0.886152625}},
[22] = {
positions={{-350.501251,-7.29999638,-37.3312645},{-309.282501,-7.29999638,-37.0551987},{-310.018188,25.798624,-48.9235268},{-306.110077,35.6750031,-17.9076691},{-306.201355,29.9988117,-17.3629761}},
root={-306.201355,29.9988117,-17.3629761,-0.999834001,-1.60047384e-05,-0.0182213839,-1.2472462e-05,1,-0.000193966975,0.0182213858,-0.000193707514,-0.999833941},
cloneRoot={-306.201721,29.9989109,-17.3695011,-0.999845803,5.51125879e-07,-0.017559832,5.67224674e-07,1,-9.11816983e-07,0.017559832,-9.21636797e-07,-0.999845803},
camera={-308.417908,46.4509163,-44.0626144,-0.999847651,0.00856369734,-0.0152069423,0,0.871335685,0.49068743,0.0174524486,0.490612686,-0.871203005}},
[23] = {
positions={{-347.279877,-7.29999638,-38.6222229},{-300.202881,-7.29999638,-37.277153},{-304.154694,35.0011215,-50.4879227},{-298.894287,29.5989075,-17.5218468}},
root={-298.894287,29.5989075,-17.5218468,-0.999390841,2.35467521e-08,-0.0348990299,2.03289829e-08,1,9.25570944e-08,0.0348990299,9.17912502e-08,-0.999390841},
cloneRoot={-300.80661,29.5989075,-17.3550625,-0.999576986,9.52659036e-08,-0.0290840734,9.60103819e-08,1,-2.42008635e-08,0.0290840734,-2.69829989e-08,-0.999576986},
camera={-303.422485,44.9700394,-47.0881882,-0.999576986,0.0123471133,-0.0263330378,0,0.905412614,0.424532562,0.0290840194,0.424352974,-0.905029595}},
[24] = {
positions={{-351.406647,-7.29999638,66.6120224},{-333.544983,-7.29999638,63.0393143},{-334.262054,-7.29999638,50.9207764},{-329.105499,34.8170357,58.9341469},{-329.946472,29.5989075,30.6882935},{-329.946472,29.5989075,30.6882935}},
root={-329.946472,29.5989075,30.6882935,0.999729216,8.58840536e-08,0.0232705735,-8.64086189e-08,1,2.15366462e-08,-0.0232705735,-2.35415918e-08,0.999729216},
cloneRoot={-329.946472,29.5989075,30.6882935,0.999729216,3.97944255e-08,0.0232705735,-4.00444726e-08,1,1.02792406e-08,-0.0232705735,-1.12083152e-08,0.999729216},
camera={-327.438354,35.5059242,63.2381058,0.999729216,-0.0031869146,0.0230510235,0,0.990577638,0.136952117,-0.0232702829,-0.136915028,0.990309417}},
[25] = {
positions={{-349.290253,-7.29999638,60.799736},{-324.092834,-7.29999638,57.5997658},{-324.012451,-7.29999638,45.1601181},{-322.695282,35.8163338,57.5859032},{-321.823242,29.5989075,30.7974644}},
root={-321.823242,29.5989075,30.7974644,0.998917103,-6.26300931e-08,0.0465261042,6.07837691e-08,1,4.10984278e-08,-0.0465261042,-3.82258882e-08,0.998917103},
cloneRoot={-322.443451,29.9989128,30.6825695,0.999576926,-6.42676952e-08,0.0290861018,6.66617908e-08,1,-8.13409784e-08,-0.0290861018,8.32454958e-08,0.999576926},
camera={-319.911804,50.3591385,57.5190163,0.999576926,-0.0167574007,0.0237735994,0,0.817355871,0.576133192,-0.0290859845,-0.575889468,0.817010045}},
[26] = {
positions={{-346.749054,-6.90107155,112.192955},{-347.03775,-7.29999638,55.1328239},{-318.437347,-7.29999638,55.0329323},{-312.885315,30.6054821,70.270752},{-315.059052,29.5989056,30.6115494}},
root={-315.059052,29.5989056,30.6115494,1,2.24253867e-07,5.68817131e-06,-2.24240608e-07,1,-2.33050287e-06,-5.68817177e-06,2.33050173e-06,1},
cloneRoot={-315.059052,29.5989056,30.6115494,1,-5.92061298e-08,1.20913023e-06,5.9206112e-08,1,1.56454334e-08,-1.20913023e-06,-1.56453623e-08,1},
camera={-313.309021,51.8837013,56.0449295,0.99999994,-5.84754673e-07,7.12110875e-07,0,0.772829175,0.634613991,-9.21433639e-07,-0.634613931,0.772829235}},
[27] = {
positions={{-347.723602,-7.29999638,73.4875336},{-312.389252,-7.29999638,65.9570694},{-309.298584,34.8850136,76.2348709},{-307.044128,29.9989109,30.6092834}},
root={-307.044128,29.9989109,30.6092834,0.999983072,5.23631059e-08,-0.00581860635,-5.23739345e-08,1,-1.70827186e-09,0.00581860635,2.01298622e-09,0.999983072},
cloneRoot={-307.044128,29.9989109,30.6092834,0.999983072,9.91014275e-08,-0.00581860635,-9.90998501e-08,1,5.59504276e-10,0.00581860635,1.71282086e-11,0.999983072},
camera={-305.341919,34.5226288,38.8274765,0.999983132,0.00206895336,-0.00543655781,0,0.934608817,0.355677575,0.0058169351,-0.355671585,0.934592903}},
}
for _,item in pairs(presetSlots) do
    item.fov=70
    item.walkAfterClone=false
    item.walkPositions={}
end
local selectedSlot, selectedSpeed = nil, ROUTE_SPEED
local testToken,testing=0,false
local grabAfter,grabSlot,grabCharacter=nil,nil,nil
local GRAB_RADIUS=20
local testCleanup
local runSlot,stopTest
local window, statusElement, teleportButton, stopButton
local statusText = "Ready · select a pet"
local status=setmetatable({}, {
    __index=function(_,key) if key=="Text" then return statusText end end,
    __newindex=function(_,key,value)
        if key~="Text" then return end
        value=tostring(value)
        if statusText==value then return end
        statusText=value
        if statusElement then pcall(function() statusElement:SetDesc(value) end) end
    end,
})
local function refreshAction(slot)
    if teleportButton then pcall(function()
        teleportButton:SetTitle(testing and ("Running · Slot "..tostring(slot or selectedSlot)) or "Clone")
    end) end
    if stopButton then pcall(function()
        if testing then stopButton:Unlock() else stopButton:Lock() end
    end) end
end
local beforeCloneHook, penultimateHook
local function startCarpetTest()
    local RunService = game:GetService("RunService")
    local enabled, speed = true, ROUTE_SPEED
    local paused = false
    local route, routeIndex, routeCaption = nil, 1, "Carpet route"
    local routeDone, routeError = false, nil
    local bestDistance, lastProgress, segmentStart
    local currentVelocity = Vector3.zero
    local currentYaw
    local connections, savedScripts = {}, {}
    local velocity, attachment, activeTool, activatedAt
    local activationToken = 0
    local function connect(signal, callback)
        local c=signal:Connect(callback)
        connections[#connections+1]=c
        return c
    end
    local function setStatus(text) status.Text=text end
local function isCarpet(object)
	return object:IsA("Tool")
		and object.Name:lower():find("carpet", 1, true) ~= nil
end

local function findCarpet()
	local character = player.Character
	local backpack = player:FindFirstChildOfClass("Backpack")

	for _, container in {character, backpack} do
		if container then
			for _, object in container:GetChildren() do
				if isCarpet(object) then
					return object
				end
			end
		end
	end
end

local function removeBoost()
	if velocity then
		velocity:Destroy()
		velocity = nil
	end
	if attachment then
		attachment:Destroy()
		attachment = nil
	end
end

local function restoreScripts()
	for object, disabled in pairs(savedScripts) do
		pcall(function()
			object.Disabled = disabled
		end)
	end
	table.clear(savedScripts)
end

local function prepareTool(tool)
	if not enabled or not isCarpet(tool) then
		return
	end

	for _, object in tool:GetDescendants() do
		if object:IsA("LocalScript") then
			if savedScripts[object] == nil then
				savedScripts[object] = object.Disabled
			end
			object.Disabled = true
		end
	end
end

local function equipAndActivate()
	activationToken += 1
	local token = activationToken

	task.spawn(function()
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local tool = findCarpet()

		if not enabled or not humanoid or humanoid.Health <= 0 then
			return
		end

		if not tool then
			setStatus("CARPET NOT FOUND")
			return
		end

		prepareTool(tool)
		humanoid:EquipTool(tool)
		RunService.Heartbeat:Wait()

		if enabled and token == activationToken
			and player.Character == character
			and tool.Parent == character then
			pcall(function()
				tool:Activate()
                activatedAt = os.clock()
			end)
		end
	end)
end

connect(RunService.PreSimulation, function(dt)
	if not enabled or paused then
		return
	end

	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local root = character and character:FindFirstChild("HumanoidRootPart")
	local tool

	if character then
		for _, object in character:GetChildren() do
			if isCarpet(object) then
				tool = object
				break
			end
		end
	end

	if not tool or not root or not humanoid or humanoid.Health <= 0 then
		removeBoost()
		activeTool = nil
		setStatus("WAITING FOR CARPET")
		return
	end

	if root.Anchored then
        removeBoost()
        return
    end
	prepareTool(tool)

	for _, object in character:GetDescendants() do
		if object ~= velocity and (
			object:IsA("BodyMover")
			or object:IsA("LinearVelocity")
			or object:IsA("AngularVelocity")
			or object:IsA("AlignPosition")
			or object:IsA("AlignOrientation")
		) then
			object:Destroy()
		end
	end

	humanoid.Sit = false
	humanoid.PlatformStand = false
	humanoid.AutoRotate = false

	local animator = humanoid:FindFirstChildOfClass("Animator")
	if animator then
		for _, track in animator:GetPlayingAnimationTracks() do
			local animation = track.Animation
			local name = (
				track.Name .. " " .. (animation and animation.Name or "")
			):lower()

			if activeTool ~= tool
				or name:find("sit", 1, true)
				or name:find("carpet", 1, true)
				or (animation and animation:IsDescendantOf(tool)) then
				track:Stop(0.1)
			end
		end
	end
	activeTool = tool

	local state = humanoid:GetState()
	if state == Enum.HumanoidStateType.Seated
		or state == Enum.HumanoidStateType.PlatformStanding
		or state == Enum.HumanoidStateType.Physics
		or state == Enum.HumanoidStateType.Flying then
		humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
	end

    if not route or routeDone or routeError then
        root.AssemblyLinearVelocity=Vector3.zero
        return
    end
    local now=os.clock()
    local point=route[routeIndex]
    local delta=point-root.Position
    local distance=delta.Magnitude
    -- Advance inside the same simulation tick: no zero-velocity frame at a waypoint.
    while routeIndex<#route do
        local segment=point-segmentStart
        local crossed=false
        if segment.Magnitude>0.001 then
            local tangent=segment.Unit
            local past=(root.Position-point):Dot(tangent)
            local lateral=(root.Position-point)-tangent*past
            crossed=past>=0 and lateral.Magnitude<=PASS_RADIUS*1.5
        end
        local radius=math.max(PASS_RADIUS,math.min(4,ROUTE_SPEED*math.max(dt,0)*1.1))
        if distance>radius and not crossed then break end
        segmentStart=point
        routeIndex+=1
        if routeCaption=="Carpet route" and routeIndex==#route and penultimateHook then
            local token=testToken
            task.defer(function() if testing and testToken==token then penultimateHook() end end)
        end
        point=route[routeIndex]
        delta=point-root.Position
        distance=delta.Magnitude
        bestDistance=distance
        lastProgress=now
        setStatus(routeCaption.." "..routeIndex.."/"..#route.." · Velocity / CFrame")
    end
    local final=routeIndex==#route
    if distance<bestDistance-0.05 then
        bestDistance=distance
        lastProgress=now
    end
    if (final and distance<=FINAL_TOLERANCE) or (final and now-lastProgress>0.25 and distance<=FINAL_STALL_TOLERANCE) then
        routeDone=true
        root.AssemblyLinearVelocity=Vector3.zero
        root.AssemblyAngularVelocity=Vector3.zero
        currentVelocity=Vector3.zero
        return
    end
    if now-lastProgress>1.5 then
        routeError=routeCaption.." point "..routeIndex.." blocked or unreachable."
        root.AssemblyLinearVelocity=Vector3.zero
        return
    end
    local direction=distance>0.001 and delta.Unit or Vector3.zero
    local targetSpeed=ROUTE_SPEED
    if final then
        -- Maintain cruise speed until the short landing zone; avoid creeping to an exact point.
        local remaining=math.max(distance-FINAL_TOLERANCE,0)
        local zone=math.max(FINAL_BRAKE_ZONE,ROUTE_SPEED*math.max(dt,1/240)*1.5)
        if remaining<zone then
            targetSpeed=math.min(ROUTE_SPEED,math.max(12,ROUTE_SPEED*remaining/zone))
        end
        targetSpeed=math.min(targetSpeed,distance/math.max(dt,1/240))
    end
    local desired=direction*targetSpeed
    -- Direct physics velocity; CFrame changes rotation only, never forces position into a wall.
    currentVelocity=desired
    humanoid.AutoRotate=false
    local flat=Vector3.new(direction.X,0,direction.Z)
    if flat.Magnitude>0.08 then
        local facing=CFrame.lookAt(Vector3.zero,flat.Unit).Rotation
        currentYaw=(currentYaw or root.CFrame.Rotation):Lerp(facing,math.clamp(dt*18,0,1))
        root.CFrame=CFrame.new(root.Position)*currentYaw
    end
    root.AssemblyAngularVelocity=Vector3.zero
    root.AssemblyLinearVelocity=currentVelocity

end)
    local character=player.Character
    local humanoid=character and character:FindFirstChildOfClass("Humanoid")
    local root=character and character:FindFirstChild("HumanoidRootPart")
    local previousTool=character and character:FindFirstChildOfClass("Tool")
    local tool=findCarpet()
    local originalSpeed=humanoid and humanoid.WalkSpeed
    local cleaned=false
    local function cleanup(handoff)
        if cleaned then return end
        cleaned=true
        enabled=false
        activationToken+=1
        for _,c in ipairs(connections) do c:Disconnect() end
        if velocity then velocity.VectorVelocity=Vector3.zero end
        removeBoost()
        if root and root.Parent then
            root.AssemblyLinearVelocity=Vector3.zero
        end
        if tool then pcall(function() tool:Deactivate() end) end
        restoreScripts()
        if humanoid and humanoid.Parent then
            humanoid:Move(Vector3.zero,false)
            humanoid.WalkSpeed=originalSpeed
            if not handoff then
                if previousTool and previousTool.Parent then humanoid:EquipTool(previousTool)
                elseif tool and tool.Parent==character then humanoid:UnequipTools() end
            end
        end
    end
    if not humanoid or not root or not tool then cleanup() return nil,"Carpet not found." end
    humanoid.WalkSpeed=ROUTE_SPEED
    equipAndActivate()
    return {
        setRoute=function(points,caption)
            route=points
            routeIndex=1
            routeCaption=caption
            routeDone=#points==0
            routeError=nil
            segmentStart=root.Position
            bestDistance=points[1] and (root.Position-points[1]).Magnitude or 0
            lastProgress=os.clock()
            currentYaw=root.CFrame.Rotation
            if not routeDone then setStatus(caption.." 1/"..#points.." · Velocity / CFrame") end
        end,
        result=function() return routeDone,routeError end,
        pause=function()
            paused=true
            route=nil
            currentVelocity=Vector3.zero
            removeBoost()
            if root.Parent then
                root.AssemblyLinearVelocity=Vector3.zero
                root.AssemblyAngularVelocity=Vector3.zero
            end
            if humanoid.Parent then humanoid:Move(Vector3.zero,false) end
        end,
        equipped=function() return tool.Parent==character end,
        activated=function() return activatedAt end,
        cleanup=cleanup,
    }
end
stopTest=function(preserveGrab)
    if not preserveGrab then grabAfter,grabSlot,grabCharacter=nil,nil,nil end
    testToken += 1
    testing = false
    if testCleanup then
        local cleanup=testCleanup
        testCleanup=nil
        cleanup()
    end
    refreshAction()
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if humanoid and root then humanoid:Move(Vector3.zero,false) end
end
runSlot=function(slot)
    if testing then status.Text="Stop the current route first." return end
    local character=player.Character
    local root=character and character:FindFirstChild("HumanoidRootPart")
    local humanoid=character and character:FindFirstChildOfClass("Humanoid")
    local saved=presetSlots[slot]
    if not saved or not root or not humanoid or humanoid.Health<=0 then status.Text="Character or slot unavailable." return end
    local camData=saved
    local points,postPoints={},{}
    for _,pos in ipairs(saved.positions) do points[#points+1]=Vector3.new(table.unpack(pos)) end
    local shouldWalk=saved.walkAfterClone and #saved.walkPositions>0
    if shouldWalk then for _,pos in ipairs(saved.walkPositions) do postPoints[#postPoints+1]=Vector3.new(table.unpack(pos)) end end
    local camera=workspace.CurrentCamera
    if not camera then return end
    local savedType,savedSubject,savedCF,savedFOV=camera.CameraType,camera.CameraSubject,camera.CFrame,camera.FieldOfView
    local previewCF=CFrame.new(table.unpack(camData.camera))
    local previewFOV=camData.fov or savedFOV
    local facingData=camData.cloneRoot or (saved and (saved.cloneRoot or saved.root))
    local cloneRotation=validNumbers(facingData,12) and CFrame.new(table.unpack(facingData)).Rotation or nil
    local originalAutoRotate=humanoid.AutoRotate
    local backpack=player:FindFirstChildOfClass("Backpack")
    local cloner=character:FindFirstChild("Quantum Cloner") or (backpack and backpack:FindFirstChild("Quantum Cloner"))
    if not cloner or not cloner:IsA("Tool") then status.Text="Quantum Cloner not found." return end
    if root.Anchored then status.Text="Character is already anchored." return end
    local RunService=game:GetService("RunService")
    ROUTE_SPEED=selectedSpeed
    if beforeCloneHook then beforeCloneHook() end
    local controller,reason=startCarpetTest()
    if not controller then status.Text=reason return end
    grabAfter,grabSlot,grabCharacter=nil,nil,nil
    testing=true
    testToken+=1
    local token=testToken
    refreshAction(slot)
    local bindName="TsvClonerStandaloneCamera"
    local cameraRestored=false
    local cameraLocked=false
    local function restoreCamera()
        if cameraRestored then return end
        cameraRestored=true
        game:GetService("RunService"):UnbindFromRenderStep(bindName)
        if cameraLocked and workspace.CurrentCamera==camera then
            pcall(function()
                camera.CameraType=savedType
                camera.CameraSubject=savedSubject
                camera.CFrame=savedCF
                camera.FieldOfView=savedFOV
            end)
        end
    end
    local heldCF, originalAnchored
    local guardConnection, healthConnection, stateConnection
    local guardActive=false
    local repairing=false
    local originalBreakJoints=humanoid.BreakJointsOnDeath
    local originalRequiresNeck=humanoid.RequiresNeck
    local stateSettings={}
    local function protectHealth()
        if not guardActive or repairing or token~=testToken or player.Character~=character
            or not humanoid.Parent or not root.Parent then return end
        repairing=true
        pcall(function()
            if humanoid.BreakJointsOnDeath then humanoid.BreakJointsOnDeath=false end
            if humanoid.RequiresNeck then humanoid.RequiresNeck=false end
            if humanoid:GetStateEnabled(Enum.HumanoidStateType.Dead) then
                humanoid:SetStateEnabled(Enum.HumanoidStateType.Dead,false)
            end
            if humanoid.Health<humanoid.MaxHealth and humanoid.MaxHealth>0 then
                humanoid.Health=humanoid.MaxHealth
            end
            if humanoid.Health>0 and humanoid:GetState()==Enum.HumanoidStateType.Dead then
                humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
        end)
        repairing=false
    end
    local guardedStates={
        Enum.HumanoidStateType.Ragdoll,
        Enum.HumanoidStateType.FallingDown,
        Enum.HumanoidStateType.PlatformStanding,
        Enum.HumanoidStateType.Dead,
    }
    local function releaseAnchor()
        if not heldCF then return end
        heldCF=nil
        if root.Parent then
            root.Anchored=originalAnchored
            humanoid.AutoRotate=originalAutoRotate
            root.AssemblyLinearVelocity=Vector3.zero
            root.AssemblyAngularVelocity=Vector3.zero
        end
    end
    local function lockAnchor()
        originalAnchored=root.Anchored
        -- Freeze the actual arrival position, not a possibly overlapping saved coordinate.
        heldCF=root.CFrame
        humanoid.AutoRotate=false
        humanoid:Move(Vector3.zero,false)
        root.AssemblyLinearVelocity=Vector3.zero
        root.AssemblyAngularVelocity=Vector3.zero
        root.Anchored=true
    end
    local function cleanController(handoff)
        if controller then
            local old=controller
            controller=nil
            old.cleanup(handoff)
        end
    end
    testCleanup=function()
        guardActive=false
        if healthConnection then healthConnection:Disconnect() healthConnection=nil end
        if stateConnection then stateConnection:Disconnect() stateConnection=nil end
        if guardConnection then guardConnection:Disconnect() guardConnection=nil end
        pcall(cleanController)
        pcall(releaseAnchor)
        if humanoid.Parent then
            pcall(function() humanoid.AutoRotate=originalAutoRotate end)
            pcall(function() humanoid.BreakJointsOnDeath=originalBreakJoints end)
            pcall(function() humanoid.RequiresNeck=originalRequiresNeck end)
            for state,enabled in pairs(stateSettings) do
                pcall(function() humanoid:SetStateEnabled(state,enabled) end)
            end
        end
        pcall(restoreCamera)
    end
    task.spawn(function()
        local function valid()
            return token==testToken and player.Character==character and humanoid.Health>0 and root.Parent
        end
        local function awaitCarpet()
            status.Text="Equipping carpet..."
            local deadline=os.clock()+2
            while valid() and not controller.activated() and os.clock()<deadline do
                RunService.Heartbeat:Wait()
            end
            if not valid() then return false end
            if not controller.activated() then error("Carpet activation failed.",0) end
            while valid() and os.clock()-controller.activated()<0.50 do
                RunService.Heartbeat:Wait()
            end
            return valid()
        end
        local function followCarpet(route,caption)
            if not awaitCarpet() then return false end
            controller.setRoute(route,caption)
            local length=0
            local previous=root.Position
            for _,point in ipairs(route) do
                length+=(point-previous).Magnitude
                previous=point
            end
            local deadline=os.clock()+math.max(10,length/ROUTE_SPEED*5+10)
            while valid() do
                local done,why=controller.result()
                if why then error(why,0) end
                if done then return true end
                if not controller.equipped() then error("Flying Carpet unequipped during route.",0) end
                if os.clock()>deadline then error("Carpet route timed out.",0) end
                RunService.Heartbeat:Wait()
            end
            return false
        end
        local ok,err=pcall(function()
            for _,state in ipairs(guardedStates) do
                stateSettings[state]=humanoid:GetStateEnabled(state)
                humanoid:SetStateEnabled(state,false)
            end
            guardActive=true
            healthConnection=humanoid.HealthChanged:Connect(protectHealth)
            stateConnection=humanoid.StateChanged:Connect(function(_,state)
                if state==Enum.HumanoidStateType.Dead then protectHealth() end
            end)
            protectHealth()
            guardConnection=RunService.PreSimulation:Connect(function()
                protectHealth()
                if not valid() then return end
                if humanoid.PlatformStand then humanoid.PlatformStand=false end
                local state=humanoid:GetState()
                if state==Enum.HumanoidStateType.Ragdoll or state==Enum.HumanoidStateType.FallingDown
                    or state==Enum.HumanoidStateType.PlatformStanding or state==Enum.HumanoidStateType.Physics then
                    humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
                end
                if heldCF then
                    if not root.Anchored then root.Anchored=true end
                    if (root.Position-heldCF.Position).Magnitude>0.05 then root.CFrame=heldCF end
                end
            end)
            if not followCarpet(points,"Carpet route") then return end
            -- Pause travel but keep the carpet equipped/activated throughout the turn.
            if not controller.equipped() then error("Carpet was unequipped before the turn.",0) end
            controller.pause()
            lockAnchor()
            -- Arrival, camera setup and grab arming happen in the same scheduler step.
            if workspace.CurrentCamera~=camera then error("Camera changed during route.",0) end
            cameraLocked=true
            camera.CameraType=Enum.CameraType.Scriptable
            camera.CFrame=previewCF
            camera.FieldOfView=previewFOV
            RunService:BindToRenderStep(bindName,Enum.RenderPriority.Camera.Value+1,function()
                if workspace.CurrentCamera~=camera or token~=testToken then return end
                camera.CameraType=Enum.CameraType.Scriptable
                camera.CFrame=previewCF
                camera.FieldOfView=previewFOV
            end)
            if (camera.CFrame.Position-previewCF.Position).Magnitude>0.05
                or camera.CFrame.LookVector:Dot(previewCF.LookVector)<0.9998
                or camera.CFrame.UpVector:Dot(previewCF.UpVector)<0.9998
                or math.abs(camera.FieldOfView-previewFOV)>0.1 then
                error("Saved camera could not be applied.",0)
            end
            grabAfter,grabSlot,grabCharacter=os.clock(),slot,character
            status.Text="Turning on Flying Carpet..."
            local startCF=heldCF
            local targetCF=CFrame.new(startCF.Position)*(cloneRotation or startCF.Rotation)
            local function facingConfirmed()
                return root.CFrame.LookVector:Dot(targetCF.LookVector)>=TURN_TOLERANCE
                    and root.CFrame.UpVector:Dot(targetCF.UpVector)>=TURN_TOLERANCE
            end
            local angle=math.max(math.acos(math.clamp(startCF.LookVector:Dot(targetCF.LookVector),-1,1)),math.acos(math.clamp(startCF.UpVector:Dot(targetCF.UpVector),-1,1)))
            local turnDuration=math.clamp(angle/math.pi*TURN_SECONDS,0.035,TURN_SECONDS)
            local started=os.clock()
            repeat
                if not valid() then return end
                if not controller.equipped() then error("Carpet unequipped during turn.",0) end
                local alpha=facingConfirmed() and 1 or math.clamp((os.clock()-started)/turnDuration,0,1)
                heldCF=startCF:Lerp(targetCF,alpha*alpha*(3-2*alpha))
                root.CFrame=heldCF
                if alpha>=1 then break end
                RunService.Heartbeat:Wait()
            until false
            heldCF=targetCF
            local stableFrames=0
            local turnDeadline=os.clock()+1.5
            status.Text="Confirming facing on Carpet..."
            while valid() and stableFrames<TURN_CONFIRM_FRAMES and os.clock()<turnDeadline do
                if not controller.equipped() then error("Carpet unequipped before turn confirmation.",0) end
                RunService.Heartbeat:Wait()
                if not valid() then return end
                if facingConfirmed() and (root.Position-targetCF.Position).Magnitude<=0.15 then
                    stableFrames+=1
                else
                    stableFrames=0
                    root.CFrame=targetCF
                end
            end
            if not valid() then return end
            if stableFrames<TURN_CONFIRM_FRAMES then error("Turn not confirmed; clone cancelled.",0) end
            if not controller.equipped() then error("Carpet lost before clone handoff.",0) end
            -- Do not deactivate or replace Carpet until orientation is verified.
            cleanController(true)
            if not valid() then return end
            status.Text="Equipping Quantum Cloner..."
            local pack=player:FindFirstChildOfClass("Backpack")
            cloner=character:FindFirstChild("Quantum Cloner") or (pack and pack:FindFirstChild("Quantum Cloner"))
            if not cloner or not cloner:IsA("Tool") then error("Quantum Cloner not found after route.",0) end
            humanoid:EquipTool(cloner)
            local equipDeadline=os.clock()+2
            while valid() and cloner.Parent~=character and os.clock()<equipDeadline do
                game:GetService("RunService").Heartbeat:Wait()
            end
            if not valid() then return end
            if cloner.Parent~=character then error("Quantum Cloner equip failed.",0) end
            -- Readable(1).lua: ShadowInstantClone / owned clone verification.
            local ping=0
            pcall(function() ping=player:GetNetworkPing() end)
            -- Allow the equip to settle; do not add a ping-dependent sleep.
            RunService.Heartbeat:Wait()
            if not valid() then return end
            if cloner.Parent~=character then error("Cloner unequipped.",0) end
            local cloneName=tostring(player.UserId).."_Clone"
            local existingClones={}
            local function ownedClone()
                for _,model in ipairs(workspace:GetChildren()) do
                    if model.Name==cloneName and not existingClones[model] and model:IsA("PVInstance") then
                        local part=model:IsA("BasePart") and model or model:FindFirstChildWhichIsA("BasePart",true)
                        local h=model:FindFirstChildOfClass("Humanoid")
                        if part and (not h or h.Health>0) then return model end
                    end
                end
                return nil
            end
            local function swapButton()
                local pg=player:FindFirstChildOfClass("PlayerGui")
                local frames=pg and pg:FindFirstChild("ToolsFrames")
                local frame=frames and frames:FindFirstChild("QuantumCloner")
                local b=frame and frame:FindFirstChild("TeleportToClone")
                return b and b:IsA("GuiButton") and b or nil
            end
            if not cloner.Enabled or (tonumber(cloner:GetAttribute("CooldownTime")) or 0)>0 then
                error("Cloner unavailable or on cooldown.",0)
            end
            for _,model in ipairs(workspace:GetChildren()) do
                if model.Name==cloneName then existingClones[model]=true end
            end
            if not facingConfirmed() then error("Facing changed after equip; clone cancelled.",0) end
            cloner:Activate()
            status.Text="Waiting for new clone..."
            local clone
            local deadline=os.clock()+math.clamp(ping*4+0.75,0.75,2.5)
            repeat
                RunService.Heartbeat:Wait()
                clone=ownedClone()
            until not valid() or clone or os.clock()>=deadline
            if not valid() then return end
            if not clone then error("New clone was not confirmed; old clone ignored.",0) end
            local button=swapButton()
            local deadline=os.clock()+1.5
            while valid() and not button and os.clock()<deadline do
                RunService.Heartbeat:Wait()
                button=swapButton()
            end
            if not valid() then return end
            if not button then error("Clone swap button missing.",0) end
            local from=root.Position
            local clonePos=clone:GetPivot().Position
            -- Anchor is released only when the clone swap can actually happen.
            releaseAnchor()
            status.Text="Instant Clone · confirming swap..."
            local function clickCloneButton(b)
                local fired=false
                for _,name in ipairs({"Activated","MouseButton1Click","MouseButton1Up"}) do
                    local signal=b[name]
                    if type(firesignal)=="function" then
                        local ok=pcall(firesignal,signal)
                        fired=fired or ok
                    elseif type(getconnections)=="function" then
                        local ok,items=pcall(getconnections,signal)
                        if ok then
                            for _,connection in ipairs(items) do
                                local called=pcall(function() connection:Fire() end)
                                fired=fired or called
                            end
                        end
                    end
                end
                return fired
            end
            local fired=clickCloneButton(button)
            if not fired then
                restoreCamera()
                status.Text="Tap TeleportToClone manually."
            end
            local swapUntil=os.clock()+(fired and math.clamp(ping*4+1,1,3) or 10)
            local swapped=false
            repeat
                RunService.Heartbeat:Wait()
                local current=ownedClone()
                if not valid() then return end
                local moved=(root.Position-from).Magnitude>1.5
                local nearClone=(root.Position-clonePos).Magnitude<3
                local cloneMoved=current and (current:GetPivot().Position-from).Magnitude<1.5 and (clonePos-from).Magnitude>1.5
                if (moved and nearClone) or cloneMoved then swapped=true break end
            until os.clock()>=swapUntil
            if not swapped then error("Clone swap not confirmed; after-route stopped.",0) end
            restoreCamera()
            if shouldWalk then
                local nextController,why=startCarpetTest()
                if not nextController then error(why or "Carpet unavailable after clone.",0) end
                controller=nextController
                if not followCarpet(postPoints,"Carpet after clone") then return end
                cleanController()
            end
        end)
        if token==testToken then
            local completed=valid()
            stopTest(ok and completed and grabAfter~=nil)
            status.Text=not ok and tostring(err) or (completed and (shouldWalk and "Clone + carpet route finished." or "Instant Clone confirmed.") or "Route interrupted.")
        end
    end)
end

local function initializeOrbitUI()
local WindUI
local ok, library = pcall(function()
    local module = game:GetService("ReplicatedStorage"):FindFirstChild("WindUI")
    if module then
        local source = module:IsA("ModuleScript") and module or module:FindFirstChild("Init")
        if source and source:IsA("ModuleScript") then return require(source) end
    end
    local cached=env.OrbitHubWindUISource
    if type(cached)=="string" then
        local compiled=loadstring(cached)
        if compiled then
            local cachedOK,cachedLibrary=pcall(compiled)
            if cachedOK and type(cachedLibrary)=="table" then return cachedLibrary end
        end
        env.OrbitHubWindUISource=nil
    end
    local source=game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua")
    local compiled=assert(loadstring(source))
    local result=compiled()
    if type(result)=="table" then env.OrbitHubWindUISource=source end
    return result
end)
if not ok or type(library)~="table" then
    warn("OrbitHub: WindUI could not load: "..tostring(library))
    return
end
WindUI=library
local nativeGlass=false
local probeOK,probe=pcall(function() return Instance.new("UIBlur") end)
if probeOK and probe then
    -- Native backdrop blur was introduced as a Studio beta; ordinary clients use Acrylic.
    nativeGlass=game:GetService("RunService"):IsStudio()
    probe:Destroy()
end
local accent=Color3.fromRGB(65,65,68)
local ink=Color3.fromRGB(242,243,246)
local darkInk=ink
local mutedInk=Color3.fromRGB(167,167,173)
local highlight=Color3.fromRGB(207,207,211)
local thumbColor=Color3.fromRGB(237,237,239)
WindUI:AddTheme({
    Name="Orbit Liquid",
    Accent=Color3.fromRGB(30,30,32),
    Background=Color3.fromRGB(22,22,24),
    WindowBackground=Color3.fromRGB(22,22,24),
    Dialog=Color3.fromRGB(29,30,34),
    Outline=Color3.fromRGB(84,86,92),
    Text=ink,
    Placeholder=Color3.fromRGB(166,166,166),
    Button=accent,
    Icon=Color3.fromRGB(175,177,183),
    Primary=accent,
    Toggle=accent,
    ToggleBar=Color3.fromRGB(178,180,185),
    Slider=accent,
    SliderThumb=thumbColor,
    ElementBackground=Color3.fromRGB(35,36,40),
    ElementBackgroundTransparency=0.18,
    PanelBackground=Color3.fromRGB(24,25,29),
    PanelBackgroundTransparency=0.48,
    Hover=Color3.fromRGB(68,70,76),
})
WindUI.TransparencyValue=0.12
local camera=workspace.CurrentCamera
local viewport=camera and camera.ViewportSize or Vector2.new(800,600)
local width=math.min(360,math.max(240,viewport.X-24))
local height=math.min(352,math.max(200,viewport.Y-32))
window=WindUI:CreateWindow({
    Title="OrbitHub",
    Author="",
    Folder="TsvHubCloner",
    Theme="Orbit Liquid",
    Size=UDim2.fromOffset(width,height),
    MinSize=Vector2.new(240,200),
    MaxSize=Vector2.new(520,600),
    SideBarWidth=0,
    HideSearchBar=true,
    HidePanelBackground=false,
    ScrollBarEnabled=true,
    Transparent=true,
    Acrylic=false,
    Resizable=true,
    Radius=24,
    ElementsRadius=16,
    NewElements=true,
    User={Enabled=false},
    Topbar={Height=44,ButtonsType="Default"},
    OpenButton={Title="OrbitHub",Enabled=false,OnlyMobile=false,Draggable=false},
})
pcall(function() window:ToggleTransparency(true) end)
-- WindUI window shell, with direct mobile controls so no hidden tab can blank the panel.
local TweenService=game:GetService("TweenService")
local elements=window.UIElements
local main=elements and elements.Main
local mainBar=elements and elements.MainBar
assert(typeof(main)=="Instance" and main:IsA("GuiObject"),"WindUI Main frame unavailable")
assert(typeof(mainBar)=="Instance" and mainBar:IsA("GuiObject"),"WindUI MainBar unavailable")
local topHeight=type(window.Topbar)=="table" and tonumber(window.Topbar.Height) or 46
topHeight=topHeight or 46
for _,name in ipairs({"SideBar","SideBarContainer","Sidebar","SidebarContainer"}) do
    local obj=elements[name]
    if typeof(obj)=="Instance" and obj:IsA("GuiObject") then
        obj.Visible=false
        obj.Size=UDim2.new(0,0,1,-topHeight)
    end
end
mainBar.Size=UDim2.new(1,0,1,-topHeight)
mainBar.Position=UDim2.fromScale(1,1)
mainBar.AnchorPoint=Vector2.new(1,1)
mainBar.Visible=true
local function create(class,properties,parent)
    local obj=Instance.new(class)
    for key,value in pairs(properties) do obj[key]=value end
    obj.Parent=parent
    return obj
end
local function round(obj,r)
    create("UICorner",{CornerRadius=UDim.new(0,r)},obj)
end
local function backdropBlur(obj,strength,tint,alpha)
    if not nativeGlass or not obj or not obj:IsA("GuiObject") then return false end
    local ancestor=obj.Parent
    while ancestor do
        if ancestor:IsA("CanvasGroup") then return false end
        ancestor=ancestor.Parent
    end
    local blur
    local success=pcall(function()
        blur=Instance.new("UIBlur")
        blur.Strength=Enum.UIBlurStrength[strength or "Medium"]
        blur.Color=tint or Color3.fromRGB(220,220,224)
        blur.Transparency=alpha or .08
        blur.Parent=obj
    end)
    if not success and blur then blur:Destroy() end
    return success
end
local shellBackground=main:FindFirstChild("Background")
local shell= shellBackground and shellBackground:IsA("GuiObject") and shellBackground or main
if nativeGlass then
    if backdropBlur(shell,"Heavy",Color3.fromRGB(215,215,220),.04) then
        shell.BackgroundTransparency=math.max(shell.BackgroundTransparency,.66)
    end
end
local function glass(obj,top,bottom,edge)
    -- Studio V3-style gradient, softened; no independent rim gradients.
    local mid=top:Lerp(bottom,.50)
    if obj:IsA("TextButton") or obj:IsA("TextBox") or obj:IsA("TextLabel") then
        obj.BackgroundColor3=mid
    else
        local light=mid:Lerp(top,.34)
        local dark=mid:Lerp(bottom,.34)
        obj.BackgroundColor3=Color3.new(1,1,1)
        create("UIGradient",{Color=ColorSequence.new({
            ColorSequenceKeypoint.new(0,light),
            ColorSequenceKeypoint.new(.35,mid),
            ColorSequenceKeypoint.new(1,dark)
        }),Rotation=115},obj)
    end
    return create("UIStroke",{Color=Color3.fromRGB(155,155,160),Transparency=edge or .83,Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},obj)
end
local function anim(obj,properties,duration,style)
    local t=TweenService:Create(obj,TweenInfo.new(duration or 0.2,style or Enum.EasingStyle.Quint,Enum.EasingDirection.Out),properties)
    t:Play()
    return t
end
local connections={}
local function connect(signal,fn)
    local c=signal:Connect(fn)
    table.insert(connections,c)
    return c
end
local UI={locked=false,ids={lock=10723434711,unlock=10747366027,minus=10734896206,plus=10734924532,resize=10734899164,grip=10723405089,home=10723407389,targets=10723434557,settings=10734950309,eye=10723346959,server=10734949856,delivery=10734886004,owner=10747373176,monitor=10734896881,stretch=10734899414,jump=10723415766,shield=10734951847,avatar=10734952036,admin=10747372167,rag=10723406795,carpet=10723354521,balloon=10723407498,search=10734943674,reset=10734933056,block=10734951535,clone=10734933966}}
function UI.icon(parent,name,pos,size,z)
    return create("ImageLabel",{Image="rbxassetid://"..tostring(UI.ids[name] or UI.ids.settings),Position=pos,Size=size,BackgroundTransparency=1,ImageColor3=ink,ScaleType=Enum.ScaleType.Fit,ZIndex=z or 115},parent)
end
function UI.control(parent,name,pos,size,z,callback)
    local b=create("ImageButton",{Name=name,Image="rbxassetid://"..tostring(UI.ids[name]),ImageColor3=mutedInk,Position=pos,Size=size,BackgroundTransparency=1,AutoButtonColor=false,ZIndex=z},parent)
    connect(b.Activated,callback)
    return b
end
local tabs=create("Frame",{Name="TsvTabs",Position=UDim2.fromOffset(12,4),Size=UDim2.new(1,-24,0,34),BackgroundColor3=Color3.fromRGB(28,29,33),BackgroundTransparency=.16,BorderSizePixel=0,ZIndex=110},mainBar)
round(tabs,18)
backdropBlur(tabs,"Medium",Color3.fromRGB(235,235,239),.16)
glass(tabs,Color3.fromRGB(23,25,30),Color3.fromRGB(15,17,20),.90)
local pill=create("Frame",{Position=UDim2.new(0,3,0,3),Size=UDim2.new(1/3,-6,1,-6),BackgroundColor3=accent,BorderSizePixel=0,ZIndex=111},tabs)
round(pill,15)
glass(pill,Color3.fromRGB(63,63,66),Color3.fromRGB(43,43,46),.76)
pill.BackgroundTransparency=.05
local pages,tabButtons={},{}
local tabIndex=1
local switchTween
local onTabChanged
local ensureExpanded
local quickActions
local pageTweens={}
for i,name in ipairs({"Main","Targets","Settings"}) do
    pages[i]=create("CanvasGroup",{GroupTransparency=i==1 and 0 or 1,Name=name.."Page",Position=UDim2.fromOffset(0,42),Size=UDim2.new(1,0,1,-42),BackgroundTransparency=1,ClipsDescendants=true,Visible=i==1,ZIndex=110},mainBar)
    local b=create("TextButton",{Position=UDim2.new((i-1)/3,0,0,0),Size=UDim2.new(1/3,0,1,0),BackgroundTransparency=1,Text=name,Font=Enum.Font.GothamMedium,TextSize=12,TextColor3=i==1 and ink or mutedInk,AutoButtonColor=false,ZIndex=113},tabs)
    tabButtons[i]=b
    b.Text="    "..name
    UI.icon(b,({"home","targets","settings"})[i],UDim2.new(.5,-40,.5,-7),UDim2.fromOffset(14,14),114).ImageColor3=mutedInk
end
local function selectTab(i)
    if ensureExpanded then ensureExpanded() end
    tabIndex=i
    if switchTween then switchTween:Cancel() end
    switchTween=anim(pill,{Position=UDim2.new((i-1)/3,3,0,3)},.26,Enum.EasingStyle.Quart)
    for n,page in ipairs(pages) do
        if pageTweens[n] then pageTweens[n]:Cancel() end
        page.Visible=n==i
        if n==i then
            page.GroupTransparency=.24
            page.Position=UDim2.fromOffset(0,47)
            pageTweens[n]=anim(page,{GroupTransparency=0,Position=UDim2.fromOffset(0,42)},.24)
        else
            page.GroupTransparency=1
        end
        anim(tabButtons[n],{TextColor3=n==i and ink or mutedInk},.18)
    end
    if onTabChanged then onTabChanged(i) end
end
for i,b in ipairs(tabButtons) do connect(b.Activated,function() selectTab(i) end) end
local scroll=create("ScrollingFrame",{Name="TsvDirectContent",BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.fromScale(1,1),CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollBarThickness=3,ScrollBarImageColor3=accent,ClipsDescendants=true,ZIndex=110},pages[1])
create("UIPadding",{PaddingLeft=UDim.new(0,12),PaddingRight=UDim.new(0,12),PaddingTop=UDim.new(0,5),PaddingBottom=UDim.new(0,10)},scroll)
create("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,7)},scroll)
local dim=mutedInk
local surface=Color3.fromRGB(23,25,29)
local function label(parent,text,size,position,dimensions,color,bold,align)
    return create("TextLabel",{BackgroundTransparency=1,Text=text,Font=bold and Enum.Font.GothamMedium or Enum.Font.Gotham,TextSize=size,TextColor3=color or ink,TextXAlignment=align or Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Position=position,Size=dimensions,ZIndex=112},parent)
end
local function row(order,height)
    local f=create("Frame",{BackgroundColor3=surface,BackgroundTransparency=0.14,BorderSizePixel=0,Size=UDim2.new(1,0,0,height),LayoutOrder=order,ZIndex=111},scroll)
    round(f,15)
    if order~=2 and order~=7 then glass(f,Color3.fromRGB(32,32,35),Color3.fromRGB(20,20,23),.88) end
    return f
end
local function button(parent,text,pos,size,color,callback)
    local primary=text=="Clone"
    local b=create("TextButton",{AutoButtonColor=false,BackgroundColor3=color,BackgroundTransparency=.35,BorderSizePixel=0,Text=text,TextColor3=ink,Font=Enum.Font.GothamMedium,TextSize=13,Position=pos,Size=size,ZIndex=115},parent)
    round(b,13)
    local edge=glass(b,primary and Color3.fromRGB(61,61,65) or Color3.fromRGB(33,33,36),primary and Color3.fromRGB(47,47,51) or Color3.fromRGB(25,25,28),primary and .70 or .88)
    local scale=create("UIScale",{Scale=1},b)
    local pressTween,fadeTween
    local function pressed(on)
        if pressTween then pressTween:Cancel() end
        if fadeTween then fadeTween:Cancel() end
        pressTween=anim(scale,{Scale=on and .93 or 1},on and .11 or .29,on and Enum.EasingStyle.Quad or Enum.EasingStyle.Back)
        fadeTween=anim(b,{BackgroundTransparency=on and .13 or .35},.16)
        anim(edge,{Transparency=on and .47 or (primary and .59 or .79)},.18)
    end
    connect(b.Activated,callback)
    connect(b.InputBegan,function(i)
        if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then pressed(true) end
    end)
    connect(b.InputEnded,function(i)
        if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then pressed(false) end
    end)
    return b
end
local availableSlots={}
for slot in pairs(presetSlots) do table.insert(availableSlots,slot) end
table.sort(availableSlots)
local activeDrag=nil
local function makeSlider(parent,pos,size,minimum,maximum,step,initial,update,scrollOwner)
    local hit=create("Frame",{BackgroundTransparency=1,Position=pos,Size=size,Active=true,ZIndex=115},parent)
    local track=create("Frame",{BackgroundColor3=Color3.fromRGB(46,47,51),BorderSizePixel=0,Size=UDim2.new(1,-32,0,4),Position=UDim2.new(0,16,0.5,0),AnchorPoint=Vector2.new(0,0.5),ZIndex=116},hit)
    round(track,5)
    local fill=create("Frame",{BackgroundColor3=highlight,BorderSizePixel=0,Size=UDim2.fromScale(0,1),ZIndex=117},track)
    round(fill,5)
    local knob=create("Frame",{BackgroundColor3=thumbColor,BorderSizePixel=0,Size=UDim2.fromOffset(30,20),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0,0.5),ZIndex=118},track)
    round(knob,22)
    glass(knob,Color3.fromRGB(210,210,214),Color3.fromRGB(184,184,190),.57)
    knob.BackgroundTransparency=.21
    local knobTween
    local knobTintTween
    local function dragVisual(on)
        if knobTween then knobTween:Cancel() end
        knobTween=anim(knob,{Size=on and UDim2.fromOffset(36,24) or UDim2.fromOffset(30,20)},on and .18 or .39,on and Enum.EasingStyle.Quart or Enum.EasingStyle.Back)
        if knobTintTween then knobTintTween:Cancel() end
        knobTintTween=anim(knob,{BackgroundTransparency=on and .51 or .21},.20)
    end
    local function set(v,immediate)
        v=math.clamp(minimum+math.floor(((tonumber(v) or minimum)-minimum)/step+0.5)*step,minimum,maximum)
        local fraction=(v-minimum)/math.max(maximum-minimum,1)
        if immediate then fill.Size=UDim2.fromScale(fraction,1);knob.Position=UDim2.fromScale(fraction,0.5)
        else anim(fill,{Size=UDim2.fromScale(fraction,1)},0.15);anim(knob,{Position=UDim2.fromScale(fraction,0.5)},0.15) end
        update(v)
    end
    local function at(x)
        local f=math.clamp((x-track.AbsolutePosition.X)/math.max(track.AbsoluteSize.X,1),0,1)
        set(minimum+(maximum-minimum)*f,true)
    end
    connect(hit.InputBegan,function(input)
        local kind=input.UserInputType
        if kind~=Enum.UserInputType.Touch and kind~=Enum.UserInputType.MouseButton1 then return end
        if activeDrag then return end
        activeDrag={input=input,at=at,mouse=kind==Enum.UserInputType.MouseButton1,finish=function() dragVisual(false);local scroller=scrollOwner or scroll;scroller.ScrollingEnabled=true end}
        dragVisual(true)
        local scroller=scrollOwner or scroll
        scroller.ScrollingEnabled=false
        at(input.Position.X)
    end)
    set(initial,true)
    return set
end
connect(UIS.InputChanged,function(input)
    local drag=activeDrag
    if drag and (input==drag.input or (drag.mouse and input.UserInputType==Enum.UserInputType.MouseMovement)) then drag.at(input.Position.X) end
end)
connect(UIS.InputEnded,function(input)
    local drag=activeDrag
    if drag and (input==drag.input or (drag.mouse and input.UserInputType==Enum.UserInputType.MouseButton1)) then
        if drag.finish then drag.finish() end
        activeDrag=nil
        scroll.ScrollingEnabled=true
    end
end)
local selectedTarget
local selectedTargetText
local selectedHint
local speedRow=row(4,66)
label(speedRow,"Speed",14,UDim2.fromOffset(12,7),UDim2.new(1,-110,0,22),ink,true)
local speedValue=label(speedRow,"85 studs/s",13,UDim2.new(1,-104,0,7),UDim2.fromOffset(92,22),mutedInk,true,Enum.TextXAlignment.Right)
makeSlider(speedRow,UDim2.fromOffset(8,26),UDim2.new(1,-16,0,32),25,150,5,selectedSpeed,function(v)
    selectedSpeed=v
    speedValue.Text=tostring(v).." studs/s"
end)
local actions=row(7,39)
actions.BackgroundTransparency=1
local function runSelected()
    if testing then status.Text="Stop the current route first." return end
    if not selectedTarget then status.Text="Select a pet in Targets first.";selectTab(2);return end
    if not selectedTarget.model.Parent or not selectedTarget.podium.Parent or not presetSlots[selectedTarget.slot] then
        status.Text="Target changed. Select the pet again.";selectTab(2);return
    end
    runSlot(selectedTarget.slot)
end
local halt=button(actions,"Stop route",UDim2.fromOffset(0,0),UDim2.fromScale(1,1),surface,function()
    if testing then stopTest();status.Text="Route stopped." end
end)
actions.Visible=false
stopButton={Lock=function() actions.Visible=false end,Unlock=function() actions.Visible=true end}
local statusRow=row(8,30)
statusRow.BackgroundTransparency=1
for _,v in ipairs(statusRow:GetChildren()) do if v:IsA("UIStroke") then v.Enabled=false end end
local statusLabel=label(statusRow,statusText,12,UDim2.fromOffset(10,4),UDim2.new(1,-20,1,-8),dim,false)
statusLabel.TextWrapped=true
statusLabel.TextTruncate=Enum.TextTruncate.None
statusElement={SetDesc=function(_,v) statusLabel.Text=v end}
refreshAction()


local extraCleanup
local settingsCleanup
local resetBusy=false
 do
    local targetRow=row(1,88)
    targetRow.BackgroundTransparency=.22
    local targetTile=create("Frame",{Position=UDim2.fromOffset(8,8),Size=UDim2.fromOffset(72,72),BackgroundColor3=Color3.fromRGB(35,38,44),BorderSizePixel=0,ZIndex=113},targetRow)
    round(targetTile,18)
    glass(targetTile,Color3.fromRGB(43,43,47),Color3.fromRGB(30,30,33),.85)
    targetTile.BackgroundTransparency=.16
    local placeholder=label(targetTile,"+",25,UDim2.fromScale(0,0),UDim2.fromScale(1,1),mutedInk,false,Enum.TextXAlignment.Center)
    label(targetRow,"SELECTED PET",9,UDim2.fromOffset(92,12),UDim2.new(1,-126,0,14),mutedInk,true)
    selectedTargetText=label(targetRow,"Choose a pet",15,UDim2.fromOffset(92,30),UDim2.new(1,-126,0,23),ink,true)
    selectedHint=label(targetRow,"Browse targets",10,UDim2.fromOffset(92,56),UDim2.new(1,-126,0,16),dim,false)
    local targetArrow=label(targetRow,"›",22,UDim2.new(1,-29,0,0),UDim2.new(0,20,1,0),mutedInk,false,Enum.TextXAlignment.Center)
    local targetHit=create("TextButton",{Text="",BackgroundTransparency=1,Size=UDim2.fromScale(1,1),ZIndex=119},targetRow)
    connect(targetHit.Activated,function() selectTab(2) end)
    local quick=row(2,46)
    quickActions=quick
    quick.BackgroundTransparency=1
    local cloneAction=button(quick,"Clone",UDim2.fromScale(0,0),UDim2.new(.5,-4,1,0),accent,runSelected)
    teleportButton={SetTitle=function(_,v) cloneAction.Text=testing and "Cloning…" or "Clone" end}
    refreshAction()
    button(quick,"Block",UDim2.new(.5,2,0,0),UDim2.new(.25,-4,1,0),surface,function()
        local char=player.Character
        local r=char and char:FindFirstChild("HumanoidRootPart")
        if not r then return end
        local closest,dist=nil,math.huge
        for _,other in ipairs(Players:GetPlayers()) do
            local root=other.Character and other.Character:FindFirstChild("HumanoidRootPart")
            if other~=player and root then
                local d=(root.Position-r.Position).Magnitude
                if d<dist then closest,dist=other,d end
            end
        end
        if not closest then status.Text="No nearby player." return end
        local ok=pcall(function() game:GetService("StarterGui"):SetCore("PromptBlockPlayer",closest) end)
        status.Text=ok and ("Confirm block: "..closest.DisplayName) or "Block prompt unavailable."
    end)
    button(quick,"Reset",UDim2.new(.75,3,0,0),UDim2.new(.25,-3,1,0),surface,function()
        stopTest()
        resetBusy=true
        local h=player.Character and player.Character:FindFirstChildOfClass("Humanoid")
        if h then h.Health=0 end
        task.delay(3,function() resetBusy=false end)
    end)
    local auto=true
    local targetPage=pages[2]
    local heading=label(targetPage,"Pets",18,UDim2.fromOffset(12,1),UDim2.new(1,-100,0,24),ink,true)
    local countLabel=label(targetPage,"0 available",10,UDim2.new(1,-103,0,3),UDim2.fromOffset(91,20),mutedInk,true,Enum.TextXAlignment.Right)
    local searchShell=create("Frame",{Position=UDim2.fromOffset(12,30),Size=UDim2.new(1,-24,0,32),BackgroundColor3=Color3.fromRGB(28,29,33),BackgroundTransparency=.12,BorderSizePixel=0,ZIndex=113},targetPage)
    round(searchShell,16)
    searchShell.BackgroundTransparency=.48
    create("UIStroke",{Color=highlight,Transparency=.88,Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},searchShell)
    local lens=create("Frame",{Position=UDim2.fromOffset(11,10),Size=UDim2.fromOffset(10,10),BackgroundTransparency=1,ZIndex=115},searchShell)
    round(lens,5);create("UIStroke",{Color=mutedInk,Thickness=1.5},lens)
    local handle=create("Frame",{Position=UDim2.fromOffset(19,19),Size=UDim2.fromOffset(6,1),Rotation=45,BackgroundColor3=mutedInk,BorderSizePixel=0,ZIndex=115},searchShell)
    local search=create("TextBox",{Name="Search",Position=UDim2.fromOffset(31,0),Size=UDim2.new(1,-62,1,0),Text="",PlaceholderText="Search pets",PlaceholderColor3=dim,TextColor3=ink,TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1,BorderSizePixel=0,ClearTextOnFocus=false,ZIndex=115},searchShell)
    local clear=create("TextButton",{Text="×",TextColor3=mutedInk,TextSize=19,Font=Enum.Font.Gotham,BackgroundTransparency=1,Position=UDim2.new(1,-28,0,0),Size=UDim2.fromOffset(28,32),Visible=false,ZIndex=116},searchShell)
    connect(clear.Activated,function() search.Text="" end)
    local list=create("ScrollingFrame",{Name="PetList",Position=UDim2.fromOffset(12,70),Size=UDim2.new(1,-24,1,-74),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=2,ScrollBarImageColor3=mutedInk,ScrollingDirection=Enum.ScrollingDirection.Y,ZIndex=111},targetPage)
    local grid=create("UIGridLayout",{SortOrder=Enum.SortOrder.LayoutOrder,CellSize=UDim2.new(.5,-5,0,138),CellPadding=UDim2.fromOffset(8,8),FillDirectionMaxCells=2,HorizontalAlignment=Enum.HorizontalAlignment.Left},list)
    create("UIPadding",{PaddingBottom=UDim.new(0,6),PaddingRight=UDim.new(0,2)},list)
    local empty=label(targetPage,"Looking for Base 1 pets…",12,UDim2.fromOffset(12,75),UDim2.new(1,-24,0,42),dim,false,Enum.TextXAlignment.Center)
    empty.TextWrapped=true
-- Settings: original OrbitHub feature implementations with local integration.
do
local function initializeSettings()
    local options={delivery=false,serverPosition=false,infiniteJump=false,antiRagdoll=false,brainrot=false,baseOwner=false,fov=false,stretch=false,avatar=false,quickAdmin=false,ragButton=true,carpetButton=true,manualCarpet=false,balloonClone=false}
    local localPlayer2, runService3, userInputService = player, RunService, UIS
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local __infConns = {}
    local setServerPosition, setInfiniteJumpEnabled, setAntiRagdollEnabled
local function isLocalOwner(name) 
	if name == nil then return false end
	return name == localPlayer2.DisplayName or name == localPlayer2.Name
end

local ownerMemo = {}
local function getPlotOwner(plot) 
	local sign = plot:FindFirstChild("PlotSign")
	local sg = sign and sign:FindFirstChild("SurfaceGui")
	local fr = sg and sg:FindFirstChild("Frame")
	local lbl = fr and fr:FindFirstChild("TextLabel")
	if not lbl then return nil end
	local t = lbl.Text
	if t == "Empty Base" then return nil end
	if ownerMemo[t] ~= nil then return ownerMemo[t] end
	local name
	if t:lower():find("your base", 1, true) then
		name = localPlayer2.DisplayName
	else
		name = t:gsub("'s [Bb]ase$", ""):gsub("%s+$", "")
	end
	ownerMemo[t] = name
	return name
end

local myPlotLocked, myPlots, myPlotScanT, enemyPlots, enemyPlotsT
local function ownPlotLookup() 
	if myPlotLocked then
		if myPlotLocked.Parent then return myPlotLocked end
		myPlotLocked = nil
		myPlots = nil
	end
	local t = os.clock()
	if t - (myPlotScanT or 0) < 1 then return nil end
	myPlotScanT = t
	local plots = workspace:FindFirstChild("Plots")
	if not plots then return nil end
	for _, p in ipairs(plots:GetChildren()) do
		if isLocalOwner(getPlotOwner(p)) then
			myPlotLocked = p
			myPlots = { p }
			return p
		end
	end
end
    local S={DELIVERY_FOLLOW_THEME=false,DELIVERY_SPIN=false,DELIVERY_PULSE=false}
    do
        local tsvDeliveryTheme=nil
        local deliveryEspData = {}
        local deliveryEspConn = nil

        local function _findMyPlot() 
            local own=ownPlotLookup()
            if own and own.Parent then return own end
            local plots = workspace:FindFirstChild("Plots")
            if not plots then return nil end
            local lp = Players.LocalPlayer
            local myName = lp and lp.DisplayName
            for _, plot in ipairs(plots:GetChildren()) do
                if plot:IsA("Model") then
                    local sign = plot:FindFirstChild("PlotSign")
                    local sg = sign and sign:FindFirstChild("SurfaceGui")
                    local fr = sg and sg:FindFirstChild("Frame")
                    local tl = fr and fr:FindFirstChild("TextLabel")
                    if tl and myName and tl.Text == (myName .. "'s Base") then return plot end
                end
            end
            for _, plot in ipairs(plots:GetChildren()) do
                if plot:IsA("Model") then
                    local sign = plot:FindFirstChild("PlotSign")
                    local yb = sign and sign:FindFirstChild("YourBase")
                    if yb and yb:IsA("BillboardGui") and yb.Enabled then return plot end
                end
            end
            return nil
        end

        local function _myDeliveryParts() 
            local out = {}
            local plot = _findMyPlot()
            if not plot then return out end
            local ok, tagged = pcall(function() 
                return game:GetService("CollectionService"):GetTagged("PlotDeliveryHitbox")
            end)
            if ok and tagged then
                for _, p in ipairs(tagged) do
                    if p:IsA("BasePart") and p:IsDescendantOf(plot) then table.insert(out, p) end
                end
            end
            if #out == 0 then
                for _, d in ipairs(plot:GetDescendants()) do
                    if d:IsA("BasePart") and d.Name:lower():find("delivery") then table.insert(out, d) end
                end
            end
            return out
        end

        local function _deliveryColour() 
            if S.DELIVERY_FOLLOW_THEME ~= false then
                local T = tsvDeliveryTheme
                local pal = T and T.livePal
                return (pal and pal.accent) or (T and T.accent) or Color3.fromRGB(235,235,235)
            end
            return S.DELIVERY_COLOUR or Color3.fromRGB(235,235,235)
        end

        local function _deliveryFont(weight) 
            local T = tsvDeliveryTheme
            local fam = (T and T.fontFamily) or "rbxasset://fonts/families/GothamSSm.json"
            return Font.new(fam, weight, Enum.FontStyle.Normal)
        end

        local DLV = {
            tween = game:GetService("TweenService"),
            holder = nil,
            faces = { Enum.NormalId.Top, Enum.NormalId.Bottom, Enum.NormalId.Front,
                Enum.NormalId.Back, Enum.NormalId.Left, Enum.NormalId.Right },
        }

        function DLV.ramp(c) 
            local h, sat, v = Color3.toHSV(c)
            local dark = Color3.fromHSV(h, sat, math.max(v * 0.35, 0.05))
            return ColorSequence.new({
                ColorSequenceKeypoint.new(0, c),
                ColorSequenceKeypoint.new(0.5, dark),
                ColorSequenceKeypoint.new(1, c),
            })
        end

        function DLV.getHolder() 
            if DLV.holder and DLV.holder.Parent then return DLV.holder end
            DLV.holder = Instance.new("Folder")
            DLV.holder.Name = "TsvHub" .. "Dlv"
            DLV.holder.Parent = workspace
            return DLV.holder
        end

        function DLV.part(parent, name) 
            local p = Instance.new("Part")
            p.Name = "TsvHub" .. name
            p.Anchored = true
            p.CanCollide = false
            p.CanQuery = false
            p.CanTouch = false
            p.CastShadow = false
            p.Transparency = 1
            p.Massless = true
            p.Parent = parent
            return p
        end

        function DLV.dropVisuals(d) 
            for _, tw in ipairs(d.tweens or {}) do pcall(function()  tw:Cancel() end) end
            for _, a in ipairs(d.adorns or {}) do pcall(function()  a.inst:Destroy() end) end
            for _, f in ipairs(d.faces or {}) do pcall(function()  f.sg:Destroy() end) end
            if d.label then pcall(function()  d.label:Destroy() end) end
            if d.pad then pcall(function()  d.pad:Destroy() end) end
            d.tweens, d.adorns, d.faces = {}, {}, {}
            d.label, d.title, d.sub, d.bar, d.pad, d.sig = nil, nil, nil, nil, nil, nil
        end

        function DLV.drop(d) 
            DLV.dropVisuals(d)
            if d.box then pcall(function()  d.box:Destroy() end) end
            d.box = nil
        end

        local function _clearDeliveryESP() 
            for _, d in pairs(deliveryEspData) do DLV.drop(d) end
            table.clear(deliveryEspData)
            if DLV.holder then pcall(function()  DLV.holder:Destroy() end) end
            DLV.holder = nil
        end

        function DLV.bar(d, col, size, offset, transp, onTop) 
            local a = Instance.new("BoxHandleAdornment")
            a.Name = "TsvHub" .. "_DlvBar"
            a.Adornee = d.box
            a.Size = size
            a.CFrame = CFrame.new(offset)
            a.Color3 = col
            a.Transparency = transp
            a.AlwaysOnTop = onTop ~= false
            a.ZIndex = 6
            a.Parent = d.box
            table.insert(d.adorns, { inst = a, kind = "bar", base = transp })
        end

        function DLV.sel(d, col, thick, transp) 
            local sb = Instance.new("SelectionBox")
            sb.Name = "TsvHub" .. "_DlvBox"
            sb.Adornee = d.box
            sb.LineThickness = thick
            sb.Color3 = col
            sb.SurfaceColor3 = col
            sb.Transparency = transp
            sb.SurfaceTransparency = 1
            sb.Parent = d.box
            table.insert(d.adorns, { inst = sb, kind = "sel", base = transp })
        end

        function DLV.face(d, part, face, col, fillT, rot, glowOn, lvl) 
            local sg = Instance.new("SurfaceGui")
            sg.Name = "TsvHub" .. "_DlvFace"
            sg.Face = face
            sg.AlwaysOnTop = true
            sg.LightInfluence = 0
            sg.Brightness = 1.5
            sg.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
            sg.PixelsPerStud = 20
            sg.Adornee = part
            local inset = glowOn and (2 + lvl) or 0
            local fr = Instance.new("Frame")
            fr.AnchorPoint = Vector2.new(0.5, 0.5)
            fr.Position = UDim2.fromScale(0.5, 0.5)
            fr.Size = UDim2.new(1, -inset * 2, 1, -inset * 2)
            fr.BorderSizePixel = 0
            fr.BackgroundColor3 = Color3.new(1, 1, 1)
            fr.BackgroundTransparency = fillT
            fr.Parent = sg
            local gr = Instance.new("UIGradient")
            gr.Color = DLV.ramp(col)
            gr.Rotation = rot
            gr.Parent = fr
            local stroke = nil
            if glowOn then
                stroke = Instance.new("UIStroke")
                stroke.Color = col
                stroke.Thickness = 2 + lvl
                stroke.Transparency = 0.1
                stroke.Parent = fr
            end
            sg.Parent = part
            table.insert(d.faces, { sg = sg, gr = gr, stroke = stroke })
        end

        function DLV.label(d, col, hy) 
            local bb = Instance.new("BillboardGui")
            bb.Name = "TsvHub" .. "_DlvLbl"
                        bb.StudsOffset=Vector3.zero
                        bb.ExtentsOffset=Vector3.zero
                        bb.ExtentsOffsetWorldSpace=Vector3.zero
                        bb.SizeOffset=Vector2.zero
            bb.Adornee = d.source or d.box
            bb.Size = UDim2.fromOffset(150, 44)
            bb.StudsOffsetWorldSpace = Vector3.new(0, hy + 2.5, 0)
            bb.AlwaysOnTop = true
            bb.LightInfluence = 0
            bb.MaxDistance = 2000
            local title = Instance.new("TextLabel")
            title.BackgroundTransparency = 1
            title.Size = UDim2.new(1, 0, 0, 22)
            title.FontFace = _deliveryFont(Enum.FontWeight.Heavy)
            title.Text = "DELIVERY"
            title.TextSize = 17
            title.TextColor3 = col
            title.Parent = bb
            local st = Instance.new("UIStroke")
            st.Thickness = 1.6
            st.Color = Color3.new(0, 0, 0)
            st.Transparency = 0.15
            st.Parent = title
            local bar = Instance.new("Frame")
            bar.AnchorPoint = Vector2.new(0.5, 0)
            bar.Position = UDim2.new(0.5, 0, 0, 24)
            bar.Size = UDim2.fromOffset(58, 2)
            bar.BorderSizePixel = 0
            bar.BackgroundColor3 = Color3.new(1, 1, 1)
            bar.Parent = bb
            local bg = Instance.new("UIGradient")
            bg.Color = DLV.ramp(col)
            bg.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.5, 0),
                NumberSequenceKeypoint.new(1, 1),
            })
            bg.Parent = bar
            local sub = Instance.new("TextLabel")
            sub.BackgroundTransparency = 1
            sub.Position = UDim2.new(0, 0, 0, 28)
            sub.Size = UDim2.new(1, 0, 0, 14)
            sub.FontFace = _deliveryFont(Enum.FontWeight.Bold)
            sub.Text = ""
            sub.TextSize = 12
            sub.TextColor3 = Color3.fromRGB(235, 235, 240)
            sub.Parent = bb
            local st2 = Instance.new("UIStroke")
            st2.Thickness = 1.2
            st2.Color = Color3.new(0, 0, 0)
            st2.Transparency = 0.25
            st2.Parent = sub
            bb.Parent = d.box
            d.label, d.title, d.sub, d.bar = bb, title, sub, bg
        end

        function DLV.build(d, col) 
            local style = tonumber(S.DELIVERY_STYLE) or 2
            local lvl = math.clamp(math.floor((tonumber(S.DELIVERY_THICK) or 3) + 0.5), 1, 10)
            local fillOn = S.DELIVERY_FILL ~= false
            local fillA = math.clamp(tonumber(S.DELIVERY_FILL_A) or 35, 0, 100) / 100
            local rot = tonumber(S.DELIVERY_FILL_ROT) or 90
            local glowOn = S.DELIVERY_GLOW ~= false
            local sz = d.box.Size
            local hx, hy, hz = sz.X / 2, sz.Y / 2, sz.Z / 2
            if style == 3 then
                local pad = DLV.part(d.box.Parent, "_DlvPad")
                pad.Size = Vector3.new(sz.X, 0.2, sz.Z)
                pad.CFrame = d.box.CFrame * CFrame.new(0, -hy + 0.1, 0)
                d.pad = pad
                DLV.face(d, pad, Enum.NormalId.Top, col, 1 - math.max(fillOn and fillA or 0.3, 0.2), rot, glowOn, lvl)
                local t = 0.08 + lvl * 0.05
                local y = -hy + 0.2
                DLV.bar(d, col, Vector3.new(sz.X, t, t), Vector3.new(0, y, hz), 0)
                DLV.bar(d, col, Vector3.new(sz.X, t, t), Vector3.new(0, y, -hz), 0)
                DLV.bar(d, col, Vector3.new(t, t, sz.Z), Vector3.new(hx, y, 0), 0)
                DLV.bar(d, col, Vector3.new(t, t, sz.Z), Vector3.new(-hx, y, 0), 0)
                local ix, iz, ti = sz.X * 0.62, sz.Z * 0.62, t * 0.6
                DLV.bar(d, col, Vector3.new(ix, ti, ti), Vector3.new(0, y, iz / 2), 0.4)
                DLV.bar(d, col, Vector3.new(ix, ti, ti), Vector3.new(0, y, -iz / 2), 0.4)
                DLV.bar(d, col, Vector3.new(ti, ti, iz), Vector3.new(ix / 2, y, 0), 0.4)
                DLV.bar(d, col, Vector3.new(ti, ti, iz), Vector3.new(-ix / 2, y, 0), 0.4)
                local ph = math.min(sz.Y, 5)
                for _, sx in ipairs({ -1, 1 }) do
                    for _, sz2 in ipairs({ -1, 1 }) do
                        DLV.bar(d, col, Vector3.new(t, ph, t), Vector3.new(sx * hx, y + ph / 2, sz2 * hz), 0.2)
                    end
                end
            else
                if fillOn or glowOn then
                    for _, face in ipairs(DLV.faces) do
                        DLV.face(d, d.box, face, col, fillOn and (1 - fillA) or 1, rot, glowOn, lvl)
                    end
                end
                if style == 2 then
                    local t = 0.1 + lvl * 0.06
                    local lx = math.max(0.8, sz.X * 0.22)
                    local ly = math.max(0.8, sz.Y * 0.22)
                    local lz = math.max(0.8, sz.Z * 0.22)
                    for _, sx in ipairs({ -1, 1 }) do
                        for _, sy in ipairs({ -1, 1 }) do
                            for _, sz2 in ipairs({ -1, 1 }) do
                                local p = Vector3.new(sx * hx, sy * hy, sz2 * hz)
                                DLV.bar(d, col, Vector3.new(lx, t, t), p - Vector3.new(sx * lx / 2, 0, 0), 0)
                                DLV.bar(d, col, Vector3.new(t, ly, t), p - Vector3.new(0, sy * ly / 2, 0), 0)
                                DLV.bar(d, col, Vector3.new(t, t, lz), p - Vector3.new(0, 0, sz2 * lz / 2), 0)
                            end
                        end
                    end
                else
                    local th = 0.03 + lvl * 0.03
                    DLV.sel(d, col, th, 0)
                    if glowOn then DLV.sel(d, col, th * 3.2, 0.75) end
                end
            end
            if S.DELIVERY_PULSE ~= false then
                local info = TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
                for _, a in ipairs(d.adorns) do
                    local ok, tw = pcall(function()  return DLV.tween:Create(a.inst, info, { Transparency = math.min(1, a.base + 0.5) }) end)
                    if ok and tw then tw:Play(); table.insert(d.tweens, tw) end
                end
                for _, f in ipairs(d.faces) do
                    if f.stroke then
                        local ok, tw = pcall(function()  return DLV.tween:Create(f.stroke, info, { Transparency = 0.6 }) end)
                        if ok and tw then tw:Play(); table.insert(d.tweens, tw) end
                    end
                end
            end
            if S.DELIVERY_SPIN ~= false then
                local sinfo = TweenInfo.new(3.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false)
                for _, f in ipairs(d.faces) do
                    local ok, tw = pcall(function()  return DLV.tween:Create(f.gr, sinfo, { Rotation = rot + 360 }) end)
                    if ok and tw then tw:Play(); table.insert(d.tweens, tw) end
                end
            end
            if S.DELIVERY_LABEL ~= false then
                DLV.label(d, col, hy)
            end
        end

        function DLV.sig() 
            return table.concat({
                tostring(S.DELIVERY_STYLE), tostring(S.DELIVERY_THICK), tostring(S.DELIVERY_FILL),
                tostring(S.DELIVERY_FILL_A), tostring(S.DELIVERY_FILL_ROT), tostring(S.DELIVERY_SPIN),
                tostring(S.DELIVERY_GLOW), tostring(S.DELIVERY_PULSE), tostring(S.DELIVERY_LABEL),
                string.format("%.2f", tonumber(S.DELIVERY_SIZE) or 1),
            }, "|")
        end

        local function _refreshDeliveryESP() 
            if not S.DELIVERY_ESP then _clearDeliveryESP(); return end
            local holder = DLV.getHolder()
            if not holder then return end
            local col = _deliveryColour()
            local mult = math.max(tonumber(S.DELIVERY_SIZE) or 1, 0.1)
            local sig = DLV.sig()
            local lp = Players.LocalPlayer
            local myHrp = lp and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
            local cur = {}
            for _, part in ipairs(_myDeliveryParts()) do
                cur[part] = true
                local d = deliveryEspData[part]
                if not d then
                    d = { tweens = {}, adorns = {}, faces = {} }
                    deliveryEspData[part] = d
                end
                if not d.box or not d.box.Parent then
                    DLV.drop(d)
                    d.box = DLV.part(holder, "_DeliveryAdornee")
                end
                d.box.Size = part.Size * mult
                d.box.CFrame = part.CFrame
                d.source=part
                if d.label then
                    d.label.Adornee=part
                    d.label.StudsOffsetWorldSpace=Vector3.new(0,part.Size.Y/2+2.5,0)
                end
                if d.sig ~= sig then
                    DLV.dropVisuals(d)
                    DLV.build(d, col)
                    d.sig = sig
                end
                if d.pad then
                    d.pad.CFrame = d.box.CFrame * CFrame.new(0, -d.box.Size.Y / 2 + 0.1, 0)
                end
                for _, a in ipairs(d.adorns) do
                    pcall(function() 
                        a.inst.Color3 = col
                        if a.kind == "sel" then a.inst.SurfaceColor3 = col end
                    end)
                end
                if #d.faces > 0 or d.bar then
                    local seq = DLV.ramp(col)
                    for _, f in ipairs(d.faces) do
                        f.gr.Color = seq
                        if f.stroke then f.stroke.Color = col end
                    end
                    if d.bar then d.bar.Color = seq end
                end
                if d.title then
                    d.title.TextColor3 = col
                    local fam = tsvDeliveryTheme and tsvDeliveryTheme.fontFamily
                    if d.fontFam ~= fam then
                        d.fontFam = fam
                        d.title.FontFace = _deliveryFont(Enum.FontWeight.Heavy)
                        if d.sub then d.sub.FontFace = _deliveryFont(Enum.FontWeight.Bold) end
                    end
                end
                if d.sub and myHrp then
                    d.sub.Text = string.format("%dm", math.floor((myHrp.Position - d.box.Position).Magnitude + 0.5))
                end
            end
            for p, d in pairs(deliveryEspData) do
                if (not cur[p]) or (not p.Parent) then
                    DLV.drop(d)
                    deliveryEspData[p] = nil
                end
            end
        end

        function S.startDeliveryESP() 
            S.DELIVERY_ESP = true
            if deliveryEspConn then return end
            local last = 0
            deliveryEspConn = RunService.Heartbeat:Connect((function() 
                if not S.DELIVERY_ESP then return end
                local now = tick()
                if now - last < 0.25 then return end
                last = now
                pcall(_refreshDeliveryESP)
            end))
        end
        function S.stopDeliveryESP() 
            S.DELIVERY_ESP = false
            if deliveryEspConn then deliveryEspConn:Disconnect(); deliveryEspConn = nil end
            _clearDeliveryESP()
        end

    end
;(function() 
	local statsService = game:GetService("Stats")
	local ghostModel, ghostCFrame, ghostConn, charConn
	local ghostEnabled, ghostGeneration = false, 0
	local SMOOTHNESS = 0.15
	local TINY_BACKWARD_OFFSET = 0.3
	local function destroyGhost() 
		if ghostModel then pcall(function()  ghostModel:Destroy() end) end
		ghostModel = nil
	end

	local function createGhost(character) 
		destroyGhost()
		ghostModel = Instance.new("Model")
		ghostModel.Name = "ServerGhost"
		for _, child in ipairs(character:GetChildren()) do
			if child:IsA("BasePart") and child.Name ~= "HumanoidRootPart" and child.Transparency < 1 then
				local okClone, part = pcall(function()  return child:Clone() end)
				if okClone and part then
					part.CanCollide = false
					part.Anchored = true
					part.Material = Enum.Material.ForceField
					part.Color = Color3.fromRGB(255, 255, 255)
					part.Transparency = 0.5
					for _, subChild in ipairs(part:GetChildren()) do
						if not subChild:IsA("SpecialMesh") then
							subChild:Destroy()
						end
					end
					part.Parent = ghostModel
				end
			end
		end
		ghostModel.Parent = workspace
	end

	local function updateGhost() 
		local character = localPlayer2.Character
		local hrp = character and character:FindFirstChild("HumanoidRootPart")
		if not hrp or not ghostModel then return end
		local ping = 0
		pcall(function() 
			ping = statsService.Network.ServerStatsItem["Data Ping"]:GetValue() / 1000
		end)
		local velocity = hrp.AssemblyLinearVelocity
		local isMoving = Vector3.new(velocity.X, 0, velocity.Z).Magnitude > 0.5
		local currentOffset = isMoving and TINY_BACKWARD_OFFSET or 0
		local currentPing = isMoving and ping or 0
		local targetCFrame = (hrp.CFrame - (velocity * currentPing)) * CFrame.new(0, 0, currentOffset)
		if not ghostCFrame then
			ghostCFrame = targetCFrame
		else
			ghostCFrame = ghostCFrame:Lerp(targetCFrame, SMOOTHNESS)
		end
		for _, part in ipairs(ghostModel:GetChildren()) do
			if part:IsA("BasePart") then
				local localPart = character:FindFirstChild(part.Name)
				if localPart then
					local offset = hrp.CFrame:ToObjectSpace(localPart.CFrame)
					part.CFrame = ghostCFrame * offset
				end
			end
		end
	end

	setServerPosition = function(enabled) 
		enabled = enabled == true
		ghostEnabled = enabled
        ghostGeneration += 1
        local generation = ghostGeneration
		if ghostConn then ghostConn:Disconnect(); ghostConn = nil end
		if charConn then charConn:Disconnect(); charConn = nil end
		destroyGhost()
		ghostCFrame = nil
		if not enabled then return end
		if localPlayer2.Character then createGhost(localPlayer2.Character) end
		charConn = localPlayer2.CharacterAdded:Connect(function(char) 
			task.wait(0.5)
			ghostCFrame = nil
			if ghostEnabled and generation == ghostGeneration and localPlayer2.Character == char then createGhost(char) end
		end)
		local ghostUpdateTime = 0
		ghostConn = RunService.RenderStepped:Connect(function(dt) 
			ghostUpdateTime += dt
			if ghostUpdateTime < 1/30 then return end
			ghostUpdateTime = 0
			if ghostModel and localPlayer2.Character then updateGhost() end
		end)
	end
end)()
local infiniteJumpEnabled = false
local jumpRequestConnection = nil
local infiniteJumpHeartbeatConnection = nil
setInfiniteJumpEnabled = function(enabled) 
	infiniteJumpEnabled = enabled == true
	if infiniteJumpEnabled then
		if not jumpRequestConnection then
			jumpRequestConnection = userInputService.JumpRequest:Connect(function() 
				if not infiniteJumpEnabled or testing or resetBusy then return end
				local character = localPlayer2.Character
				local rootPart = character and character:FindFirstChild("HumanoidRootPart")
				if rootPart then
					rootPart.Velocity = Vector3.new(rootPart.Velocity.X, 55, rootPart.Velocity.Z)
				end
			end)
			table.insert(__infConns, jumpRequestConnection)
		end
		if not infiniteJumpHeartbeatConnection then
			infiniteJumpHeartbeatConnection = runService3.Heartbeat:Connect(function() 
				if not infiniteJumpEnabled or testing or resetBusy then return end
				local character = localPlayer2.Character
				local rootPart = character and character:FindFirstChild("HumanoidRootPart")
				local humanoid = character and character:FindFirstChildOfClass("Humanoid")
				if not rootPart then return end
				local jumpHeld = userInputService:IsKeyDown(Enum.KeyCode.Space) or (humanoid and humanoid.Jump == true)
				if jumpHeld and rootPart.Velocity.Y < 30 then
					rootPart.Velocity = Vector3.new(rootPart.Velocity.X, 55, rootPart.Velocity.Z)
				end
				if rootPart.Velocity.Y < -120 then
					rootPart.Velocity = Vector3.new(rootPart.Velocity.X, -120, rootPart.Velocity.Z)
				end
			end)
			table.insert(__infConns, infiniteJumpHeartbeatConnection)
		end
	else
		for _, connection in ipairs(__infConns) do pcall(function()  connection:Disconnect() end) end
		table.clear(__infConns)
		jumpRequestConnection = nil
		infiniteJumpHeartbeatConnection = nil
	end
end
;(function() 
	local lp = localPlayer2
	local r4_15 = "a1b2c3d4"
	local arOn = false
	local arGen = 0
	local arConns = {}

	local s178 = {
		ragWindow = 0,
		ragDeep = false,
		ragDeepT = 0,
		ragUntil = 0,
		ragdollArmed = false,
		cleaned = false,
		rigBase = setmetatable({}, {__mode="k"}),
		rigBaseChar = nil,
		rigBaseN = 0,
		acList = {},
		acBase = setmetatable({}, {__mode="k"}),
		charConns = {},
		ragdollGuardChar = nil,
		ragdollGuardHum = nil,
		rigSnapshotDirty = false,
		resetting = false,
		vfDirty = false,
		ragCutOn = false,
	}

	local function _bex(char) 
		if not char or char ~= lp.Character then return end
		if s178.rigBaseChar == char and not s178.rigSnapshotDirty and (s178.rigBaseN or 0) >= 10 then
			return
		end
		if s178.rigBaseChar ~= char then
			s178.acBase = setmetatable({}, {__mode="k"})
		end
		local base = setmetatable({}, {__mode="k"})
		local n = 0
		local list = {}
		for _, d in ipairs(char:GetDescendants()) do
			local cls = d.ClassName
			if cls == "BallSocketConstraint" or cls == "HingeConstraint" then
				base[d] = true
				n += 1
			elseif cls == "AnimationConstraint" then
				list[#list+1] = d
			end
		end
		s178.rigBase = base
		s178.rigBaseN = n
		s178.rigBaseChar = char
		s178.acList = list
		s178.rigSnapshotDirty = false
	end

	local function _bbg() 
		local list = s178.acList
		local base = s178.acBase
		for i = 1, #list do
			local c = list[i]
			if c.Parent and c.Enabled and c.MaxTorque > 0 then
				local b = base[c]
				if not b then b = {}; base[c] = b end
				b.t = c.MaxTorque
				b.f = c.MaxForce
			end
		end
	end

	local function _bbf() 
		local list = s178.acList
		for i = 1, #list do
			local c = list[i]
			if c.Parent and (not c.Enabled or c.MaxTorque == 0) then
				return true
			end
		end
		return false
	end

	local function _bbh() 
		local list = s178.acList
		local base = s178.acBase
		for i = 1, #list do
			local c = list[i]
			if c.Parent then
				local b = base[c]
				if not c.Enabled then c.Enabled = true end
				local t = b and b.t or 3000
				if c.MaxTorque == 0 then c.MaxTorque = t end
			end
		end
	end

	local function _bdd(c) 
		if s178.rigBase[c] then return true end
		local n = c.Name
		return n:sub(-10) == "BallSocket" or n:sub(-6) == "Socket"
	end

	local function _bbJ() 
		local char = lp.Character
		if not char then return end
		for _, d in ipairs(char:GetDescendants()) do
			if d:IsA("Motor6D") and d.Name:sub(1, #r4_15) == r4_15 then
				d:Destroy()
			end
		end
	end

	local function getControls() 
		local ps = lp:FindFirstChild("PlayerScripts")
		local pm = ps and ps:FindFirstChild("PlayerModule")
		if not pm then return nil end
		local ok, mod = pcall(require, pm)
		if not ok then return nil end
		local ok2, c = pcall(function()  return mod:GetControls() end)
		return ok2 and c or nil
	end

	local function _bbp(deep) 
		if s178.resetting or testing or resetBusy then return end
		local char = lp.Character
		if not char then return end
		local hum = char:FindFirstChildOfClass("Humanoid")
		_bbh()
		for _, p in ipairs(char:GetChildren()) do
			if p.ClassName ~= "Humanoid" and p:IsA("BasePart") and p.Anchored then
				p.Anchored = false
			end
		end
		if deep then
			for _, d in ipairs(char:GetDescendants()) do
				local cls = d.ClassName
				if cls == "BallSocketConstraint" or cls == "HingeConstraint" then
					if not _bdd(d) then d:Destroy() end
				elseif cls == "Motor6D" and d.Name:sub(1, #r4_15) == r4_15 then
					d:Destroy()
				elseif d:IsA("BasePart") and d.Anchored then
					d.Anchored = false
				end
			end
		end
		if hum then
			local st = hum:GetState()
			if hum.PlatformStand or st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown or st == Enum.HumanoidStateType.PlatformStanding then
				if hum.PlatformStand then hum.PlatformStand = false end
				hum:ChangeState(Enum.HumanoidStateType.GettingUp)
				hum:ChangeState(Enum.HumanoidStateType.Running)
			end
			local cam = workspace.CurrentCamera
			if cam then
				if cam.CameraType ~= Enum.CameraType.Custom then cam.CameraType = Enum.CameraType.Custom end
				if cam.CameraSubject ~= hum then cam.CameraSubject = hum end
			end
			if lp.CameraMode == Enum.CameraMode.LockFirstPerson then
				lp.CameraMode = Enum.CameraMode.Classic
			end
			local ctrl = getControls()
			if ctrl then ctrl:Enable() end
		end
	end

	local function _bdu() 
		if not arOn then return end
		local char = lp.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local st = hum and hum:GetState()
		local endTime = lp:GetAttribute("RagdollEndTime") or 0
		if workspace:GetServerTimeNow() < endTime then
			s178.ragUntil = math.max(s178.ragUntil or 0, endTime)
		end
		if not (endTime > workspace:GetServerTimeNow() or lp:GetAttribute("Ragdoll") == true or st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll) then
			s178.ragdollArmed = true
			return
		end
		s178.ragWindow = tick() + 2
		s178.cleaned = false
		s178.ragDeep = true
		_bbp(true)
	end

	local function _bdc(hum) 
		if (s178.ragUntil or 0) - workspace:GetServerTimeNow() > 0 then return true end
		if lp:GetAttribute("Ragdoll") == true then return true end
		local st = hum:GetState()
		if st == Enum.HumanoidStateType.Physics or st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown then
			return true
		end
		return _bbf()
	end

	local function _bby(char) 
		if not char or char ~= lp.Character then return end
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hum then return end
		if s178.ragdollGuardChar == char and s178.ragdollGuardHum == hum then return end
		if s178.charConns then
			for _, c in ipairs(s178.charConns) do c:Disconnect() end
		end
		local conns = {}
		s178.charConns = conns
		s178.ragdollGuardChar = char
		s178.ragdollGuardHum = hum
		local function add(c)  conns[#conns+1] = c; return c end
		local function alive() 
			return arOn and lp.Character == char and s178.charConns == conns
		end
		local scheduled = false
		s178.ragdollArmed = true
		s178.cleaned = false
		s178.rigSnapshotDirty = true
		_bex(char)
		task.delay(1, function()  if alive() then _bex(char) end end)
		task.delay(3, function()  if alive() then _bex(char) end end)
		add(char.DescendantAdded:Connect(function(d) 
			if not alive() then return end
			local cls = d.ClassName
			if cls == "BallSocketConstraint" or cls == "HingeConstraint" or cls == "AnimationConstraint" then
				s178.rigSnapshotDirty = true
			end
			if cls == "VectorForce" then s178.vfDirty = true end
			local isForce = cls == "VectorForce"
			local isConstraint = (cls == "BallSocketConstraint" or cls == "HingeConstraint") and not _bdd(d)
			if isForce or isConstraint then
				s178.ragWindow = tick() + 2
				s178.ragDeep = true
				if not scheduled then
					scheduled = true
					task.defer(function() 
						scheduled = false
						if alive() then _bbp(true) end
					end)
				end
			end
		end))
		add(char.DescendantRemoving:Connect(function(d) 
			if not alive() then return end
			local cls = d.ClassName
			if cls == "BallSocketConstraint" or cls == "HingeConstraint" or cls == "AnimationConstraint" then
				s178.rigSnapshotDirty = true
			end
		end))
		add(hum.StateChanged:Connect(function(_, new) 
			if not alive() then return end
			if new == Enum.HumanoidStateType.Physics or new == Enum.HumanoidStateType.Ragdoll then
				_bdu()
			end
		end))
	end

	local function _bbY(name) 
		local pkg = ReplicatedStorage:FindFirstChild("Packages")
		local net = pkg and pkg:FindFirstChild("Net")
		if not net or type(getconnections) ~= "function" then return {} end
		local out = {}
		for _, r in ipairs(net:GetChildren()) do
			if r:IsA("RemoteEvent") then
				local list = getconnections(r.OnClientEvent)
				if type(list) == "table" then
					for _, c in ipairs(list) do
						local f = c.Function
						if f then
							local src = debug.info(f, "s")
							if type(src) == "string" and src:find(name, 1, true) then
								out[#out+1] = c
							end
						end
					end
				end
			end
		end
		return out
	end

	local disabledConnections = {}
	local originalImpulse, combatController
	local function _bdK(state)
		s178.ragCutOn = state == true
		if state then
			for _, c in ipairs(_bbY("RagdollController")) do
				if not disabledConnections[c] then
					local ok, enabled = pcall(function() return c.Enabled end)
					if not ok or enabled ~= false then
						local changed = pcall(function() c:Disable() end)
						if changed then disabledConnections[c] = true end
					end
				end
			end
		else
			for c in pairs(disabledConnections) do pcall(function() c:Enable() end) end
			table.clear(disabledConnections)
		end
	end
	local function _bbl()
		if combatController and originalImpulse then combatController.ApplyImpulse = originalImpulse end
		combatController, originalImpulse = nil, nil
	end
	local function _bbk()
		if combatController then return end
		local controllers = ReplicatedStorage:FindFirstChild("Controllers")
		local module = controllers and controllers:FindFirstChild("CombatController")
		if not module then return end
		local ok, cc = pcall(require, module)
		if not ok or type(cc) ~= "table" or type(cc.ApplyImpulse) ~= "function" then return end
		originalImpulse, combatController = cc.ApplyImpulse, cc
		cc.ApplyImpulse = function() end
	end

	local function heartbeatStep() 
		if not arOn then return end
		if not lp.Character then return end
		if s178.resetting or testing or resetBusy then return end
		local char = lp.Character
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not (hum and char:FindFirstChild("HumanoidRootPart")) then return end
		local now = tick()
		if _bdc(hum) then
			s178.ragWindow = now + 1
		end
		if s178.ragWindow and now < s178.ragWindow + 0.7 then
			local deep = s178.ragDeep == true or (now - (s178.ragDeepT or 0) > 0.5)
			if deep then
				s178.ragDeep = false
				s178.ragDeepT = now
			end
			_bbp(deep)
		else
			_bbg()
			if not s178.cleaned then
				s178.cleaned = true
				_bbJ()
				_bex(char)
			end
		end
	end

	local function onChar(char) 
		if not arOn then return end
		if s178.charConns then
			for _, c in ipairs(s178.charConns) do c:Disconnect() end
			s178.charConns = {}
		end
		s178.resetting = false
		s178.ragDeep = false
		s178.ragWindow = 0
		s178.cleaned = false
		task.wait(0.1)
		if lp.Character ~= char or not arOn then return end
		_bex(char)
		_bby(char)
	end

	setAntiRagdollEnabled = function(enabled) 
		enabled = enabled == true
		if enabled == arOn then return end
		arOn = enabled
		arGen += 1
		local gen = arGen
		if not enabled then
			for _, c in ipairs(arConns) do pcall(function()  c:Disconnect() end) end
			table.clear(arConns)
			if s178.charConns then
				for _, c in ipairs(s178.charConns) do pcall(function()  c:Disconnect() end) end
			end
			s178.charConns = {}
			s178.ragdollGuardChar = nil
			s178.ragdollGuardHum = nil
			s178.ragWindow = 0
			s178.ragDeep = false
			s178.resetting = false
			pcall(_bdK, false)
			pcall(_bbl)
			return
		end

		s178.cleaned = false
		s178.rigSnapshotDirty = true
		table.insert(arConns, RunService.Heartbeat:Connect(heartbeatStep))
		table.insert(arConns, lp:GetAttributeChangedSignal("RagdollEndTime"):Connect(_bdu))
		table.insert(arConns, lp:GetAttributeChangedSignal("Ragdoll"):Connect(_bdu))
		table.insert(arConns, lp.CharacterAdded:Connect(onChar))
		if lp.Character then
			task.spawn(function() 
				task.wait(0.2)
				if arOn and gen == arGen and lp.Character then onChar(lp.Character) end
			end)
		end
		task.spawn(function() 
			while arOn and gen == arGen do
				pcall(_bdK, true)
				pcall(_bbk)
				task.wait(2)
			end
		end)
		task.spawn(function() 
			while arOn and gen == arGen do
				task.wait(0.1)
				if not (arOn and gen == arGen) then break end
				if testing or resetBusy then continue end
				local endTime = lp:GetAttribute("RagdollEndTime") or 0
				if workspace:GetServerTimeNow() < endTime then
					s178.ragUntil = math.max(s178.ragUntil or 0, endTime)
					lp:SetAttribute("RagdollEndTime", 0)
					s178.ragWindow = tick() + 2
				end
				local w = s178.ragWindow
				if w and tick() < w then
					_bbp(false)
				end
			end
		end)
	end
end)()

local function buildAvatarController()

if not game:IsLoaded() then game.Loaded:Wait() end

local Players    = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS        = game:GetService("UserInputService")
local HS         = game:GetService("HttpService")
local LP         = Players.LocalPlayer

local TAG = "OrbitOutfit_"
local V3, CF = Vector3.new, CFrame.new
local connections = {}
local function track(connection)
    connections[#connections + 1] = connection
    return connection
end
local state = {outfit = 1, anim = "Off"}

local assetCache = {}

local function NYX_cloneList(list)
local out = {}
for _, o in ipairs(list) do
local ok, c = pcall(function() return o:Clone() end)
if ok and c then out[#out + 1] = c end
end
if #out == 0 then return nil end
return out
end

local function NYX_loadObjects(id)
if assetCache[id] then
local c = NYX_cloneList(assetCache[id])
if c then return c end
end
for attempt = 1, 4 do
local ok, res = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(id)) end)
if ok and typeof(res) == "table" and #res > 0 then
assetCache[id] = res
return NYX_cloneList(res) or res
end
ok, res = pcall(function() return game:GetService("InsertService"):LoadAsset(id) end)
if ok and res then
assetCache[id] = { res }
return NYX_cloneList({ res }) or { res }
end
task.wait(0.35 * attempt)
end
return nil
end

local function NYX_waitReady(char, timeout)
local t0 = tick()
timeout = timeout or 10
while tick() - t0 < timeout do
local ready = char.Parent
and char:FindFirstChildOfClass("Humanoid")
and char:FindFirstChild("Head")
and char:FindFirstChild("HumanoidRootPart")
and (char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"))
local okA, loaded = pcall(function() return LP:HasAppearanceLoaded() end)
if ready and ((not okA) or loaded) then return true end
task.wait(0.1)
end
return false
end

local function NYX_collectParts(objs)
local out = {}
for _, o in ipairs(objs) do
if o:IsA("BasePart") then out[#out + 1] = o end
for _, d in ipairs(o:GetDescendants()) do
if d:IsA("BasePart") then out[#out + 1] = d end
end
end
return out
end

local function NYX_destroyAll(objs)
for _, o in ipairs(objs) do pcall(function() o:Destroy() end) end
end

local snap = nil
local removedAccessories = {}
local followItems = {}
local needReapply = false
local NYX_requestOutfit

local function NYX_buildWeld(it, target)
if it.weld then pcall(function() it.weld:Destroy() end) end
local H = it.H
H.Anchored = false
H.CFrame = target.CFrame * it.c0 * it.c1:Inverse()
local w = Instance.new("Weld")
w.Name = TAG .. "weld"
w.Part0, w.Part1, w.C0, w.C1 = target, H, it.c0, it.c1
w.Parent = H
it.weld = w
end

local function NYX_addFollow(char, H, targetName, c0, c1)
local target = char:FindFirstChild(targetName)
if not target then
pcall(function() H:Destroy() end)
return false
end
H.CanCollide = false
H.Massless = true
H.Anchored = false
H.Parent = char
local it = { H = H, targetName = targetName, c0 = c0 or CF(), c1 = c1 or CF(), bad = 0, mode = "weld" }
NYX_buildWeld(it, target)
followItems[#followItems + 1] = it
return true
end

track(RunService.RenderStepped:Connect(function()
local char = LP.Character
if not char or #followItems == 0 then return end
for i = #followItems, 1, -1 do
local it = followItems[i]
local H = it.H
local alive = true
if H.Parent ~= char then
alive = pcall(function() H.Parent = char end)
end
if not alive then
table.remove(followItems, i)
needReapply = true
else
local target = char:FindFirstChild(it.targetName)
if target then
local want = target.CFrame * it.c0 * it.c1:Inverse()
if it.mode == "weld" then
local w = it.weld
if (not w) or w.Parent ~= H or w.Part0 ~= target or w.Part1 ~= H then
NYX_buildWeld(it, target)
elseif (H.Position - want.Position).Magnitude > 1.5 then
it.bad = it.bad + 1
if it.bad > 15 then
it.mode = "anchor"
pcall(function() w:Destroy() end)
H.Anchored = true
end
else
it.bad = 0
end
else
H.CFrame = want
end
end
end
end
end))

local watchdogAlive = true
task.spawn(function()
while watchdogAlive do
task.wait(1.5)
if needReapply and state.outfit ~= 1 then
needReapply = false
NYX_requestOutfit(state.outfit)
end
end
end)

local function NYX_takeSnapshot(char)
snap = { charMeshes = {} }
local shirt = char:FindFirstChildWhichIsA("Shirt")
local pants = char:FindFirstChildWhichIsA("Pants")
snap.shirt = shirt and shirt.ShirtTemplate or nil
snap.pants = pants and pants.PantsTemplate or nil

local bc = char:FindFirstChildWhichIsA("BodyColors")
if bc then
snap.colors = {
bc.HeadColor3, bc.TorsoColor3, bc.LeftArmColor3,
bc.RightArmColor3, bc.LeftLegColor3, bc.RightLegColor3,
}
end

local head = char:FindFirstChild("Head")
if head then
snap.headTransparency = head.Transparency
snap.headCollision = head.CanCollide
snap.headLocalTransparency = head.LocalTransparencyModifier
local face = head:FindFirstChild("face")
if face and face:IsA("Decal") then snap.faceTransparency = face.Transparency end
if head:IsA("MeshPart") then
snap.headMeshId, snap.headTexId = head.MeshId, head.TextureID
end
local sm = head:FindFirstChildWhichIsA("SpecialMesh")
if sm then
snap.sm = { MeshId = sm.MeshId, TextureId = sm.TextureId, MeshType = sm.MeshType, Scale = sm.Scale }
end
end
for _, d in ipairs(char:GetChildren()) do
if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then
snap.charMeshes[#snap.charMeshes + 1] = d:Clone()
end
end
removedAccessories = {}
end

local function NYX_hide(part)
if part and part:IsA("BasePart") then
if part:GetAttribute("NYX_Hid") == nil then part:SetAttribute("NYX_Hid", part.Transparency) end
part.Transparency = 1
end
end

local function NYX_restoreDefault(char)
if not char then return end

followItems = {}
needReapply = false

for _, d in ipairs(char:GetChildren()) do
if d.Name:sub(1, #TAG) == TAG then
pcall(function() d:Destroy() end)
end
end

for _, d in ipairs(char:GetDescendants()) do
if d:IsA("BasePart") and d:GetAttribute("NYX_Hid") then
d.Transparency = d:GetAttribute("NYX_Hid")
d:SetAttribute("NYX_Hid", nil)
end
end

for _, acc in ipairs(removedAccessories) do
if acc and not acc.Parent then pcall(function() acc.Parent = char end) end
end
removedAccessories = {}

if not snap then return end

local shirt = char:FindFirstChildWhichIsA("Shirt")
if snap.shirt then
shirt = shirt or Instance.new("Shirt")
shirt.ShirtTemplate = snap.shirt
shirt.Parent = char
elseif shirt then
shirt:Destroy()
end
local pants = char:FindFirstChildWhichIsA("Pants")
if snap.pants then
pants = pants or Instance.new("Pants")
pants.PantsTemplate = snap.pants
pants.Parent = char
elseif pants then
pants:Destroy()
end

if snap.colors then
local bc = char:FindFirstChildWhichIsA("BodyColors") or Instance.new("BodyColors")
bc.HeadColor3, bc.TorsoColor3, bc.LeftArmColor3 = snap.colors[1], snap.colors[2], snap.colors[3]
bc.RightArmColor3, bc.LeftLegColor3, bc.RightLegColor3 = snap.colors[4], snap.colors[5], snap.colors[6]
bc.Parent = char
end

local head = char:FindFirstChild("Head")
if head then
head.Transparency = snap.headTransparency or 0
head.CanCollide = snap.headCollision == true
head.LocalTransparencyModifier = snap.headLocalTransparency or 0
local face = head:FindFirstChild("face")
if face and snap.faceTransparency ~= nil then face.Transparency = snap.faceTransparency end
if head:IsA("MeshPart") and snap.headMeshId then
pcall(function()
head.MeshId = snap.headMeshId
head.TextureID = snap.headTexId
end)
end
local sm = head:FindFirstChildWhichIsA("SpecialMesh")
if snap.sm then
sm = sm or Instance.new("SpecialMesh")
sm.MeshType = snap.sm.MeshType
sm.MeshId, sm.TextureId, sm.Scale = snap.sm.MeshId, snap.sm.TextureId, snap.sm.Scale
sm.Parent = head
elseif sm then
sm:Destroy()
end
end

local hasMesh = false
for _, d in ipairs(char:GetChildren()) do
if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then hasMesh = true end
end
if not hasMesh then
for _, m in ipairs(snap.charMeshes) do m:Clone().Parent = char end
end
end

local function NYX_applyHeadlessKorblox(char)
local head = char:FindFirstChild("Head")
if head then
NYX_hide(head)
head.CanCollide = false
head.LocalTransparencyModifier = 1
local face = head:FindFirstChild("face")
if face then face.Transparency = 1 end
end
for _, v in ipairs(char:GetChildren()) do
if v:IsA("Accessory") then
local w = v:FindFirstChildWhichIsA("Weld") or v:FindFirstChildWhichIsA("WeldConstraint") or v:FindFirstChildWhichIsA("Motor6D")
if w then
local p0, p1 = w.Part0, w.Part1
if (p0 and p0.Name == "Head") or (p1 and p1.Name == "Head") then
removedAccessories[#removedAccessories + 1] = v
v.Parent = nil
end
end
end
end

local targetPart = char:FindFirstChild("RightUpperLeg")
if targetPart then
for _, n in ipairs({ "RightUpperLeg", "RightLowerLeg", "RightFoot" }) do
NYX_hide(char:FindFirstChild(n))
end
local objects = NYX_loadObjects(139607718)
if objects then
local mesh = NYX_collectParts(objects)[1]
if mesh then
local leg = mesh:Clone()
leg.Name = TAG .. "korblox"
NYX_addFollow(char, leg, "RightUpperLeg", CF(), CF())
end
NYX_destroyAll(objects)
end
end
end

local OUTFITS = {
    [1] = {default = true},
    [3] = {
        accessory = 1744060292,
        offset = V3(0, 1.3, -0.2),
        shirt = "http://www.roblox.com/asset/?id=9683332638",
        pants = "http://www.roblox.com/asset/?id=93182020184041",
        headMesh = "http://www.roblox.com/asset/?id=134079402",
        headTexture = "http://www.roblox.com/asset/?id=133940918",
        headless = true,
    },
}

local function NYX_applyStandardOutfit(char, cfg)
local head = char:FindFirstChild("Head")
if not head then return end

for _, d in ipairs(char:GetChildren()) do
if d:IsA("CharacterMesh") and d.BodyPart == Enum.BodyPart.Head then
pcall(function() d:Destroy() end)
end
end

local done = false
if head:IsA("MeshPart") then
done = pcall(function()
head.MeshId = cfg.headMesh
if cfg.headTexture then head.TextureID = cfg.headTexture end
end)
end
if not done then
local sm = head:FindFirstChildWhichIsA("SpecialMesh") or Instance.new("SpecialMesh")
sm.Parent = head
sm.MeshType = Enum.MeshType.FileMesh
sm.MeshId = cfg.headMesh
sm.TextureId = cfg.headTexture or ""
end

if cfg.shirt then
local s = char:FindFirstChildWhichIsA("Shirt") or Instance.new("Shirt")
s.ShirtTemplate = cfg.shirt
s.Parent = char
end
if cfg.pants then
local p = char:FindFirstChildWhichIsA("Pants") or Instance.new("Pants")
p.PantsTemplate = cfg.pants
p.Parent = char
end

if cfg.accessory then
local objs = NYX_loadObjects(cfg.accessory)
if objs then
local handle
for _, o in ipairs(objs) do
if o:IsA("BasePart") then handle = o; break end
local f = o:FindFirstChildWhichIsA("BasePart", true)
if f then handle = f; break end
end
if handle then
local h = handle:Clone()
if state.outfit == 1 or LP.Character ~= char then h:Destroy(); NYX_destroyAll(objs); return end
h.Name = TAG .. "accessory"
NYX_addFollow(char, h, "Head", CF(cfg.offset), CF())
end
NYX_destroyAll(objs)
end
end

if cfg.headless then NYX_applyHeadlessKorblox(char) end
end

local function NYX_applyOutfit(index)
local cfg = OUTFITS[index]
local char = LP.Character
if not (cfg and char) then return end
NYX_waitReady(char, 10)
if LP.Character ~= char or state.outfit ~= index then return end
if not snap then NYX_takeSnapshot(char) end
task.wait(0.2)
if LP.Character ~= char or state.outfit ~= index then return end

NYX_restoreDefault(char)
if cfg.default then return end
NYX_applyStandardOutfit(char, cfg)
end

local busy, pending = false, nil
function NYX_requestOutfit(index)
state.outfit = index
if busy then pending = index; return end
busy = true
task.spawn(function()
local target = index
while target do
pending = nil
local ok, err = pcall(NYX_applyOutfit, target)
if not ok then warn("[OrbitHub] " .. tostring(err)) end
target = pending
end
busy = false
end)
end

local ANIM_PACKS = {
["Zombie"]    = { idle1="rbxassetid://616158929", idle2="rbxassetid://616160636", walk="rbxassetid://616168032", run="rbxassetid://616163682", jump="rbxassetid://616161997", fall="rbxassetid://616157476", climb="rbxassetid://616156119", swim="rbxassetid://616165109", swimidle="rbxassetid://616166655" },
}

local ANIM_KEYS = {
idle1    = { "idle", "Animation1" },
idle2    = { "idle", "Animation2" },
walk     = { "walk", "WalkAnim" },
run      = { "run", "RunAnim" },
jump     = { "jump", "JumpAnim" },
fall     = { "fall", "FallAnim" },
climb    = { "climb", "ClimbAnim" },
swim     = { "swim", "Swim" },
swimidle = { "swimidle", "SwimIdle" },
}

local function NYX_animObj(animate, key)
local info = ANIM_KEYS[key]
local folder = animate:FindFirstChild(info[1])
return folder and folder:FindFirstChild(info[2])
end

local function NYX_readAnims(animate)
local ids = {}
for key in pairs(ANIM_KEYS) do
local o = NYX_animObj(animate, key)
ids[key] = o and o.AnimationId or nil
end
return ids
end

local function NYX_writeAnims(animate, ids)
local changed = false
for key in pairs(ANIM_KEYS) do
local o = NYX_animObj(animate, key)
local id = ids[key]
if o and id and o.AnimationId ~= id then
o.AnimationId = id
changed = true
end
end
return changed
end

local origAnims = nil
local animChar  = nil

local function NYX_refreshAnim(char)
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not hum then return end
for _, t in ipairs(hum:GetPlayingAnimationTracks()) do t:Stop(0) end
pcall(function() hum:ChangeState(Enum.HumanoidStateType.Running) end)
end

local function NYX_setAnim(name)
state.anim = name
local char = LP.Character
local animate = char and char:FindFirstChild("Animate")
if animate and animChar == char then
if name == "Off" then
if origAnims then NYX_writeAnims(animate, origAnims) end
else
NYX_writeAnims(animate, ANIM_PACKS[name])
end
NYX_refreshAnim(char)
end
end

track(RunService.Heartbeat:Connect(function()
if state.anim == "Off" then return end
local char = LP.Character
if not char or char ~= animChar then return end
local animate = char:FindFirstChild("Animate")
local pack = ANIM_PACKS[state.anim]
if animate and pack then NYX_writeAnims(animate, pack) end
end))

local setupToken = 0
local function NYX_setupCharacter(char)
setupToken = setupToken + 1
local my = setupToken
animChar, origAnims, snap, removedAccessories = nil, nil, nil, {}
followItems = {}
needReapply = false

local animate = char:WaitForChild("Animate", 15)
NYX_waitReady(char, 12)
task.wait(0.3)
if not watchdogAlive or my ~= setupToken or LP.Character ~= char then return end

NYX_takeSnapshot(char)

if animate then
origAnims = NYX_readAnims(animate)
animChar = char
if state.anim ~= "Off" and ANIM_PACKS[state.anim] then
NYX_writeAnims(animate, ANIM_PACKS[state.anim])
NYX_refreshAnim(char)
end
end

if state.outfit ~= 1 then NYX_requestOutfit(state.outfit) end
end

track(LP.CharacterAdded:Connect(function(char) task.spawn(NYX_setupCharacter, char) end))
if LP.Character then task.spawn(NYX_setupCharacter, LP.Character) end


local Avatar = {}
local enforce = false


local function outfitIntact(char, cfg)
if not char:FindFirstChild(TAG .. "accessory") then return false end
local shirt = char:FindFirstChildWhichIsA("Shirt")
if cfg.shirt and not (shirt and shirt.ShirtTemplate == cfg.shirt) then return false end
local pants = char:FindFirstChildWhichIsA("Pants")
if cfg.pants and not (pants and pants.PantsTemplate == cfg.pants) then return false end
return true
end

task.spawn(function()
local lastTry = 0
while watchdogAlive do
task.wait(0.5)
if not enforce or busy then continue end
local env = getgenv and getgenv() or _G
if env.NyxarisResetting then continue end
local char = LP.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not (hum and hum.Health > 0 and char:FindFirstChild("Head") and char:FindFirstChild("HumanoidRootPart")) then continue end
local cfg = OUTFITS[3]
if cfg and not outfitIntact(char, cfg) and os.clock() - lastTry > 2 then
lastTry = os.clock()
NYX_requestOutfit(3)
end
end
end)



function Avatar.set(on)
on = on == true
if enforce == on then return end
enforce = on
if on then
NYX_setAnim("Zombie")
NYX_requestOutfit(3)
else
NYX_setAnim("Off")
NYX_requestOutfit(1)
end
end

function Avatar.destroy()
setupToken = setupToken + 1
watchdogAlive = false
for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
pcall(Avatar.set, false)
end

return Avatar

end

local manualCarpet=(function()
    local enabled=false
    local session
    local semiOwner=false
    local flightPriority={"Flying Carpet","Cupid's Wings","Witch's Broom","Santa's Sleigh","Waverider"}
    local function preferredFlightTool(char) 
        local backpack=player:FindFirstChildOfClass("Backpack")
        for _,name in ipairs(flightPriority) do
            for _,container in ipairs({char,backpack}) do
                if container then
                    for _,object in ipairs(container:GetChildren()) do
                        if object:IsA("Tool") and object.Name:lower():gsub("[%s'_%-]","")==name:lower():gsub("[%s'_%-]","") then return object end
                    end
                end
            end
        end
    end
    local function clearDrive() 
        if not session then return end
        for _,key in ipairs({"velocity","attachment"}) do
            local object=session[key]
            if object then object:Destroy();session[key]=nil end
        end
    end
    local function release(owner) 
        if not session or (owner and session.owner~=owner) then return end
        local old=session
        clearDrive()
        session=nil
        local manual=old.owner=="manual"
         
        for object,parent in pairs(old.movers) do
            if not old.previousActuators[object] then
                pcall(function() object:Destroy() end)
            elseif parent.Parent then
                pcall(function() object.Parent=parent end)
            else
                pcall(function() object:Destroy() end)
            end
        end
        for script,disabled in pairs(old.scripts) do
            if script.Parent then pcall(function() script.Disabled=disabled end) end
        end
        if old.tool and old.tool.Parent then
            pcall(function() old.tool:Deactivate() end)
            if manual and old.tool.Parent==old.char and player.Character==old.char then
                pcall(function() old.humanoid:UnequipTools() end)
            end
        end
        if manual then
            for part,collidable in pairs(old.collisions or {}) do
                if part.Parent then pcall(function() part.CanCollide=collidable end) end
            end
        end
        if old.humanoid.Parent then
            old.humanoid.AutoRotate=old.autoRotate
            old.humanoid.WalkSpeed=old.walkSpeed
            if manual then
                old.humanoid.PlatformStand=old.platformStand
                old.humanoid.Sit=false
            end
        end
        if old.root.Parent then
            local v=old.root.AssemblyLinearVelocity
            old.root.AssemblyLinearVelocity=Vector3.new(0,math.clamp(v.Y,-35,0),0)
            old.root.AssemblyAngularVelocity=Vector3.zero
        end
        if manual and old.humanoid.Parent and old.humanoid.Health>0 then
            pcall(function() old.humanoid:ChangeState(Enum.HumanoidStateType.GettingUp) end)
        end
    end

    local function mounted(op) 
        local tool, char, hum = op.tool, op.char, op.humanoid
        if not tool or tool.Parent~=char or not hum or hum.Health<=0 then return false end
        if hum.Sit or hum.SeatPart or hum:GetState()==Enum.HumanoidStateType.Flying then return true end
        local function mountMarker(obj) 
            local n=obj.Name:lower()
            if obj:IsA("Seat") or obj:IsA("VehicleSeat") then
                return obj.Occupant==hum
            end
            if obj:IsA("Weld") or obj:IsA("WeldConstraint") or obj:IsA("Motor6D") then
                return n:find("carpet",1,true)~=nil or n:find("ride",1,true)~=nil
                    or n:find("mount",1,true)~=nil or n:find("wing",1,true)~=nil
                    or n:find("broom",1,true)~=nil or n:find("sleigh",1,true)~=nil or n:find("wave",1,true)~=nil
            end
            return false
        end
        for _,container in ipairs({tool,char}) do
            for _,obj in ipairs(container:GetDescendants()) do
                if mountMarker(obj) then return true end
            end
        end

        for _,obj in ipairs(char:GetDescendants()) do
            local existingFlight = hum.PlatformStand and obj.Name ~= "SpeedLV" and obj.Name ~= "CarpetWalkVelocity"
            if not (obj==op.velocity or obj==op.attachment) and (not op.previousActuators[obj] or existingFlight) and
                (obj:IsA("BodyVelocity") or obj:IsA("BodyPosition")
                or obj:IsA("BodyGyro") or obj:IsA("BodyForce")
                or obj:IsA("LinearVelocity") or obj:IsA("AlignPosition")) then
                return true
            end
        end
        return false
    end
    local function requestMount(op)
        if session ~= op or (resetBusy or testing) or player.Character ~= op.char or op.humanoid.Health <= 0 then return end
        local now = os.clock()
        if op.tool.Parent ~= op.char then
            if now-(op.equipAttemptAt or -math.huge) < 0.15 then return end
            op.equipAttemptAt = now
            pcall(function() op.humanoid:EquipTool(op.tool) end)
            if op.tool.Parent == op.char then op.equippedAt = now end
            return
        end
        if not op.equippedAt then op.equippedAt = now; return end
        if now-op.equippedAt < 1/120 or op.tool.Enabled == false then return end
        if now-(op.activatedAt or -math.huge) < 0.45 then return end
        op.activatedAt = now
        local ok = pcall(function() op.tool:Activate() end)
        op.activationSent = ok
    end
    local function acquire(owner) 
        local char=player.Character
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        local root=char and char:FindFirstChild("HumanoidRootPart")
        if not hum or not root or hum.Health<=0 then release(owner);return nil end
        local tool=preferredFlightTool(char)
        if session and (session.owner~=owner or session.root~=root or session.tool~=tool or not session.tool.Parent) then release() end
        if session then
            local op=session
            if op.tool.Parent~=char then

                op.ready=false
                op.mountPending=false
                op.activationSent=false
                op.equippedAt=nil
                clearDrive()
                for script,disabled in pairs(op.scripts) do
                    if script.Parent then pcall(function()  script.Disabled=disabled end) end
                end
                requestMount(op)
                return nil
            end
            if op.mountPending then
                if mounted(op) then op.mountPending = false
                elseif os.clock()-op.activatedAt > 1.2 then requestMount(op) end
                return op
            end
            if not op.ready then
                if mounted(op) then
                    op.ready=true
                    for _,object in ipairs(op.tool:GetDescendants()) do
                        if object:IsA("LocalScript") then
                            op.scripts[object]=object.Disabled
                            object.Disabled=true
                        end
                    end
                    return op
                end
                requestMount(op)
                if owner=="manual" and op.activationSent then
                    op.ready = true
                    op.mountPending = true
                    return op
                end
                return nil
            end
            return op
        end
        if not tool then return nil end
        local previousActuators={}
        for _,obj in ipairs(char:GetDescendants()) do
            if obj:IsA("BodyMover") or obj:IsA("LinearVelocity") or obj:IsA("AlignPosition")
                or obj:IsA("AngularVelocity") or obj:IsA("AlignOrientation") then
                previousActuators[obj]=true
            end
        end
        local collisions={}
        for _,part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then collisions[part]=part.CanCollide end
        end
        session={owner=owner,char=char,humanoid=hum,root=root,tool=tool,
            ready=false,activatedAt=-math.huge,equippedAt=tool.Parent==char and os.clock()-1 or nil,scripts={},movers={},
            previousActuators=previousActuators,collisions=collisions,
            platformStand=hum.PlatformStand,
            autoRotate=hum.AutoRotate,walkSpeed=hum.WalkSpeed}
        if mounted(session) then
            session.ready = true
            return session
        end
        requestMount(session)

        return nil
    end
    local function drive(owner,goal,speed,dt,direction) 
        local op=acquire(owner)
        if not op then return false end
        local root,hum,tool=op.root,op.humanoid,op.tool
        if root.Anchored then clearDrive();return true end
        if not op.mountPending then
        for _,object in ipairs(tool:GetDescendants()) do
            if object:IsA("LocalScript") then
                if op.scripts[object]==nil then op.scripts[object]=object.Disabled end
                object.Disabled=true
            end
        end

        for _,object in ipairs(op.char:GetDescendants()) do
            if object~=op.velocity and (object:IsA("BodyMover") or object:IsA("LinearVelocity")
                or object:IsA("AngularVelocity") or object:IsA("AlignPosition") or object:IsA("AlignOrientation")) then
                op.movers[object]=object.Parent
                object.Parent=nil
            end
        end
        hum.Sit=false;hum.PlatformStand=false;hum.AutoRotate=true
        local animator=hum:FindFirstChildOfClass("Animator")
        if animator then
            for _,track in ipairs(animator:GetPlayingAnimationTracks()) do
                local animation=track.Animation
                local name=(track.Name.." "..(animation and animation.Name or "")):lower()
                if name:find("sit",1,true) or name:find("carpet",1,true)
                    or (animation and animation:IsDescendantOf(tool)) then track:Stop(0.1) end
            end
        end
        local state=hum:GetState()
        if state==Enum.HumanoidStateType.Seated or state==Enum.HumanoidStateType.PlatformStanding
            or state==Enum.HumanoidStateType.Physics or state==Enum.HumanoidStateType.Flying then
            hum:ChangeState(Enum.HumanoidStateType.GettingUp)
        end
        end
        if not op.velocity or op.velocity.Parent~=root then
            clearDrive()
            op.attachment=Instance.new("Attachment")
            op.attachment.Name="CarpetWalkAttachment";op.attachment.Parent=root
            op.velocity=Instance.new("LinearVelocity")
            op.velocity.Name="CarpetWalkVelocity"
            op.velocity.Attachment0=op.attachment
            op.velocity.RelativeTo=Enum.ActuatorRelativeTo.World

            op.velocity.VelocityConstraintMode=owner=="manual"
                and Enum.VelocityConstraintMode.Plane or Enum.VelocityConstraintMode.Vector
            op.velocity.ForceLimitsEnabled=false
            if owner=="manual" then
                op.velocity.PrimaryTangentAxis=Vector3.xAxis
                op.velocity.SecondaryTangentAxis=Vector3.zAxis
                op.velocity.PlaneVelocity=Vector2.zero
            else
                op.velocity.VectorVelocity=Vector3.zero
            end
            op.velocity.Parent=root
        end
        speed=math.clamp(tonumber(speed) or 175,100,250)
        local command=Vector3.zero
        if goal then
            local delta=goal-root.Position
            local remaining=delta.Magnitude
            if remaining>0.01 then
                command=delta.Unit*math.min(speed,remaining/math.max(dt or 1/60,1/240)*0.85)
            end
        elseif direction then
            command=Vector3.new(direction.X*speed,0,direction.Z*speed)
        end
        if owner=="manual" then
            if op.velocity.VelocityConstraintMode~=Enum.VelocityConstraintMode.Plane then
                op.velocity.VelocityConstraintMode=Enum.VelocityConstraintMode.Plane
                op.velocity.PrimaryTangentAxis=Vector3.xAxis
                op.velocity.SecondaryTangentAxis=Vector3.zAxis
            end
            op.velocity.PlaneVelocity=Vector2.new(command.X,command.Z)
        else
            if op.velocity.VelocityConstraintMode~=Enum.VelocityConstraintMode.Vector then
                op.velocity.VelocityConstraintMode=Enum.VelocityConstraintMode.Vector
            end
            op.velocity.VectorVelocity=command
        end
        root.AssemblyAngularVelocity=Vector3.zero
        return true
    end
    local function isCarrying(char) 
        if not char then return false end
        local ok,value=pcall(function()  return player:GetAttribute("Stealing") end)
        if ok and value~=nil and value~=false and value~="" then return true end
        for _,name in ipairs({"Stealing","Carrying","IsCarrying","Grabbed","Holding","StealHold","HasGrab"}) do
            if char:GetAttribute(name)==true or player:GetAttribute(name)==true then return true end
            local obj=char:FindFirstChild(name,true)
            if obj then
                if obj:IsA("BoolValue") and obj.Value==true then return true end
                if obj:IsA("ObjectValue") and obj.Value then return true end
                if obj:IsA("StringValue") and obj.Value~="" then return true end
            end
        end
        return false
    end

    local function set(on)
        enabled=on==true
        if not enabled then release("manual") end
    end
    local heartbeat=RunService.Heartbeat:Connect(function(dt)
        if testing then return end
        local char=player.Character
        if not enabled or resetBusy or isCarrying(char) then release("manual");return end
        local hum=char and char:FindFirstChildOfClass("Humanoid")
        if hum then drive("manual",nil,175,dt,hum.MoveDirection) else release("manual") end
    end)
    local characterAdded=player.CharacterAdded:Connect(function() release() end)
    return {set=set,pause=function() release("manual") end,destroy=function() enabled=false;heartbeat:Disconnect();characterAdded:Disconnect();release() end}
end)()

local U={alive=true}
local adminBusy=false
local adminLabel
local function adminStatus(message)
    status.Text=tostring(message)
    if adminLabel and adminLabel.Parent then adminLabel.Text=tostring(message) end
    return false
end
local potassiumExecutor=false
do
    local identify=identifyexecutor or getexecutorname
    if type(identify)=="function" then
        local ok,name=pcall(identify)
        potassiumExecutor=ok and tostring(name):lower():find("potassium",1,true)~=nil
    end
end
local function qpFireAdmin(cmdName, target,onTriggered) 
    if not target or not cmdName then return false end
    if type(getconnections) ~= "function" then
        adminStatus("Executor does not support admin GUI callbacks")
        warn("[OrbitHub Admin] getconnections unavailable in this executor")
        return false
    end

    local pg = localPlayer2:FindFirstChild("PlayerGui")
    local admin = pg and pg:FindFirstChild("AdminPanel")
    local adminUI = admin and admin:FindFirstChild("AdminPanel")
    local profiles = adminUI and adminUI:FindFirstChild("Profiles")
    local profileList = profiles and profiles:FindFirstChild("ScrollingFrame")
    local content = adminUI and adminUI:FindFirstChild("Content")
    local commandList = content and content:FindFirstChild("ScrollingFrame")
    local commandObject = commandList and commandList:FindFirstChild(cmdName)
    local profileObject = profileList and profileList:FindFirstChild(target.Name)
    if not commandObject or not profileList then
        adminStatus("Game admin GUI missing command: "..tostring(cmdName))
        warn("[OrbitHub Admin] Missing game GUI command/profile: "..tostring(cmdName).." / "..target.Name)
        return false
    end

    local function dispatch(object, kind) 
        local candidates = {object}
        if not object:IsA("GuiButton") then
            for _, child in ipairs(object:GetDescendants()) do
                if child:IsA("GuiButton") then candidates[#candidates+1] = child end
            end
        end
        for _,button in ipairs(candidates) do
            if button:IsA("GuiButton") then
                for _,signal in ipairs({button.Activated, button.MouseButton1Click}) do
                    local ok, connections = pcall(getconnections, signal)
                    if ok and type(connections) == "table" then
                        local fired = 0
                        for _,connection in ipairs(connections) do
                            local ran,err = pcall(function() 
                                if type(connection.Fire) == "function" then
                                    connection:Fire()
                                elseif type(connection.Function) == "function" then
                                    connection.Function()
                                else
                                    error("No callable executor connection")
                                end
                            end)
                            if ran then fired+=1 else warn("[OrbitHub Admin] "..kind..": "..tostring(err)) end
                        end
                        if fired > 0 then return true end
                    end
                end
            end
        end
        adminStatus("No callable game admin "..kind.." button")
        warn("[OrbitHub Admin] No callable "..kind.." connections (UI may use controller bindings)")
        return false
    end

    local wasEnabled = admin.Enabled
    admin.Enabled = true
    local commandTriggered = dispatch(commandObject, "command")
    if not commandTriggered then
        admin.Enabled = wasEnabled
        return false
    end
    local deadline=os.clock()+1
    if potassiumExecutor then task.wait(0.05) end
    profileObject=profileList:FindFirstChild(target.Name) or profileList:FindFirstChild(tostring(target.UserId))
    while not profileObject and os.clock()<deadline and U.alive do
        task.wait(potassiumExecutor and 0.05 or 0.01)
        profileObject=profileList:FindFirstChild(target.Name) or profileList:FindFirstChild(tostring(target.UserId))
    end
    if not profileObject then
        admin.Enabled=wasEnabled
        return adminStatus("Game admin profile missing for @"..target.Name)
    end
    local profileTriggered = dispatch(profileObject, "profile")
    if profileTriggered and onTriggered then
        local ok,err=pcall(onTriggered)
        if not ok then adminStatus(tostring(err));warn("[OrbitHub Actions] "..tostring(err)) end
    end
    if potassiumExecutor then task.wait(0.05) end
    if admin.Parent then admin.Enabled=wasEnabled end
    if not profileTriggered then return false end

    return true
end

local cooldowns={tiny=30,jail=60,rocket=120,ragdoll=30,balloon=30}
local lastSent={}
local function adminRemaining(command)
    local pg=player:FindFirstChildOfClass("PlayerGui")
    local g=pg and pg:FindFirstChild("AdminPanel")
    local panel=g and g:FindFirstChild("AdminPanel")
    local content=panel and panel:FindFirstChild("Content")
    local list=content and content:FindFirstChild("ScrollingFrame")
    local cmd=list and list:FindFirstChild(command)
    local timer=cmd and cmd:FindFirstChild("Timer")
    if timer and timer:IsA("GuiObject") and timer.Visible and (timer:IsA("TextLabel") or timer:IsA("TextButton")) then
        local a,b=timer.Text:match("(%d+):(%d+)")
        local remaining=a and tonumber(a)*60+tonumber(b) or tonumber(timer.Text:match("%d+"))
        if remaining and remaining>0 then return remaining end
    end
    return math.max(0,(lastSent[command] or 0)-os.clock())
end
local function sendAdmin(command,target)
    if not U.alive or not target or target.Parent~=Players then return false end
    if adminBusy then return adminStatus("Admin command busy") end
    if adminRemaining(command)>0 then return adminStatus(command.." on cooldown") end
    adminBusy=true
    task.spawn(function()
        local ok,sent=pcall(qpFireAdmin,command,target)
        adminBusy=false
        if not U.alive then return end
        if ok and sent then
            lastSent[command]=os.clock()+(cooldowns[command] or 30)
            adminStatus(command.." selection sent · "..target.DisplayName)
        else adminStatus(ok and "Command unavailable" or tostring(sent)) end
    end)
    return true
end
local function selectedOwner()
    local plot=selectedTarget and selectedTarget.plot
    if not plot or not plot.Parent then return nil end
    local name=getPlotOwner(plot)
    if not name or isLocalOwner(name) then return nil end
    local exact=Players:FindFirstChild(name)
    if exact and exact:IsA("Player") then return exact end
    local match
    for _,other in ipairs(Players:GetPlayers()) do
        if other~=player and other.DisplayName==name then
            if match then return nil end
            match=other
        end
    end
    return match
end


local cameraValues={fov=70,stretch=25}
local cameraBase,cameraObject
local cameraBound=false
local CAMERA_BIND="OrbitCompactSettingsCamera"
local function restoreFov()
    if cameraObject and cameraBase then pcall(function() cameraObject.FieldOfView=cameraBase end) end
    cameraBase=nil;cameraObject=nil
end
local function updateCamera()
    if testing or resetBusy then return end
    local camera=workspace.CurrentCamera
    if not camera or camera.CameraType==Enum.CameraType.Scriptable then return end
    if cameraObject and cameraObject~=camera then restoreFov() end
    if options.fov then
        if not cameraBase then cameraObject=camera;cameraBase=camera.FieldOfView end
        local fov=math.clamp(tonumber(cameraValues.fov) or 70,30,120)
        if camera.FieldOfView~=fov then camera.FieldOfView=fov end
    elseif cameraBase then restoreFov() end
    if options.stretch then
        local amount=math.clamp(tonumber(cameraValues.stretch) or 0,0,60)/100
        if amount>0 then camera.CFrame=camera.CFrame*CFrame.new(0,0,0,1,0,0,0,1-amount,0,0,0,1) end
    end
end
local function syncCamera()
    if options.fov or options.stretch then
        if not cameraBound then
            cameraBound=true
            RunService:BindToRenderStep(CAMERA_BIND,Enum.RenderPriority.Camera.Value+1,updateCamera)
        end
    elseif cameraBound then
        RunService:UnbindFromRenderStep(CAMERA_BIND);cameraBound=false;restoreFov()
    end
end
local mutationColors = {
	Cursed = Color3.fromRGB(200, 0, 0),
	Gold = Color3.fromRGB(255, 215, 0),
	Diamond = Color3.fromRGB(0, 255, 255),
	YinYang = Color3.fromRGB(220, 220, 220),
	Rainbow = Color3.fromRGB(255, 100, 200),
	Lava = Color3.fromRGB(255, 100, 20),
	Candy = Color3.fromRGB(255, 105, 180),
	Bloodrot = Color3.fromRGB(139, 0, 0),
	Radioactive = Color3.fromRGB(0, 255, 0),
	Divine = Color3.fromRGB(255, 255, 255),
	Galaxy = Color3.fromRGB(165, 105, 255),
}

local espFolder=create("Folder",{Name="OrbitExtraVisuals"},player:WaitForChild("PlayerGui"))
local brainTags={}
local ownerTag,ownerCharacter
local function destroyTag(tag)
    if not tag then return end
    if tag.highlight then tag.highlight:Destroy() end
    if tag.gui then tag.gui:Destroy() end
end
local function clearBrain()
    for key,tag in pairs(brainTags) do destroyTag(tag);brainTags[key]=nil end
end
local function textTag(part,model,name,color,details)
    local tag={}
    tag.highlight=create("Highlight",{Name="OrbitVisualHighlight",Adornee=model,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,FillColor=color,OutlineColor=color,FillTransparency=.8,OutlineTransparency=.15},espFolder)
    tag.gui=create("BillboardGui",{Name="OrbitVisualTag",Adornee=part,Size=UDim2.fromOffset(180,46),StudsOffset=Vector3.new(0,3.6,0),AlwaysOnTop=true,LightInfluence=0,MaxDistance=350},espFolder)
    tag.title=label(tag.gui,name,13,UDim2.fromOffset(0,0),UDim2.new(1,0,0,24),color,true,Enum.TextXAlignment.Center)
    tag.title.TextStrokeTransparency=.3
    tag.details=label(tag.gui,details or "",10,UDim2.fromOffset(0,22),UDim2.new(1,0,0,17),ink,false,Enum.TextXAlignment.Center)
    tag.details.TextStrokeTransparency=.25
    return tag
end
local function updateBrain()
    if not options.brainrot then clearBrain();return end
    local plots=workspace:FindFirstChild("Plots")
    if not plots then clearBrain();return end
    local present={}
    for _,plot in ipairs(plots:GetChildren()) do
        for _,model in ipairs(plot:GetChildren()) do
            if model:IsA("Model") and model:FindFirstChild("AnimationController") then
                local part=model:FindFirstChild("RootPart") or model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart",true)
                if part and part:IsA("BasePart") then
                    present[model]=true
                    local name=tostring(model:GetAttribute("DisplayName") or model:GetAttribute("Index") or model.Name)
                    local mutation=tostring(model:GetAttribute("Mutation") or "None")
                    local color=mutationColors[mutation] or Color3.fromRGB(205,205,210)
                    local generation=model:GetAttribute("Generation") or model:GetAttribute("Income") or model:GetAttribute("MoneyPerSecond")
                    local details=(generation and tostring(generation).." /s" or "")..(mutation~="None" and ("  "..mutation) or "")
                    local tag=brainTags[model]
                    if not tag or tag.gui.Adornee~=part then
                        destroyTag(tag);tag=textTag(part,model,name,color,details);brainTags[model]=tag
                    end
                    tag.title.Text=name;tag.title.TextColor3=color;tag.details.Text=details
                    tag.highlight.FillColor=color;tag.highlight.OutlineColor=color
                end
            end
        end
    end
    for model,tag in pairs(brainTags) do if not present[model] then destroyTag(tag);brainTags[model]=nil end end
end
local function updateOwner()
    local target=options.baseOwner and selectedOwner()
    local char=target and target.Character
    local part=char and (char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart"))
    if not part then destroyTag(ownerTag);ownerTag=nil;ownerCharacter=nil;return end
    if not ownerTag or ownerCharacter~=char then
        destroyTag(ownerTag);ownerCharacter=char
        ownerTag=textTag(part,char,target.DisplayName,Color3.fromRGB(245,245,245),"SELECTED BASE OWNER")
        ownerTag.highlight.FillTransparency=.9
    end
    local root=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
    ownerTag.details.Text=root and ("BASE OWNER  ·  "..math.floor((root.Position-part.Position).Magnitude).." studs") or "BASE OWNER"
end
local espClock=0
connect(RunService.Heartbeat,function(dt)
    if not options.brainrot and not options.baseOwner then return end
    espClock+=dt;if espClock<.65 then return end;espClock=0
    if options.brainrot then pcall(updateBrain) end
    if options.baseOwner then pcall(updateOwner) end
end)


    local settingsPage=pages[3]
    local head=label(settingsPage,"Settings",19,UDim2.fromOffset(14,3),UDim2.new(1,-100,0,27),ink,true)
    local sub=label(settingsPage,"Visuals & controls",10,UDim2.fromOffset(15,28),UDim2.new(1,-100,0,15),mutedInk,false)
    local count=label(settingsPage,"",10,UDim2.new(1,-96,0,10),UDim2.fromOffset(80,21),mutedInk,true,Enum.TextXAlignment.Right)
    local content=create("ScrollingFrame",{Name="SettingsList",Position=UDim2.fromOffset(12,48),Size=UDim2.new(1,-24,1,-52),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,ScrollingEnabled=true,Active=true,ClipsDescendants=true,ScrollBarThickness=3,VerticalScrollBarInset=Enum.ScrollBarInset.Always,ElasticBehavior=Enum.ElasticBehavior.WhenScrollable,ScrollBarImageColor3=Color3.fromRGB(125,125,131),ZIndex=111},settingsPage)
    local layout=create("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8)},content)
    create("UIPadding",{PaddingTop=UDim.new(0,2),PaddingBottom=UDim.new(0,14),PaddingLeft=UDim.new(0,1),PaddingRight=UDim.new(0,5)},content)
    local function updateCanvas()
        local h,n=0,0
        for _,child in ipairs(content:GetChildren()) do
            if child:IsA("GuiObject") and child.Visible then h+=child.Size.Y.Offset;n+=1 end
        end
        content.CanvasSize=UDim2.fromOffset(0,h+math.max(n-1,0)*8+28)
    end
    connect(layout:GetPropertyChangedSignal("AbsoluteContentSize"),updateCanvas)
    connect(UIS.WindowFocusReleased,function()
        if activeDrag and activeDrag.finish then activeDrag.finish() end
        activeDrag=nil;content.ScrollingEnabled=true
    end)
    local painters={}
    local function updateCount()
        local n=0
        for key,on in pairs(options) do if on==true and key~="ragButton" and key~="carpetButton" then n+=1 end end
        count.Text=tostring(n).." active"
    end
    local function setOption(key,on)
        options[key]=on==true
        if painters[key] then painters[key](options[key]) end
        updateCount()
    end
    local function section(name,order)
        local heading=label(content,name,11,UDim2.new(),UDim2.new(1,0,0,18),mutedInk,true)
        heading.LayoutOrder=order
        local group=create("Frame",{Name=name.."Group",LayoutOrder=order+1,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.None,BackgroundColor3=Color3.fromRGB(30,30,33),BackgroundTransparency=.18,BorderSizePixel=0,ZIndex=112},content)
        round(group,16)
        create("UIStroke",{Color=Color3.fromRGB(100,100,107),Transparency=.76,Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},group)
        create("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder},group)
        return group
    end
    local function makeRow(group,name,description,glyph,index,h)
        group.Size=UDim2.new(1,0,0,group.Size.Y.Offset+(h or 44))
        local item=create("Frame",{Name=name,LayoutOrder=index,Size=UDim2.new(1,0,0,h or 44),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=113},group)
        if index>1 then create("Frame",{Position=UDim2.fromOffset(43,0),Size=UDim2.new(1,-54,0,1),BackgroundColor3=Color3.fromRGB(78,78,83),BackgroundTransparency=.65,BorderSizePixel=0,ZIndex=114},item) end
        local tile=create("Frame",{Position=UDim2.fromOffset(9,8),Size=UDim2.fromOffset(28,28),BackgroundColor3=Color3.fromRGB(43,43,47),BorderSizePixel=0,ZIndex=114},item)
        round(tile,8)
        local iconName=({SP="server",DE="delivery",BR="eye",BO="owner",FV="monitor",["°"]="monitor",ST="stretch",["%"]="resize",IJ="jump",AR="shield",AV="avatar",AP="admin",RD="rag",CS="carpet",BC="balloon"})[glyph]
        UI.icon(tile,iconName,UDim2.fromOffset(6,6),UDim2.fromOffset(16,16),115)
        label(item,name,12,UDim2.fromOffset(45,5),UDim2.new(1,-110,0,18),ink,true).ZIndex=115
        label(item,description,9,UDim2.fromOffset(45,23),UDim2.new(1,-110,0,14),mutedInk,false).ZIndex=115
        return item
    end
    local function toggle(group,name,description,glyph,key,index,callback)
        local item=makeRow(group,name,description,glyph,index,44)
        local track=create("Frame",{AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,-11,.5,0),Size=UDim2.fromOffset(44,24),BackgroundColor3=Color3.fromRGB(47,47,51),BorderSizePixel=0,ZIndex=116},item)
        round(track,12)
        local edge=create("UIStroke",{Color=Color3.fromRGB(120,120,128),Transparency=.55,Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},track)
        local thumb=create("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(0,11,.5,0),Size=UDim2.fromOffset(21,18),BackgroundColor3=Color3.fromRGB(156,156,163),BorderSizePixel=0,ZIndex=117},track)
        round(thumb,9)
        local press=create("TextButton",{Size=UDim2.fromScale(1,1),Text="",BackgroundTransparency=1,AutoButtonColor=false,ZIndex=120},item)
        local tween,move,rimTween
        local function paint(on,instant)
            if tween then tween:Cancel() end;if move then move:Cancel() end;if rimTween then rimTween:Cancel() end
            local color=on and Color3.fromRGB(103,103,112) or Color3.fromRGB(47,47,51)
            local knob=on and Color3.fromRGB(244,244,246) or Color3.fromRGB(166,166,173)
            local pos=UDim2.new(0,on and 31 or 13,.5,0)
            if instant then track.BackgroundColor3=color;thumb.BackgroundColor3=knob;thumb.Position=pos;edge.Transparency=on and .9 or .55
            else tween=anim(track,{BackgroundColor3=color},.18);move=anim(thumb,{Position=pos,BackgroundColor3=knob},.22,Enum.EasingStyle.Quart);rimTween=anim(edge,{Transparency=on and .9 or .55},.18) end
        end
        painters[key]=paint
        connect(press.Activated,function()
            local old=options[key]
            setOption(key,not old)
            if callback then
                local ok,err=pcall(callback,options[key]);if not ok then setOption(key,old);warn("OrbitHub settings: "..tostring(err)) end
            end
        end)
        paint(options[key],true)
        return item
    end
    local function slider(group,name,glyph,index,min,max,step,initial,suffix,callback)
        local item=makeRow(group,name,"",glyph,index,65)
        local val=label(item,tostring(initial)..suffix,12,UDim2.new(1,-64,0,8),UDim2.fromOffset(52,19),ink,true,Enum.TextXAlignment.Right)
        val.ZIndex=115
        makeSlider(item,UDim2.fromOffset(40,29),UDim2.new(1,-48,0,31),min,max,step,initial,function(v) val.Text=tostring(v)..suffix;callback(v) end,content)
    end
    local quickGui=create("ScreenGui",{Name="OrbitQuickControls",ResetOnSpawn=false,IgnoreGuiInset=false,DisplayOrder=86},player:WaitForChild("PlayerGui"))
    local function fallbackDrag(object,handle,onTap)
        local active,start,origin,moved
        connect(handle.InputBegan,function(input)
            local kind=input.UserInputType
            if active or (kind~=Enum.UserInputType.Touch and kind~=Enum.UserInputType.MouseButton1) then return end
            local point=Vector2.new(input.Position.X,input.Position.Y)
            for _,child in ipairs(handle:GetChildren()) do
                if child:IsA("ImageButton") and child.Visible then
                    local pos,size=child.AbsolutePosition,child.AbsoluteSize
                    if point.X>=pos.X and point.X<=pos.X+size.X and point.Y>=pos.Y and point.Y<=pos.Y+size.Y then return end
                end
            end
            active=input;start=Vector2.new(input.Position.X,input.Position.Y);origin=Vector2.new(object.Position.X.Offset,object.Position.Y.Offset);moved=false
        end)
        connect(UIS.InputChanged,function(input)
            if not active or (input~=active and not (active.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement)) then return end
            local delta=Vector2.new(input.Position.X,input.Position.Y)-start
            if delta.Magnitude>6 then moved=true end
            if moved and not UI.locked then
                local currentCamera=workspace.CurrentCamera
                local parentSize=currentCamera and currentCamera.ViewportSize or Vector2.new(800,600)
                local pos=origin+delta
                local half=object.AbsoluteSize/2
                object.Position=UDim2.fromOffset(math.clamp(pos.X,math.min(half.X,parentSize.X/2),math.max(parentSize.X-half.X,parentSize.X/2)),math.clamp(pos.Y,math.min(half.Y,parentSize.Y/2),math.max(parentSize.Y-half.Y,parentSize.Y/2)))
            end
        end)
        connect(UIS.InputEnded,function(input)
            if not active or (input~=active and not (active.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseButton1)) then return end
            local tapped=not moved;active=nil
            if tapped and onTap and object.Visible then onTap() end
        end)
        connect(UIS.WindowFocusReleased,function() active=nil end)
    end
    local creator=WindUI.Creator
    UI.floatingDrags={}
    UI.floatingGrips={}
    local function windNew(class,props,parent)
        if creator and type(creator.New)=="function" then
            local ok,obj=pcall(creator.New,class,props,{})
            if ok and typeof(obj)=="Instance" then obj.Parent=parent;return obj end
        end
        return create(class,props,parent)
    end
    local function nativeDrag(object,handle,onDrag)
        if creator and type(creator.Drag)=="function" then
            local ok,module=pcall(creator.Drag,object,{handle},onDrag)
            if ok and type(module)=="table" and type(module.Set)=="function" then
                table.insert(UI.floatingDrags,module)
                module:Set(not UI.locked)
                return true
            end
        end
        return false
    end
    local function clampPanel(obj)
        if not obj.Parent then return end
        local view=quickGui.AbsoluteSize
        local size=obj.AbsoluteSize
        local pos=obj.Position
        local half=size/2
        local x=math.clamp(pos.X.Offset+pos.X.Scale*view.X,math.min(half.X,view.X/2),math.max(view.X-half.X,view.X/2))
        local y=math.clamp(pos.Y.Offset+pos.Y.Scale*view.Y,math.min(half.Y,view.Y/2),math.max(view.Y-half.Y,view.Y/2))
        obj.Position=UDim2.fromOffset(x,y)
    end
    local function windDrag(obj,handle)
        local pos,size=obj.Position,obj.Size
        obj.AnchorPoint=Vector2.new(.5,.5)
        obj.Position=pos+UDim2.new(size.X.Scale/2,size.X.Offset/2,size.Y.Scale/2,size.Y.Offset/2)
        if not nativeDrag(obj,handle,function(active)
            if not active then task.delay(.10,function() if obj.Parent then clampPanel(obj) end end) end
        end) then fallbackDrag(obj,handle) end
    end
    local function windResize(obj,minSize,maxSize,z,onChange)
        local grip=windNew("Frame",{
            Name="WindResize",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(1,1),
            Size=UDim2.fromOffset(32,32),BackgroundTransparency=1,Active=true,ZIndex=z,
        },obj)
        local visual=windNew("ImageLabel",{
            Name="NativeResizeVisual",Image="rbxassetid://120997033468887",ImageTransparency=.8,
            BackgroundTransparency=1,AnchorPoint=Vector2.new(.5,.5),
            Position=UDim2.new(.5,-16,.5,-16),Size=UDim2.fromOffset(96,96),Active=false,ZIndex=z,
        },grip)
        -- One state machine per panel; share only WindUI's input ownership token.
        local state={token=game:GetService("HttpService"):GenerateGUID(false)}
        local function fade(alpha,duration)
            if state.fade then state.fade:Cancel() end
            state.fade=anim(visual,{ImageTransparency=alpha},duration,Enum.EasingStyle.Quad)
        end
        local function finish(cancel)
            if state.input then
                state.input=nil
                if WindUI.CurrentInput==state.token then WindUI.CurrentInput=nil end
            end
            if cancel and state.sizeTween then state.sizeTween:Cancel();state.sizeTween=nil end
            if grip.Parent then fade(UI.locked and 1 or .8,.17) end
        end
        local controller={}
        function controller:SetEnabled(enabled)
            if not enabled then finish(true) end
            grip.Active=enabled
            fade(enabled and .8 or 1,.17)
        end
        function controller:Destroy()
            finish(true)
            if state.fade then state.fade:Cancel() end
        end
        table.insert(UI.floatingGrips,controller)
        connect(grip.InputBegan,function(input)
            if UI.locked or state.input or not obj.Visible or not grip.Visible then return end
            local kind=input.UserInputType
            if kind~=Enum.UserInputType.Touch and kind~=Enum.UserInputType.MouseButton1 then return end
            if WindUI.CurrentInput~=nil then return end
            if state.sizeTween then state.sizeTween:Cancel();state.sizeTween=nil end
            WindUI.CurrentInput=state.token
            state.input=input
            state.start=Vector2.new(input.Position.X,input.Position.Y)
            state.size=Vector2.new(obj.Size.X.Offset,obj.Size.Y.Offset)
            fade(.35,.10)
        end)
        connect(UIS.InputChanged,function(input)
            if not state.input then return end
            if UI.locked or not obj.Visible or not grip.Visible or WindUI.CurrentInput~=state.token then finish(true);return end
            if input~=state.input and not (state.input.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement) then return end
            if input.UserInputType~=Enum.UserInputType.MouseMovement and input.UserInputType~=Enum.UserInputType.Touch then return end
            local delta=Vector2.new(input.Position.X,input.Position.Y)-state.start
            local target=state.size+delta*2
            local size=UDim2.fromOffset(math.clamp(target.X,minSize.X,maxSize.X),math.clamp(target.Y,minSize.Y,maxSize.Y))
            if state.sizeTween then state.sizeTween:Cancel() end
            state.sizeTween=anim(obj,{Size=size},.08,Enum.EasingStyle.Quad)
        end)
        connect(UIS.InputEnded,function(input)
            if state.input and (input==state.input or (state.input.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseButton1)) then finish(false) end
        end)
        connect(UIS.WindowFocusReleased,function() finish(true) end)
        connect(grip.MouseEnter,function()
            if not UI.locked and not state.input and not WindUI.CurrentInput then fade(.35,.10) end
        end)
        connect(grip.MouseLeave,function()
            if not state.input then fade(UI.locked and 1 or .8,.17) end
        end)
        connect(obj:GetPropertyChangedSignal("Visible"),function() if not obj.Visible then finish(true) end end)
        connect(grip:GetPropertyChangedSignal("Visible"),function() if not grip.Visible then finish(true) end end)
        if onChange then connect(obj:GetPropertyChangedSignal("AbsoluteSize"),onChange);task.defer(onChange) end
        return grip
    end
    local function quickButton(name,caption,y,callback)
        local b=windNew("TextButton",{Name=name,Text=caption,Position=UDim2.fromOffset(12,y),Size=UDim2.fromOffset(134,38),BackgroundColor3=Color3.fromRGB(24,24,27),BackgroundTransparency=.10,BorderSizePixel=0,TextColor3=ink,TextTransparency=1,Font=Enum.Font.GothamMedium,TextSize=11,AutoButtonColor=false,Active=true,ZIndex=20},quickGui)
        round(b,18)
        create("UIStroke",{Color=Color3.fromRGB(121,121,127),Transparency=.68,Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},b)
        local handle=windNew("Frame",{Name="DragHandle",Position=UDim2.new(0,2,0,0),Size=UDim2.new(0,20,1,0),BackgroundTransparency=1,Active=true,ZIndex=23},b)
        local dots=UI.icon(handle,"grip",UDim2.new(.5,-6,.5,-6),UDim2.fromOffset(12,12),24);dots.ImageTransparency=.45
        local action=windNew("TextButton",{Name="Action",Position=UDim2.fromOffset(22,0),Size=UDim2.new(1,-46,1,0),BackgroundTransparency=1,Text="",AutoButtonColor=false,ZIndex=22},b)
        local icon=UI.icon(action,name=="SelfRagdoll" and "rag" or "carpet",UDim2.new(0,0,.5,-7),UDim2.fromOffset(14,14),23)
        local text=windNew("TextLabel",{Text=caption,Position=UDim2.fromOffset(18,0),Size=UDim2.new(1,-18,1,0),BackgroundTransparency=1,TextColor3=ink,TextSize=11,Font=Enum.Font.GothamMedium,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=23},action)
        local function layout()
            if not b.Parent then return end
            local w,h=b.AbsoluteSize.X,b.AbsoluteSize.Y
            local compact=w<112
            text.Visible=not compact
            icon.Position=compact and UDim2.new(.5,-7,.5,-7) or UDim2.new(0,0,.5,-7)
            text.TextSize=math.clamp(math.floor(h*.30),10,16)
        end
        connect(b:GetPropertyChangedSignal("Text"),function() text.Text=b.Text end)
        connect(action.Activated,callback)
        windDrag(b,handle)
        windResize(b,Vector2.new(68,30),Vector2.new(280,95),25,layout)
        return b
    end
    local carpetQuick
    local ragQuick=quickButton("SelfRagdoll","Ragdoll self",116,function() sendAdmin("ragdoll",player) end)
    carpetQuick=quickButton("CarpetSpeed","Carpet · OFF",162,function()
        options.manualCarpet=not options.manualCarpet;manualCarpet.set(options.manualCarpet)
        carpetQuick.Text=options.manualCarpet and "Carpet · ON" or "Carpet · OFF"
        carpetQuick.BackgroundColor3=options.manualCarpet and Color3.fromRGB(65,65,70) or Color3.fromRGB(24,24,27)
        updateCount()
    end)
    local ap=windNew("Frame",{Name="QuickAdmin",Position=UDim2.fromOffset(125,95),Size=UDim2.fromOffset(265,205),BackgroundColor3=Color3.fromRGB(22,22,25),BackgroundTransparency=.10,BorderSizePixel=0,Visible=false,Active=true,ZIndex=30},quickGui)
    round(ap,18);create("UIStroke",{Color=Color3.fromRGB(100,100,107),Transparency=.65,Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},ap)
    local apHeader=windNew("Frame",{Size=UDim2.new(1,-38,0,34),BackgroundTransparency=1,Active=true,ZIndex=31},ap)
    UI.icon(apHeader,"admin",UDim2.fromOffset(11,10),UDim2.fromOffset(14,14),32)
    local headerText=label(apHeader,"Quick Admin",12,UDim2.fromOffset(32,0),UDim2.new(1,-35,1,0),ink,true);headerText.ZIndex=32;headerText.TextTruncate=Enum.TextTruncate.AtEnd
    windDrag(ap,apHeader)
    local close=UI.control(ap,"minus",UDim2.new(1,-30,0,9),UDim2.fromOffset(16,16),35,function() end)
    adminLabel=label(ap,"Select a command",10,UDim2.fromOffset(12,34),UDim2.new(1,-24,0,17),mutedInk,false);adminLabel.ZIndex=31;adminLabel.TextTruncate=Enum.TextTruncate.AtEnd
    local apList=windNew("ScrollingFrame",{Position=UDim2.fromOffset(8,54),Size=UDim2.new(1,-16,1,-70),CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.None,ScrollingDirection=Enum.ScrollingDirection.Y,BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,Active=true,ZIndex=31},ap)
    local apLayout=create("UIListLayout",{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder},apList)
    connect(apLayout:GetPropertyChangedSignal("AbsoluteContentSize"),function() apList.CanvasSize=UDim2.fromOffset(0,apLayout.AbsoluteContentSize.Y+8) end)
    local function rebuildAdmin()
        if not ap.Visible then return end
        for _,obj in ipairs(apList:GetChildren()) do if obj:IsA("GuiObject") then obj:Destroy() end end
        for _,target in ipairs(Players:GetPlayers()) do if target~=player then
            local r=windNew("Frame",{Size=UDim2.new(1,-4,0,68),BackgroundColor3=Color3.fromRGB(34,34,38),BackgroundTransparency=.13,BorderSizePixel=0,ZIndex=32},apList);round(r,12)
            local av=create("ImageLabel",{Image=string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=100&h=100",target.UserId),Position=UDim2.fromOffset(7,6),Size=UDim2.fromOffset(27,27),BackgroundTransparency=1,ZIndex=33},r);round(av,9)
            local title=label(r,target.DisplayName,11,UDim2.fromOffset(41,4),UDim2.new(1,-47,0,16),ink,true);title.ZIndex=33;title.TextTruncate=Enum.TextTruncate.AtEnd
            local user=label(r,"@"..target.Name,9,UDim2.fromOffset(41,20),UDim2.new(1,-47,0,14),mutedInk,false);user.ZIndex=33;user.TextTruncate=Enum.TextTruncate.AtEnd
            local bar=windNew("Frame",{Position=UDim2.fromOffset(6,38),Size=UDim2.new(1,-12,0,24),BackgroundTransparency=1,ZIndex=33},r)
            for i,command in ipairs({"tiny","jail","rocket","ragdoll","balloon"}) do
                local captions={tiny="T",jail="J",rocket="R",ragdoll="RD",balloon="B"}
                local b=windNew("TextButton",{Name=command,Text=captions[command],Position=UDim2.new((i-1)/5,2,0,0),Size=UDim2.new(1/5,-4,1,0),BackgroundColor3=Color3.fromRGB(48,48,53),TextColor3=ink,Font=Enum.Font.GothamMedium,TextSize=10,BorderSizePixel=0,ZIndex=34},bar);round(b,8)
                b.Activated:Connect(function() sendAdmin(command,target) end)
            end
        end end
        if #Players:GetPlayers()<=1 then
            local empty=label(apList,"No other players",11,UDim2.new(),UDim2.new(1,-4,0,35),mutedInk,false,Enum.TextXAlignment.Center);empty.ZIndex=33
        end
        apList.CanvasSize=UDim2.fromOffset(0,apLayout.AbsoluteContentSize.Y+8)
    end
    connect(Players.PlayerAdded,function() if ap.Visible then rebuildAdmin() end end)
    connect(Players.PlayerRemoving,function() if ap.Visible then task.defer(rebuildAdmin) end end)
    local apCompact=false
    local apExpandedSize=ap.Size
    local apGrip=windResize(ap,Vector2.new(145,82),Vector2.new(600,520),36)
    connect(close.Activated,function()
        apCompact=not apCompact
        if apCompact then
            apGrip.Visible=false
            apExpandedSize=ap.Size
            ap.Position=ap.Position+UDim2.fromOffset(0,(34-ap.Size.Y.Offset)/2)
            ap.Size=UDim2.new(ap.Size.X.Scale,ap.Size.X.Offset,0,34)
        else
            ap.Position=ap.Position+UDim2.fromOffset(0,(apExpandedSize.Y.Offset-ap.Size.Y.Offset)/2)
            ap.Size=apExpandedSize
        end
        apList.Visible=not apCompact;adminLabel.Visible=not apCompact;apGrip.Visible=not apCompact
        close.Image="rbxassetid://"..tostring(UI.ids[apCompact and "plus" or "minus"])
    end)
    local avatarController,avatarLoading
    local function toggleAvatar(on)
        if avatarController then avatarController.set(on);return end
        if not on or avatarLoading then return end
        avatarLoading=true
        task.spawn(function()
            local ok,result=pcall(buildAvatarController);avatarLoading=false
            if not ok then setOption("avatar",false);adminStatus("Avatar load failed");return end
            if not U.alive then result.destroy();return end
            avatarController=result;avatarController.set(options.avatar)
        end)
    end
    local visuals=section("VISUALS",1)
    toggle(visuals,"Server Position","Predicted position","SP","serverPosition",1,setServerPosition)
    toggle(visuals,"Delivery ESP","Your delivery zone","DE","delivery",2,function(on) if on then S.startDeliveryESP() else S.stopDeliveryESP() end end)
    toggle(visuals,"Brainrot ESP","Names & outlines","BR","brainrot",3,function() updateBrain() end)
    toggle(visuals,"Base Owner ESP","Selected base owner","BO","baseOwner",4,function() updateOwner() end)
    local cam=section("CAMERA",3)
    toggle(cam,"Custom FOV","Adjust field of view","FV","fov",1,syncCamera)
    slider(cam,"Field of view","°",2,30,120,1,70,"°",function(v) cameraValues.fov=v end)
    toggle(cam,"Stretch","Adjust screen proportions","ST","stretch",3,syncCamera)
    slider(cam,"Stretch level","%",4,0,60,1,25,"%",function(v) cameraValues.stretch=v end)
    local movement=section("PLAYER",5)
    toggle(movement,"Infinite Jump","Jump while airborne","IJ","infiniteJump",1,setInfiniteJumpEnabled)
    toggle(movement,"Anti Ragdoll","Recover character","AR","antiRagdoll",2,setAntiRagdollEnabled)
    toggle(movement,"Avatar","Original Orbit outfit","AV","avatar",3,toggleAvatar)
    local quick=section("QUICK ACTIONS",7)
    toggle(quick,"Quick Admin Panel","Floating player panel","AP","quickAdmin",1,function(on) ap.Visible=on;if on then rebuildAdmin() end end)
    toggle(quick,"Ragdoll Yourself","Show draggable button","RD","ragButton",2,function(on) ragQuick.Visible=on end)
    toggle(quick,"Carpet Speed","Show draggable button","CS","carpetButton",3,function(on) carpetQuick.Visible=on;if not on then options.manualCarpet=false;manualCarpet.set(false);carpetQuick.Text="Carpet · OFF";carpetQuick.BackgroundColor3=Color3.fromRGB(24,24,27);updateCount() end end)
    toggle(quick,"Balloon on Clone","At the penultimate waypoint","BC","balloonClone",4,function() end)
    beforeCloneHook=function() manualCarpet.pause() end
    penultimateHook=function()
        if not options.balloonClone then return end
        local owner=selectedOwner();if owner then sendAdmin("balloon",owner) else adminStatus("No unique base owner found") end
    end
    updateCount();updateCanvas();task.defer(updateCanvas)
    settingsCleanup=function()
        U.alive=false;beforeCloneHook=nil;penultimateHook=nil
        pcall(S.stopDeliveryESP);pcall(setServerPosition,false);pcall(setInfiniteJumpEnabled,false);pcall(setAntiRagdollEnabled,false)
        if avatarController then pcall(avatarController.destroy) end
        manualCarpet.destroy()
        if cameraBound then RunService:UnbindFromRenderStep(CAMERA_BIND);cameraBound=false end;restoreFov()
        for _,module in ipairs(UI.floatingDrags or {}) do pcall(function() module:Set(false) end) end
        for _,controller in ipairs(UI.floatingGrips or {}) do controller:Destroy() end
        clearBrain();destroyTag(ownerTag);espFolder:Destroy();quickGui:Destroy()
    end

end
initializeSettings()
end

    local cards={}
    local previewQueue={}
    local function getSpawn(plot,slot)
        local pods=plot:FindFirstChild("AnimalPodiums")
        local pod=pods and pods:FindFirstChild(tostring(slot))
        local base=pod and pod:FindFirstChild("Base")
        local sp=base and base:FindFirstChild("Spawn")
        local pos=sp and (sp:IsA("BasePart") and sp.Position or sp:IsA("Attachment") and sp.WorldPosition)
        return pos,sp,pod
    end
    local function resolvePlot()
        local plots=workspace:FindFirstChild("Plots")
        if not plots then return end
        local best,bestScore=nil,math.huge
        for _,plot in ipairs(plots:GetChildren()) do
            local sum,n=0,0
            for _,slot in ipairs({1,5,10,15,19}) do
                local pos=getSpawn(plot,slot)
                local saved=presetSlots[slot]
                if pos and saved then
                    local root=Vector3.new(saved.root[1],saved.root[2],saved.root[3])
                    sum+=(pos-root).Magnitude;n+=1
                end
            end
            if n>=2 and sum/n<bestScore then best,bestScore=plot,sum/n end
        end
        if bestScore<35 then return best end
    end
    local function findPets()
        local plot=resolvePlot()
        local found={}
        if not plot then return found end
        local children=plot:GetChildren()
        for _,slot in ipairs(availableSlots) do
            local pos,sp,pod=getSpawn(plot,slot)
            if pos then
                local model,closest=nil,6
                for _,obj in ipairs(children) do
                    if obj:IsA("Model") and obj:FindFirstChild("AnimationController") then
                        local d=(obj:GetPivot().Position-pos).Magnitude
                        if d<closest then model,closest=obj,d end
                    end
                end
                if model then
                    local name=model:GetAttribute("DisplayName") or model:GetAttribute("Index") or model.Name
                    found[slot]={slot=slot,model=model,podium=pod,spawn=sp,plot=plot,name=tostring(name)}
                end
            end
        end
        return found
    end
    local function preview(parent,model,thumbnail)
        local vp=create("ViewportFrame",{Name="PetPreview",Position=thumbnail and UDim2.fromOffset(2,2) or UDim2.fromOffset(5,4),Size=thumbnail and UDim2.new(1,-4,1,-4) or UDim2.new(1,-10,0,92),BackgroundTransparency=1,BorderSizePixel=0,Ambient=Color3.fromRGB(188,188,192),LightColor=Color3.fromRGB(255,255,255),LightDirection=Vector3.new(-1,-1,-1),ZIndex=114},parent)
        round(vp,10)
        local original=model.Archivable
        local ok,clone=pcall(function() model.Archivable=true;return model:Clone() end)
        model.Archivable=original
        if not ok or not clone then return end
        for _,d in ipairs(clone:GetDescendants()) do
            if d:IsA("LuaSourceContainer") or d:IsA("ProximityPrompt") or d:IsA("ClickDetector") or d:IsA("BillboardGui") or d:IsA("SurfaceGui") or d:IsA("Sound") then d:Destroy()
            elseif d:IsA("BasePart") then d.Anchored=true;d.CanCollide=false;d.CanTouch=false;d.CanQuery=false end
        end
        local world=Instance.new("WorldModel");world.Parent=vp;clone.Parent=world;clone:PivotTo(CFrame.new())
        local cf,size=clone:GetBoundingBox()
        local c=Instance.new("Camera");c.FieldOfView=35;c.Parent=vp;vp.CurrentCamera=c
        local distance=math.max(size.X,size.Y,size.Z)*1.8+.5
        c.CFrame=CFrame.lookAt(cf.Position+Vector3.new(distance*.28,distance*.15,-distance),cf.Position)
    end
    local function paintCards()
        for _,entry in pairs(cards) do
            local chosen=selectedTarget and selectedTarget.model==entry.data.model
            entry.frame.BackgroundColor3=chosen and Color3.fromRGB(43,44,49) or Color3.fromRGB(25,26,29)
            entry.stroke.Transparency=chosen and .30 or .84
            entry.stroke.Thickness=chosen and 1.5 or 1
            entry.check.Visible=chosen
        end
    end
    local function choose(data)
        if not selectedTarget or selectedTarget.model~=data.model then grabAfter,grabSlot,grabCharacter=nil,nil,nil end
        selectedSlot=data.slot;selectedTarget=data
        selectedTargetText.Text=data.name;selectedHint.Text="Base 01  /  Slot "..string.format("%02d",data.slot)
        local previousPreview=targetTile:FindFirstChild("PetPreview")
        if previousPreview then previousPreview:Destroy() end
        placeholder.Visible=false
        local ok=pcall(preview,targetTile,data.model,true)
        if not ok then placeholder.Visible=true end
        status.Text="Selected: "..data.name
        paintCards()
        selectTab(1)
    end
    local function filter()
        local query=string.lower(search.Text)
        local count=0
        for _,entry in pairs(cards) do
            local matches=query=="" or string.find(string.lower(entry.data.name),query,1,true)~=nil or tostring(entry.data.slot)==query
            entry.frame.Visible=matches
            if matches then count+=1 end
        end
        countLabel.Text=tostring(count)..(query=="" and " available" or " found")
        clear.Visible=query~=""
        empty.Text=next(cards) and "No matching pets" or "No pets found in recorded Base 1."
        empty.Visible=count==0
    end
    local function refreshPets()
        local found=findPets()
        for slot,entry in pairs(cards) do
            if not found[slot] or found[slot].model~=entry.data.model then
                if selectedTarget and selectedTarget.model==entry.data.model then selectedTarget=nil;selectedSlot=nil;selectedTargetText.Text="No pet selected";selectedHint.Text="Pet changed · select again";local oldPreview=targetTile:FindFirstChild("PetPreview");if oldPreview then oldPreview:Destroy() end;placeholder.Visible=true end
                entry.frame:Destroy();cards[slot]=nil
            end
        end
        for slot,data in pairs(found) do
            if not cards[slot] then
                local f=create("TextButton",{Name="Pet_"..slot,Text="",AutoButtonColor=false,BackgroundColor3=Color3.fromRGB(25,26,29),BackgroundTransparency=.35,BorderSizePixel=0,Size=UDim2.fromOffset(130,138),LayoutOrder=slot,ZIndex=113},list)
                round(f,21)
                local st=create("UIStroke",{Color=highlight,Thickness=1,Transparency=.86,ApplyStrokeMode=Enum.ApplyStrokeMode.Border},f)
                local backdrop=create("Frame",{Position=UDim2.fromOffset(5,5),Size=UDim2.new(1,-10,0,92),BackgroundColor3=Color3.fromRGB(32,33,37),BackgroundTransparency=.28,BorderSizePixel=0,ZIndex=113},f)
                round(backdrop,17)
                glass(backdrop,Color3.fromRGB(40,40,44),Color3.fromRGB(25,25,28),.87)
                previewQueue[#previewQueue+1]={frame=f,model=data.model}
                local slotTag=create("TextLabel",{Text=string.format("%02d",slot),Font=Enum.Font.GothamMedium,TextSize=9,TextColor3=mutedInk,Position=UDim2.fromOffset(9,8),Size=UDim2.fromOffset(23,16),BackgroundColor3=Color3.fromRGB(22,22,24),BackgroundTransparency=.15,BorderSizePixel=0,ZIndex=116},f)
                round(slotTag,6)
                local check=create("TextLabel",{Text="✓",Font=Enum.Font.GothamBold,TextSize=12,TextColor3=ink,Position=UDim2.new(1,-26,0,8),Size=UDim2.fromOffset(18,18),BackgroundColor3=Color3.fromRGB(74,76,82),BackgroundTransparency=.1,BorderSizePixel=0,Visible=false,ZIndex=116},f)
                round(check,9)
                label(f,data.name,13,UDim2.fromOffset(11,100),UDim2.new(1,-22,0,19),ink,true).ZIndex=115
                label(f,"Base 01  ·  "..string.format("%02d",slot),10,UDim2.fromOffset(11,120),UDim2.new(1,-22,0,13),dim,false).ZIndex=115
                local scale=create("UIScale",{Scale=1},f)
                local entry={frame=f,stroke=st,data=data,check=check};cards[slot]=entry
                f.MouseButton1Down:Connect(function() anim(scale,{Scale=.97},.12) end)
                f.MouseButton1Up:Connect(function() anim(scale,{Scale=1},.2,Enum.EasingStyle.Quart) end)
                f.MouseLeave:Connect(function() anim(scale,{Scale=1},.2) end)
                f.Activated:Connect(function() choose(entry.data) end)
            else cards[slot].data=data end
        end
        paintCards();filter()
    end
    connect(search:GetPropertyChangedSignal("Text"),filter)
    onTabChanged=function(i) if i==2 then refreshPets() end end
    -- Native prompt interaction. Arm on arrival as soon as the recorded camera pose is applied.
    local hud=create("ScreenGui",{Name="OrbitAutoGrabProgress",ResetOnSpawn=false,IgnoreGuiInset=false,DisplayOrder=90},player:WaitForChild("PlayerGui"))
    local bar=create("CanvasGroup",{AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,8),Size=UDim2.fromOffset(252,48),BackgroundColor3=Color3.fromRGB(13,13,15),BackgroundTransparency=.35,BorderSizePixel=0,GroupTransparency=1,Visible=false},hud)
    round(bar,24)
    backdropBlur(bar,"Heavy",Color3.fromRGB(210,210,215),.06)
    glass(bar,Color3.fromRGB(33,33,36),Color3.fromRGB(19,19,22),.78)
    local barScale=create("UIScale",{Scale=.90},bar)
    local barName=label(bar,"Auto Grab",13,UDim2.fromOffset(18,6),UDim2.new(1,-78,0,24),ink,true)
    local stateLabel=label(bar,"",10,UDim2.fromOffset(13,4),UDim2.new(1,-66,0,20),mutedInk,false)
    stateLabel.Visible=false
    local pct=label(bar,"0%",14,UDim2.new(1,-67,0,6),UDim2.fromOffset(49,24),ink,true,Enum.TextXAlignment.Right)
    local track=create("Frame",{Position=UDim2.fromOffset(18,34),Size=UDim2.new(1,-36,0,4),BackgroundColor3=Color3.fromRGB(50,50,53),BorderSizePixel=0,ZIndex=112},bar);round(track,3)
    local fill=create("Frame",{Size=UDim2.fromScale(0,1),BackgroundColor3=Color3.fromRGB(205,211,223),BorderSizePixel=0,ZIndex=113},track);round(fill,3)
    local holding,started,finished,retry,shown=nil,0,false,0,0
    local hudOpen=false
    local hudTween,scaleTween
    local displayUntil=0
    local function showHUD(on)
        if hudOpen==on then return end
        hudOpen=on
        if hudTween then hudTween:Cancel() end
        if scaleTween then scaleTween:Cancel() end
        if on then bar.Visible=true end
        hudTween=anim(bar,{GroupTransparency=on and 0 or 1},on and .23 or .20)
        scaleTween=anim(barScale,{Scale=on and 1 or .94},.36,Enum.EasingStyle.Back)
        if not on then
            local t=hudTween
            t.Completed:Once(function() if hudTween==t and not hudOpen then bar.Visible=false end end)
        end
    end
    local function endHold()
        if holding then pcall(function() holding:InputHoldEnd() end) end
        holding=nil;finished=false;shown=0
        fill.Size=UDim2.fromScale(0,1)
    end
    local service=game:GetService("ProximityPromptService")
    local visible={}
    connect(service.PromptShown,function(prompt) visible[prompt]=true end)
    connect(service.PromptHidden,function(prompt) visible[prompt]=nil end)
    connect(service.PromptTriggered,function(prompt,who)
        if prompt==holding and (not who or who==player) then finished=true end
    end)
    local function eligible(prompt)
        if not prompt or not prompt.Parent or not prompt.Enabled then return false end
        if prompt:GetAttribute("State")~="Steal" and not string.find(string.lower(prompt.ActionText),"grab",1,true) and not string.find(string.lower(prompt.ActionText),"steal",1,true) then return false end
        local r=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        local parent=prompt.Parent
        local pos=parent:IsA("Attachment") and parent.WorldPosition or parent:IsA("BasePart") and parent.Position
        if not r or not pos then return false end
        -- Do not increase the game's native prompt activation distance.
        return (r.Position-pos).Magnitude<=math.min(GRAB_RADIUS,prompt.MaxActivationDistance)
            and (visible[prompt] or not prompt.RequiresLineOfSight)
    end
    local function getPrompt()
        if not selectedTarget or not selectedTarget.model.Parent or not selectedTarget.podium.Parent then return end
        for _,p in ipairs(selectedTarget.podium:GetDescendants()) do
            if p:IsA("ProximityPrompt") and eligible(p) then return p end
        end
    end
    connect(RunService.Heartbeat,function()
        if tabIndex~=2 then return end
        local entry=table.remove(previewQueue,1)
        if entry and entry.frame.Parent and entry.model.Parent then
            pcall(preview,entry.frame,entry.model,false)
        end
    end)
    local acc=0
    local previousArm
    connect(RunService.Heartbeat,function(dt)
        acc+=dt
        if acc>=1 then acc=0;if tabIndex==2 then refreshPets() end end
        local now=os.clock()
        local armed=auto and grabAfter and now>=grabAfter and grabCharacter==player.Character
            and selectedTarget and selectedTarget.slot==grabSlot and selectedTarget.model.Parent and selectedTarget.podium.Parent
        if not armed then
            previousArm=nil
            if holding then endHold() end
            showHUD(now<displayUntil)
            return
        end
        if previousArm~=grabAfter then
            if holding then endHold() end
            previousArm=grabAfter
            retry=0
        end
        showHUD(holding~=nil or now<displayUntil)
        barName.Text=selectedTarget.name
        if holding then
            if finished then
                local p=holding;holding=nil;finished=false
                pcall(function() p:InputHoldEnd() end)
                grabAfter,grabSlot,grabCharacter=nil,nil,nil
                shown=1;fill.Size=UDim2.fromScale(1,1);pct.Text="100%";stateLabel.Text="Grab confirmed"
                displayUntil=now+1.15
                return
            end
            if not eligible(holding) or not holding:IsDescendantOf(selectedTarget.podium) then endHold();retry=now+.25;return end
            local value=math.clamp((now-started)/math.max(holding.HoldDuration,.05),0,1)
            shown+=(value-shown)*math.min(1,dt*22)
            fill.Size=UDim2.fromScale(shown,1)
            pct.Text=tostring(math.min(99,math.floor(value*100+.5))).."%"
            stateLabel.Text=value>=1 and "Confirming…" or "Grabbing"
            if now-started>math.max(holding.HoldDuration,.05)+.75 then endHold();retry=now+.35 end
        elseif now>=retry then
            local prompt=getPrompt()
            if prompt then
                holding=prompt;started=now;finished=false;shown=0
                showHUD(true)
                pct.Text="0%";stateLabel.Text="Grabbing";fill.Size=UDim2.fromScale(0,1)
                local ok=pcall(function() prompt:InputHoldBegin() end)
                if not ok then endHold();retry=now+.5 end
            else
                pct.Text="—";stateLabel.Text="Waiting for range";fill.Size=UDim2.fromScale(0,1)
                retry=now+.08
            end
        end
    end)
    extraCleanup=function() endHold();hud:Destroy() end
    selectTab(1)
 end

-- Hide the original close/minimize/fullscreen buttons; create a reversible collapse.
local names={close=true,minimize=true,fullscreen=true}
pcall(function() window:DisableTopbarButtons({"Close","Minimize","Fullscreen"}) end)
for _,entry in pairs(window.TopBarButtons or {}) do
    if type(entry)=="table" and names[string.lower(tostring(entry.Name))] and typeof(entry.Object)=="Instance" then entry.Object.Visible=false end
end
local collapsed=false
local expandedSize
local sizeTween
local resizeBefore
local hiddenHandles={}
local savedConstraints={}
local background=main:FindFirstChild("Background")
local inner=main:FindFirstChild("Main")
local topbar=inner and inner:FindFirstChild("Topbar") or main:FindFirstChild("Topbar",true)
local compactHeight=topHeight+62
local compactActions=create("Frame",{Name="CompactActions",Position=UDim2.fromOffset(12,6),Size=UDim2.new(1,-24,0,46),BackgroundTransparency=1,BorderSizePixel=0,Visible=false,ZIndex=110},mainBar)
local normalParent=quickActions.Parent
local normalSize=quickActions.Size
local normalPosition=quickActions.Position
local minButton
local function setHandles(visible)
    if not visible then
        table.clear(hiddenHandles)
        if background then
            for _,obj in ipairs(background:GetChildren()) do
                if obj:IsA("GuiObject") and obj.Position.Y.Scale==1 then
                    hiddenHandles[obj]=obj.Visible
                    obj.Visible=false
                end
            end
        end
    else
        for obj,was in pairs(hiddenHandles) do if obj.Parent then obj.Visible=was end end
        table.clear(hiddenHandles)
    end
end
local function setConstraints(compact)
    if compact then
        table.clear(savedConstraints)
        for _,container in ipairs({main,background or main,inner or main}) do
            for _,obj in ipairs(container:GetChildren()) do
                if obj:IsA("UISizeConstraint") and not savedConstraints[obj] then
                    savedConstraints[obj]=obj.MinSize
                    obj.MinSize=Vector2.new(obj.MinSize.X,math.min(obj.MinSize.Y,compactHeight))
                end
            end
        end
    else
        for obj,value in pairs(savedConstraints) do if obj.Parent then obj.MinSize=value end end
        table.clear(savedConstraints)
    end
end
local function setCollapsed(value)
    if value==collapsed then return end
    if sizeTween then sizeTween:Cancel();sizeTween=nil end
    local target
    collapsed=value
    if value then
        expandedSize=expandedSize or main.Size
        resizeBefore=window.Resizable
        window.Resizable=false
        pcall(function() window:IsResizable(false) end)
        if activeDrag and activeDrag.finish then activeDrag.finish() end
        activeDrag=nil
        scroll.ScrollingEnabled=true
        setConstraints(true)
        setHandles(false)
        tabs.Visible=false
        for n,page in ipairs(pages) do
            if pageTweens[n] then pageTweens[n]:Cancel();pageTweens[n]=nil end
            page.Visible=false
        end
        quickActions.Parent=compactActions
        quickActions.Position=UDim2.fromOffset(0,0)
        quickActions.Size=UDim2.fromScale(1,1)
        compactActions.Visible=true
        target=UDim2.new(expandedSize.X.Scale,expandedSize.X.Offset,0,compactHeight)
    else
        target=expandedSize or UDim2.fromOffset(width,height)
        compactActions.Visible=false
        quickActions.Parent=normalParent
        quickActions.Size=normalSize
        quickActions.Position=normalPosition
        tabs.Visible=true
        for n,page in ipairs(pages) do
            page.Visible=n==tabIndex
            page.GroupTransparency=n==tabIndex and 0 or 1
            page.Position=UDim2.fromOffset(0,42)
        end
    end
    mainBar.Visible=true
    if minButton then minButton.Text=collapsed and "+" or "−" end
    local current=main.Size
    local dyScale=(target.Y.Scale-current.Y.Scale)*main.AnchorPoint.Y
    local dyOffset=(target.Y.Offset-current.Y.Offset)*main.AnchorPoint.Y
    sizeTween=anim(main,{Size=target,Position=main.Position+UDim2.new(0,0,dyScale,dyOffset)},.24,Enum.EasingStyle.Quart)
    local thisTween=sizeTween
    thisTween.Completed:Once(function(playback)
        if sizeTween~=thisTween or playback~=Enum.PlaybackState.Completed then return end
        sizeTween=nil
        if not collapsed then
            window.Resizable=not UI.locked
            pcall(function() window:IsResizable(window.Resizable) end)
            setConstraints(false)
            setHandles(true)
            expandedSize=nil
        end
    end)
end
local function toggleCollapse()
    if not sizeTween then setCollapsed(not collapsed) end
end
ensureExpanded=function() if collapsed then setCollapsed(false) end end
local left=topbar and topbar:FindFirstChild("Left")
if left then
    for _,obj in ipairs(left:GetDescendants()) do
        if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
            obj.Visible=false
            obj.Size=UDim2.fromOffset(0,0)
        end
    end
end
local right=topbar and topbar:FindFirstChild("Right")
local lockIcon
local function setLocked()
    UI.locked=not UI.locked
    if WindUI.Creator then WindUI.Creator.CanDraggable=not UI.locked end
    for _,module in ipairs(UI.floatingDrags or {}) do pcall(function() module:Set(not UI.locked) end) end
    for _,controller in ipairs(UI.floatingGrips or {}) do controller:SetEnabled(not UI.locked) end
    window.Resizable=not UI.locked and not collapsed
    pcall(function() window:IsResizable(window.Resizable) end)
    if lockIcon then lockIcon.Image="rbxassetid://"..tostring(UI.ids[UI.locked and "lock" or "unlock"]) end
end
if right then
    lockIcon=UI.control(right,"unlock",UDim2.new(),UDim2.fromOffset(24,24),9999,setLocked)
    lockIcon.LayoutOrder=989
    minButton=create("TextButton",{Name="TsvCollapse",LayoutOrder=990,Size=UDim2.fromOffset(36,36),Text="−",Font=Enum.Font.GothamMedium,TextSize=23,TextColor3=ink,BackgroundTransparency=1,AutoButtonColor=false,ZIndex=9999},right)
    connect(minButton.Activated,toggleCollapse)
else
    window:CreateTopbarButton("TsvLock","lock",setLocked,989)
    window:CreateTopbarButton("TsvCollapse","minus",toggleCollapse,990)
end
local disposed=false
local function dispose(destroyWindow)
    if disposed then return end
    disposed=true
    if UI.locked and WindUI.Creator then WindUI.Creator.CanDraggable=true end
    if sizeTween then sizeTween:Cancel() end
    for _,c in ipairs(connections) do c:Disconnect() end
    table.clear(connections)
    if extraCleanup then pcall(extraCleanup) end
    if settingsCleanup then pcall(settingsCleanup) end
    stopTest()
    env.TsvClonerStandaloneCleanup=nil
    if destroyWindow then pcall(function() window:Destroy() end) end
end
env.TsvClonerStandaloneCleanup=function() dispose(true) end
pcall(function() window:OnDestroy(function() dispose(false) end) end)
end
initializeOrbitUI()