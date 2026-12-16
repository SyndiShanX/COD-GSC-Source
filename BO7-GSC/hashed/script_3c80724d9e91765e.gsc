/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3c80724d9e91765e.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\zm_rabbithole.gsc;
#using script_37a945f9ae16cee7;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_a72c9984cf759b0c;

function private autoexec __init__system__() {
  system::register(#"hash_c89da896e812b4a0", #"zm_quest", undefined, &function_b6be002ded91274c);
}

function private function_b6be002ded91274c() {
  level thread namespace_128f3789a284c822::function_1c6c02f0af873754();

  if(!getdvarint(@ "hash_4564bbcd614eb648", 0)) {
    return;
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  level callback::add(#"player_connect", &on_player_connect);

  if(!getdvarint(@ "hash_7ae1c9d5cf785e78", 0)) {
    level utility::flag_wait_or_timeout("rh_validation_set", 120);
  }

  if(!level.var_addeeb62309a41c6 && !getdvarint(@ "hash_7ae1c9d5cf785e78", 0)) {
    return;
  }

  level thread namespace_128f3789a284c822::function_5b9514e060bb4725();
  level utility::flag_wait("zm_quest_initialized");
  level.var_e87f42b5778942d5 = zm_quest::get_quest(#"hash_c89da896e812b4a0");
  level._effect["bear_game_intro"] = loadfxasset("vfx_sat_mantis_bunny_spawn_in_blue");
  level._effect["bear_game_idle"] = loadfxasset("vfx_sat_mantis_bunny_glow_blue");
  level._effect["bear_game_grabbed"] = loadfxasset("vfx_sat_mantis_bunny_glow_blue_grab");
  level._effect["bear_pieces_glow"] = loadfxasset("vfx_sat_mantis_toy_pieces_glow");
  level._effect["bear_disappear"] = loadfxasset("vfx_t10_levels_zm_quartz_animal_hunt_interaction_ee");
  level._effect["bear_combine"] = loadfxasset("vfx_t10_levels_zm_quartz_animal_hunt_puff_big_ee");
  level._effect["wallbuy_1_to_2"] = loadfxasset("vfx_sat_zm_mantis_wall_buy_sketch_dissolve_transition_1_to_2");
  level._effect["wallbuy_2_to_3"] = loadfxasset("vfx_sat_zm_mantis_wall_buy_sketch_dissolve_transition_2_to_3");
  level._effect["question_to_key"] = loadfxasset("vfx_sat_zm_mantis_wall_buy_sketch_dissolve_transition_4_to_5");
  level._effect["key_to_nothing"] = loadfxasset("vfx_sat_zm_mantis_wall_buy_sketch_dissolve_transition_5_to_nothing");
  level._effect["lock_disappear"] = loadfxasset("vfx_sat_mantis_wallbuy_lock_disappear");
  zm_quest::register_quest_step(#"hash_c89da896e812b4a0", #"hash_f397e88a8297bc42", &setup_step_1, &function_61e5b348e99af311);
  level utility::flag_wait("super_ee_save_check");
  level utility::flag_wait("scriptables_ready");

  if(level.var_e8b776e9698cb857) {
    level utility::flag_set("rh_to_pic");
    return;
  }

  level thread function_6f7e2f544f9e0860();
  level thread function_c5251e46efb50068();
  level callback::add("zm_exfil_success", &function_2ad62ff5a4a3948c);

  level thread function_40dd0c8bd0bc8928();
}

function private function_3b3939c23f957c26() {}

function setup_step_1(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {}

  level utility::flag_wait("rh_mantis_complete");
}

function function_61e5b348e99af311(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {}
}

function private on_player_connect(params) {
  if(zm_save::function_1dda3554974a999e()) {
    if(self.var_e8b776e9698cb857) {
      level.var_e8b776e9698cb857 = 1;
    }
  }

  level utility::flag_set("super_ee_save_check");
}

function function_6f7e2f544f9e0860() {
  level endon(#"game_ended");
  var_cd334f10192877a1 = utility::getStruct("piano", "targetname");
  var_cb604c7ea19b3454 = spawnscriptable(%"hash_2b5ee14532d8209c", var_cd334f10192877a1.origin, var_cd334f10192877a1.angles);
  var_cb604c7ea19b3454 utility::function_7c10ea82c1e305b8("model", "1");
  var_cb604c7ea19b3454.interact = interaction::register_interact(var_cd334f10192877a1.origin - (0, 0, 5), 70, &function_cfe3a85e531eb190, &function_732f09a1ca1c96e0);
  var_cb604c7ea19b3454.interact.var_5407670c3d5c194d = var_cb604c7ea19b3454;
  level utility::flag_wait("rh_scrib_del");
  var_cb604c7ea19b3454.interact = interaction::register_interact(var_cd334f10192877a1.origin + (-15, 0, -20), 80, &function_6582c2df8f6c916f, &function_b87662a0b13ca369);
  var_cb604c7ea19b3454.interact.var_5407670c3d5c194d = var_cb604c7ea19b3454;
}

function function_cfe3a85e531eb190(player) {
  level utility::flag_set("rh_scrib_del");
  level thread function_5c9ec256f19d5b77();
  playworldsound(self.var_5407670c3d5c194d.origin, #"hash_6ce2f458f812318d");
  self.var_5407670c3d5c194d utility::function_7c10ea82c1e305b8("model", "2");
  self delete();
}

function function_732f09a1ca1c96e0(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_6582c2df8f6c916f(player) {
  if(level utility::flag("rh_key_ob") && !level utility::flag("rh_b_unlocked")) {
    level utility::flag_set("rh_b_unlocked");
    level utility::flag_set("rh_b_ob");
    var_cd334f10192877a1 = utility::getStruct("piano", "targetname");

    if(isDefined(var_cd334f10192877a1)) {
      playworldsound(var_cd334f10192877a1.origin, #"hash_904eb5f962cb8eaa");
    }

    level thread function_27fd9f6c0efa3834(self.var_5407670c3d5c194d);
    var_6c980fe869d70d50 = spawnscriptable(%"hash_55d399db0b3046d1", self.var_5407670c3d5c194d.origin, self.var_5407670c3d5c194d.angles);
    var_6c980fe869d70d50 utility::function_7c10ea82c1e305b8("model_2", "1");
    wait 2.3;
    level thread function_a453e127ce0ece1c();
    self delete();
  }
}

function function_27fd9f6c0efa3834(scriptable) {
  wait 0.2;
  scriptable utility::function_7c10ea82c1e305b8("model", "3");
  wait 2.6;
  scriptable utility::function_7c10ea82c1e305b8("model", "off");
}

function function_b87662a0b13ca369(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_a453e127ce0ece1c() {
  level.var_39f38e8bf3535799 = namespace_128f3789a284c822::function_d902352298809623("bb_gun_1");
  var_9c82054ccfb2ef68 = utility::getStruct("bb_gun_2", "targetname");
  var_7934b592cd82daa5 = utility::getStruct("bb_gun_3", "targetname");
  wait 1;
  a_players = getplayersinradius(var_7934b592cd82daa5.origin, 80);

  foreach(player in a_players) {
    var_a160ade2cb0107d4 = vectorNormalize(player.origin - var_7934b592cd82daa5.origin);
    player knockback(var_a160ade2cb0107d4, 100, 1);
  }

  level.var_39f38e8bf3535799 moveTo(var_9c82054ccfb2ef68.origin, 1.5, 0.5, 0.5);
  level.var_39f38e8bf3535799 waittill(#"movedone");
  level.var_39f38e8bf3535799 moveTo(var_7934b592cd82daa5.origin, 1.5, 0.5, 0.5);
  level.var_39f38e8bf3535799 waittill(#"movedone");
  a_players = getplayersinradius(var_7934b592cd82daa5.origin, 70);

  foreach(player in a_players) {
    var_a160ade2cb0107d4 = vectorNormalize(player.origin - var_7934b592cd82daa5.origin);
    player knockback(var_a160ade2cb0107d4, 50, 1);
  }

  level thread namespace_128f3789a284c822::function_b422525417f4cda2();
  level.var_39f38e8bf3535799 namespace_128f3789a284c822::function_7ac6524b2a12bd6c();
}

function function_5c9ec256f19d5b77() {
  var_cd334f10192877a1 = utility::getStruct("phone", "targetname");
  playworldsound(var_cd334f10192877a1.origin, #"hash_6ce2f458f812318d");
  level.var_2aff4d3cf1b56139 = utility::spawn_model("sat_zm_toy_chest_wallbuy_04", var_cd334f10192877a1.origin, var_cd334f10192877a1.angles);
  level.var_b4b834e2a70ca118 = utility::spawn_model("sat_zm_toy_chest_wallbuy_05", var_cd334f10192877a1.origin, var_cd334f10192877a1.angles);
  level.var_e7403fb559710eb = interaction::register_interact(var_cd334f10192877a1.origin + (15, 0, 15), 70, &function_30b50a8fa9443670, &function_dec199faf872dd00);

  foreach(player in level.players) {
    level.var_b4b834e2a70ca118 hidefromplayer(player);
    player thread function_9420aaf9ba34689f();
  }
}

function function_9420aaf9ba34689f() {
  level endon(#"game_ended");
  level endon(#"rh_key_ob");
  trigger = getEnt("rh_t_1", "targetname");

  while(true) {
    trigger waittill(#"trigger");

    if(isPlayer(self) && isDefined(self.var_955518e3fd692fbd)) {
      if(isDefined(level.var_b4b834e2a70ca118) && isDefined(level.var_2aff4d3cf1b56139)) {
        level.var_2aff4d3cf1b56139 hidefromplayer(self);
        level.var_b4b834e2a70ca118 showtoplayer(self);
      }

      if(!utility::ent_flag("rh_can_see_k")) {
        playworldsound(level.var_b4b834e2a70ca118.origin, #"hash_6ce2f458f812318d", self);
        utility::ent_flag_set("rh_can_see_k");
      }
    } else if(isPlayer(self) && !isDefined(self.var_955518e3fd692fbd)) {
      if(isDefined(level.var_b4b834e2a70ca118) && isDefined(level.var_2aff4d3cf1b56139)) {
        level.var_b4b834e2a70ca118 hidefromplayer(self);
        level.var_2aff4d3cf1b56139 showtoplayer(self);
      }

      if(utility::ent_flag("rh_can_see_k")) {
        playworldsound(level.var_2aff4d3cf1b56139.origin, #"hash_6ce2f458f812318d", self);
        utility::ent_flag_clear("rh_can_see_k");
      }
    }

    waitframe();
  }
}

function function_30b50a8fa9443670(player) {
  if(level utility::flag("rh_key_ob")) {
    return;
  }

  if(player utility::ent_flag("rh_can_see_k")) {
    level notify(#"rh_key_ob");
    level utility::flag_set("rh_key_ob");
    playworldsound(level.var_b4b834e2a70ca118.origin, #"hash_80695bc33e1db591");
    playFX(utility::getfx("key_to_nothing"), level.var_2aff4d3cf1b56139.origin, anglesToForward(level.var_2aff4d3cf1b56139.angles));
    level.var_b4b834e2a70ca118 delete();
    wait 1;
    level.var_2aff4d3cf1b56139 delete();
    player utility::ent_flag_clear("rh_can_see_k");
    self delete();
  }
}

function function_dec199faf872dd00(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_d58fcfa7d4dcce79() {}

function function_c5251e46efb50068() {
  level endon(#"game_ended");
  level utility::flag_wait("rh_b_ob");
  level.var_27febd437e92e592 = utility::getStructArray("tiger", "targetname");
  var_a1ecc253c1ddca05 = utility::getStructArray("lion", "targetname");

  if(!isDefined(var_a1ecc253c1ddca05) || var_a1ecc253c1ddca05.size == 0) {
    return;
  }

  var_a1ecc253c1ddca05 = arrayrandomize(var_a1ecc253c1ddca05);
  spawn_count = 3;
  level.var_fc8b96c8046cc07b = [];
  level.var_a9cf4d38ebeea6cd = 0;
  level.var_e766fedb34dc3a40 = [];
  var_6ed88596d5541378 = ["pink::t10_zm_magic_box_bunny_leg_rt", "pink::t10_zm_magic_box_bunny_head", "pink::t10_zm_magic_box_bunny_torso"];

  for(i = 0; i < spawn_count; i++) {
    spawn_struct = var_a1ecc253c1ddca05[i];
    var_4dba96ec463ad493 = utility::spawn_model(var_6ed88596d5541378[i], spawn_struct.origin, spawn_struct.angles);
    var_4dba96ec463ad493.var_4175116561e3d3ed = var_6ed88596d5541378[i];
    level thread function_aa5660b12328a4f2(var_4dba96ec463ad493);

    if(isDefined(var_4dba96ec463ad493)) {
      var_4dba96ec463ad493.script_noteworthy = spawn_struct.script_noteworthy;
      var_4dba96ec463ad493.spawn_struct = spawn_struct;
      level.var_fc8b96c8046cc07b[level.var_fc8b96c8046cc07b.size] = var_4dba96ec463ad493;
    }
  }

  trigger_array = getEntArray("t_lion", #targetname);

  if(isDefined(trigger_array)) {
    foreach(trigger in trigger_array) {
      foreach(toy in level.var_fc8b96c8046cc07b) {
        if(toy.script_noteworthy == trigger.script_noteworthy) {
          trigger thread function_4c4e0274e520a0fb();
        }
      }
    }
  }

  level.var_31c1f72e160872d8 = [];
  var_4fb5c9fb70b8f956 = utility::getStructArray("cat", "targetname");

  foreach(struct in var_4fb5c9fb70b8f956) {
    if(struct.script_noteworthy == "arm_l") {
      var_fef6328351d5bd5e = utility::spawn_model("pink::t10_zm_magic_box_bunny_arm_lft", struct.origin, struct.angles);
    } else if(struct.script_noteworthy == "arm_r") {
      var_fef6328351d5bd5e = utility::spawn_model("pink::t10_zm_magic_box_bunny_arm_rt", struct.origin, struct.angles);
    } else if(struct.script_noteworthy == "leg_l") {
      var_fef6328351d5bd5e = utility::spawn_model("pink::t10_zm_magic_box_bunny_leg_lft", struct.origin, struct.angles);
    }

    level thread function_aa5660b12328a4f2(var_fef6328351d5bd5e);
    level.var_31c1f72e160872d8[level.var_31c1f72e160872d8.size] = var_fef6328351d5bd5e;
  }
}

function function_aa5660b12328a4f2(ent) {
  var_7709eaaa7c95647d = spawnscriptable(%"hash_108e3e6b1aab692d", ent.origin, ent.angles);
  var_7709eaaa7c95647d utility::function_7c10ea82c1e305b8("base", "on");
  wait 2.5;
  var_7709eaaa7c95647d freescriptable();
}

function function_4c4e0274e520a0fb() {
  self endon(#"death");
  level endon(#"hash_dfe40d3924f1848");

  while(isDefined(self)) {
    self waittill(#"damage", idamage, eattacker, vhitdir, var_8bc0ee7f93665fd1, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(!isDefined(self.script_noteworthy)) {
      continue;
    }

    if(!isDefined(level.var_fc8b96c8046cc07b)) {
      continue;
    }

    foreach(var_4dba96ec463ad493 in level.var_fc8b96c8046cc07b) {
      if(isDefined(var_4dba96ec463ad493) && var_4dba96ec463ad493.script_noteworthy == self.script_noteworthy) {
        level.var_a9cf4d38ebeea6cd++;
        var_373e7c03d20c3a56 = var_4dba96ec463ad493.var_4175116561e3d3ed;
        level.var_fc8b96c8046cc07b = arrayremove(level.var_fc8b96c8046cc07b, var_4dba96ec463ad493);
        level thread function_573971ba3185e351(var_4dba96ec463ad493);
        function_c727335302a48211(var_373e7c03d20c3a56);

        if(level.var_a9cf4d38ebeea6cd == 1) {
          level thread overlord::playconversation(hashcat(#"hash_d4f711ddcb5b6adb", randomintrange(1, 4)));
        } else if(level.var_a9cf4d38ebeea6cd == 3) {
          level notify(#"hash_dfe40d3924f1848");
        }

        break;
      }
    }
  }
}

function function_573971ba3185e351(var_3e3af87a7ff52d2a) {
  if(isDefined(var_3e3af87a7ff52d2a)) {
    hit_fx = utility::getfx("bear_disappear");
    var_ff344c83521a9a4e = utility::spawn_model("tag_origin", var_3e3af87a7ff52d2a.origin);
    playFXOnTag(hit_fx, var_ff344c83521a9a4e, "tag_origin");
    playworldsound(var_ff344c83521a9a4e.origin, #"hash_54a6013bf28b75f7");
    var_3e3af87a7ff52d2a delete();
    wait 1;
    var_ff344c83521a9a4e delete();
  }
}

function function_c727335302a48211(toy) {
  if(level.var_a9cf4d38ebeea6cd < 4) {
    if(!isDefined(level.var_27febd437e92e592) || level.var_27febd437e92e592.size == 0) {
      return;
    }

    var_1f80d087a3bb7a74 = level.var_27febd437e92e592[0];
    var_4dba96ec463ad493 = utility::spawn_model(toy, var_1f80d087a3bb7a74.origin, var_1f80d087a3bb7a74.angles);
    level.var_e766fedb34dc3a40[level.var_e766fedb34dc3a40.size] = var_4dba96ec463ad493;

    if(isDefined(var_4dba96ec463ad493)) {
      level.var_27febd437e92e592 = arrayremove(level.var_27febd437e92e592, var_1f80d087a3bb7a74);
    }

    if(level.var_a9cf4d38ebeea6cd == 3) {
      level thread function_ca61ea5e0f71d5a4();
      level utility::flag_set("rh_minigame_ready");
    }
  }
}

function function_c62bb27f7150d4f5() {
  var_5106442cac8bdd0a = utility::getStruct("tiger_cub", "targetname");
  level.var_9de3262fe6187924 = utility::play_loopsound_in_space(#"hash_e15e489c149b4689", var_5106442cac8bdd0a.origin);

  foreach(mdl in level.var_e766fedb34dc3a40) {
    var_2197c835f6d40332 = utility::getfx("bear_pieces_glow");
    var_ff344c83521a9a4e = utility::spawn_model("tag_origin", mdl.origin, (0, 0, -3));
    playFXOnTag(var_2197c835f6d40332, var_ff344c83521a9a4e, "tag_origin");
    mdl.var_2197c835f6d40332 = var_ff344c83521a9a4e;
  }

  foreach(mdl in level.var_31c1f72e160872d8) {
    var_2197c835f6d40332 = utility::getfx("bear_pieces_glow");
    var_ff344c83521a9a4e = utility::spawn_model("tag_origin", mdl.origin, (0, 0, -3));
    playFXOnTag(var_2197c835f6d40332, var_ff344c83521a9a4e, "tag_origin");
    mdl.var_2197c835f6d40332 = var_ff344c83521a9a4e;
  }
}

function function_617eb04cbec79987() {
  if(level.var_9de3262fe6187924) {
    level.var_9de3262fe6187924 delete();
  }

  foreach(mdl in level.var_e766fedb34dc3a40) {
    var_2197c835f6d40332 = utility::getfx("bear_pieces_glow");
    killfxontag(var_2197c835f6d40332, mdl.var_2197c835f6d40332, "tag_origin");
    mdl.var_2197c835f6d40332 delete();
  }

  foreach(mdl in level.var_31c1f72e160872d8) {
    var_2197c835f6d40332 = utility::getfx("bear_pieces_glow");
    killfxontag(var_2197c835f6d40332, mdl.var_2197c835f6d40332, "tag_origin");
    mdl.var_2197c835f6d40332 delete();
  }
}

function function_ca61ea5e0f71d5a4() {
  var_22a7c32054bf4f4f = utility::getStruct("tiger_cub", "targetname");
  level thread function_c62bb27f7150d4f5();
  level.var_34159e1af1e15e17 = interaction::register_interact(var_22a7c32054bf4f4f.origin + (15, 0, 15), 70, &function_57e59fdb24400efb, &function_3280c37c362c500a);
}

function function_57e59fdb24400efb(player) {
  if(level utility::flag("rh_minigame_ready")) {
    if(!istrue(level.var_9b6bb56fd25381c4)) {
      level.var_9b6bb56fd25381c4 = 1;
      level thread overlord::playconversation(#"hash_f04c5d901cbc636f");
    }

    level thread function_617eb04cbec79987();
    level thread function_4e458412869c15ec();
    level utility::flag_clear("rh_minigame_ready");
  }
}

function function_3280c37c362c500a(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_4e458412869c15ec() {
  level endon(#"game_ended");
  level.var_7c502762bd9220ba = utility::getStructArray("goat", "targetname");

  if(!isDefined(level.var_7c502762bd9220ba) || level.var_7c502762bd9220ba.size == 0) {
    return;
  }

  level.var_4a9f79fdc8d4c43a = [];

  foreach(var_d99350cbbc8cc438 in level.var_7c502762bd9220ba) {
    level.var_4a9f79fdc8d4c43a[level.var_4a9f79fdc8d4c43a.size] = var_d99350cbbc8cc438;
  }

  level.var_f99d6f001b5905d6 = 1;
  level.var_e9d1d09647d126ec = 0;
  level.var_d42ba5a6dc33a16c = undefined;
  level thread function_9eba76c5821a19c2();
  level thread function_5a13cf89e973542e();
  level thread function_ea1f338d10e88415();

  foreach(player in level.players) {
    player playlocalsound("evt_mq_game_start_stinger");
  }
}

function function_9eba76c5821a19c2() {
  if(!isDefined(level.var_4a9f79fdc8d4c43a) || level.var_4a9f79fdc8d4c43a.size == 0) {
    return;
  }

  if(level.var_f99d6f001b5905d6 == 1) {
    var_ed92d3edd3eded9 = undefined;

    foreach(var_d99350cbbc8cc438 in level.var_4a9f79fdc8d4c43a) {
      if(var_d99350cbbc8cc438.script_noteworthy == "1") {
        var_ed92d3edd3eded9 = var_d99350cbbc8cc438;
        break;
      }
    }

    if(!isDefined(var_ed92d3edd3eded9)) {
      var_ed92d3edd3eded9 = level.var_4a9f79fdc8d4c43a[0];
    }
  } else if(level.var_f99d6f001b5905d6 == 2) {
    var_ed92d3edd3eded9 = undefined;

    foreach(var_d99350cbbc8cc438 in level.var_4a9f79fdc8d4c43a) {
      if(var_d99350cbbc8cc438.script_noteworthy == "2") {
        var_ed92d3edd3eded9 = var_d99350cbbc8cc438;
        break;
      }
    }

    if(!isDefined(var_ed92d3edd3eded9)) {
      var_ed92d3edd3eded9 = level.var_4a9f79fdc8d4c43a[0];
    }
  } else {
    level.var_4a9f79fdc8d4c43a = arrayrandomize(level.var_4a9f79fdc8d4c43a);
    var_ed92d3edd3eded9 = level.var_4a9f79fdc8d4c43a[0];

    if(var_ed92d3edd3eded9 == level.var_d42ba5a6dc33a16c && level.var_4a9f79fdc8d4c43a.size > 1) {
      var_ed92d3edd3eded9 = level.var_4a9f79fdc8d4c43a[1];
    }
  }

  if(!isDefined(var_ed92d3edd3eded9)) {
    return;
  }

  var_df7a2337e6a39480 = utility::spawn_model("tag_origin", var_ed92d3edd3eded9.origin, var_ed92d3edd3eded9.angles);
  var_e03d06db7f3baaeb = spawn("script_model", var_ed92d3edd3eded9.origin);
  var_e03d06db7f3baaeb.var_3e98315ce519724d = var_df7a2337e6a39480;
  var_e03d06db7f3baaeb.angles = var_ed92d3edd3eded9.angles;
  var_e03d06db7f3baaeb setscale(4);
  var_e03d06db7f3baaeb playSound(#"hash_f33254f71234dcbc");
  var_e03d06db7f3baaeb playLoopSound(#"hash_ebae56de5d395785");
  var_e03d06db7f3baaeb.var_3e98315ce519724d function_6e4e31a49eb93680();
  var_e03d06db7f3baaeb setModel("jup_toy_plane_passenger_stuffed_toy_01_mantis_rh");

  if(!isDefined(var_e03d06db7f3baaeb)) {
    return;
  }

  var_e03d06db7f3baaeb thread function_9de7e5c82318f28a();
  var_e03d06db7f3baaeb.var_3e98315ce519724d function_742114b00d551dd0();
  level.var_4a9f79fdc8d4c43a = arrayremove(level.var_4a9f79fdc8d4c43a, var_ed92d3edd3eded9);
  level.var_d42ba5a6dc33a16c = var_ed92d3edd3eded9;
  trigger = spawn("trigger_radius", var_ed92d3edd3eded9.origin, 0, 70, 60);
  trigger.var_e03d06db7f3baaeb = var_e03d06db7f3baaeb;
  trigger.var_1a16afb11637b084 = level.var_f99d6f001b5905d6;
  trigger thread function_791a8c83727eedb4();
  trigger thread function_46db4cedf367028c();
}

function function_9de7e5c82318f28a() {
  self endon(#"death");
  var_3d951ffb93d4309a = self.origin;
  base_angles = self.angles;
  var_32592ae204e65ab5 = randomint(360);
  var_880e6bd6b50398b8 = base_angles[1];

  while(isDefined(self)) {
    var_c818623cd33b9a99 = sin(var_32592ae204e65ab5) * 4;
    self.origin = (var_3d951ffb93d4309a[0], var_3d951ffb93d4309a[1], var_3d951ffb93d4309a[2] + var_c818623cd33b9a99);
    var_880e6bd6b50398b8 += 2;
    self.angles = (base_angles[0], var_880e6bd6b50398b8, base_angles[2]);
    var_32592ae204e65ab5 += 5;
    waitframe();
  }
}

function function_46db4cedf367028c() {
  level endon(#"game_ended");
  self endon(#"death");
  level endon(#"hash_98f66563cf0b166f");

  while(isDefined(self)) {
    self waittill(#"trigger", e_ent);

    if(!isPlayer(e_ent)) {
      continue;
    }

    playworldsound(self.var_e03d06db7f3baaeb.origin, #"hash_4728687dd6334103");
    self.var_e03d06db7f3baaeb.var_3e98315ce519724d function_ed9347e24455462b();

    if(isDefined(self.var_e03d06db7f3baaeb)) {
      self.var_e03d06db7f3baaeb.var_3e98315ce519724d function_78987c4a6aff7973();
      self.var_e03d06db7f3baaeb.var_3e98315ce519724d delete();
      self.var_e03d06db7f3baaeb delete();
    }

    if(isDefined(level.var_90848e55b7621950)) {
      var_7dbde1aa52d290ca = function_daec0f852ef6938f(level.players.size);
      level.var_90848e55b7621950 += var_7dbde1aa52d290ca * 1000;
    }

    level.var_f99d6f001b5905d6++;
    level.var_e9d1d09647d126ec++;

    iprintlnbold("<dev string:x24>" + level.var_e9d1d09647d126ec);

    if(level.var_e9d1d09647d126ec == 11) {
      level notify(#"hash_11d2f59efe8e3353");

      iprintlnbold("<dev string:x2c>");

      foreach(player in level.players) {
        player playlocalsound("evt_mq_game_success");
      }

      setomnvarforallclients("ui_zm_echo_portal_timer_vis", 0);
      level thread function_f266182b962a11da();
      level thread function_80cc92876dfcad2a();
      self delete();
      return;
    }

    level thread function_9eba76c5821a19c2();
    self delete();
    return;
  }
}

function private function_daec0f852ef6938f(PLAYER_SIZE) {
  switch (PLAYER_SIZE) {
    case 4:
      return 3;
    case 3:
      return 3;
    case 2:
      return 4;
    case 1:
      return 5;
    default:
      return 5;
  }
}

function function_791a8c83727eedb4() {
  self notify(#"hash_eb0f878eb7ba64ae");
  self endon(#"hash_eb0f878eb7ba64ae");
  level waittill(#"hash_98f66563cf0b166f");

  if(isDefined(self.var_e03d06db7f3baaeb) && isDefined(self)) {
    self.var_e03d06db7f3baaeb.var_3e98315ce519724d function_78987c4a6aff7973();
    self.var_e03d06db7f3baaeb.var_3e98315ce519724d delete();
    self.var_e03d06db7f3baaeb delete();
    self delete();
  }
}

function function_6e4e31a49eb93680() {
  intro_fx = utility::getfx("bear_game_intro");
  playFXOnTag(intro_fx, self, "tag_origin");
  wait 0.2;
}

function function_742114b00d551dd0() {
  idle_fx = utility::getfx("bear_game_idle");
  playFXOnTag(idle_fx, self, "tag_origin");
}

function function_ed9347e24455462b() {
  var_985c7bf53d4425ba = utility::getfx("bear_game_grabbed");
  playFXOnTag(var_985c7bf53d4425ba, self, "tag_origin");
  wait 0.2;
}

function function_78987c4a6aff7973() {
  idle_fx = utility::getfx("bear_game_idle");
  stopFXOnTag(idle_fx, self, "tag_origin");
  idle_fx = utility::getfx("bear_game_intro");
  stopFXOnTag(idle_fx, self, "tag_origin");
}

function function_772ab9c9615ff4d1() {
  player_count = 0;

  if(isDefined(level.players)) {
    player_count = level.players.size;
  }

  if(player_count <= 1) {
    return 34000;
  }

  if(player_count == 2) {
    return 17000;
  }

  if(player_count == 3) {
    return 14000;
  }

  return 12000;
}

function function_5a13cf89e973542e() {
  level endon(#"game_ended");
  level endon(#"hash_98f66563cf0b166f");
  level endon(#"hash_11d2f59efe8e3353");
  level.var_c370c6525764656c = 0;
  var_d19ffa05935919ac = gettime();
  level.var_90848e55b7621950 = function_772ab9c9615ff4d1();
  var_7a41d658bacdab68 = gettime() - var_d19ffa05935919ac;
  level.var_c370c6525764656c = level.var_90848e55b7621950 - var_7a41d658bacdab68;
  setomnvarforallclients("ui_zm_echo_portal_timer_vis", 1);
  setomnvarforallclients("ui_zm_echo_portal_time", gettime() + level.var_c370c6525764656c);
  setomnvarforallclients("ui_zm_echo_portal_timer_string_index", getlocstringindex(&"ZM_SAT_RH/RH_MANTIS_TIMER"));

  foreach(player in level.players) {
    player namespace_26d230c726563961::playlocalsoundfx(#"hash_d61f0ffe6b1d6d80");
  }

  while(isDefined(level.var_c370c6525764656c)) {
    var_7a41d658bacdab68 = gettime() - var_d19ffa05935919ac;
    level.var_c370c6525764656c = level.var_90848e55b7621950 - var_7a41d658bacdab68;
    setomnvarforallclients("ui_zm_echo_portal_time", gettime() + level.var_c370c6525764656c);
    function_4122782ebe9a30d0();

    if(level.var_c370c6525764656c <= 0) {
      foreach(player in level.players) {
        player playlocalsound("evt_mq_game_failure");
      }

      iprintlnbold("<dev string:x34>");

      level thread function_aee3eb9306149db4();
      setomnvarforallclients("ui_zm_echo_portal_timer_vis", 0);
      level thread function_f266182b962a11da();

      if(!istrue(level.var_cb9adf3f82589153)) {
        level.var_cb9adf3f82589153 = 1;
        level thread overlord::playconversation(hashcat(#"hash_9e1256a3eb9e8b3d", randomintrange(1, 9)));
      }

      level notify(#"hash_98f66563cf0b166f");
      wait 0.6;
      return;
    }

    waitframe();
  }
}

function function_4122782ebe9a30d0() {
  if(level.var_c370c6525764656c == 1000) {
    foreach(player in level.players) {
      player namespace_26d230c726563961::playlocalsoundfx(#"hash_81e87b292d17fbbe");
    }

    return;
  }

  if(level.var_c370c6525764656c <= 5000) {
    foreach(player in level.players) {
      player namespace_26d230c726563961::playlocalsoundfx(#"hash_d705f30699bf2927");
    }

    return;
  }

  if(level.var_c370c6525764656c < 15000) {
    foreach(player in level.players) {
      player namespace_26d230c726563961::playlocalsoundfx(#"hash_cfc761fb5bffa621");
    }
  }
}

function function_aee3eb9306149db4() {
  level waittill(#"on_round_end");
  level thread function_c62bb27f7150d4f5();
  level utility::flag_set("rh_minigame_ready");
}

function private function_ea1f338d10e88415() {
  level endon(#"game_ended");
  level endon(#"hash_98f66563cf0b166f");
  level endon(#"hash_11d2f59efe8e3353");
  level.var_6bea37213af656d8 = [];

  while(true) {
    var_d7db439217ddf493 = function_d2dea1eb5c269d79(level.players.size);
    level thread function_c0cbc4ef38baedf6();
    wait var_d7db439217ddf493;
  }
}

function private function_d2dea1eb5c269d79(PLAYER_SIZE) {
  switch (PLAYER_SIZE) {
    case 4:
      return 2;
    case 3:
      return 2.25;
    case 2:
      return 3;
    case 1:
      return 4;
    default:
      return 4;
  }
}

function private function_c0cbc4ef38baedf6() {
  var_120adf3ec39843eb = 40;
  var_1e193eb0ea750f13 = zm_utility::function_cf67225ad7a03071();

  if(var_1e193eb0ea750f13 >= var_120adf3ec39843eb) {
    return;
  }

  zombie_type = function_b3988325430ce242("zombie_base");
  zone_spawners = zone_spawner::function_20c574a6ba7cc5c6(["zone_street_2_f", "zone_culdesac_4_f", "zone_culdesac_1_f", "zone_culdesac_3_f", "zone_street_5_f"], zombie_type);
  var_de48a45b1c40e0e4 = utility::array_random(zone_spawners);
  zombie = agent_manager::spawn_agent(zombie_type, var_de48a45b1c40e0e4.origin, var_de48a45b1c40e0e4.angles, "team_two_hundred");
  zombie zm_utility::function_3954de7ad69d2e6d();
  level.var_6bea37213af656d8[level.var_6bea37213af656d8.size] = zombie;
  zombie agent_spawner::function_ce10e453e7f7bb8e(var_de48a45b1c40e0e4);
}

function private function_f266182b962a11da() {
  foreach(zombie in level.var_6bea37213af656d8) {
    if(isalive(zombie)) {
      zombie thread function_5bbd540197e3fd();
    }
  }

  level.var_6bea37213af656d8 = undefined;
}

function private function_5bbd540197e3fd() {
  level endon(#"game_ended");
  self endon(#"death");
  wait randomfloatrange(1, 1.25);
  self.nuked = 1;
  self.no_powerups = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.full_gib = 1;
  self.var_65522105f3bdca37 = 1;
  zombie_stun::stun_ai(100);
  impact_fx = utility::getfx("zombie_impact");
  var_b0a812f37b404b6e = utility::getfx("zombie_impact_blood");

  if(isDefined(impact_fx) && isDefined(var_b0a812f37b404b6e)) {
    if(self tagexists("j_spine4")) {
      playFXOnTag(impact_fx, self, "j_spine4");
    }

    wait randomfloatrange(0.5, 1);

    if(isalive(self) && self tagexists("j_spine4")) {
      stopFXOnTag(impact_fx, self, "j_spine4");
      playFXOnTag(var_b0a812f37b404b6e, self, "j_spine4");
    }
  }

  wait 0.25;

  if(isalive(self)) {
    self kill();
  }
}

function function_80cc92876dfcad2a() {
  var_22a7c32054bf4f4f = utility::getStruct("tiger_cub", "targetname");

  if(isDefined(level.var_e766fedb34dc3a40)) {
    var_be4480a504aaf825 = [];

    foreach(var_4dba96ec463ad493 in level.var_31c1f72e160872d8) {
      if(isDefined(var_4dba96ec463ad493)) {
        var_be4480a504aaf825[var_be4480a504aaf825.size] = var_4dba96ec463ad493;
        var_4dba96ec463ad493 moveTo(var_22a7c32054bf4f4f.origin, 1.5);
      }
    }

    foreach(var_4dba96ec463ad493 in level.var_e766fedb34dc3a40) {
      if(isDefined(var_4dba96ec463ad493)) {
        var_be4480a504aaf825[var_be4480a504aaf825.size] = var_4dba96ec463ad493;
        var_4dba96ec463ad493 moveTo(var_22a7c32054bf4f4f.origin, 1.5);
      }
    }

    wait 1.4;
    fx = utility::getfx("bear_combine");
    var_3e98315ce519724d = utility::spawn_model("tag_origin", var_22a7c32054bf4f4f.origin, var_22a7c32054bf4f4f.angles);
    playFXOnTag(fx, var_3e98315ce519724d, "tag_origin");
    playworldsound(var_3e98315ce519724d.origin, #"hash_f3dc5e89d9d29de6");
    wait 0.6;

    foreach(var_4dba96ec463ad493 in var_be4480a504aaf825) {
      if(isDefined(var_4dba96ec463ad493)) {
        var_4dba96ec463ad493 delete();
      }
    }

    var_3e98315ce519724d delete();
  }

  if(isDefined(level.var_34159e1af1e15e17)) {
    level.var_34159e1af1e15e17 delete();
  }

  waitframe();
  var_34e2da0d3f0f8b22 = spawn("script_model", var_22a7c32054bf4f4f.origin);
  var_34e2da0d3f0f8b22 setscale(2);
  var_34e2da0d3f0f8b22 setModel("jup_toy_plane_passenger_stuffed_toy_01_mantis_rh");
  var_34e2da0d3f0f8b22 thread function_9de7e5c82318f28a();
  var_34e2da0d3f0f8b22.interact = interaction::register_interact(var_34e2da0d3f0f8b22.origin + (0, 0, 20), 80, &function_97d4ca5bdf1a4985, &function_6f54b3e0c81c720b);
  var_34e2da0d3f0f8b22.interact.var_34e2da0d3f0f8b22 = var_34e2da0d3f0f8b22;
}

function function_97d4ca5bdf1a4985(player) {
  level utility::flag_set("rh_it_don");
  level thread function_ac5ddfc157a0c3fa();
  playworldsound(self.var_34e2da0d3f0f8b22.origin, #"hash_d8047720d352b10f");
  self.var_34e2da0d3f0f8b22 delete();
  self delete();
}

function function_6f54b3e0c81c720b(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_ac5ddfc157a0c3fa() {
  pos = utility::getStruct("bb_gun_3", "targetname");
  var_331033bba66c316e = interaction::register_interact(pos.origin + (0, 0, 25), 60, &function_f684f7339938aee9, &function_14c6ecc66e319a72);
  var_331033bba66c316e.pos = pos;
}

function function_f684f7339938aee9(player) {
  if(level utility::flag("rh_it_don")) {
    level utility::flag_set("rh_mantis_complete");
    self delete();
    level.var_39f38e8bf3535799 namespace_128f3789a284c822::function_54d74ec10af36679("jup_toy_plane_passenger_stuffed_toy_01_mantis_rh", (0, -115, 0));
    wait 1.5;
    level thread overlord::playconversation(#"hash_497296b5515123b7");
  }
}

function function_14c6ecc66e319a72(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_2ad62ff5a4a3948c(params) {
  if(level utility::flag("rh_to_pic")) {
    level.var_e8b776e9698cb857 = 1;
    event_str = namespace_128f3789a284c822::function_85eaee7552aadd2e();

    foreach(player in params.var_957e9d25e3f9e03) {
      if(player.var_e8b776e9698cb857) {
        level utility::callsharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", event_str, [player]);

        if(player.var_11f0a190160021dd && player.var_1bf107e8638f5574 && player.var_4ad88eeba60b1ac && player.var_7fe31db612cd941a && player.var_27501a6cf23a6c06) {
          level utility::callsharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", #"hash_8f4de46115e0d713", [player]);
        }
      }
    }
  }
}

function function_40dd0c8bd0bc8928() {
  devgui::function_9082edeb5db93280("<dev string:x3b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x55>", "<dev string:x55>", &function_e4bccd750016735d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5f>", "<dev string:x5f>", &function_b571c53579c37834);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x70>", "<dev string:x70>", &function_582a7e5532835d19);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7c>", "<dev string:x7c>", &function_a146f4dfa8dda4e8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8c>", "<dev string:x8c>", &function_e41ef24cbba212f8);
  devgui::function_77df7fe7dd273e10();
}

function private function_e4bccd750016735d() {
  level utility::flag_set("<dev string:x9b>");
}

function private function_b571c53579c37834() {
  level utility::flag_set("<dev string:xa5>");
}

function private function_582a7e5532835d19() {
  level thread function_4e458412869c15ec();
}

function private function_a146f4dfa8dda4e8() {
  level.var_39f38e8bf3535799 = namespace_128f3789a284c822::function_d902352298809623("<dev string:xad>");
  level.var_39f38e8bf3535799 namespace_128f3789a284c822::function_7ac6524b2a12bd6c();
  level thread function_80cc92876dfcad2a();
}

function private function_e41ef24cbba212f8() {
  level utility::flag_set("<dev string:xb6>");
}

# /