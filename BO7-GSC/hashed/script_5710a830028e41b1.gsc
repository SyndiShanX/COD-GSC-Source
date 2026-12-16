/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5710a830028e41b1.gsc
**********************************************/

#using script_1486905dfd57223f;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2357d2da662f08a9;
#using scripts\mp\interaction.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using script_49e4a4c208f44b76;
#using script_53d999e26576a580;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using script_5eb02441641c005e;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_de49dbe8d43aca93;

function private autoexec __init__system__() {
  system::register(#"hash_2d4131ec1fe4c614", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BONGO_RELAY_ANTENNA", &function_b3a4981586e941b5);
}

function private function_b3a4981586e941b5() {
  activity_common::function_944074f3079c1d4e("BONGO_RELAY_ANTENNA", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BONGO_RELAY_ANTENNA", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BONGO_RELAY_ANTENNA", 3, &function_d4acef179eb9f9b2);
  activity_common::function_944074f3079c1d4e("BONGO_RELAY_ANTENNA", 4, &get_center);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_7ca3418d65e9c029, "BONGO_RELAY_ANTENNA");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left, "BONGO_RELAY_ANTENNA");

  if(!isDefined(level.var_1aff81a7080bac1b)) {
    level.var_1aff81a7080bac1b = [];
  }

  level.var_1aff81a7080bac1b["saw_bongo_scriptable_relay_antenna_objective_marker"] = % "ping_location_go";
  function_917ecb108bc83c14();
}

function function_917ecb108bc83c14() {
  switch (game_utility::getmapname()) {
    case #"hash_9557c6d7c58bd42":
      namespace_6431b216db4bf152::main();
      break;
    case #"hash_14bcaf472a3106a4":
      namespace_a209d80deff3fa93::main();
      break;
  }
}

function private activity_setup() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  function_bc041d7a3efbfe87(self.varianttag, self.var_332f929de1894b2b);

  if(!isDefined(level.activities.definitions["relay_antenna_capture_point"])) {
    namespace_9085ae059032a84f::function_74af1ab4059e3c06(self.var_332f929de1894b2b.var_819b3f38f3cc43bf, "relay_antenna_capture_point");
  }

  var_b1ff83e815b51807 = getscriptablearray(self.varianttag, "targetname");

  if(var_b1ff83e815b51807.size == 0) {
    origin = activity_instance_common::function_776ee11e7acc64a5(self);
    var_929f7262c64faf18 = utility::drop_to_ground(origin);
    self.var_bc006453d24e4625 = spawnscriptable(self.var_332f929de1894b2b.antennascriptable, var_929f7262c64faf18);
  } else {
    self.var_bc006453d24e4625 = var_b1ff83e815b51807[0];
  }

  self.var_bc006453d24e4625.activity = self;
  interaction::function_2558ae94964fd952(self.var_bc006453d24e4625, &function_287219b54b123249, undefined, undefined, &function_d03fde223eb1af00, 1);
  var_5ec89c5ec9abb9f9 = activity_instance_common::function_c78d8509d1f980d4(self, 0, self.varianttag);

  if(var_5ec89c5ec9abb9f9.size == 0) {
    var_f76d2ca9fc0af37a = anglesToForward(self.var_bc006453d24e4625.angles);
    var_d45f691ec69fde08 = self.var_bc006453d24e4625.origin + var_f76d2ca9fc0af37a * -100;
    self.var_d45f691ec69fde08 = utility::drop_to_ground(var_d45f691ec69fde08);
  } else {
    self.var_d45f691ec69fde08 = var_5ec89c5ec9abb9f9[0].origin;
  }

  self.objectivemarker = spawnscriptable(self.var_332f929de1894b2b.objectivescriptable, self.var_bc006453d24e4625.origin);
  utility::callsharedfunc(#"bongo", #"hash_ccf830b44797af61", self.objectivemarker);
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(2, self);
  activity_instance_common::function_46135a69bddfec2c(self);
}

function private function_bc041d7a3efbfe87(variantname, data) {
  assert(isDefined(game["<dev string:x24>"]));

  if(!isDefined(game["dialog"]["relay_antenna_" + variantname + "_success"])) {
    game["dialog"]["relay_antenna_" + variantname + "_success"] = data.var_722663430868f18e;
  }
}

function private activity_begin() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(self.var_bc006453d24e4625) {
    self.var_bc006453d24e4625 function_dab68d96b9594657();
  }

  thread function_7a8d965c7dd98dcf();
}

