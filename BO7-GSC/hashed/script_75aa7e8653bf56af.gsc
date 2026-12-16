/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_75aa7e8653bf56af.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_assassination_quest.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_35a8d143bccc9f3c;
#using script_3953cae29477fdd4;
#using script_49e4a4c208f44b76;
#using script_53d999e26576a580;
#using script_697d67b9858ce66a;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace namespace_29abdeae97a407b9;

function private autoexec __init__system__() {
  system::register(#"hash_57fc662519455c7a", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BONGO_TARGET_UPLINK", &function_3b4f68775e7ac13b);
}

function init() {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  deflist = namespace_9085ae059032a84f::function_326a5e04c9b438f5("BONGO_TARGET_UPLINK");

  if(deflist.size == 0) {
    return;
  }

  foreach(variant, def in deflist) {
    activity_instance_common::function_9b387cb1af0d5b4b(variant);
  }
}

function private function_3b4f68775e7ac13b() {
  activity_common::function_944074f3079c1d4e("BONGO_TARGET_UPLINK", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BONGO_TARGET_UPLINK", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BONGO_TARGET_UPLINK", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BONGO_TARGET_UPLINK", 3, &function_d4acef179eb9f9b2);
  activity_common::function_944074f3079c1d4e("BONGO_TARGET_UPLINK", 4, &get_center);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_7ca3418d65e9c029, "BONGO_TARGET_UPLINK");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left, "BONGO_TARGET_UPLINK");

  if(!isDefined(level.var_1aff81a7080bac1b)) {
    level.var_1aff81a7080bac1b = [];
  }

  level.var_1aff81a7080bac1b["saw_bongo_target_uplink_station_marker"] = % "ping_location_go";
  function_917ecb108bc83c14();
}

function function_917ecb108bc83c14() {
  if(game_utility::getmapname() == "mp_saw_mechanics") {
    namespace_6930020effb28dd6::main();
    return;
  }

  namespace_898d3feafabbc326::main();
}

function private activity_setup() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  var_2886a12087a3a649 = getscriptbundle(hashcat(%"activitydefinition:", self.var_332f929de1894b2b.var_a9c71198d6beb807));
  self.var_254d4c01c9580d1d = namespace_9085ae059032a84f::function_9129cd8075c85c09(var_2886a12087a3a649);
  function_bc041d7a3efbfe87(self.varianttag, self.var_332f929de1894b2b);

  if(!isDefined(level.activities.definitions["target_hunt"])) {
    namespace_9085ae059032a84f::function_74af1ab4059e3c06(self.var_332f929de1894b2b.var_a9c71198d6beb807, "target_hunt");
    activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_11824894ae32c75, self.var_254d4c01c9580d1d.activitytype);
    activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_5bc161b7cc2326e5, self.var_254d4c01c9580d1d.activitytype);
  }

  var_c20a81df94ab2169 = function_5c72c4b4d94e84fe();
  assert(isDefined(var_c20a81df94ab2169), "<dev string:x24>" + self.varianttag);
  var_64597e836296c35e = var_c20a81df94ab2169.origin;
  var_4a5cb57be11c52f4 = var_c20a81df94ab2169.angles;
  self.station = spawnscriptable(self.var_332f929de1894b2b.stationscriptable, var_64597e836296c35e, var_4a5cb57be11c52f4);
  self.station.activity = self;
  self.station = interaction::function_2558ae94964fd952(self.station, &function_fba53eefcfd98d22, undefined, undefined, &function_7ed06df76dbb6129, 1);
  self.station.objective = spawnscriptable(%"saw_bongo_target_uplink_station_marker", self.station.origin);
  utility::callsharedfunc(#"bongo", #"hash_ccf830b44797af61", self.station.objective);
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(2, self);
  activity_instance_common::function_46135a69bddfec2c(self);
}

function private function_bc041d7a3efbfe87(variantname, data) {
  assert(isDefined(game["<dev string:xb0>"]));

  if(!isDefined(game["dialog"]["Target_uplink_" + variantname + "_join"])) {
    game["dialog"]["Target_uplink_" + variantname + "_join"] = data.var_4310ead0bb84e72b;
  }
}

