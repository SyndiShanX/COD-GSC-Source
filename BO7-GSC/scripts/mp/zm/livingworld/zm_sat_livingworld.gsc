/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\livingworld\zm_sat_livingworld.gsc
************************************************************/

#using scripts\mp\zm\systems\zm_livingworld.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zm_sat_livingworld;

function private autoexec __init__system__() {
  system::register(#"hash_8b9768672340f2a3", #"zm_livingworld", undefined, &function_34260f13cbbfc8e3);
}

function function_34260f13cbbfc8e3() {
  if(namespace_2304945b2f8bccb::function_cf77e4227ca435ff("SAT")) {
    return;
  }

  while(!isDefined(level.var_1fcdd8ed8f961e97.script_funcs)) {
    waitframe();
  }

  anim_func_pairs = [];
  anim_func_pairs["test_ai_combat"] = &ai_combat;
  anim_func_pairs["sat_cin_zm_living_world_horde_fall_zmb"] = &sat_cin_zm_living_world_horde_fall_zmb;
  anim_func_pairs["sat_cin_zm_living_world_backseat_car_zmb_r"] = &function_5a7f951e41fc5ec;
  anim_func_pairs["sat_cin_zm_living_world_backseat_car_zmb_r" + "_pre_play"] = &function_9fee99e60a7c33d;
  anim_func_pairs["sat_cin_zm_living_world_backseat_car_zmb_l"] = &function_5a7f951e41fc5ec;
  anim_func_pairs["sat_cin_zm_living_world_backseat_car_zmb_l" + "_pre_play"] = &function_9fee99e60a7c33d;
  anim_func_pairs["sat_cin_zm_living_world_bodybag_zmb"] = &sat_cin_zm_living_world_bodybag_zmb;
  anim_func_pairs["sat_cin_zm_living_world_caught_zmb"] = &sat_cin_zm_living_world_caught_zmb;
  anim_func_pairs["sat_cin_zm_living_world_crushed_zmb"] = &sat_cin_zm_living_world_crushed_zmb;
  anim_func_pairs["sat_cin_zm_living_world_falling_zmb"] = &sat_cin_zm_living_world_falling_zmb;
  anim_func_pairs["sat_cin_zm_living_world_multi_eating_corpse_zmb"] = &sat_cin_zm_living_world_multi_eating_corpse_zmb;
  anim_func_pairs["sat_cin_zm_living_world_operation_table_zmb"] = &sat_cin_zm_living_world_operation_table_zmb;
  anim_func_pairs["sat_cin_zm_living_world_operation_table_chase_zmb"] = &sat_cin_zm_living_world_operation_table_chase_zmb;
  anim_func_pairs["sat_cin_zm_living_world_slumped_over_zmb"] = &sat_cin_zm_living_world_slumped_over_zmb;
  anim_func_pairs["sat_cin_zm_living_world_half_eaten_zmb"] = &sat_cin_zm_living_world_half_eaten_zmb;
  anim_func_pairs["sat_cin_zm_living_world_tube_break_out"] = &sat_cin_zm_living_world_tube_break_out;
  anim_func_pairs["sat_cin_zm_living_world_tube_dud"] = &sat_cin_zm_living_world_tube_dud;
  anim_func_pairs["sat_cin_zm_living_world_vermin_scare_jump_01"] = &function_8bebde32937f26;
  anim_func_pairs["sat_cin_zm_living_world_undr_low_obj_zmb"] = &sat_cin_zm_living_world_undr_low_obj_zmb;
  anim_func_pairs["sat_cin_zm_living_world_slumped_chair_zmb"] = &sat_cin_zm_living_world_slumped_chair_zmb;
  anim_func_pairs["sat_cin_zm_living_world_hung_arms_long_zmb"] = &function_fdfab27bdcab98f;
  anim_func_pairs["sat_cin_zm_living_world_hung_arms_short_zmb"] = &function_fdfab27bdcab98f;
  anim_func_pairs["sat_cin_zm_living_world_hung_neck_long_zmb"] = &function_fdfab27bdcab98f;
  anim_func_pairs["sat_cin_zm_living_world_hung_neck_short_zmb"] = &function_fdfab27bdcab98f;
  anim_func_pairs["sat_cin_zm_living_world_hung_arms_sign_zmb"] = &function_fdfab27bdcab98f;
  anim_func_pairs["sat_cin_zm_living_world_hung_neck_sign_zmb"] = &function_fdfab27bdcab98f;
  anim_func_pairs["sat_cin_zm_living_world_hung_arms_long_zmb_ai"] = &function_d4e1a10c23c9b8fe;
  anim_func_pairs["sat_cin_zm_living_world_hung_arms_short_zmb_ai"] = &function_d4e1a10c23c9b8fe;
  anim_func_pairs["sat_cin_zm_living_world_hung_neck_long_zmb_ai"] = &function_d4e1a10c23c9b8fe;
  anim_func_pairs["sat_cin_zm_living_world_hung_neck_short_zmb_ai"] = &function_d4e1a10c23c9b8fe;

  foreach(stringid, func in anim_func_pairs) {
    level.var_1fcdd8ed8f961e97.script_funcs[stringid] = func;
  }

  level._effect["zmb_eye_glow"] = loadfxasset("vfx_t10_gameplay_zm_ai_zai_base_eye");
  level utility::flag_set("init_" + getprojectname() + "_anim_func_pairs");
}

function ai_combat() {}

function sat_cin_zm_living_world_horde_fall_zmb() {
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05();
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1();
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);
}