function private function_d4acef179eb9f9b2() {
  if(self.var_7c6c19396c71d611) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self.var_7c6c19396c71d611);
  }

  if(self.var_bc006453d24e4625) {
    self.var_bc006453d24e4625 function_f51322e5509506b5();
  }

  if(self.objectivemarker) {
    self.objectivemarker freescriptable();
  }
}

function private get_center() {
  return self.var_bc006453d24e4625.origin;
}

function private function_bb2c926395246138() {
  activity = self;

  if(!activity.var_7c6c19396c71d611 || !activity.var_7c6c19396c71d611.player) {
    return;
  }

  var_74d1faa5967adeab = activity.var_7c6c19396c71d611.player;
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(3, activity);
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(1, activity, {
    #players: teams::getteamdata(var_74d1faa5967adeab.team, "players")
  });
}

function private function_7ca3418d65e9c029(var_8fb6571535ac1544) {
  foreach(player in var_8fb6571535ac1544.playerlist) {
    br_analytics::function_63a0465c6e14c930(self, player);
  }

  function_bb2c926395246138();
}

function private player_left(var_8fb6571535ac1544) {
  foreach(player in var_8fb6571535ac1544.playerlist) {
    br_analytics::function_d9845418c8b51cff(self, player);
  }

  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(1, self, {
    #players: var_8fb6571535ac1544.playerlist
  });
}

