/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_cb42c5f594fc5e1.gsc
*********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\ai;
#using scripts\common\ai\aitypes\zombie_callisto\zombie_callisto;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_f3578dc85bdbb3e5;

function private autoexec __init__system__() {
  system::register(#"hash_4f8df8efe261fec1", [#"zm_quest", #"hash_709d77ab2b2005c5"], &pre_main, &post_main);
}

function private pre_main() {
  if(!getdvarint(@ "hash_42cdb7fc777fae63", 0)) {
    return;
  }

  level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593 = spawnStruct();
  level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.special_round = 0;
  zm_quest::register_quest_step(#"hash_4f8df8efe261fec1", #"hash_aa48d5bef44324c6", &function_7d6d613ab952c071, &function_60062348e78b78d6);
  zm_quest::register_quest_step(#"hash_4f8df8efe261fec1", #"acquire_bait", &function_7d6d5e3ab952b9d8, &function_60062248e78b76a3);
  zm_quest::register_quest_step(#"hash_4f8df8efe261fec1", #"collect_lantern", &function_7d6d5f3ab952bc0b, &function_60062148e78b7470);
}

function private post_main() {
  if(!getdvarint(@ "hash_42cdb7fc777fae63", 0)) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  level thread function_a15039f7d4d0e25e();
  level thread function_17ff6094fce956d();
  level callback::add("quest_item_used", &function_b737e1af0d05ce6d);
  zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_4f8df8efe261fec1");

  debug_init();
}

function private function_7d6d613ab952c071(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  utility::flag_wait("pap_step_04");
}

function private function_60062348e78b78d6(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_7d6d5e3ab952b9d8(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_56b339695cf8c87c")) {
    Bait = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_56b339695cf8c87c");
    Bait setscriptablepartstate(Bait function_84ad2f70189ee7c3(), #"visible");
  }

  utility::flag_wait("ww_burgess_step_02");
}

function private function_60062248e78b76a3(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("ww_burgess_step_02");

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_56b339695cf8c87c")) {
      Bait = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_56b339695cf8c87c");
      Bait freescriptable();
    }

    zm_quest::function_b57dfe9625966b0b(#"hash_709d77ab2b2005c5", 0, #"Bait", 1);
  }

  level callback::remove("quest_item_used", &function_b737e1af0d05ce6d);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_82105be2f21673c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9435edf7f1f7c29e");
    var_82105be2f21673c game_utility::questcircle_delete();
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_a15039f7d4d0e25e() {
  utility::flag_wait("scriptables_ready");
  var_db77c1a2d43a807 = utility::getStruct("ww_ba_lo");
  asset = namespace_e495dd30b8e3f508::function_cfc5f86962c886fd(%"zmloot_sat_locust_quest_chester");
  params = {
    #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: var_db77c1a2d43a807.angles, #spawnorigin: var_db77c1a2d43a807.origin, #asset: asset
  };
  Bait = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    Bait setscriptablepartstate(Bait function_84ad2f70189ee7c3(), #"hash_b4f06daf7fc95b64");
  }

  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_56b339695cf8c87c", Bait);
}

function private function_b737e1af0d05ce6d(params) {
  switch (params.bundle.scriptable) {
    case % "zmloot_sat_locust_quest_chester_guided":
    case % "zmloot_sat_locust_quest_chester":
      utility::flag_set("ww_burgess_step_02");
      zm_quest::function_b57dfe9625966b0b(#"hash_709d77ab2b2005c5", 0, #"Bait", 1);
      zm_quest::function_55fa563df88a2834(#"hash_709d77ab2b2005c5", #"Bait", 1, params.player);
      namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
      params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_f440050b1ea309ef", #"hash_5212ed7ec42f115a");
      break;
  }
}

function private function_7d6d5f3ab952bc0b(skipped, var_e4988207ae5366a6) {
  var_82105be2f21673c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9435edf7f1f7c29e");

  if(skipped || var_e4988207ae5366a6) {
    var_82105be2f21673c setscriptablepartstate(#"body", #"visible");
    var_82105be2f21673c setscriptablepartstate(#"usable", #"disabled");
    return;
  }

  if(zm_save::function_1dda3554974a999e()) {
    var_595fdce48bb4a430 = zm_quest::function_73720cdf21c3cfd7(#"hash_4f8df8efe261fec1", #"hvt_killed");

    if(var_595fdce48bb4a430) {
      var_82105be2f21673c setscriptablepartstate(#"body", #"visible");
      var_82105be2f21673c setscriptablepartstate(#"usable", #"disabled");
      level utility::flag_set("b_used_block");
      Failsafe = utility::getStruct("ww_bu_fa");
      drop_pos = Failsafe.origin;
      params = {
        #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: undefined, #spawnorigin: drop_pos, #asset: % "zmloot_sat_locust_quest_burgess"};
      Lantern = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
      namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_1d5ba98e3c79867c", Lantern);
      level callback::add("quest_item_used", &function_ff492f29ccb83e0);

      if(zm_quest::function_b0a5181ebe7bb905()) {
        utility::flag_set("ww_burgess_dm_place_bait");
      }

      utility::flag_set("ww_burgess_step_03_a");
      utility::flag_set("ww_burgess_step_03_b");

      if(zm_quest::function_b0a5181ebe7bb905()) {
        level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
      }
    } else {
      var_82105be2f21673c setscriptablepartstate(#"usable", #"enabled");
    }
  } else {
    var_82105be2f21673c setscriptablepartstate(#"usable", #"enabled");
  }

  utility::flag_wait("ww_burgess_step_03");
}

function private function_60062148e78b7470(skipped, var_e4988207ae5366a6) {
  profilestart();

  if(skipped || var_e4988207ae5366a6) {
    utility::flag_set("ww_burgess_step_03_a");
    utility::flag_set("ww_burgess_step_03_b");
    utility::flag_set("ww_burgess_step_03");

    if(zm_quest::function_b0a5181ebe7bb905()) {
      utility::flag_set("ww_burgess_dm_place_bait");
      level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
    }

    if(isalive(level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.Zursa)) {
      level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.Zursa callback::remove("on_zombie_ai_killed", &function_a812dcaa68d0c073);
      level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.Zursa kill();
      level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.Zursa = undefined;
    }

    if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_1d5ba98e3c79867c")) {
      Lantern = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_1d5ba98e3c79867c");
      Lantern freescriptable();
    }

    zm_quest::function_b57dfe9625966b0b(#"hash_709d77ab2b2005c5", 0, #"lantern", 1);
  }

  level callback::remove("special_round_scheduled", &function_8e73808b6aad307c);
  level callback::remove("on_round_start", &function_ef8d6ad1e41a62b5);
  level callback::remove("special_round_allow_shadowsmith", &function_cd634b811f8c2d8b);
  level callback::remove("quest_item_used", &function_ff492f29ccb83e0);
  level.var_23378cc637cedbd7 = undefined;
  utility::flag_set("ww_burgess_core");

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }

  profilestop();
}

function private function_17ff6094fce956d() {
  var_2d3ccd7fcded97b9 = utility::getStruct("ww_ba_tr");
  var_82105be2f21673c = spawnscriptable(%"sat_zm_prop_chester", var_2d3ccd7fcded97b9.origin, var_2d3ccd7fcded97b9.angles);
  var_82105be2f21673c.loc = var_2d3ccd7fcded97b9;

  if(zm_quest::function_b0a5181ebe7bb905()) {
    hint = utility::callsharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", %"sat_zm_prop_chester");
  }

  interaction::function_2558ae94964fd952(var_82105be2f21673c, &function_57b6088e88112a9e, undefined, undefined, hint);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_9435edf7f1f7c29e", var_82105be2f21673c);
}

function private function_57b6088e88112a9e(player) {
  if(level utility::flag("ww_quest_block_cr")) {
    return;
  }

  self setscriptablepartstate(#"body", #"visible");
  self setscriptablepartstate(#"usable", #"disabled");
  level utility::flag_set("b_used_block");
  namespace_e495dd30b8e3f508::function_63a23256772ea1b9(player);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_432de8e7538210f7", player);
  var_ec428ca55ae51c0e = ["dx_zm_lown_low1_lvtw_lw1plcna1ln1", "dx_zm_lown_low1_detw_lw1plcna1ln2"];
  var_ec428ba55ae519db = ["dx_zm_lown_low1_detw_lw1plcna2ln1", "dx_zm_lown_low1_lvtw_lw1plcna2ln2"];
  level thread namespace_e495dd30b8e3f508::function_1d7335486cb891d8(var_ec428ca55ae51c0e, var_ec428ba55ae519db);
  level thread function_1b74b5ef28ef8a58();
  level callback::add("on_round_start", &function_ef8d6ad1e41a62b5);
  level callback::add("special_round_allow_shadowsmith", &function_cd634b811f8c2d8b);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    game_utility::questcircle_create("testCircle_Orange", self.origin, 640);
    game_utility::questcircle_showtoall();
    utility::flag_set("ww_burgess_dm_place_bait");
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_1b74b5ef28ef8a58() {
  special_round = getarraykey(level.var_a009ab14ee0d3223.specialroundspawns, 0);
  var_9356fe7339093a8d = zm_round_logic::function_c00961f92fc28240();

  if(var_9356fe7339093a8d < 10) {
    var_3ec0656636f11a20 = 10;

    if(zm_quest::function_b0a5181ebe7bb905()) {
      var_3ec0656636f11a20 = min(zm_round_logic::function_67630f81d99519bb(), zm_round_logic::function_c00961f92fc28240() + 1);
      zm_round_spawning::function_9fd9e12523021d1d(special_round, var_3ec0656636f11a20);
      level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.special_round = getarraykey(level.var_a009ab14ee0d3223.specialroundspawns, 0);
    } else if(special_round == var_3ec0656636f11a20) {
      level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.special_round = special_round;
    } else if(special_round > var_3ec0656636f11a20) {
      zm_round_spawning::function_9fd9e12523021d1d(special_round, var_3ec0656636f11a20);
      level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.special_round = getarraykey(level.var_a009ab14ee0d3223.specialroundspawns, 0);
    } else {
      level callback::add("special_round_scheduled", &function_8e73808b6aad307c);
    }
  } else {
    var_3ec0656636f11a20 = var_9356fe7339093a8d + 1;

    if(var_3ec0656636f11a20 != special_round) {
      zm_round_spawning::function_9fd9e12523021d1d(special_round, var_9356fe7339093a8d + 1);
    }

    level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.special_round = getarraykey(level.var_a009ab14ee0d3223.specialroundspawns, 0);
  }

  level.var_f26901c860968ae9 = 1;
  level val::set(#"ww_quest", "task_logic_activate", 0);
}

function private function_8e73808b6aad307c(params) {
  var_78bc7e149c0ef522 = params.roundnumber;

  if(var_78bc7e149c0ef522 == 10) {
    level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.special_round = var_78bc7e149c0ef522;
    level callback::remove("special_round_scheduled", &function_8e73808b6aad307c);
    return;
  }

  level callback::remove("special_round_scheduled", &function_8e73808b6aad307c);
  zm_round_spawning::function_9fd9e12523021d1d(var_78bc7e149c0ef522, 10);
  level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.special_round = 10;
}

function private function_ef8d6ad1e41a62b5(params) {
  if(params.roundnumber != level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.special_round) {
    return;
  }

  assert(zm_round_spawning::function_2aca523b730669ad(params.roundnumber), "<dev string:x24>" + params.roundnumber + "<dev string:x2b>");
  level thread function_1da6c8d10cb13f23(params.roundnumber);
}

function private function_cd634b811f8c2d8b(params) {
  return false;
}

function private function_1da6c8d10cb13f23(roundnumber) {
  self notify(#"hash_1815fe0a74658c98");
  self endon(#"hash_1815fe0a74658c98");
  level endon(#"game_ended");
  level endon(#"on_round_end");
  level endon(#"ww_burgess_step_03_a");
  assert(!isDefined(level.var_23378cc637cedbd7));
  level.var_23378cc637cedbd7 = &function_39f65238c251fff2;
  wait level.var_6781718da4f78d1c.spawndelay;

  if(!isDefined(roundnumber)) {
    roundnumber = zm_round_logic::function_c00961f92fc28240();
  }

  var_f3c67df5fce3389a = 50;

  var_f3c67df5fce3389a = getdvarfloat(@ "hash_bb168a31445eaee6", var_f3c67df5fce3389a);

  var_30085f70fc117162 = utility::getStruct("ww_ca");

  for(;;) {
    var_fa7eb4fb1c1cf7da = zm_round_spawning::function_7bc6c60ab4c5c903();

    if(var_fa7eb4fb1c1cf7da < var_f3c67df5fce3389a) {
      wait 0.25;
      continue;
    }

    if(!isalive(level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.Zursa)) {
      while(!zm_utility::function_922d522db5f1ceda(1, ["hvt"], undefined)) {
        wait 0.5;
      }

      params = {
        #var_707da3d8103e2714: 1, #var_d22a0f9c50424a54: 1, #var_30085f70fc117162: var_30085f70fc117162, #var_b364a320004f626c: roundnumber, #var_17701b6cda5a0d3a: "zombie_callisto_hvt"};
      Zursa = namespace_e495dd30b8e3f508::function_16c90682b43cace7(params);

      if(!isDefined(Zursa)) {
        wait 0.5;
        continue;
      }

      Zursa zombie_callisto::function_4b705a0e1a9137e8(0);
      Zursa val::set("spawn_protection", "damageshield", 1);
      Zursa.var_825b17c932865df = 1;
      Zursa thread zone_spawner::function_f9d3af30e993a949();
      Zursa callback::add("in_playable_space", &function_19bef56f31ea1ceb);
      Zursa.var_ddc760d3d6c19804 = 0;
      Zursa callback::add("killed_body_cloned", &function_a812dcaa68d0c073);
      level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.Zursa = Zursa;
      utility::flag_set("ww_burgess_step_03_a");
    }
  }
}

function private function_19bef56f31ea1ceb(params) {
  val::reset_all("spawn_protection");

  if(self.var_ddc760d3d6c19804) {
    return;
  }

  var_c89d78e106636ca3 = 1024;

  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_432de8e7538210f7")) {
    player = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_432de8e7538210f7");
    in_range = zm_utility::function_de1e44f3eebff7d(player) && distancesquared(player.origin, self.origin) <= squared(var_c89d78e106636ca3);
  }

  if(!in_range) {
    player = namespace_e495dd30b8e3f508::function_3587bfca3892d37b(self.origin, var_c89d78e106636ca3);
  }

  if(player) {
    player thread zm_vo::function_8c1a12974bd11f01(#"hash_f834a02a3ead8bfc", #"bc_flavor_player_negative");
    self.var_ddc760d3d6c19804 = 1;
  }

  if(zm_quest::function_b0a5181ebe7bb905()) {
    var_82105be2f21673c = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_9435edf7f1f7c29e");
    var_82105be2f21673c game_utility::questcircle_delete();
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_a812dcaa68d0c073(params) {
  zm_quest::function_4eefe6de31f5ddab(#"hash_4f8df8efe261fec1", #"hvt_killed", 1);
  level.var_f26901c860968ae9 = undefined;
  level val::reset(#"ww_quest", "task_logic_activate");
  level callback::add("quest_item_used", &function_ff492f29ccb83e0);
  level callback::remove("on_round_start", &function_ef8d6ad1e41a62b5);
  level callback::remove("special_round_allow_shadowsmith", &function_cd634b811f8c2d8b);
  body = zombie_utils::function_4e99fb1239980783(params);
  start_pos = body.origin;

  if(!self.forceannihilate) {
    body utility::waittill_any("death_explode", "corpse_deleted");
  }

  utility::flag_set("ww_burgess_step_03_b");
  level.var_7da7a066d4c8cd9f.var_4b1bb5a4f757a593.Zursa = undefined;
  tacpoint = ai::function_20e2b5e7fcba9f36(start_pos, 512, 0);

  if(tacpoint) {
    drop_pos = getgroundposition(tacpoint.origin, 8);
  } else if(zone_manager::function_65305a611c6226d9(start_pos)) {
    drop_pos = start_pos;
  }

  if(drop_pos) {
    if(self.subclass == "zombie_callisto_hvt") {
      params = {
        #spawntype: #"hash_5624a153809c30bc", #toangles: undefined, #spawningent: self, #toorigin: drop_pos, #asset: % "zmloot_sat_locust_quest_burgess"};
    } else {
      params = {
        #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: undefined, #spawnorigin: drop_pos, #asset: % "zmloot_sat_locust_quest_burgess"};
    }
  } else {
    Failsafe = utility::getStruct("ww_bu_fa");
    drop_pos = Failsafe.origin;
    params = {
      #spawntype: #"hash_b3c6952b16ea6ed9", #spawnangles: undefined, #spawnorigin: drop_pos, #asset: % "zmloot_sat_locust_quest_burgess"};
  }

  Lantern = namespace_e495dd30b8e3f508::function_ad467a9e3a104c8e(params);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_1d5ba98e3c79867c", Lantern);

  if(zm_quest::function_b0a5181ebe7bb905()) {
    level thread utility::callsharedfunc(#"hash_4e81e6575ca3f233", #"update_guidance");
  }
}

function private function_ff492f29ccb83e0(params) {
  if(params.bundle.scriptable == % "zmloot_sat_locust_quest_burgess") {
    utility::flag_set("ww_burgess_step_03");
    zm_quest::function_b57dfe9625966b0b(#"hash_709d77ab2b2005c5", 0, #"lantern", 1);
    zm_quest::function_55fa563df88a2834(#"hash_709d77ab2b2005c5", #"lantern", 1, params.player);
    namespace_e495dd30b8e3f508::function_63a23256772ea1b9(params.player);
    params.player thread zm_vo::function_8c1a12974bd11f01(#"hash_8aee83839daa5afd", #"bc_flavor_player_positive");
  }
}

function private function_39f65238c251fff2(bgb) {
  if(bgb == "round_off" || bgb == "time_out") {
    return false;
  }

  return true;
}

function private debug_init() {
  devgui_init();
}

function private devgui_init() {
  zm_quest::function_bc99f123a684344f(#"hash_709d77ab2b2005c5");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x58>", "<dev string:x70>", &function_f022c6f67cf1d803);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7c>", "<dev string:x8c>", &function_aa62eba9446122b1);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_f022c6f67cf1d803() {
  zm_utility::open_sesame();
  var_3fb6e6959465a40a = [#"hash_b92f39da6a91c324"];

  foreach(quest in var_3fb6e6959465a40a) {
    if(!zm_quest::function_99235977fdf12feb(quest)) {
      zm_quest = zm_quest::get_quest(quest);

      foreach(step in zm_quest.steps) {
        zm_quest::function_e65609834444650c(step);
      }
    }
  }
}

function private function_aa62eba9446122b1() {
  level thread function_b2c342e12e209632();
}

function private function_b2c342e12e209632() {
  player = level.player;
  var_30085f70fc117162 = {
    #angles: player.angles, #origin: player.origin
  };
  params = {
    #var_707da3d8103e2714: 1, #var_d22a0f9c50424a54: 1, #var_30085f70fc117162: var_30085f70fc117162, #var_b364a320004f626c: 1, #var_17701b6cda5a0d3a: "<dev string:x9b>"};
  Zursa = namespace_e495dd30b8e3f508::function_16c90682b43cace7(params);

  if(!isDefined(Zursa)) {
    return;
  }

  Zursa zombie_callisto::function_4b705a0e1a9137e8(0);
  Zursa.var_825b17c932865df = 1;
  Zursa callback::add("<dev string:xaf>", &function_a812dcaa68d0c073);
}

# /