function private activity_begin() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  thread function_bf25114f45578efa();

  self.station function_488c9c4e5ddfc70d();
  thread function_9cc8395142f8593b();
  function_92a3475230d6ac61(self.station);
}

function private activity_ended(activity_succeeded) {
  self endon(#"instance_destroyed");
  self.station function_6e14a4914b4fd4f2();
  function_d5462e55921cf4da(self.station);
}

function private function_d4acef179eb9f9b2() {
  self.station function_6e14a4914b4fd4f2();
}

function private function_7ca3418d65e9c029(info) {
  if(!isDefined(self.var_7b2ac829756f4854)) {
    self.var_7b2ac829756f4854 = [];
  }

  foreach(player in info.playerlist) {
    if(!arraycontains(self.var_7b2ac829756f4854, player)) {
      self.var_7b2ac829756f4854[self.var_7b2ac829756f4854.size] = player;
      level thread br_public::brleaderdialogplayer("Target_uplink_" + self.varianttag + "_join", player, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_90d2488226a1079f);
    }

    br_analytics::function_63a0465c6e14c930(self, player);
  }
}

function private player_left(var_8fb6571535ac1544) {
  foreach(player in var_8fb6571535ac1544.playerlist) {
    br_analytics::function_d9845418c8b51cff(self, player);
  }
}

function private function_11824894ae32c75(var_8fb6571535ac1544) {
  if(self.varianttag != "target_hunt") {
    return;
  }

  foreach(player in var_8fb6571535ac1544.playerlist) {
    br_analytics::function_63a0465c6e14c930(self, player);
  }
}

function private function_5bc161b7cc2326e5(var_8fb6571535ac1544) {
  if(self.varianttag != "target_hunt") {
    return;
  }

  foreach(player in var_8fb6571535ac1544.playerlist) {
    br_analytics::function_d9845418c8b51cff(self, player);
  }
}

function private get_center() {
  return self.station.origin;
}

function private function_9cc8395142f8593b() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  scriptable = self.station;
  self.locked = 1;
  self.lockedtime = gettime() + self.var_332f929de1894b2b.var_9d45c6dc753429f2 * 1000;
  scriptable function_3b667dc1e804687f();
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(0, self);
  wait self.var_332f929de1894b2b.var_9d45c6dc753429f2;
  self.locked = undefined;
  scriptable function_488c9c4e5ddfc70d();
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(2, self);
  self.var_befbc96b0835bd10 = 1;
}