function function_9fee99e60a7c33d() {
  self.scene_root callback::add("on_agent_align_entity", &function_434d11e9dbbd1882, self);
}

function function_434d11e9dbbd1882(sparams, var_23c2913362468818) {
  tag = "tag_body_animate";
  car = var_23c2913362468818.var_58e6c0d1fd24de83[0];

  if(isDefined(car) && car tagexists(tag)) {
    var_13d60e5f54c6db7 = spawnStruct();
    var_13d60e5f54c6db7.alignent = car;
    var_13d60e5f54c6db7.aligntag = tag;
    origin = car gettagorigin(tag, 1);
    angles = car gettagangles(tag, 1);
    var_13d60e5f54c6db7.origin = origin;
    var_13d60e5f54c6db7.angles = angles;
    sparams.entity.var_13d60e5f54c6db7 = var_13d60e5f54c6db7;
  }
}

function function_5a7f951e41fc5ec() {
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(undefined, 1, undefined, 0, 1, 1);
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1(undefined, 1, undefined, undefined, undefined, undefined, 1);
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);

  if(self.isplaying) {
    return;
  }

  foreach(ent in self.scene_ents["actors"]) {
    if(!isalive(ent) || !isai(ent)) {
      continue;
    }

    ent function_7f8988ce63c1623d(0);
    ent val::set("living_world", "collide_with_ai_allies");
    ent val::set("living_world", "force_show_healthbar_distance");
  }
}

function sat_cin_zm_living_world_bodybag_zmb() {
  var_babc1a0cae37ad9a = level.mapname == "zm_sat_core_features";
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(undefined, undefined, undefined, var_babc1a0cae37ad9a);
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1(undefined, 1);
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);
}

function sat_cin_zm_living_world_caught_zmb() {
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(undefined, 1, undefined, undefined, 1, 1);
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1();
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);
  ents = self.scene_root scene::get_entities();

  if(self.isplaying) {
    return;
  }

  foreach(zombie in ents) {
    if(!isalive(zombie) || !isagent(zombie)) {
      continue;
    }

    zombie zombie_utils::function_dfae6a5bd222c586(&function_da786cbe9fe463b);
  }
}

