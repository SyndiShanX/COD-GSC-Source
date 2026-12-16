/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_77f249c47bed871b.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\mp\overlord.gsc;
#using script_169d47bdecd29782;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1b56c93663a131b8;
#using script_2a9058c1321cd25d;
#using script_3edd59d0d3fc3262;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ob\systems\ob_laststand.gsc;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using script_636bd827a012af12;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using script_6e05fdc2c6f5fa06;
#using script_78c71390bb3043df;
#using script_7e49e414c2648d6f;
#using script_96d3ed6f46e10f4;
#using scripts\anim\dialogue;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\chyron;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_paths;
#using scripts\common\vehicle_spawn;
#using scripts\mp\armor;
#using scripts\mp\class;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;
#using scripts\mp\loot\common_item;

#namespace namespace_f5ed59d2b1b0f45f;

function private autoexec __init__system__() {
  system::register(#"hash_3ea5da1a459b8d5c", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();

  if(!var_bee88dc45b24de19.var_49178f6e5c220274) {
    return;
  }

  activity_common::registeractivitytype("REV_OB_TAURUS_INTRO", &activity_type_init);
  level callback::add(#"hash_cc06eb1d45f33a0c", &function_a14472827f675095);
  utility::add_fx("taurus_intro_safehouse_smoke", "vfx_sat_wc_avalon_ob_safe_house_smk");
}

function function_a14472827f675095(params) {
  self notify(#"hash_e96a17e5426e87df");
  self endon(#"hash_e96a17e5426e87df");
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::flag_wait("scriptables_ready");
  utility::ent_flag_wait("squad_play_begin");
  namespace_299913de46d0a77::function_6cbd020a22fe877b(self, #"taurus_intro");

  while(!isDefined(level.var_4ff40a9a8b55e95)) {
    waitframe();
  }

  if(!isDefined(level.var_519484a5bdaa7c24)) {
    classtableentry = getscriptbundle(hashcat(%"classtableentry:", "classtableentry_sat_ob_taurus_intro_loadout"));
    level.var_519484a5bdaa7c24 = {
      #var_580e4aea7c7b515e: "starting_loadout", #var_2ca80bcc5333a5a4: class::function_79947c7814a64d0e(classtableentry)
    };
  }

  function_d626cc76cae468c1(self, level.var_519484a5bdaa7c24, 3);

  if(!isDefined(level.var_4ff40a9a8b55e95.var_5ac2b33a07d16f6a[self.sessionsquadid])) {
    var_8fe65b23a5b0f090 = {
      #sessionsquadid: self.sessionsquadid, #team: self.team
    };
    level.var_4ff40a9a8b55e95.var_5ac2b33a07d16f6a[self.sessionsquadid] = var_8fe65b23a5b0f090;
    level.var_4ff40a9a8b55e95 thread function_5fef97ffe1e5b438(var_8fe65b23a5b0f090);
  } else {
    var_8fe65b23a5b0f090 = level.var_4ff40a9a8b55e95.var_5ac2b33a07d16f6a[self.sessionsquadid];

    if(var_8fe65b23a5b0f090.var_25decd219d3e0b7c) {
      ob_story_mission_utils::function_b4f8ffb53f1b8f04(level.var_4ff40a9a8b55e95.objective_id, [self]);
      logstring("[Taurus] Showing objective marker to player : " + level.var_4ff40a9a8b55e95.objective_id);
    }
  }

  foreach(var_8a52f1ad442f7d5c in level.var_da660fbb5b0731a5) {
    namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(var_8a52f1ad442f7d5c, [self]);
  }

  activity_participation::function_bc67362dace4370c(level.var_4ff40a9a8b55e95, self, "PlayerJoinedInteract");
  thread function_4a88b972a328643d();
}

function private function_d626cc76cae468c1(player, loadout, var_7c0d29caa7b948c6) {
  if(loadout && player.var_424d3c02b8e7ec3c != loadout.var_580e4aea7c7b515e) {
    player thread ob_story_mission_utils::function_96a2f57e9afcdff1(player, loadout.var_2ca80bcc5333a5a4, var_7c0d29caa7b948c6, "primary", 1);
    player.var_424d3c02b8e7ec3c = loadout.var_580e4aea7c7b515e;
    offhands = player getweaponslistoffhands();

    foreach(offhand in offhands) {
      if(issubstr(offhand.basename, "cluster")) {
        player setweaponammoclip(offhand, 1);
      }
    }
  }

  player armor::function_b359444c252374fc(3);

  if(!isDefined(player.maxarmorhealth)) {
    player.maxarmorhealth = 150;
  }

  player armor::setarmorhealth(player.maxarmorhealth);
}

function function_5fef97ffe1e5b438(var_8fe65b23a5b0f090) {
  activity_instance = self;
  var_8fe65b23a5b0f090 endon(#"squad_empty");
  var_64bb57aa2d6e8b35 = function_8aa672a8312c4734(var_8fe65b23a5b0f090);
  var_64bb57aa2d6e8b35 utility::ent_flag_wait("squad_play_begin");
  var_64bb57aa2d6e8b35 childthread function_fbf945ad11b5adbb(activity_instance);
  level utility::flag_wait("ob_infil_completed");
  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("sat_cin_taurus_intro_flythrough", {
    #timeout: 16, #var_f30dcea9829795ca: 1, #countdown: 0, #players: function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090)
  });
  var_64bb57aa2d6e8b35 coop::function_dd1f5272db910886("sat_taurus_load", {
    #timeout: 42, #var_f30dcea9829795ca: 1, #countdown: 0, #players: function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090)
  });
  activity_instance notify(#"hash_ccf4b38a1455bdaf");
  function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090)[0] chyron::function_a6d314bf326b0e52("taurus_intro");
  level thread function_cddb50034003950e(var_8fe65b23a5b0f090);
  activity_instance thread taurus_intro_safehouse_smoke_vfx(var_8fe65b23a5b0f090);
  activity_instance thread function_ef661edfa2107845(var_8fe65b23a5b0f090);
  activity_instance thread function_d57b12d44daf3bc(var_8fe65b23a5b0f090);
  activity_instance thread function_1f09b37bfa28845e(var_8fe65b23a5b0f090);
  ob_story_mission_utils::function_b3e9457491e7af72(%"hash_503954115911e84", function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
  activity_instance thread function_16217dcad41bf832(var_8fe65b23a5b0f090);
  activity_instance thread function_52892ca1b01f9412();
  activity_instance thread function_50a0859725993579(var_8fe65b23a5b0f090);
  var_8fe65b23a5b0f090.squad = var_8fe65b23a5b0f090.sessionsquadid;
  activity_instance thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "taurus_intro_obj_marker", "sat_ob_objectivemarker_location", "taurus_intro_obj_done", "taurus_intro_obj_done_player", var_8fe65b23a5b0f090, 0, 0, 0, 1);
  var_8fe65b23a5b0f090.var_25decd219d3e0b7c = 1;
  trigger = getnoentvolumearray("taurus_intro_saferoom_trigger", #targetname)[0];

  if(isDefined(trigger)) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
    var_8e8a0ccf37a88121 = 0;

    while(!var_8e8a0ccf37a88121 && var_64bb57aa2d6e8b35.players.size > 0) {
      foreach(player in var_64bb57aa2d6e8b35.players) {
        trigger waittill(#"trigger", ent);

        if(isPlayer(ent)) {
          foreach(player in var_64bb57aa2d6e8b35.players) {
            if(player == ent) {
              var_8e8a0ccf37a88121 = 1;
              break;
            }
          }
        }
      }

      waitframe();
    }
  } else {
    var_8fe65b23a5b0f090 function_88feaca9ce5866d(var_8fe65b23a5b0f090, "taurus_intro_obj_marker", undefined, 100);
  }

  var_8fe65b23a5b0f090.var_25decd219d3e0b7c = 0;
  activity_instance notify(#"hash_9c2a25028d5b10f6");
  wait 1;
  level overlord::playevent("taurus_intro_regroup_supplies_marshall", function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
  activity_instance thread function_23323337bf1c77fa(var_8fe65b23a5b0f090);
  result = utility::waittill_any_ents_or_timeout_return(12, activity_instance, "player_has_left_saferoom");
  activity_instance.var_a8a87c41dc1db24e = 1;
  namespace_299913de46d0a77::mark_complete(function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090), #"taurus_intro");
  activity_instance_common::endactivity(activity_instance, 1);
  activity_participation::function_dd782fbeb3b07e39(activity_instance, function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
}

function function_fbf945ad11b5adbb(activity_instance) {
  level endon(#"game_ended");
  self notify(#"hash_8d8de38ca72546ee");
  self endon(#"hash_8d8de38ca72546ee");
  activity_instance endon(#"reset");
  squad = self;
  assert(snd::issquad(squad));
  assert(isPlayer(squad.players[0]));
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);

  if(!arraycontains(["taurus_intro", "taurus_destroy_supplies", "taurus_cradle_vents"], var_950c5eed6692bff6.var_95187d00e551cc6)) {
    return;
  }

  namespace_299913de46d0a77::function_800aae15896dfec6(squad.players, #"taurus_intro");
  waittillframeend();
  assert(isPlayer(squad.players[0]));
  var_950c5eed6692bff6 = namespace_299913de46d0a77::function_35a4b91d1599df3e(squad.players[0]);
  assert(isstruct(var_950c5eed6692bff6) && isstring(var_950c5eed6692bff6.var_95187d00e551cc6));
  utility::flag_wait("ob_infil_completed");
  activity_instance waittill(#"hash_ccf4b38a1455bdaf");
  namespace_6d6019dc2e6fcbab::function_7ee02eb25f9c959d(squad, "mx_avalon_restricted_area_d_lp", 6, 115, 8, 32, 32);
  activity_instance waittill(#"hash_44d41cc6c4d55bb4");
  wait 2;
  snd::function_c401f0837df862eb(squad);
  namespace_6d6019dc2e6fcbab::function_abf4f3403bb1b0e4(squad, "mx_avalon_combat_c_lp");
  activity_instance waittill(#"hash_9c2a25028d5b10f6");
}

function function_23323337bf1c77fa(var_8fe65b23a5b0f090) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_137a224e63fac9f9 = squared(400);
  struct = utility::getStruct("taurus_intro_obj_marker", "targetname");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  player_left = 0;
  var_66565a6231a1994a = [];

  while(!player_left && var_64bb57aa2d6e8b35.players.size > 0) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(isDefined(player)) {
        var_3c033499e8ad713 = distance2dsquared(struct.origin, player.origin);

        if(var_3c033499e8ad713 < var_137a224e63fac9f9) {
          var_1cf64adc75feffb9 = abs(struct.origin[2] - player.origin[2]);

          if(var_1cf64adc75feffb9 < 90) {
            if(!arraycontains(var_66565a6231a1994a, player)) {
              var_66565a6231a1994a[var_66565a6231a1994a.size] = player;
            }
          }

          continue;
        }

        if(var_3c033499e8ad713 > var_137a224e63fac9f9) {
          if(arraycontains(var_66565a6231a1994a, player)) {
            player_left = 1;
            break;
          }
        }
      }
    }

    waitframe();
  }

  activity_instance notify(#"player_has_left_saferoom");
}

function function_4a88b972a328643d() {
  self waittill(#"hash_1b6b9613636daa6a");

  if(isDefined(level.var_4ff40a9a8b55e95.objective_id)) {
    ob_story_mission_utils::function_bf67716fb8dfd3d4(level.var_4ff40a9a8b55e95.objective_id, [self]);
  }

  thread function_a14472827f675095({});
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_TAURUS_INTRO", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_TAURUS_INTRO", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_TAURUS_INTRO", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_OB_TAURUS_INTRO", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_TAURUS_INTRO");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_TAURUS_INTRO");
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_4ff40a9a8b55e95 = activity_instance;
  level.var_4ff40a9a8b55e95.var_5ac2b33a07d16f6a = [];

  if(!isDefined(level.var_d746e258b2022d73)) {
    thread function_afd9dc1f136e3304();
    function_96aaae09dbf0e924();
    level thread function_73f4a7a7bb23c69a();
    namespace_299913de46d0a77::function_e6799e9a19df2365("s_taurus_caches");
    namespace_299913de46d0a77::function_e6799e9a19df2365("s_taurus_boss_caches");
    level thread function_aeb0a8a1f9858002();
    thread taurus_intro_saferoom_window_blocker();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function taurus_intro_saferoom_window_blocker() {
  utility::flag_wait("scriptables_ready");
  scriptables = getentitylessscriptablearray("taurus_intro_saferoom_window_blocker", #script_noteworthy);

  foreach(scriptable in scriptables) {
    if(isDefined(scriptable)) {
      scriptable setscriptablepartstate("model", "visible");
    }
  }
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance thread function_1b10585c0a2c7dc6("REV_OB_TAURUS_INTRO", activity_instance.varianttag);
}

function function_1b10585c0a2c7dc6(activity, variant) {
  level endon(#"game_ended");
  activity_instance = self;
  var_380798684b2af534 = level.var_e607236b193eb0c1.var_5992a4946aeeca5a[activity_instance.varianttag];
  activity_instance waittill(#"instance_destroyed");
  level.var_4ff40a9a8b55e95.var_5ac2b33a07d16f6a = [];
  level namespace_f072bc6489450c19::function_d65108bd52726c7c(var_380798684b2af534, undefined);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance.var_a8a87c41dc1db24e = undefined;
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

  if(!activity_instance.playerparticipants.size) {
    level.var_4ff40a9a8b55e95.var_5ac2b33a07d16f6a = [];

    if(!activity_instance.var_a8a87c41dc1db24e && activity_instance_common::getactivitystate(activity_instance) == "Active") {
      activity_instance_common::endactivity(activity_instance, 0);
    }
  }
}

function taurus_intro_safehouse_smoke_vfx(var_8fe65b23a5b0f090) {
  activity_instance = self;
  var_8fe65b23a5b0f090 function_88feaca9ce5866d(var_8fe65b23a5b0f090, "taurus_intro_obj_marker", undefined, 2000);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);

  if(var_64bb57aa2d6e8b35.players.size == 0) {
    return;
  }

  struct = utility::getStruct("taurus_intro_safehouse_smoke_vfx", "targetname");

  if(!isDefined(struct)) {
    return;
  }

  tag_origin = utility::function_1808878d1c511ce8(struct.origin, struct.angles);
  playFXOnTag(utility::getfx("taurus_intro_safehouse_smoke"), tag_origin, "tag_origin");
  result = var_8fe65b23a5b0f090 utility::waittill_any_return("players_teleported_to_void_docks", "squad_empty");
  killfxontag(utility::getfx("taurus_intro_safehouse_smoke"), tag_origin, "tag_origin");
  wait 1;
  utility::array_delete([tag_origin]);
}

function function_ef661edfa2107845(var_8fe65b23a5b0f090) {
  activity_instance = self;
  activity_instance.var_e13ea20d2b31d303 = namespace_cf9a4f547edbca10::function_879241d6eca278b();
  activity_instance thread function_4dd4275155c5d3d4("taurus_intro_regroup_vehicle_air_start", var_8fe65b23a5b0f090);
  activity_instance thread function_4dd4275155c5d3d4("taurus_intro_regroup_vehicle_air_2_start", var_8fe65b23a5b0f090);
  activity_instance thread function_4dd4275155c5d3d4("taurus_intro_regroup_vehicle_air_3_start", var_8fe65b23a5b0f090);
}

function function_4dd4275155c5d3d4(var_27bc8d68a7950184, var_8fe65b23a5b0f090) {
  activity_instance = self;
  level.var_a197f2776723bff4 = namespace_cf9a4f547edbca10::function_879241d6eca278b();
  var_5d227cecd1afd2d0 = utility::getStruct(var_27bc8d68a7950184, "targetname");

  if(!isDefined(var_5d227cecd1afd2d0)) {
    return;
  }

  var_5d227cecd1afd2d0 vehicle_spawn::set_flag(10);
  var_d002abf0cdf98e94 = utility::getStruct(var_5d227cecd1afd2d0.target, "targetname");
  var_7aebe366e4420a41 = utility::getStruct(var_d002abf0cdf98e94.target, "targetname");
  var_45c98d2eb68a6e0c = removesubstr(var_27bc8d68a7950184, "_start");
  var_e4199ca140e107b4 = utility::getStruct(var_45c98d2eb68a6e0c + "_delete", "targetname");
  var_1d847054e3aef4b0 = {
    #isattacking: 0, #var_24954f14e27b448d: 1, #spawnnode: var_5d227cecd1afd2d0
  };
  var_4dd4275155c5d3d4 = activity_instance[[level.var_a197f2776723bff4.spawn]](var_1d847054e3aef4b0);

  if(!isDefined(var_4dd4275155c5d3d4)) {
    return;
  }

  var_4dd4275155c5d3d4 endon(#"death");
  var_4dd4275155c5d3d4 vehicle_allowplayerstandon(0);
  var_4dd4275155c5d3d4 thread function_e74bd22f88173f3(activity_instance);
  var_4dd4275155c5d3d4.exitnode = var_7aebe366e4420a41;
  tag_origin = utility::function_1808878d1c511ce8(var_d002abf0cdf98e94.origin, var_d002abf0cdf98e94.angles);
  var_4dd4275155c5d3d4 thread utility::delete_on_death(tag_origin);
  var_4dd4275155c5d3d4 thread[[level.var_a197f2776723bff4.var_6fc2f4f8c208d047]](tag_origin);
  var_4dd4275155c5d3d4 vehicle_setspeed(80, 25, 25);
  var_4dd4275155c5d3d4 function_37a0dbe2bdc3e74d(var_4dd4275155c5d3d4.exitnode.origin, 1, 50, 1);
  result = var_4dd4275155c5d3d4 utility::waittill_any_return("near_goal", "participating_player_attacked_taurus_intro_vtol");

  if(result == "near_goal") {
    if(!issubstr(var_7aebe366e4420a41.targetname, "land")) {
      wait 5;
    }

    var_4dd4275155c5d3d4 thread[[level.var_a197f2776723bff4.flyaway]]();
    return;
  }

  if(isDefined(var_4dd4275155c5d3d4.attacker)) {
    player = var_4dd4275155c5d3d4.attacker;
  } else {
    player = level.var_a197f2776723bff4.playerparticipants[0];
  }

  var_4dd4275155c5d3d4.var_a5c8c5e9fdcc15be = player;
  var_4dd4275155c5d3d4 thread[[level.var_a197f2776723bff4.var_6fc2f4f8c208d047]](player);
  var_4dd4275155c5d3d4.exitnode = var_e4199ca140e107b4;
  var_4dd4275155c5d3d4 thread function_41a1421496eb59eb();
  var_4dd4275155c5d3d4 thread function_35f3dd5468f91472(var_8fe65b23a5b0f090);
  var_4dd4275155c5d3d4 thread function_5cbb75887a45e42c(var_8fe65b23a5b0f090);
  var_4dd4275155c5d3d4 thread function_4cd49bbdefa25f55(var_8fe65b23a5b0f090);
}

function function_e74bd22f88173f3(activity_instance) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"participating_player_attacked_taurus_intro_vtol");
  self endon(#"death");
  self waittill(#"damage", damage, attacker, direction_vec, point, damagetype, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

  if(isPlayer(attacker)) {
    foreach(player in activity_instance.playerparticipants) {
      if(attacker == player) {
        if(!isDefined(activity_instance.var_7b17be6c04f645e2)) {
          activity_instance.var_7b17be6c04f645e2 = 1;
          self notify(#"participating_player_attacked_taurus_intro_vtol");
          activity_instance notify(#"participating_player_attacked_taurus_intro_vtol");
          self.attacker = attacker;
        }
      }
    }
  }
}

function private function_41a1421496eb59eb() {
  self endon(#"death");
  self endon(#"flyaway");

  while(true) {
    if(!self.isattacking) {
      self[[level.var_a197f2776723bff4.var_e0abc6b3154a4c46]]();
    }

    wait 5;

    if(self.isattacking) {
      self[[level.var_a197f2776723bff4.var_b0afd95ffc15aaee]]();
    }

    wait 3;
  }
}

function private function_35f3dd5468f91472(var_8fe65b23a5b0f090) {
  self endon(#"death");
  self endon(#"flyaway");

  while(true) {
    function_cd3756da4e5470f7(var_8fe65b23a5b0f090);
    waitframe();
  }
}

function private function_cd3756da4e5470f7(var_8fe65b23a5b0f090) {
  var_f0a13c26c5bbfbf7 = self.var_a5c8c5e9fdcc15be;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);

  if(!var_f0a13c26c5bbfbf7 || !function_65f4adfe6b7a9508(var_f0a13c26c5bbfbf7)) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(isDefined(player)) {
        if(function_65f4adfe6b7a9508(player)) {
          self[[level.var_a197f2776723bff4.var_6fc2f4f8c208d047]](player);
          self.var_a5c8c5e9fdcc15be = player;
          break;
        }
      }
    }
  }
}

function private function_65f4adfe6b7a9508(player, agent = undefined) {
  if(isDefined(agent)) {
    if(distancesquared(player.origin, agent.origin) > squared(5000)) {
      return false;
    }
  }

  return !player::isinlaststand(player) && !player ob_laststand::is_eliminated();
}

function private function_5cbb75887a45e42c(var_8fe65b23a5b0f090) {
  self notify(#"hash_881e633fd3adfcb6");
  self endon(#"hash_881e633fd3adfcb6");
  self endon(#"death");
  self endon(#"flyaway");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);

  while(true) {
    var_5f5c5a0192d0043e = 0;

    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(isDefined(player)) {
        if(!is_eliminated(player)) {
          var_5f5c5a0192d0043e = 1;
          break;
        }
      }
    }

    if(!var_5f5c5a0192d0043e) {
      self thread[[level.var_a197f2776723bff4.flyaway]]();
      return;
    }

    waitframe();
  }
}

function private is_eliminated(player) {
  return player ob_laststand::is_eliminated();
}

function function_4cd49bbdefa25f55(var_8fe65b23a5b0f090) {
  self endon(#"death");
  self endon(#"flyaway");
  result = var_8fe65b23a5b0f090 utility::waittill_any_return("players_teleported_to_void_docks", "squad_empty");
  self thread[[level.var_a197f2776723bff4.flyaway]]();
}

function function_d57b12d44daf3bc(var_8fe65b23a5b0f090) {
  activity_instance = self;
  startnode = getvehiclenode("taurus_intro_regroup_vehicle_ground_start", "targetname");

  if(!isDefined(startnode)) {
    return;
  }

  function_bcc8772e298e607b();

  if(isDefined(level.var_d57b12d44daf3bc)) {
    return;
  }

  spawndata = spawnStruct();
  spawndata.origin = startnode.origin;
  spawndata.angles = startnode.angles;
  spawndata.initai = 1;
  spawndata vehicle_spawn::prevent_respawn();
  vehicle = vehicle::spawn(%"hash_3de7997ce7ce8832", spawndata);
  waitframe();

  if(!isent(vehicle)) {
    return;
  }

  vehicle endon(#"entitydeleted");
  level.var_d57b12d44daf3bc = vehicle;
  vehicle_occupancy::set_team(vehicle, "team_hundred_ninety");
  vehicle_interact::allow_use(vehicle, 0);
  vehicle vehicle_paths::function_53e592e2d38c05ca();
  endnode = getvehiclenode("taurus_intro_regroup_vehicle_ground_end", "targetname");

  if(isDefined(endnode)) {
    vehicle function_eb88c4e66edbc855("p2p", "goalPoint", endnode.origin);
  }

  var_8fe65b23a5b0f090 function_88feaca9ce5866d(var_8fe65b23a5b0f090, "taurus_intro_house_center_struct", "taurus_intro_vehicle_moving", 12600);
  vehicle vehicle_paths::vehicle_init_path_radiant();
  vehicle thread vehicle::attach_vehicle_and_gopath(startnode);
  vehicle vehicle_turnengineon();
  activity_instance.var_3ac9594100a4c805 = [];

  if(!isDefined(level.default_goalradius)) {
    level.default_goalradius = 2048;
  }

  activity_instance.var_b8f975e6571ac391 = ai_spawn_director::spawn_request("ai_encounter:sat_ob_taurus_intro_rider_enc", vehicle.origin, 128, 1, 1, 0);
  ai_spawn_director::function_71b3c575c1426546(activity_instance.var_b8f975e6571ac391, &function_de7564060c1d1036, activity_instance);
  function_64ac8c4e752f4dca(activity_instance.var_b8f975e6571ac391, 0);
  function_c505198907e0d306(activity_instance.var_b8f975e6571ac391, vehicle);
  vehicle endon(#"death");
  vehicle utility::waittill_any_timeout(30, "goal", "near_goal", "path_blocked");

  if(vehicle hascomponent("p2p")) {
    vehicle removecomponent("p2p");
  }

  if(vehicle hascomponent("path")) {
    vehicle removecomponent("path");
  }

  if(vehicle hascomponent("animator")) {
    vehicle removecomponent("animator");
  }

  result = utility::waittill_any_ents_return(vehicle, "unloaded", var_8fe65b23a5b0f090, "players_teleported_to_void_docks", var_8fe65b23a5b0f090, "squad_empty");

  if(result == "unloaded") {
    vehicle vehicleclearanims();
    vehicle_occupancy::set_team(vehicle, "neutral");
    vehicle_interact::allow_use(vehicle, 1);
    result = var_8fe65b23a5b0f090 utility::waittill_any_return("players_teleported_to_void_docks", "squad_empty");
  }

  function_bcc8772e298e607b();
}

function function_bcc8772e298e607b() {
  if(isDefined(level.var_d57b12d44daf3bc)) {
    var_1ef51be87699e67e = 0;
    var_abe6503076c0ca72 = squared(500);

    foreach(player in level.players) {
      if(isDefined(player)) {
        dist = distancesquared(player.origin, level.var_d57b12d44daf3bc.origin);

        if(dist < var_abe6503076c0ca72) {
          var_1ef51be87699e67e = 1;
          break;
        }
      }
    }

    if(var_1ef51be87699e67e) {
      return;
    }

    level.var_d57b12d44daf3bc delete();
  }
}

function function_de7564060c1d1036(requestid, userdata, agent, data) {
  agent endon(#"death");
  activity_instance = userdata;

  if(activity_instance.var_3ac9594100a4c805.size == 0) {
    agent.var_301b7288349824e0 = utility::getStruct("taurus_intro_regroup_goal_03", "targetname");
    agent.var_73b8002ea49e30f = utility::getStruct("taurus_intro_vehicle_rider_path_1", "targetname");
    agent.script_noteworthy = "taurus_intro_regroup_ground_vehicle_rider_1";
  } else {
    agent.var_301b7288349824e0 = utility::getStruct("taurus_intro_regroup_goal_04", "targetname");
    agent.var_73b8002ea49e30f = utility::getStruct("taurus_intro_vehicle_rider_path_2", "targetname");
    agent.script_noteworthy = "taurus_intro_regroup_ground_vehicle_rider_2";
  }

  activity_instance.var_3ac9594100a4c805[activity_instance.var_3ac9594100a4c805.size] = agent;
  agent thread function_dc4edacc0a2bdd85(activity_instance);
  agent waittill(#"unloaded");
  wait 2;

  if(!isDefined(agent.var_7a4b72fab99e9f7f)) {
    agent.goalradius = 32;
    agent thread namespace_56c17948148b183f::go_to_node(agent.var_73b8002ea49e30f);
    agent waittill(#"stealth_combat");
    agent notify(#"stop_going_to_node");
    agent clearpath();
  }

  agent setgoalpos(agent.var_301b7288349824e0.origin, agent.var_301b7288349824e0.radius);
}

function function_1f09b37bfa28845e(var_8fe65b23a5b0f090) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_8fe65b23a5b0f090 endon(#"squad_empty");
  level endon(#"game_ended");
  wait 1;
  level overlord::playevent("taurus_intro_briefing_marshall", function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
  wait 5;
  thread function_7c7ffc0b5760622(var_8fe65b23a5b0f090);
  activity_instance thread function_6944a240c35b129b(var_8fe65b23a5b0f090);
  var_8fe65b23a5b0f090 function_88feaca9ce5866d(var_8fe65b23a5b0f090, "taurus_intro_obj_marker", undefined, 2000);
  activity_instance notify(#"hash_44d41cc6c4d55bb4");
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  taurus_intro_respawn_structs = utility::getStructArray("taurus_intro_respawn_structs", "targetname");
  var_64bb57aa2d6e8b35 thread namespace_299913de46d0a77::function_fdb4e3d9c458f254(taurus_intro_respawn_structs, 0.15);
  level overlord::playconversation("taurus_intro_safehouse_located", function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090), undefined, 1);
}

function function_7c7ffc0b5760622(var_8fe65b23a5b0f090) {
  level overlord::playconversation("taurus_intro_start_karma", function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
  self notify(#"hash_c78deaae63f48c5e");
}

function function_6944a240c35b129b(var_8fe65b23a5b0f090) {
  activity_instance = self;
  activity_instance endon(#"hash_44d41cc6c4d55bb4");
  activity_instance waittill(#"hash_c78deaae63f48c5e");
  wait 60;
  level overlord::playevent("taurus_intro_supply_drop_nag_1_marshall", function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090));
}

function private function_aeb0a8a1f9858002() {
  var_5932179f78a5fc3c = utility::getStructArray("taurus_ability_case", "targetname");
  level.var_da660fbb5b0731a5 = [];

  foreach(var_91507d2a1dc52ea7 in var_5932179f78a5fc3c) {
    if(isDefined(var_91507d2a1dc52ea7) && isDefined(var_91507d2a1dc52ea7.script_noteworthy)) {
      switch (var_91507d2a1dc52ea7.script_noteworthy) {
        case #"hash_2c9d82b3cfcbe8f6":
          level.var_d746e258b2022d73 = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_91507d2a1dc52ea7.origin, "super_shadow_break", "super_war_machine", #"default", var_91507d2a1dc52ea7.angles);

          if(!arraycontains(level.var_da660fbb5b0731a5, level.var_d746e258b2022d73)) {
            level.var_da660fbb5b0731a5[level.var_da660fbb5b0731a5.size] = level.var_d746e258b2022d73;
          }

          break;
        case #"hash_2c9d81b3cfcbe763":
          level.var_d746e358b2022fa6 = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_91507d2a1dc52ea7.origin, "super_grappling_hook_sm", "super_mega_jump", #"tactical", var_91507d2a1dc52ea7.angles);

          if(!arraycontains(level.var_da660fbb5b0731a5, level.var_d746e358b2022fa6)) {
            level.var_da660fbb5b0731a5[level.var_da660fbb5b0731a5.size] = level.var_d746e358b2022fa6;
          }

          break;
        case #"hash_8d22f5f3a672da30":
          level.var_53f47955fc6ea85b = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_91507d2a1dc52ea7.origin, "super_vision_pulse", "super_active_camo", #"default", var_91507d2a1dc52ea7.angles);

          if(!arraycontains(level.var_da660fbb5b0731a5, level.var_53f47955fc6ea85b)) {
            level.var_da660fbb5b0731a5[level.var_da660fbb5b0731a5.size] = level.var_53f47955fc6ea85b;
          }

          break;
        case #"hash_8d22f8f3a672dee9":
          level.var_53f47a55fc6eaa8e = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_91507d2a1dc52ea7.origin, "super_portal_summon", "super_black_hat", #"tactical", var_91507d2a1dc52ea7.angles);

          if(!arraycontains(level.var_da660fbb5b0731a5, level.var_53f47a55fc6eaa8e)) {
            level.var_da660fbb5b0731a5[level.var_da660fbb5b0731a5.size] = level.var_53f47a55fc6eaa8e;
          }

          break;
        case #"hash_7a13b672c5d99486":
          level.var_9ed80a21bcb2563d = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_91507d2a1dc52ea7.origin, "super_bubble_shield", "super_survival_life_drain", #"default", var_91507d2a1dc52ea7.angles);

          if(!arraycontains(level.var_da660fbb5b0731a5, level.var_9ed80a21bcb2563d)) {
            level.var_da660fbb5b0731a5[level.var_da660fbb5b0731a5.size] = level.var_9ed80a21bcb2563d;
          }

          break;
        case #"hash_3407f1a5c6c56e13":
          level.var_41dc227cb8083034 = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_91507d2a1dc52ea7.origin, "super_grappling_hook_sm", "super_mega_jump", #"tactical", var_91507d2a1dc52ea7.angles);

          if(!arraycontains(level.var_da660fbb5b0731a5, level.var_41dc227cb8083034)) {
            level.var_da660fbb5b0731a5[level.var_da660fbb5b0731a5.size] = level.var_41dc227cb8083034;
          }

          break;
        default:
          break;
      }
    }
  }

  var_9a7d77db977d41c3 = utility::getStruct("void_ability_case", "targetname");

  if(isDefined(var_9a7d77db977d41c3)) {
    level.var_2002c70f2215ca2f = namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_9a7d77db977d41c3.origin, "super_shadow_break", "super_survival_life_drain", #"default");

    if(isDefined(level.var_2002c70f2215ca2f)) {
      level.var_da660fbb5b0731a5[level.var_da660fbb5b0731a5.size] = level.var_2002c70f2215ca2f;
    }
  }

  foreach(var_78e3fae7e2aae229 in level.var_da660fbb5b0731a5) {
    namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(var_78e3fae7e2aae229);
  }
}

function private function_96aaae09dbf0e924() {
  if(!isDefined(var_7f82eb5ea8811a76)) {
    var_7f82eb5ea8811a76 = [];
  }

  var_7f82eb5ea8811a76 = namespace_b5d6686c7416637::function_a315cc5d1dee425a("e_cover_taurus");
  waitframe();
  function_4338c932bba76740();
}

function private function_4338c932bba76740() {
  namespace_20068dc888f24d36::function_32cfd42b1e17145d("e_covernode_taurus");
}

function function_16217dcad41bf832(var_8fe65b23a5b0f090) {
  var_8fe65b23a5b0f090 endon(#"squad_empty");
  level endon(#"game_ended");
  activity_instance = self;
  var_bd3dc139b2001bb2 = "enc_taurus_intro_regroup_vol";
  self.var_703811c79cf17f5 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_bd3dc139b2001bb2, 1, 0, 1, 2);
  ai_spawn_director::function_71b3c575c1426546(self.var_703811c79cf17f5, &function_48e976321b761e73, self);
  taurus_intro_house_center_struct = utility::getStruct("taurus_intro_house_center_struct", "targetname");
  var_8fe65b23a5b0f090 function_88feaca9ce5866d(var_8fe65b23a5b0f090, "taurus_intro_house_center_struct", undefined, 2200);
  activity_instance thread function_9f540d83cbd748dc(var_8fe65b23a5b0f090);
  activity_instance waittill(#"hash_d1253585f75ec92");
  result = utility::waittill_any_ents_or_timeout_return(5, activity_instance, "taurus_intro_stealth_broke_enemy_vo");
  wait 1;

  if(isDefined(activity_instance.var_efd02fdad71f0fa3)) {
    player = activity_instance.var_efd02fdad71f0fa3;
  } else {
    player = activity_instance.playerparticipants[0];
  }

  if(isDefined(player)) {
    closest_enemy = player getclosestenemy(1500, 120, 1);
  }

  if(!isDefined(closest_enemy)) {
    activity_instance.var_f4d56b10378f679e utility::array_removedead_or_dying(activity_instance.var_f4d56b10378f679e);
    closest_enemy = utility::array_random(activity_instance.var_f4d56b10378f679e);
  }

  if(isDefined(closest_enemy)) {
    closest_enemy dialogue::say("dx_wc_wtau_tmis_guia_needsomereinforcemen");
  }
}

function function_9f540d83cbd748dc(var_8fe65b23a5b0f090) {
  var_8fe65b23a5b0f090 endon(#"squad_empty");
  level endon(#"game_ended");
  activity_instance = self;

  if(!isDefined(activity_instance.var_fa962ba5d3830b04)) {
    activity_instance.var_fa962ba5d3830b04 = [];
  }

  activity_instance.var_f4d56b10378f679e = arraycombine(activity_instance.var_500c70a3511a3a4f, activity_instance.var_3ac9594100a4c805);
  activity_instance.var_f4d56b10378f679e utility::array_removedead_or_dying(activity_instance.var_f4d56b10378f679e);
  activity_instance thread function_ea49190cc363a110(var_8fe65b23a5b0f090);

  foreach(ai in activity_instance.var_f4d56b10378f679e) {
    if(isDefined(ai.script_noteworthy)) {
      if(ai.script_noteworthy == "taurus_intro_regroup_regular" || ai.script_noteworthy == "taurus_intro_regroup_special" || ai.script_noteworthy == "taurus_intro_regroup_ground_vehicle_rider_1" || ai.script_noteworthy == "taurus_intro_regroup_ground_vehicle_rider_2") {
        activity_instance.var_fa962ba5d3830b04[activity_instance.var_fa962ba5d3830b04.size] = ai;
      }
    }
  }

  while(activity_instance.var_fa962ba5d3830b04.size > 3 && !isDefined(activity_instance.var_f40e8825d58a8363)) {
    activity_instance.var_fa962ba5d3830b04 = utility::array_removedead_or_dying(activity_instance.var_fa962ba5d3830b04);
    waitframe();
  }

  if(isDefined(activity_instance.var_f40e8825d58a8363)) {
    activity_instance.taurus_intro_regroup_interior = utility::array_removedead_or_dying(activity_instance.taurus_intro_regroup_interior);
    activity_instance.var_fa962ba5d3830b04 = arraycombine(activity_instance.taurus_intro_regroup_interior, activity_instance.var_fa962ba5d3830b04);

    while(activity_instance.var_fa962ba5d3830b04.size > 3) {
      activity_instance.var_fa962ba5d3830b04 = utility::array_removedead_or_dying(activity_instance.var_fa962ba5d3830b04);
      waitframe();
    }
  }

  activity_instance notify(#"hash_b80f7784705b2d2d");
  activity_instance.var_c5c33a07de230c92 = 1;
  taurus_intro_regroup_interior_first_floor_goal = utility::getStruct("taurus_intro_regroup_interior_first_floor_goal", "targetname");

  foreach(ai in activity_instance.var_fa962ba5d3830b04) {
    if(isDefined(ai)) {
      ai setgoalpos(taurus_intro_regroup_interior_first_floor_goal.origin, taurus_intro_regroup_interior_first_floor_goal.radius);
    }
  }
}

function function_ea49190cc363a110(var_8fe65b23a5b0f090) {
  activity_instance = self;
  level endon(#"game_ended");
  result = var_8fe65b23a5b0f090 utility::waittill_any_return("players_teleported_to_void_docks", "squad_empty");

  if(isDefined(self.var_703811c79cf17f5)) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(self.var_703811c79cf17f5, 1);
  }

  if(isDefined(self.var_b8f975e6571ac391)) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(self.var_b8f975e6571ac391, 1);
  }
}

function function_48e976321b761e73(requestid, userdata, agent, data) {
  agent endon(#"death");
  activity_instance = userdata;
  agent.activity_instance = activity_instance;

  if(!isDefined(activity_instance.var_500c70a3511a3a4f)) {
    activity_instance.var_500c70a3511a3a4f = [];
  }

  activity_instance.var_500c70a3511a3a4f[activity_instance.var_500c70a3511a3a4f.size] = agent;
  agent thread function_dc4edacc0a2bdd85(activity_instance);

  if(!isDefined(activity_instance.var_5c6d782b83b5c3e5)) {
    activity_instance.var_5c6d782b83b5c3e5 = [];
  }

  if(!isDefined(activity_instance.taurus_intro_regroup_interior)) {
    activity_instance.taurus_intro_regroup_interior = [];
  }

  if(isDefined(data.script_noteworthy)) {
    switch (data.script_noteworthy) {
      case #"hash_e87b9970b646a8ce":
        activity_instance.juggernaut = agent;
        activity_instance.taurus_intro_regroup_interior[activity_instance.taurus_intro_regroup_interior.size] = agent;
        agent thread taurus_intro_regroup_interior(activity_instance, data);
        break;
      case #"hash_175919968831aa87":
        activity_instance.taurus_intro_regroup_interior[activity_instance.taurus_intro_regroup_interior.size] = agent;
        agent thread taurus_intro_regroup_interior(activity_instance, data);
        break;
      case #"hash_95379043343c4cc0":
        activity_instance.var_5c6d782b83b5c3e5[activity_instance.var_5c6d782b83b5c3e5.size] = agent;
        break;
      case #"hash_825051e341a2b80f":
        activity_instance.var_5c6d782b83b5c3e5[activity_instance.var_5c6d782b83b5c3e5.size] = agent;
        break;
      case #"hash_251ed1e89cbad317":
        activity_instance.sniper = agent;
        agent thread function_69738e3d1175c8a6(activity_instance, data);
        break;
      case #"hash_d6c1ca4de0becd36":
        activity_instance.var_f4ee910a51f87a2b = agent;
        agent thread function_6ab1ad462a577acd(activity_instance, data);
        break;
      case #"hash_32725ba3a93e69fc":
        activity_instance.var_ad892ed7931464c9 = agent;
        agent thread function_6ab1ad462a577acd(activity_instance, data);
        break;
      case #"hash_6c56f22ab1b3a538":
        activity_instance.var_d8ba7259d60169a2 = agent;
        agent thread taurus_intro_regroup_saferoom_guard(activity_instance, data);
        break;
      default:
        break;
    }
  }
}

function function_dc4edacc0a2bdd85(activity_instance) {
  self endon(#"death");
  self waittill(#"stealth_combat", attacker);

  if(!isDefined(activity_instance.var_2d64245bfcba354b)) {
    activity_instance.var_2d64245bfcba354b = self;
  }

  if(isPlayer(attacker) && !isDefined(activity_instance.var_efd02fdad71f0fa3)) {
    activity_instance.var_efd02fdad71f0fa3 = attacker;
  }

  activity_instance notify(#"hash_d1253585f75ec92");
  self setstealthstate("combat");
  self.var_7a4b72fab99e9f7f = 1;

  if(!activity_instance.taurus_intro_stealth_broke_enemy_vo) {
    activity_instance.taurus_intro_stealth_broke_enemy_vo = 1;
    activity_instance notify(#"taurus_intro_stealth_broke_enemy_vo");
  }
}

function taurus_intro_regroup_interior(activity_instance, data) {
  agent = self;
  agent endon(#"death");
  agent val::set("taurus_intro_regroup_interior", "ignoreall", 1);
  goal = utility::getStruct(data.var_d229a71fb9fbe4d1, "targetname");
  agent.fixednode = 1;
  agent setgoalpos(goal.origin, 32);

  if(isDefined(activity_instance)) {
    var_8fe65b23a5b0f090 = level.var_4ff40a9a8b55e95.var_5ac2b33a07d16f6a[activity_instance.playerparticipants[0].sessionsquadid];

    if(isDefined(var_8fe65b23a5b0f090)) {
      agent thread function_88feaca9ce5866d(var_8fe65b23a5b0f090, "taurus_intro_house_center_struct", "taurus_intro_regroup_players_near_house", 1200);
    }
  }

  result = agent utility::waittill_any("damage", "taurus_intro_regroup_players_near_house");

  foreach(ai in agent.activity_instance.taurus_intro_regroup_interior) {
    ai notify(#"taurus_intro_regroup_players_near_house");
  }

  agent val::set("taurus_intro_regroup_interior", "ignoreall", 0);
  agent setstealthstate("combat");

  if(issubstr(agent.script_noteworthy, "mob")) {
    if(isDefined(agent.activity_instance.juggernaut)) {
      result = agent.activity_instance utility::waittill_any_timeout(5, "juggernaut_mob_assemble");
      agent.fixednode = 0;
      agent.goalradius = 250;
      agent setgoalentity(agent.activity_instance.juggernaut);
      agent.activity_instance.juggernaut waittill(#"death");
      agent.activity_instance notify(#"hash_f7a35fea721dbb8c");
      agent.activity_instance.var_f40e8825d58a8363 = 1;
      agent cleargoalentity();
    }
  } else {
    var_779de5f2219525d0 = utility::getStruct(data.script_noteworthy, "targetname");

    if(isDefined(var_779de5f2219525d0)) {
      agent.fixednode = 1;
      agent setgoalpos(var_779de5f2219525d0.origin, 32);
      result = utility::waittill_any_timeout(5, "goal", "reached_path_end");
      agent.fixednode = 0;
      agent.activity_instance notify(#"juggernaut_mob_assemble");
    }
  }

  var_779de5f2219525d0 = utility::getStruct("taurus_intro_regroup_goal", "targetname");
  agent setgoalpos(var_779de5f2219525d0.origin, var_779de5f2219525d0.radius);
}

function private function_fc52abf7de212cd3() {
  agent = self;
  agent endon(#"death");
  agent waittill(#"damage");
  agent val::set("taurus_intro_regroup_interior", "ignoreall", 1);
}

function private function_88feaca9ce5866d(var_8fe65b23a5b0f090, var_e1ae3a7d876c13ca, var_ecdeb0673fd37d58, min_dist) {
  if(isent(self)) {
    self endon(#"death");
  }

  var_8fe65b23a5b0f090 endon(#"squad_empty");
  level endon(#"game_ended");
  struct = utility::getStruct(var_e1ae3a7d876c13ca, "targetname");

  if(!struct || !struct.radius) {
    assertmsg("<dev string:x24>" + var_e1ae3a7d876c13ca);
    return;
  }

  if(!isDefined(min_dist)) {
    min_dist = struct.radius;
  }

  min_dist_squared = squared(min_dist);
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

  if(isent(self)) {
    self.favoriteenemy = var_8354dc15e5ee2530;

    if(isDefined(var_ecdeb0673fd37d58)) {
      self notify(var_ecdeb0673fd37d58);
    }
  }

  if(isDefined(var_ecdeb0673fd37d58)) {
    var_8fe65b23a5b0f090 notify(var_ecdeb0673fd37d58);
  }
}

function function_69738e3d1175c8a6(activity_instance, data) {
  agent = self;
  agent endon(#"death");
  var_8fe65b23a5b0f090 = level.var_4ff40a9a8b55e95.var_5ac2b33a07d16f6a[activity_instance.playerparticipants[0].sessionsquadid];
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  var_8fe65b23a5b0f090 function_88feaca9ce5866d(var_8fe65b23a5b0f090, "taurus_intro_regroup_sniper_goal", undefined, 600);

  if(!isDefined(min_dist)) {
    min_dist = 600;
  }

  min_dist_squared = squared(min_dist);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  var_8e8a0ccf37a88121 = 0;

  while(!var_8e8a0ccf37a88121 && var_64bb57aa2d6e8b35.players.size > 0) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(isDefined(player)) {
        var_3c033499e8ad713 = distance2dsquared(self.origin, player.origin);

        if(var_3c033499e8ad713 < min_dist_squared) {
          var_1cf64adc75feffb9 = abs(self.origin[2] - player.origin[2]);

          if(var_1cf64adc75feffb9 < 90) {
            var_8e8a0ccf37a88121 = 1;
            var_8354dc15e5ee2530 = player;
            break;
          }
        }
      }
    }

    waitframe();
  }

  var_c78935d1b8b25d41 = utility::getStruct("taurus_intro_regroup_interior_upstairs_goal", "targetname");
  agent setgoalpos(var_c78935d1b8b25d41.origin, var_c78935d1b8b25d41.radius);
}

function function_6ab1ad462a577acd(activity_instance, data) {
  agent = self;
  agent endon(#"death");
  var_8fe65b23a5b0f090 = level.var_4ff40a9a8b55e95.var_5ac2b33a07d16f6a[activity_instance.playerparticipants[0].sessionsquadid];
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  var_bc49c29f37dd2ba8 = utility::getStructArray("taurus_intro_house_interior_struct", "targetname");
  var_43d5ab157834a085 = utility::getStruct("taurus_intro_house_center_struct", "targetname");
  var_bc49c29f37dd2ba8[var_bc49c29f37dd2ba8.size] = var_43d5ab157834a085;
  goal = utility::getStruct(data.var_d229a71fb9fbe4d1, "targetname");
  agent.fixednode = 1;
  agent setgoalpos(goal.origin, 32);
  var_8e8a0ccf37a88121 = 0;

  while(!var_8e8a0ccf37a88121 && var_64bb57aa2d6e8b35.players.size > 0) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      foreach(struct in var_bc49c29f37dd2ba8) {
        min_dist = squared(struct.radius);

        if(isDefined(player)) {
          dist = distancesquared(struct.origin, player.origin);

          if(dist < min_dist) {
            var_8e8a0ccf37a88121 = 1;
            var_dab509c2d05be411 = struct;
            var_8354dc15e5ee2530 = player;
            break;
          }
        }
      }
    }

    waitframe();
  }

  if(agent.script_noteworthy == "taurus_intro_regroup_interior_regular_upstairs_runner") {
    agent.fixednode = 0;

    if(isDefined(var_dab509c2d05be411)) {
      if(var_dab509c2d05be411 != var_43d5ab157834a085) {
        var_6ef94feddb959e43 = utility::getStruct("taurus_intro_house_interior_first_floor_goal", "targetname");
        agent setgoalpos(var_6ef94feddb959e43.origin, var_6ef94feddb959e43.radius);
        result = utility::waittill_any_timeout(5, "goal", "reached_path_end");
      }
    }
  } else {
    var_8fe65b23a5b0f090 function_88feaca9ce5866d(var_8fe65b23a5b0f090, "taurus_intro_house_center_struct", undefined, 250);
    agent.fixednode = 0;
  }

  var_779de5f2219525d0 = utility::getStruct("taurus_intro_regroup_goal", "targetname");
  agent setgoalpos(var_779de5f2219525d0.origin, var_779de5f2219525d0.radius);
}

function taurus_intro_regroup_saferoom_guard(activity_instance, data) {
  agent = self;
  agent endon(#"death");
  agent val::set("taurus_intro_regroup_saferoom_guard", "ignoreall", 1);
  goal = utility::getStruct(data.var_d229a71fb9fbe4d1, "targetname");
  agent.fixednode = 1;
  agent setgoalpos(goal.origin, 32);

  if(isDefined(activity_instance)) {
    var_8fe65b23a5b0f090 = level.var_4ff40a9a8b55e95.var_5ac2b33a07d16f6a[activity_instance.playerparticipants[0].sessionsquadid];

    if(isDefined(var_8fe65b23a5b0f090)) {
      agent thread function_88feaca9ce5866d(var_8fe65b23a5b0f090, "taurus_intro_house_center_struct", "taurus_intro_regroup_players_near_saferoom_guard", 300);
    }
  }

  result = agent utility::waittill_any("damage", "taurus_intro_regroup_players_near_saferoom_guard");
  agent val::set("taurus_intro_regroup_saferoom_guard", "ignoreall", 0);
  agent setstealthstate("combat");
}

function function_afd9dc1f136e3304() {
  exclusion_zones = self.var_8339fb4f2d23dabf.zones["Exclusion_Zone"].spheres;
  objective_name = self.varianttag;

  foreach(Exclusion_Zone in exclusion_zones) {
    if(isDefined(Exclusion_Zone)) {
      function_1c4c7ef874191be2(objective_name, Exclusion_Zone.origin, Exclusion_Zone.radius, 1);
    }
  }
}

function function_8aa672a8312c4734(var_8fe65b23a5b0f090) {
  return teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
}

function function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);

  if(!var_64bb57aa2d6e8b35.players.size) {
    var_8fe65b23a5b0f090 notify(#"squad_empty");
  }

  return var_64bb57aa2d6e8b35.players;
}

function function_73f4a7a7bb23c69a() {
  var_6d2193cc8d1c8003 = ["SURPRISE_SHIPMENT_OVERLOOK", "SURPRISE_SHIPMENT_CITY"];
  function_9c2eaf26fa80672a("REV_OB_SURPRISE_SHIPMENT", var_6d2193cc8d1c8003);
  safes = ["STADIUM_EAST_SAFECRACK"];
  function_9c2eaf26fa80672a("REV_OB_SAFECRACK", safes);
  var_8027115db65647c0 = ["SUPPLY_DROP_Q1_POLICE_STATION"];
  function_9c2eaf26fa80672a("REV_OB_SUPPLY_DROP", var_8027115db65647c0);
}

function function_9c2eaf26fa80672a(activity_type, activities) {
  foreach(var_ead2956c8e9c5329 in activities) {
    if(isDefined(level.activities.definitions[var_ead2956c8e9c5329])) {
      activity_instance_common::createactivityinstance(activity_type, var_ead2956c8e9c5329, undefined, undefined);
    }
  }
}

function function_52892ca1b01f9412() {
  if(!isDefined(level.var_b3ef1189b1fda608)) {
    level.var_b3ef1189b1fda608 = [];
  }

  if(!isDefined(level.var_cdd37f0c171685d0)) {
    level.var_cdd37f0c171685d0 = [];
  }

  activity_instance = undefined;
  var_3396f5d9d91fab9c = activity_participation::function_e8eabd79cc49540e(self, ["REV_OB_TAURUS_INTRO"]);

  if(var_3396f5d9d91fab9c.size > 0) {
    activity_instance = activity_common::getactivityinstance(var_3396f5d9d91fab9c[0].instanceid);
  } else {
    return;
  }

  vehicle_spawns = utility::getStructArray("taurus_intro_scripted_vehicle", "targetname");

  foreach(vehicle_spawn in vehicle_spawns) {
    if(!arraycontains(level.var_b3ef1189b1fda608, vehicle_spawn)) {
      level.var_b3ef1189b1fda608 = arraycombineunique(level.var_b3ef1189b1fda608, [vehicle_spawn]);
    }

    if(function_17003ef10fd73048(vehicle_spawn)) {
      var_c48212a6de68c2d3 = activity_instance function_64ab52bf12c6a75b(vehicle_spawn);
      var_c48212a6de68c2d3.var_e72e1815309b809c = vehicle_spawn;
      level.var_cdd37f0c171685d0[level.var_cdd37f0c171685d0.size] = var_c48212a6de68c2d3;
    }
  }
}

function private function_17003ef10fd73048(spawn_struct) {
  foreach(vehicle in level.var_adfa16996091fb19) {
    if(vehicle.var_e72e1815309b809c && vehicle.var_e72e1815309b809c == spawn_struct && distancesquared(vehicle.origin, spawn_struct.origin) < 16000000) {
      return false;
    }
  }

  return true;
}

function private function_64ab52bf12c6a75b(spawn_struct) {
  spawn_data = {
    #triggerrecycle: 1, #var_499a16b493ff31ed: 1, #initai: 0, #team: "neutral", #angles: spawn_struct.angles, #origin: spawn_struct.origin
  };
  spawn_data vehicle_spawn::prevent_respawn();
  var_8f7147b897fe2336 = {};
  vehicle = namespace_10644456bd81b45c::function_5ff6eedd0b208f48("veh_sat_medium_truck_ob", spawn_data, var_8f7147b897fe2336);
  vehicle.playedcaralarm = 1;
  vehicle.var_a5f34fcc4fb8b328 = 1;
  return vehicle;
}

function function_50a0859725993579(var_8fe65b23a5b0f090) {
  activity_instance = self;
  var_8fe65b23a5b0f090 endon(#"squad_empty");
  level endon(#"game_ended");
  taurus_intro_obj_marker = utility::getStruct("taurus_intro_obj_marker", "targetname");
  var_8fe65b23a5b0f090 function_88feaca9ce5866d(var_8fe65b23a5b0f090, "taurus_intro_obj_marker", undefined, 400);
  ob_story_mission_utils::function_74568e1a469e1eba("s_taurus_intro_weapon", undefined, 1, undefined, undefined, 0, undefined, 1);
  activity_instance thread function_61fe16cebdfc3488(var_8fe65b23a5b0f090, taurus_intro_obj_marker);

  foreach(var_b84bea7f687f0ec8 in function_9cdbaea6c78ac37b(var_8fe65b23a5b0f090)) {
    var_b84bea7f687f0ec8 thread function_c3b703de2bdb18c3(var_8fe65b23a5b0f090);
  }
}

function function_61fe16cebdfc3488(var_8fe65b23a5b0f090, struct) {
  result = var_8fe65b23a5b0f090 utility::waittill_any_return("players_teleported_to_void_docks", "squad_empty");
  var_f0110ccab3f4a8a6 = getentitylessscriptablearray(%"obloot_custom_weapon");

  foreach(item in var_f0110ccab3f4a8a6) {
    if(isDefined(item)) {
      item.var_8bb8a5f40b911466 = 0;
      item.var_fd47e835523b473f = 0;
      item thread common_item::items_scriptable_waitandcleanup(1);
    }
  }
}

function function_c3b703de2bdb18c3(var_8fe65b23a5b0f090) {
  self endon(#"disconnect");
  utility::ent_flag_wait("player_teleported_to_void_docks");
  var_8fe65b23a5b0f090 notify(#"players_teleported_to_void_docks");
}

function private function_37a0dbe2bdc3e74d(goalpos = self.origin, stopatgoal = 1, var_5197ba25f206c925 = 50, var_8c4b378b85ff60f6 = 1, goalyaw = undefined) {
  self endon(#"death");
  self endon(#"crashing");
  self setneargoalnotifydist(var_5197ba25f206c925);
  var_95e620bd6ca41487 = goalpos[2];

  if(var_8c4b378b85ff60f6) {
    var_95e620bd6ca41487 = function_972db7ef467877ef(goalpos[0], goalpos[1], 50);
  }

  var_27ac9934915b21a5 = (goalpos[0], goalpos[1], var_95e620bd6ca41487);

  if(!goalyaw) {
    goalyaw = vectortoyaw(var_27ac9934915b21a5 - self.origin);
  }

  self vehicle_helisetai(var_27ac9934915b21a5, undefined, undefined, undefined, 1, 1, goalyaw, 0, 0, stopatgoal, 0, 0, stopatgoal);
}

function function_972db7ef467877ef(x, y, rand) {
  offgroundheight = (0, 0, 750)[2];
  groundheight = function_a266b209b93f56ce(x, y);
  trueheight = groundheight + offgroundheight;
  trueheight += randomint(rand);
  return trueheight;
}

function private function_a266b209b93f56ce(x, y) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"flyaway");
  z = -99999;
  currz = self.origin[2] + 2000;
  minz = 0;
  ignorelist = [self];
  trc = trace::sphere_trace((x, y, currz), (x, y, z), 800, ignorelist, undefined, 1);

  if(trc["position"][2] < minz) {
    hightrace = minz;
  } else {
    hightrace = trc["position"][2];
  }

  return hightrace;
}

function private function_cddb50034003950e(var_8fe65b23a5b0f090) {
  var_8fe65b23a5b0f090 endon(#"squad_empty");

  if(getdvarint(@ "hash_c09fac51a5c40165", 0)) {
    return;
  }

  if(!getdvarint(@ "hash_f111d119840ba859", 0)) {
    if(!isDefined(level.var_14820ed0b42bf53d)) {
      level.var_14820ed0b42bf53d = getnoentvolumearray("taurus_oob_volume", #targetname);
    }
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
  childthread namespace_299913de46d0a77::function_cddb50034003950e(var_64bb57aa2d6e8b35, level.var_14820ed0b42bf53d);
}