/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_251dee76bab2e696.gsc
**********************************************/

#using script_54a05cbb2455bc6f;
#using scripts\common\system;

#namespace namespace_80cd26b85afe7223;

function private autoexec __init__system__() {
  system::register(#"hash_2823a2f3d82c27b8", #"hash_ccbd2c2000dc3015", undefined, &init);
}

function init() {
  namespace_8ab6993a2b4bab2::function_4b268a9ddf9d18b4(6, #"medic", &activate, &deactivate, "ztron_fate_rock_medic", "sat_zm_ztron_props_fate_medic", "dx_zm_ztr4_anno_anz4_d4fatedvch", 0);
}

function activate(var_1708c64d31d3fe94) {
  self.ztron.var_e8793226fd034639 = 2.5;
  self.ztron.var_eeeeba1fb45eb3ce = 5;
}

function deactivate() {
  self.ztron.var_e8793226fd034639 = 1;
  self.ztron.var_eeeeba1fb45eb3ce = 1;
}