function private function_7ed06df76dbb6129(scriptable, player) {
  if(activity_participation::function_7d9e88b09010d55a(player, "target_hunt")) {
    return {
      #string: &"br_gametype_bongo/activity_target_uplink_active_target_hint", #type: "HINT_NOBUTTON"};
  }

  if(activity_instance_common::getactivitystate(scriptable.activity) != "Active") {
    return {
      #string: &"br_gametype_bongo/activity_target_uplink_shutdown_hint", #type: "HINT_NOBUTTON"};
  }

  if(scriptable.activity.locked) {
    time = int(max((scriptable.activity.lockedtime - gettime()) * 0.001, 0));
    return {
      #params: [time], #string: &"br_gametype_bongo/activity_target_uplink_lockout_hint", #type: "HINT_NOBUTTON"};
  }

  if(scriptable.activity.oncooldown) {
    time = int(max((scriptable.activity.cooldowntime - gettime()) * 0.001, 0));
    return {
      #params: [time], #string: &"br_gametype_bongo/activity_target_uplink_cooldown_hint", #type: "HINT_NOBUTTON"};
  }

  return {
    #string: &"br_gametype_bongo/activity_target_uplink_initiate_hint", #type: "HINT_BUTTON"};
}

function private function_fba53eefcfd98d22(player) {
  activity = self.activity;

  if(isbot(player) && isDefined(player._blackboard)) {
    function_a7d555c3edc7b2de(player._blackboard.var_822275a0041773f2, player);
  }

  if(!activity.var_dbfed00449f1647e && (activity.locked || activity.oncooldown || activity_participation::function_7d9e88b09010d55a(player, "target_hunt"))) {
    player playlocalsound("uin_target_uplink_station_deny");
    return;
  }

  targetteam = br_assassination_quest::determinetargetteam(player, 0, undefined, activity.var_254d4c01c9580d1d);

  if(!isDefined(targetteam)) {
    player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](&"hash_32d6b8ace2fa7328");
    player playlocalsound("uin_target_uplink_station_deny");
    return;
  }

  activity = self.activity;
  thread function_6366aaaecb84f0bf(player, targetteam);
}

function private function_6366aaaecb84f0bf(player, targetteam) {
  player endon(#"disconnect");
  player giveweapon("earpiece_press_sat_ob");
  var_367c3a7cb3c7ef30 = 1;
  var_fab006cdb4f6e516 = namespace_31d08dfe4cd950ba::function_c7b5806740384a61("earpiece_press_sat_ob", player, var_367c3a7cb3c7ef30, self, 1, 1, 0, -1, "ClinkInteractions");
  player canceloffhands();

  if(self.activity && var_fab006cdb4f6e516) {
    self.activity function_79a1fbd8b897d5e5(player, targetteam);
  }
}

function private function_79a1fbd8b897d5e5(var_74d1faa5967adeab, targetteam) {
  activity = self;
  scriptable = activity.station;
  var_2d198e935b447c16 = activity_instance_common::function_9b387cb1af0d5b4b("target_hunt");
  var_2d198e935b447c16.scriptable = scriptable;
  var_2d198e935b447c16.var_bb1d8da7823929c3 = activity;
  activity.var_2d198e935b447c16 = var_2d198e935b447c16;
  var_2d198e935b447c16 namespace_2acee5c054dc328c::function_6a015dc94c111927(var_74d1faa5967adeab.team, targetteam, &function_6afbc08f275b0129, self);
  function_a1a6fd2919b33a88();
}

function private function_a1a6fd2919b33a88() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  scriptable = self.station;
  self.oncooldown = 1;
  self.cooldowntime = gettime() + self.var_332f929de1894b2b.cooldowntime * 1000;
  self.var_befbc96b0835bd10 = 0;
  scriptable function_3b667dc1e804687f();
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(0, self);
  wait self.var_332f929de1894b2b.cooldowntime;
  self.oncooldown = undefined;
  self.var_befbc96b0835bd10 = 1;
  scriptable function_488c9c4e5ddfc70d();
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(2, self);
}

function function_6afbc08f275b0129(contract, success, endstate) {
  if(success) {
    origin = activity_instance_common::function_776ee11e7acc64a5(self);
    level thread br_contract_manager::utilflare_shootflare(origin, "elimination_flare", 1);
    namespace_5c4d20478f7c27fb::function_381d1d8f56715c32(contract.team, "activitiesCompleted");
    return;
  }

  if(isDefined(self.var_2d198e935b447c16.targetteam)) {
    playerlist = teams::getteamdata(self.var_2d198e935b447c16.targetteam, "players");

    foreach(player in playerlist) {
      callbackparams = spawnStruct();
      callbackparams.player = player;
      callbackparams.exp = self.var_332f929de1894b2b.var_aeb815db66940b9;
      callbackparams.var_6ed30aec353fd4dc = #"hash_d4daf1ead917818e";
      utility::callsharedfunc(#"gametype", #"hash_4d30403ee025b771", callbackparams);
    }
  }
}

function private function_488c9c4e5ddfc70d() {
  self setscriptablepartstate("target_uplink_station", "usable");
  self.objective setscriptablepartstate("objective", "show");
}

function private function_3b667dc1e804687f() {
  self.objective setscriptablepartstate("objective", "locked");
}

function private function_bcdecb719aebec4f() {
  self setscriptablepartstate("target_uplink_station", "unusable");
  self.objective setscriptablepartstate("objective", "hide");
}

function private function_6e14a4914b4fd4f2() {
  function_bcdecb719aebec4f();
  self.objective freescriptable();
}

function function_5c72c4b4d94e84fe() {
  linked_structs = activity_instance_common::function_c78d8509d1f980d4(self);
  return function_389a4f515c2668d4(linked_structs, #targetname, self.varianttag);
}

function private function_bf25114f45578efa() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  origin = self.station.origin;

  while(true) {
    waitframe();
    print3d(origin + (0, 0, 100), "<dev string:xb7>", (0.5, 0.5, 1), 1, 1);
  }
}

# /