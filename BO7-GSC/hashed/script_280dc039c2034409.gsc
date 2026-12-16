/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_280dc039c2034409.gsc
**********************************************/

#using script_3d91366b290e8832;
#using script_54a05cbb2455bc6f;
#using scripts\common\system;

#namespace namespace_b6f334c605f497c4;

function private autoexec __init__system__() {
  system::register(#"hash_a2338caf50340c33", #"hash_ccbd2c2000dc3015", undefined, &init);
}

function init() {
  namespace_8ab6993a2b4bab2::function_4b268a9ddf9d18b4(1, #"hash_f04621e0e56a064c", &activate, &deactivate, "ztron_fate_rock_firepower", "ztron_fate_fury", "dx_zm_ztr4_anno_anz4_d4fatefrpw");
}

function activate(var_1708c64d31d3fe94) {
  self.ztron.var_41622d4a61117eb5 = % "hash_38aaa6806435d580";
  self.ztron.var_ab917cce8153980e += 1;
  namespace_388683a08a841bc8::function_bc64ca2e375587c();
}

function deactivate() {
  self.ztron.var_41622d4a61117eb5 = % "hash_28daa78760241031";
  self.ztron.var_ab917cce8153980e = 0;
  namespace_388683a08a841bc8::function_bc64ca2e375587c();
}