function private function_da786cbe9fe463b(sparams) {
  if(isDefined(sparams.einflictor) && isDefined(level.rockablecars.cars) && sparams.einflictor utility::function_de1f80d93273abf5() && arraycontains(level.rockablecars.cars, sparams.einflictor)) {
    return self.health;
  }

  return sparams.idamage;
}

function sat_cin_zm_living_world_crushed_zmb() {
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(undefined, 1, undefined, undefined, 1, 1);
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1();
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);
  ents = self.scene_root scene::get_entities();

  foreach(ent in ents) {
    if(!isalive(ent) || !isagent(ent)) {
      continue;
    }

    if(!self.isplaying) {
      var_dbcf4b052318750d = ["right_leg", "left_leg", "right_arm", "left_arm", "both_arms", "head"];
      ent namespace_2304945b2f8bccb::function_fbbc42d14f371113(50, 30, var_dbcf4b052318750d);
      ent zombie_utils::function_dfae6a5bd222c586(&function_9bd539d0aad87e91);
      ent val::set("living_world", "collide_with_ai_allies", 0);
      continue;
    }

    if(!self.var_c0993ffe04a4ad27) {
      continue;
    }

    var_dbcf4b052318750d = ["right_leg", "left_leg", "right_arm", "left_arm", "both_arms", "head"];
    ent namespace_2304945b2f8bccb::function_fbbc42d14f371113(100, 30, var_dbcf4b052318750d);
    ent val::reset("living_world", "collide_with_ai_allies");
  }
}

function private function_9bd539d0aad87e91(sparams) {
  if(isDefined(sparams.einflictor) && isDefined(level.rockablecars.cars) && sparams.einflictor utility::function_de1f80d93273abf5() && arraycontains(level.rockablecars.cars, sparams.einflictor)) {
    return self.health;
  }

  return sparams.idamage;
}

function sat_cin_zm_living_world_falling_zmb() {
  ents = self.scene_root scene::get_entities();
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05();
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1("sprint");
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);
}

function sat_cin_zm_living_world_multi_eating_corpse_zmb() {
  ents = self.scene_root scene::get_entities();

  if(!self.isplaying) {
    scenarios = [];

    foreach(ent in ents) {
      if(ent.sceneobjectdata.sceneobject.variant_object.name == "Actor 3") {
        scenarios["eaten_zombie_died"] = [ent];
        ent.health = int(ent.maxhealth * 0.05);
        self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1("sprint", undefined, undefined, ent);
        ent val::set("living_world", "allow_give_point", 0);
      } else if(ent.sceneobjectdata.sceneobject.variant_object.name == "Actor 1") {
        scenarios["zombie1_eating_died"] = [ent];
      } else if(ent.sceneobjectdata.sceneobject.variant_object.name == "Actor 2") {
        scenarios["zombie2_eating_died"] = [ent];
      }

      self.var_2d6cf50c52a5088b = [scenarios];
    }

    self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(1, 650);
  }

  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);
}

function sat_cin_zm_living_world_operation_table_zmb() {
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(1, undefined, undefined, undefined, 1, 1);
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1(undefined, 1);
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);
  ents = self.scene_root scene::get_entities();

  if(!self.isplaying) {
    scenarios = [];

    foreach(ent in ents) {
      if(isalive(ent) && isagent(ent)) {
        scenarios["zombie_died"] = [ent];
        self.var_2d6cf50c52a5088b = [scenarios];
        ent.var_1dee334bf7b8a2d9 = 1;
      }
    }
  }
}

function sat_cin_zm_living_world_operation_table_chase_zmb() {
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(1, undefined, undefined, undefined, 1);
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1("sprint");
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);
  ents = self.scene_root scene::get_entities();

  if(!self.isplaying) {
    foreach(ent in ents) {
      if(isalive(ent) && isagent(ent)) {
        ent.var_1dee334bf7b8a2d9 = 1;
      }
    }
  }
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

