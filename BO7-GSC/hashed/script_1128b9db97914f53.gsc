/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1128b9db97914f53.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_livingworld.gsc;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\zm\livingworld\zm_sat_livingworld;

#namespace namespace_40d2f5c7ec159669;

function private autoexec __init__system__() {
  system::register(#"hash_b13da5a6903bf0ac", [#"zm_livingworld", #"hash_8b9768672340f2a3"], undefined, &function_d31780e3ecb4eaec);
}

function function_d31780e3ecb4eaec() {
  if(namespace_2304945b2f8bccb::function_cf77e4227ca435ff("SAT", "zm_sat_ruby")) {
    return;
  }

  while(!isDefined(level.var_1fcdd8ed8f961e97.script_funcs)) {
    waitframe();
  }

  anim_func_pairs = [];
  anim_func_pairs["sat_cin_zm_living_world_hung_arms_long_zmb"] = &zm_sat_livingworld::function_fdfab27bdcab98f;

  foreach(stringid, func in anim_func_pairs) {
    level.var_1fcdd8ed8f961e97.script_funcs[stringid] = func;
  }

  level._effect["zmb_eye_glow"] = loadfxasset("vfx_t10_gameplay_zm_ai_zai_base_eye");
  level utility::flag_set("init_" + level.mapname + "_anim_func_pairs");
}