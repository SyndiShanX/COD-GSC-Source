/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_33f4d83625124e1e.gsc
**********************************************/

#using script_148f412c569f3293;
#using script_16ea1b94f0f381b3;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2ac9beb1e2a3768f;
#using script_34b50456e3922412;
#using script_4807fa09430c799f;
#using script_49e4a4c208f44b76;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_cea808c219d9690;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\mp_agent;
#using scripts\mp\supers;

#namespace namespace_21e60aef063ff4f3;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_a2a5846ea4929d1e", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_VIRGO_NM_CARRIER";
  activity_common::registeractivitytype("OB_VIRGO_NM_CARRIER", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_NM_CARRIER", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_NM_CARRIER", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_VIRGO_NM_CARRIER", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_VIRGO_NM_CARRIER");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_d9aa246a2cd18b18();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  level.request_ids = [];

  if(!ob::nightmare()) {
    activity_instance waittill(#"_never_");
  }

  activity_instance thread function_74558de0340b871();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    activity_instance thread player_setup(player);
  }
}

function function_7b253d2a921e4cbd() {}

function player_setup(player) {}

function function_d9aa246a2cd18b18() {}

function function_283298f8179649fe() {
  if(!isDefined(level.audio)) {
    level.audio = spawnStruct();
  }

  level thread namespace_a350a26c6d662a6a::function_be0e9dd8c09bbe32();
}

