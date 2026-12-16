/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_626264ce9b97c032.gsc
**********************************************/

#using script_d74ae0b4aa21186;

#namespace namespace_cf699c4c504e63f;

function combatconstants() {
  dc1 = mind::function_1ee329c7a6e496b9(&function_b458daa6d04b38ee);
  var_8c5192c0bdf062a8 = dc1 mind::function_9a8a822b063d346(&function_e986421cf314115c, "brtdm_mgl.*.*");
  dc_conflict = dc1 mind::function_9a8a822b063d346(&function_e8625e431ad62e9f, "conflict.*.*");
  return [dc1, var_8c5192c0bdf062a8, dc_conflict];
}

function function_b458daa6d04b38ee(constants) {
  constants.nearbyenemydistance = 5850;
  constants.var_6f25ddad2801df76 = [0, 585, 780, 1560, 1755, 2925, 3900, 5850];
  constants.var_280ab218c5864a36 = [98, 90, 81, 63, 53, 22, 5, 0];
  constants.var_25466031dbd60293 = 1000;
  constants.var_642e1e5b43a46ef6 = [195, 780, 1755, 2730];
  constants.var_7fae8b56893010b6 = [-5, -20, -30, -40];
  constants.attackermodifier = 10;
}

function function_e986421cf314115c(constants) {
  constants.var_25466031dbd60293 = 2000;
  constants.var_642e1e5b43a46ef6 = [195, 975, 1755, 2730];
  constants.var_7fae8b56893010b6 = [0, -10, -25, -40];
  constants.attackermodifier = 15;
}

function function_e8625e431ad62e9f(constants) {
  constants.var_25466031dbd60293 = 1200;
  constants.var_642e1e5b43a46ef6 = [312, 780, 1755, 2730];
  constants.var_7fae8b56893010b6 = [0, -5, -20, -40];
}

function wanderconstants() {
  dc1 = mind::function_1ee329c7a6e496b9(&function_89c577193f88965d);
  return [dc1];
}

function function_89c577193f88965d(constants) {
  constants.basescore = 5;
}

function function_7fdae62b3066f367() {
  dc1 = mind::function_1ee329c7a6e496b9(&function_e1b9ddeaf2e4f628);
  return [dc1];
}

function function_e1b9ddeaf2e4f628(constants) {
  constants.basescore = 60;
  constants.var_e2a49e9ea25a80d0 = [60, 30, 10];
}

function function_522644131a5491b1() {
  dc1 = mind::function_1ee329c7a6e496b9(&function_f1c9a449e3ddcc66);
  return [dc1];
}

function function_f1c9a449e3ddcc66(constants) {
  constants.basescore = 60;
  constants.var_e2a49e9ea25a80d0 = [40, 30, 15, 10, 5];
}

function function_876ade716e9c3a9a() {
  dc1 = mind::function_1ee329c7a6e496b9(&function_d26e9b40213b9127);
  return [dc1];
}

function function_d26e9b40213b9127(constants) {
  var_9199af0d05441497 = 20;
  var_1f95171eb5126fcc = 8;
  constants.basescore = 60;
  constants.var_6c5a34a2a051ce06 = 51;
  constants.var_9b7deb85eca56732 = [var_1f95171eb5126fcc, var_1f95171eb5126fcc + 1, var_9199af0d05441497];
  constants.var_8b93445f3af471a7 = [0, -20, 0];
  constants.teammatemodifier = [10, 10, 0, 0, 0, 0];
}