function sat_cin_zm_living_world_half_eaten_zmb() {
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(1, undefined, undefined, undefined, 1, 1);
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1("sprint", undefined, undefined, undefined, undefined, undefined, 0);
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);

  if(!self.isplaying) {
    foreach(ent in self.scene_ents["actors"]) {
      if(!isalive(ent) || !isai(ent)) {
        continue;
      }

      var_dbcf4b052318750d = ["right_arm", "left_arm", "both_arms", "head"];
      ent namespace_2304945b2f8bccb::function_fbbc42d14f371113(100, 30, var_dbcf4b052318750d);
      ent val::set("living_world", "collide_with_ai_allies");
    }
  }
}

function sat_cin_zm_living_world_tube_break_out() {
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(undefined, undefined, undefined, 0, 0, 0, 1);
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1("sprint", undefined, &function_6d39262410171ff7, undefined, 1);
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);
  function_a0e8719e37d1d85b();
  ents = self.scene_root scene::get_entities();

  foreach(ent in ents) {
    if(!isalive(ent) || !isai(ent)) {
      continue;
    }

    if(self.isplaying) {
      ent.var_dfe404a5b854dd0c = 0;
      continue;
    }

    ent.var_dfe404a5b854dd0c = 1;
    thread function_bc93b233cebdb2d8(ent);
    thread function_9e6ff26f7106a0aa();
    self.var_216f72eb6fa4980d = &function_15556c470e4b397b;
  }
}

