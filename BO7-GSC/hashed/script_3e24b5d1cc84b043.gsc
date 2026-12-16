/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e24b5d1cc84b043.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_53d999e26576a580;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\mp\br\gametypes\br_scavenger_quest.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_bb4df4c71dc18989;

function private autoexec __init__system__() {
  system::register(#"hash_7ea368be11665718", [#"hash_df54e8756799f66b", #"activity_common"], &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_CONTRACT_SCAVENGER", &activity_type_init);
}

function activity_type_init() {
  if(getdvarint(@ "hash_b926ccf331ba89aa", 0)) {
    return;
  }

  activity_common::function_944074f3079c1d4e("BR_CONTRACT_SCAVENGER", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_SCAVENGER", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_SCAVENGER", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_SCAVENGER", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "BR_CONTRACT_SCAVENGER");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_5c4d20478f7c27fb::function_d0dded8c467ac5dd, "BR_CONTRACT_SCAVENGER");
  activity_common::function_2dd4f07fa5c3e911("BRTimerExpired", &function_6ca2703d7c97d1d1, "BR_CONTRACT_SCAVENGER");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerKilledMoment", &function_3f4f9b3681c2e16a, "BR_CONTRACT_SCAVENGER");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerEnterGulagMoment", &function_4d150c2d49c299f5, "BR_CONTRACT_SCAVENGER");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerRespawnedMoment", &function_b27b4627b8d08f61, "BR_CONTRACT_SCAVENGER");
  activity_common::function_2dd4f07fa5c3e911("BRCircleTick", &function_3e863740a88dd75d, "BR_CONTRACT_SCAVENGER");

  if(level.var_e4594d201dbdb749.size > 0) {
    br_scavenger_quest::function_d61b29ded0232e9c(level.var_e4594d201dbdb749);
  }
}

function function_bc041d7a3efbfe87(variantname, data) {
  assert(isDefined(game["<dev string:x24>"]));

  if(!isDefined(game["dialog"]["scavenger_" + variantname + "_missionstart"])) {
    game["dialog"]["scavenger_" + variantname + "_missionstart"] = data.startvo;
    game["dialog"]["scavenger_" + variantname + "_onesecured"] = data.var_5b816b267e83fe3a;
    game["dialog"]["scavenger_" + variantname + "_twosecured"] = data.var_e34eeb7a92780338;
    game["dialog"]["scavenger_" + variantname + "_missioncomplete"] = data.missioncompletevo;
    game["dialog"]["scavenger_" + variantname + "_timeout"] = data.timeoutvo;
    game["dialog"]["scavenger_" + variantname + "_circle_fail"] = data.var_7996b2d5b768cfd1;
  }
}

function activity_setup() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  function_bc041d7a3efbfe87(self.varianttag, self.var_332f929de1894b2b);
  var_23bb53db4c5cf9c5 = function_b9dbee94704376a1();

  if(var_23bb53db4c5cf9c5) {
    activity_instance_common::function_46135a69bddfec2c(self);
    return;
  }

  activity_instance_common::function_9aeeabe50fc9cc3e(self);
}

function activity_begin() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.collected = 0;
  namespace_5c4d20478f7c27fb::function_3fbbc67df36be7bb(self.var_332f929de1894b2b.contracttime);
  namespace_5c4d20478f7c27fb::function_951f899c3ca23364(0);
  level thread br_public::brleaderdialogteam("scavenger_" + self.varianttag + "_missionstart", self.team, 1, 1, undefined, self.var_332f929de1894b2b.var_5486d2d12b5e3459, undefined, 1);
  function_ff06c9e4c3f27546(0);
  params = spawnStruct();
  params.distance = self.totaldistance;
  namespace_5c4d20478f7c27fb::function_7ffcc3c218aece5c(params);
}

function activity_ended() {
  self endon(#"instance_destroyed");
  succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);
  function_43338666a05dba95(succeeded);
  function_4a3a5687938a4731();
}

