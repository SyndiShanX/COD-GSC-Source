/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_603e083c6e59c6a.gsc
*********************************************/

#using script_148f412c569f3293;
#using script_14d76aa023628152;
#using scripts\mp\overlord.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_3edd59d0d3fc3262;
#using script_48f5e14d6e16ff6;
#using scripts\mp\ob\systems\ob_activity_manager.gsc;
#using script_5fc1b76d5342bc8c;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\class;
#using scripts\mp\coop;
#using scripts\mp\gametypes\ob;

#namespace namespace_7a7a4cdf83944312;

function private autoexec __init__system__() {
  system::register(#"hash_fcaa8a8a2a808f54", undefined, &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  var_bee88dc45b24de19 = ob::function_8e85a31e9afefe86();

  if(!var_bee88dc45b24de19.var_49178f6e5c220274) {
    return;
  }

  activity_common::registeractivitytype("REV_OB_AQUARIUS_DRONE", &activity_type_init);
  level callback::add(#"hash_cc06eb1d45f33a0c", &function_a14472827f675095);
  classtableentry = getscriptbundle(hashcat(%"classtableentry:", "classtableentry_sat_ob_aqua_default"));
  level.var_a90977ed16d411e4 = {
    #var_580e4aea7c7b515e: "starting_loadout", #var_2ca80bcc5333a5a4: class::function_79947c7814a64d0e(classtableentry)
  };
  level thread function_5a69483deb65050e();
}

function function_5a69483deb65050e() {
  level endon(#"game_ended");
  utility::flag_wait("aqua_activity_cs_completed");

  if(level.var_922df4c2e9a7cb99) {
    return;
  }

  var_b05eb757e15ed0e8 = ["respawn_points_gas_station", "respawn_points_pre_colosseum", "respawn_points_colosseum", "respawn_points_pre_descend", "respawn_points_post_descend", "respawn_points_post_smoke", "respawn_points_bar", "respawn_points_pre_boxing", "respawn_points_post_tablet", "respawn_points_pre_wave_defend", "respawn_points_pre_wave_defend_closer", "respawn_points_outro"];
  level.var_922df4c2e9a7cb99 = [];

  foreach(t in var_b05eb757e15ed0e8) {
    level.var_922df4c2e9a7cb99[t] = utility::getStructArray(t, "targetname");
  }
}

function function_eff49af9973cb6e3(var_8fe65b23a5b0f090, flag, respawn_target, endonstr) {
  level endon(#"game_ended");

  if(endonstr) {
    level endon(endonstr);
  }

  utility::flag_wait(flag);
  var_64bb57aa2d6e8b35 = function_8aa672a8312c4734(var_8fe65b23a5b0f090);
  var_64bb57aa2d6e8b35 namespace_299913de46d0a77::function_fdb4e3d9c458f254(function_2e4c5c12fbdf9e09(respawn_target));
}

function function_2e4c5c12fbdf9e09(targetname) {
  prefix = "respawn_points_";
  return level.var_922df4c2e9a7cb99[prefix + targetname];
}

function function_8aa672a8312c4734(var_8fe65b23a5b0f090) {
  return teams::getsquaddata(var_8fe65b23a5b0f090.team, var_8fe65b23a5b0f090.sessionsquadid);
}

function function_a14472827f675095(params) {
  self notify(#"hash_cb834f2b04569d48");
  self endon(#"hash_cb834f2b04569d48");
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::flag_wait("scriptables_ready");
  namespace_299913de46d0a77::function_6cbd020a22fe877b(self, #"aqua_complete");
  utility::flag_set("cleanup_prop_only_merc_camps");
  squad_leader = squad_utility::getsquadleader(self.team, self.sessionsquadid) ?? self;
  thread function_3f8c1ad4f6f4c06c();
  ob_story_mission_utils::function_b3e9457491e7af72(%"hash_651efd01cc65d33b", [self]);
  struct = utility::getStruct("aqua_sam_site_interact_struct", "targetname");

  if(!isDefined(level.var_29d7b629e0765ef9)) {
    level.var_29d7b629e0765ef9 = level ob_story_mission_utils::function_b9cb179f9577f32a(struct.origin, 51, [self], "sat_ob_objectivemarker_storymissionmain");
    logstring("[AquaDrone] Adding objective marker for player: " + level.var_29d7b629e0765ef9 + " :SID " + self.sessionsquadid);
    level.var_5267efc2b57ea609 namespace_d7fa4530141146a5::function_e27cc6376feeb35c(level.var_29d7b629e0765ef9, 0, 1);
    level ob_story_mission_utils::function_b4f8ffb53f1b8f04(level.var_29d7b629e0765ef9, [self]);
  } else {
    level ob_story_mission_utils::function_b4f8ffb53f1b8f04(level.var_29d7b629e0765ef9, [self]);
    logstring("[AquaDrone] Showing objective marker for player: " + level.var_29d7b629e0765ef9 + " :SID " + self.sessionsquadid);
  }

  foreach(var_8a52f1ad442f7d5c in level.var_119fe64f857f4bc7) {
    namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(var_8a52f1ad442f7d5c, [self]);
  }

  activity_participation::function_bc67362dace4370c(level.var_5267efc2b57ea609, self, "PlayerJoinedInteract");
  thread function_4a88b972a328643d();
  var_64bb57aa2d6e8b35 = teams::getsquaddata(self.team, self.sessionsquadid);
  squad_leader = squad_utility::getsquadleader(self.team, self.sessionsquadid) ?? self;

  if(self == squad_leader) {
    logstring("Aqua Mission drone started for squad: " + squad_leader.sessionsquadid);
    squad = squad_leader squad_utility::getsquadmembers(squad_leader.team, 0);
    function_7554c3fb494c7fd3(squad_leader);
    thread function_79549a9e5ec21f0e(var_64bb57aa2d6e8b35);
    thread function_4b2121699ab4c14a(var_64bb57aa2d6e8b35);
    thread function_794a1a22b06cfd23(var_64bb57aa2d6e8b35, 60);
  }

  namespace_299913de46d0a77::function_679891aca49647ad(self, #"aqua_complete");
  squad_leader = squad_utility::getsquadleader(self.team, self.sessionsquadid) ?? self;

  if(self == squad_leader) {
    level ob_story_mission_utils::function_bf67716fb8dfd3d4(level.var_29d7b629e0765ef9, squad);
    logstring("[AquaDrone] Hide objective marker for all players in squad: " + level.var_29d7b629e0765ef9 + " :SID" + self.sessionsquadid);
  }
}

function private function_d626cc76cae468c1(player, loadout) {
  if(loadout && player.var_424d3c02b8e7ec3c != loadout.var_580e4aea7c7b515e) {
    player thread ob_story_mission_utils::function_96a2f57e9afcdff1(player, loadout.var_2ca80bcc5333a5a4, 2, "primary", 1);
    player.var_424d3c02b8e7ec3c = loadout.var_580e4aea7c7b515e;
    player armor::setarmorhealth(player.maxarmorhealth);
    platecount = player armor::function_22290101992e4874();
    platemax = 2;
    var_1fd4f9927be13502 = platemax - platecount;
    player armor::function_164c824617d7e8d7(var_1fd4f9927be13502);
  }
}

function function_3f8c1ad4f6f4c06c() {
  self notify(#"hash_5a80b5ad1ef11fd3");
  self endon(#"hash_5a80b5ad1ef11fd3");
  level endon(#"game_ended");
  self endon(#"disconnect");
  player = self;
  namespace_299913de46d0a77::function_6cbd020a22fe877b(player, #"aqua_complete");
  loadout = level.var_a90977ed16d411e4;

  if(!isDefined(player)) {
    player thread ob_story_mission_utils::function_96a2f57e9afcdff1(player, loadout.var_2ca80bcc5333a5a4, 2, "primary", 1);
    player.var_424d3c02b8e7ec3c = loadout.var_580e4aea7c7b515e;
    assertmsg("<dev string:x24>");
    return;
  }

  function_d626cc76cae468c1(player, level.var_a90977ed16d411e4);
}

function function_4a88b972a328643d() {
  self waittill(#"hash_1b6b9613636daa6a");

  if(level.var_29d7b629e0765ef9) {
    level ob_story_mission_utils::function_f8ad706c61de1955(level.var_29d7b629e0765ef9, [self]);
  }

  thread function_a14472827f675095({});
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_AQUARIUS_DRONE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_AQUARIUS_DRONE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_AQUARIUS_DRONE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("REV_OB_AQUARIUS_DRONE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_AQUARIUS_DRONE");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_AQUARIUS_DRONE");
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_91c91f4a631c481d = activityvariantdefinition;
  level.var_5267efc2b57ea609 = activity_instance;
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  struct = utility::getStruct("aqua_sam_site_interact_struct", "targetname");

  if(!isDefined(level.var_5267efc2b57ea609.var_2129f863d77fb48b)) {
    logstring("[AquaDrone] level.aqua_drone_activity.keyboard NOT DEFINED - Aqua Drone");
    level.var_5267efc2b57ea609.var_2129f863d77fb48b = spawnscriptable("sat_ob_aquarius_sam_site_keyboard", struct.origin, struct.angles);
    level.var_5267efc2b57ea609.var_2129f863d77fb48b setscriptablepartstate("model", "visible");
    level.var_5267efc2b57ea609.var_2129f863d77fb48b setscriptablepartstate("sam_launch_interact", "usable");
    level.var_5267efc2b57ea609.var_2129f863d77fb48b setscriptablepartstate("sam_hack_interact", "unusable");
    interact = interaction::function_2558ae94964fd952(level.var_5267efc2b57ea609.var_2129f863d77fb48b, &function_7428f9f6d6a14d1);
    level.var_5267efc2b57ea609.var_2129f863d77fb48b function_7653c765b6c7b815();
    logstring("[AquaDrone] level.aqua_drone_activity.keyboard DEFINED - Aqua Drone");
  }

  level.var_8080e84c5877cce8 = level.var_e607236b193eb0c1.var_5992a4946aeeca5a[activity_instance.varianttag];
  thread function_1b10585c0a2c7dc6(activity_instance, activity_instance.varianttag);
}

function function_777cf72a8da2ec94(squad) {
  self endon(#"disconnect");

  if(!level.onlinegame) {
    structs = utility::getStructArray("aqua_swat_teleport_locs", "targetname");
    options = {
      #timeout: 90, #var_bc9975ee52154653: 10, #triggerradius: 400, #players: squad
    };
    level coop::function_dd1f5272db910886("sat_virgo_load", options);
  }

  namespace_b451b5202140ccde::setdifficulty(2, squad);
  namespace_b451b5202140ccde::completed(squad, %"hash_651efd01cc65d33b", 1);
}

function function_7554c3fb494c7fd3(squad_leader) {
  self endon(#"disconnect");
  squad = squad_leader squad_utility::getsquadmembers(squad_leader.team, 0);
  ob_story_mission_utils::function_b3e9457491e7af72(%"hash_651efd01cc65d33b", squad);

  foreach(member in level.var_5267efc2b57ea609.playerparticipants) {
    thread function_64f630d7d7610832(member);
  }
}

function function_64f630d7d7610832(member) {
  level endon(#"game_ended");
  level.var_5267efc2b57ea609 endon(#"activity_ended");
  level.var_5267efc2b57ea609 endon(#"instance_destroyed");
  member endon(#"disconnect");

  while(!level.var_5267efc2b57ea609.var_2129f863d77fb48b) {
    waitframe();
  }

  level.var_5267efc2b57ea609.var_2129f863d77fb48b enablescriptableplayeruse(member);
}

function function_794a1a22b06cfd23(var_64bb57aa2d6e8b35, timeout) {
  level endon(#"game_ended");

  if(level.var_5267efc2b57ea609) {
    level.var_5267efc2b57ea609 endon(#"activity_ended");
  }

  while(!isDefined(level.var_5267efc2b57ea609.var_2129f863d77fb48b)) {
    wait 1;
  }

  scriptable = level.var_5267efc2b57ea609.var_2129f863d77fb48b;
  scriptable endon(#"hash_2a20647b2e0f9f36");
  wait timeout;

  foreach(player in var_64bb57aa2d6e8b35.players) {
    scriptable disablescriptableplayeruse(player);
  }

  if(var_64bb57aa2d6e8b35.players[0]) {
    scriptable thread function_720b2869a86123c(var_64bb57aa2d6e8b35.players[0]);
  }
}

function function_7428f9f6d6a14d1(player) {
  scriptable = self;

  if(!isPlayer(player) || player.inlaststand || !isalive(player)) {
    return;
  }

  scriptable disablescriptableplayeruse(player);
  scriptable notify(#"hash_2a20647b2e0f9f36");
  scriptable function_720b2869a86123c(player);
}

function function_720b2869a86123c(player) {
  level endon(#"game_ended");
  scriptable = self;
  squad_leader = squad_utility::getsquadleader(player.team, player.sessionsquadid) ?? player;
  squad = squad_leader squad_utility::getsquadmembers(squad_leader.team, 0);

  foreach(member in squad) {
    scriptable disablescriptableplayeruse(member);
  }

  level notify(#"sam_used");
  squad_leader function_777cf72a8da2ec94(squad);
  namespace_299913de46d0a77::mark_complete(squad, #"aqua_complete");
  squad_leader function_8d8d94b558d65ca4();
}

function function_a3f792cb5a14beb2(struct) {
  player = self;
  squad = player squad_utility::getsquadmembers(player.team, 0);
  level.var_5267efc2b57ea609.var_7334c95b91b06391 = level.var_5267efc2b57ea609 ob_story_mission_utils::function_b9cb179f9577f32a(struct.origin, 16, squad, "sat_ob_objectivemarker_storymissionmain");
  level.var_5267efc2b57ea609 namespace_d7fa4530141146a5::function_e27cc6376feeb35c(level.var_5267efc2b57ea609.var_7334c95b91b06391, 0, 1);
}

function function_8d8d94b558d65ca4() {
  player = self;
  activity_instance = level.var_5267efc2b57ea609;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  squad = player squad_utility::getsquadmembers(player.team, 0);
  namespace_299913de46d0a77::mark_complete(squad, #"aqua_complete");
  namespace_299913de46d0a77::function_a9b2a1107e88fc7f(squad, "sat_wc_mission6and7", [#"aqua_complete", #"virgo_complete"]);
  squad_leader = squad_utility::getsquadleader(self.team, self.sessionsquadid) ?? self;
  level notify(#"hash_8ea2d5813fbf0735");

  if(level.var_8d34ad6648c16701) {
    activity_instance_common::endactivity(level.var_8d34ad6648c16701, 1);
  }

  if(level.var_96462728cc38d238) {
    activity_instance_common::endactivity(level.var_96462728cc38d238, 1);
  }

  if(activity_instance && activity_instance_common::getactivitystate(activity_instance) == "Active") {
    activity_instance_common::endactivity(activity_instance, 1);
  }

  playlistid = squad_leader function_ba1793aee415985f() ? getdvarint(@ "hash_76df613803e98831", 267) : getdvarint(@ "hash_503c51da7d948c71", 269);
  level namespace_b3838f71602cbab1::function_a67658b80a231508(squad_leader, playlistid, "sat_virgo_load");
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_1b10585c0a2c7dc6(activity, variant) {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance waittill(#"instance_destroyed");
  wait 1;

  if(isDefined(level.var_8080e84c5877cce8)) {
    logstring("[AquaDrone] - restarting Activty from level.aqua_drone_info");
    level namespace_f072bc6489450c19::function_d65108bd52726c7c(level.var_8080e84c5877cce8);
    return;
  }

  logstring("[AquaDrone] - FAILED to find level.aqua_drone_info");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  logstring("[AquaDrone] DESTROYING ACTIVITY ");

  if(level.var_5267efc2b57ea609.var_2129f863d77fb48b) {
    level.var_5267efc2b57ea609.var_2129f863d77fb48b freescriptable();
    level.var_5267efc2b57ea609.var_2129f863d77fb48b = undefined;
  }

  if(level.var_29d7b629e0765ef9) {
    level ob_story_mission_utils::function_356faab252b1720a(level.var_29d7b629e0765ef9);
    level.var_29d7b629e0765ef9 = undefined;
  }

  level.var_5267efc2b57ea609 namespace_d7fa4530141146a5::function_501e44ea1cb9219d(level.var_5267efc2b57ea609.var_7334c95b91b06391);
  logstring("[AquaDrone] Cleaning up Squad Struct for Activity ");
  activity_instance.var_5ac2b33a07d16f6a = [];
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  logstring("[AquaDrone] PLAYER JOINED ACTIVITY AQUARIUS DRONE");
}

function player_left_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  logstring("[AquaDrone] PLAYER LEFT ACTIVITY AQUARIUS DRONE");
  activity_instance = self;

  if(!activity_instance.playerparticipants.size) {
    activity_instance.var_5ac2b33a07d16f6a = [];

    if(activity_instance_common::getactivitystate(activity_instance) == "Active") {
      activity_instance_common::endactivity(activity_instance, 0);
    }
  }
}

function function_79549a9e5ec21f0e(var_64bb57aa2d6e8b35) {
  self notify(#"hash_e50767a21e600e15");
  self endon(#"hash_e50767a21e600e15");
  level endon(#"sam_used");
  nags = ["aqua_nag_sam_site_get_to_the_launcher_01", "aqua_nag_sam_site_get_to_the_launcher_02"];
  thread function_6d5b076c1876580a(nags, "sam_used", 45, 60, var_64bb57aa2d6e8b35, 30);
}

function function_4b2121699ab4c14a(var_64bb57aa2d6e8b35) {
  self notify(#"hash_de947b4041c89f00");
  self endon(#"hash_de947b4041c89f00");
  level endon(#"all_players_in_sam_area");
  level endon(#"sam_used");
  thread function_b0f9c2cd67fb7c51();
  nags = ["aqua_nag_sam_site_pls_do_not_leave_01"];
  thread function_6d5b076c1876580a(nags, "all_players_in_sam_area", 45, 60, var_64bb57aa2d6e8b35, 30);
}

function function_6d5b076c1876580a(nags, end_flag, var_8b04137784706899, var_afe81a7ad568d937, var_64bb57aa2d6e8b35, start_delay) {
  level endon(#"game_ended");

  if(isDefined(level.var_5267efc2b57ea609)) {
    level.var_5267efc2b57ea609 endon(#"activity_ended");
    level.var_5267efc2b57ea609 endon(#"instance_destroyed");
  }

  level endon(end_flag);

  if(utility::flag(end_flag)) {
    return;
  }

  if(isDefined(start_delay)) {
    wait start_delay;
  }

  while(nags.size > 0 && var_64bb57aa2d6e8b35.players.size > 0) {
    nag = utility::array_random(nags);
    level overlord::playevent(nag, var_64bb57aa2d6e8b35.players);
    arrayremove(nags, nag);

    if(nags.size > 0) {
      wait randomfloatrange(var_8b04137784706899, var_afe81a7ad568d937);
    }
  }
}

function function_28890aa04eb7564() {
  return level.var_5267efc2b57ea609;
}

function function_824f1759ae19838a() {
  activity = function_28890aa04eb7564();
  var_75d3eeb9e68d8545 = activity.var_5ac2b33a07d16f6a;
  var_f68d1141ea1c4af2 = [];

  foreach(var_cd7e11dc688992d4 in var_75d3eeb9e68d8545) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
    var_f68d1141ea1c4af2[var_f68d1141ea1c4af2.size] = var_64bb57aa2d6e8b35;
  }

  return var_f68d1141ea1c4af2;
}

function function_e16b62019aa8c4f(var_8fe65b23a5b0f090) {
  players = [];

  if(!var_8fe65b23a5b0f090) {
    var_9b43c3d8c96cb2f5 = function_824f1759ae19838a();

    foreach(squad in var_9b43c3d8c96cb2f5) {
      if(squad.players.size > 0) {
        players = arraycombineunique(players, squad.players);
      }
    }

    return players;
  }

  if(var_8fe65b23a5b0f090.players && var_8fe65b23a5b0f090.players.size > 0) {
    return var_8fe65b23a5b0f090.players;
  }

  if(players.size == 0) {
    return level.players;
  }
}

function function_b0f9c2cd67fb7c51() {
  level endon(#"all_players_in_sam_area");
  level endon(#"game_ended");

  if(isDefined(level.var_5267efc2b57ea609)) {
    level.var_5267efc2b57ea609 endon(#"activity_ended");
    level.var_5267efc2b57ea609 endon(#"instance_destroyed");
  }

  var_c07f6f35a101fad7 = utility::getStruct("trigger_sam_site_bounds", "targetname");
  var_c9dbc79084727092 = function_e16b62019aa8c4f();
  var_7817157db1fcf1a7 = [];

  while(true) {
    wait 0.5;

    foreach(player in var_c9dbc79084727092) {
      if(player istouching(var_c07f6f35a101fad7)) {
        if(!arraycontains(var_7817157db1fcf1a7, player)) {
          var_7817157db1fcf1a7[var_7817157db1fcf1a7.size] = player;
        }

        continue;
      }

      if(arraycontains(var_7817157db1fcf1a7, player)) {
        var_7817157db1fcf1a7 = arrayremove(var_7817157db1fcf1a7, player);
      }
    }

    if(var_7817157db1fcf1a7.size == var_c9dbc79084727092.size) {
      level notify(#"all_players_in_sam_area");
    }
  }
}