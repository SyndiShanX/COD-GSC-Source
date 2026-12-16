/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\ob_gametype_story_mission.gsc
**************************************************************/

#using script_14d76aa023628152;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_3edd59d0d3fc3262;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ob\systems\ob_laststand.gsc;
#using script_636bd827a012af12;
#using script_7eb3c0a46440cc6c;
#using scripts\mp\telemetry_coop.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\devgui;
#using scripts\common\dialogue_speaker;
#using scripts\common\save;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\challenges;
#using scripts\mp\coop;
#using scripts\mp\gametypes\elim;
#using scripts\mp\gametypes\ob;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\playerlogic;
#using scripts\mp\spawnlogic;
#using scripts\mp\supers;
#using scripts\mp\teamrevive;

#namespace ob_gametype_story_mission;

function main() {
  function_5e3806c5d39995e2();
  level.var_539c069e9c881d35 = &init;
  level.var_4ff066f519fa9449 = &function_32114e935f496880;
  level.var_10459e4184c44ea4 = &function_82b7113c91892e85;
  level.var_b3e0b38145c782a3 = &function_effb274e1e64bcfc;
  level.var_1885dec6f8399bd0 = &function_22985587ffdd1a68;
  level.var_c57ff57d8b66d391 = 1;
  level thread init();
  level.var_6488d1fb560a08fb = function_9f1e246e38a43444();
  level.var_91466c5be0885e53 = 1;
  ob::main();

  level.var_8b324f76eefee199 = &function_a218cde1c6260be2;
  level.var_b6c6978dacab8f7b = &function_23e93443efaab71e;

  utility::registersharedfunc(#"coop", #"hash_ef677de46ca0c35", &function_4ed8e794289fc666);
  utility::registersharedfunc(#"coop", #"hash_c28de838cda2f4da", &function_4cded001aa8458fb);

  if((level.var_bb86f77304f193c4.var_6708d7a570f5945b ?? "MissionFail") != "MissionFail") {
    level.onsquadeliminated = &function_1fb9ccca3958dbb2;
  }

  level.var_9a7facf0cbad27fd = &function_9142baea1cccc1ed;
  level callback::callback(#"hash_874e8b80cec8ed5b");

  level thread ob_story_mission_dev::function_4e8cfeac80565812();

  thread telemetry_coop::init();
  callback::add(#"player_spawned", &on_player_spawned);
  level callback::add(#"hash_4e0cfe1df091e586", &function_e48ca021c27d049d);
  activity_common::function_2dd4f07fa5c3e911("ActivityBegin", &function_d75c7c1c7a10b8f1);
  level elim::function_1bd2057248452f5e(1);
  level function_a84a883b65da29a1();
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_346e2100fa4e4a03", &function_23e93443efaab71e);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_47760e45e98451fc", &function_e01fa1da504c3b9a);
  level.allowfauxdeath = 0;
  utility::registersharedfunc(#"ob_gametype_story_mission", #"hash_b065bf3f05c1b1e2", &function_5bfc61f98c2501a5);
  level.var_ddb0652fbf187f6e = 1;
  level.onplayerconnect = &function_4e45995586ddbe38;
  setdvarifuninitialized(@ "hash_230131298ecf6660", 2000);
}

function private function_22985587ffdd1a68(params) {
  level.infilcompleted = 1;
  level utility::flag_set("ob_infil_completed");
  callback::callback("on_ob_infil_complete");
}

function private function_4e45995586ddbe38(player) {
  assert(isPlayer(player), "<dev string:x24>");
  ob::onplayerconnect(player);
  player setclientdvar(@ "ui_opensummary", getdvarint(@ "hash_b96228242dc09e3e", 0));
}

function private ob_story_mission_activity_name() {
  return level.activity_array[level.activity_index]["activity_name"] ?? "<unknown>";
}

function event_handler[event_c91584356d5d4265] function_a8aa6906b5ff9d68() {
  activityname = ob_story_mission_activity_name();
  function_a3c0c640dcc68f63(#"activity", activityname);
}

function private function_5e3806c5d39995e2() {
  setDvar(@ "hash_9bb82c2a874ffc6d", 1);
  setDvar(@ "hash_97016f0844118818", 0);
  setDvar(@ "ai_spawn_director_dynamic_ambient_encounters", 0);
  setDvar(@ "hash_c5a52a0ae6ed1529", 2000);
  setDvar(@ "hash_c69456bc853363e0", 1);
  setdvarifuninitialized(@ "hash_550484f2b30cf121", 1);
  setdvarifuninitialized(@ "hash_1661f35e34f544eb", 1);
  setDvar(@ "hash_2fe0283b419ff08a", 1);
  setDvar(@ "g_clientfirewhileinvisiblekicksplayer", 0);
  setdvarifuninitialized(@ "hash_4af72e5b55859fa9", 1);

  devtimelimit = getdvarint(@ "scr_devchangetimelimit", -1);

  if(devtimelimit < 0) {
    setdevdvar(@ "scr_devchangetimelimit", 0);
  }
}

function private function_9f1e246e38a43444() {
  map_name = level.mapinfobundle.mapname;

  if(isDefined(map_name)) {
    switch (map_name) {
      case #"hash_fb5b52497f18b4f2":
        return "leo_launch";
      case #"hash_aa57751870ed56c8":
        return "aries_launch";
      case #"hash_155fc6a1623fc995":
        return "capricorn_launch";
      case #"hash_73a439379493fc99":
        return "virgo_launch";
      case #"hash_81327b83385c34a5":
        return "gemini_launch";
      case #"hash_4d2fb3330f72cfb4":
        return "libra_launch";
      default:
        break;
    }
  }
}

function init() {
  adddebugcommand("<dev string:x4a>");

  self.var_8afd2d97bc4003e4 = 1;
}

function function_7ce217a3236fe968(save_field_name) {
  ob_story_mission_utils::function_7ce217a3236fe968(save_field_name);
}

function function_4ed8e794289fc666() {
  assert(isPlayer(self));
  thread function_7ce217a3236fe968("ob_sm_checkpoint_loadout");
}

function function_4cded001aa8458fb() {
  assert(isPlayer(self));
  self endon(#"disconnect");
  restoredloadout = save::player_get_data("ob_sm_checkpoint_loadout");

  if(isDefined(restoredloadout)) {
    ob_story_mission_utils::function_381fa2e725bb88d1(self, restoredloadout);
    self.var_b8cfeb206bb587fc = 1;
  }
}

function function_79b85152b04adf1f() {
  assert(isPlayer(self));
  thread function_7ce217a3236fe968("ob_sm_checkpoint_laststand");
}

function function_58db9c7cee228798() {
  assert(isPlayer(self));
  restoredloadout = save::player_get_data("ob_sm_checkpoint_laststand");

  if(!isDefined(restoredloadout)) {
    restoredloadout = save::player_get_data("ob_sm_checkpoint_loadout");
  }

  if(isDefined(restoredloadout)) {
    ob_story_mission_utils::function_381fa2e725bb88d1(self, restoredloadout);
  }
}

function function_bdac21d30de781da() {
  assert(isPlayer(self));
  var_850001ba16258e16 = 1;
  var_8e5fb11bbcaa20c5 = squad_utility::getsquadmembers();
  var_8e5fb11bbcaa20c5 = function_5713d46873b29625(var_8e5fb11bbcaa20c5);

  foreach(player in var_8e5fb11bbcaa20c5) {
    if(isalive(player) && player.sessionstate == "playing") {
      if(player.game_extrainfo & 256) {
        continue;
      }

      var_850001ba16258e16 = 0;
      break;
    }
  }

  return var_850001ba16258e16;
}

function private function_32114e935f496880() {
  level.spawnmins = (2.14748e+09, 2.14748e+09, 2.14748e+09);
  level.spawnmaxs = (-2.14748e+09, -2.14748e+09, -2.14748e+09);
  level.var_d5adf83bde10c3f2 = [];
  var_96b6e1b8e7e19fa6 = 100;
  var_63196b4068cab675 = 100;
  var_535c5014851f97ee = 32;
  var_90e6314bb00ab7f9 = "mp_ob_spawn_start";
  start_activity = toupper(start_activity_get());
  have_start_activity = start_activity != "" && start_activity != "UNDEFINED";
  var_afd5a968e27dae5f = getspawnarray(var_90e6314bb00ab7f9);
  squadspawnpoints = [];
  var_38661a89fb25fc54 = level.mapinfobundle.productionmap && issubstr(level.mapinfobundle.gametypes ?? "", "story");

  foreach(spawnpoint in var_afd5a968e27dae5f) {
    level.spawnmins = spawnlogic::expandmins(level.spawnmins, spawnpoint.origin);
    level.spawnmaxs = spawnlogic::expandmaxs(level.spawnmaxs, spawnpoint.origin);

    if(have_start_activity && spawnpoint.script_noteworthy != start_activity) {
      continue;
    }

    if(!playerlogic::function_3fe6f281aeceb6b2(spawnpoint.origin)) {
      v_ground = getgroundposition(spawnpoint.origin, var_535c5014851f97ee, var_63196b4068cab675, var_96b6e1b8e7e19fa6);

      if(v_ground && spawnpoint.origin[2] < v_ground[2]) {
        spawnpoint.v_original_origin = spawnpoint.origin;
        spawnpoint.origin = v_ground;
      } else if(var_38661a89fb25fc54 && (!v_ground || v_ground && spawnpoint.origin[2] > v_ground[2] && spawnpoint.origin[2] - v_ground[2] >= var_63196b4068cab675)) {
        assertmsg("<dev string:x61>" + start_activity + "<dev string:x63>" + spawnpoint.origin);
      }
    }

    squadspawnpoints[squadspawnpoints.size] = spawnpoint;
  }

  if(var_38661a89fb25fc54) {
    assert(squadspawnpoints.size >= level.maxsquadsize, "<dev string:x94>" + var_90e6314bb00ab7f9 + "<dev string:xa1>" + start_activity + "<dev string:xce>" + squadspawnpoints.size + "<dev string:xd9>" + level.maxsquadsize + "<dev string:xec>");
  }

  level.var_d5adf83bde10c3f2[0] = squadspawnpoints;
  level.obspawnarray = [];
  spawnlogic::finalizemap();
  return true;
}

function private function_effb274e1e64bcfc(player) {
  assert(isPlayer(player));

  if(!level.gametypebundle.var_76d11c34dc9ca0bf) {
    return false;
  }

  if(level utility::flag("squad_play_begin") == 0) {
    return false;
  }

  var_1a8adad035115f9e = 0;

  foreach(otherplayer in level.players) {
    if(otherplayer.sessionstate != "spectator") {
      var_1a8adad035115f9e = 1;
      break;
    }
  }

  if(!var_1a8adad035115f9e) {
    return false;
  }

  activityname = ob_story_mission_activity_name();
  var_d27dfde942bc52d1 = level.var_bc6897c06376ba35[activityname];

  if(!var_d27dfde942bc52d1) {
    player.var_76d11c34dc9ca0bf = 1;
    player.spawnedasspectator = 1;
    return true;
  }

  return false;
}

function activity_type_init(ob_activity_name) {
  activity_common::function_944074f3079c1d4e(level.current_activity_name, 0, &activity_setup);
  activity_common::function_944074f3079c1d4e(level.current_activity_name, 2, &activity_ended);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, level.current_activity_name);
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, level.current_activity_name);
}

function activity_setup() {
  level.current_activity = undefined;
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"hash_feddefa325166496");
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"hash_feddefa325166496");
  self notify(#"hash_7d4cf90a73514395");
}

function function_470b4f0cecef4cf4(relevantinfostruct) {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = (0, 0, 0);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function player_joined_activity(var_8fb6571535ac1544) {}

function player_left_activity(var_8fb6571535ac1544) {}

function function_a535ecaaab8427b7() {
  activity_name = start_activity_get();
  level thread activity_dvar_monitor(activity_name);
  story_mission_player_ready_check();

  foreach(player in level.players) {
    player function_88ce0712f3ddff2b();
  }

  waittillframeend();
  function_920a32d79864afc9(activity_name);
}

function function_b69ee4ccc5e7a2ae(startpoint_activity_name) {
  assert(isDefined(startpoint_activity_name));
  level.var_a382d6287e313bba = startpoint_activity_name;
  spawnstructs = function_cd6312d47189177e(level.var_a382d6287e313bba);

  if(spawnstructs.size > 0 && isstruct(spawnstructs[0]) && isDefined(spawnstructs[0].origin)) {
    ob_story_mission_utils::function_951c981f223e8243(spawnstructs);
  }
}

function function_ea3b18bcb9d3712c(startpoint_activity_name) {
  level endon(#"story_mission_startpoint_called");
  utility::flag_wait("ai_spawn_director_initialized");
  utility::flag_wait("squad_play_begin");
  var_df38c15053330cc6 = 1;
  function_b69ee4ccc5e7a2ae(startpoint_activity_name);
  level.activity_index = level.activity_name_array[startpoint_activity_name]["index"];
  level utility::flag_wait("player_ready_check");

  for(i = level.activity_index; i < level.activity_array.size; i++) {
    activityname = level.activity_array[i]["activity_name"];
    level.activity_index = level.activity_array[i]["index"];
    noscreenfx = i == 0 || level.coop_reload != 0;
    ob::function_b2d4c209cff8d689(level.players, level.var_cb018da643621c92[activityname], noscreenfx);

    if(!ob::nightmare() && isDefined(level.var_410d479b8aef0b04[activityname])) {
      namespace_299913de46d0a77::mark_complete(level.players, level.var_410d479b8aef0b04[activityname]);
    }

    function_7f13f428fbfac6fc(activityname);
    ob_story_mission_utils::function_748eea17e27f7d83(level.activity_difficulty[activityname]);
    activity_instance = function_13e5713a964f6b0d(activityname, activityname, var_df38c15053330cc6);
    var_df38c15053330cc6 = 0;
    squad = teams::function_72b89edf6b47c40a(level.players[0]);

    if(squad) {
      squad.percentcomplete = i / (level.activity_array.size - 1);

      foreach(player in squad.players) {
        player setclientomnvar("ui_ob_mission_complete_percentage", squad.percentcomplete);
      }
    }

    activity_instance waittill(#"hash_7d4cf90a73514395");
    cleanup_current_activity();
  }
}

function private function_d75c7c1c7a10b8f1(relevantinfostruct) {
  activityinstance = self;
  activitymoment = relevantinfostruct.activitymoment;

  if(activitymoment == "ActivityBegin" && isDefined(activityinstance.type)) {
    function_b69ee4ccc5e7a2ae(activityinstance.type);
  }

  if(level.var_c50d61acef71b3a3[activityinstance.type]) {
    function_e01fa1da504c3b9a();
  }

  if(isarray(level.players) && isDefined(level.outbreakdata)) {
    foreach(player in level.players) {
      if(!isPlayer(player)) {
        continue;
      }

      level.mapindex = level.mapindex ?? -1;

      if(level.mapindex < 0) {
        maptable = getmapnamesforgamemode();

        if(isDefined(maptable)) {
          level.mapindex = function_f02c63b99c9614c9(maptable, level.mapname ?? "") ?? -1;
        }
      }

      player setplayerdata(level.outbreakdata, "missionContinue", "map", level.mapindex);
      player setplayerdata(level.outbreakdata, "missionContinue", "start", level.activity_index ?? -1);
      player setplayerdata(level.outbreakdata, "missionContinue", "playlist", getplaylistid());
    }
  }
}

function private function_e01fa1da504c3b9a(parms) {
  foreach(player in level.players) {
    player thread function_53bd6710a606e0a();
  }
}

function private function_82b7113c91892e85() {
  level utility::flag_wait("story_mission_party_check_complete");
}

function private function_7f13f428fbfac6fc(startpoint_activity_name) {
  missiondata = utility::callsharedfunc(#"save", #"mission_get_data");

  if(isDefined(missiondata)) {
    if(missiondata.activity_current != startpoint_activity_name) {
      foreach(player in level.players) {
        player.var_27fd0d2a449557bf = undefined;
        player.var_755ed09478df002 = undefined;

        if(player.sessionstate == "playing") {
          player utility::callsharedfunc(#"coop", #"hash_ef677de46ca0c35");
        }
      }

      save::function_422a0e1d525c7257();
    }

    missiondata.activity_current = ob_story_mission_utils::validate_activity_name(startpoint_activity_name);
  }
}

function function_4cb6bbb828dc347d() {
  if(level.var_4cb6bbb828dc347d || function_9ff5a5ba55728756()) {
    return;
  }

  missiondata = utility::callsharedfunc(#"save", #"mission_get_data");

  if(isDefined(missiondata.activity_current)) {
    foreach(player in level.players) {
      if(player.sessionstate == "playing") {
        player telemetry_coop::player_death_event("was_killed");
        player thread challenges::function_267b9750fac691c1();
      }

      player telemetry_coop::player_death_event("was_wiped");
    }

    level notify(#"activity_dvar_monitor");
    setDvar(@ "ob_sm_reload", 1);
    setDvar(@ "hash_d5d17ffd60db08fc", level.players.size);
    start_activity_set(missiondata.activity_current);
    missiondata.var_9c49f989244a10d1 = 1;
    level.var_4cb6bbb828dc347d = 1;
    map_restart(1);
  }
}

function add_start(activity_name, options) {
  regiondifficulty = options.difficulty;
  var_191c73a8b440065c = options.power;
  var_ceec1187bd7a80cb = options.joinspawn ?? 0;
  var_8504ec12ea75e5d0 = options.var_41cf7da898eb883 ?? 0;
  progressspawn = options.progressspawn ?? 1;
  story_contract = options.storycontract;
  forceloadout = options.forceloadout ?? 0;

  if(ob::nightmare()) {
    setDvar(@ "hash_b10ac56024891c37", 5);
    setDvar(@ "hash_5e1b3bfc576b756", 1);
    setDvar(@ "hash_8a8ff6ed00ccc7a", 1);
    regiondifficulty = 6;
    var_191c73a8b440065c = "libra_complete";
  }

  if(!isDefined(level.activity_array)) {
    level.activity_array = [];
  }

  if(isstring(story_contract)) {
    story_contract = getxhash(story_contract);
  }

  level.var_cc108054db3da739 = regiondifficulty ?? level.var_cc108054db3da739 ?? 1;
  level.var_f7374e0d443a0f83 = var_191c73a8b440065c ?? level.var_f7374e0d443a0f83 ?? "leo_launch";

  if(isDefined(options.loadout)) {
    loadout_index = options.loadout.index;
    loadout_rarity = options.loadout.rarity;
    level.var_401e11219204bca8 = loadout_index ?? level.var_401e11219204bca8 ?? 0;
    level.var_d752e93d5df524a3 = loadout_rarity ?? level.var_d752e93d5df524a3 ?? level.var_cc108054db3da739;
    level.var_bc5d95b7b8715a85 = {
      #var_f91170067a6d805c: options.loadout.var_f91170067a6d805c, #rarity: level.var_d752e93d5df524a3, #index: level.var_401e11219204bca8
    };
  } else {
    level.var_bc5d95b7b8715a85 = level.var_bc5d95b7b8715a85 ?? {
      #rarity: 1, #index: 0
    };
  }

  array = function_b8b9a9cfcefd512d(activity_name);
  level.activity_array[level.activity_array.size] = array;
  level.activity_name_array[activity_name] = array;
  level.activity_difficulty[activity_name] = level.var_cc108054db3da739;
  level.var_cb018da643621c92[activity_name] = level.var_f7374e0d443a0f83;
  level.var_bc6897c06376ba35[activity_name] = var_ceec1187bd7a80cb;
  level.var_5cc84d07fa47a2af[activity_name] = var_8504ec12ea75e5d0;
  level.var_9bef01ac1984cb4[activity_name] = forceloadout;
  level.var_c50d61acef71b3a3[activity_name] = progressspawn;
  level.activity_loadout[activity_name] = level.var_bc5d95b7b8715a85;
  level.var_410d479b8aef0b04[activity_name] = story_contract;
}

function function_aaee996f5214b375() {
  devgui::function_9082edeb5db93280("<dev string:xef>");

  foreach(startpoint in level.activity_array) {
    devgui::function_cd4e263c1f3018ae(startpoint["<dev string:x111>"], "<dev string:x11f>" + "<dev string:x12b>" + startpoint["<dev string:x111>"], &function_24e8d33629a4bd36);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_920a32d79864afc9(activity_name) {
  level notify(#"story_mission_startpoint_called");
  level utility::flag_set("flag_story_mission_startpoint_called");
  cleanup_current_activity();
  startpoint_activity_name = activity_name;

  if(getdvarint(@ "fpstool_run") || getdvarint(@ "prof_gameplaygfx")) {
    setDvar(@ "hash_46467383874e22fd", activity_name);
  }

  missiondata = utility::callsharedfunc(#"save", #"mission_get_data");

  if(!missiondata.var_9c49f989244a10d1) {
    dev_startpoint = ob::function_1737d21aae7148d2();

    if(dev_startpoint != "default") {
      startpoint_activity_name = dev_startpoint;
    }
  }

  level coop::function_84a4cb79f12b855();
  a_s_start = function_cd6312d47189177e(startpoint_activity_name);

  if(isDefined(a_s_start) && isarray(level.players)) {
    coop::teleport_players(level.players, a_s_start);
  }

  function_ea3b18bcb9d3712c(startpoint_activity_name);
}

function private activity_dvar_monitor(activity_name) {
  level endon(#"game_ended");
  level endon(#"activity_dvar_monitor");
  current_activity = activity_name;

  while(true) {
    current_start_activity = start_activity_get();

    if(current_start_activity != current_activity) {
      next_activity = current_start_activity;

      if(isDefined(level.activity_name_array[current_start_activity])) {
        current_activity = current_start_activity;
        level thread function_920a32d79864afc9(current_activity);
      } else {
        assertmsg(next_activity + "<dev string:x12d>");
        start_activity_set(current_activity);
      }
    }

    if(getdvarint(@ "ob_sm_reload", 0) == 1) {
      setDvar(@ "ob_sm_reload", 0);
      level notify(#"last_stand_map_restart");

      foreach(player in level.players) {
        player damage_effects::onexitdeathsdoor();
      }

      wait 0.1;
      thread function_4cb6bbb828dc347d();
    }

    waitframe();
  }
}

function private start_activity_set(start_activity) {
  setDvar(@ "ob_sm_start", start_activity);
}

function private start_activity_get() {
  firstactivity = level.activity_array[0]["activity_name"];
  setdvarifuninitialized(@ "ob_sm_start", firstactivity);
  start_activity = getDvar(@ "ob_sm_start");

  if(tolower(start_activity) == "spawn") {
    start_activity = firstactivity ?? start_activity;
  }

  start_activity = ob_story_mission_utils::validate_activity_name(start_activity);
  return start_activity;
}

function private function_24e8d33629a4bd36(params) {
  activity_name = params[0];
  start_activity_set(activity_name);
}

function private function_b8b9a9cfcefd512d(activity_name) {
  array = [];
  array["activity_name"] = activity_name;
  array["index"] = level.activity_array.size;
  return array;
}

function private cleanup_current_activity(cleanup_radius, var_3112e7aaad668534) {
  if(isDefined(level.current_activity)) {
    activity_instance_common::function_9aeeabe50fc9cc3e(level.current_activity);
  }
}

function function_13e5713a964f6b0d(activity_type, variant_tag, var_df38c15053330cc6 = 0) {
  additionalspawndata = {
    #var_df38c15053330cc6: var_df38c15053330cc6
  };
  level.current_activity = activity_instance_common::createactivityinstance(activity_type, variant_tag, undefined, additionalspawndata);

  iprintlnbold("<dev string:x146>" + activity_type);

  if(isDefined(level.players)) {
    activity_participation::function_fb0ec90aaf6d4c61(level.current_activity, level.players);
  }

  utility::flag_clear("flag_story_mission_startpoint_called");
  return level.current_activity;
}

function on_player_spawned(params) {
  self endon(#"disconnect");

  if(!level.run_player_ready_check) {
    utility::flag_set("story_mission_party_check_complete");
  }

  if(!utility::flag("story_mission_party_check_complete")) {
    function_72a20681265953cc();
  }

  thread ob::function_86ef6f9996499233();
  dialogue_speaker::function_5a819ae5d4855fc9();
  var_b1115f2e4e8ff441 = !self.wasrevived;

  if(var_b1115f2e4e8ff441 && ob::nightmare()) {
    var_d72cd7643b60619b = common_item::function_c4c43ebb7aa636dc("killstreak");

    if(var_d72cd7643b60619b && var_d72cd7643b60619b.count > 0) {
      self.var_80b4ca5db77982c1 = var_d72cd7643b60619b;
      common_item::function_bbba261e6fdc7e52("killstreak", {
        #count: var_d72cd7643b60619b.count
      });
    }

    utility::delaythread(1, &function_749d845927c03946);
  }

  if(!level.var_9668852e8a58f4fb) {
    while(!isDefined(level.current_activity)) {
      waitframe();
    }

    if(!ob::nightmare() && isDefined(level.var_8ff57499f0d46359)) {
      namespace_299913de46d0a77::function_8b11db0fe2323bee(level.var_8ff57499f0d46359);
    }

    if(!self.wasrevived) {
      coop::teleport_players([self], level.on_player_spawned_starts);
      self.wasrevived = undefined;
    }

    activity_participation::function_fb0ec90aaf6d4c61(level.current_activity, [self]);

    if(getdvarint(@ "hash_6430560bc1ca31b1", 0)) {
      thread ob_story_mission_utils::function_c512e98688e4e357(self);
    }

    if(getdvarint(@ "hash_83571f4204668bf4", 0) == 1) {
      thread ob_story_mission_utils::function_56b8e693a8061a3d(self);
    }

    if(getdvarint(@ "hash_a5bc4354be7c0fe7", 1) == 1 && (!isDefined(self.primaryweapons[0]) || isnullweapon(self.primaryweapons[0]) || self.primaryweapons[0].classname == "fist")) {
      thread ob_story_mission_utils::function_4657f38861c52871("sat_sm_zebra", "sat_pi_atlas");
    }

    utility::ent_flag_set("ob_sm_player_in_position");
  }
}

function function_749d845927c03946() {
  self notify(#"hash_ade7ac47f675fae4");
  self endon(#"hash_ade7ac47f675fae4");
  self endon(#"disconnect");
  self notify(#"equipment_recharge");
  supers_mp::givesuperpoints(supers_mp::getsuperpointsneeded(), undefined, 0);

  if(level.var_b7e70fa484e134dc && self.tacticalsuper) {
    supers_mp::givesuperpoints(supers_mp::getsuperpointsneeded(undefined, #"tactical"), undefined, 0, undefined, undefined, undefined, #"tactical");
  }
}

function function_cd6312d47189177e(activity_name) {
  a_spawn_points = getspawnarray("mp_ob_spawn_start");
  a_s_start = [];

  foreach(spawn_point in a_spawn_points) {
    if(spawn_point.script_noteworthy == activity_name) {
      a_s_start[a_s_start.size] = spawn_point;
    }
  }

  if(a_s_start.size == 0) {
    iprintln("<dev string:x159>");

    return;
  } else if(level.var_5cc84d07fa47a2af[activity_name]) {
    a_s_start = arraysort(a_s_start, undefined, &function_ccdacd9f1ae0b310);
  } else if(getdvarint(@ "hash_ffbd82cbb1c53080", 0)) {
    iprintln("<dev string:x196>");

    sortedarray = [];

    for(index = 0; index < a_s_start.size; index++) {
      foreach(item in a_s_start) {
        if(item.target == string(index)) {
          sortedarray[sortedarray.size] = item;
        }
      }
    }

    if(sortedarray.size > 0) {
      a_s_start = sortedarray;
      i_position = getdvarint(@ "hash_25a7a7035efac106", 0);

      if(i_position > 0 && isDefined(a_s_start[i_position])) {
        chosen_spawn_start = a_s_start[i_position];
        a_s_start[i_position] = a_s_start[0];
        a_s_start[0] = chosen_spawn_start;
      }
    }
  }

  return a_s_start;
}

function private function_ccdacd9f1ae0b310(a, b) {
  return int(a.target) < int(b.target);
}

function function_951e15447cade3c3(var_588cb01a53ec997a) {
  if(isDefined(var_588cb01a53ec997a)) {
    level notify(#"hash_bea779b9f18f59ab");

    foreach(requestid in var_588cb01a53ec997a) {
      requestdata = function_9b649316adcccbaa(requestid);

      if(isDefined(requestdata)) {
        function_ef57f478f96b050c(requestid, 0);
        ai_spawn_director::function_c0dbeea93ba5e2fe(requestid, 1);

        foreach(ai in requestdata.ai) {
          ai.diequietly = 1;
          ai.nocorpse = 1;
          ai kill();
        }
      }
    }
  }
}

function function_9b991061f96ab4f7(v_origin) {
  return true;
}

function function_e7e6b5241a21f205(params) {
  iprintlnbold("<dev string:x1c5>");
}

function function_1fb9ccca3958dbb2(var_8e5fb11bbcaa20c5, var_958151dbd0f282ec) {
  if(var_958151dbd0f282ec) {
    return;
  }

  playingcount = 0;

  foreach(player in var_8e5fb11bbcaa20c5) {
    player coop::function_eb6e09941acb48e9();

    if(player.sessionstate == "playing") {
      playingcount++;
    }
  }

  if(playingcount > 0) {
    wait 1;
  }

  nofail = getdvarint(@ "hash_4af72e5b55859fa9", 1) == 2;

  foreach(player in var_8e5fb11bbcaa20c5) {
    if(nofail) {
      player function_53bd6710a606e0a();
      continue;
    }

    level thread game_utility::fadetoblackforplayer(player, 1, playingcount > 0 ? 0.5 : 0);
    player setclientdvar(@ "hash_cb4dbcc0d4238fdf", 1);
  }

  if(nofail) {
    return;
  }

  level notify(#"last_stand_map_restart");

  foreach(player in var_8e5fb11bbcaa20c5) {
    player thread damage_effects::onexitdeathsdoor();
  }

  if(playingcount > 0) {
    wait 0.75;
  } else {
    wait 0.1;
  }

  level thread function_4cb6bbb828dc347d();
}

function private function_9142baea1cccc1ed(spectatedplayer, locationoverride) {
  assert(isPlayer(self));
  respawnlocation = ob_laststand::function_c1ff5f7338491b7(spectatedplayer, locationoverride);

  if(!respawnlocation.success || level.var_1fe9ae2fed8cc836) {
    respawnlocation = function_5d1c2eb342892bb(respawnlocation);
  }

  return respawnlocation;
}

function private function_5d1c2eb342892bb(var_cd70627ca77f529a) {
  assert(isPlayer(self));
  player = self;
  activitystarts = level.on_player_spawned_starts;

  if(isarray(activitystarts) && isDefined(player.sessionuimemberindex)) {
    squadmemberindex = int(clamp(player.sessionuimemberindex ?? 0, 0, activitystarts.size - 1));
    return activitystarts[squadmemberindex];
  }

  return var_cd70627ca77f529a;
}

function function_53bd6710a606e0a() {
  if(!isDefined(self)) {
    return;
  }

  assert(isPlayer(self));
  player = self;

  if(player.sessionstate == "playing" && player.inlaststand) {
    player thread function_71ff58ec1ea94ec8(&laststand::exit, "last_stand_revived", player);
    return;
  }

  if(player.sessionstate != "playing") {
    player thread function_4698cc0a9eeccd7();
    return;
  }
}

function private function_4698cc0a9eeccd7() {
  self notify(#"hash_77a9631261a18994");
  self endon(#"hash_77a9631261a18994");
  self endon(#"death_or_disconnect");
  var_253335d37df209dc = getdvarint(@ "hash_230131298ecf6660", 0);

  if(self.var_8aee7d81428d098e) {
    timesince = gettime() - self.var_8aee7d81428d098e;

    if(timesince < var_253335d37df209dc) {
      wait(var_253335d37df209dc - timesince) / 1000;
    }

    self.var_8aee7d81428d098e = undefined;
  }

  thread function_71ff58ec1ea94ec8(&teamrevive::respawn);
}

function private function_71ff58ec1ea94ec8(respawnfunc, ...) {
  self notify(#"hash_5d82b33c04483008");
  self endon(#"hash_5d82b33c04483008");
  assert(isPlayer(self));
  assert(isfunction(respawnfunc));
  player = self;
  player endon(#"disconnect");
  player[[respawnfunc]](flat_args(vararg, varargcount));

  while(player.sessionstate != "playing") {
    waitframe();
  }

  waitframe();
  s_start = player function_5d1c2eb342892bb();

  if(isDefined(s_start)) {
    coop::teleport_player(player, s_start);
  }
}

function private function_a218cde1c6260be2() {
  activitynames = [];

  foreach(actname, actstruct in level.activity_name_array) {
    activitynames[activitynames.size] = actname;
  }

  return activitynames;
}

function private function_23e93443efaab71e(params) {
  activityname = params[0] ?? "???";

  if(isDefined(level.activity_name_array[activityname])) {
    level thread ob::function_e1170951b62312fc(level.players, activityname);

    setDvar(@ "start", activityname);
  } else {
    setDvar(@ "start", "default");
    setDvar(@ "hash_364afa6c813448af", "default");
  }

  level notify(#"last_stand_map_restart");

  foreach(player in level.players) {
    player thread damage_effects::onexitdeathsdoor();
    player stopcinematicforplayer();
  }

  wait 0.1;
  setDvar(@ "ob_sm_reload", 2);
  setDvar(@ "hash_d5d17ffd60db08fc", level.players.size);
  setDvar(@ "hash_10a81f3d3159dfd6", level.players.size);
  map_restart();
}

function private story_mission_player_ready_check() {
  level.run_player_ready_check = 1;

  if(utility::flag("story_mission_party_check_complete")) {
    return;
  }

  level coop::player_ready_check();
  utility::flag_set("story_mission_party_check_complete");
}

function private function_72a20681265953cc() {
  val::set("story_mission_lock", "freezecontrols", 1);
}

function private function_88ce0712f3ddff2b() {
  val::reset_all("story_mission_lock");
}

function function_a84a883b65da29a1() {
  utility::flag_wait("ai_spawn_director_initialized");
  function_a25acb62ddab20e2("squad_size_large", 1);

  if(getdvarint(@ "hash_f8331ad7ff441fb2", 1)) {
    callback::add(#"player_spawned", &function_43008c4ae1605b4b);
    callback::add(#"player_disconnect", &function_43008c4ae1605b4b);
  }
}

function private function_43008c4ae1605b4b(params) {
  player_count = level.players.size;
  function_a25acb62ddab20e2("squad_size_small", 0);
  function_a25acb62ddab20e2("squad_size_large", 0);

  switch (player_count) {
    case 1:
    case 2:
      difficulty_tag = "squad_size_small";
      level.is_squad_size_small = 1;
      break;
    case 3:
    case 4:
      difficulty_tag = "squad_size_large";
      level.is_squad_size_small = 0;
      break;
    default:
      difficulty_tag = "squad_size_small";
      level.is_squad_size_small = 1;
      break;
  }

  function_a25acb62ddab20e2(difficulty_tag, 1);
}

function function_bdbb24f577154fa7(str_suit, var_5b5db2cdb5580eb2 = 0) {
  if(isDefined(str_suit)) {
    player::_setsuit(str_suit);
    self skydive_autodeployoff();
  }

  if(var_5b5db2cdb5580eb2) {
    self skydive_setbasejumpingstatus(0);
    self skydive_setdeploymentstatus(0);
    return;
  }

  self skydive_setbasejumpingstatus(1);
  self skydive_setdeploymentstatus(1);
}

function private function_5bfc61f98c2501a5(player) {
  if(player) {
    player thread function_7ce217a3236fe968("ob_sm_checkpoint_loadout");
  }
}

function private function_e48ca021c27d049d(params) {
  level coop::function_84a4cb79f12b855();
}