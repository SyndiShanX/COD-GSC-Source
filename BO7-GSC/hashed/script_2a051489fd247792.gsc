/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2a051489fd247792.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_livingworld.gsc;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\zm\livingworld\zm_sat_livingworld;

#namespace namespace_c997fb2cfb4bd8d2;

function private autoexec __init__system__() {
  system::register(#"hash_244f85c8ca75e29d", [#"zm_livingworld", #"hash_8b9768672340f2a3"], undefined, &function_db93089546ceb75d);
}

function function_db93089546ceb75d() {
  if(namespace_2304945b2f8bccb::function_cf77e4227ca435ff("SAT", "zm_sat_firefly")) {
    return;
  }

  while(!isDefined(level.var_1fcdd8ed8f961e97.script_funcs)) {
    waitframe();
  }

  anim_func_pairs = [];
  anim_func_pairs["sat_cin_zm_living_world_hung_arms_long_zmb"] = &zm_sat_livingworld::function_fdfab27bdcab98f;
  anim_func_pairs["sat_cin_zm_living_world_hung_arms_short_zmb"] = &zm_sat_livingworld::function_fdfab27bdcab98f;
  anim_func_pairs["sat_cin_zm_living_world_hung_neck_long_zmb"] = &zm_sat_livingworld::function_fdfab27bdcab98f;
  anim_func_pairs["sat_cin_zm_living_world_hung_neck_short_zmb"] = &zm_sat_livingworld::function_fdfab27bdcab98f;
  anim_func_pairs["sat_cin_zm_living_world_hung_arms_sign_zmb"] = &zm_sat_livingworld::function_fdfab27bdcab98f;
  anim_func_pairs["sat_cin_zm_living_world_hung_neck_sign_zmb"] = &zm_sat_livingworld::function_fdfab27bdcab98f;
  anim_func_pairs["sat_cin_zm_living_world_hung_arms_long_zmb_ai"] = &zm_sat_livingworld::function_d4e1a10c23c9b8fe;
  anim_func_pairs["sat_cin_zm_living_world_hung_arms_short_zmb_ai"] = &zm_sat_livingworld::function_d4e1a10c23c9b8fe;
  anim_func_pairs["sat_cin_zm_living_world_hung_neck_long_zmb_ai"] = &zm_sat_livingworld::function_d4e1a10c23c9b8fe;
  anim_func_pairs["sat_cin_zm_living_world_hung_neck_short_zmb_ai"] = &zm_sat_livingworld::function_d4e1a10c23c9b8fe;
  anim_func_pairs["sat_cin_zm_living_world_slumped_over_firefly_waitress"] = &function_91716bd0091068f8;
  anim_func_pairs["sat_cin_zm_living_world_slumped_over_firefly_mechanic"] = &function_91716bd0091068f8;
  anim_func_pairs["sat_cin_zm_living_world_slumped_over_firefly_trucker"] = &function_91716bd0091068f8;

  foreach(stringid, func in anim_func_pairs) {
    level.var_1fcdd8ed8f961e97.script_funcs[stringid] = func;
  }

  level._effect["zmb_eye_glow"] = loadfxasset("vfx_t10_gameplay_zm_ai_zai_base_eye");
  level utility::flag_set("init_" + level.mapname + "_anim_func_pairs");
}

function sat_cin_zm_living_world_slumped_over_zmb() {
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(1, undefined, undefined, undefined, 1, 1);
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1("sprint");
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);

  if(!self.isplaying) {
    foreach(ent in self.scene_ents["actors"]) {
      if(!isalive(ent) || !isai(ent)) {
        continue;
      }

      ent val::set("living_world", "collide_with_ai_allies");
    }
  }
}

function function_91716bd0091068f8() {
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(1, undefined, undefined, undefined, 1, 1, 1);
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1("sprint", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 1);
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);

  if(!self.isplaying) {
    foreach(ent in self.scene_ents["actors"]) {
      if(!isalive(ent) || !isai(ent)) {
        continue;
      }

      ent val::set("living_world", "collide_with_ai_allies");
    }
  }
}