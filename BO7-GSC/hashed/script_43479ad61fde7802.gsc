/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_43479ad61fde7802.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_53d999e26576a580;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;

#namespace namespace_f6e3957b06d46254;

function private autoexec __init__system__() {
  system::register(#"hash_6a9287e415999da7", [#"activity_common", #"mp_saw_avalon_bongo_surprise_shipments_cs"], &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BONGO_SURPRISE_SHIPMENT", &activity_type_init);
}

function private activity_type_init() {
  activity_common::function_944074f3079c1d4e("BONGO_SURPRISE_SHIPMENT", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BONGO_SURPRISE_SHIPMENT", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BONGO_SURPRISE_SHIPMENT", 3, &function_d4acef179eb9f9b2);
  activity_common::function_944074f3079c1d4e("BONGO_SURPRISE_SHIPMENT", 4, &get_center);
  activity_common::function_2dd4f07fa5c3e911("ActivitySuccess", &function_988170bbe4bc1220, "BONGO_SURPRISE_SHIPMENT");
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_7ca3418d65e9c029, "BONGO_SURPRISE_SHIPMENT");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left, "BONGO_SURPRISE_SHIPMENT");
  activity_common::function_2dd4f07fa5c3e911("ObjectiveMarkerSpawned", &function_fda95776c64b4592, "BONGO_SURPRISE_SHIPMENT");
  namespace_9085ae059032a84f::function_74af1ab4059e3c06("saw_bongo_activity_surprise_shipment", "saw_bongo_activity_surprise_shipment");

  if(!isDefined(level.var_1aff81a7080bac1b)) {
    level.var_1aff81a7080bac1b = [];
  }

  level.var_1aff81a7080bac1b["saw_bongo_activity_surprise_shipment_objective_marker"] = % "ping_location_go";
}

