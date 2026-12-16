/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_48ec1199d1f8943d.gsc
**********************************************/

#using script_636bd827a012af12;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\mp\coop;

#namespace namespace_d11629872d017c15;

function function_ee3cc750e96b7b9b() {}

function function_5ccc5badb7e199aa() {
  coop::function_dd1f5272db910886("aries_level_intro", {
    #timeout: 81, #flag: "flg_aries_intro_bink_completed"});
}

function function_3cc99c32a674f88a() {}

function function_86e392990dd7c6f4() {
  animnode = function_cb9480378a489439((0, 0, 0), (0, 0, 0), "sat_cin_ari_river_pow");
  animnode function_71e5405b970785e7();
  wait 5;
  animnode function_37eaa9b2d7138cd0();
  animnode function_8d882104d577b631();
}

function function_71e5405b970785e7() {
  thread scene::play(undefined, "idle");
}

function function_37eaa9b2d7138cd0() {
  scene::play(undefined, "react");
}

function function_8d882104d577b631() {
  scene::play(undefined, "exit");
}

function function_6c125aeb31832a00() {
  animnode = function_cb9480378a489439((7713, -4709, 865.489), (0, 0, 0), "sat_cin_ari_river_guild_intro");
  animnode scene::play();
}

function function_2c83848776bc0225() {
  animnode = function_cb9480378a489439((3728.23, -8779.38, -533.709), (0, 0, 0), "sat_cin_ari_river_drones");
  animnode scene::play();
}

function function_a0a2888230fb8637() {
  animnode = function_cb9480378a489439((0, 0, 0), (0, 0, 0), "sat_cin_ari_river_gate_hack");
  animnode scene::play();
}

function function_18965d7d25da11b4() {}

function function_e710ff2618150704() {
  animnode = utility::getStruct("sat_cin_ari_nightmare_trauma_interact", "targetname");
  animnode thread scene::play(undefined, "interact");
  var_e72fe3c080831543 = animnode scene::get_entity("ally01");
  var_d6ff40388379152e = animnode scene::get_entity("chain02");
  waitframe();
  var_e72fe3c080831543.team = level.players[0].team;
  level notify(#"hash_323ddea58a826636", var_e72fe3c080831543.team, [var_e72fe3c080831543]);
  utility::flag_wait("flag_aries_nightmare_maze_intro_combat_complete");
  utility::flag_wait("flg_nmr_woods_memory_1_starting");
  var_e72fe3c080831543 delete();
  var_d6ff40388379152e delete();
}

function function_1479818cb43ea632() {
  animnode = utility::getStruct("sat_cin_ari_nightmare_trauma_1", "targetname");
  animnode thread scene::play(undefined, "memory01");
  waitframe();
  var_165d6afa0d35450e = animnode scene::get_entity("woods");
  var_5dd575a65b1b3cf1 = animnode scene::get_entity("ally01");
  var_b53b462d90d98ba0 = animnode scene::get_entity("ally02");
  var_3d5c3483562aef7 = animnode scene::get_entity("ally03");
  player_team = level.players[0].team;
  level notify(#"hash_323ddea58a826636", player_team, [var_165d6afa0d35450e, var_5dd575a65b1b3cf1, var_b53b462d90d98ba0, var_3d5c3483562aef7]);
  animnode function_103eb5d090c3d830("flag_nm_maze_woods_memory_01_narration_complete");
}

function function_cfa6e8177c92faf7() {
  animnode = utility::getStruct("sat_cin_ari_nightmare_trauma_2", "targetname");
  animnode thread scene::play(undefined, "memory02");
  waitframe();
  var_d7b3f3ff7e50b663 = animnode scene::get_entity("woods");
  var_db7a409fb5e43dae = animnode scene::get_entity("woods_gun");
  var_5a5eb273531071ea = animnode scene::get_entity("woods_effect");
  player_team = level.players[0].team;
  level notify(#"hash_323ddea58a826636", player_team, [var_d7b3f3ff7e50b663]);
  utility::flag_wait("flg_nmr_woods_memory_2_starting");
  var_d7b3f3ff7e50b663 delete();
  var_db7a409fb5e43dae delete();
  var_5a5eb273531071ea delete();
}

function function_1479808cb43ea3ff() {
  e_trauma_woods = getEnt("e_trauma_woods", #targetname);
  e_trauma_alex = getEnt("e_trauma_alex", #targetname);
  var_c4bfdb51d8fcad94 = getEnt("e_trauma_enemy_1", #targetname);
  var_c4bfde51d8fcb42d = getEnt("e_trauma_enemy_2", #targetname);
  e_trauma_gun = getEnt("e_trauma_gun", #targetname);
  var_9b37be7bb86469ff = getEnt("smb_tower_platform_model", #targetname);
  var_116c215d5b83b65b = [e_trauma_woods, e_trauma_alex, var_c4bfdb51d8fcad94, var_c4bfde51d8fcb42d, e_trauma_gun];
  var_9b37be7bb86469ff enablelinkTo();
  var_9b37be7bb86469ff thread function_4d9b63a592aafe8();
  var_116c215d5b83b65b thread function_96b46e2258fb7c66(var_9b37be7bb86469ff);
  var_116c215d5b83b65b thread function_f5b5f66c1180a1c9(0, 0);
  player_team = level.players[0].team;
  e_trauma_woods.team = player_team;
  e_trauma_alex.team = "team_hundred_ninety";
  var_c4bfdb51d8fcad94.team = "team_hundred_ninety";
  var_c4bfde51d8fcb42d.team = "team_hundred_ninety";

  foreach(ent in var_116c215d5b83b65b) {
    ent.visibilitymode_forced = 1;
  }

  level notify(#"hash_323ddea58a826636", undefined, [e_trauma_woods, e_trauma_alex, var_c4bfdb51d8fcad94, var_c4bfde51d8fcb42d]);
  level utility::flag_wait("flg_nmr_woods_memory_2_starting");
  var_116c215d5b83b65b thread function_f5b5f66c1180a1c9();
  level utility::flag_wait("flag_nm_tower_woods_memory_02_narration_complete");
  wait 7;
  var_116c215d5b83b65b thread function_f5b5f66c1180a1c9(0);
  var_116c215d5b83b65b thread function_96b46e2258fb7c66(var_9b37be7bb86469ff, 0);
  var_116c215d5b83b65b thread function_ccac5a62d2e72e49();
}

function function_96b46e2258fb7c66(var_9b37be7bb86469ff, var_77942e593216ba19 = 1) {
  var_15f2b146a97ac960 = self;

  foreach(var_55504230c7767153 in var_15f2b146a97ac960) {
    if(isDefined(var_55504230c7767153)) {
      if(var_77942e593216ba19) {
        var_55504230c7767153 enablelinkTo();
        var_55504230c7767153 linkTo(var_9b37be7bb86469ff);
        continue;
      }

      var_55504230c7767153 unlink();
    }
  }
}

function function_f5b5f66c1180a1c9(b_show = 1, var_a0248e460eb078a7 = 1) {
  var_15f2b146a97ac960 = self;

  foreach(var_55504230c7767153 in var_15f2b146a97ac960) {
    if(isDefined(var_55504230c7767153)) {
      if(var_55504230c7767153.targetname != "e_trauma_gun" && var_a0248e460eb078a7) {
        var_55504230c7767153 thread function_df8a3b7970f4535b(b_show);
      }

      if(b_show) {
        var_55504230c7767153 show();
        continue;
      }

      var_55504230c7767153 hide();
    }
  }
}

function function_ccac5a62d2e72e49() {
  var_15f2b146a97ac960 = self;
  wait 10;

  foreach(var_55504230c7767153 in var_15f2b146a97ac960) {
    if(isDefined(var_55504230c7767153)) {
      if(isDefined(var_55504230c7767153.var_9d5448ad67816673)) {
        var_55504230c7767153.var_9d5448ad67816673 delete();
      }

      var_55504230c7767153 delete();
    }
  }
}

function function_df8a3b7970f4535b(b_show) {
  var_55504230c7767153 = self;

  if(b_show && !isDefined(var_55504230c7767153.var_9d5448ad67816673)) {
    var_55504230c7767153.var_9d5448ad67816673 = var_55504230c7767153 utility::spawn_tag_origin();
    var_55504230c7767153.var_9d5448ad67816673.origin = var_55504230c7767153 function_f1562e401aa85873();
    var_55504230c7767153.var_9d5448ad67816673 show();
    var_55504230c7767153.var_9d5448ad67816673 linkTo(var_55504230c7767153);
    waitframe();
    playFXOnTag(level._effect["memory_transition"], var_55504230c7767153.var_9d5448ad67816673, "tag_origin");
    return;
  }

  var_9d5448ad67816673 = var_55504230c7767153.var_9d5448ad67816673 utility::spawn_tag_origin();
  var_9d5448ad67816673 show();
  waitframe();
  playFXOnTag(level._effect["memory_transition"], var_9d5448ad67816673, "tag_origin");
  wait 10;
  var_9d5448ad67816673 delete();
}

function function_d0e831aec4c76e5b() {
  var_55504230c7767153 = self;
  var_760f5d6d454d0c78 = "memory_gun_char_spine";

  if(issubstr(var_55504230c7767153.targetname, "_ankle")) {
    var_760f5d6d454d0c78 = "memory_gun_char_ankle_le";
  } else if(issubstr(var_55504230c7767153.targetname, "_knee")) {
    var_760f5d6d454d0c78 = "memory_gun_char_knee_ri";
  } else if(issubstr(var_55504230c7767153.targetname, "_wrist")) {
    var_760f5d6d454d0c78 = "memory_gun_char_wrist_le";
  }

  var_55504230c7767153 show();
  waitframe();
  level utility::flag_wait("flg_nmr_woods_memory_2_starting");
  playFXOnTag(level._effect[var_760f5d6d454d0c78], var_55504230c7767153, "tag_origin");
  level utility::flag_wait("flag_nm_tower_woods_memory_02_narration_complete");
  wait 7;
  stopFXOnTag(level._effect[var_760f5d6d454d0c78], var_55504230c7767153, "tag_origin");
}

function function_f1562e401aa85873() {
  var_55504230c7767153 = self;
  var_3f6847118e52090b = undefined;

  switch (var_55504230c7767153.targetname) {
    case #"hash_af9334c8c30c5ad0":
      var_3f6847118e52090b = "s_memory_trauma_02_alex_mason";
      break;
    case #"hash_fc962841f2527828":
      var_3f6847118e52090b = "s_memory_trauma_02_guild_01";
      break;
    case #"hash_fc962b41f2527ce1":
      var_3f6847118e52090b = "s_memory_trauma_02_guild_02";
      break;
    case #"hash_c87f3f21612717c2":
      var_3f6847118e52090b = "s_memory_trauma_02_woods_sniper";
      break;
  }

  var_2c2d8c5a3ddf89db = utility::getStruct(var_3f6847118e52090b, "targetname");

  if(!isDefined(var_2c2d8c5a3ddf89db)) {
    var_2c2d8c5a3ddf89db = var_55504230c7767153;
  }

  return var_2c2d8c5a3ddf89db.origin;
}

function function_4d9b63a592aafe8() {
  var_9b37be7bb86469ff = self;
  var_b8ef2bb2e7c667cb = ["s_memory_trauma_02_alex_mason_vfx_spine", "s_memory_trauma_02_guild_01_vfx_spine", "s_memory_trauma_02_guild_02_vfx_spine", "s_memory_trauma_02_woods_sniper_vfx_spine", "s_memory_trauma_02_alex_mason_vfx_wrist", "s_memory_trauma_02_guild_01_vfx_wrist", "s_memory_trauma_02_guild_02_vfx_wrist", "s_memory_trauma_02_woods_sniper_vfx_wrist", "s_memory_trauma_02_alex_mason_vfx_ankle", "s_memory_trauma_02_guild_01_vfx_ankle", "s_memory_trauma_02_guild_02_vfx_ankle", "s_memory_trauma_02_woods_sniper_vfx_ankle", "s_memory_trauma_02_alex_mason_vfx_knee", "s_memory_trauma_02_guild_01_vfx_knee", "s_memory_trauma_02_guild_02_vfx_knee", "s_memory_trauma_02_woods_sniper_vfx_knee"];
  var_df6bdaccb09f600 = [];

  foreach(var_ea02fd5559145c7a in var_b8ef2bb2e7c667cb) {
    var_3ab3f56c86f43273 = utility::getStruct(var_ea02fd5559145c7a, "targetname");

    if(isDefined(var_3ab3f56c86f43273)) {
      var_df6bdaccb09f600[var_df6bdaccb09f600.size] = var_3ab3f56c86f43273;
    }
  }

  foreach(var_3ab3f56c86f43273 in var_df6bdaccb09f600) {
    if(isDefined(var_3ab3f56c86f43273)) {
      var_55504230c7767153 = var_3ab3f56c86f43273 utility::spawn_tag_origin();
      var_55504230c7767153 enablelinkTo();
      var_55504230c7767153 linkTo(var_9b37be7bb86469ff);
      var_55504230c7767153 thread function_d0e831aec4c76e5b();
    }
  }
}

function function_696967cc2db2a82b() {
  animnode = function_cb9480378a489439((0, 0, 0), (0, 0, 0), "sat_cin_ari_nightmare_dead_rise");
  animnode scene::play();
}

function function_cf99d621cde2a5c() {
  animnode = function_cb9480378a489439((0, 0, 0), (0, 0, 0), "sat_cin_ari_nightmare_maze");
  animnode function_9133e9204024681c();
  wait 5;
  animnode function_fd966cdf68a16e69();
  wait 5;
  animnode function_e57afa26abad1ed4();
  wait 5;
  animnode function_49fc36b491c80de1();
  wait 5;
  animnode function_76a1b3059e1e5a5d();
  wait 5;
  animnode function_50ef2f17dc274bea();
}

function function_9133e9204024681c() {
  scene::play(undefined, "up");
}

function function_fd966cdf68a16e69() {
  scene::play(undefined, "down");
}

function function_e57afa26abad1ed4() {
  scene::play(undefined, "left");
}

function function_49fc36b491c80de1() {
  scene::play(undefined, "right");
}

function function_76a1b3059e1e5a5d() {
  thread scene::play(undefined, "circle");
}

function function_50ef2f17dc274bea() {
  thread scene::play(undefined, "square");
}

function function_c8cb27720e5a0c8d() {}

function function_130f0fe17e8c8220() {
  animnode = function_cb9480378a489439((-7538.22, 12276.8, 4418.31), (0, 0, 0), "sat_cin_ari_nightmare_miniboss_enter");
  animnode scene::play();
}

function function_106863efd0b898ae() {
  animnode = function_cb9480378a489439((0, 0, 0), (0, 0, 0), "sat_cin_ari_nightmare_container");
  animnode thread scene::play();
}

function function_d12c615a39fc28da() {
  animnode = function_cb9480378a489439((0, 0, 0), (0, 0, 0), "sat_cin_ari_nightmare_container_bridge");
  animnode scene::play();
}

function function_31ffc710e580d806() {
  animnode = function_cb9480378a489439((0, 0, 0), (0, 0, 0), "sat_cin_ari_nightmare_container_spawn");
  animnode scene::play();
}

function function_3c005368ea9dac07() {}

function function_3252c2960956652c() {
  function_71a8560bbad8f386();
  animnode = utility::getStruct("sat_cin_ari_boss_outro", "targetname");
  animnode scene::pre_stream_play();
}

function function_106b3d95c7f114f7() {
  coop::function_dd1f5272db910886("sat_aries_outro", {
    #countdown: 0, #timeout: 92, #flag: "aries_boss_outro_complete"});
}

function function_9ba0d432bb71d9ae() {}

function function_cb9480378a489439(var_1861bb0ab1c8aef6, struct_angles, var_cf74e78593bc6943) {
  animnode = spawnStruct();
  animnode.origin = var_1861bb0ab1c8aef6;
  animnode.angles = struct_angles;
  animnode scene::set_scriptbundle(var_cf74e78593bc6943);
  return animnode;
}

function function_103eb5d090c3d830(var_4bf7be977c55fdac) {
  var_f5835ff96ee159ed = scene::get_entities();

  foreach(ent in var_f5835ff96ee159ed) {
    if(ent.animname == "woods" || ent.animname == "ally01" || ent.animname == "ally02" || ent.animname == "ally03" || ent.animname == "enemy01") {
      var_afb881460a65a72d = ent gettagorigin("J_SpineUpper");
      playFX(level._effect["memory_transition"], var_afb881460a65a72d);
    }
  }

  if(isDefined(var_4bf7be977c55fdac)) {
    iprintlnbold("<dev string:x24>");

    level utility::flag_wait(var_4bf7be977c55fdac);

    iprintlnbold("<dev string:x36>");
  }

  wait 7;

  foreach(ent in var_f5835ff96ee159ed) {
    if(ent.animname == "woods" || ent.animname == "ally01" || ent.animname == "ally02" || ent.animname == "ally03" || ent.animname == "enemy01") {
      var_afb881460a65a72d = ent gettagorigin("J_SpineUpper");
      playFX(level._effect["memory_transition"], var_afb881460a65a72d);
    }

    ent delete();
  }
}

function function_2f1eb9ab3d122f4e() {
  foreach(plr in level.players) {
    plr ob_story_mission_utils::function_5a707116af438c92();
  }
}

function function_71a8560bbad8f386() {
  level coop::function_520fd73ba7d8bf31();
  function_2f1eb9ab3d122f4e();

  if(isDefined(level.var_1ca811e79d967712.stalk)) {
    level.var_1ca811e79d967712.stalk hide();
  } else {
    mars_stalk = getEnt("mars_body", #targetname);
    mars_stalk hide();
  }

  ob_story_mission_utils::function_f20a9fe6c594f5b3(1);
}