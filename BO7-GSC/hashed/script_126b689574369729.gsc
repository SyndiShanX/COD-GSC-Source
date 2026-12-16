/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_126b689574369729.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_livingworld.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_cab7a29af50e19af;

function private autoexec __init__system__() {
  system::register(#"hash_f04e1048b3c0534e", [#"zm_livingworld", #"hash_8b9768672340f2a3"], undefined, &function_111e5b87aa3ef98e);
}

function function_111e5b87aa3ef98e() {
  if(namespace_2304945b2f8bccb::function_cf77e4227ca435ff("SAT", "zm_sat_locust")) {
    return;
  }

  while(!isDefined(level.var_1fcdd8ed8f961e97.script_funcs)) {
    waitframe();
  }

  anim_func_pairs = [];

  foreach(stringid, func in anim_func_pairs) {
    level.var_1fcdd8ed8f961e97.script_funcs[stringid] = func;
  }

  level._effect["zmb_eye_glow"] = loadfxasset("vfx_t10_gameplay_zm_ai_zai_base_eye");
  level utility::flag_set("init_" + level.mapname + "_anim_func_pairs");
}