function function_d4acef179eb9f9b2() {
  activity = self;
  activity endon(#"instance_destroyed");

  foreach(cache in activity.cachedata) {
    if(isDefined(cache.objectiveiconid)) {
      cache br_contract_manager::deletequestobjicon();
    }
  }
}

function function_43338666a05dba95(succeeded) {
  rewards = undefined;

  if(succeeded) {
    self.endstate = "Win";
    rewards = function_de5caf54c3212239();
  }

  namespace_5c4d20478f7c27fb::endcontract(succeeded, rewards, self.endstate);
}

function function_de5caf54c3212239() {
  node = self.cachedata[self.cachedata.size - 1].cachenode;
  rewards = br_contract_manager::function_83f627106ef43736(self.var_332f929de1894b2b.rewardgroup, node);
  return rewards;
}

function function_4a3a5687938a4731() {
  foreach(cache in self.cachedata) {
    if(!cache.collected && isDefined(cache.cacheentity)) {
      cache.cacheentity function_7653c765b6c7b815();

      if(self.var_332f929de1894b2b.var_49641b3ede16b76e > 0) {
        cache.cacheentity utility::delaycallendon(self.var_332f929de1894b2b.var_49641b3ede16b76e, "death", &delete);
        continue;
      }

      cache.cacheentity delete();
    }
  }
}

function function_3f4f9b3681c2e16a(params) {
  if(activity_participation::function_e7fc1202ac164928(self, params.victim)) {
    if(!namespace_5c4d20478f7c27fb::function_79f1eba39959ffed(self)) {
      self.endstate = "Killed";
      activity_instance_common::endactivity(self, 0);
    }
  }
}

function function_4d150c2d49c299f5(params) {
  player = params.player;

  if(activity_participation::function_e7fc1202ac164928(self, player)) {
    foreach(cacheobj in self.cachedata) {
      if(isDefined(cacheobj.objectiveiconid)) {
        cacheobj br_contract_manager::hidequestobjiconfromplayer(player);
      }
    }
  }
}

function function_b27b4627b8d08f61(params) {
  player = params.player;

  if(activity_participation::function_e7fc1202ac164928(self, player)) {
    foreach(cacheobj in self.cachedata) {
      if(isDefined(cacheobj.objectiveiconid)) {
        cacheobj br_contract_manager::showquestobjicontoplayer(player);
      }
    }
  }
}

function function_3e863740a88dd75d(params) {
  if(self.var_b6c5eeeebd9383f5) {
    return;
  }

  foreach(cache in self.cachedata) {
    if(!cache.collected && isDefined(cache.cacheentity)) {
      if(!br_circle_util::ispointindangercircle(cache.cacheentity.origin, level.var_ea96217a33eb6457)) {
        if(!isDefined(cache.cacheentity.var_145290aab5fc9cca)) {
          cache.cacheentity.var_145290aab5fc9cca = gettime() + utility::function_4b74c15943231980(self.var_332f929de1894b2b.var_7534fb724afd7b91);
        }

        if(gettime() >= cache.cacheentity.var_145290aab5fc9cca) {
          level thread br_public::brleaderdialogteam("scavenger_" + self.varianttag + "_circle_fail", self.team, 1, 1, undefined, self.var_332f929de1894b2b.var_bddea2f4a049fb25, undefined, 1);
          self.var_b6c5eeeebd9383f5 = 1;
          self.endstate = "Circle";
          activity_instance_common::endactivity(self, 0);
          return;
        }
      }
    }
  }
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}

function function_6ca2703d7c97d1d1(var_8fb6571535ac1544) {
  activity = self;
  player_list = var_8fb6571535ac1544.playerlist;
  level thread br_public::brleaderdialogteam("scavenger_" + self.varianttag + "_timeout", self.team, 1, 1, undefined, self.var_332f929de1894b2b.var_2b503cef95d417ea, undefined, 1);
  self.endstate = "Time";
  activity_instance_common::endactivity(activity, 0);
}

function function_b9dbee94704376a1() {
  if(!isDefined(self.cachedata)) {
    self.cachedata = [];
  }

  if(!isDefined(self.cachescollected)) {
    self.cachescollected = 0;
  }

  bestcaches = function_4a6cfc43287c4d0e();

  if(!isDefined(bestcaches)) {
    return false;
  }

  self.totaldistance = distance2d(self.var_441d26d05f86b224, bestcaches[0].origin);

  for(i = 0; i < self.var_332f929de1894b2b.cachespawncount; i++) {
    self.cachedata[i] = spawnStruct();
    self.cachedata[i].cachenode = bestcaches[i];
    self.cachedata[i].collected = 0;

    if(!isDefined(self.cachedata[i].cachenode)) {
      self.cachedata = undefined;
      return false;
    }

    if(bestcaches[i + 1]) {
      self.totaldistance += distance2d(bestcaches[i].origin, bestcaches[i + 1].origin);
    }

    disablelootspawnpoint(self.cachedata[i].cachenode.index);
  }

  return true;
}

function function_4a6cfc43287c4d0e() {
  searchorigin = self.var_1103806baee402d5;
  locations = getunusedlootcachepoints(searchorigin, self.var_332f929de1894b2b.var_969fe1df0f49bfbb, self.var_332f929de1894b2b.var_aad0bb484dd85e49, 1);

  if(!isDefined(locations) || locations.size < self.var_332f929de1894b2b.cachespawncount) {
    return;
  }

  return br_scavenger_quest::function_4877939499134596(searchorigin, self.var_332f929de1894b2b, locations);
}

function function_ff06c9e4c3f27546(cacheindex) {
  activity = self;
  cachedata = activity.cachedata[cacheindex];
  cachenode = cachedata.cachenode;
  cachedata.cacheentity = activity spawnscavengerlootcache(cachenode.origin, cachenode.angles);
  cachedata br_contract_manager::createquestobjicon("ui_mp_br_mapmenu_icon_scavengerhunt_objective", "current", undefined, self);
  objectiveid = cachedata.objectiveiconid;
  objective_removeallfrommask(objectiveid);
  objective_onentity(objectiveid, cachedata.cacheentity);
  objective_setzoffset(objectiveid, 65);
  activity namespace_5c4d20478f7c27fb::function_87a015bf03f9d1f6(objectiveid);
}

function spawnscavengerlootcache(inorigin, inangles) {
  cacheentity = spawn("script_model", inorigin);
  cacheentity.angles = inangles;
  cacheentity setModel("military_loot_crate_01_br_scavenger_01");
  cacheentity setscriptablepartstate("body", "scavenger_closed");
  cacheentity common_cache::function_e35d5e97bd22367(&scavengerlootcacheused);
  cacheentity.activity = self;
  thread function_4db08f00bd40d49b(cacheentity);
  return cacheentity;
}

function function_4db08f00bd40d49b(cacheentity) {
  activity = self;
  activity endon(#"instance_destroyed");
  level endon(#"game_ended");
  cacheentity endon(#"death");
  cacheentity function_7653c765b6c7b815();

  while(true) {
    var_88b519152b97f56a = undefined;
    playerlist = activity_instance_common::function_4225efca86f0dea9(activity);

    foreach(player in playerlist) {
      if(!isDefined(var_88b519152b97f56a)) {
        var_88b519152b97f56a = player;
      }

      cacheentity enablescriptableplayeruse(player);
    }

    assert(isDefined(var_88b519152b97f56a), "<dev string:x2b>");

    if(!var_88b519152b97f56a) {
      break;
    }

    cacheentity setotherent(var_88b519152b97f56a);
    var_88b519152b97f56a waittill(#"disconnect");
  }
}

function scavengerlootcacheused(instance, part, state, player, bautouse, usestring) {
  var_ef091d37dff54373 = instance;
  cacheentity = var_ef091d37dff54373.entity;

  if(state == "scavenger_closed" && isDefined(cacheentity)) {
    activity = cacheentity.activity;
    assert(isDefined(activity), "<dev string:x5f>");
    var_ef091d37dff54373 setscriptablepartstate("body", "scavenger_opening");
    activity.collected++;

    if(activity.collected == 1) {
      cachename = "br_quest_scav_one";
    } else if(activity.collected == 2) {
      cachename = "br_quest_scav_two";
    } else {
      cachename = "br_quest_scav_three";
    }

    var_6f68cf2038d00f4c = common_cache::function_73fc13f2febd3a2(cachename);

    if(isDefined(var_6f68cf2038d00f4c.spawnlistname) && isDefined(var_6f68cf2038d00f4c.spawncount)) {
      common_cache::fillcontentsfromlist(var_ef091d37dff54373, var_6f68cf2038d00f4c.spawnlistname, var_6f68cf2038d00f4c.spawncount);
    }

    common_cache::function_871f547a119801cc(var_ef091d37dff54373, player, undefined, 1);
    cachedata = undefined;

    foreach(cacheobj in activity.cachedata) {
      if(cacheobj.cacheentity == instance.entity) {
        cachedata = cacheobj;
      }
    }

    if(isDefined(cachedata)) {
      cachedata.collected = 1;
      cachedata br_contract_manager::deletequestobjicon();
      cachedata.objectiveiconid = undefined;
    }

    activity namespace_5c4d20478f7c27fb::function_951f899c3ca23364(activity.collected);

    if(activity.collected < activity.var_332f929de1894b2b.cachespawncount) {
      if(activity.collected == 1) {
        level thread br_public::brleaderdialogteam("scavenger_" + activity.varianttag + "_onesecured", activity.team, 1, 1, undefined, activity.var_332f929de1894b2b.var_c0d671bf31af347e, undefined, 1);
      } else if(activity.collected == 2) {
        level thread br_public::brleaderdialogteam("scavenger_" + activity.varianttag + "_twosecured", activity.team, 1, 1, undefined, activity.var_332f929de1894b2b.var_d5db524aecc11074, undefined, 1);
      }

      if(activity.var_332f929de1894b2b.timebonus > 0) {
        activity namespace_5c4d20478f7c27fb::function_3a67c27d33cb206c(activity.var_332f929de1894b2b.timebonus);
      }

      activity function_ff06c9e4c3f27546(activity.collected);
    } else {
      level thread br_public::brleaderdialogteam("scavenger_" + activity.varianttag + "_missioncomplete", activity.team, 1, 1, undefined, activity.var_332f929de1894b2b.var_601fcc20770ed644, undefined, 1);
      activity_instance_common::endactivity(activity, 1);
    }

    cacheentity utility::delaycallendon(5, "death", &delete);
  }
}