/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7f2d650d0740d4b6.gsc
**********************************************/

#using script_5151aa1c43d055dc;
#using script_54a05cbb2455bc6f;
#using scripts\common\system;

#namespace namespace_5f0b5c1dfbc16753;

function private autoexec __init__system__() {
  system::register(#"hash_17a530413b458dc6", #"hash_ccbd2c2000dc3015", undefined, &init);
}

function init() {
  namespace_8ab6993a2b4bab2::function_4b268a9ddf9d18b4(4, #"feet", &activate, &deactivate, "ztron_fate_rock_feet", "sat_zm_ztron_props_fate_boots", "dx_zm_ztr4_anno_anz4_d4fateft");
}

function activate(var_1708c64d31d3fe94) {
  namespace_5dacfe5e65973b06::function_2c9ea3b797f22c77(getdvarfloat(@ "hash_b84c9488d420c7d3", 1) * getdvarfloat(@ "hash_8bc9aeb7a354b719", 1.65));
}

function deactivate() {
  namespace_5dacfe5e65973b06::function_2c9ea3b797f22c77(getdvarfloat(@ "hash_b84c9488d420c7d3", 1));
}