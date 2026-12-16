/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7b76bcb14efd1b71.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_14d76aa023628152;
#using scripts\mp\overlord.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1b56c93663a131b8;
#using script_2a9058c1321cd25d;
#using script_3edd59d0d3fc3262;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using script_5fc1b76d5342bc8c;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using script_72c560c01b74f3db;
#using script_7e49e414c2648d6f;
#using scripts\common\activity_nexus\activity_progress_tracking.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\gasmask;
#using scripts\common\hud_util;
#using scripts\common\math;
#using scripts\common\metabone;
#using scripts\common\scene;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\class;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\hud_message;

#namespace namespace_98afae24911a14b7;

function private autoexec __init__system__() {
  system::register(#"hash_76c74d2c5e98a3f2", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();

  if(!var_bee88dc45b24de19.var_49178f6e5c220274) {
    return;
  }

  level._effect["dock_crate_vfx"] = loadfxasset("vfx_sat_wc_avalon_ob_cradle_crates_exp");
  level._effect["dock_crate_vfx_01"] = loadfxasset("vfx_sat_wc_avalon_ob_cradle_crates_exp_ch01");
  level._effect["dock_crate_vfx_02"] = loadfxasset("vfx_sat_wc_avalon_ob_cradle_crates_exp_ch02");
  level._effect["cradle_influence_vfx_avalon_heavy"] = loadfxasset("vfx_sat_mp_ob_avalon_void_br_fog");
  level._effect["taurus_cradle_spawn_vfx"] = loadfxasset("vfx_mp_wc_leo_nic_character_spawn_cradle");
  activity_common::registeractivitytype("REV_OB_TAURUS_DESTROY_SUPPLIES", &activity_type_init);
  level callback::add(#"hash_cc06eb1d45f33a0c", &function_a14472827f675095);
}

function function_a14472827f675095(params) {
  self notify(#"hash_eb82baa305c2cf0c");
  self endon(#"hash_eb82baa305c2cf0c");
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::flag_wait("scriptables_ready");
  utility::ent_flag_wait("squad_play_begin");
  namespace_299913de46d0a77::function_6cbd020a22fe877b(self, #"taurus_destroy_supplies");

  while(!isDefined(level.var_2190989f95ef8bed)) {
    waitframe();
  }

  if(!isDefined(level.var_519484a5bdaa7c24)) {
    classtableentry = getscriptbundle(hashcat(%"classtableentry:", "classtableentry_sat_ob_taurus_intro_loadout"));
    level.var_519484a5bdaa7c24 = {
      #var_580e4aea7c7b515e: "starting_loadout", #var_2ca80bcc5333a5a4: class::function_79947c7814a64d0e(classtableentry)
    };
  }

  if(!isDefined(self.var_424d3c02b8e7ec3c)) {
    function_d626cc76cae468c1(self, level.var_519484a5bdaa7c24, 3);
  }

  if(!isDefined(level.var_cb072ec894a81093)) {
    level.var_cb072ec894a81093 = [];
  }

  if(!isDefined(level.var_cb072ec894a81093[self.sessionsquadid])) {
    var_8fe65b23a5b0f090 = {
      #sessionsquadid: self.sessionsquadid, #team: self.team, #var_c17611ff015c65f0: 0
    };
    level.var_cb072ec894a81093[self.sessionsquadid] = var_8fe65b23a5b0f090;
    var_8fe65b23a5b0f090.var_52a983c22f284851 = 0;
    var_8fe65b23a5b0f090.var_803d4386e395bb7f = 0;
    var_8fe65b23a5b0f090.var_20da2aff20ec5c5e = [];
    activity_instance = function_4135e559691c4a64(var_8fe65b23a5b0f090, self, level.var_5c0023a2c85d5781);
    thread function_4a88b972a328643d(activity_instance);
    activity_instance thread function_f76a865691db83c3(var_8fe65b23a5b0f090);
    activity_instance thread function_4889800b6025fa23(self, var_8fe65b23a5b0f090);
  } else {
    var_8fe65b23a5b0f090 = level.var_cb072ec894a81093[self.sessionsquadid];

    while(!isDefined(var_8fe65b23a5b0f090.activity_instance)) {
      waitframe();
    }

    thread function_4a88b972a328643d(var_8fe65b23a5b0f090.activity_instance);
    activity_participation::function_bc67362dace4370c(var_8fe65b23a5b0f090.activity_instance, self, "PlayerJoinedInteract");

    if(isDefined(var_8fe65b23a5b0f090.activity_instance.var_f7af54e3a4e17c28)) {
      var_8fe65b23a5b0f090.activity_instance.var_f7af54e3a4e17c28 showtoplayer(self);
      var_8fe65b23a5b0f090.activity_instance.var_f7af54e3a4e17c28 game_utility::questcircle_showtoplayer(self);
      self function_a565dafac620d68e("hw_sat_lm_avalon_ob_docks_void_gas");
    } else {
      if(var_8fe65b23a5b0f090.var_25decd219d3e0b7c) {
        var_8fe65b23a5b0f090 ob_story_mission_utils::function_b4f8ffb53f1b8f04(var_8fe65b23a5b0f090.objective_id, [self]);
        logstring("[Taurus] Showing objective marker to player : " + var_8fe65b23a5b0f090.objective_id);
      }

      var_8fe65b23a5b0f090.activity_instance thread function_4889800b6025fa23(self, var_8fe65b23a5b0f090);
    }
  }

  foreach(var_8a52f1ad442f7d5c in level.var_da660fbb5b0731a5) {
    namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(var_8a52f1ad442f7d5c, [self]);
  }
}

function function_4135e559691c4a64(var_8fe65b23a5b0f090, var_6e6722e90aa68436, activity_array) {
  var_7b2dbfaf93e81e82 = undefined;

  while(!isDefined(var_7b2dbfaf93e81e82)) {
    for(i = 0; i < activity_array.size; i++) {
      if(activity_instance_common::getactivitystate(activity_array[i]) == "Idle") {
        var_7b2dbfaf93e81e82 = activity_array[i];
        break;
      }
    }

    if(getdvarint(@ "hash_d22e9bd305bc502e", -1) >= 0) {
      var_7b2dbfaf93e81e82 = activity_array[getdvarint(@ "hash_d22e9bd305bc502e")];
    }

    if(isDefined(var_7b2dbfaf93e81e82)) {
      var_8fe65b23a5b0f090.activity_instance = var_7b2dbfaf93e81e82;
      activity_participation::function_bc67362dace4370c(var_7b2dbfaf93e81e82, self, "PlayerJoinedInteract");
      break;
    } else {
      iprintlnbold("<dev string:x24>");
    }

    wait 3;
  }

  return var_7b2dbfaf93e81e82;
}

function private function_d626cc76cae468c1(player, loadout, var_7c0d29caa7b948c6) {
  if(loadout && player.var_424d3c02b8e7ec3c != loadout.var_580e4aea7c7b515e) {
    player thread ob_story_mission_utils::function_96a2f57e9afcdff1(player, loadout.var_2ca80bcc5333a5a4, var_7c0d29caa7b948c6, "primary", 1);
    player.var_424d3c02b8e7ec3c = loadout.var_580e4aea7c7b515e;
  }
}

function function_f76a865691db83c3(var_8fe65b23a5b0f090) {
  activity_instance = self;
  activity_instance endon(#"hash_1b6b9613636daa6a");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(!activity_instance.var_9f697fb00baa6cef.size) {
    waitframe();
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  var_64bb57aa2d6e8b35 childthread function_303ca540c68660f3(activity_instance);
  activity_instance thread function_14216860b1ea5a54(var_8fe65b23a5b0f090);
  activity_instance thread function_92b4d0fd6e59dbb4();
  activity_instance thread function_b62d81be9963de4(var_8fe65b23a5b0f090);
  activity_instance thread function_88dc6a42f7b5b091(var_8fe65b23a5b0f090.sessionsquadid, var_8fe65b23a5b0f090);
  var_11169ae0af2b5d18 = activity_instance.var_11169ae0af2b5d18;
  var_11169ae0af2b5d18 thread function_d75b51975c8b5879(var_8fe65b23a5b0f090, activity_instance);
  activity_instance thread function_c63283497bb23850(var_8fe65b23a5b0f090, var_11169ae0af2b5d18);

  if(getdvarint(@ "hash_97d29cac1ba3ad00", 0)) {
    thread function_2210121b0d6d1eff(var_8fe65b23a5b0f090);
    self waittill(#"hash_3e8e7fcea80b4e2d");
  }

  self waittill(#"taurus_crate_timer_finished");
  var_8fe65b23a5b0f090 ob_story_mission_utils::function_356faab252b1720a(var_8fe65b23a5b0f090.objective_id, function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
  self waittill(#"hash_c0e3c1963606ea48");
  var_3ab68027e51042c7 = 20;
  squad = teams::function_72b89edf6b47c40a(activity_instance.playerparticipants[0]);
  var_2a967179b9d0ed94 = utility::getStructArray("void_teleport_structs_01", "targetname");
  thread function_6070fd94d3acb72a(var_2a967179b9d0ed94, "player_teleported_to_void_docks");

  foreach(player in squad.players) {
    player playsoundtoplayer("evt_taurus_cradle_transition", player);
  }

  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("avalon_heavy", var_3ab68027e51042c7, undefined, activity_instance.playerparticipants, undefined, undefined, 0);
  self waittill(#"all_crates_exploded");

  foreach(player in squad.players) {
    player hud_util::function_a7b5c7ac6074b623("red_tint", "white", (0.375, 0, 0.02));
    player thread hud_util::fade_out(3, "red_tint");
  }

  wait 3;
  activity_instance function_a109e784e9b23f56(squad);
  squad.var_641027513dfa3b8 = "difficulty3";
  activity_instance thread function_491a80b0a766d0fc();
  activity_instance thread function_b66634e17350e8c8(squad);
  wait 3;
  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("avalon_heavy", 5, undefined, activity_instance.playerparticipants, undefined, undefined, 0);

  foreach(player in squad.players) {
    player thread hud_util::fade_in(3, "red_tint");
    playFX(level._effect["taurus_cradle_spawn_vfx"], player.origin, undefined, undefined, player);
  }

  level utility::flag_wait("void_docks_boss_dead");
  activity_instance notify(#"void_docks_boss_dead");
  var_2a2e2818eea75418 = utility::getStructArray("taurus_boss_respawn_struct", "script_noteworthy");
  thread function_6070fd94d3acb72a(var_2a2e2818eea75418, "players_teleported_to_razor_boss_location");
  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("avalon_heavy", 4, undefined, activity_instance.playerparticipants, undefined, undefined, 0);
  wait 3;

  foreach(player in squad.players) {
    player hud_util::function_a7b5c7ac6074b623("red_tint", "white", (0.375, 0, 0.02));
    player thread hud_util::fade_out(3, "red_tint");
    player clearclienttriggeraudiozone(3);
  }

  wait 3;
  activity_instance.var_b4098616f1f61f0d = 1;
  squad.var_641027513dfa3b8 = undefined;
  function_fb1c50645d49ebac(squad);
  namespace_299913de46d0a77::mark_complete(function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090), #"taurus_destroy_supplies");
  activity_participation::function_dd782fbeb3b07e39(activity_instance, function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));

  if(activity_instance_common::getactivitystate(activity_instance) == "Active") {
    activity_instance_common::endactivity(activity_instance, 1);
  }
}

function function_6070fd94d3acb72a(var_2a967179b9d0ed94, var_a489514894de55fa) {
  self notify(#"hash_37e29f93842294c1");
  self endon(#"hash_37e29f93842294c1");
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance function_6e59180e7fc7ae23(var_2a967179b9d0ed94, var_a489514894de55fa);

  foreach(player in activity_instance.playerparticipants) {
    if(isDefined(player)) {
      player clearpredictedstreampos();
    }
  }
}

function function_6e59180e7fc7ae23(var_2a967179b9d0ed94, var_a489514894de55fa) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(isDefined(var_a489514894de55fa)) {
    activity_instance endon(var_a489514894de55fa);
  }

  while(true) {
    foreach(player in activity_instance.playerparticipants) {
      if(isDefined(player)) {
        player predictstreamposuntilcleared(var_2a967179b9d0ed94[0].origin);
      }
    }

    wait 0.25;
  }
}

function function_303ca540c68660f3(activity_instance) {
  level endon(#"game_ended");
  self notify(#"hash_18378c1dae0f1798");
  self endon(#"hash_18378c1dae0f1798");
  activity_instance endon(#"reset");
  squad = self;
  assert(snd::issquad(squad));
  assert(isPlayer(squad.players[0]));
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);

  if(!arraycontains(["taurus_intro", "taurus_destroy_supplies", "taurus_cradle_vents"], var_950c5eed6692bff6.var_95187d00e551cc6)) {
    return;
  }

  namespace_299913de46d0a77::function_800aae15896dfec6(squad.players, #"taurus_destroy_supplies");
  waittillframeend();
  assert(isPlayer(squad.players[0]));
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);
  assert(isstruct(var_950c5eed6692bff6) && isstring(var_950c5eed6692bff6.var_95187d00e551cc6));
  utility::flag_wait("ob_infil_completed");
  namespace_299913de46d0a77::function_800aae15896dfec6(squad.players, #"taurus_destroy_supplies");
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);
  namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
  wait 4.17391;
  namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_taurus_escape_lp", 6, 140, 8, 24, 32);
  activity_instance waittill(#"taurus_crate_timer_finished");
  namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
  activity_instance waittill(#"hash_6db41eb6796ce485", var_48f10adf3afedead);
  namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_contract_fail_c", 6, 110, 1, 16, 8);
  activity_instance waittill(#"hash_ac92ba77a44431f8");
  namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_aries_rising_tide_lp", 4, 80, 4, 16, 32);
  activity_instance waittill(#"void_boss_spawned");
  namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_aries_boss_flower_lp", 4, 105, 2, 24, 24);
  activity_instance waittill(#"void_docks_boss_dead");
  namespace_6d6019dc2e6fcbab::function_c0264bbf21fe47c1(squad);
}

function function_fb1c50645d49ebac(squad) {
  activity_instance = self;
  squad = teams::function_72b89edf6b47c40a(self.playerparticipants[0]);

  foreach(player in squad.players) {
    if(isDefined(player)) {
      player coop::function_bc948fc39bbbb4bc(1, "player_teleport_to_taurus_boss");
    }
  }

  wait 1;
  var_2a2e2818eea75418 = utility::getStructArray("taurus_boss_respawn_struct", "script_noteworthy");
  coop::function_6b96c51a1cdab478({
    #structs: var_2a2e2818eea75418, #squad: squad
  });
  activity_instance notify(#"players_teleported_to_razor_boss_location");
  wait 1;
  thread function_5de86b9031957368();

  foreach(player in squad.players) {
    player function_72cf2eee8e035013("hw_sat_lm_avalon_ob_docks_void_gas");
    player hud_util::function_a7b5c7ac6074b623("red_tint", "white", (0.375, 0, 0.02));
    player thread hud_util::fade_in(1.2, "red_tint");
    playFX(level._effect["taurus_cradle_spawn_vfx"], player.origin, undefined, undefined, player);
  }
}

function function_5de86b9031957368() {
  activity_instance = self;
  squad = teams::function_72b89edf6b47c40a(activity_instance.playerparticipants[0]);

  foreach(player in squad.players) {
    if(isDefined(player)) {
      player.var_b8cb492e100f9848 = utility::function_1808878d1c511ce8(player.origin + (15, 15, 0), player.angles);
      player val::set("player_teleport_to_taurus_boss", "weapon", 1);
    }
  }

  waitframe();
  wait 1;
  level thread function_6570ccd17c3f91e2(squad);

  foreach(player in squad.players) {
    if(isDefined(player)) {
      playFXOnTag(level._effect["taurus_cradle_spawn_vfx"], player.var_b8cb492e100f9848, "tag_origin");
    }
  }

  wait 0.25;

  foreach(player in squad.players) {
    if(isDefined(player)) {
      player coop::function_bc948fc39bbbb4bc(0, "player_teleport_to_taurus_boss");
      utility::array_delete([player.var_b8cb492e100f9848]);
    }
  }
}

function function_6570ccd17c3f91e2(squad) {
  namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("avalon_heavy", 6, undefined, squad.players, undefined, undefined, 0);

  foreach(player in squad.players) {
    if(isDefined(player)) {
      player.var_4ee87c0e4520c65c = gettime();
    }
  }

  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("medium", 2, undefined, squad.players, undefined, undefined, 0);
}

function function_14216860b1ea5a54(var_8fe65b23a5b0f090) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  struct = utility::getStruct("taurus_destroy_supplies_center_struct_1_REF", "targetname");
  min_dist_squared = squared(13500);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  var_8e8a0ccf37a88121 = 0;

  while(!var_8e8a0ccf37a88121 && var_64bb57aa2d6e8b35.players.size > 0) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(isDefined(player)) {
        var_3c033499e8ad713 = distance2dsquared(struct.origin, player.origin);

        if(var_3c033499e8ad713 < min_dist_squared) {
          var_8e8a0ccf37a88121 = 1;
          var_8354dc15e5ee2530 = player;
          break;
        }
      }
    }

    waitframe();
  }

  if(var_64bb57aa2d6e8b35.players.size == 0) {
    return;
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  taurus_destroy_supplies_ontheway_respawn_struct = utility::getStructArray("taurus_destroy_supplies_ontheway_respawn_struct", "targetname");
  var_64bb57aa2d6e8b35 thread namespace_299913de46d0a77::function_fdb4e3d9c458f254(taurus_destroy_supplies_ontheway_respawn_struct, 0.3);
  min_dist_squared = squared(5500);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  var_8e8a0ccf37a88121 = 0;

  while(!var_8e8a0ccf37a88121 && var_64bb57aa2d6e8b35.players.size > 0) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(isDefined(player)) {
        var_3c033499e8ad713 = distance2dsquared(struct.origin, player.origin);

        if(var_3c033499e8ad713 < min_dist_squared) {
          var_8e8a0ccf37a88121 = 1;
          var_8354dc15e5ee2530 = player;
          break;
        }
      }
    }

    waitframe();
  }

  if(var_64bb57aa2d6e8b35.players.size == 0) {
    return;
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  taurus_destroy_supplies_respawn_struct = utility::getStructArray("taurus_destroy_supplies_respawn_struct", "targetname");
  var_64bb57aa2d6e8b35 thread namespace_299913de46d0a77::function_fdb4e3d9c458f254(taurus_destroy_supplies_respawn_struct, 0.4);
  activity_instance waittill(#"player_teleported_to_void_docks");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  taurus_destroy_supplies_void_docks_respawn_struct = utility::getStructArray("taurus_destroy_supplies_void_docks_respawn_struct", "targetname");
  var_64bb57aa2d6e8b35 thread namespace_299913de46d0a77::function_fdb4e3d9c458f254(taurus_destroy_supplies_void_docks_respawn_struct, 0.6);
}

function function_92b4d0fd6e59dbb4() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level overlord::playconversation("taurus_destroy_supplies_briefing", activity_instance.playerparticipants);
  var_8b70d8aedcddc58c = activity_instance.var_11169ae0af2b5d18.origin;
  var_4bc89a07629bab7 = squared(10000);
  var_8e8a0ccf37a88121 = 0;

  while(!var_8e8a0ccf37a88121 && activity_instance.playerparticipants.size > 0) {
    foreach(player in activity_instance.playerparticipants) {
      if(isDefined(player)) {
        distancesquared = distance2dsquared(player.origin, var_8b70d8aedcddc58c);

        if(distancesquared <= var_4bc89a07629bab7) {
          var_8e8a0ccf37a88121 = 1;
          break;
        }
      }
    }

    waitframe();
  }

  activity_instance thread on_the_way_to_taurus_destroy_supplies();
  result = utility::waittill_any_ents_return(activity_instance, "on_the_way_to_taurus_destroy_supplies_complete", activity_instance, "player_at_docks");

  if(result == "on_the_way_to_taurus_destroy_supplies_complete") {
    activity_instance thread function_c5df87ba6701d0b3();
  }
}

function on_the_way_to_taurus_destroy_supplies() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"player_at_docks");
  level overlord::playconversation("on_the_way_to_taurus_destroy_supplies", activity_instance.playerparticipants);
  activity_instance notify(#"on_the_way_to_taurus_destroy_supplies_complete");
}

function function_9249ca41ad743d29() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"player_at_docks");
  level overlord::playconversation("taurus_cradle_vents_kagan_taunt_1", activity_instance.playerparticipants);
  activity_instance notify(#"hash_722d5248993bc451");
}

function function_c5df87ba6701d0b3() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"player_at_docks");
  wait 60;
  level overlord::playevent("taurus_destroy_supplies_nag_1_marshall", activity_instance.playerparticipants);
  wait 60;
  level overlord::playevent("taurus_destroy_supplies_nag_2_marshall", activity_instance.playerparticipants);
}

function function_a109e784e9b23f56(squad) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  done = 0;

  while(!done) {
    done = 1;

    foreach(player in squad.players) {
      if(isDefined(player) && player utility::ent_flag("scene_active")) {
        done = 0;
        break;
      }
    }

    waitframe();
  }

  var_2a967179b9d0ed94 = utility::getStructArray("void_teleport_structs_01", "targetname");
  coop::function_6b96c51a1cdab478({
    #structs: var_2a967179b9d0ed94, #squad: squad
  });

  foreach(player in squad.players) {
    if(isDefined(player)) {
      player function_a565dafac620d68e("hw_sat_lm_avalon_ob_docks_void_gas");
      player utility::ent_flag_set("player_teleported_to_void_docks");
      player setclienttriggeraudiozone("mp_sat_ob_avalon_taurus_void_dock", 2);
    }
  }

  activity_instance notify(#"player_teleported_to_void_docks");
}

function function_491a80b0a766d0fc() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  wait 1;
  level thread overlord::playconversation("taurus_destroy_supplies_void_intro", activity_instance.playerparticipants, undefined, 1);
  activity_instance waittill(#"hash_2a6164fbc6180d9");
  wait 3;
  level thread overlord::playconversation("taurus_destroy_supplies_void_zombies", activity_instance.playerparticipants);
  result = utility::waittill_any_ents_or_timeout_return(20, activity_instance, "void_boss_spawned");

  if(isDefined(result) && result != "void_boss_spawned") {
    level thread overlord::playevent("taurus_destroy_supplies_void_zombie_nag_samuels", activity_instance.playerparticipants);
    result = utility::waittill_any_ents_or_timeout_return(20, activity_instance, "void_boss_spawned");

    if(isDefined(result) && result != "void_boss_spawned") {
      level thread overlord::playevent("taurus_destroy_supplies_void_zombie_nag_5050", activity_instance.playerparticipants);
      activity_instance waittill(#"void_boss_spawned");
    }
  }

  wait 2;
  level thread overlord::playconversation("taurus_destroy_supplies_void_zombie_boss", activity_instance.playerparticipants);
}

function function_88dc6a42f7b5b091(sessionsquadid, var_8fe65b23a5b0f090) {
  activity_instance = self;
  activity_instance endon(#"hash_1b6b9613636daa6a");
  var_8fe65b23a5b0f090 waittill(#"hash_3c3bfcc0c8906b5e");
  wait 1;
  level.var_cb072ec894a81093[sessionsquadid] = undefined;
}

function function_b62d81be9963de4(var_8fe65b23a5b0f090) {
  activity_instance = self;
  activity_instance endon(#"hash_1b6b9613636daa6a");
  var_8fe65b23a5b0f090 endon(#"death");

  while(var_8fe65b23a5b0f090.var_803d4386e395bb7f < self.var_9f697fb00baa6cef.size) {
    waitframe();
  }

  var_8fe65b23a5b0f090 notify(#"hash_6721ce3e1233662b");
}

function function_4889800b6025fa23(player, var_8fe65b23a5b0f090) {
  activity_instance = self;
  player endon(#"disconnect");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(!activity_instance.var_9f697fb00baa6cef.size) {
    waitframe();
  }

  foreach(scriptable in activity_instance.var_9f697fb00baa6cef) {
    scriptable enablescriptableplayeruse(player);
  }
}

function function_4a88b972a328643d(activity_instance) {
  self endon(#"disconnect");
  activity_instance endon(#"instance_destroyed");
  self waittill(#"hash_1b6b9613636daa6a");

  if(isDefined(activity_instance.var_f7af54e3a4e17c28.mapcircle)) {
    activity_instance.var_f7af54e3a4e17c28 game_utility::questcircle_delete();
  }

  if(isDefined(activity_instance.var_f7af54e3a4e17c28)) {
    activity_instance.var_f7af54e3a4e17c28 delete();
    activity_instance.var_f7af54e3a4e17c28 = undefined;
  }

  thread function_a14472827f675095({});
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_TAURUS_DESTROY_SUPPLIES", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_TAURUS_DESTROY_SUPPLIES", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_TAURUS_DESTROY_SUPPLIES", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_OB_TAURUS_DESTROY_SUPPLIES", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_TAURUS_DESTROY_SUPPLIES");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_TAURUS_DESTROY_SUPPLIES");
  scriptable::scriptable_addusedcallbackbypart("cradle_shipment_crate", &function_c13bd7c5f3e5dbcd);
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(!isDefined(level.var_5c0023a2c85d5781)) {
    level.var_5c0023a2c85d5781 = [];
  }

  index = int(function_41bec0232e24ee41(activity_instance.varianttag, "REV_OB_TAURUS_DESTROY_SUPPLIES_")) - 1;

  if(index != 0) {
    return;
  }

  level.var_2190989f95ef8bed = activity_instance;
  level.var_5c0023a2c85d5781[index] = activity_instance;

  if(!isDefined(level.var_dfc21aefbe96ce6e)) {
    level.var_dfc21aefbe96ce6e = [];
  }

  if(!isDefined(level.var_dfc21aefbe96ce6e[activity_instance.varianttag])) {
    var_11169ae0af2b5d18 = utility::getStruct(activity_instance.varianttag, "targetname");
    level.var_dfc21aefbe96ce6e[activity_instance.varianttag] = var_11169ae0af2b5d18;
  } else {
    var_11169ae0af2b5d18 = level.var_dfc21aefbe96ce6e[activity_instance.varianttag];
  }

  self.var_11169ae0af2b5d18 = var_11169ae0af2b5d18;

  if(!isDefined(self.var_11169ae0af2b5d18.var_fa230970c8a669e1)) {
    self.var_11169ae0af2b5d18.var_fa230970c8a669e1 = utility::getStructArray(self.var_11169ae0af2b5d18.target, "targetname");
  }

  self.var_271b79911658d573 = [];

  foreach(target in self.var_11169ae0af2b5d18.var_fa230970c8a669e1) {
    if(isDefined(target.script_noteworthy) && issubstr(target.script_noteworthy, "crate")) {
      self.var_271b79911658d573[self.var_271b79911658d573.size] = target;
    }
  }

  self.var_11169ae0af2b5d18.var_271b79911658d573 = self.var_271b79911658d573;
  self.var_52a983c22f284851 = 0;
  self.var_31026d7ca0ad6e7c = [];
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level utility::flag_clear("void_docks_boss_dead");
  self.var_9f697fb00baa6cef = [];
  activity_instance thread function_93aab41b233a680a();

  foreach(BOMB_SITE in activity_instance.var_271b79911658d573) {
    var_48f10adf3afedead = activity_instance function_d988497461f23508(BOMB_SITE, activity_instance.var_11169ae0af2b5d18);
    activity_instance.var_31026d7ca0ad6e7c[activity_instance.var_31026d7ca0ad6e7c.size] = var_48f10adf3afedead;
  }

  activity_instance.var_9f697fb00baa6cef = activity_instance.var_31026d7ca0ad6e7c;

  if(!self.var_11169ae0af2b5d18.var_ee2e49a6a3e62fdd) {
    activity_instance thread function_868851713ec9050();
  }

  activity_instance thread function_bd7489fc5732f3b5(activity_instance.var_31026d7ca0ad6e7c);
}

function function_868851713ec9050() {
  objective_name = self.varianttag;
  function_1c4c7ef874191be2(objective_name, self.var_11169ae0af2b5d18.origin, self.var_11169ae0af2b5d18.radius, 1);
  self.var_11169ae0af2b5d18.var_ee2e49a6a3e62fdd = 1;
}

function function_d988497461f23508(spawn_struct, var_11169ae0af2b5d18) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_48f10adf3afedead = spawnscriptable("sat_storage_lift_bot_crate", spawn_struct.origin, spawn_struct.angles);
  var_48f10adf3afedead function_7653c765b6c7b815();
  var_48f10adf3afedead.activity_instance = activity_instance;
  var_48f10adf3afedead childthread function_868f37fc74733f44();
  var_48f10adf3afedead childthread function_64c61f006d8f1e50();
  var_48f10adf3afedead setscriptablepartstate(#"audio_loop", #"on");
  var_48f10adf3afedead.script_label = spawn_struct.script_label;
  var_48f10adf3afedead.var_11169ae0af2b5d18 = var_11169ae0af2b5d18;
  return var_48f10adf3afedead;
}

function function_bd7489fc5732f3b5(array) {
  activity_instance = self;
  activity_instance endon(#"all_crates_exploded");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance waittill(#"taurus_crate_timer_finished");
  activity_instance thread function_179de6767e7927ae();

  foreach(var_48f10adf3afedead in activity_instance.var_31026d7ca0ad6e7c) {
    time = randomfloatrange(0.2, 1);
    wait time;
    var_48f10adf3afedead setscriptablepartstate("cradle_shipment_crate", "unusable_destroyed");
    activity_instance thread function_561a6103401f3432(var_48f10adf3afedead.origin, 1000);
    activity_instance notify(#"hash_6db41eb6796ce485", var_48f10adf3afedead);
  }

  activity_instance notify(#"hash_c0e3c1963606ea48");
}

function function_179de6767e7927ae() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  wait 1;
  var_5934b1ed13482241 = utility::getStructArray("extra_crate_structs", "targetname");
  var_5934b1ed13482241 = utility::getStructArray("extra_crate_structs", "targetname");

  for(i = 1; i <= 16; i++) {
    groupname = "crate_group_" + i;

    if(i == 10) {
      activity_instance notify(#"all_crates_exploded");
    }

    foreach(player in activity_instance.playerparticipants) {
      player thread function_8aeeba94688cd254(var_5934b1ed13482241, groupname, activity_instance);
    }

    wait 0.75;
  }
}

function function_8aeeba94688cd254(var_5934b1ed13482241, groupname, activity_instance) {
  player = self;

  foreach(crate in var_5934b1ed13482241) {
    if(crate.script_noteworthy == groupname) {
      playFX(level._effect["dock_crate_vfx"], crate.origin, undefined, undefined, player);
      playFX(level._effect["dock_crate_vfx_01"], crate.origin, undefined, undefined, player);
      playFX(level._effect["dock_crate_vfx_02"], crate.origin, undefined, undefined, player);
      playsoundatpos(crate.origin, "exp_cradle_crate");
      player playRumbleOnEntity("heavy_1s");
      player earthquakeforplayer(0.2, 0.5, player.origin, 128);
      activity_instance thread function_561a6103401f3432(crate.origin, 1000);
    }
  }
}

function function_93aab41b233a680a() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance waittill(#"hash_d7c8f968d6dfb41d");
  waitframe();
  activity_instance waittill(#"hash_d7c8f968d6dfb41d");
  activity_instance thread function_a9b44fcabad9502e();
  wait 6;
  activity_instance thread function_5f208eb14e5ec788();

  if(activity_instance.var_37635e42a1674411) {
    activity_instance.var_2e8b30484f3031a0 = 1;
    activity_instance.var_37635e42a1674411 = 0;
  }

  activity_instance namespace_45ef22ffd1bf8e55::function_61568a80767f1652("TAURUS_CRATE_TIMER", 20);
  activity_instance thread function_c68934b2c39b0be(20);
  activity_instance thread function_4ffee33932bcfb0f();
  activity_instance utility::waittill_notify_or_timeout("blow_crates_now", 20);
  activity_instance notify(#"taurus_crate_timer_finished");
  activity_instance waittill(#"all_crates_exploded");
  activity_instance.var_7aae92e3d932c3bd = 1;
  level thread overlord::playevent("taurus_destroy_supplies_crate_explosion_reaction_harper", activity_instance.playerparticipants);
}

function function_a9b44fcabad9502e() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_7aae92e3d932c3bd = 1;
  level overlord::playconversation("taurus_destroy_supplies_kagan_timer_starts", activity_instance.playerparticipants, undefined, 1);
  activity_instance.var_7aae92e3d932c3bd = undefined;
}

function function_5f208eb14e5ec788() {
  activity_instance = self;
  wait 17;
  activity_instance.var_7aae92e3d932c3bd = 1;
  level overlord::playconversation("taurus_destroy_supplies_kagan_times_up", activity_instance.playerparticipants, undefined, 1);
  activity_instance.var_7aae92e3d932c3bd = undefined;
}

function private function_c68934b2c39b0be(var_77be3669189a4fe3) {
  namespace_b451b5202140ccde::function_2ee97780d0898a9b(var_77be3669189a4fe3);
  self waittill(#"blow_crates_now");
  namespace_b451b5202140ccde::function_2ee97780d0898a9b(0);
}

function private function_4ffee33932bcfb0f() {
  foreach(player in self.playerparticipants) {
    player thread function_17bce4cbac8ea1e();
  }
}

function private function_17bce4cbac8ea1e() {
  level endon(#"flag_escape_done", #"countdown_end", #"taurus_crate_timer_finished");
  self endon(#"disconnect");
  time = 20;
  var_a7f48d5224b953e9 = "uin_taurus_destroy_supplies_timer";
  var_df045f2d71c5b3ac = "uin_taurus_destroy_supplies_timer_urgent";

  while(true) {
    if(time >= 6) {
      self playsoundtoplayer(var_a7f48d5224b953e9, self);
    } else if(time >= 1) {
      self playsoundtoplayer(var_df045f2d71c5b3ac, self);
    }

    time -= 1;
    wait 1;
  }
}

function function_868f37fc74733f44() {
  self endon(#"death");

  while(true) {
    self waittill(#"bomb_planted", planter);
    var_8fe65b23a5b0f090 = level.var_cb072ec894a81093[planter.sessionsquadid];
    assert(isDefined(var_8fe65b23a5b0f090), "<dev string:x54>");
    var_8fe65b23a5b0f090.activity_instance notify(#"hash_d7c8f968d6dfb41d");
    squadmembers = planter squad_utility::getsquadmembers();

    foreach(player in squadmembers) {
      self disablescriptableplayeruse(player);
    }

    thread function_98dbe84cfbbb61d8(planter, self, var_8fe65b23a5b0f090);
  }
}

function function_64c61f006d8f1e50() {
  self endon(#"death");
  self waittill(#"hash_2b1c62830571925e", planter);
  var_8fe65b23a5b0f090 = level.var_cb072ec894a81093[planter.sessionsquadid];
  assert(isDefined(var_8fe65b23a5b0f090), "<dev string:x54>");

  if(!isDefined(var_8fe65b23a5b0f090.var_dd5567c28619b4fe)) {
    var_8fe65b23a5b0f090.var_dd5567c28619b4fe = 0;
  }

  var_8fe65b23a5b0f090.var_dd5567c28619b4fe++;

  if(var_8fe65b23a5b0f090.var_dd5567c28619b4fe >= 1) {
    if(!isDefined(var_8fe65b23a5b0f090.var_3d0ff4b8c5f91006)) {
      var_8fe65b23a5b0f090.var_3d0ff4b8c5f91006 = 1;

      if(!isDefined(var_8fe65b23a5b0f090.activity_instance.var_7aae92e3d932c3bd)) {
        level thread overlord::playevent("taurus_destroy_supplies_cradle_shipment_destroyed_taacom", function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
      }
    }
  }

  if(var_8fe65b23a5b0f090.var_dd5567c28619b4fe >= 2) {
    if(!isDefined(var_8fe65b23a5b0f090.var_3d0ff3b8c5f90dd3)) {
      var_8fe65b23a5b0f090.var_3d0ff3b8c5f90dd3 = 1;

      if(!isDefined(var_8fe65b23a5b0f090.activity_instance.var_7aae92e3d932c3bd)) {
        level thread overlord::playevent("taurus_destroy_supplies_cradle_crate_destroyed_harper", function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
      }
    }
  }

  if(var_8fe65b23a5b0f090.var_dd5567c28619b4fe >= 3) {
    if(!isDefined(var_8fe65b23a5b0f090.var_3d0ff2b8c5f90ba0)) {
      var_8fe65b23a5b0f090.var_3d0ff2b8c5f90ba0 = 1;

      if(!isDefined(var_8fe65b23a5b0f090.activity_instance.var_7aae92e3d932c3bd)) {
        level thread overlord::playevent("taurus_destroy_supplies_cradle_crate_destroyed_samuels", function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
      }
    }
  }
}

function function_98dbe84cfbbb61d8(hacker, scriptable, var_8fe65b23a5b0f090) {
  self endon(#"death");
  var_538c0694c880e740 = hacker squad_utility::getsquadmembers();
  var_8fe65b23a5b0f090.var_20da2aff20ec5c5e[var_8fe65b23a5b0f090.var_20da2aff20ec5c5e.size] = hacker;
  var_8fe65b23a5b0f090.var_803d4386e395bb7f++;

  if(var_8fe65b23a5b0f090.var_803d4386e395bb7f == 4) {
    var_8fe65b23a5b0f090.activity_instance notify(#"blow_crates_now");
  }

  var_8fe65b23a5b0f090 notify(#"hash_39a8238ecdb4673a", hacker, self);
}

function function_c13bd7c5f3e5dbcd(instance, part, state, player, bautouse, usestring) {
  if(player.var_e39ecdb6e8092826 || player.var_7d8f815745a82164 || player.inlaststand || player.isjuggernaut) {
    player hud_message::showerrormessage(%"mp/cannot_use_generic");
    return;
  }

  instance thread function_fb9c1eaeb2412dc6(player);
}

function private function_fb9c1eaeb2412dc6(player) {
  instance = self;

  if(player.var_e39ecdb6e8092826 || player.var_7d8f815745a82164 || player.inlaststand || player.isjuggernaut) {
    player hud_message::showerrormessage(%"mp/cannot_use_generic");
    return;
  }

  squad = player squad_utility::getsquadmembers(player.team, 0);

  foreach(member in squad) {
    instance disablescriptableplayeruse(player);
  }

  instance setscriptablepartstate(#"cradle_shipment_crate", #"unusable_planting");
  instance scene::play([player], undefined, "scene_sat_cin_taurus_cradle_container_player");

  if(isDefined(instance)) {
    instance notify(#"hash_2b1c62830571925e", player);
    utility::wait_frames(90);
  }

  if(isDefined(instance)) {
    instance setscriptablepartstate(#"cradle_shipment_crate", #"usable_planted");
    instance.var_f4ad8dcd1c4d22bb = 1;
    instance notify(#"bomb_planted", player);
  }
}

function function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);

  if(!var_64bb57aa2d6e8b35.players.size) {
    var_8fe65b23a5b0f090 notify(#"hash_70db2fae739a03df");
  }

  return var_64bb57aa2d6e8b35.players;
}

function function_d75b51975c8b5879(var_8fe65b23a5b0f090, activity_instance) {
  level.var_b9513d3615bad76 = [];
  self.encounterid = namespace_76de21d55cf80789::function_92b671064b0b1ce2(self.target, 1, 0, 1, 2);

  if(isDefined(self.encounterid)) {
    if(activity_instance.playerparticipants.size <= 2) {
      function_1a9d724a960fa19d(self.encounterid, "difficulty_easy", 1);
    }

    if(activity_instance.playerparticipants.size >= 3) {
      function_1a9d724a960fa19d(self.encounterid, "difficulty_hard", 1);
    }

    activity_instance namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(self.encounterid, &function_20ed6a04d3372596, activity_instance);
    ai_spawn_director::function_71b3c575c1426546(self.encounterid, &function_2d353ab3485fbd7);
  }
}

function function_2d353ab3485fbd7(requestid, instance, agent, ai_data) {
  level.var_b9513d3615bad76[level.var_b9513d3615bad76.size] = agent;
}

function function_20ed6a04d3372596(requestid, activity_instance, agent) {
  utility::ent_flag_set("docks_spawned");

  foreach(agent in level.var_b9513d3615bad76) {
    if(isalive(agent)) {}
  }
}

function function_561a6103401f3432(position, radius) {
  level endon(#"player_teleported_to_void_docks");
  agents = getaiarrayinradius(position, radius);
  agents = utility::array_removedead_or_dying(agents, 1);

  foreach(agent in agents) {
    if(isalive(agent)) {
      if(agent.type == "human" && !issubstr(agent.classname, "bot")) {
        agent._blackboard.shockedendtime = gettime() + 30000;
        agent._blackboard.var_ba9517cfc0287af8 = gettime();

        if(agent.allowpain && agent asmhaspainstate(agent.asmname)) {
          agent asmevalpaintransition(agent.asmname);
        }
      }
    }
  }
}

function taurus_destroy_supplies_cradle_shipments_identified(var_8fe65b23a5b0f090) {
  level overlord::playevent("taurus_destroy_supplies_cradle_shipments_identified_taacom", function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
  level thread overlord::playconversation("taurus_destroy_supplies_cradle_shipments_identified", function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  if(isDefined(activity_instance.var_11169ae0af2b5d18.encounterid)) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(activity_instance.var_11169ae0af2b5d18.encounterid, 1);
  }

  activity_instance thread function_1b10585c0a2c7dc6("REV_OB_TAURUS_DESTROY_SUPPLIES", activity_instance.varianttag);
}

function function_1b10585c0a2c7dc6(activity, variant) {
  level endon(#"game_ended");
  activity_instance = self;
  var_380798684b2af534 = level.var_e607236b193eb0c1.var_5992a4946aeeca5a[activity_instance.varianttag];
  activity_instance waittill(#"instance_destroyed");
  level.var_cb072ec894a81093 = [];
  level namespace_f072bc6489450c19::function_d65108bd52726c7c(var_380798684b2af534, undefined);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;

  foreach(scriptable in activity_instance.var_31026d7ca0ad6e7c) {
    scriptable freescriptable();
  }

  if(isDefined(activity_instance.var_f7af54e3a4e17c28.mapcircle)) {
    activity_instance.var_f7af54e3a4e17c28 game_utility::questcircle_delete();
  }

  if(isDefined(activity_instance.var_f7af54e3a4e17c28)) {
    activity_instance.var_f7af54e3a4e17c28 delete();
    activity_instance.var_f7af54e3a4e17c28 = undefined;
  }

  activity_instance endon(#"instance_destroyed");
}

function function_cb3c402b71a62d43() {
  return (0, 0, 0);
}

function function_470b4f0cecef4cf4(relevantinfostruct) {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = (0, 0, 0);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function player_left_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;

  if(!activity_instance.playerparticipants.size && activity_instance_common::getactivitystate(activity_instance) == "Active" && !activity_instance.var_b4098616f1f61f0d) {
    activity_instance notify(#"cleanup_objmarkers");
    activity_instance_common::endactivity(activity_instance, 0);
  }
}

function function_c63283497bb23850(var_8fe65b23a5b0f090, var_11169ae0af2b5d18) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  wait 0.5;
  var_538c0694c880e740 = function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090);
  ob_story_mission_utils::function_b3e9457491e7af72("REV_OB_TAURUS_DESTROY_SUPPLIES", var_538c0694c880e740);
  namespace_b451b5202140ccde::setprogress(0, var_11169ae0af2b5d18.var_271b79911658d573.size, var_538c0694c880e740);
  thread function_e78f55fbc349663d(var_11169ae0af2b5d18, var_8fe65b23a5b0f090);
  thread function_25d54e3c0c61adb7(var_11169ae0af2b5d18, var_8fe65b23a5b0f090);
  activity_instance waittill(#"player_teleported_to_void_docks");
  ob_story_mission_utils::function_df17069800bcd43();
  activity_instance waittill(#"hash_2a6164fbc6180d9");
  wait 4;
  ob_story_mission_utils::function_b3e9457491e7af72(%"hash_270361130c6d1e91", var_538c0694c880e740);
  activity_instance utility::ent_flag_wait("spawn_docks_boss");
  wait 1;
  ob_story_mission_utils::function_b3e9457491e7af72(%"hash_6c9fe81653d21b53", var_538c0694c880e740);
}

function function_e78f55fbc349663d(var_11169ae0af2b5d18, var_8fe65b23a5b0f090) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_8fe65b23a5b0f090.var_a9cd04d153081846 = 0;
  var_538c0694c880e740 = function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090);

  while(true) {
    if(var_8fe65b23a5b0f090.var_a9cd04d153081846 != var_8fe65b23a5b0f090.var_803d4386e395bb7f) {
      namespace_b451b5202140ccde::setprogress(var_8fe65b23a5b0f090.var_803d4386e395bb7f, var_11169ae0af2b5d18.var_271b79911658d573.size, function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
      var_8fe65b23a5b0f090.var_a9cd04d153081846 = var_8fe65b23a5b0f090.var_803d4386e395bb7f;
    }

    if(var_8fe65b23a5b0f090.var_803d4386e395bb7f == var_11169ae0af2b5d18.var_31026d7ca0ad6e7c.size) {
      break;
    }

    wait 0.2;
  }

  var_8fe65b23a5b0f090 ob_story_mission_utils::function_db37c902cddcf209(var_8fe65b23a5b0f090.objective_id, function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
}

function function_52f82aa6e7e1b385(var_8fe65b23a5b0f090) {
  squad = function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090);

  foreach(player in squad) {
    thread function_b6db7c3f7d919a43(player);
  }

  self waittill(#"taurus_destroy_supplies_obj_done");
}

function function_b6db7c3f7d919a43(player) {
  player endon(#"disconnect");
  player waittill(#"taurus_destroy_supplies_obj_done_player");
  self notify(#"taurus_destroy_supplies_obj_done");
}

function function_25d54e3c0c61adb7(var_11169ae0af2b5d18, var_8fe65b23a5b0f090) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"taurus_crate_timer_finished");
  var_8fe65b23a5b0f090 endon(#"hash_6721ce3e1233662b");
  activity_instance = self;
  var_8fe65b23a5b0f090.squad = var_8fe65b23a5b0f090.sessionsquadid;
  thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "taurus_destroy_supplies_obj", "sat_ob_objectivemarker_location", "taurus_destroy_supplies_obj_done", "taurus_destroy_supplies_obj_done_player", var_8fe65b23a5b0f090, 0, 0, 0, 1);
  thread function_c96c9261e14ac930(var_8fe65b23a5b0f090);
  function_52f82aa6e7e1b385(var_8fe65b23a5b0f090);
  taurus_destroy_supplies_obj = utility::getStruct("taurus_destroy_supplies_obj", "targetname");
  var_8fe65b23a5b0f090.objective_id = var_8fe65b23a5b0f090 ob_story_mission_utils::function_c5f68c5406e92c4d(taurus_destroy_supplies_obj.origin, function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
  var_8b70d8aedcddc58c = var_11169ae0af2b5d18.origin;
  var_4bc89a07629bab7 = var_11169ae0af2b5d18.radius;
  var_8fe65b23a5b0f090.var_27aea23e3ccb03e8 = undefined;
  var_d2e0a824df9e46ca = function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090);
  var_6e150a0ca769be38 = [];
  scriptable_array = self.var_9f697fb00baa6cef;

  while(true) {
    wait 1;
    squad = function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090);

    if(!squad.size) {
      break;
    }

    foreach(player in squad) {
      if(isDefined(player.origin) && isalive(player)) {
        distancesquared = distance2dsquared(player.origin, var_8b70d8aedcddc58c);

        if(distancesquared <= squared(var_4bc89a07629bab7)) {
          if(arraycontains(var_d2e0a824df9e46ca, player) || self.var_2e8b30484f3031a0) {
            if(arraycontains(var_d2e0a824df9e46ca, player)) {
              var_8fe65b23a5b0f090 ob_story_mission_utils::function_bf67716fb8dfd3d4(var_8fe65b23a5b0f090.objective_id, [player]);
              var_d2e0a824df9e46ca = arrayremove(var_d2e0a824df9e46ca, player);
              var_6e150a0ca769be38 = arraycombineunique(var_6e150a0ca769be38, [player]);
            }

            if(!isDefined(var_8fe65b23a5b0f090.var_27aea23e3ccb03e8)) {
              foreach(var_48f10adf3afedead in scriptable_array) {
                var_1b530967635f31be = var_48f10adf3afedead.origin + anglesToForward(var_48f10adf3afedead.angles) * -24 + (0, 0, 44);
                var_9af362a915d8f7d4 = 16;

                if(self.var_37635e42a1674411 && !var_48f10adf3afedead.var_251c90d9ffa5757f) {
                  var_48f10adf3afedead.var_78cfcc8ed1af9577 = var_8fe65b23a5b0f090 ob_story_mission_utils::function_b9cb179f9577f32a(var_1b530967635f31be, var_9af362a915d8f7d4, [], "sat_ob_objectivemarker_storymissionmain");
                  var_48f10adf3afedead disablescriptableplayeruse(player);
                } else {
                  var_48f10adf3afedead.var_78cfcc8ed1af9577 = var_8fe65b23a5b0f090 ob_story_mission_utils::function_b9cb179f9577f32a(var_1b530967635f31be, var_9af362a915d8f7d4, [player], "sat_ob_objectivemarker_storymissionmain");
                  var_48f10adf3afedead enablescriptableplayeruse(player);
                }

                var_8fe65b23a5b0f090.var_27aea23e3ccb03e8 = 1;
                var_48f10adf3afedead thread function_1b85bcfa4276bedb(var_8fe65b23a5b0f090, self);
              }
            } else {
              foreach(var_48f10adf3afedead in scriptable_array) {
                if(!var_48f10adf3afedead.var_f4ad8dcd1c4d22bb) {
                  if(!self.var_37635e42a1674411 || var_48f10adf3afedead.var_251c90d9ffa5757f) {
                    var_8fe65b23a5b0f090 ob_story_mission_utils::function_b4f8ffb53f1b8f04(var_48f10adf3afedead.var_78cfcc8ed1af9577, [player]);
                    var_48f10adf3afedead enablescriptableplayeruse(player);
                    continue;
                  }

                  var_48f10adf3afedead disablescriptableplayeruse(player);
                }
              }
            }

            if(!isDefined(self.var_b099b75039dab5bb)) {
              activity_instance notify(#"player_at_docks");
              self.var_b099b75039dab5bb = 1;
              thread taurus_destroy_supplies_cradle_shipments_identified(var_8fe65b23a5b0f090);
            }

            continue;
          }

          var_d2e0a824df9e46ca[var_d2e0a824df9e46ca.size] = player;

          foreach(var_48f10adf3afedead in scriptable_array) {
            if(!var_48f10adf3afedead.var_f4ad8dcd1c4d22bb) {
              if(!self.var_37635e42a1674411 || var_48f10adf3afedead.var_251c90d9ffa5757f) {
                var_8fe65b23a5b0f090 ob_story_mission_utils::function_b4f8ffb53f1b8f04(var_48f10adf3afedead.var_78cfcc8ed1af9577, [player]);
              }

              continue;
            }

            var_48f10adf3afedead disablescriptableplayeruse(player);
          }
        }
      }
    }

    self.var_2e8b30484f3031a0 = 0;
  }
}

function function_c96c9261e14ac930(var_8fe65b23a5b0f090) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_8b70d8aedcddc58c = activity_instance.var_11169ae0af2b5d18.origin;
  var_4bc89a07629bab7 = squared(4000);
  var_8e8a0ccf37a88121 = 0;

  while(!var_8e8a0ccf37a88121 && activity_instance.playerparticipants.size > 0) {
    foreach(player in activity_instance.playerparticipants) {
      if(isDefined(player)) {
        distancesquared = distance2dsquared(player.origin, var_8b70d8aedcddc58c);

        if(distancesquared <= var_4bc89a07629bab7) {
          var_8e8a0ccf37a88121 = 1;
          break;
        }
      }
    }

    waitframe();
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);

  if(var_64bb57aa2d6e8b35) {
    ob_story_mission_utils::function_eee81c6c2c7fdb3(var_64bb57aa2d6e8b35);
    level thread overlord::playevent("tacb_wchealthupgrade", var_64bb57aa2d6e8b35.players, 0.75);
  }
}

function function_1b85bcfa4276bedb(var_8fe65b23a5b0f090, activity_instance) {
  utility::waittill_any_ents(self, "bomb_planted", activity_instance, "all_crates_exploded", activity_instance, "cleanup_objmarkers", activity_instance, "taurus_crate_timer_finished");
  var_8fe65b23a5b0f090 ob_story_mission_utils::function_db37c902cddcf209(self.var_78cfcc8ed1af9577);
}

function function_b66634e17350e8c8(squad) {
  level endon(#"void_docks_boss_dead");
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_bd3dc139b2001bb2 = "void_docks_encounter_vol";
  activity_instance thread ob_story_mission_utils::function_b0bc4cf3be6ad752("void_docks_fall_trigger");
  activity_instance thread function_3511122d801076d5();
  activity_instance thread function_32247da5db1abd1();
  activity_instance waittill(#"hash_2a6164fbc6180d9");
  level.var_3a6122e97f6eefa0 = [];
  activity_instance.var_aa6aa84d63de78c7 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 0, 1, 1);
  waitframe();

  if(activity_instance.playerparticipants.size <= 2) {
    function_1a9d724a960fa19d(activity_instance.var_aa6aa84d63de78c7, "squad_size_small", 1);
  }

  if(activity_instance.playerparticipants.size >= 3) {
    function_1a9d724a960fa19d(activity_instance.var_aa6aa84d63de78c7, "squad_size_large", 1);
  }

  if(isDefined(activity_instance.var_aa6aa84d63de78c7)) {
    function_ef57f478f96b050c(activity_instance.var_aa6aa84d63de78c7, 1);
    activity_instance namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(activity_instance.var_aa6aa84d63de78c7, &function_b7d70b2707f190ef, activity_instance);
    ai_spawn_director::function_71b3c575c1426546(activity_instance.var_aa6aa84d63de78c7, &function_6d3e4c4fe0a745de);
    activity_instance utility::ent_flag_wait("flag_void_docks_enemies_spawned");

    while(!activity_instance utility::ent_flag("spawn_docks_boss")) {
      level.var_3a6122e97f6eefa0 = utility::array_removedead_or_dying(level.var_3a6122e97f6eefa0, 1);
      activity_instance thread function_554d88c395684b1e(level.var_3a6122e97f6eefa0);

      if(activity_instance utility::ent_flag("void_docks_final_wave_spawned")) {
        if(level.var_3a6122e97f6eefa0.size <= 8) {
          activity_instance utility::ent_flag_set("spawn_docks_boss");
        }
      }

      wait 0.5;
    }
  }

  activity_instance utility::ent_flag_wait("spawn_docks_boss");
  activity_instance thread function_1ac72719bcfbae9e();
}

function function_6d3e4c4fe0a745de(requestid, instance, agent, ai_data) {
  level.var_3a6122e97f6eefa0[level.var_3a6122e97f6eefa0.size] = agent;
}

function function_b7d70b2707f190ef(requestid, activity_instance, agent) {
  if(isDefined(activity_instance.var_3a04ef2068c13fc9)) {
    activity_instance.var_3a04ef2068c13fc9 += 1;
  }

  if(!isDefined(activity_instance.var_3a04ef2068c13fc9)) {
    activity_instance.var_3a04ef2068c13fc9 = 0;
  }

  if(activity_instance.var_3a04ef2068c13fc9 == 1) {
    foreach(agent in level.var_3a6122e97f6eefa0) {
      difficulty = utility::random_weighted(["difficulty_easy", "difficulty_normal"], [2, 1]);
      agent ob_story_mission_utils::function_b29ff7916234a2b5(difficulty);
    }

    level.var_bbcde1b0ddd01fd0 = utility::array_removedead_or_dying(level.var_3a6122e97f6eefa0);
  } else if(activity_instance.var_3a04ef2068c13fc9 == 2) {
    level.var_3a6122e97f6eefa0 = arrayremove(level.var_3a6122e97f6eefa0, level.var_bbcde1b0ddd01fd0);

    foreach(agent in level.var_3a6122e97f6eefa0) {
      agent ob_story_mission_utils::function_b29ff7916234a2b5("difficulty_normal");
    }

    level.var_bbcde1b0ddd01fd0 = utility::array_removedead_or_dying(level.var_3a6122e97f6eefa0);
  } else if(activity_instance.var_3a04ef2068c13fc9 == 3) {
    level.var_3a6122e97f6eefa0 = arrayremove(level.var_3a6122e97f6eefa0, level.var_bbcde1b0ddd01fd0);

    foreach(agent in level.var_3a6122e97f6eefa0) {
      agent ob_story_mission_utils::function_b29ff7916234a2b5("difficulty_hard");
    }

    activity_instance utility::ent_flag_set("void_docks_final_wave_spawned");
  }

  activity_instance utility::ent_flag_set("flag_void_docks_enemies_spawned");
}

function function_32247da5db1abd1() {
  activity_instance = self;
  activity_instance notify(#"hash_ac92ba77a44431f8");
  var_39cabfd294764914 = utility::getStruct("void_docks_scene_struct_01", "targetname");
  var_39cac2d294764fad = utility::getStruct("void_docks_scene_struct_02", "targetname");
  var_39cac1d294764d7a = utility::getStruct("void_docks_scene_struct_03", "targetname");
  var_39cabfd294764914 thread scene::play(undefined, ["enter", "loop"], "scene_sat_cin_leo_post_cradle_b");
  var_39cac2d294764fad thread scene::play(undefined, "loop", "sat_ai_leo_post_cradle_01_stage_fight_guild_soldiers");
  var_39cac1d294764d7a thread scene::play(undefined, "loop", "sat_ai_leo_post_cradle_02_back_exit_fight_guild_soldiers");
  wait 6;
  activity_instance notify(#"hash_2a6164fbc6180d9");
  wait 2;

  if(isDefined(var_39cabfd294764914)) {
    var_39cabfd294764914 thread scene::stop();
  }

  if(isDefined(var_39cac2d294764fad)) {
    var_39cac2d294764fad thread scene::stop();
  }

  if(isDefined(var_39cac1d294764d7a)) {
    var_39cac1d294764d7a thread scene::stop();
  }

  activity_instance waittill(#"void_docks_boss_dead");

  if(isDefined(var_39cabfd294764914)) {
    var_39cabfd294764914 scene::cleanup(1);
  }

  if(isDefined(var_39cac2d294764fad)) {
    var_39cac2d294764fad scene::cleanup(1);
  }

  if(isDefined(var_39cac1d294764d7a)) {
    var_39cac1d294764d7a scene::cleanup(1);
  }
}

function function_1ac72719bcfbae9e(var_3c01a278bf4ae1a0) {
  activity_instance = self;
  level endon(#"void_docks_boss_dead");
  activity_instance endon(#"instance_destroyed");
  var_cbd6f0a3b52b57d8 = "void_docks_boss_encounter_vol";
  level.var_4e52f2d80ea168bc = [];
  activity_instance.var_9836cd8c78541fb9 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_cbd6f0a3b52b57d8, 1, 0, 1, 1);

  if(activity_instance.playerparticipants.size <= 2) {
    function_1a9d724a960fa19d(activity_instance.var_9836cd8c78541fb9, "squad_size_small", 1);
  }

  if(activity_instance.playerparticipants.size >= 3) {
    function_1a9d724a960fa19d(activity_instance.var_9836cd8c78541fb9, "squad_size_large", 1);
  }

  if(isDefined(activity_instance.var_9836cd8c78541fb9)) {
    function_ef57f478f96b050c(activity_instance.var_9836cd8c78541fb9, 1);
    ai_spawn_director::function_53289c032f506bb1(activity_instance.var_9836cd8c78541fb9, &function_5182d53a08b3fb0b, []);
    activity_instance namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(activity_instance.var_9836cd8c78541fb9, &function_45e7e20b48c163ad, activity_instance);
    ai_spawn_director::function_71b3c575c1426546(activity_instance.var_9836cd8c78541fb9, &function_e25f92a707284294);
    function_fbe9bb47edbe2d7c(activity_instance.var_9836cd8c78541fb9);
    activity_instance utility::ent_flag_wait("flag_void_docks_boss_spawned");
  }

  activity_instance.boss = ai_spawn_director::spawn_targetname("void_docks_boss_spawn", 1);
  activity_instance notify(#"void_boss_spawned");

  if(isDefined(activity_instance.boss)) {
    if(activity_instance.playerparticipants.size >= 3) {
      activity_instance.boss ob_story_mission_utils::function_b29ff7916234a2b5("difficulty_hard");
    }

    var_147e7301976db302 = activity_instance.boss.health;
    activity_instance.boss metabone::function_13685edc76d22c67("head", var_147e7301976db302 * 0.3, "armor");
    activity_instance utility::ent_flag_set("docks_boss_spawned");
    center_point = utility::getStruct("void_center_struct", "targetname");
    activity_instance.boss setgoalpos(center_point.origin + (0, 600, 0), 800);
  }

  level utility::flag_wait("void_docks_boss_dead");
  wait 3;
  ai_spawn_director::function_c0dbeea93ba5e2fe(activity_instance.var_9836cd8c78541fb9, 1, 1);
}

function function_e25f92a707284294(requestid, instance, agent, ai_data) {
  level.var_4e52f2d80ea168bc[level.var_4e52f2d80ea168bc.size] = agent;
}

function function_45e7e20b48c163ad(requestid, activity_instance, agent) {
  activity_instance utility::ent_flag_set("flag_void_docks_boss_spawned");

  foreach(agent in level.var_4e52f2d80ea168bc) {
    difficulty = utility::random_weighted(["difficulty_easy", "difficulty_normal", "difficulty_hard"], [1, 3, 1]);
    agent ob_story_mission_utils::function_b29ff7916234a2b5(difficulty);
  }
}

function function_5182d53a08b3fb0b(requestid, userdata) {
  if(level utility::flag("void_docks_boss_dead")) {
    return 1;
  }

  return 0;
}

function function_554d88c395684b1e(array) {
  level endon(#"void_docks_boss_dead");
  activity_instance = self;

  foreach(agent in level.var_3a6122e97f6eefa0) {
    if(isalive(agent)) {
      agent function_fa32376aaa88a7a2(agent.origin, 2000);
      var_a6d716663bee7b52 = sortbydistance(activity_instance.playerparticipants, agent.origin);

      if(var_a6d716663bee7b52.size) {
        agent getenemyinfo(var_a6d716663bee7b52[0]);
        agent forcethreatupdate();
      }
    }
  }
}

function function_3511122d801076d5() {
  level endon(#"void_docks_boss_dead");
  activity_instance = self;
  activity_instance thread function_8a4b5830e567ba87();
}

function function_8a4b5830e567ba87() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  center_point = utility::getStruct("void_center_struct", "targetname");
  radius = 1680;
  var_631693a2a75f9966 = 10;
  var_556c8b233a9cc422 = radius;
  circle = function_cf688c9f42a85ed9(center_point.origin, radius, undefined, activity_instance);
  circle hide();
  function_3cd2087fed4e663a(6, 6, 0, 0.8);

  foreach(player in activity_instance.playerparticipants) {
    circle showtoplayer(player);
  }

  wait 6;
  circle thread function_221d829785a0e7ef(center_point, radius, var_556c8b233a9cc422, activity_instance);
  level utility::flag_wait("void_docks_boss_dead");
  activity_instance notify(#"hash_6107a1124bdde767");

  if(isDefined(activity_instance.var_f7af54e3a4e17c28.mapcircle)) {
    activity_instance.var_f7af54e3a4e17c28 game_utility::questcircle_delete();
  }

  if(isDefined(activity_instance.var_f7af54e3a4e17c28)) {
    activity_instance.var_f7af54e3a4e17c28 delete();
    activity_instance.var_f7af54e3a4e17c28 = undefined;
  }
}

function function_221d829785a0e7ef(center_point, radius, var_556c8b233a9cc422, activity_instance) {
  activity_instance endon(#"instance_destroyed");
  level endon(#"hash_6107a1124bdde767");
  level endon(#"void_docks_boss_dead");
  circle = self;
  var_631693a2a75f9966 = 20;
  var_65a86a3faf11e3a6 = radius - 280;
  circle brcirclemoveTo(center_point.origin[0], center_point.origin[1], var_65a86a3faf11e3a6, var_631693a2a75f9966);
  activity_instance thread function_1ba5643bacfcc530(circle, center_point.origin, center_point.origin, radius, var_65a86a3faf11e3a6, var_631693a2a75f9966);
  wait var_631693a2a75f9966;
  radius = var_65a86a3faf11e3a6;
  var_65a86a3faf11e3a6 = radius - 400;
  circle brcirclemoveTo(center_point.origin[0], center_point.origin[1], var_65a86a3faf11e3a6, var_631693a2a75f9966);
  activity_instance thread function_1ba5643bacfcc530(circle, center_point.origin, center_point.origin, radius, var_65a86a3faf11e3a6, var_631693a2a75f9966);
  wait var_631693a2a75f9966;
  radius = var_65a86a3faf11e3a6;
  activity_instance utility::ent_flag_wait("docks_boss_spawned");
  var_65a86a3faf11e3a6 = 1000;
  circle brcirclemoveTo(center_point.origin[0], center_point.origin[1], var_65a86a3faf11e3a6, var_631693a2a75f9966);
  activity_instance thread function_1ba5643bacfcc530(circle, center_point.origin, center_point.origin, radius, var_65a86a3faf11e3a6, var_631693a2a75f9966);
  wait var_631693a2a75f9966;
  var_65a86a3faf11e3a6 = 800;
  circle brcirclemoveTo(center_point.origin[0], center_point.origin[1] + 600, var_65a86a3faf11e3a6, var_631693a2a75f9966);
  activity_instance thread function_1ba5643bacfcc530(circle, center_point.origin, (center_point.origin[0], center_point.origin[1] + 600, center_point.origin[2]), radius, var_65a86a3faf11e3a6, var_631693a2a75f9966);
}

function function_1ba5643bacfcc530(circle, start_pos, end_pos, start_radius, end_radius, duration) {
  assert(isDefined(circle.mapcircle), "<dev string:x86>");
  assert(end_radius > 0, "<dev string:xd3>");
  assert(start_radius > 0, "<dev string:xd3>");
  circle.mapcircle endon(#"death");
  circle endon(#"death");
  start_time = gettime();
  end_time = gettime() + duration * 1000;

  while(gettime() < end_time) {
    frac = math::lerp_fraction(start_time, end_time, gettime());
    radius = math::lerp(start_radius, end_radius, frac);

    if(isDefined(start_pos) && isDefined(end_pos)) {
      pos = vectorlerp(start_pos, end_pos, frac);
      circle game_utility::questcircle_move(pos);
    }

    circle game_utility::function_d46d8731ed9d281(radius);
    wait 0.05;
  }
}

function function_cf688c9f42a85ed9(v_origin, radius = 1024, var_af20df805aa22681 = 10, activity_instance) {
  level endon(#"void_docks_boss_dead");
  activity_instance.var_f7af54e3a4e17c28 = spawnbrcircle(v_origin[0], v_origin[1], radius);
  activity_instance.var_f7af54e3a4e17c28 show();
  activity_instance.var_f7af54e3a4e17c28 game_utility::questcircle_create("testCircle_purple", v_origin, radius);
  activity_instance.var_f7af54e3a4e17c28 game_utility::questcircle_hidefromall();

  foreach(player in activity_instance.playerparticipants) {
    activity_instance.var_f7af54e3a4e17c28 game_utility::questcircle_showtoplayer(player);
  }

  activity_instance.var_1c1949126f0fee1c = var_af20df805aa22681;
  activity_instance.var_f7af54e3a4e17c28 thread function_ab910e1001a78bbe(activity_instance);
  return activity_instance.var_f7af54e3a4e17c28;
}

function function_ab910e1001a78bbe(activity_instance) {
  level endon(#"hash_6107a1124bdde767");
  level endon(#"void_docks_boss_dead");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_f7af54e3a4e17c28 = self;
  var_16fa12dd34d85976 = br_circle::function_60fec44444cbd5d2();

  while(true) {
    if(isDefined(activity_instance.var_f7af54e3a4e17c28)) {
      damagetick = activity_instance.var_1c1949126f0fee1c;

      if(isDefined(activity_instance.circledamagemultiplier)) {
        damagetick = int(damagetick * activity_instance.circledamagemultiplier);
      }

      if(damagetick > 0) {
        dangercircleorigin = activity_instance.var_f7af54e3a4e17c28.origin;
        dangercircleradius = activity_instance.var_f7af54e3a4e17c28.origin[2];

        foreach(player in activity_instance.playerparticipants) {
          if(!(isDefined(player) && isDefined(player.origin))) {
            continue;
          }

          var_d3d5e207911ff294 = 0;

          if(distance2dsquared(dangercircleorigin, player.origin) > dangercircleradius * dangercircleradius) {
            if(isalive(player)) {
              var_d3d5e207911ff294 = 1;

              if(!isDefined(player.var_2f8b6417bc00b4a0)) {
                player.var_2f8b6417bc00b4a0 = gettime();
              }

              modifieddamagetick = player br_circle::function_eaac348121cbeb8c(var_16fa12dd34d85976, damagetick);

              if(gasmask::hasgasmask(player)) {
                if(gasmask::function_e949a578c3db30d(player)) {
                  if(!player.gasmaskequipped) {
                    player br_circle::function_b591cdbc3dcd9112(modifieddamagetick);
                  }

                  player gasmask::processdamage(modifieddamagetick);
                } else if(player.gasmaskhealth <= 0) {
                  player playsoundtoplayer("br_gas_mask_break_plr", player);
                  player br_pickups::function_5375ae93bfe708df();
                  player br_pickups::function_219547e563ff9527();
                } else {
                  if(isDefined(level.var_548004405d16dcf8)) {
                    player[[level.var_548004405d16dcf8]]("aether_gas");
                  }

                  player gasmask::processdamage(modifieddamagetick);
                }
              } else {
                player br_circle::function_b591cdbc3dcd9112(modifieddamagetick);
              }
            } else {
              player.var_2f8b6417bc00b4a0 = undefined;
            }

            continue;
          }

          player.var_2f8b6417bc00b4a0 = undefined;

          if(gasmask::hasgasmask(player)) {
            if(gasmask::function_e949a578c3db30d(player)) {
              continue;
            }

            if(player.gasmaskhealth <= 0) {
              player playsoundtoplayer("br_gas_mask_break_plr", player);
              player br_pickups::function_5375ae93bfe708df();
              continue;
            }

            player br_pickups::function_1c7e4aca3fe152c0("br_circle");
          }
        }
      }
    }

    wait 1;
  }
}

function function_2210121b0d6d1eff(var_8fe65b23a5b0f090) {
  var_2a967179b9d0ed94 = utility::getStructArray("void_teleport_structs_01", "targetname");
  thread function_6070fd94d3acb72a(var_2a967179b9d0ed94, "player_teleported_to_void_docks");
  wait 8;
  activity_instance = self;
  self notify(#"all_crates_exploded");
  var_3ab68027e51042c7 = 10;
  squad = teams::function_72b89edf6b47c40a(activity_instance.playerparticipants[0]);
  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("avalon_heavy", var_3ab68027e51042c7, undefined, activity_instance.playerparticipants, undefined, undefined, 0);

  foreach(player in squad.players) {
    player hud_util::function_a7b5c7ac6074b623("red_tint", "white", (0.375, 0, 0.02));
    player thread hud_util::fade_out(3, "red_tint");
  }

  wait 3;
  activity_instance function_a109e784e9b23f56(squad);
  activity_instance thread function_491a80b0a766d0fc();
  activity_instance thread function_b66634e17350e8c8(squad);
  wait 3;
  thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("avalon_heavy", 4, undefined, activity_instance.playerparticipants, undefined, undefined, 0);

  foreach(player in squad.players) {
    player thread hud_util::fade_in(3, "red_tint");
    playFX(level._effect["taurus_cradle_spawn_vfx"], player.origin, undefined, undefined, player);
  }
}