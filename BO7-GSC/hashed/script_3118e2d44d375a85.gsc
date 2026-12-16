/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3118e2d44d375a85.gsc
**********************************************/

#using script_14ba978e21849251;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_4c1e16e1162d066f;
#using script_5fc1b76d5342bc8c;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;

#namespace namespace_f77971aa36d1d3d7;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_9077cdbdb1375b05", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_TUNNELS_PIT";
  activity_common::registeractivitytype("OB_GEMINI_TUNNELS_PIT", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_PIT", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_PIT", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_PIT", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_TUNNELS_PIT");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_a6e13af604e934f8();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_dedd10531eeb46d1();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  foreach(player in player_list) {
    activity_instance thread function_ea6b0616f37c5c0f(player);
  }
}

function function_7b253d2a921e4cbd() {}

function function_a6e13af604e934f8() {
  activity_instance = self;
  ob_story_mission_utils::function_6314f03dfe2adbc5(0);
  activity_instance thread ob_story_mission_utils::function_c74ebb143a777f9a();
  level thread namespace_3e6626bdf8d0fbba::function_85abe3355f8a3cce();
  namespace_3e6626bdf8d0fbba::function_34a3d0cff5de2d7d();
  level namespace_111eb8cee3707891::function_86ebf122bc776db5();
  level thread namespace_b109f7cb70e0649d::function_91989dee447ee6cc();
  activity_instance thread namespace_b109f7cb70e0649d::function_f82925b9a769dc1b(1);
  activity_instance thread function_7d3411eb18c9fb08();

  if(getdvarint(@ "hash_977d6e69d9305776", 0)) {
    thread namespace_b109f7cb70e0649d::function_d283aee3d1244e6c("<dev string:x24>");
  }

  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_tunnels_mine_weapon", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_tunnels_mine_equipment", undefined, 1);
}

