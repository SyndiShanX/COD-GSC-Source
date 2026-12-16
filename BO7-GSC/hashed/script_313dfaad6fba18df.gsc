/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_313dfaad6fba18df.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_livingworld.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_ac007d931814042d;

function private autoexec __init__system__() {
  system::register(#"hash_e215c8dd7eac0adc", [#"zm_livingworld", #"hash_8b9768672340f2a3"], undefined, &function_b76eafaea5b369c);
}

function function_b76eafaea5b369c() {
  if(namespace_2304945b2f8bccb::function_cf77e4227ca435ff("SAT", "zm_sat_hornet")) {
    return;
  }

  while(!isDefined(level.var_1fcdd8ed8f961e97.script_funcs)) {
    waitframe();
  }

  anim_func_pairs = [];
  anim_func_pairs["sat_cin_zm_living_world_caged_03_zmb"] = &function_cfb58139dfdbfc7a;
  anim_func_pairs["sat_cin_zm_living_world_caged_05_zmb"] = &function_cfb57b39dfdbef48;
  anim_func_pairs["sat_cin_zm_living_world_caged_06_zmb"] = &function_cfb57e39dfdbf5e1;
  anim_func_pairs["sat_cin_zm_living_world_solo_eating_zmb_01"] = &function_1257c7fa22e647f1;

  foreach(stringid, func in anim_func_pairs) {
    level.var_1fcdd8ed8f961e97.script_funcs[stringid] = func;
  }

  level._effect["zmb_eye_glow"] = loadfxasset("vfx_t10_gameplay_zm_ai_zai_base_eye");
  level utility::flag_set("init_" + level.mapname + "_anim_func_pairs");
  setdvarifuninitialized(@ "hash_ea917e1597aab9a0", 1);
}

function function_cfb58139dfdbfc7a() {}

function function_cfb57b39dfdbef48() {}

function function_cfb57e39dfdbf5e1() {}

function private function_1257c7fa22e647f1() {
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1("sprint");
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(1, 650);
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);
}