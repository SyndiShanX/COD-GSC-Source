/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_512c6996a5254737.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_gulag.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using script_53d999e26576a580;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\hud_message;
#using scripts\mp\laststand;

#namespace namespace_d5396577fca8369b;

function private autoexec __init__system__() {
  system::register(#"hash_6fabd46b61a4a3f2", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BONGO_REDEPLOY_STATION", &function_1347263ec6973575);
}

function private function_1347263ec6973575() {
  activity_common::function_944074f3079c1d4e("BONGO_REDEPLOY_STATION", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BONGO_REDEPLOY_STATION", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BONGO_REDEPLOY_STATION", 3, &function_d4acef179eb9f9b2);
  activity_common::function_944074f3079c1d4e("BONGO_REDEPLOY_STATION", 4, &get_center);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_7ca3418d65e9c029, "BONGO_REDEPLOY_STATION");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_fad68358e233ab49, "BONGO_REDEPLOY_STATION");

  if(!isDefined(level.var_1aff81a7080bac1b)) {
    level.var_1aff81a7080bac1b = [];
  }

  level.var_1aff81a7080bac1b["saw_bongo_redeploy_station_objective_marker"] = % "ping_location_go";
}

function private activity_setup() {
  self endon(#"activity_ended");
  self endon(#"hash_feddefa325166496");
  var_1bc4d8c45cb4b6e3 = activity_instance_common::function_a45920af4495e9f(self).var_1bc4d8c45cb4b6e3;

  if(isDefined(var_1bc4d8c45cb4b6e3)) {
    var_3d58f715e02cdedd = getscriptbundle(hashcat(%"activitydefinition:", var_1bc4d8c45cb4b6e3));

    if(isDefined(var_3d58f715e02cdedd)) {
      self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(var_3d58f715e02cdedd);
    }
  }

  if(!isDefined(self.var_332f929de1894b2b)) {
    self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  }

  if(!isDefined(level.var_2c65a4a6e05bcef7)) {
    level.var_2c65a4a6e05bcef7 = "redeploy_capture_point";
  }

  if(!isDefined(level.activities.definitions[level.var_2c65a4a6e05bcef7])) {
    namespace_9085ae059032a84f::function_74af1ab4059e3c06(self.var_332f929de1894b2b.var_819b3f38f3cc43bf, level.var_2c65a4a6e05bcef7);
  }

  linked_structs = activity_instance_common::function_c78d8509d1f980d4(self);
  origin = linked_structs[0].origin;
  var_ef4c6cb7cae968a9 = utility::drop_to_ground(origin);
  self.station = spawnscriptable(self.var_332f929de1894b2b.towerscriptable, var_ef4c6cb7cae968a9, linked_structs[0].angles);
  self.station.activity = self;
  self.station.interact = interaction::function_2558ae94964fd952(self.station, &function_6f47d73d4c437687, undefined, undefined, &function_17241fe64dd8e236, 1);
  self.station.marker = spawnscriptable(self.var_332f929de1894b2b.var_eecf9bfd2ac7acbe, var_ef4c6cb7cae968a9);
  self.station.var_f78133d2d58a2445 = spawnscriptable(self.var_332f929de1894b2b.var_373e57633dbbc267, var_ef4c6cb7cae968a9);
  self.numcharges = self.var_332f929de1894b2b.numcharges;
  function_bc041d7a3efbfe87(self.varianttag, self.var_332f929de1894b2b);
  self.var_9699265805219bc9 = 1;
  self.var_d7902a99156f281e = &function_d7902a99156f281e;
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(2, self);
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, self);
  activity_instance_common::function_46135a69bddfec2c(self);
  level callback::callback(#"hash_92b4b83ca46b2186", {
    #station: self.station
  });
  utility::callsharedfunc(#"bongo", #"hash_e4108d66df2f65d3", self.station.marker, 1);
  utility::callsharedfunc(#"bongo", #"hash_e4108d66df2f65d3", self.station.var_f78133d2d58a2445, 0);
}

function private activity_begin() {
  self endon(#"activity_ended");
  self endon(#"hash_feddefa325166496");
  self.station function_5e6ab36023a64e0a();

  thread function_709405dfa8ec5597();
}

function private function_d4acef179eb9f9b2() {
  if(self.var_7c6c19396c71d611) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self.var_7c6c19396c71d611);
  }

  self.station function_8d91dd750ae709fb();
  level callback::callback(#"hash_8c96c919048e0ab5", {
    #station: self.station
  });
}

function private function_d7902a99156f281e(player) {
  teammates = teams::getteamdata(player.team, "players");

  foreach(teammate in teammates) {
    if(teammate != player && !player::isreallyalive(teammate)) {
      return true;
    }
  }

  return false;
}

function private get_center() {
  return self.station.origin;
}

function private function_7ca3418d65e9c029(var_8fb6571535ac1544) {
  if(!isDefined(self.var_7b2ac829756f4854)) {
    self.var_7b2ac829756f4854 = [];
  }

  foreach(player in var_8fb6571535ac1544.playerlist) {
    var_3bf2a2d6de70c374 = teams::getteamdata(player.team, "players");

    if(teams::getteamdata(player.team, "aliveCount") < var_3bf2a2d6de70c374.size) {
      if(!arraycontains(self.var_7b2ac829756f4854, player)) {
        self.var_7b2ac829756f4854[self.var_7b2ac829756f4854.size] = player;
        level thread br_public::brleaderdialogplayer("redeploy_tower_" + self.varianttag + "_approach", player, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_90d2488226a1079f);
      }
    }

    br_analytics::function_63a0465c6e14c930(self, player);
  }
}

function private function_fad68358e233ab49(var_8fb6571535ac1544) {
  foreach(player in var_8fb6571535ac1544.playerlist) {
    br_analytics::function_d9845418c8b51cff(self, player);
  }
}

function private function_bc041d7a3efbfe87(variantname, data) {
  assert(isDefined(game["<dev string:x24>"]));

  if(!isDefined(game["dialog"]["redeploy_tower_" + variantname + "_approach"])) {
    game["dialog"]["redeploy_tower_" + variantname + "_approach"] = data.var_4310ead0bb84e72b;
    game["dialog"]["redeploy_tower_" + variantname + "_success"] = data.var_722663430868f18e;
    game["dialog"]["redeploy_tower_" + variantname + "_revive_team"] = data.var_686456bbdc992e7b;
    game["dialog"]["redeploy_tower_" + variantname + "_start"] = data.var_a996cbdc20244121;
  }
}

function private function_dcd2b43a2e6d5bc5(team) {
  players = teams::getteamdata(team, "players");

  foreach(player in players) {
    if(!player::isreallyalive(player)) {
      return true;
    }
  }

  return false;
}

function private function_17241fe64dd8e236(usable, player) {
  if(activity_instance_common::getactivitystate(usable.activity) != "Active") {
    return {
      #string: &"br_gametype_bongo/activity_redeploy_shutdown", #type: "HINT_NOBUTTON"};
  }

  if(usable.activity.oncooldown) {
    return {
      #string: &"br_gametype_bongo/activity_redeploy_cooldown_hint", #type: "HINT_NOBUTTON"};
  }

  if(usable.activity.var_7c6c19396c71d611) {
    if(activity_participation::function_e7fc1202ac164928(usable.activity.var_7c6c19396c71d611, player) || activity_instance_common::getactivitystate(usable.activity.var_7c6c19396c71d611) != "Active") {
      return {
        #string: &"", #type: "HINT_NOBUTTON"};
    } else {
      return {
        #string: &"br_gametype_bongo/activity_redeploy_already_in_progress_hint", #type: "HINT_NOBUTTON"};
    }
  }

  if(!usable.activity.numcharges) {
    return {
      #string: &"br_gametype_bongo/activity_redeploy_no_charges_hint", #type: "HINT_NOBUTTON"};
  }

  if(!function_dcd2b43a2e6d5bc5(player.team) && !getdvarint(@ "hash_18431c700f8011", 0)) {
    return {
      #string: &"br_gametype_bongo/activity_redeploy_no_redeployable_teammates_hint", #type: "HINT_NOBUTTON"};
  }

  return {
    #string: &"br_gametype_bongo/activity_redeploy_initiate_hint", #type: "HINT_BUTTON"};
}

function private function_6f47d73d4c437687(player) {
  activity = self.activity;

  if(!function_dcd2b43a2e6d5bc5(player.team) && !getdvarint(@ "hash_18431c700f8011", 0)) {
    return;
  }

  if(activity.var_7c6c19396c71d611 || activity.numcharges <= 0 || activity.oncooldown || activity_instance_common::getactivitystate(activity) != "Active") {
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
}

function private function_513ea3c63e1fc69d(var_74d1faa5967adeab) {
  activity = self;
  scriptable = activity.station;
  scriptable function_5c538d39467afafb(activity.var_332f929de1894b2b.circlesize);
  var_8182f156f509ce36 = teams::getteamdata(var_74d1faa5967adeab.team, "players");
  namespace_e55955ff7520be97::function_674cca638cafcae3(var_8182f156f509ce36, activity, "ui_activity_scriptable_index", activity.station.index, -1);
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, activity, {
    #players: var_8182f156f509ce36
  });
  activity.var_7c6c19396c71d611 = activity_instance_common::function_9b387cb1af0d5b4b(level.var_2c65a4a6e05bcef7, scriptable.origin, {
    #var_d5f28e79ca7a9bf7: self, #var_f05781a0c58e1aaf: "BONGO_REDEPLOY_STATION"});
  activity.var_7c6c19396c71d611.var_bb1d8da7823929c3 = activity;
  activity_participation::function_bc67362dace4370c(activity.var_7c6c19396c71d611, var_74d1faa5967adeab);
  activity.var_7c6c19396c71d611.player = var_74d1faa5967adeab;
  function_1c9e6e26253bd094(scriptable.var_f78133d2d58a2445, scriptable.marker, var_74d1faa5967adeab.team);
  activity thread function_c4d0fdf24913b348(activity.var_7c6c19396c71d611);
  activity thread function_8f50f71404ea625b(activity.var_7c6c19396c71d611);
  level thread br_public::brleaderdialogteam("redeploy_tower_" + self.varianttag + "_start", var_74d1faa5967adeab.team, 1, 2, undefined, self.var_332f929de1894b2b.var_b38da3de526dca55);
  activity.var_7c6c19396c71d611 thread function_aed1b9ea48e77877(activity);
  activity.var_7c6c19396c71d611 thread function_c3e7786e72fb77aa(activity);
  activity.var_7c6c19396c71d611 thread function_b93befa939398c6a(activity);
  thread function_f86391a9991537e6(activity, var_74d1faa5967adeab.team);
}

function function_c4d0fdf24913b348(var_7c6c19396c71d611) {
  self endon(#"hash_feddefa325166496");

  while(true) {
    if(!self || !var_7c6c19396c71d611) {
      return;
    }

    if(self.var_332f929de1894b2b.var_ca82131e555df506 <= var_7c6c19396c71d611.var_4a62b0f6788ba18e) {
      self.station function_4613106073681c52();
      return;
    }

    if(isDefined(var_7c6c19396c71d611.var_4a62b0f6788ba18e)) {
      self.station function_70576dbab4f88e19("progress_percentage", var_7c6c19396c71d611.var_4a62b0f6788ba18e);
    }

    waitframe();
  }
}

function private function_8f50f71404ea625b(var_7c6c19396c71d611) {
  self endon(#"hash_feddefa325166496");
  self endon(#"activity_ended");
  self endon(#"hash_4c7c5de73041541c");
  var_7c6c19396c71d611 endon(#"hash_feddefa325166496");
  var_7c6c19396c71d611 endon(#"activity_ended");
  var_a6ed275338e966a0 = ["active_1", "active_2", "active_3"];

  while(true) {
    var_897f0094d6449e93 = var_a6ed275338e966a0[int((var_7c6c19396c71d611.var_4a62b0f6788ba18e ?? 0) * 3)];
    self.station setscriptablepartstate("Charge Panels", var_897f0094d6449e93);
    waitframe();
  }
}

function private function_f86391a9991537e6(activity, team) {
  activity endon(#"activity_ended");
  activity.var_7c6c19396c71d611 endon(#"activity_ended");
  activity.var_7c6c19396c71d611 endon(#"activity_succeeded");

  while(true) {
    wait 0.5;

    if(!function_dcd2b43a2e6d5bc5(team) && !getdvarint(@ "hash_18431c700f8011", 0)) {
      foreach(player in activity_instance_common::function_4225efca86f0dea9(activity.var_7c6c19396c71d611)) {
        player hud_message::showerrormessage(%"br_gametype_bongo/activity_redeploy_no_redeployable_teammates_hint");
      }

      activity_instance_common::endactivity(activity.var_7c6c19396c71d611);
      return;
    }
  }
}

function private function_1c9e6e26253bd094(var_f78133d2d58a2445, marker, team) {
  teammates = teams::getteamdata(team, "players");

  foreach(teammate in teammates) {
    var_f78133d2d58a2445 function_6113853a877d5460(teammate);
    marker function_d6a7b7ef13a57f38(teammate);
  }

  var_f78133d2d58a2445.team = team;
}

function private function_f82f5ad777a6bedb(var_f78133d2d58a2445, marker) {
  assert(var_f78133d2d58a2445.team);
  teammates = teams::getteamdata(var_f78133d2d58a2445.team, "players");

  foreach(teammate in teammates) {
    var_f78133d2d58a2445 function_d6a7b7ef13a57f38(teammate);
    marker function_6113853a877d5460(teammate);
  }

  var_f78133d2d58a2445.team = undefined;
}

function private function_b93befa939398c6a(var_9710f66cee2bfbe0) {
  var_819b3f38f3cc43bf = self;
  var_819b3f38f3cc43bf endon(#"activity_ended");
  level waittill(#"game_ended");
  function_f82f5ad777a6bedb(var_9710f66cee2bfbe0.station.var_f78133d2d58a2445, var_9710f66cee2bfbe0.station.marker);
  var_819b3f38f3cc43bf.result = "cleaned_up";
  function_8b84c408522eb676(function_5146bbbb582af507(var_819b3f38f3cc43bf));
  var_9710f66cee2bfbe0.station function_573fa6a5d294fb44();
}

function private function_aed1b9ea48e77877(var_9710f66cee2bfbe0) {
  var_819b3f38f3cc43bf = self;
  var_9710f66cee2bfbe0 endon(#"hash_feddefa325166496");
  var_819b3f38f3cc43bf waittill(#"activity_succeeded");
  var_74d1faa5967adeab = self.player;
  var_8182f156f509ce36 = teams::getteamdata(var_74d1faa5967adeab.team, "players");
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(2, var_9710f66cee2bfbe0, {
    #players: var_8182f156f509ce36
  });
  function_f82f5ad777a6bedb(var_9710f66cee2bfbe0.station.var_f78133d2d58a2445, var_9710f66cee2bfbe0.station.marker);

  foreach(player in self.var_21196410eda12485) {
    if(player challenges::challengesenabledforplayer()) {
      challenges::function_37e945722d6497f3(player, "redeploy", 1);
    }
  }

  var_819b3f38f3cc43bf thread function_876d184a19767a1(var_9710f66cee2bfbe0, self.var_21196410eda12485);
}

function private function_876d184a19767a1(var_9710f66cee2bfbe0, var_1a4ea09a1be7ad45) {
  var_819b3f38f3cc43bf = self;
  origin = activity_instance_common::function_776ee11e7acc64a5(var_819b3f38f3cc43bf);
  var_e9f8f568835206ba = function_5146bbbb582af507(var_819b3f38f3cc43bf);
  var_9710f66cee2bfbe0.station thread function_53af3244a8dcd3f5(var_9710f66cee2bfbe0.var_332f929de1894b2b.circlesize);
  var_9710f66cee2bfbe0 notify(#"hash_4c7c5de73041541c");

  foreach(player in activity_instance_common::function_4225efca86f0dea9(var_819b3f38f3cc43bf)) {
    if(player::isreallyalive(player)) {
      level thread br_public::brleaderdialogplayer("redeploy_tower_" + self.var_bb1d8da7823929c3.varianttag + "_success", player, 1, undefined, 2, undefined, self.var_bb1d8da7823929c3.var_332f929de1894b2b.var_11f87a6ededa3182);
      continue;
    }

    assert(isDefined(var_819b3f38f3cc43bf.player), "<dev string:x2b>");
    var_9710f66cee2bfbe0.station function_d42446ccfb5e3c54(player, var_819b3f38f3cc43bf.player, "redeploy_station", var_1a4ea09a1be7ad45);
    level thread br_contract_manager::utilflare_shootflare(origin, "revive", 1);
    var_e9f8f568835206ba.respawn_count += 1;
    namespace_5c4d20478f7c27fb::function_333e692c891758bb(var_819b3f38f3cc43bf.player, "teammatesRedeployed");
    wait var_9710f66cee2bfbe0.var_332f929de1894b2b.respawnspacing;
  }

  if(getdvarint(@ "hash_18431c700f8011", 0)) {
    wait var_9710f66cee2bfbe0.var_332f929de1894b2b.respawnspacing;
  }

  function_8b84c408522eb676(var_e9f8f568835206ba);
  namespace_5c4d20478f7c27fb::function_333e692c891758bb(var_819b3f38f3cc43bf.player, "activitiesCompleted");
  var_9710f66cee2bfbe0 thread function_6d7aa6d3df58edee();
}

function private function_c3e7786e72fb77aa(var_9710f66cee2bfbe0) {
  var_819b3f38f3cc43bf = self;
  var_9710f66cee2bfbe0 endon(#"hash_feddefa325166496");
  var_819b3f38f3cc43bf waittill(#"activity_failed");
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, var_9710f66cee2bfbe0);
  function_f82f5ad777a6bedb(var_9710f66cee2bfbe0.station.var_f78133d2d58a2445, var_9710f66cee2bfbe0.station.marker);
  function_8b84c408522eb676(function_5146bbbb582af507(var_819b3f38f3cc43bf));
  var_9710f66cee2bfbe0.station function_573fa6a5d294fb44();
  var_9710f66cee2bfbe0 thread function_6d7aa6d3df58edee();
}

function private function_6d7aa6d3df58edee() {
  self.oncooldown = 1;
  self.station.marker setscriptablepartstate("objective", "cooldown");
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, self);
  self.station utility::delaythread(self.var_332f929de1894b2b.var_7d525066440e1e00, &function_ca257d13651e5496);
  self.var_7c6c19396c71d611 = undefined;
  wait self.var_332f929de1894b2b.cooldown;
  self.oncooldown = 0;
  self.station function_5e6ab36023a64e0a();
}

function private function_d42446ccfb5e3c54(player, sponsor, var_8c8d4504a1d37f0e, var_133fade9a486f7ed) {
  if(isDefined(var_133fade9a486f7ed)) {
    foreach(var_7305b421ca6c2e21 in var_133fade9a486f7ed) {
      if(var_7305b421ca6c2e21 != sponsor) {
        var_7305b421ca6c2e21 points::doscoreevent(#"hash_e72b717ae412fadd");
      }
    }
  }

  if(isDefined(sponsor)) {
    sponsor points::doscoreevent(#"hash_e72b717ae412fadd");
  }

  if(player.inlaststand) {
    player laststand::exit("last_stand_revived", player);
    return;
  }

  respawnpoint = function_cf9fac546dd7ab5e();
  player.var_ecce78452b9a6c18 = 1;

  if(!isalive(player) && !player br_public::isplayerinorgoingtogulag()) {
    if(player.respawningfromtoken) {
      player.var_ad882e8f12cd3d2a = 0;
      player.var_9132049fb3d1b450 = 0;
      player.respawnpoint = respawnpoint;
    } else {
      level thread br_public::brleaderdialogplayer("redeploy_tower_" + self.activity.varianttag + "_revive_team", player, 0, 1, 2, undefined, self.activity.var_332f929de1894b2b.var_1281277c0aa53c8f);
      player thread br_gulag::playergulagautowin("redeploy_station", sponsor, 0, 0, 0, 0, 0, undefined, respawnpoint);
    }

    return;
  }

  if(player br_public::isplayerinorgoingtogulag()) {
    player thread br_gulag::playerpulloutofgulagwin(sponsor, var_8c8d4504a1d37f0e);
  }
}

function private function_5e6ab36023a64e0a() {
  self setscriptablepartstate("redeploy_station", "usable");
  self setscriptablepartstate("Crackle", "idle");
  self setscriptablepartstate("Charge Panels", "solid_blue");
  self.marker setscriptablepartstate("objective", "available");
}

function private function_ccb8a59cc7d858b6() {
  self setscriptablepartstate("Crackle", "idle");
  self setscriptablepartstate("Beam", "idle");
  self setscriptablepartstate("Portal", "idle");
  self setscriptablepartstate("vfx_circle", "no_circle");
  self setscriptablepartstate("Charge Panels", "depleted");
  self.marker setscriptablepartstate("objective", "disable");
}

function private function_5c538d39467afafb(circlesize) {
  function_e1756d8edb67b180(circlesize);
}

function private function_e1756d8edb67b180(circlesize) {
  self setscriptablepartstate("vfx_circle", "circle_" + circlesize);
  self.var_9d774cbcd4fcb591 = circlesize;
}

function private function_573fa6a5d294fb44() {
  if(self.var_9d774cbcd4fcb591) {
    self setscriptablepartstate("vfx_circle", "circle_" + self.var_9d774cbcd4fcb591 + "_end");
    return;
  }

  self setscriptablepartstate("vfx_circle", "no_circle");
}

function private function_4613106073681c52() {
  self setscriptablepartstate("Crackle", "play");
}

function private function_ca257d13651e5496() {
  self setscriptablepartstate("Crackle", "idle");
}

function private function_5f43010eebb141ae() {
  self setscriptablepartstate("Beam", "play");
}

function private function_c1e6b8def2fad55a() {
  self setscriptablepartstate("Beam", "idle");
  self setscriptablepartstate("vfx_circle", "no_circle");
  self setscriptablepartstate("Charge Panels", "depleted");
}

function private function_97017d39cc993727() {
  self setscriptablepartstate("Portal", "play");
}

function private function_fd2c4ff81220daef() {
  self setscriptablepartstate("Portal", "close");
}

function private function_80e77a9d09b2b8cb() {
  self setscriptablepartstate("Portal", "idle");
}

function private function_cf9fac546dd7ab5e() {
  offset = (0, 0, 24000);
  origin = self.origin + offset;
  dangerorigin = br_circle::getdangercircleorigin();
  var_931622191ef21a0b = br_circle::getdangercircleradius() - getdvarint(@ "hash_b81f6efbdcaf5034", 5000);
  currentradius = distance2d(origin, dangerorigin);

  if(currentradius > var_931622191ef21a0b) {
    origin = (dangerorigin[0] + var_931622191ef21a0b * (origin[0] - dangerorigin[0]) / currentradius, dangerorigin[1] + var_931622191ef21a0b * (origin[1] - dangerorigin[1]) / currentradius, origin[2]);
  }

  angles = (0, vectortoyaw(dangerorigin - origin), 0);
  var_ea73240a5e60569f = {
    #angles: angles, #origin: origin
  };
  return var_ea73240a5e60569f;
}

function private function_53af3244a8dcd3f5(circlesize) {
  level endon(#"game_ended");
  var_55ceac6f42cd3527 = self.activity.var_332f929de1894b2b.beamdelay;
  var_875eb36f254ba56d = var_55ceac6f42cd3527 + self.activity.var_332f929de1894b2b.beamduration;
  var_24e10d471accb430 = self.activity.var_332f929de1894b2b.portaldelay;
  var_2f1f6476a64c7fc0 = var_24e10d471accb430 + self.activity.var_332f929de1894b2b.var_88d45c4c9e41bd94;
  var_b48cbcf8d9bdfdf4 = var_2f1f6476a64c7fc0 + self.activity.var_332f929de1894b2b.var_a26ad7f0c44a3380;
  utility::delaythread(var_55ceac6f42cd3527, &function_5f43010eebb141ae);
  utility::delaythread(var_875eb36f254ba56d, &function_c1e6b8def2fad55a);
  utility::delaythread(var_24e10d471accb430, &function_97017d39cc993727);
  utility::delaythread(var_2f1f6476a64c7fc0, &function_fd2c4ff81220daef);
  utility::delaythread(var_b48cbcf8d9bdfdf4, &function_80e77a9d09b2b8cb);
  function_573fa6a5d294fb44();
  self.marker setscriptablepartstate("objective", "cooldown");
  self setscriptablepartstate("Charge Panels", "solid_yellow");
}

function private function_8d91dd750ae709fb() {
  function_ccb8a59cc7d858b6();
  self setscriptablepartstate("Charge Panels", "depleted");
  self.var_f78133d2d58a2445 freescriptable();
}

function private function_5146bbbb582af507(var_819b3f38f3cc43bf) {
  var_3e0f9f5be71f82b4 = var_819b3f38f3cc43bf.var_bb1d8da7823929c3.station.origin;
  return {
    #respawn_count: 0, #result: var_819b3f38f3cc43bf.result, #end_time_ms: gettime(), #start_time_ms: var_819b3f38f3cc43bf.starttime, #tower_z: var_3e0f9f5be71f82b4[2], #tower_y: var_3e0f9f5be71f82b4[1], #tower_x: var_3e0f9f5be71f82b4[0], #tower_id: var_819b3f38f3cc43bf.var_bb1d8da7823929c3.id, #player: var_819b3f38f3cc43bf.player
  };
}

function private function_8b84c408522eb676(event) {
  if(!event.player) {
    return;
  }

  event.player dlog_recordplayerevent("dlog_event_activity_redeploy_capture_point_end", ["tower_id", event.tower_id ?? 0, "tower_x", event.tower_x ?? 0, "tower_y", event.tower_y ?? 0, "tower_z", event.tower_z ?? 0, "start_time_ms", event.start_time_ms ?? 0, "end_time_ms", event.end_time_ms ?? 0, "result", event.result ?? "", "respawn_count", event.respawn_count ?? 0]);
}

function private function_709405dfa8ec5597() {
  self endon(#"activity_ended");
  self endon(#"hash_feddefa325166496");
  origin = activity_instance_common::function_776ee11e7acc64a5(self);

  while(true) {
    waitframe();
    print3d(origin + (0, 0, 100), (self.numcharges ?? "<dev string:x91>") + "<dev string:x93>", (0, 0.75, 0), 1, 1);
  }
}

# /