function function_dedd10531eeb46d1() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  waitframe();

  activity_instance thread namespace_3e6626bdf8d0fbba::function_d6c199899ef5b468("<dev string:x39>", "<dev string:x4f>", "<dev string:x69>");

  waitframe();

  if(!isDefined(level.var_3ce1f8d9700aaa07)) {
    level.var_3ce1f8d9700aaa07 = undefined;
  }

  if(!level callback::exists(#"player_spawned", &function_9dbcf5b93b30b52a)) {
    level callback::add(#"player_spawned", &function_9dbcf5b93b30b52a);
  }

  level.var_d53163b0ef2a4488 = 1;
  activity_instance childthread namespace_e4f4a2557fbf8285::function_a02aa5f9081b6020();
  activity_instance thread function_c866812d3b464808();
  activity_instance thread function_690ac6888066751();
  activity_instance thread function_9f0709b1c1444716("s_tunnels_pit_center");
  thread namespace_3e6626bdf8d0fbba::function_6ba38d8e858007a9();
  thread namespace_3e6626bdf8d0fbba::function_bad374b9f21345b("e_tunnels_mine_gate_03", "flag_tunnels_mine_gate_03_open", "flag_tunnels_mine_gate_03_interact", "flag_tunnels_pit_complete", undefined, 1);
  level utility::flag_wait("flag_trig_tunnels_mine_complete");
  activity_instance thread function_9ac87975ff32122c();
  activity_instance thread function_be586a01c66e70b8();
  level utility::flag_wait("flag_tunnels_pit_complete");

  if(level callback::exists(#"player_spawned", &function_9dbcf5b93b30b52a)) {
    level callback::remove(#"player_spawned", &function_9dbcf5b93b30b52a);
  }

  iprintlnbold("<dev string:x84>");
}

function function_be586a01c66e70b8() {
  activity_instance = self;
  activity_instance namespace_3e6626bdf8d0fbba::function_97b700689f1e4cbd(1, 0);
  level utility::flag_wait("flag_tunnels_pit_complete");
  wait 1;
  var_399a0f97e8cb8e0b = utility::getStruct("s_tunnels_mine_obj_interrogation", "targetname");
  namespace_3e6626bdf8d0fbba::function_b95c324c7b2d9f63(var_399a0f97e8cb8e0b.origin, 8000);
  wait 1;
  level thread namespace_3e6626bdf8d0fbba::function_33f225491d1d6e10();
  ob_story_mission_utils::function_951c981f223e8243(undefined);
}

function function_ea6b0616f37c5c0f(player) {
  activity_instance = self;
  activity_instance thread function_ed6e40bd47b81064(player);

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player thread namespace_3e6626bdf8d0fbba::function_96a0e2a80ed29132("flag_tunnels_pit_complete");
    player thread namespace_b109f7cb70e0649d::function_77dfef6d795b0b87(1);
  }
}

function function_690ac6888066751() {
  level utility::flag_wait("flag_trig_tunnels_mine_progress_08");
  var_5bc3ec6f12d5ef3f = utility::getStruct("s_enc_vol_mine_zombie_03a", "targetname");
  var_5bc3ec6f12d5ef3f.var_b60496d5b429ae0f = "flag_tunnels_mine_gate_03_open";
  var_5bc3ec6f12d5ef3f.var_754738d599890714 = 50;
  var_42a719ed2a688ad0 = namespace_3e6626bdf8d0fbba::function_51e3aaef58423855(var_5bc3ec6f12d5ef3f.target, &namespace_b109f7cb70e0649d::function_edbdc57799e15062, var_5bc3ec6f12d5ef3f, "flag_tunnels_mine_gate_03_open");
  ai_spawn_director::function_c99d360d62c49a9c(var_42a719ed2a688ad0, &function_87a01f27be92f02b);
  ai_spawn_director::function_53289c032f506bb1(var_42a719ed2a688ad0, &function_a012837f5056111a);
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(a_players.size < 3 || level.is_squad_size_small) {
    var_703793b2d3af7fed = 4;
  } else {
    var_703793b2d3af7fed = 6;
  }

  function_bbd192652d1a9e18(var_42a719ed2a688ad0, var_703793b2d3af7fed);
  function_a748fd0f51127844(var_42a719ed2a688ad0, 1);
  level utility::flag_wait("flag_trig_tunnels_mine_progress_09");
  thread namespace_b109f7cb70e0649d::function_ea6053ae19da11d1("trig_tunnels_mine_ambush_04", "flag_tunnels_mine_ambush_04", "flag_tunnels_mine_gate_03_open", 0, 50);
  waitframe();
  thread namespace_b109f7cb70e0649d::function_ea6053ae19da11d1("trig_tunnels_mine_ambush_05", "flag_tunnels_mine_ambush_05", "flag_trig_tunnels_mine_gate_03_complete", 1, 50);
  wait 1;
  var_5bc3ed6f12d5f172 = utility::getStruct("s_enc_vol_mine_zombie_03b", "targetname");
  var_5bc3ed6f12d5f172.var_b60496d5b429ae0f = "flag_tunnels_pit_complete";
  var_5bc3ed6f12d5f172.var_754738d599890714 = 25;
  var_42a71ced2a689169 = namespace_3e6626bdf8d0fbba::function_51e3aaef58423855(var_5bc3ed6f12d5f172.target, &namespace_b109f7cb70e0649d::function_edbdc57799e15062, var_5bc3ed6f12d5f172, "flag_tunnels_pit_complete");
  ai_spawn_director::function_c99d360d62c49a9c(var_42a71ced2a689169, &function_87a01f27be92f02b);
  ai_spawn_director::function_53289c032f506bb1(var_42a71ced2a689169, &function_b29343eaa08f0adb);
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(a_players.size < 3 || level.is_squad_size_small) {
    var_703793b2d3af7fed = 4;
  } else {
    var_703793b2d3af7fed = 6;
  }

  function_bbd192652d1a9e18(var_42a71ced2a689169, var_703793b2d3af7fed);
  function_a748fd0f51127844(var_42a71ced2a689169, 1);
  function_a748fd0f51127844(var_42a719ed2a688ad0, 3);
  level utility::flag_wait("flag_trig_tunnels_mine_gate_03_begin");
  var_5bc3ee6f12d5f3a5 = utility::getStruct("s_enc_vol_mine_zombie_03c", "targetname");
  var_5bc3ee6f12d5f3a5.var_b60496d5b429ae0f = "flag_tunnels_pit_complete";
  var_5bc3ee6f12d5f3a5.var_754738d599890714 = 75;
  var_42a71bed2a688f36 = namespace_3e6626bdf8d0fbba::function_51e3aaef58423855(var_5bc3ee6f12d5f3a5.target, &namespace_b109f7cb70e0649d::function_edbdc57799e15062, var_5bc3ee6f12d5f3a5, "flag_tunnels_pit_complete");
  ai_spawn_director::function_c99d360d62c49a9c(var_42a71bed2a688f36, &function_87a01f27be92f02b);
  ai_spawn_director::function_53289c032f506bb1(var_42a71bed2a688f36, &function_5f31a3e58f8fec10);
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(a_players.size < 3 || level.is_squad_size_small) {
    var_703793b2d3af7fed = 1;
  } else {
    var_703793b2d3af7fed = 2;
  }

  function_bbd192652d1a9e18(var_42a71bed2a688f36, var_703793b2d3af7fed);
  function_a748fd0f51127844(var_42a71bed2a688f36, 3);
  function_a748fd0f51127844(var_42a71ced2a689169, 3);
  waitframe();
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(a_players.size < 3 || level.is_squad_size_small) {
    var_3204f01199ac697f = "flag_tunnels_mine_gate_03_unstick";
  } else {
    var_3204f01199ac697f = "flag_tunnels_mine_gate_03_stuck";
  }

  thread namespace_b109f7cb70e0649d::function_c36fe1117e7f2fcf("scene_tunnels_mine_horde_fall_02", [var_3204f01199ac697f], "flag_tunnels_pit_complete");
  level utility::flag_wait("flag_tunnels_mine_gate_03_open");
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(a_players.size < 3 || level.is_squad_size_small) {
    var_703793b2d3af7fed = 1;
  } else {
    var_703793b2d3af7fed = 2;
  }

  function_bbd192652d1a9e18(var_42a71bed2a688f36, var_703793b2d3af7fed);
  function_a748fd0f51127844(var_42a71bed2a688f36, 10);
}

function function_87a01f27be92f02b(requestid, userdata) {
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e(1);
  var_47fb9dbeaec0bd43 = getaicount();

  if(a_players.size < 3 || level.is_squad_size_small) {
    if(var_47fb9dbeaec0bd43 > 15) {
      return false;
    }
  } else if(var_47fb9dbeaec0bd43 > 25) {
    return false;
  }

  return true;
}

function function_a012837f5056111a(requestid, userdata) {
  if(level utility::flag("flag_trig_tunnels_mine_gate_03_complete")) {
    return true;
  }

  return false;
}

function function_b29343eaa08f0adb(requestid, userdata) {
  if(level utility::flag("flag_tunnels_mine_gate_03_open")) {
    return true;
  }

  return false;
}

function function_5f31a3e58f8fec10(requestid, userdata) {
  if(level utility::flag("flag_trig_tunnels_mine_gate_03_complete")) {
    return true;
  }

  return false;
}

function function_9ac87975ff32122c() {
  var_cc9dbb3fbaaec44e = utility::getStruct("s_tunnels_mine_obj_interrogation");
  interact = interaction::register_interact(var_cc9dbb3fbaaec44e.origin, 64, &function_f79abfa63da5d13a, &"sat_ob_story_missions_gemini/interact_door");
  interact setusableenabled(1);
  interact setusepriority(0);
  interact sethintdisplayrange(384);
  interact setusefov(120);
  interact sethintdisplayfov(120);
  interact setCursorHint("HINT_BUTTON");
  interact setuseholdduration("duration_medium");
  interact setuserange(64);
  interact.var_cfb168905b4e59ca = 64;
}

function private function_f79abfa63da5d13a(player) {
  level.var_855d7f7cba4d73e3 = player;
  waitframe();
  utility::flag_set("flag_tunnels_pit_complete");
  self delete();
}

function function_d17e65506d4163c9() {}

function private function_ed6e40bd47b81064(player) {
  player endon(#"disconnect");
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  player childthread namespace_3e6626bdf8d0fbba::function_57180a47f178d6d6("trig_tunnels_mine_gate_03_begin", "flag_trig_tunnels_mine_gate_03_begin");
  player childthread namespace_3e6626bdf8d0fbba::function_57180a47f178d6d6("trig_tunnels_mine_gate_03_progress_04", "flag_trig_tunnels_mine_gate_03_progress_04");

  foreach(obj_id in activity_instance.var_b8a81212f5cac515) {
    objective_removeclientfrommask(obj_id, player);
  }

  if(!player.var_b562cf166ddfb76b) {
    player.var_b562cf166ddfb76b = spawnStruct();
  }

  activity_instance namespace_b451b5202140ccde::function_dac15947c2d451e9([player]);
  waitframe();
  activity_instance namespace_b451b5202140ccde::function_d3aa02fc5d62637d("OB_GEMINI_TUNNELS_MINE_ESCAPE", [player]);
  player.var_b562cf166ddfb76b.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_tunnels_mine_06", player, 16, undefined, undefined, "active");
  player utility::ent_flag_wait("flag_trig_tunnels_mine_gate_03_begin");
  ob_story_mission_utils::function_356faab252b1720a(player.var_b562cf166ddfb76b.obj_id);
  waitframe();
  player.var_b562cf166ddfb76b.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_tunnels_mine_07", player, 16, undefined, undefined, "active");
  player utility::ent_flag_wait("flag_trig_tunnels_mine_gate_03_progress_04");
  ob_story_mission_utils::function_356faab252b1720a(player.var_b562cf166ddfb76b.obj_id);
  waitframe();
  e_tunnels_mine_gate_03 = namespace_3e6626bdf8d0fbba::get_scriptable("e_tunnels_mine_gate_03");

  foreach(interact in e_tunnels_mine_gate_03.var_f822137f607a10a0) {
    activity_instance childthread function_ba405f841f07954f(interact, player);
  }

  level utility::flag_wait("flag_tunnels_mine_gate_03_unstick");
  player.var_b562cf166ddfb76b.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_tunnels_mine_08", player, 16, undefined, undefined, "active");
  player utility::ent_flag_wait("flag_ent_tunnels_mine_gate_03_complete");
  ob_story_mission_utils::function_356faab252b1720a(player.var_b562cf166ddfb76b.obj_id);
  waitframe();
  activity_instance namespace_b451b5202140ccde::function_dac15947c2d451e9([player]);
  waitframe();
  activity_instance namespace_b451b5202140ccde::function_d3aa02fc5d62637d("OB_GEMINI_TUNNELS_MINE_CONFRONTATION", [player]);
  player.var_b562cf166ddfb76b.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_tunnels_mine_obj_interrogation", player, 16, "targetname", "sat_ob_objectivemarker_storymissionmain");
  level utility::flag_wait("flag_tunnels_pit_complete");
  ob_story_mission_utils::function_df17069800bcd43();
  ob_story_mission_utils::function_356faab252b1720a(player.var_b562cf166ddfb76b.obj_id);
}

function private function_ba405f841f07954f(interact, player) {
  activity_instance = self;

  if(!isDefined(interact)) {
    return;
  }

  if(interact getscriptablepartstate("base") != "console_on") {
    obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a(interact.origin, player, 68, undefined, "sat_ob_objectivemarker_storymissionmain");
    player childthread function_7189ee581228d9f2(obj_id);
    interact waittill(#"hash_93d4ae4acdfc3ef5");
    ob_story_mission_utils::function_356faab252b1720a(obj_id);
  }
}

function private function_7189ee581228d9f2(obj_id) {
  player = self;
  player waittill(#"death_or_disconnect");

  if(!objidpoolmanager::function_fb05d646a96ed99e(obj_id)) {
    objidpoolmanager::returnobjectiveid(obj_id);
  }
}

function private function_9dbcf5b93b30b52a(params) {
  player = self;

  if(level.var_3ce1f8d9700aaa07) {
    switch (level.var_3ce1f8d9700aaa07) {
      case #"hash_999095664b8c7abc":
        player utility::ent_flag_set("flag_ent_tunnels_mine_gate_03_complete");
      case #"hash_999096664b8c7c4f":
        player utility::ent_flag_set("flag_trig_tunnels_mine_gate_03_progress_04");
      case #"hash_998da7664b8a587b":
      case #"hash_999091664b8c7470":
      case #"hash_999093664b8c7796":
      case #"hash_999094664b8c7929":
        player utility::ent_flag_set("flag_trig_tunnels_mine_gate_03_begin");
      default:
        break;
    }
  }
}

function private function_7d3411eb18c9fb08() {
  level endon(#"game_ended");
  trig = getEnt("trig_tunnels_pit_oob", #targetname);

  if(!isDefined(trig)) {
    return;
  }

  outofbounds::function_ea64b5c2bd16e0f5(trig);
  level utility::flag_wait("flag_tunnels_pit_complete");
  outofbounds::function_73faa310ef29036a(trig);
  waitframe();
  trig delete();
}

function function_1e1ed293334e7f78() {}

function function_9f0709b1c1444716(struct_targetname) {
  level endon(#"game_ended", #"flag_tunnels_pit_complete");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  var_c83e094645149e62 = utility::getStruct(struct_targetname, "targetname");

  if(!isDefined(var_c83e094645149e62)) {
    return;
  }

  requestid = activity_instance namespace_76de21d55cf80789::function_306a1676777f93e2("enc_vol_pit_zombie_player_flood");

  if(!isDefined(requestid)) {
    return;
  }

  var_c83e094645149e62.requestid = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2("enc_vol_pit_zombie_player_flood", 0, 1, 1, 1);
  namespace_76de21d55cf80789::function_52d1342183200a8f(var_c83e094645149e62.requestid, &namespace_b109f7cb70e0649d::function_abca723e2719e60);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(var_c83e094645149e62.requestid, &function_1e8a0fce4e081433, var_c83e094645149e62);
  namespace_76de21d55cf80789::function_d33de057e760c97b(var_c83e094645149e62.requestid, &function_9360998f308ed1f5, var_c83e094645149e62);
  namespace_76de21d55cf80789::function_48582991402cac50(var_c83e094645149e62.requestid, 1);
  var_c83e094645149e62.a_players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(var_c83e094645149e62.a_players.size < 3 || level.is_squad_size_small) {
    var_8980ae42c62b7a7 = 3;
  } else {
    var_8980ae42c62b7a7 = 5;
  }

  function_bbd192652d1a9e18(var_c83e094645149e62.requestid, var_8980ae42c62b7a7);
  function_a748fd0f51127844(var_c83e094645149e62.requestid, 3);
  waitframe();
  activity_instance thread namespace_3e6626bdf8d0fbba::function_a8d4d78033f6456d(var_c83e094645149e62.requestid, var_c83e094645149e62.origin, "flag_trig_tunnels_mine_gate_02_complete");
  level utility::flag_wait("flag_trig_tunnels_mine_gate_03_complete");

  if(isDefined(var_c83e094645149e62.requestid)) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(var_c83e094645149e62.requestid, 0, 1);
  }
}

function function_1e8a0fce4e081433(requestid, userdata) {
  if(level utility::flag("flag_trig_tunnels_mine_gate_03_progress_01")) {
    return false;
  }

  return true;
}

function function_9360998f308ed1f5(requestid, userdata) {
  if(level utility::flag("flag_trig_tunnels_mine_gate_03_progress_01")) {
    iprintlnbold("<dev string:xa8>");

    return true;
  }

  return false;
}

function function_c866812d3b464808() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  trig = getEnt("trig_tunnels_mine_final_hallway", #targetname);
  createnavbadplacebyent(trig, "team_two_hundred", "team_hundred_ninety");
}