function function_15556c470e4b397b() {
  self endon(#"isplaying");
  self endon(#"hash_52e912adb17895f1");

  if(self.script_parameters == "or") {
    utility::function_bcfbbdb86d349f29(self.wait_array);
  } else {
    utility::function_c8aa9ca39ac53bd0(self.wait_array);
  }

  ent = self.scene_ents["actors"][0];

  if(isalive(ent)) {
    ent waittill(#"end_of_anim");
  }
}

function private function_9e6ff26f7106a0aa() {
  self waittill(#"isplaying");
  var_41ca997f3608b240 = utility::function_6f5d2e1f1ff70482(gettime());
  var_5bc1f77cd9cc9277 = utility::function_6f5d2e1f1ff70482(gettime());

  while(true) {
    if(!isDefined(self.var_3c9d8ba4bf8799f9.var_31ea6b340c1bc75a)) {
      break;
    }

    var_b663fc67159f514d = self.var_3c9d8ba4bf8799f9.var_31ea6b340c1bc75a getscriptablepartstate("base", 1);

    if(var_b663fc67159f514d == "crack") {
      break;
    }

    time = utility::function_6f5d2e1f1ff70482(gettime());

    if(var_41ca997f3608b240 - time < 3) {
      var_41ca997f3608b240 = utility::function_6f5d2e1f1ff70482(gettime());
      playrumbleonposition("zm_ap_machine_rumble", self.var_3c9d8ba4bf8799f9.origin);
    }

    if(var_5bc1f77cd9cc9277 - time < 3) {
      earthquake(0.12, 1.5, self.var_3c9d8ba4bf8799f9.origin, 300);
    }

    wait 0.5;
  }
}

function private function_6d39262410171ff7(ent) {
  level endon(#"game_ended");
  self endon(#"death");
  ent endon(#"death");
  self endon(#"hash_52e912adb17895f1");
  ent waittill(#"break_tube");
  ent val::reset("living_world", "play_ambient_vo");
  ent val::reset("living_world", "allow_vo");
}

function private function_a0e8719e37d1d85b() {
  if(self.isplaying) {
    return;
  }

  if(!isDefined(level.var_1fcdd8ed8f961e97.var_9ce77efda696d2d9)) {
    var_d9a9c505923bd537 = utility::getStructArray("lw_tube", "script_noteworthy");
    var_55d46bbae04b1a55 = getentitylessscriptablearray("lw_tube", #script_noteworthy);
    level.var_1fcdd8ed8f961e97.var_9ce77efda696d2d9 = arraycombine(var_d9a9c505923bd537, var_55d46bbae04b1a55);

    for(i = 0; i < level.var_1fcdd8ed8f961e97.var_9ce77efda696d2d9.size; i++) {
      var_3c9d8ba4bf8799f9 = level.var_1fcdd8ed8f961e97.var_9ce77efda696d2d9[i];

      if(var_3c9d8ba4bf8799f9 utility::function_de1f80d93273abf5()) {
        var_3c9d8ba4bf8799f9.mdl = var_3c9d8ba4bf8799f9;
      } else {
        var_3c9d8ba4bf8799f9.mdl = spawnscriptable("t10_zm_ap_machine", var_3c9d8ba4bf8799f9.origin, var_3c9d8ba4bf8799f9.angles);
      }

      var_3c9d8ba4bf8799f9.var_31ea6b340c1bc75a = spawnscriptable("t10_zm_ap_machine_glass", var_3c9d8ba4bf8799f9.origin, var_3c9d8ba4bf8799f9.angles);
      var_3c9d8ba4bf8799f9.mdl setscriptablepartstate("base", "base");
      var_3c9d8ba4bf8799f9.var_31ea6b340c1bc75a setscriptablepartstate("base", "base");
      var_3c9d8ba4bf8799f9.var_5a1a398d91b8b400 = i;
    }
  }

  if(!isDefined(self.var_3c9d8ba4bf8799f9)) {
    self.var_3c9d8ba4bf8799f9 = utility::getStruct(self.target2, "targetname");

    if(!isDefined(self.var_3c9d8ba4bf8799f9)) {
      [self.var_3c9d8ba4bf8799f9] = getentitylessscriptablearray(self.target2, #targetname);
    }

    var_562ec0674b1c118e = self.var_e470bfcb4e99da5f["living_world_swap_no_spawned"];

    if(isDefined(var_562ec0674b1c118e)) {
      foreach(info_struct in var_562ec0674b1c118e) {
        if(!isDefined(info_struct.mdl) || info_struct.var_2f54aeaff63fbdee) {
          continue;
        }

        info_struct.mdl.origin += (8, 8, 0);
      }
    }
  }

  if(isDefined(self.var_3c9d8ba4bf8799f9.mdl)) {
    self.var_3c9d8ba4bf8799f9.mdl utility::function_7c10ea82c1e305b8("fx", "on");
  }

  foreach(a_ents in self.scene_ents) {
    foreach(ent in a_ents) {
      if(!isDefined(ent)) {
        continue;
      }

      ent.var_dfe404a5b854dd0c = 1;
      ent.var_2902ca09e32bd7d8 = 1;
      ent val::set("living_world", "damage", 0);
      ent val::set("living_world", "death", 0);
      ent val::set("living_world", "allow_dismember", 0);
    }
  }
}

function function_bc93b233cebdb2d8(ent) {
  self notify(#"hash_edfd63e7a0ecf19a");
  self endon(#"hash_edfd63e7a0ecf19a");
  level endon(#"game_ended");
  self endon(#"death");
  ent endon(#"death");
  self endon(#"hash_52e912adb17895f1");

  if(isDefined(self.var_3c9d8ba4bf8799f9.mdl)) {
    self.var_3c9d8ba4bf8799f9.mdl utility::function_7c10ea82c1e305b8("base", "base");
  }

  if(isDefined(self.var_3c9d8ba4bf8799f9.var_31ea6b340c1bc75a)) {
    self.var_3c9d8ba4bf8799f9.var_31ea6b340c1bc75a utility::function_7c10ea82c1e305b8("base", "base");
  }

  self waittill(#"isplaying");

  if(isDefined(self.var_3c9d8ba4bf8799f9.mdl)) {
    self.var_3c9d8ba4bf8799f9.mdl utility::function_7c10ea82c1e305b8("fx", "off");
  }

  ent waittill(#"crack_tube");

  foreach(water in self.scene_ents["props"]) {
    water delete();
  }

  foreach(var_e0a4554578922340 in self.scene_ents["actors"]) {
    if(!isalive(var_e0a4554578922340) || !isai(var_e0a4554578922340)) {
      continue;
    }

    var_e0a4554578922340 val::set("living_world", "damage", 1);
    var_e0a4554578922340 val::set("living_world", "death", 1);
    var_e0a4554578922340 val::set("living_world", "allow_dismember", 1);
    var_e0a4554578922340.var_2902ca09e32bd7d8 = 0;
  }

  if(isDefined(self.var_3c9d8ba4bf8799f9.var_31ea6b340c1bc75a)) {
    self.var_3c9d8ba4bf8799f9.var_31ea6b340c1bc75a utility::function_7c10ea82c1e305b8("base", "crack");
  }

  ent waittill(#"break_tube");

  if(!isDefined(self.var_3c9d8ba4bf8799f9)) {
    return;
  }

  spawnmayhem("living_world_mayhem_" + self.var_3c9d8ba4bf8799f9.var_5a1a398d91b8b400, "vfx_mayh_sat_zm_ap_machine_main_glass", self.var_3c9d8ba4bf8799f9.origin, self.var_3c9d8ba4bf8799f9.angles);
  self.var_3c9d8ba4bf8799f9.mayhem = "living_world_mayhem_" + self.var_3c9d8ba4bf8799f9.var_5a1a398d91b8b400;
  playmayhem(self.var_3c9d8ba4bf8799f9.mayhem);
  self.var_3c9d8ba4bf8799f9.var_31ea6b340c1bc75a utility::function_7c10ea82c1e305b8("base", "dam");
  self.var_3c9d8ba4bf8799f9.mdl utility::function_7c10ea82c1e305b8("base", "dam");
  wait 1;
  killmayhem(self.var_3c9d8ba4bf8799f9.mayhem);
  self.var_3c9d8ba4bf8799f9.mayhem = undefined;
}

function sat_cin_zm_living_world_tube_dud() {
  function_a0e8719e37d1d85b();

  foreach(prop in self.scene_ents["props"]) {
    if(!isDefined(prop) || !prop tagexists("tag_eye_glow_ri") || !prop tagexists("tag_eye_glow_le")) {
      continue;
    }

    var_dfd8429deb9ee0f0 = prop gettagorigin("tag_eye_glow_ri");
    var_3afcda951fb8406a = prop gettagorigin("tag_eye_glow_le");
    playFX(level._effect["zmb_eye_glow"], var_dfd8429deb9ee0f0);
    playFX(level._effect["zmb_eye_glow"], var_3afcda951fb8406a);
  }
}

function function_8bebde32937f26() {
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05();
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1();
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);
}

function sat_cin_zm_living_world_undr_low_obj_zmb() {
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(1, undefined, undefined, undefined, 1, 1);
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1("sprint", undefined, undefined, undefined, undefined, undefined, 0);
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);

  if(!self.isplaying) {
    foreach(ent in self.scene_ents["actors"]) {
      if(!isalive(ent) || !isai(ent)) {
        continue;
      }

      var_dbcf4b052318750d = ["right_arm", "left_arm", "both_arms", "head"];
      ent namespace_2304945b2f8bccb::function_fbbc42d14f371113(100, 30, var_dbcf4b052318750d);
      ent val::set("living_world", "collide_with_ai_allies");
    }
  }
}

function sat_cin_zm_living_world_slumped_chair_zmb() {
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

function function_fdfab27bdcab98f() {
  var_babc1a0cae37ad9a = level.mapname == "zm_sat_core_features";
  prop = self.scene_ents["props"][0];
  prop.var_7ee152b43c7188e1 = !self.isplaying;
  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(undefined, undefined, undefined, var_babc1a0cae37ad9a);
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1(undefined, 1);
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);
}

function function_d4e1a10c23c9b8fe() {
  ent = self.scene_ents["actors"][0];
  var_1a35366088824128 = self.scene_ents["props"][0];

  if(!self.isplaying && isalive(ent) && isai(ent)) {
    ent val::set("living_world", "collide_with_ai_allies");
  }

  self.var_977ad303975b0292 = namespace_2304945b2f8bccb::function_4e0281a19a4c0b05(1, undefined, undefined, undefined, 1);
  self.var_9cba5668d77d088e = namespace_2304945b2f8bccb::function_f12923e6c991f0f1("sprint");
  namespace_2304945b2f8bccb::function_2976dc572653be5e(self.var_977ad303975b0292, self.var_9cba5668d77d088e);

  if(self.isplaying && isalive(ent) && isai(ent) && !ent utility::ent_flag("ent_scene_death_anim_playing")) {
    shot_length = self.scene_root scene::function_b3c7b792a7a154fa("action");
    wait shot_length;

    if(isalive(ent) && isai(ent) && !ent utility::ent_flag("ent_scene_death_anim_playing")) {
      function_32ee02d1fe9a37e8(ent, var_1a35366088824128);
    }
  }
}

function private function_32ee02d1fe9a37e8(ent, var_1a35366088824128) {
  level endon(#"game_ended");
  self endon(#"death", #"hash_52e912adb17895f1");
  ent endon(#"death");
  var_54c853117a639449 = self.encounterstruct.scenebundle == "sat_cin_zm_living_world_hung_arms_long_zmb_ai" || self.encounterstruct.scenebundle == "sat_cin_zm_living_world_hung_arms_short_zmb_ai";

  if(var_54c853117a639449) {
    var_dbcf4b052318750d = ["right_leg", "left_leg", "both_legs", "both_arms", "head"];
  } else {
    var_dbcf4b052318750d = ["right_leg", "left_leg", "both_legs", "left_arm", "right_arm", "both_arms"];
  }

  ent callback::add("pre_killed_body_cloned", &function_5aefb434d40e1891, self);
  ent callback::add("killed_body_cloned", &function_5aefb434d40e1891, self);
  ent utility::ent_flag_set("stop_dismember_headless_dot");
  ent val::reset("living_world", "allow_dismember");
  ent namespace_2304945b2f8bccb::function_fbbc42d14f371113(100, 0, var_dbcf4b052318750d);
  ent animmode("gravity_off_nav");
  self.scene_root utility::delaythread(0.2, &scene::stop);

  while(isDefined(self.scene_root.scenedata)) {
    waitframe();
  }

  if(var_1a35366088824128) {
    var_1a35366088824128 delete();
  }

  ent animmode("gravity_off_nav");
  ent thread zombie_knockdown::function_6fc167d4a3590991(ent.origin);

  if(!var_54c853117a639449) {
    ent utility::delaythread(5, &utility::ent_flag_clear, "stop_dismember_headless_dot");
  }
}

function private function_5aefb434d40e1891(sparams, var_650afee77554228c) {
  if(!self.var_75df36ef28a0d2cc) {
    return;
  }

  var_23c2913362468818 = var_650afee77554228c;

  if(!namespace_2304945b2f8bccb::function_1d0b3d1864dce638(var_23c2913362468818)) {
    return;
  }

  self animmode("zonly_physics");
  self.ragdollhitloc = "torso_lower";
  self.do_immediate_ragdoll = 1;
  self.forceragdollimmediate = 1;
  self.noragdoll = 0;
  self.script_noragdoll = 0;
  self.var_fd5c989cd241b6c4 = 0;
  self.disabledeathorient = 0;
  self.var_fd5c989cd241b6c4 = 0;

  if(sparams.body) {
    callback::remove("killed_body_cloned", &function_5aefb434d40e1891, var_23c2913362468818);
    return;
  }

  callback::remove("pre_killed_body_cloned", &function_5aefb434d40e1891, var_23c2913362468818);
}