function function_74558de0340b871() {
  activity_instance = self;
  level.var_bd2748e149a8024b = self;
  level.var_d94a8b418a9c1345 = self;
  level.var_a84a0b127c7aae01 = "OB_VIRGO_NM_CARRIER";
  function_283298f8179649fe();
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_ddf418d05908b2d6 = utility::getStruct("nm_carrier_case", "targetname");

  if(isDefined(var_ddf418d05908b2d6)) {
    level thread namespace_1df2b87c9ee61204::function_95f9ecc2af4693f6(var_ddf418d05908b2d6.origin, "super_war_machine", "super_drone_launcher", #"default");
  }

  level thread ob_story_mission_utils::function_e6799e9a19df2365("nm_carrier_cache", %"itemspawnlist:ob_sat_items_equipment", 2);

  if(level.players.size > 2) {
    var_83fb2972126d7a2 = 2;
  }

  if(level.players.size <= 2) {
    var_83fb2972126d7a2 = 3;
  }

  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("struct_nm_medkit_carrier", "flag_nm_barge_complete", 1, undefined, undefined, undefined, var_83fb2972126d7a2);
  level thread namespace_61df759ff4848e08::function_4d8d0c30eb33cc73();
  utility::add_fx("popcorn_spawn", "vfx_sat_levels_wc_lightning_strike_impact");
  utility::add_fx("spawn_smoke", "vfx_sat_mp_ob_gem_cradle_tornado_rot_1");
  namespace_f2edc2f859db17b9::function_1f2648b3b22d9816();
  level.var_193d16d74af520ea = 0.5;
  level.var_6300fea966601734 = [7, 11, 14, 18];
  level.var_3e32ff3121dd8dbf = namespace_f2edc2f859db17b9::function_db7cf7071d24ebf0(45, 75, 110, 140);
  function_a25acb62ddab20e2("nm_minion_cradle", 1);
  level utility::flag_set("flag_killstreak_event");
  function_31604c8e77a916f9(undefined, undefined, "nm_carrier_activity", %"hash_3bf3224ce3a42f82");
  function_a25acb62ddab20e2("nm_minion_cradle", 0);
  namespace_f2edc2f859db17b9::function_84459efff01fab5f();
  level.var_6300fea966601734 = [12, 16, 20, 24];
  level.var_193d16d74af520ea = 2.5;
  function_a25acb62ddab20e2("nm_minion_zombie", 1);
  function_8caaf196b58a473d("nm_carrier_circle_struct", "nm_carrier_struct", undefined, "sat_spawner_zombie_viper_hvt_ob", undefined, "nm_carrier_boss", 1, 1);
  level utility::flag_set("flag_nm_carrier_complete");
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_31604c8e77a916f9(var_db648a65d028f89c, killstreak_name, encounter_name, var_fe1f2d43c5caacde) {
  heightent = namespace_9d8e359c3b1041e5::getkillstreakairstrikeheightentsharedfunc();
  heightent.origin += (0, 0, -2000);
  level utility::flag_set("flag_killcount_event");
  obj = var_fe1f2d43c5caacde ?? % "hash_3cff3470e9aafa2b";
  var_3cfb25919f56dcd1 = namespace_f2edc2f859db17b9::function_3fc7f1f10018b737(450);
  ob_story_mission_utils::function_689502f655e7322f(obj);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(var_3cfb25919f56dcd1);

  if(!isDefined(level.var_bf854f45c48b4f6f)) {
    level.var_bf854f45c48b4f6f = 0;
  }

  if(level.var_3e32ff3121dd8dbf > 100) {
    fraction = level.var_bf854f45c48b4f6f / level.var_3e32ff3121dd8dbf;
    percent = int(fraction * 100);
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(percent, 100);
  } else {
    level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(level.var_bf854f45c48b4f6f, level.var_3e32ff3121dd8dbf);
  }

  function_c69971d5befdd977();
  level utility::flag_clear("flag_enable_super_sprint");
  level.var_d94a8b418a9c1345 ob_story_mission_utils::function_315d79883d962ba7(100, 100);
  level notify(#"hash_df6d926e73c18e9f");
  level utility::flag_set("flag_disable_ks_tablets");
  level utility::flag_set("flag_stop_all_capture_zones");
  wait 0.5;
  level utility::flag_clear("flag_multi_capture_event");
  level utility::flag_set("flag_killstreak_frenzy_complete");
  level utility::flag_clear("flag_killcount_event");
  level notify(#"hash_aefc5c470125baf8");
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c(undefined, "nm_wave_threat_end");
}

function function_c69971d5befdd977() {
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_start");
  wait 1;
  level thread function_8c0226d6232923ee();
  struct = utility::getStruct("struct_carrier_smoke_1", "targetname");
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(struct.origin, 128);
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae("struct_carrier_smoke_1", "flag_killcount_round_1_done");
  level thread function_69fd7cd14ea350cf("struct_carrier_smoke_1", "flag_killcount_round_1_done");
  level.var_e95a3fefc2986a9f = getnoentvolumearray("vol_nm_carrier_1", "targetname")[0];
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("nm_carrier_activity", "flag_killcount_round_1_done", undefined, 1);
  level thread function_27a68397ec3933ee("struct_carrier_smoke_1", "flag_killcount_round_1_done", "sat_ob_enemy_hvt_jugg_minigun");

  while(level.var_bf854f45c48b4f6f < level.var_3e32ff3121dd8dbf / 3) {
    waitframe();
  }

  ob_story_mission_utils::function_356faab252b1720a(obj_id);
  level notify(#"hash_f8318a5d48451de5");
  waitframe();
  level utility::flag_set("flag_killcount_round_1_done");
  level utility::flag_set("flag_enable_super_sprint");
  struct = utility::getStruct("struct_carrier_smoke_2", "targetname");
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(struct.origin, 128);
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_start");
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae("struct_carrier_smoke_2", "flag_killcount_round_2_done");
  level thread function_69fd7cd14ea350cf("struct_carrier_smoke_2", "flag_killcount_round_2_done");
  level.var_e95a3fefc2986a9f = getnoentvolumearray("vol_nm_carrier_2", "targetname")[0];
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("nm_carrier_activity_2", "flag_killcount_round_2_done", undefined, 1);
  level thread function_27a68397ec3933ee("struct_carrier_smoke_2", "flag_killcount_round_2_done", "sat_ob_enemy_hvt_jugg_minigun");

  while(level.var_bf854f45c48b4f6f < 0.666667 * level.var_3e32ff3121dd8dbf) {
    waitframe();
  }

  ob_story_mission_utils::function_356faab252b1720a(obj_id);
  level notify(#"hash_f8318a5d48451de5");
  waitframe();
  level utility::flag_clear("flag_enable_super_sprint");
  level utility::flag_set("flag_killcount_round_2_done");
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_start");
  struct = utility::getStruct("struct_carrier_smoke_3", "targetname");
  obj_id = ob_story_mission_utils::function_b9cb179f9577f32a(struct.origin, 128);
  level thread namespace_f2edc2f859db17b9::function_b6d3a782679229ae("struct_carrier_smoke_3", "flag_killcount_round_3_done");
  level thread function_69fd7cd14ea350cf("struct_carrier_smoke_3", "flag_killcount_round_3_done");
  level thread function_27a68397ec3933ee("struct_carrier_smoke_3", "flag_killcount_round_3_done", "sat_ob_enemy_hvt_jugg_minigun");
  level.var_e95a3fefc2986a9f = getnoentvolumearray("vol_nm_carrier_3", "targetname")[0];
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("nm_carrier_activity_3", "flag_killcount_round_3_done", undefined, 1);

  while(level.var_bf854f45c48b4f6f < level.var_3e32ff3121dd8dbf) {
    waitframe();
  }

  ob_story_mission_utils::function_356faab252b1720a(obj_id);
  level notify(#"hash_f8318a5d48451de5");
  waitframe();
  level utility::flag_set("flag_killcount_round_3_done");
  level.var_e95a3fefc2986a9f = undefined;
}

function function_8c0226d6232923ee() {
  var_39a9c4923260d901 = utility::getStruct("struct_carrier_smoke_1", "targetname");
  start_radius = 4096;
  radius = 2100;
  close_time = 15;
  circle = namespace_f2edc2f859db17b9::function_21689e5c8bddd87c(var_39a9c4923260d901.origin, start_radius);
  circle brcirclemoveTo(var_39a9c4923260d901.origin[0], var_39a9c4923260d901.origin[1], radius, close_time);
  level thread namespace_f2edc2f859db17b9::function_1ba5643bacfcc530(circle, var_39a9c4923260d901.origin, var_39a9c4923260d901.origin, start_radius, radius, close_time);
  level utility::flag_wait("flag_killcount_round_1_done");
  var_1d3f1d13aecfdeec = utility::getStruct("struct_carrier_smoke_2", "targetname");
  circle brcirclemoveTo(var_1d3f1d13aecfdeec.origin[0], var_1d3f1d13aecfdeec.origin[1], radius, close_time);
  level thread namespace_f2edc2f859db17b9::function_1ba5643bacfcc530(circle, var_39a9c4923260d901.origin, var_1d3f1d13aecfdeec.origin, radius, radius, close_time);
  level utility::flag_wait("flag_killcount_round_2_done");
  var_c991d910bb83b5ab = utility::getStruct("struct_carrier_smoke_3", "targetname");
  circle brcirclemoveTo(var_c991d910bb83b5ab.origin[0], var_c991d910bb83b5ab.origin[1], radius, close_time);
  level thread namespace_f2edc2f859db17b9::function_1ba5643bacfcc530(circle, var_1d3f1d13aecfdeec.origin, var_c991d910bb83b5ab.origin, radius, radius, close_time);
  level utility::flag_wait("flag_killcount_round_3_done");
  level notify(#"stop_circle");

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }
}

function function_69fd7cd14ea350cf(var_dc6a4b4b351da087, var_5ef721c0a6115cda) {
  var_63333fc56644e6d1 = utility::getStruct(var_dc6a4b4b351da087, "targetname");

  if(!isDefined(var_63333fc56644e6d1)) {
    return;
  }

  loop_sound = snd::play("amb_cradle_tornado_rotation", var_63333fc56644e6d1.origin + (0, 0, 100));
  level utility::flag_wait(var_5ef721c0a6115cda);
  snd::stop(loop_sound);
}

function function_b2b7921c9311fa37() {
  var_ad30c944bbd232d7 = 1.5;
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", var_ad30c944bbd232d7, undefined, level.players, undefined, undefined, 1);
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_end");
  wait 8;
}

function function_bf74d63f5b4c32d3() {
  while(level.var_bf854f45c48b4f6f < level.var_3e32ff3121dd8dbf * 0.5) {
    waitframe();
  }

  iprintln("<dev string:x24>");

  level utility::flag("flag_enable_super_sprint");
}

function function_cb35bbf0c377b7dd() {
  level utility::flag_set("flag_multi_capture_event");
  var_3fe827a8c7d4460d = utility::getStructArray("carrier_ks_capture", "targetname");

  for(i = 0; i < var_3fe827a8c7d4460d.size; i++) {
    switch (var_3fe827a8c7d4460d[i].script_noteworthy) {
      case #"hash_8f6cefea3b20a779":
        var_62499c7b56d89a2c = 1;
        break;
      case #"hash_9578079b52b549c":
        var_62499c7b56d89a2c = 2;
        break;
      case #"hash_c07ca120d6686cff":
        var_62499c7b56d89a2c = 3;
        break;
      default:
        var_62499c7b56d89a2c = 1;
        break;
    }

    thread namespace_f2edc2f859db17b9::function_b45619f920fc6f8f(var_3fe827a8c7d4460d[i], var_62499c7b56d89a2c);
  }
}

function function_ad60ad0628a8500c(var_dc6a4b4b351da087) {
  a_structs = utility::getStructArray(var_dc6a4b4b351da087, "targetname");

  foreach(struct in a_structs) {
    struct thread function_c6340715a5e5584f();
  }
}

function function_c6340715a5e5584f() {
  model = spawn("script_model", self.origin);
  model.angles = self.angles;
  model setModel(%"streak_t10_wm_sentry_turret");
  model hudoutlineenable("outline_nodepth_yellow");
  model setscriptablepartstate(#"visibility", #"show");
  org = anglesToForward(self.angles) * -24;
  spot = self.origin + org;
  interact = interaction::register_interact(spot + (0, 0, 40), 64, &function_f107a625c509549e, &"sat_ob_story_missions/interact_activate", undefined, undefined, undefined, "HINT_BUTTON");
  interact.var_555a947463e55350 = self;
  interact setuseholdduration(0);
  interact function_b7dbd12e52c5b2e1();
  interact makeunusable();

  if(isDefined(model)) {
    model delete();
  }
}

function function_f107a625c509549e(var_9d64a5e2cee72c8f) {
  self notify(#"hash_24be2b2b63fc969d");
  self.var_555a947463e55350 namespace_f2edc2f859db17b9::function_bd6063946e66442c(var_9d64a5e2cee72c8f);
}

function function_b7dbd12e52c5b2e1() {
  level endon(#"hash_23dc72c206f93882");
  self endon(#"hash_24be2b2b63fc969d");
  level utility::flag_wait("flag_disable_turret_interacts");
}

function function_98d3be0f9774919e(var_dc6a4b4b351da087) {
  a_structs = utility::getStructArray(var_dc6a4b4b351da087, "targetname");

  foreach(struct in a_structs) {
    if(struct.script_noteworthy == "vtol" || struct.script_noteworthy == "hellstorm") {
      struct thread function_344087b7e2f6148a();
    }
  }
}

function function_344087b7e2f6148a(flag_name) {
  if(isDefined(flag_name)) {
    level utility::flag_wait(flag_name);
  }

  model = spawn("script_model", self.origin);
  model.angles = self.angles;
  model setModel(%"eqp_sat_wm_tablet");
  model hudoutlineenable("outline_nodepth_yellow");

  switch (self.script_noteworthy) {
    case #"hash_8f6cefea3b20a779":
      string = &"sat_ob_story_missions/nm_ks_rhino";
      break;
    case #"hash_c07ca120d6686cff":
      string = &"sat_ob_story_missions/nm_ks_hellstorm";
      break;
    case #"hash_9578079b52b549c":
      string = &"sat_ob_story_missions/nm_ks_vtol";
      break;
    default:
      string = &"sat_ob_story_missions/nm_ks_hellstorm";
      break;
  }

  interact = interaction::register_interact(self.origin + (0, 0, 2), 64, &function_66899d4bf089e7e6, string, undefined, undefined, undefined, "HINT_BUTTON");
  interact.streak_name = self.script_noteworthy;
  interact setuseholdduration(0);
  interact function_b47ae86f123d2add();
  interact makeunusable();
  model delete();
}

function function_b47ae86f123d2add() {
  self endon(#"ks_used");
  level utility::flag_wait("flag_disable_ks_tablets");
}

function function_66899d4bf089e7e6(var_9d64a5e2cee72c8f) {
  if(level utility::flag("flag_disable_ks_tablets")) {
    return;
  }

  self notify(#"ks_used");

  switch (self.streak_name) {
    case #"hash_8f6cefea3b20a779":
      var_9d64a5e2cee72c8f thread namespace_f2edc2f859db17b9::function_3a4f92f29a599876();
      break;
    case #"hash_c07ca120d6686cff":
      var_9d64a5e2cee72c8f thread namespace_f2edc2f859db17b9::function_fd61f758c65ef98d();
      break;
    case #"hash_9578079b52b549c":
      var_9d64a5e2cee72c8f thread namespace_f2edc2f859db17b9::function_a8ba693773d8fd99();
      break;
    default:
      var_9d64a5e2cee72c8f thread namespace_f2edc2f859db17b9::function_fd61f758c65ef98d();
      break;
  }
}

function function_8caaf196b58a473d(var_fcb964ac6f23a112, var_e04c0425c57a325, radius, var_5e77624b2a04adb5 = "sat_spawner_zombie_mimic_ob", var_12f46ccabd8d331d, var_b17f6dae1a6fddcc, var_eb045fef9bcda4b8, var_1cd67039bb7e233d, var_fe1f2d43c5caacde) {
  namespace_f2edc2f859db17b9::function_dedbe8ae66600dd7("nm_overlord_boss_start", "nm_boss_start");
  var_fcb964ac6f23a112 = utility::getStruct(var_fcb964ac6f23a112, "targetname");
  var_e04c0425c57a325 = utility::getStructArray(var_e04c0425c57a325, "targetname");
  var_e04c0425c57a325 = arrayrandomize(var_e04c0425c57a325);
  level utility::flag_clear("nightmare_encouter_done");
  level utility::flag_set("nightmare_encouter_active");
  obj = var_fe1f2d43c5caacde ?? % "hash_1d6c1f3ae5d084d5";
  ob_story_mission_utils::function_689502f655e7322f(obj);
  var_3cfb25919f56dcd1 = namespace_f2edc2f859db17b9::function_3fc7f1f10018b737(360);
  ob_story_mission_utils::function_52b66f28b690b7cd(var_3cfb25919f56dcd1);
  level thread namespace_f2edc2f859db17b9::function_87419a1eee31a836(var_3cfb25919f56dcd1);
  waitframe();
  spawn_pos = getclosestpointonnavmesh(var_e04c0425c57a325[0].origin);
  playFX(level._effect["enemy_vfx"], spawn_pos + (0, 0, 32));
  Klaus = mp_agent::spawnnewagentaitype(var_5e77624b2a04adb5, spawn_pos, var_e04c0425c57a325[0].angles, "team_two_hundred");
  Klaus zombie_utils::function_dfae6a5bd222c586(&function_ca401c4211026608);
  Klaus function_fa32376aaa88a7a2(Klaus.origin, 10000);
  level.var_3259a6d8af8f5b36 = Klaus;
  Klaus thread function_c7d6d085089ea23b("main", self);
  Klaus thread function_c9094959264f8e9b();
  Klaus thread function_d7ba7770145fb134();
  thread function_43947637021980da();
  thread function_9b0724e325d3994(Klaus);
  level utility::flag_wait("flag_klaus_fight_complete");
  level notify(#"hash_64413f8853d99e37");
  level notify(#"hash_aefc5c470125baf8");
  level utility::flag_clear("nightmare_encouter_active");
  level utility::flag_set("nightmare_encouter_done");
  level notify(#"stop_circle");
  self.var_9be376218db54aba = undefined;
  namespace_f2edc2f859db17b9::function_8ceb8d68eef92e5c("nm_overlord_boss_dead", "nm_boss_end");
}

function function_ca401c4211026608(params) {
  damage = params.idamage;

  if(self.var_d1ff3946eb35e51) {
    return 0;
  }

  if(issubstr(self.classname, "mini")) {
    return clamp(damage, 0, self.maxhealth * 0.05);
  }

  return -1;
}

function function_c9094959264f8e9b() {
  self endon(#"death");

  while(true) {
    self waittill(#"leap_landed");

    if(!level utility::flag("flag_klaus_up_in_air")) {
      spot = utility::getStruct("nm_carrier_circle_struct", "targetname");
      origin = (level.var_3259a6d8af8f5b36.origin[0], level.var_3259a6d8af8f5b36.origin[1], spot.origin[2]);
      level thread OB_VIRGO_CARRIER_INTRO::function_1f89f29043f859c9(origin);
    }
  }
}

function function_43947637021980da() {
  level.var_6300fea966601734 = [12, 16, 20, 24];
  level.var_193d16d74af520ea = 2.5;
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("nm_carrier_boss", "flag_klaus_end_stage_1");
  level utility::flag_wait("flag_klaus_start_stage_2");
  level.var_6300fea966601734 = [8, 12, 16, 20];
  level.var_193d16d74af520ea = 2.5;
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("nm_carrier_boss_2", "flag_klaus_end_stage_2");
  level utility::flag_wait("flag_klaus_start_stage_3");
  level utility::flag_wait("flag_start_mini_klaus");
  level.var_6300fea966601734 = [8, 12, 16, 20];
  level.var_193d16d74af520ea = 2.5;
  thread namespace_f2edc2f859db17b9::function_c0849cf1fb7dcd6a("nm_carrier_boss_3", "flag_start_mini_klaus_final");
  level utility::flag_wait("flag_start_mini_klaus_final");
  var_fcb964ac6f23a112 = utility::getStruct("nm_carrier_circle_struct_2");
  var_17c94bd4556610bb = var_fcb964ac6f23a112.origin;

  if(isDefined(level.var_bc613b9e18b2b346)) {
    var_17c94bd4556610bb = level.var_bc613b9e18b2b346.origin;
  }

  start_radius = 4096;
  radius = 1000;
  close_time = 15;
  circle = namespace_f2edc2f859db17b9::function_21689e5c8bddd87c(var_17c94bd4556610bb, start_radius);
  circle brcirclemoveTo(var_17c94bd4556610bb[0], var_17c94bd4556610bb[1], radius, close_time);
  level thread namespace_f2edc2f859db17b9::function_1ba5643bacfcc530(circle, var_17c94bd4556610bb, var_17c94bd4556610bb, start_radius, radius, close_time);
  level utility::flag_wait("flag_klaus_fight_complete");
  level notify(#"stop_circle");

  if(isDefined(circle)) {
    if(isDefined(circle.mapcircle)) {
      circle game_utility::questcircle_delete();
    }

    circle delete();
  }
}

function function_22b0dfcec67c8005() {
  if(isDefined(level.var_bc613b9e18b2b346)) {
    origin = level.var_bc613b9e18b2b346.origin;
  } else {
    struct = utility::getStruct("nm_carrier_circle_struct", "targetname");
    origin = struct.origin;
  }

  radius = 1024;
  var_909a633aee72cb9 = level.players.size * 3;
  var_5ec3ba15b2917d51 = 360 / var_909a633aee72cb9;

  for(i = 0; i < var_909a633aee72cb9; i++) {
    var_738b5e1306edaa79 = anglesToForward((0, var_5ec3ba15b2917d51 * i, 0)) * radius;
    var_1b838ea3aaad9d30 = coordtransform(var_738b5e1306edaa79, origin, (0, 0, 0));
    var_1b838ea3aaad9d30 = getclosestpointonnavmesh(var_1b838ea3aaad9d30);
    var_755274a3ed85f55e = vectortoangles(var_1b838ea3aaad9d30 - origin);
    var_fa803fa3d91a61d = mp_agent::spawnnewagentaitype("sat_spawner_zombie_viper_mini_ob", var_1b838ea3aaad9d30, var_755274a3ed85f55e, "team_two_hundred");
    var_fa803fa3d91a61d thread function_2132a487a77f70f3();
    waitframe();
  }
}

function function_2132a487a77f70f3() {
  self endon(#"death");
  playFX(level._effect["popcorn_spawn"], self.origin + (0, 0, 32));
  self function_fa32376aaa88a7a2(self.origin, 10000);
  thread namespace_f2edc2f859db17b9::function_e86240e66825cb9("flag_klaus_fight_complete");
  mp_agent::set_agent_health(1000);
  wait 1;
  self setscriptablepartstate("self_destruct", "start");
  self setscriptablepartstate("base", "self_destruct");
  self notify(#"self_destruct_approach");
}

function function_cee63f409b6d6b51() {
  level endon(#"hash_8897b378146d724a");
  level endon(#"hash_e95ced04f8eba21a");
  self endon(#"death");

  while(true) {
    for(i = 0; i < level.players.size; i++) {
      if(isalive(level.players[i]) && !function_33bf11a82b6db5f1(level.players[i])) {
        function_fd9564152eca84c1(level.players[i]);
      }
    }

    wait 3;
  }
}

function function_33bf11a82b6db5f1(player) {
  return player supers_mp::getcurrentsuperref() == "super_active_camo" && player supers_mp::issuperinuse();
}

function function_d7ba7770145fb134() {
  self endon(#"death");
  max_health = self.health;

  while(self.health > max_health * 0.66) {
    waitframe();
  }

  level utility::flag_set("flag_klaus_end_stage_1");
  function_a788a502e783184c();
  level utility::flag_set("flag_klaus_start_stage_2");

  while(self.health > max_health * 0.33) {
    waitframe();
  }

  level utility::flag_set("flag_klaus_end_stage_2");
  function_a788a502e783184c();
  level utility::flag_set("flag_klaus_start_stage_3");
}

function function_a788a502e783184c() {
  self endon(#"death");
  self.var_d1ff3946eb35e51 = 1;
  thread function_b3cfd5e956f6b49c(1);
  namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_incoming_strike");
  var_ad30c944bbd232d7 = 1.5;
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("heavy", var_ad30c944bbd232d7, undefined, level.players, undefined, undefined, 1);
  wait var_ad30c944bbd232d7;
  level utility::flag_set("flag_klaus_up_in_air");
  utility::function_32b24db3127bff40("thruster", "on");
  waitframe();
  move_time = 2;
  var_caf65dc7e460dcf4 = level utility::function_1808878d1c511ce8(self.origin, self.angles);
  self motionwarpcancel();
  self linkTo(var_caf65dc7e460dcf4);
  var_caf65dc7e460dcf4 movez(512, move_time);
  wait move_time;
  thread function_cee63f409b6d6b51();
  function_683f33e9c3b3f75c(var_caf65dc7e460dcf4);
  utility::function_32b24db3127bff40("thruster", "off");
  wait 1;
  var_caf65dc7e460dcf4 movez(-512, move_time / 4);
  wait move_time / 4;
  wait 0.2;
  spot = utility::getStruct("nm_carrier_circle_struct", "targetname");
  origin = (level.var_3259a6d8af8f5b36.origin[0], level.var_3259a6d8af8f5b36.origin[1], spot.origin[2]);
  level thread OB_VIRGO_CARRIER_INTRO::function_1f89f29043f859c9(origin);
  level notify(#"hash_23dc72c206f93882");
  level utility::flag_clear("flag_klaus_up_in_air");
  self.var_d1ff3946eb35e51 = 0;
  thread function_b3cfd5e956f6b49c(0);
  self unlink();
}

function function_b3cfd5e956f6b49c(var_76c036f3ce39e20c) {
  self endon(#"death");

  foreach(player in level.players) {
    if(var_76c036f3ce39e20c) {
      player ob_story_mission_utils::function_c3ec2281422ef667();
    } else {
      player thread ob_story_mission_utils::function_8461cd72518a3a5b();
    }

    player ob_story_mission_utils::function_e231206f1628d4c6(1, self.health, self.max_health);
  }
}

function function_ce54689a4072dafc() {
  self endon(#"death");
  max_health = self.health;

  while(self.health > max_health * 0.66) {
    waitframe();
  }

  thread namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_start");

  iprintln("<dev string:x37>");

  level utility::flag_set("flag_start_mini_klaus_stage_2");
  level thread function_22b0dfcec67c8005();

  while(self.health > max_health * 0.33) {
    waitframe();
  }

  thread namespace_f2edc2f859db17b9::function_d0432fb12eb868b("nm_wave_threat_start");

  iprintln("<dev string:x49>");

  level utility::flag_set("flag_start_mini_klaus_final");
  level thread function_22b0dfcec67c8005();
}

function function_683f33e9c3b3f75c(tag_origin) {
  self endon(#"death");

  if(self islinked()) {
    level utility::flag_set("flag_klaus_fight");
    var_a805fb57e117365 = tag_origin.origin + (0, 0, 32);
    var_3f889b1942191f4e = utility::spawn_model("eqp_sat_wm_bubble_shield_razor", var_a805fb57e117365, tag_origin.angles);
    var_3f889b1942191f4e setscriptablepartstate(#"visibility", #"show");
    var_3f889b1942191f4e setscriptablepartstate(#"active", #"active");
    childthread utility::delete_on_death(var_3f889b1942191f4e);
    level.var_bd2748e149a8024b thread namespace_f2edc2f859db17b9::bubble_shield(var_3f889b1942191f4e, self);
    level waittill(#"hash_e95ced04f8eba21a");
  }

  level notify(#"hash_8897b378146d724a");
}

function function_fd9564152eca84c1(player, var_bbf0fa162edd3ce6 = 4) {
  self endon(#"death");

  for(i = 0; i < var_bbf0fa162edd3ce6; i++) {
    start = self.origin + (0, 0, 128);
    end = self.origin + (0, 0, 256);
    childthread function_e095a87a96301902(start, end, player);
    wait randomfloatrange(0.5, 0.75);
  }
}

function function_e095a87a96301902(start, end, player) {
  if(isalive(player) && !function_33bf11a82b6db5f1(player)) {
    missile = magicbullet("sat_la_ztron_fireball_virgo_nm", start, end, self);
    missile endon(#"death");
    wait randomfloatrange(0.5, 0.75);

    if(isalive(player) && !function_33bf11a82b6db5f1(player)) {
      missile missile_settargetpos(player.origin);
    }
  }
}

function function_c7d6d085089ea23b(enemy_type, activity_instance) {
  level.var_bd2748e149a8024b.var_9be376218db54aba = "sat_ob_objectivemarker_nm_big_boss";

  switch (enemy_type) {
    case #"hash_faea0534e49cf368":
      self.var_be5ccf6d16f6b59e = 1;
      namespace_f2edc2f859db17b9::function_d2101c607d6cab99(0.2 * level.players.size);
      thread namespace_f2edc2f859db17b9::function_b83d12f9d8a34899(self.health, self.maxhealth, "ob_boss_virgo_nm_klaus");
      level.var_2329358fe54790a0 = level.var_bd2748e149a8024b ob_story_mission_utils::function_804834359f20ef5a(self, 128);
      function_2b8e3d3ae2a6414a(level.var_2329358fe54790a0, 0);
      break;
    case #"hash_bfabc434c59611fa":
      self.var_be5ccf6d16f6b59e = 1;
      self hudoutlineenable("outline_nodepth_red");
      namespace_f2edc2f859db17b9::function_d2101c607d6cab99(0.4 * level.players.size);
      thread namespace_f2edc2f859db17b9::function_b83d12f9d8a34899(self.health, self.maxhealth, "ob_boss_virgo_nm_klaus_mini");
      level.var_2329388fe5479739 = level.var_bd2748e149a8024b ob_story_mission_utils::function_804834359f20ef5a(self);
      function_2b8e3d3ae2a6414a(level.var_2329388fe5479739, 0);
      break;
    default:
      break;
  }
}

function function_9b0724e325d3994(boss) {
  boss waittill(#"death");
  var_8fc61192c6783b9c = 1;

  if(isDefined(level.var_2329358fe54790a0)) {
    level.var_bd2748e149a8024b ob_story_mission_utils::function_356faab252b1720a(level.var_2329358fe54790a0);
  }

  level thread function_6dc4bb7a44f95fbd();

  while(var_8fc61192c6783b9c) {
    enemies = getaiarray();

    foreach(enemy in enemies) {
      if(issubstr(enemy.classname, "viper_mini")) {
        var_8fc61192c6783b9c = 0;
      }
    }

    waitframe();
  }

  level utility::flag_set("flag_start_mini_klaus");
  wait 1;
  enemies = getaiarray();
  var_8fc61192c6783b9c = 1;

  foreach(enemy in enemies) {
    if(issubstr(enemy.classname, "viper_mini")) {
      enemy zombie_utils::function_dfae6a5bd222c586(&function_ca401c4211026608);
      level thread function_f8f6cea0854d7225(enemy);
      var_8fc61192c6783b9c = 0;
    }
  }

  if(var_8fc61192c6783b9c) {
    level utility::flag_set("flag_klaus_fight_complete");
  }
}

function function_6dc4bb7a44f95fbd() {
  wait 10;

  if(level utility::flag("flag_start_mini_klaus")) {
    return;
  }

  level utility::flag_set("flag_klaus_fight_complete");
}

function function_f8f6cea0854d7225(boss) {
  level.var_bc613b9e18b2b346 = boss;
  boss thread function_c7d6d085089ea23b("mini");
  boss thread function_ce54689a4072dafc();
  level utility::delaycall(5, &utility::flag_set, "flag_spawn_klaus_encounter_3");
  boss waittill(#"death");
  level utility::flag_set("flag_klaus_fight_complete");
}

function function_27a68397ec3933ee(var_dc6a4b4b351da087, flag_name, var_43bb4d1982f7f95d = "sat_ob_enemy_hvt_jugg_minigun") {
  struct = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  var_fa803fa3d91a61d = mp_agent::spawnnewagentaitype(var_43bb4d1982f7f95d, struct.origin, struct.angles, "team_hundred_ninety");
  var_fa803fa3d91a61d namespace_f2edc2f859db17b9::function_d2101c607d6cab99(0.75);
  var_fa803fa3d91a61d thread namespace_f2edc2f859db17b9::function_e86240e66825cb9(flag_name);
  var_fa803fa3d91a61d thread function_a9d37e64af87a3da();
}

function function_a9d37e64af87a3da() {
  level endon(#"hash_f8318a5d48451de5");
  self function_fa32376aaa88a7a2(self.origin, 10000);
  self hudoutlineenable("outline_depth_yellow");
  self waittill(#"death");
  level thread function_919c1d9e2ee329c(self.origin);
}

function supply_drop(origin) {
  player = level.players[0];
  spawn_point = origin + (0, 0, 1000);
  var_38ac8fa3bff07172 = [%"hash_35298bd2d2aff71f", %"hash_35298bd2d2aff71f", %"hash_5266d3009edcba6"];
  crate = ob_story_mission_utils::function_53ca684fc4aa8af3(player, spawn_point, var_38ac8fa3bff07172, 1, 0, 1);
  crate hudoutlineenable("outline_depth_yellow");

  foreach(player in level.players) {
    level thread utility::play_sound_in_space("mp_arms_new_objective", player.origin);
  }
}

function function_919c1d9e2ee329c(origin) {
  struct = spawnStruct();
  spot = getclosestpointonnavmesh(origin);
  offset = (0, 0, 8);
  struct.origin = spot + offset;
  struct.angles = (0, 0, 0);
  struct.script_noteworthy = "rhino";

  if(utility::cointoss()) {
    struct.script_noteworthy = "hellstorm";
  }

  struct thread function_344087b7e2f6148a();
}

function function_c6c11408f5ae1f71() {
  a_structs = utility::getStructArray("nm_carrier_struct", "targetname");
  a_structs = arrayrandomize(a_structs);
  var_fa803fa3d91a61d = mp_agent::spawnnewagentaitype("sat_spawner_zombie_viper_mini_ob", a_structs[0].origin, a_structs[0].angles, "team_two_hundred");
  var_fa803fa3d91a61d thread namespace_f2edc2f859db17b9::function_e86240e66825cb9("flag_klaus_fight_complete");
}