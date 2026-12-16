/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_149ff34eed9c940e.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_26633cc19c31f1db;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_49e4a4c208f44b76;
#using script_4a3480d2e0833b9b;
#using scripts\mp\br\gametypes\br_gametype_bongo.gsc;
#using script_53d999e26576a580;
#using script_62b1bbb2845c8d38;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using script_73e4e47f896b8240;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\common\powerups\nuke;
#using scripts\mp\hud_message;

#namespace namespace_5970578351c6b870;

function private autoexec __init__system__() {
  system::register(#"hash_c88ab6a52bb80d4d", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  gametype = game_utility::getgametype();

  if(gametype != "bongo") {
    return;
  }

  activity_common::registeractivitytype("BONGO_CRADLE_GAS_BOMB", &activity_type_init);
}

function init() {
  initleveldata();
}

function initleveldata() {
  level.var_d2cef615a532796e = {};
  level.var_d2cef615a532796e.var_4aa3b8b1237026b7 = [];
  level.var_d2cef615a532796e.zombies = [];
  level.var_d2cef615a532796e.BREACHES = [];
  level.var_d2cef615a532796e.tags = [];
  namespace_9f3964457e09acb7::function_d95b296cb7d6b294("saw_airdrop_bongo_breach_bomb");
  namespace_9f3964457e09acb7::function_d95b296cb7d6b294("saw_airdrop_bongo_breach_loot");
  thread function_320d95ba9b1b0dc0();

  function_6b55e61a6a40a145();
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BONGO_CRADLE_GAS_BOMB", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BONGO_CRADLE_GAS_BOMB", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BONGO_CRADLE_GAS_BOMB", 2, &function_e41c4c348649ca8d);
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_25a4bd6454614af4", "BONGO_CRADLE_GAS_BOMB_VARIANT");
  function_917ecb108bc83c14();
}

function function_917ecb108bc83c14() {
  switch (game_utility::getmapname()) {
    case #"hash_9557c6d7c58bd42":
      namespace_6fc81c41fa1f122e::main();
      break;
    case #"hash_14bcaf472a3106a4":
      namespace_4a50ca667f89b918::main();
      break;
  }
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  var_7517ef613a7dbe17 = activity_instance_common::function_a45920af4495e9f(activity_instance).var_1bc4d8c45cb4b6e3;

  if(var_7517ef613a7dbe17) {
    scriptbundle = getscriptbundle(hashcat(%"activitydefinition:", var_7517ef613a7dbe17));
    activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(scriptbundle);
  }

  activity_instance.var_8b752b615d176d4c = 0;
  activity_instance.var_1a2dedce0dafa814 = [];

  if(!isDefined(level.activities.definitions[self.var_332f929de1894b2b.subactivity])) {
    namespace_9085ae059032a84f::function_74af1ab4059e3c06(self.var_332f929de1894b2b.subactivity, self.var_332f929de1894b2b.subactivity);
  }

  level.var_d2cef615a532796e.var_b4dd4140901ffcd5 = activity_instance.var_332f929de1894b2b.var_b4dd4140901ffcd5;
  level.var_d2cef615a532796e.var_ca7ec6d2c1b114b5 = activity_instance.var_332f929de1894b2b.var_ca7ec6d2c1b114b5;
  level.var_d2cef615a532796e.tags = arraycombineunique(level.var_d2cef615a532796e.tags, [activity_instance.var_332f929de1894b2b.var_e6b3b0185b6f0a60]);
  function_bc041d7a3efbfe87(activity_instance.varianttag, activity_instance.var_332f929de1894b2b);
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_d2cef615a532796e.BREACHES[level.var_d2cef615a532796e.BREACHES.size] = activity_instance;
  utility::registersharedfunc(#"hash_de066086d926c544", #"hash_89cf90274de1da20", &function_84af973bb1201a35);
  function_442476e85e8c952a();
  activity_instance thread function_37f1891189f3bf13();
}

function function_e41c4c348649ca8d(success) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_d2cef615a532796e.BREACHES = arrayremove(level.var_d2cef615a532796e.BREACHES, activity_instance);
  function_f1d524c5b838ad8d(activity_instance);

  if(isent(activity_instance.ExclusionZone)) {
    exclusion_zones::function_5fc2ac1152c0aa19(activity_instance.ExclusionZone);
  }

  if(activity_instance.var_4e4cc33aab18e735) {
    activity_instance_common::endactivity(activity_instance.var_4e4cc33aab18e735, 1);
  }

  if(activity_instance.subactivity) {
    activity_instance_common::endactivity(activity_instance.subactivity, 0);
  }

  if(activity_instance.missile && !activity_instance.missile.var_cdfee38a78fe4760) {
    if(isDefined(activity_instance.missile.var_f82dd71df52f14e2)) {
      activity_instance.missile.var_f82dd71df52f14e2 freescriptable();
    }
  }

  function_5af99fe2a14decaf(activity_instance);
  function_ed91bc611b0fc0ad(activity_instance);
  function_a174abf94915abf2(activity_instance);
  function_4efedd41374e980f(activity_instance);
}

function private function_37f1891189f3bf13() {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  instance_id = self.id;
  var_a40b7e304c441d3e = [];

  while(true) {
    radius = function_5ef02ff9650ff4f7(self);
    var_a40b7e304c441d3e = function_5713d46873b29625(var_a40b7e304c441d3e);
    playersinradius = getplayersinradius(self.bomborigin, radius, undefined, undefined, var_a40b7e304c441d3e);

    foreach(player in playersinradius) {
      if(!isDefined(player.var_25acb16897ed5cb4[instance_id])) {
        thread function_9ebdacca24ffe1cc(player);
        var_a40b7e304c441d3e[var_a40b7e304c441d3e.size] = player;
      }
    }

    wait 0.1;
  }
}

function private function_9ebdacca24ffe1cc(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  instance_id = self.id;
  function_715070517d42ef2c(player, instance_id);

  if(player.var_25acb16897ed5cb4[instance_id]) {
    br_analytics::function_ac82ba72661fcfd5(self, player, "circle_end");
  }

  player.var_25acb16897ed5cb4[instance_id] = undefined;
}

function private function_715070517d42ef2c(player, instance_id) {
  self endon(#"activity_ended");
  player.var_25acb16897ed5cb4 = player.var_25acb16897ed5cb4 ?? [];
  player.var_25acb16897ed5cb4[instance_id] = 0;

  while(true) {
    wait 0.1;
    isingas = function_f7a0613d888ba72a(self, player.origin);

    if(isingas && !player.var_25acb16897ed5cb4[instance_id]) {
      br_analytics::function_29ad92fb1ce29560(self, player);
      player.var_25acb16897ed5cb4[instance_id] = 1;
      continue;
    }

    if(!isingas && player.var_25acb16897ed5cb4[instance_id]) {
      br_analytics::function_ac82ba72661fcfd5(self, player, "traveled_out");
      player.var_25acb16897ed5cb4[instance_id] = 0;
    }
  }
}

function function_1cb6b6bbdfc6eee7() {
  if(!isDefined(self.var_25acb16897ed5cb4)) {
    return;
  }

  if(isarray(self.var_25acb16897ed5cb4)) {
    return arraycontains(self.var_25acb16897ed5cb4, 1);
  }

  return 0;
}

function private function_bc041d7a3efbfe87(variantname, data) {
  assert(isDefined(game["<dev string:x24>"]));

  if(!isDefined(game["dialog"]["cradle_bomb_" + variantname + "_deploy_in"])) {
    game["dialog"]["cradle_bomb_" + variantname + "_deploy_in"] = data.var_a2ae63c23db6bf77;
    game["dialog"]["cradle_bomb_" + variantname + "_deploy_out"] = data.var_d1b2572df6ee819c;
    game["dialog"]["cradle_bomb_" + variantname + "_explode"] = data.var_5b2f4f6fa4d0824;
    game["dialog"]["cradle_bomb_" + variantname + "_shrink"] = data.var_9897639076eeaa5e;
  }
}

function private function_442476e85e8c952a() {
  activity = self;
  linkedstructs = activity_instance_common::function_c78d8509d1f980d4(activity);

  foreach(struct in linkedstructs) {
    if(struct.script_noteworthy == "missile_impact") {
      activity.bomborigin = struct.origin;
      activity.planeangles = struct.angles;
      break;
    }
  }

  if(!activity.bomborigin) {
    activity.bomborigin = activity_instance_common::function_776ee11e7acc64a5(activity);
  }

  function_b22f8c67a9a13827();
  function_313a7cf1f9f57b8c();
  overridestruct = {};
  overridestruct.droporigin = activity.bomborigin;
  overridestruct.extradata = {
    #planeangles: activity.planeangles, #activity: activity
  };
  overridestruct.var_a4021a4bc7d38fea = &function_8d91dbbe93e5a68b;
  overridestruct.instance = activity;
  level thread namespace_9f3964457e09acb7::function_879c6e5ae52233df("saw_airdrop_bongo_breach_bomb", undefined, undefined, overridestruct);
  activity function_3b34325bd0196234(overridestruct.droporigin, activity.var_332f929de1894b2b.expandradius);
}

function function_8d91dbbe93e5a68b(var_43afd42204b001ce) {
  var_f0754750a1f39494 = getdvarfloat(@ "hash_41bcf809fb894628", 5000);
  instance = var_43afd42204b001ce.instance;
  instance endon(#"hash_3dfecad360ebd2e");
  dist = distance2d(self.startpt, var_43afd42204b001ce.var_838640e7c9cf34be.origin) - var_f0754750a1f39494;
  time = dist / self.speed;
  missileorigin = var_43afd42204b001ce.var_838640e7c9cf34be.origin;
  missileangles = (0, self.angles[1], 0);
  var_c314dc369c906fbd = spawnscriptable(%"saw_scriptable_bongo_cradle_gas_bomb", missileorigin, missileangles);
  var_c314dc369c906fbd.var_43afd42204b001ce = var_43afd42204b001ce;
  instance.var_c314dc369c906fbd = var_c314dc369c906fbd;
  playsoundatpos(var_43afd42204b001ce.var_838640e7c9cf34be.origin + (0, 0, 2500), #"evt_cradle_bomb_incoming_siren_01");
  wait time;
  missileent = spawn("script_model", missileorigin);
  missileent.angles = missileangles;
  missileent setModel("xcomp_veh_sat_mil_bomb_cradle_cannister");
  missileent forcenetfieldhighlod(1);
  instance.missileent = missileent;
  missileent scriptmodelplayanim("saw_mp_veh_mil_bomb_cradle_drop", "missile");
  var_c314dc369c906fbd setscriptablepartstate("missile", "spawn");
  wait getdvarfloat(@ "hash_6a811867f72ad238", 2.98);
  var_c314dc369c906fbd setscriptablepartstate("missile", "explosion");
  var_43afd42204b001ce.extradata.activity thread function_fa389d9b2bb50894();
  missileent waittillmatch(#"missile", #"end");
  var_c314dc369c906fbd setscriptablepartstate("missile", "idle");
  missileent delete();
  level thread function_b11022652c9a2aeb(instance, var_c314dc369c906fbd);
  thread function_cdf9366f6f5e727f(var_c314dc369c906fbd);
  level thread function_6e87e1e26ca721db(var_c314dc369c906fbd, instance);
}

function function_fa389d9b2bb50894() {
  foreach(player in level.players) {
    level thread br_public::brleaderdialogplayer("cradle_bomb_" + self.varianttag + "_explode", player, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_b02370f3ba96e5c0);
  }
}

function function_cbb1956f33ba6bbe() {
  foreach(player in level.players) {
    level thread br_public::brleaderdialogplayer("cradle_bomb_" + self.varianttag + "_shrink", player, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_48e6e6906cd8b872);
  }
}

function function_cdf9366f6f5e727f(var_c314dc369c906fbd) {
  wait getdvarfloat(@ "hash_fd2901a9407ee3da", 15);

  if(var_c314dc369c906fbd) {
    var_c314dc369c906fbd setscriptablepartstate("missile", "idle_nosmoke");
  }
}

function function_9a84162b44bb3b58(missileent, var_c314dc369c906fbd) {
  while(true) {
    if(isDefined(missileent)) {
      sphere(missileent gettagorigin("<dev string:x2b>"), 300, (1, 0, 0));
    }

    if(isDefined(var_c314dc369c906fbd)) {
      sphere(var_c314dc369c906fbd.origin, 100, (1, 1, 0));
    }

    waitframe();
  }
}

function function_f1d524c5b838ad8d(instance) {
  instance notify(#"hash_3dfecad360ebd2e");

  if(instance.missileent) {
    instance.missileent delete();
  }

  if(instance.var_c314dc369c906fbd) {
    instance.var_c314dc369c906fbd freescriptable();
  }
}

function function_6e87e1e26ca721db(missile, instance) {
  level endon(#"game_ended");
  instance endon(#"hash_3dfecad360ebd2e");
  activity = missile.var_43afd42204b001ce.extradata.activity;
  activity.missile = missile;
  origin = missile.origin;
  activity.bomborigin = origin;

  if(activity.var_332f929de1894b2b.initialdelay > 0) {
    wait activity.var_332f929de1894b2b.initialdelay;
  }

  thread function_43bfc9d52782fe78(activity, origin);
  thread function_b33befd305cbb200(activity, origin);
  var_d0c439f946289382 = [{
    #duration: activity.var_332f929de1894b2b.expandtime, #endradius: activity.var_332f929de1894b2b.expandradius, #startradius: activity.var_332f929de1894b2b.initialradius, #endorigin: undefined, #startorigin: origin, #delay: 0
  }];
  activity function_90d51d11ccd2a665(var_d0c439f946289382);
  activity thread callback::callback("bongo_cradle_gas_expanding", {
    #activity: activity
  });
  activity thread function_274e964565c34bd8(origin);
  activity thread function_fef8f1fd08b3b284(origin);
  activity.missile setscriptablepartstate("objective", "hidden");

  if(activity.var_332f929de1894b2b.holdtime > 0) {
    wait activity.var_332f929de1894b2b.holdtime;
  }

  var_5932c214b94df567 = [{
    #duration: activity.var_332f929de1894b2b.shrinktime, #endradius: activity.var_332f929de1894b2b.shrinkradius, #startradius: undefined, #endorigin: undefined, #startorigin: undefined, #delay: 0
  }];
  activity function_cbb1956f33ba6bbe();
  activity function_90d51d11ccd2a665(var_5932c214b94df567);

  if(activity.var_332f929de1894b2b.deletedelay > 0) {
    wait activity.var_332f929de1894b2b.deletedelay;
  }

  activity_instance_common::endactivity(activity, 1);
}

function private function_274e964565c34bd8(origin) {
  activity = self;

  if(activity.var_332f929de1894b2b.lootdelay < 0) {
    return;
  }

  if(activity.var_332f929de1894b2b.lootdelay > 0) {
    wait activity.var_332f929de1894b2b.lootdelay;
  }

  function_28ead9adce9a786e();
  overridestruct = {};
  overridestruct.droporigin = origin;
  overridestruct.dropradius = activity.var_332f929de1894b2b.expandradius * activity.var_332f929de1894b2b.var_3d5b4f6abaacd74c;
  namespace_9f3964457e09acb7::function_879c6e5ae52233df("saw_airdrop_bongo_breach_loot", undefined, undefined, overridestruct);
}

function private function_fef8f1fd08b3b284(origin) {
  activity = self;
  activity.subactivity = activity_instance_common::function_9b387cb1af0d5b4b(self.var_332f929de1894b2b.subactivity, origin, {
    #var_2d9a19e909b50b4e: self.varianttag
  });
  activity thread function_7e8ed3a00c965e09(activity.subactivity);
}

function private function_7e8ed3a00c965e09(subactivity) {
  activity = self;
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");
  subactivity waittill(#"instance_destroyed");
}

function private function_b33befd305cbb200(activity, origin) {
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");
  var_4aa3b8b1237026b7 = function_99a5f7bfb440cb49(origin, activity.var_332f929de1894b2b.expandradius);
  activity.var_4aa3b8b1237026b7 = [];

  foreach(zone in var_4aa3b8b1237026b7) {
    activity.var_4aa3b8b1237026b7[activity.var_4aa3b8b1237026b7.size] = {
      #subzoneindex: zone.subzoneindex, #zoneindex: zone.zoneindex, #origin: zone.midpoint
    };
  }

  activity.var_4aa3b8b1237026b7 = function_628bac9faa9d1e86(activity.var_4aa3b8b1237026b7, origin);
  activity.var_23fcc91a40fbc75f = -1;

  while(true) {
    wait 5;

    if(activity.var_8b752b615d176d4c >= activity.var_332f929de1894b2b.maxspawncount) {
      function_ed91bc611b0fc0ad(activity);
      continue;
    }

    radius = function_5ef02ff9650ff4f7(activity);
    radiussqr = radius * radius;

    for(zoneindex = activity.var_23fcc91a40fbc75f + 1; zoneindex < activity.var_4aa3b8b1237026b7.size; zoneindex++) {
      zone = activity.var_4aa3b8b1237026b7[zoneindex];

      if(distance2dsquared(origin, zone.origin) <= radiussqr) {
        activity.var_23fcc91a40fbc75f++;
        function_695cd9fa39912b71(zone.zoneindex, zone.subzoneindex, activity.var_332f929de1894b2b.var_e6b3b0185b6f0a60);
        continue;
      }

      break;
    }

    for(zoneindex = activity.var_23fcc91a40fbc75f; zoneindex >= 0; zoneindex--) {
      zone = activity.var_4aa3b8b1237026b7[zoneindex];

      if(distance2dsquared(origin, zone.origin) > radiussqr) {
        activity.var_23fcc91a40fbc75f--;
        function_66de01ae9b978030(zone.zoneindex, zone.subzoneindex, activity.var_332f929de1894b2b.var_e6b3b0185b6f0a60);
        continue;
      }

      break;
    }
  }
}

function private function_ed91bc611b0fc0ad(activity) {
  for(zoneindex = 0; zoneindex <= activity.var_23fcc91a40fbc75f; zoneindex++) {
    zone = activity.var_4aa3b8b1237026b7[zoneindex];
    function_66de01ae9b978030(zone.zoneindex, zone.subzoneindex, activity.var_332f929de1894b2b.var_e6b3b0185b6f0a60);
  }

  activity.var_23fcc91a40fbc75f = -1;
}

function private function_695cd9fa39912b71(zoneindex, subzoneindex, var_7575577042108b5c) {
  if(!isDefined(level.var_d2cef615a532796e.var_4aa3b8b1237026b7[zoneindex])) {
    level.var_d2cef615a532796e.var_4aa3b8b1237026b7[zoneindex] = [];
  }

  if(!isDefined(level.var_d2cef615a532796e.var_4aa3b8b1237026b7[zoneindex][subzoneindex])) {
    level.var_d2cef615a532796e.var_4aa3b8b1237026b7[zoneindex][subzoneindex] = 0;
  }

  level.var_d2cef615a532796e.var_4aa3b8b1237026b7[zoneindex][subzoneindex]++;

  if(level.var_d2cef615a532796e.var_4aa3b8b1237026b7[zoneindex][subzoneindex] == 1) {
    function_2a814d41ec6b9609(zoneindex, #"Dirty", 1);
    function_5866063fb64cf1a9(zoneindex, subzoneindex, var_7575577042108b5c, 1);
  }
}

function private function_66de01ae9b978030(zoneindex, subzoneindex, var_7575577042108b5c) {
  level.var_d2cef615a532796e.var_4aa3b8b1237026b7[zoneindex][subzoneindex]--;

  if(level.var_d2cef615a532796e.var_4aa3b8b1237026b7[zoneindex][subzoneindex] == 0) {
    level.var_d2cef615a532796e.var_4aa3b8b1237026b7[zoneindex][subzoneindex] = undefined;

    if(level.var_d2cef615a532796e.var_4aa3b8b1237026b7[zoneindex].size == 0) {
      level.var_d2cef615a532796e.var_4aa3b8b1237026b7[zoneindex] = undefined;
    }

    function_2a814d41ec6b9609(zoneindex, #"Dirty", 1);
    function_5866063fb64cf1a9(zoneindex, subzoneindex, var_7575577042108b5c, 0);
  }
}

function private function_5ef02ff9650ff4f7(activity) {
  if(!isent(activity.ExclusionZone)) {
    return 0;
  }

  return activity.ExclusionZone function_465f674722f8d216()[0] / 2;
}

function private function_90d51d11ccd2a665(var_197421b6977f634a) {
  activity = self;

  for(i = 0; i < var_197421b6977f634a.size; i++) {
    step = var_197421b6977f634a[i];

    if(step.delay) {
      wait step.delay;
    }

    if(!activity.ExclusionZone) {
      origin = utility::drop_to_ground(step.startorigin);
      dimensions = step.startradius * 2;
      var_e57a27720b8d6564 = exclusion_zones::function_13326ea977bfb539(origin, (dimensions, dimensions, dimensions), (0, 0, 0), 1, 1, 2);
      zone = level.exclusionzones[var_e57a27720b8d6564];
      activity.ExclusionZone = zone;
      activity function_aea7d613892bf90a(origin, step.startradius);
    }

    if(step.endradius) {
      if(isent(activity.ExclusionZone)) {
        dimensions = step.endradius * 2;
        activity.ExclusionZone exclusion_zones::function_a1a887e23f767ba0((dimensions, dimensions, dimensions), step.duration);
      }

      activity function_cc7ebc129d0563c4(activity.missile.origin, step.endradius, step.duration);
    } else {
      activity function_3b34325bd0196234(step.endorigin, int(function_5ef02ff9650ff4f7(activity)));
      endorigin = utility::drop_to_ground(step.endorigin);

      if(step.startorigin) {
        startorigin = utility::drop_to_ground(step.startorigin);
        activity.ExclusionZone function_640eed49e718161c(startorigin);
      }

      activity.ExclusionZone function_640eed49e718161c(endorigin, undefined, undefined, step.duration);
      activity function_cc7ebc129d0563c4(endorigin, int(function_5ef02ff9650ff4f7(activity)), step.duration);
    }

    if(step.duration) {
      wait step.duration;
    }

    activity.var_a03b7ed01cec5479 game_utility::questcircle_delete();
  }
}

function function_3b34325bd0196234(origin, radius) {
  if(!isDefined(self.var_a03b7ed01cec5479)) {
    self.var_a03b7ed01cec5479 = {};
  }

  self.var_a03b7ed01cec5479 game_utility::questcircle_delete();
  self.var_a03b7ed01cec5479 game_utility::questcircle_create("Danger_Bongo", origin, radius);
  self.var_a03b7ed01cec5479 game_utility::questcircle_showtoall();
}

function function_aea7d613892bf90a(origin, radius) {
  if(!isDefined(self.var_6ca527a6bd36f7db)) {
    self.var_6ca527a6bd36f7db = {};
  }

  self.var_6ca527a6bd36f7db game_utility::questcircle_delete();
  self.var_6ca527a6bd36f7db game_utility::questcircle_create("Breach_Bongo", origin, radius);
  self.var_6ca527a6bd36f7db game_utility::questcircle_showtoall();
}

function function_cc7ebc129d0563c4(neworigin, newradius, time) {
  if(!self.var_6ca527a6bd36f7db game_utility::function_985c90b550503e0d()) {
    return;
  }

  self.var_6ca527a6bd36f7db game_utility::function_46937702faf2b20d(neworigin, newradius, time);
}

function function_a174abf94915abf2(activity_instance) {
  if(activity_instance.var_a03b7ed01cec5479) {
    activity_instance.var_a03b7ed01cec5479 game_utility::questcircle_delete();
  }

  if(activity_instance.var_6ca527a6bd36f7db) {
    activity_instance.var_6ca527a6bd36f7db game_utility::questcircle_delete();
  }
}

function private function_313a7cf1f9f57b8c() {
  origin = self.bomborigin;
  var_6e764a089bb0c23c = self.var_332f929de1894b2b.expandradius;

  foreach(player in level.players) {
    if(distance2dsquared(player.origin, origin) <= var_6e764a089bb0c23c * var_6e764a089bb0c23c) {
      player thread hud_message::showsplash("br_bongo_cradle_breach_imminent");
      continue;
    }

    player thread hud_message::showsplash("br_bongo_killstreak_used_cradle_breach");
  }
}

function private function_b22f8c67a9a13827() {
  origin = self.bomborigin;
  var_6e764a089bb0c23c = self.var_332f929de1894b2b.expandradius;

  foreach(player in level.players) {
    if(distance2dsquared(player.origin, origin) <= var_6e764a089bb0c23c * var_6e764a089bb0c23c) {
      level thread br_public::brleaderdialogplayer("cradle_bomb_" + self.varianttag + "_deploy_in", player, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_201382d17e68756b);
      continue;
    }

    level thread br_public::brleaderdialogplayer("cradle_bomb_" + self.varianttag + "_deploy_out", player, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_8daaf566ed85d298);
  }
}

function private function_28ead9adce9a786e() {
  foreach(player in level.players) {
    player thread hud_message::showsplash("br_bongo_cradle_breach_crate_drop");
  }
}

function private function_43bfc9d52782fe78(activity, origin) {
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");
  activity.var_90cd6e84850a0668 = br_gametype_bongo::function_bbe3d6cf9ddda498(origin, activity.var_332f929de1894b2b.expandradius);
  activity.var_90cd6e84850a0668 = function_628bac9faa9d1e86(activity.var_90cd6e84850a0668, origin);
  activity.var_b7843ba8e3cf7eb6 = -1;

  while(true) {
    wait 5;
    radius = function_5ef02ff9650ff4f7(activity);
    radiussqr = radius * radius;

    for(cacheindex = activity.var_b7843ba8e3cf7eb6 + 1; cacheindex < activity.var_90cd6e84850a0668.size; cacheindex++) {
      cache = activity.var_90cd6e84850a0668[cacheindex];

      if(distance2dsquared(origin, cache.origin) <= radiussqr) {
        activity.var_b7843ba8e3cf7eb6++;
        function_e5e54b4110a6b8c(cache);
        continue;
      }

      break;
    }

    for(cacheindex = activity.var_b7843ba8e3cf7eb6; cacheindex >= 0; cacheindex--) {
      cache = activity.var_90cd6e84850a0668[cacheindex];

      if(distance2dsquared(origin, cache.origin) > radiussqr) {
        activity.var_b7843ba8e3cf7eb6--;
        cache thread function_d27a2e72415f2267(cache, 10);
        continue;
      }

      break;
    }
  }
}

function private function_5af99fe2a14decaf(activity) {
  for(cacheindex = 0; cacheindex <= activity.var_b7843ba8e3cf7eb6; cacheindex++) {
    thread function_d27a2e72415f2267(activity.var_90cd6e84850a0668[cacheindex], 10);
  }
}

function private function_d27a2e72415f2267(cache, delay) {
  if(delay > 0) {
    wait delay;
  }

  cache.var_21eb0442f7d3aeff--;

  if(cache.var_21eb0442f7d3aeff == 0) {
    br_gametype_bongo::function_d27a2e72415f2267(cache);
  }
}

function private function_e5e54b4110a6b8c(cache) {
  cache.var_21eb0442f7d3aeff = (cache.var_21eb0442f7d3aeff ?? 0) + 1;

  if(cache.var_21eb0442f7d3aeff == 1) {
    br_gametype_bongo::function_e5e54b4110a6b8c(cache);
  }
}

function function_84af973bb1201a35(origin) {
  foreach(var_74f850efacc4604a in level.var_d2cef615a532796e.BREACHES) {
    if(function_f7a0613d888ba72a(var_74f850efacc4604a, origin)) {
      return true;
    }
  }

  return false;
}

function private function_f7a0613d888ba72a(activity, origin) {
  if(!activity.bomborigin) {
    return false;
  }

  radius = function_5ef02ff9650ff4f7(activity);
  radiussqr = radius * radius;
  return distance2dsquared(origin, activity.bomborigin) <= radiussqr;
}

function private function_10046dedb4ec9f21(agent, requestid, spawndata) {
  requesttags = function_f92267986b091ba3(requestid);

  if(arrayintersection(requesttags, level.var_d2cef615a532796e.tags).size > 0) {
    level.var_d2cef615a532796e.zombies[level.var_d2cef615a532796e.zombies.size] = agent;
    var_41f9287c4987add7 = function_9b649316adcccbaa(requestid);
    agent function_fa32376aaa88a7a2(var_41f9287c4987add7.origin, var_41f9287c4987add7.radius * 1.5);

    if(!isDefined(agent.var_4e488c422f5bc60a)) {
      agent.var_4e488c422f5bc60a = spawnStruct();
    }

    agent.var_4e488c422f5bc60a.context = "Cradle_Gas_Pocket";
    agent.var_4e488c422f5bc60a.var_bbe3aed0773ca621 = requestid;
    agent.var_4e488c422f5bc60a.encounter = var_41f9287c4987add7.encounterbundle;
    agent.var_4e488c422f5bc60a.var_42c6f8c34f383f4f = var_41f9287c4987add7.var_f05db2e05804484d;
    agent.var_4e488c422f5bc60a.var_1b499234b1c34b81 = var_41f9287c4987add7.var_b7cabcb75223b342;
    var_d5f28e79ca7a9bf7 = function_f43e8ce0a8bd27e(agent);
    agent utility::callsharedfunc(#"zombie_utils", #"setmovespeed", var_d5f28e79ca7a9bf7.var_332f929de1894b2b.var_3583b8fc5ee89f90, "bongo", 1000);

    if(var_d5f28e79ca7a9bf7) {
      namespace_5c4d20478f7c27fb::function_ea8a208a766d0524(requestid, var_d5f28e79ca7a9bf7, agent, spawndata);
      var_d5f28e79ca7a9bf7.var_8b752b615d176d4c++;

      if(var_d5f28e79ca7a9bf7.var_8b752b615d176d4c >= var_d5f28e79ca7a9bf7.var_332f929de1894b2b.maxspawncount) {
        function_ed91bc611b0fc0ad(var_d5f28e79ca7a9bf7);
      }
    }
  }
}

function function_f43e8ce0a8bd27e(agent) {
  mindistancesq = undefined;
  var_b25d88bdb5511f10 = undefined;

  foreach(BREACH in level.var_d2cef615a532796e.BREACHES) {
    var_4b946e03cf244ca6 = distance2dsquared(activity_instance_common::function_776ee11e7acc64a5(BREACH), agent.origin);

    if(!mindistancesq || var_4b946e03cf244ca6 < mindistancesq) {
      mindistancesq = var_4b946e03cf244ca6;
      var_b25d88bdb5511f10 = BREACH;
    }
  }

  return var_b25d88bdb5511f10;
}

function private function_320d95ba9b1b0dc0() {
  level endon(#"game_ended");
  ai_spawn_director::function_c83497dcedebe189(&function_10046dedb4ec9f21);
  var_db3b86ebbb740004 = 0;

  while(true) {
    waitframe();

    if(level.var_d2cef615a532796e.zombies.size == 0) {
      continue;
    }

    if(var_db3b86ebbb740004 >= level.var_d2cef615a532796e.zombies.size) {
      var_db3b86ebbb740004 = 0;
    }

    key = getarraykey(level.var_d2cef615a532796e.zombies, var_db3b86ebbb740004);
    zombie = level.var_d2cef615a532796e.zombies[key];
    var_db3b86ebbb740004++;

    if(zombie) {
      var_d5f28e79ca7a9bf7 = function_f43e8ce0a8bd27e(zombie);

      if(!isalive(zombie)) {
        if(var_d5f28e79ca7a9bf7) {
          var_d5f28e79ca7a9bf7.var_8b752b615d176d4c--;
        }

        level.var_d2cef615a532796e.zombies = arrayremove(level.var_d2cef615a532796e.zombies, zombie);
        continue;
      }

      isingas = function_f7a0613d888ba72a(var_d5f28e79ca7a9bf7, zombie.origin);

      if(!isingas) {
        if(var_d5f28e79ca7a9bf7) {
          var_d5f28e79ca7a9bf7.var_8b752b615d176d4c--;
        }

        level.var_d2cef615a532796e.zombies = arrayremove(level.var_d2cef615a532796e.zombies, zombie);
        thread function_3484541122a4a6c0(zombie, (level.var_d2cef615a532796e.var_b4dd4140901ffcd5 ?? 0) + randomfloat(level.var_d2cef615a532796e.var_ca7ec6d2c1b114b5 ?? 0));
      }
    }
  }
}

function private function_3484541122a4a6c0(zombie, delay) {
  zombie endon(#"death");
  wait delay;

  if(zombie) {
    zombie.dontdroploot = 1;
    nuke::function_6c5906115e825d8f(zombie.origin, [zombie], undefined, 1);
  }
}

function private function_b11022652c9a2aeb(instance, var_c314dc369c906fbd) {
  if(getdvarint(@ "hash_c5085d962fc09b33", 0) == 1) {
    var_ca9e31c5e73400d5 = 4;
    forward_offset = -20;
    var_aaae6adc893460f8 = 20;
    var_1a7923a185517b2c = 50;
    offsetvector = anglesToForward(var_c314dc369c906fbd.angles) * forward_offset;
    missileorigin = var_c314dc369c906fbd.origin + offsetvector;
    instance.var_cf145135bade3224 = [];
    prefab_brushmodel = getEnt("care_package_col", #targetname);

    for(i = 0; i < var_ca9e31c5e73400d5; i++) {
      zoffset = var_aaae6adc893460f8 + i * var_1a7923a185517b2c;
      crateorigin = missileorigin + (0, 0, zoffset);
      model = spawn("script_model", crateorigin);
      model clonebrushmodeltoscriptmodel(prefab_brushmodel);
      instance.var_cf145135bade3224[instance.var_cf145135bade3224.size] = model;
    }
  }
}

function private function_4efedd41374e980f(instance) {
  foreach(crate in instance.var_cf145135bade3224 ?? []) {
    crate delete();
  }
}

function function_6b55e61a6a40a145() {
  if(getdvarint(@ "hash_bf1bd61324c0bdee", 0) == 0) {
    return;
  }

  utility::flag_wait("<dev string:x34>");
  structs = utility::getStructArray("<dev string:x4e>", "<dev string:x5d>");
  level waittill(#"player_spawned", player);

  if(!player isnoclip()) {
    player noclip();
  }

  index = 0;
  level.var_c9764533bda9b073 = spawn("<dev string:x6f>", (0, 0, 0));
  level.var_c9764533bda9b073.angles = (0, 0, 0);
  level.var_c9764533bda9b073 setModel("<dev string:x7c>");
  level.var_c9764533bda9b073 scriptmodelplayanim("<dev string:x9e>", "<dev string:xbe>");

  while(true) {
    struct = structs[index];

    if(!struct.angles) {
      struct.angles = (0, 0, 0);
    }

    offset = (-500, 0, 500);
    org = struct.origin + offset;
    angles = vectortoangles(struct.origin - org);
    player setOrigin(org);
    player setplayerangles(angles);
    level.var_c9764533bda9b073.origin = struct.origin;
    level.var_c9764533bda9b073.angles = struct.angles;

    while(getdvarint(@ "hash_68c6fd8dd0e36273", 0) == 0) {
      sphere(struct.origin, 50, (0, 1, 0), 1, 1);
      print3d(struct.origin, index + "<dev string:xc6>" + structs.size - 1 + "<dev string:xca>" + struct.origin, (1, 1, 0));
      waitframe();
    }

    setDvar(@ "hash_68c6fd8dd0e36273", 0);
    index++;

    if(index >= structs.size) {
      index = 0;
    }
  }
}

# /