function private activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);
  function_bc041d7a3efbfe87(activity_instance.varianttag, activity_instance.var_332f929de1894b2b);
  var_b7db4d1a5bb88655 = getEnt(self.varianttag + "_container", #targetname);
  activity_instance.var_76e6cfa4ef07fa75 = spawnscriptable("saw_ob_surprise_shipping_container_bongo", var_b7db4d1a5bb88655.origin, var_b7db4d1a5bb88655.angles);
  activity_instance.var_76e6cfa4ef07fa75 setscriptablepartstate("state", "visible");
  activity_instance.var_76e6cfa4ef07fa75 setscriptablepartstate("obstacle", "closed");

  foreach(scriptable in getentitylessscriptablearray("activity_bongo_surprise_shipment_cover", "script_noteworthy", var_b7db4d1a5bb88655.origin, getdvarfloat(@ "hash_7d7f3fb8d3795ca1", 500))) {
    scriptable setscriptablepartstate(#"state", #"visible");
  }

  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(2, activity_instance);
  childthread function_64fa2014af44a6ca();
}

function private function_64fa2014af44a6ca() {
  activity_instance = self;
  origin = activity_instance_common::function_776ee11e7acc64a5(activity_instance);

  var_ae876b0e633ab4b5 = getdvarint(@ "hash_e1ff000a20fe6bef", 0) == 1;

  while(true) {
    playersinradius = getplayersinradius(origin, activity_instance.var_332f929de1894b2b.openradius);

    foreach(player in playersinradius) {
      if(!player isonground()) {
        continue;
      }

      activity_instance.var_e3e04dc6bb3b9363 = player.team;
      activity_instance_common::function_46135a69bddfec2c(activity_instance);
      namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(activity_instance, "Opened by " + player.name);
      return;
    }

    if(var_ae876b0e633ab4b5) {
      sphere(origin, activity_instance.var_332f929de1894b2b.openradius, (0, 1, 0), 0, 20);
    }

    wait 1;
  }
}

function private activity_begin() {
  activity_instance = self;
  self.var_76e6cfa4ef07fa75 setscriptablepartstate("audio", "warning");
  self.var_befbc96b0835bd10 = 1;
  namespace_9085ae059032a84f::function_16b3cfd89a1669f7(1, activity_instance);
  wait activity_instance.var_332f929de1894b2b.opendelay;
  activity_instance.var_76e6cfa4ef07fa75 setscriptablepartstate("state", "activate");
  activity_instance.var_76e6cfa4ef07fa75 setscriptablepartstate("obstacle", "open");
  activity_instance function_44be283d9db3e882();
  activity_instance thread function_3f9353521140519a();
}

function private function_bc041d7a3efbfe87(variantname, data) {
  assert(isDefined(game["<dev string:x24>"]));

  if(!isDefined(game["dialog"]["surprise_shipping_" + variantname + "_approach"])) {
    game["dialog"]["surprise_shipping_" + variantname + "_approach"] = data.var_4310ead0bb84e72b;
    game["dialog"]["surprise_shipping_" + variantname + "_success"] = data.var_722663430868f18e;
  }
}

function private function_3f9353521140519a() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_9085ae059032a84f::updateprogress(0, activity_instance, activity_instance.enemies.size);

  while(true) {
    activity_instance waittill(#"update_progress");
    namespace_9085ae059032a84f::updateprogress(activity_instance.var_d2805b32fd43019f ?? 0, activity_instance, activity_instance.enemies.size);
  }
}

function private function_988170bbe4bc1220(var_8fb6571535ac1544) {
  playerlist = var_8fb6571535ac1544.playerlist;
  activity = self;

  if(isDefined(playerlist) && isDefined(activity)) {
    foreach(player in playerlist) {
      if(player.team == activity.var_e3e04dc6bb3b9363) {
        player thread hud_message::showsplash("br_bongo_surprise_container_activity_success");
        level thread br_public::brleaderdialogplayer("surprise_shipping_" + self.varianttag + "_success", player, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_11f87a6ededa3182);
      }
    }
  }

  list = activity.var_332f929de1894b2b.crateitems;
  spawnoptions = common_item::function_65c7b093a7001815(activity_instance_common::function_776ee11e7acc64a5(activity), activity.var_76e6cfa4ef07fa75.angles + (0, 50, 0));
  spawnoptions.payload = [#"teamselect", activity.var_e3e04dc6bb3b9363];
  spawnoptions.var_8e48a889d5a11dee = 0;
  spawnoptions.var_cb3b9e54c815a592 = 1;
  spawnoptions.var_8934e0ace9b7d996 = 20;
  spawnoptions.var_8958d2ace9e03584 = 20;
  spawnoptions.var_86e1dfe484f8411a = activity.var_e3e04dc6bb3b9363;
  numitems = randomintrange(activity.var_332f929de1894b2b.minrewards, activity.var_332f929de1894b2b.maxrewards + 1);
  common_item::function_38cde6a6acb68ea6(list, numitems, spawnoptions);
  namespace_5c4d20478f7c27fb::function_381d1d8f56715c32(activity.var_e3e04dc6bb3b9363, "activitiesCompleted");
}

function private function_fda95776c64b4592(var_8fb6571535ac1544) {
  utility::callsharedfunc(#"bongo", #"hash_ccf830b44797af61", self.var_e7b6adbe385c7c18.scriptable);
}

function private function_7ca3418d65e9c029(var_8fb6571535ac1544) {
  self notify(#"hash_2046fc89f8c7364b");

  if(!isDefined(self.var_7b2ac829756f4854)) {
    self.var_7b2ac829756f4854 = [];
  }

  foreach(player in var_8fb6571535ac1544.playerlist) {
    if(!arraycontains(self.var_7b2ac829756f4854, player)) {
      self.var_7b2ac829756f4854[self.var_7b2ac829756f4854.size] = player;
      level thread br_public::brleaderdialogplayer("surprise_shipping_" + self.varianttag + "_approach", player, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_90d2488226a1079f);
    }

    br_analytics::function_63a0465c6e14c930(self, player);

    if(!getdvarint(@ "hash_cc4ad12738832cc6", 0) && self.enemies.size) {
      namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, self, {
        #players: [player]
      });
    }
  }
}

function private player_left(var_8fb6571535ac1544) {
  activity = self;
  activity endon(#"hash_2046fc89f8c7364b");

  foreach(player in var_8fb6571535ac1544.playerlist) {
    br_analytics::function_d9845418c8b51cff(activity, player);
  }

  if(activity_instance_common::getactivitystate(activity) == "Active" && activity_instance_common::function_be0fb090edaf64f(activity) == 0) {
    wait activity.var_332f929de1894b2b.despawndelay;

    if(activity) {
      activity_instance_common::endactivity(activity, 0);
    }
  }
}

function private function_d4acef179eb9f9b2() {
  activity_instance = self;

  if(isDefined(activity_instance.request_id)) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(activity_instance.request_id, 0, 1);
  }
}

function private get_center() {
  return self.var_76e6cfa4ef07fa75.origin ?? (0, 0, 0);
}

function function_44be283d9db3e882() {
  activity_instance = self;
  origin = activity_instance_common::function_776ee11e7acc64a5(self);
  encounter_name = "ai_encounter:" + activity_instance.var_332f929de1894b2b.encounter;
  request_id = ai_spawn_director::spawn_request(encounter_name, origin, 100, 1, 1);
  ai_spawn_director::function_71b3c575c1426546(request_id, &function_a39e82209efeb998, activity_instance);
  ai_spawn_director::function_5a08798970350207(request_id, &function_3e5a6b358c7fadf9, activity_instance);
  ai_spawn_director::function_a49c35b72d6b6fea(request_id, &function_e6648940e35ee232, activity_instance);
  activity_instance.request_id = request_id;
}

function private function_a39e82209efeb998(request_id, activity_instance, agent, data) {
  namespace_5c4d20478f7c27fb::function_ea8a208a766d0524(request_id, activity_instance, agent, data);
  agent waittill(#"death");

  if(!isDefined(activity_instance.var_d2805b32fd43019f)) {
    activity_instance.var_d2805b32fd43019f = 0;
  }

  activity_instance.var_d2805b32fd43019f++;
  activity_instance notify(#"update_progress");
}

function private function_3e5a6b358c7fadf9(requestid, activity_instance) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_41f9287c4987add7 = function_9b649316adcccbaa(requestid);
  activity_instance.enemies = var_41f9287c4987add7.ai;
  forward = anglestoright(activity_instance.var_76e6cfa4ef07fa75.angles);
  right = anglesToForward(activity_instance.var_76e6cfa4ef07fa75.angles);
  var_c731fed4add8a04d = [72, 72, -72, -72, 96, 96, -96, -96];
  var_723cbc5853a62022 = [12, -12, 12, -12, 12, -12, 12, -12];
  rotations = [-90, -90, 90, 90, -90, -90, 90, 90];

  for(i = 0; i < activity_instance.enemies.size; i++) {
    enemy = activity_instance.enemies[i];
    targetloc = activity_instance.var_76e6cfa4ef07fa75.origin + forward * var_c731fed4add8a04d[i] + right * var_723cbc5853a62022[i] + (0, 0, 11);
    targetangles = activity_instance.var_76e6cfa4ef07fa75.angles + (0, rotations[i], 0);
    enemy forceteleport(targetloc, targetangles);
    enemy function_fa32376aaa88a7a2(activity_instance.var_76e6cfa4ef07fa75.origin, 400);
    var_6240dd9f0b338145 = targetloc + utility::function_d8f5310928e6277f() * activity_instance.var_332f929de1894b2b.var_9ddbf7b3caa0aa95;
    enemy setgoalpos(var_6240dd9f0b338145, 200);
  }

  var_4e84c2b015521626 = undefined;

  if(getdvarint(@ "hash_cc4ad12738832cc6", 0)) {
    var_4e84c2b015521626 = teams::getteamdata(activity_instance.var_e3e04dc6bb3b9363, "players");
  }

  namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, activity_instance, {
    #players: var_4e84c2b015521626
  });
  activity_instance notify(#"update_progress");
}

function private function_e6648940e35ee232(request_id, activity_instance, data) {
  if(activity_instance_common::function_be0fb090edaf64f(activity_instance) == 0) {
    return;
  }

  player_list = activity_instance_common::function_4225efca86f0dea9(activity_instance);
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(2, activity_instance, {
    #players: player_list
  });
  activity_instance_common::endactivity(activity_instance, 1);
}