function private function_d03fde223eb1af00(usable, player) {
  if(activity_instance_common::getactivitystate(usable.activity) != "Active") {
    return {
      #string: &"br_gametype_bongo/activity_relay_antenna_interact_shutdown", #type: "HINT_NOBUTTON"};
  }

  if(usable.activity.oncooldown) {
    var_72ecf00749f1172e = int((usable.activity.var_c8565f9fe327ff15 - gettime()) / 1000);
    return {
      #params: [var_72ecf00749f1172e], #string: &"br_gametype_bongo/activity_relay_antenna_interact_cooldown", #type: "HINT_NOBUTTON"};
  }

  if(usable.activity.var_7c6c19396c71d611) {
    if(activity_participation::function_e7fc1202ac164928(usable.activity.var_7c6c19396c71d611, player) || activity_instance_common::getactivitystate(usable.activity.var_7c6c19396c71d611) != "Active") {
      return {
        #string: &"", #type: "HINT_NOBUTTON"};
    } else {
      return {
        #string: &"br_gametype_bongo/activity_relay_antenna_interact_in_progress", #type: "HINT_NOBUTTON"};
    }
  }

  return {
    #string: &"br_gametype_bongo/activity_relay_antenna_interact_available", #type: "HINT_BUTTON"};
}

function private function_287219b54b123249(player) {
  activity = self.activity;

  if(activity.var_7c6c19396c71d611 || activity.oncooldown || activity_instance_common::getactivitystate(activity) != "Active") {
    return;
  }

  thread function_6366aaaecb84f0bf(player, self.activity.var_332f929de1894b2b.usetime ?? 1, &function_2542f4bbf8e50f5e, {
    #activity: self.activity
  });
}

function private function_6366aaaecb84f0bf(player, duration, var_526dd43ba7802c1a, callbackparams) {
  player endon(#"disconnect");
  player giveweapon("earpiece_press_sat_ob");
  var_fab006cdb4f6e516 = namespace_31d08dfe4cd950ba::function_c7b5806740384a61("earpiece_press_sat_ob", player, duration, self, 1, 1, 0, -1, "ClinkInteractions");
  player canceloffhands();

  if(var_fab006cdb4f6e516) {
    player[[var_526dd43ba7802c1a]](callbackparams);
  }
}

function private function_2542f4bbf8e50f5e(params) {
  params.activity function_513ea3c63e1fc69d(self);
  teammembers = teams::getteamdata(self.team, "players");
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, params.activity, {
    #players: teammembers
  });
}

function private function_513ea3c63e1fc69d(var_74d1faa5967adeab) {
  activity = self;
  origin = activity_instance_common::function_776ee11e7acc64a5(activity);
  activity.var_7c6c19396c71d611 = activity_instance_common::function_9b387cb1af0d5b4b("relay_antenna_capture_point", origin, {
    #var_d5f28e79ca7a9bf7: self, #var_f05781a0c58e1aaf: "BONGO_RELAY_ANTENNA"});
  activity.var_7c6c19396c71d611.var_bb1d8da7823929c3 = activity;
  activity.var_7c6c19396c71d611.player = var_74d1faa5967adeab;
  activity_participation::function_bc67362dace4370c(activity.var_7c6c19396c71d611, var_74d1faa5967adeab);
  namespace_e55955ff7520be97::function_674cca638cafcae3(teams::getteamdata(var_74d1faa5967adeab.team, "players"), activity, "ui_activity_scriptable_index", activity.var_bc006453d24e4625.index, -1);
  activity function_bb2c926395246138();
  activity.var_bc006453d24e4625 setscriptablepartstate("vfx_circle", "circle_lrg");
  activity.var_7c6c19396c71d611 thread function_aed1b9ea48e77877(activity);
  activity.var_7c6c19396c71d611 thread function_c3e7786e72fb77aa(activity);
}

function private function_aed1b9ea48e77877(var_4ed72ad0618e9d7b) {
  var_819b3f38f3cc43bf = self;
  var_4ed72ad0618e9d7b endon(#"instance_destroyed");
  var_819b3f38f3cc43bf waittill(#"activity_succeeded");
  capturingteam = var_819b3f38f3cc43bf.player.team;
  var_4ed72ad0618e9d7b.owningteam = capturingteam;
  antennascriptable = var_4ed72ad0618e9d7b.var_bc006453d24e4625;

  if(antennascriptable) {
    antennascriptable function_4b67f16cfb850d95();
  }

  objectivescriptable = var_4ed72ad0618e9d7b.objectivemarker;

  if(objectivescriptable) {
    objectivescriptable setscriptablepartstate("objective", "uav_active");
  }

  level thread br_public::brleaderdialogteam("relay_antenna_" + var_4ed72ad0618e9d7b.varianttag + "_success", capturingteam, 1, 2, undefined, var_4ed72ad0618e9d7b.var_332f929de1894b2b.var_11f87a6ededa3182);
  var_4ed72ad0618e9d7b namespace_3192fb6d0258167::function_cb4750c84882dd07("capture", [var_819b3f38f3cc43bf.player]);
  var_4ed72ad0618e9d7b thread function_ec3c45e0fa95c4bf(capturingteam, var_819b3f38f3cc43bf.player);
  var_4ed72ad0618e9d7b thread spawn_redeploy_drone();
  namespace_5c4d20478f7c27fb::function_333e692c891758bb(var_819b3f38f3cc43bf.player, "activitiesCompleted");
  var_4ed72ad0618e9d7b.oncooldown = 1;
  var_4ed72ad0618e9d7b.var_c8565f9fe327ff15 = gettime() + var_4ed72ad0618e9d7b.var_332f929de1894b2b.cooldownduration * 1000;
  var_4ed72ad0618e9d7b.var_befbc96b0835bd10 = 2;
  var_4ed72ad0618e9d7b thread function_4ba9291055c0239();
  teammembers = teams::getteamdata(capturingteam, "players");
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(3, var_4ed72ad0618e9d7b, {
    #players: teammembers
  });
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(0, var_4ed72ad0618e9d7b);
  var_4ed72ad0618e9d7b.var_bc006453d24e4625 utility::delaythread(var_4ed72ad0618e9d7b.var_332f929de1894b2b.redeploydroneduration, &function_fa146c89db04f30e);
  var_4ed72ad0618e9d7b.objectivemarker utility::delaythread(var_4ed72ad0618e9d7b.var_332f929de1894b2b.redeploydroneduration, &function_ecb325cc7a61f37a);
  var_4ed72ad0618e9d7b utility::delaythread(var_4ed72ad0618e9d7b.var_332f929de1894b2b.cooldownduration, &function_4e94b56bd918a28);
  var_4ed72ad0618e9d7b thread function_6d7aa6d3df58edee();
}

function private function_4e94b56bd918a28() {
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(2, self);
  self.oncooldown = 0;

  if(self.var_bc006453d24e4625) {
    self.var_bc006453d24e4625 function_dab68d96b9594657();
  }

  if(self.objectivemarker) {
    self.objectivemarker setscriptablepartstate("objective", "capturable");
  }
}

function private function_c3e7786e72fb77aa(var_4ed72ad0618e9d7b) {
  var_819b3f38f3cc43bf = self;
  var_4ed72ad0618e9d7b endon(#"instance_destroyed");
  var_819b3f38f3cc43bf waittill(#"activity_failed");
  var_4ed72ad0618e9d7b namespace_3192fb6d0258167::function_cb4750c84882dd07("capture_failed", [var_819b3f38f3cc43bf.player]);
  var_4ed72ad0618e9d7b thread function_6d7aa6d3df58edee();
}

function private function_6d7aa6d3df58edee() {
  self.var_7c6c19396c71d611 = undefined;
  self.owningteam = undefined;
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, self);
  self.var_bc006453d24e4625 setscriptablepartstate("vfx_circle", "circle_lrg_end");
  wait 1;
  self.var_bc006453d24e4625 setscriptablepartstate("vfx_circle", "no_circle");
}

function private function_4ba9291055c0239() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  wait 10;
  self.var_befbc96b0835bd10 = 1;
}

function private function_ec3c45e0fa95c4bf(team, capturingplayer) {
  level endon(#"game_ended");
  self endon(#"instance_destroyed");
  origin = activity_instance_common::function_776ee11e7acc64a5(self);

  foreach(ping in self.var_332f929de1894b2b.uavpings) {
    squad = teams::function_72b89edf6b47c40a(capturingplayer);
    var_3db61d585f9e72d7 = getplayersinradius(origin, ping.radius, 20000, 0, squad.players);
    utility::delaythread(ping.delay, &function_7359f721a496db01, origin, team, ping.radius, ping.durationseconds * 1000);
    utility::delaythread(ping.delay, &function_4f19102fa6fbc4bc, var_3db61d585f9e72d7, ping.durationseconds);
  }
}

function private function_7359f721a496db01(origin, team, radius, durationms) {
  triggerportableradarpingteam(origin, team, radius, int(durationms));
}

function private function_4f19102fa6fbc4bc(var_3db61d585f9e72d7, durationseconds) {
  foreach(var_79e9c91f882090be in var_3db61d585f9e72d7) {
    if(!isDefined(var_79e9c91f882090be)) {
      continue;
    }

    var_79e9c91f882090be setclientomnvar("ui_br_under_uav", 1);
  }

  wait durationseconds;

  foreach(var_79e9c91f882090be in var_3db61d585f9e72d7) {
    if(!isDefined(var_79e9c91f882090be)) {
      continue;
    }

    var_79e9c91f882090be setclientomnvar("ui_br_under_uav", 0);
  }
}

function private spawn_redeploy_drone() {
  level endon(#"game_ended");
  self endon(#"instance_destroyed");

  if(!self.var_bc006453d24e4625) {
    return;
  }

  anchor = spawn("script_model", self.var_d45f691ec69fde08);
  anchor setModel(self.var_332f929de1894b2b.droneanchor);
  var_e8dd1215aee40ec6 = 0;
  cablelength = 2744;
  redeploy_drone_beacon::function_ebc9af355a671df(anchor, cablelength, var_e8dd1215aee40ec6, undefined, self.var_332f929de1894b2b.redeploydronescriptable);
  thread function_3f6f66923758d971(anchor);
}

function private function_3f6f66923758d971(anchor) {
  level endon(#"game_ended");
  self endon(#"instance_destroyed");
  wait self.var_332f929de1894b2b.redeploydroneduration;

  if(anchor) {
    anchor delete();
  }
}

function private function_dab68d96b9594657() {
  self setscriptablepartstate("base", "capturable");
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, self.activity);
}

function private function_4b67f16cfb850d95() {
  self setscriptablepartstate("base", "uav_active");
}

function private function_fa146c89db04f30e() {
  self setscriptablepartstate("base", "cooldown");
}

function private function_f51322e5509506b5() {
  self setscriptablepartstate("base", "shutdown");
}

function private function_ecb325cc7a61f37a() {
  self setscriptablepartstate("objective", "cooldown");
}

function private function_7a8d965c7dd98dcf() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  origin = self.var_bc006453d24e4625.origin;

  while(true) {
    waitframe();
    var_ffdbb48a4a238754 = "<dev string:x2b>";

    if(self.oncooldown) {
      var_ffdbb48a4a238754 = "<dev string:x32>";
    } else if(self.var_7c6c19396c71d611) {
      var_ffdbb48a4a238754 = "<dev string:x3b>";
    }

    var_1bbeb290d3cbf080 = self.owningteam ?? "<dev string:x45>";
    print3d(origin + (0, 0, 100), "<dev string:x4a>" + var_ffdbb48a4a238754, (0.5, 1, 0.5), 1, 1);
    print3d(origin + (0, 0, 64), "<dev string:x5a>" + var_1bbeb290d3cbf080, (0.5, 1, 0.5), 1, 1);
  }
}

# /