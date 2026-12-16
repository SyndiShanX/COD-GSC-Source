/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_66f362960ebc7f3c.gsc
**********************************************/

#using script_1284b3cfbb3c5dff;
#using script_16ea1b94f0f381b3;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_4826e8d989e9435b;
#using script_53c2c322b3861114;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using script_60cd1c57e94be8d7;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using script_6c127c3e52a25f42;
#using scripts\common\spatial_zone_container.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using script_f3a280c3232484d;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_ai;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_spawn;
#using scripts\common\weapon;
#using scripts\mp\emp_debuff;
#using scripts\mp\equipment\at_mine;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\entity;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\squad_utility;
#using scripts\mp\utility\trigger;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\activities\ob_activity_vo_utility;
#using scripts\ob\ob_soldier_util;

#namespace namespace_b09c1e47bbd8a8c4;

function private autoexec __init__system__() {
  system::register(#"hash_60c6610745911dfb", #"activity_common", &function_ea5e8f08d5ad673b, undefined);
}

function private function_ea5e8f08d5ad673b() {
  activity_common::registeractivitytype("REV_OB_RUSH", &function_8bd87e56bcc268ec);
}

function function_8bd87e56bcc268ec() {
  activity_common::function_944074f3079c1d4e("REV_OB_RUSH", 0, &function_63987aa2afa90196);
  activity_common::function_944074f3079c1d4e("REV_OB_RUSH", 1, &function_8da68a143626a71e);
  activity_common::function_944074f3079c1d4e("REV_OB_RUSH", 2, &function_97a6e7286df4a34a);
  activity_common::function_944074f3079c1d4e("REV_OB_RUSH", 3, &function_464ea76950643345);
  activity_common::function_944074f3079c1d4e("REV_OB_RUSH", 4, &function_2ab19b4050f2daa8);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_5a4a8ef6d1c1e628, "REV_OB_RUSH");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_d183f3337a05ec08, "REV_OB_RUSH");
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_5be42cb831f8899e, "REV_OB_RUSH");
  utility::registersharedfunc(#"hash_f233d38fe7a838b9", #"hash_ca89108500931062", &function_ab4bd54e8d6bdd56);
  utility::registersharedfunc(#"hash_f233d38fe7a838b9", #"hash_21865e91bbe91f42", &function_8ad5ad04a4fb83ec);
  utility::registersharedfunc(#"hash_f233d38fe7a838b9", #"hash_9b8883333137f592", &function_d98c440afd38b20);
  utility::registersharedfunc(#"hash_f233d38fe7a838b9", #"playapproachconvoyvo", &function_c3a1d427fbaa5929);
  utility::registersharedfunc(#"hash_f233d38fe7a838b9", #"playengagevo", &function_fe68b6c682b5f13c);
  utility::registersharedfunc(#"hash_f233d38fe7a838b9", #"onplayerleftactivity", &function_163e42f49383891a);
  utility::registersharedfunc(#"hash_f233d38fe7a838b9", #"hash_e74a4c4cb94d0ad0", &function_babd34fe09dc1bdc);
  utility::registersharedfunc(#"hash_f233d38fe7a838b9", #"hash_a3a16920ec351b48", &namespace_10644456bd81b45c::function_5ff6eedd0b208f48);

  level thread function_516bf0602f9e6263();
}

function function_63987aa2afa90196() {
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_a0646ea679e6a7ef = [];
  self.var_4f13b854ede001b3 = [];
  self.var_8dddd9255c93bd16 = [];
  self.var_24bfbee1af3220e3 = undefined;
  self.var_78caec392fac8c05 = [];
  self.spawned_vehicles = [];
  self.agents = [];
  self.mines = [];
  self.var_4555610f800bc20b = ["karm", "mars"];
  self.var_7434362e69f8b46a = ["anti", "oney"];
  var_cd4ed064026bcc5b = getnoentvolumearray(self.varianttag + "_goal", #targetname);
  assert(var_cd4ed064026bcc5b.size > 0, "<dev string:x24>");
  self.goal = var_cd4ed064026bcc5b[0];
  var_dfce50cd1d4ede3c = getnoentvolumearray(self.varianttag + "_disarm", #targetname);
  assert(var_dfce50cd1d4ede3c.size > 0, "<dev string:x41>");
  self.var_951fd8a983eac4a7 = var_dfce50cd1d4ede3c[0];
  var_569d7180897c82cc = utility::getStructArray(self.varianttag + "_vehicle_spawn", "targetname");
  assert(var_569d7180897c82cc.size > 0, "<dev string:x66>");
  self.var_214f8165eafac1d6 = var_569d7180897c82cc[0];
  self.var_141f38084f128fbe = utility::getStruct(self.varianttag + "_link");
  function_65c524279eb4eb6b(activityvariantdefinition);

  if(self.var_141f38084f128fbe) {
    thread function_3e52e23bd090bfb5();
  }

  self.var_9b040b9c079e0aed = "sg_" + self.varianttag;

  if(!isDefined(function_ff2498f19618e5fa(self.var_9b040b9c079e0aed))) {
    stealthinitgroup(self.var_9b040b9c079e0aed);
  }

  spatial_zone_container::function_11cd1f1428a0af78(0, &function_2ea6d063a94e7036);
  function_9a6506ba2f9fef9c();

  if(!self.var_83e013bcaf310285) {
    return;
  }

  self.var_2ceffa90a800662c.minspeed = self.var_83e013bcaf310285 vehicle_gettopspeedforward() * self.var_2ceffa90a800662c.var_b7ab4eabcb1704f0;
  self.var_2ceffa90a800662c.var_b1532353f6f699d7 = 25000000;
  self.var_2ceffa90a800662c.is_in_vehicle = 0;
  self.var_b3add07fb724137e = utility::getStructArray(self.varianttag + "_roadblock", "script_noteworthy");
  self.var_2ceffa90a800662c.var_6aad71e9d7d3a33a = 0;
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_8da68a143626a71e() {
  thread function_4cfe3fe4281b4f78();
  thread function_7662b641adc4081();
  thread function_dd64f3c898af888d();
  thread function_8eb6f685a87b8cac();

  thread function_8eeb50e8ea4082ae("<dev string:x97>", 5, (1, 1, 0));
}

function function_97a6e7286df4a34a() {}

function function_42d952d1294c7f02(success) {
  if(success) {
    namespace_9085ae059032a84f::updateprogress(1, self);

    thread function_8eeb50e8ea4082ae("<dev string:xa8>", 5, (0, 1, 0));

    var_49167480b31d844b = 3;
    var_a36a123d827025e1 = self.var_e90fa0d985dd486d;
    common_cache::fillcontentsfromlist(self.var_83e013bcaf310285.var_7efd2ef630bd1000, var_a36a123d827025e1, var_49167480b31d844b);
    thread namespace_e81a4357e5094976::function_639b0047db8aec67(self, "rush_success");

    foreach(player in self.playerparticipants) {
      if(namespace_299913de46d0a77::function_33ba444e74651c68(player, #"libra_complete")) {
        thread namespace_e81a4357e5094976::function_5e9786e501cd7383(self, "rush_success", [player]);
      }
    }

    activity_instance_common::endactivity(self, 1);
  } else {
    thread function_8eeb50e8ea4082ae("<dev string:xbb>", 5, (1, 0, 0));

    if(self.fail_damage) {
      thread namespace_e81a4357e5094976::function_639b0047db8aec67(self, "rush_fail_damage");
    } else {
      thread namespace_e81a4357e5094976::function_639b0047db8aec67(self, "rush_fail");
    }
  }

  self.goal function_ce168ef171df1112(0);
  activity_instance_common::endactivity(self, success);
}

function function_464ea76950643345() {
  if(isDefined(self.var_8dddd9255c93bd16)) {
    foreach(var_a0ae16ad53ad49e5 in self.var_8dddd9255c93bd16) {
      var_a0ae16ad53ad49e5 thread namespace_20068dc888f24d36::function_16f13e7feb0abb24(3000, 30);
    }
  }

  thread namespace_76de21d55cf80789::function_cb88eba0bb17a5e4();

  if(isDefined(self.spawned_vehicles)) {
    foreach(vehicle in self.spawned_vehicles) {
      if(!vehicle.istarget) {
        vehicle thread namespace_20068dc888f24d36::function_16f13e7feb0abb24(3000, 30);
      }
    }
  }

  if(isDefined(self.mines)) {
    foreach(mine in self.mines) {
      function_de2311f2a2993e6f(mine, self);
    }

    self.mines = undefined;
  }
}

function function_2ab19b4050f2daa8() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  centerpoint = undefined;

  if(isalive(self.var_83e013bcaf310285)) {
    centerpoint = self.var_83e013bcaf310285.origin;
  }

  return centerpoint;
}

function function_65c524279eb4eb6b(var_d7caef2b438dcc7a) {
  self.var_8ac4adf7bae6f45a = region_difficulty_manager::function_e95a73996d4d3229(self.var_214f8165eafac1d6.origin);

  if(self.var_8ac4adf7bae6f45a == "difficulty_undefined") {
    self.var_8ac4adf7bae6f45a = getDvar(@ "hash_eeee9d0851048b87", "difficulty_easy");
  }

  if(!isDefined(self.ai_team)) {
    self.ai_team = "team_hundred_ninety";
  }

  if(!isDefined(self.slowspeed)) {
    self.slowspeed = 12;
  }

  if(!isDefined(self.highspeed)) {
    self.highspeed = 25;
  }

  if(!isDefined(self.var_e90fa0d985dd486d)) {
    self.var_e90fa0d985dd486d = "ob_sat_items_activity_rush_cache";
  }

  if(!isDefined(self.var_ef091d37dff54373)) {
    self.var_ef091d37dff54373 = "sat_ob_loot_cache";
  }

  self.var_8c0b9efa3145cbb4 = istrue(var_d7caef2b438dcc7a.var_8c0b9efa3145cbb4);
  self.disablecaralarm = var_d7caef2b438dcc7a.disablecaralarm;
  self.var_85991905917e913d = 0;

  if(!isDefined(self.var_6659ca8173670617)) {
    self.var_6659ca8173670617 = "EXIT_VEHICLE";
  }

  self.defaultspeed = self.slowspeed;
  self.var_2ceffa90a800662c = {
    #roadblock: {}, #var_542f31054a1d47a2: 0
  };
  self.var_2ceffa90a800662c.var_26a0e94732f673e2 = var_d7caef2b438dcc7a.var_83e013bcaf310285.vehicle;
  self.var_2ceffa90a800662c.var_26afa8707c38a27a = var_d7caef2b438dcc7a.var_83e013bcaf310285.encounter;
  self.var_2ceffa90a800662c.roadblock.vehicle_ref = var_d7caef2b438dcc7a.roadblock.vehicle;
  self.var_2ceffa90a800662c.roadblock.var_b146a427a72e6cfa = var_d7caef2b438dcc7a.roadblock.encounter;
  self.var_2ceffa90a800662c.roadblock.var_8f8c7bacf0b4d698 = var_d7caef2b438dcc7a.rocketeerencounter;
  self.var_2ceffa90a800662c.roadblock.var_1941b956c8f62a27 = var_d7caef2b438dcc7a.minescriptable;
  self.var_2ceffa90a800662c.roadblock.var_a8b8ff9fb3797562 = var_d7caef2b438dcc7a.var_fcc580bbf02a6803;
  self.var_2ceffa90a800662c.roadblock.var_343912c2f5fc85a0 = var_d7caef2b438dcc7a.minedamageradius;
  self.var_2ceffa90a800662c.roadblock.var_6b8acedd296bf16e = var_d7caef2b438dcc7a.minedamagemax;
  self.var_2ceffa90a800662c.roadblock.var_6bade0dd299260bc = var_d7caef2b438dcc7a.minedamagemin;
  self.var_2ceffa90a800662c.var_847388479f87ad84 = var_d7caef2b438dcc7a.var_847388479f87ad84;
  self.var_2ceffa90a800662c.var_9d56eae153da0d27 = var_d7caef2b438dcc7a.var_9d56eae153da0d27;
  self.var_2ceffa90a800662c.var_b7ab4eabcb1704f0 = var_d7caef2b438dcc7a.var_96077c1fe7b3b28;
}

function function_ab4bd54e8d6bdd56() {
  return function_9da4d075f8c983e0();
}

function function_8ad5ad04a4fb83ec(var_fbc9b9a942a814f9) {
  return function_dbd80f92b5ca3388(var_fbc9b9a942a814f9);
}

function function_d98c440afd38b20(var_fbc9b9a942a814f9) {
  return function_b1ec0f6471f92f5c(var_fbc9b9a942a814f9);
}

function function_9da4d075f8c983e0() {
  return self.var_c8ee5a53f2f41b41.var_85991905917e913d;
}

function function_dbd80f92b5ca3388(var_fbc9b9a942a814f9) {
  assert(var_fbc9b9a942a814f9 >= 0 && var_fbc9b9a942a814f9 < self.var_c8ee5a53f2f41b41.var_85991905917e913d, "<dev string:xcb>" + var_fbc9b9a942a814f9 + "<dev string:xed>");
  return self.var_c8ee5a53f2f41b41.var_c466184829df94f0[var_fbc9b9a942a814f9];
}

function function_b1ec0f6471f92f5c(var_fbc9b9a942a814f9) {
  assert(var_fbc9b9a942a814f9 >= 0 && var_fbc9b9a942a814f9 < self.var_c8ee5a53f2f41b41.var_85991905917e913d, "<dev string:xcb>" + var_fbc9b9a942a814f9 + "<dev string:xed>");
  return self.var_c8ee5a53f2f41b41.vehiclerefs[var_fbc9b9a942a814f9];
}

function function_2ea6d063a94e7036(var_54c779cf281bb58d) {
  activity_type = activity_instance_common::getactivitytype(self);

  if(activity_type == "REV_OB_RUSH") {
    if(var_54c779cf281bb58d.enteredzone && var_54c779cf281bb58d.firsttimeinzone && !self.var_b472256ca5164546) {
      player_list = [];
      player_list[player_list.size] = var_54c779cf281bb58d.player;
    }
  }
}

function function_4cfe3fe4281b4f78() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  trigger::makeenterexittrigger(self.goal, &function_522f8bbe82cab9db, undefined, undefined, undefined, undefined, self);
  trigger::makeenterexittrigger(self.var_951fd8a983eac4a7, &function_6b51cdcb5cf0fc82, undefined, undefined, undefined, undefined, self);
}

function private function_25601298d78218a1() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  foreach(roadblock in self.var_b3add07fb724137e) {
    thread function_6b8ee9a7a3f4b9d0(roadblock, self.var_2ceffa90a800662c.roadblock.vehicle_ref, self.var_2ceffa90a800662c.roadblock.var_b146a427a72e6cfa);
  }
}

function private function_6b8ee9a7a3f4b9d0(var_961781170f63b984, var_65e4c86d4ef364b6, var_cfcef9a3aae87379) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_dae649149942f27f = 0;
  nodes = utility::getStructArray(var_961781170f63b984.targetname, "target");
  nodes[nodes.size] = var_961781170f63b984;

  foreach(node in nodes) {
    switch (node.script_noteworthy) {
      case #"hash_b9c0ff6cd406fe0f":
        assert(isDefined(var_65e4c86d4ef364b6), "<dev string:xf0>");

        if(var_65e4c86d4ef364b6) {
          function_597781111b2c5163(node, var_65e4c86d4ef364b6, self.aiteam, 1);
        }

        break;
      case #"hash_44356c8ead4f425a":
        assert(isDefined(var_cfcef9a3aae87379), "<dev string:x124>");

        if(var_cfcef9a3aae87379) {
          thread function_58a1c776be699179(node, var_cfcef9a3aae87379);
          var_dae649149942f27f++;
        }

        break;
      case #"hash_573109a518f305c7":
        assert(self.var_2ceffa90a800662c.roadblock.var_8f8c7bacf0b4d698, "<dev string:x15c>");

        if(self.var_2ceffa90a800662c.roadblock.var_8f8c7bacf0b4d698) {
          thread function_58a1c776be699179(node, self.var_2ceffa90a800662c.roadblock.var_8f8c7bacf0b4d698);
          var_dae649149942f27f++;
        }

        break;
    }
  }

  if(var_cfcef9a3aae87379 && var_dae649149942f27f == 0) {
    thread function_58a1c776be699179(var_961781170f63b984, var_cfcef9a3aae87379);
  }
}

function private function_9a6506ba2f9fef9c() {
  function_6b8ee9a7a3f4b9d0(self.var_214f8165eafac1d6, self.var_2ceffa90a800662c.var_26a0e94732f673e2, self.var_2ceffa90a800662c.var_26afa8707c38a27a);

  if(self.spawned_vehicles.size == 0) {
    return;
  }

  self.var_83e013bcaf310285 = self.spawned_vehicles[0];
  self.var_83e013bcaf310285 thread function_3906f1e0fcb72116(self);
  self.var_83e013bcaf310285 thread function_a98b389bec0b4f25(self);

  if(utility::issharedfuncdefined(#"hash_f233d38fe7a838b9", #"hash_e74a4c4cb94d0ad0")) {
    self.var_83e013bcaf310285.lootcache = utility::callsharedfunc(#"hash_f233d38fe7a838b9", #"hash_e74a4c4cb94d0ad0", self.var_83e013bcaf310285);
  }
}

function private function_597781111b2c5163(node, vehicle_ref, var_de67d5ccec36543a, var_76fa954d53fa1435) {
  spawn_data = {
    #triggerrecycle: 1, #var_499a16b493ff31ed: 1, #initai: 0, #team: var_de67d5ccec36543a, #angles: node.angles, #origin: node.origin
  };
  spawn_data vehicle_spawn::prevent_respawn();
  var_8f7147b897fe2336 = {};
  vehicle = undefined;

  if(utility::issharedfuncdefined(#"hash_f233d38fe7a838b9", #"hash_a3a16920ec351b48")) {
    vehicle = utility::callsharedfunc(#"hash_f233d38fe7a838b9", #"hash_a3a16920ec351b48", vehicle_ref, spawn_data, var_8f7147b897fe2336);
  } else {
    vehicle = vehicle::spawn(vehicle_ref, spawn_data);
  }

  assert(isDefined(vehicle), "<dev string:x19e>");

  if(self.disablecaralarm) {
    vehicle.playedcaralarm = 1;
  }

  vehicle_occupancy::set_team(vehicle, var_de67d5ccec36543a);
  vehicle.var_a5f34fcc4fb8b328 = 1;

  if(!isDefined(self.spawned_vehicles)) {
    self.spawned_vehicles = [];
  }

  self.spawned_vehicles[self.spawned_vehicles.size] = vehicle;

  if(var_76fa954d53fa1435) {
    vehicle vehicle_ai::function_76fa954d53fa1435(1);
  }
}

function function_58a1c776be699179(node, encounter) {
  assert(isDefined(node), "<dev string:x1b7>");
  assert(isDefined(encounter), "<dev string:x1eb>");
  node.var_239038cef4e118da = namespace_76de21d55cf80789::function_eb8506829193f5eb(encounter, node.origin, 128, 1, 0, 1, 0);

  if(isDefined(node.var_239038cef4e118da)) {
    ai_spawn_director::function_71b3c575c1426546(node.var_239038cef4e118da, &function_3fbad4d9db445d0f, self);
    namespace_76de21d55cf80789::function_48582991402cac50(node.var_239038cef4e118da, 1);
    function_64ac8c4e752f4dca(node.var_239038cef4e118da, 0);
    ai_spawn_director::function_3ce5298df1143d67("FinishedSpawningBucket", node.var_239038cef4e118da);
  }
}

function private function_3fbad4d9db445d0f(request_id, activity_instance, agent, data) {
  activity_instance.agents[activity_instance.agents.size] = agent;
}

function function_3906f1e0fcb72116(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death");
  self endon(#"entitydeleted");
  self endon(#"hash_8fac0587f6284d6b");
  self endon(#"engage");
  var_2747cdcc610c7fd4 = [];

  while(true) {
    if(self.isdestroyed) {
      return;
    }

    if(activityinstance.fail_damage) {
      return;
    }

    if(self.health < self.maxhealth * 0.65 && !self.var_b3a7e5247b0c5b65) {
      self.var_b3a7e5247b0c5b65 = 1;
      thread namespace_e81a4357e5094976::function_639b0047db8aec67(activityinstance, "rush_damage_light");
    } else if(self.health < self.maxhealth * 0.25 && !self.var_3e1dbc5b8ef4e3e4) {
      self.var_3e1dbc5b8ef4e3e4 = 1;
      thread namespace_e81a4357e5094976::function_639b0047db8aec67(activityinstance, "rush_damage_heavy");
      break;
    }

    waitframe();
  }
}

function function_a98b389bec0b4f25(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"entitydeleted");
  self waittill(#"death");
  earthquake(0.5, 1, self.origin, 1024);

  if(self == activityinstance.var_83e013bcaf310285) {
    activityinstance function_42d952d1294c7f02(0);
  }
}

function private function_7662b641adc4081() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"under_attack");
  self endon(#"hash_e8f0709128e49dd2");
  self endon(#"hash_515b5bdfddc2a3f3");

  while(!self.var_b472256ca5164546) {
    array = self.var_a0646ea679e6a7ef;

    foreach(member in array) {
      if(isDefined(member)) {
        players = player_utility::script_getplayersinradius(member.origin, 1500);

        if(players.size > 0) {
          foreach(player in players) {
            if(!player.notarget) {
              var_8eba82ead0f19157 = trace::ray_trace_passed(player getEye(), member.origin + (0, 0, 30), [player, member]);

              if(var_8eba82ead0f19157 == 1) {
                if(utility::issharedfuncdefined(#"hash_f233d38fe7a838b9", #"playengagevo")) {
                  utility::callsharedfunc(#"hash_f233d38fe7a838b9", #"playengagevo", self, 1);
                } else {
                  thread namespace_3192fb6d0258167::function_cb4750c84882dd07("activity_armored_convoy_engage_enemy_broadcast");
                }

                self notify(#"hash_e8f0709128e49dd2");
                break;
              }
            }
          }
        }
      }
    }

    wait 1;
  }
}

function function_dd64f3c898af888d() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"ai_combat");

  while(true) {
    foreach(ai in self.var_4f13b854ede001b3) {
      if(isalive(ai) && ai isincombat()) {
        self.var_ea5b7a595a1f4f3 = 1;
        self notify(#"ai_combat");
      }
    }

    waitframe();
  }
}

function function_8eb6f685a87b8cac() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level endon(#"game_ended");
  self.var_2ceffa90a800662c.var_f915ade8ed73dafa = undefined;

  while(self.var_83e013bcaf310285) {
    var_2bb7e149bc229306 = vehicle_occupancy::get_driver(self.var_83e013bcaf310285, 1);

    if((isDefined(self.var_2ceffa90a800662c.var_f915ade8ed73dafa) || isDefined(var_2bb7e149bc229306)) && var_2bb7e149bc229306 != self.var_2ceffa90a800662c.var_f915ade8ed73dafa) {
      function_1a38fc108ae4e708(var_2bb7e149bc229306);
      self.var_2ceffa90a800662c.var_f915ade8ed73dafa = var_2bb7e149bc229306;
    }

    wait 0.1;
  }
}

function private function_1a38fc108ae4e708(driver) {
  if(!self.var_2ceffa90a800662c.var_6aad71e9d7d3a33a) {
    if(driver) {
      thread function_4eb940b00d711ae(driver);
      self.var_2ceffa90a800662c.is_in_vehicle = 1;
      thread namespace_e81a4357e5094976::function_639b0047db8aec67(self, "rush_acquire");
    }

    return;
  }

  if(!driver) {
    function_40e4399d37d6f09e(0);
  }

  self.var_2ceffa90a800662c.is_in_vehicle = isDefined(driver);

  function_8eeb50e8ea4082ae("<dev string:x21c>");
}

function private function_4eb940b00d711ae(player) {
  activity_participation::function_bc67362dace4370c(self, player);
  waitframe();

  foreach(mine in self.mines) {
    level thread function_649393ba80d8c549(mine, self);
  }

  thread function_a5e78f80f7084627();
  thread function_4e7370a6b07a1d6d();
  thread function_83916dceb85f3c60();
  thread function_25601298d78218a1();
  self.var_2ceffa90a800662c.var_6aad71e9d7d3a33a = 1;
}

function function_83916dceb85f3c60() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  for(i = self.var_2ceffa90a800662c.var_847388479f87ad84; i > 0; i--) {
    function_8eeb50e8ea4082ae("<dev string:x22c>" + i, 1, (1, 1, 0));

    wait 1;
  }

  self.var_2ceffa90a800662c.var_542f31054a1d47a2 = 1;
  self notify(#"hash_7ec512d7137c3be8");

  function_8eeb50e8ea4082ae("<dev string:x245>", 5, (1, 1, 1));
  function_8eeb50e8ea4082ae("<dev string:x280>", 5, (1, 1, 1));

  if(self.var_2ceffa90a800662c.is_in_vehicle) {
    function_40e4399d37d6f09e(1);
  }
}

function function_3ad6fdd612624394() {
  if(self.var_2ceffa90a800662c.var_542f31054a1d47a2) {
    self.var_2ceffa90a800662c.var_542f31054a1d47a2 = 0;
    self.var_951fd8a983eac4a7 function_ce168ef171df1112(0);
    self notify(#"hash_22635f617da5fcd2");

    function_8eeb50e8ea4082ae("<dev string:x2ba>", 5, (1, 1, 1));
    function_8eeb50e8ea4082ae("<dev string:x2d9>", 5, (1, 1, 1));

    if(self.var_2ceffa90a800662c.is_in_vehicle) {
      function_40e4399d37d6f09e(0);
    }
  }
}

function function_4e7370a6b07a1d6d() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_22635f617da5fcd2");
  self waittill(#"hash_7ec512d7137c3be8");
  var_b83e873ca2013e32 = self.var_2ceffa90a800662c.var_9d56eae153da0d27;
  var_43a11dca52d1855a = max(var_b83e873ca2013e32 * 0.6, 2);
  var_9fb50625f1f712e6 = 0;

  while(self.var_2ceffa90a800662c.var_542f31054a1d47a2 && var_b83e873ca2013e32 > 0) {
    tickrate = 1;

    if(!self.var_2ceffa90a800662c.var_542f31054a1d47a2) {
      break;
    }

    currentspeed = self.var_83e013bcaf310285 vehicle_getspeed();
    currenttime = gettime();
    var_7b725ccd4e551057 = var_b83e873ca2013e32 <= var_43a11dca52d1855a;
    shouldplaysound = currenttime > var_9fb50625f1f712e6 + 3000;
    var_9fb50625f1f712e6 = shouldplaysound ? currenttime : var_9fb50625f1f712e6;
    thread function_dd5f3438afb93575(currentspeed, var_b83e873ca2013e32, shouldplaysound);
    var_59bb5e7e38b99ed2 = 1;

    if(currentspeed <= self.var_2ceffa90a800662c.minspeed) {
      var_59bb5e7e38b99ed2 = 2;
      var_b83e873ca2013e32 -= 1;
    } else {
      var_b83e873ca2013e32 = self.var_2ceffa90a800662c.var_9d56eae153da0d27;
    }

    if(self.var_2ceffa90a800662c.is_in_vehicle) {
      function_40e4399d37d6f09e(var_59bb5e7e38b99ed2);
    }

    wait 1;
  }

  if(self.var_2ceffa90a800662c.var_542f31054a1d47a2 && var_b83e873ca2013e32 <= 0) {
    function_7e3abda41174b49a();
  }
}

function private function_dd5f3438afb93575(currentspeed, var_b83e873ca2013e32, var_1696a649a3bb5b78, var_7b725ccd4e551057) {
  if(currentspeed > self.var_2ceffa90a800662c.minspeed * 1.05) {
    return;
  }

  if(!self.var_91034df63378790f && var_1696a649a3bb5b78) {
    thread namespace_e81a4357e5094976::function_639b0047db8aec67(self, "rush_time");
    self.var_91034df63378790f = 1;
  }

  if(var_1696a649a3bb5b78 && soundexists("uin_veh_warning_low_fuel_heli")) {
    self.var_83e013bcaf310285 playSound("uin_veh_warning_low_fuel_heli");
  }

  if(var_b83e873ca2013e32 % 1 == 0 && currentspeed <= self.var_2ceffa90a800662c.minspeed) {
    function_8eeb50e8ea4082ae("<dev string:x2f5>" + var_b83e873ca2013e32, 1, (1, 0, 0));
  }
}

function private function_7e3abda41174b49a() {
  var_e3bf53f5c6a06d96 = vehicle_damage::function_8c4b44320250db18(self.var_83e013bcaf310285) * 0.5;

  if(function_5e6c3edad5fa66c9(self.var_83e013bcaf310285, var_e3bf53f5c6a06d96)) {
    thread function_46c6a4e1c050fd2c(var_e3bf53f5c6a06d96);
    self.fail_damage = 1;
  }
}

function private function_5e6c3edad5fa66c9(vehicle, var_ac16d72b892ec66) {
  if(vehicle.health <= var_ac16d72b892ec66) {
    return false;
  }

  return true;
}

function private function_46c6a4e1c050fd2c(var_ac16d72b892ec66) {
  var_c6f34f8479e667d2 = max(int(self.var_83e013bcaf310285.health - var_ac16d72b892ec66), 0);

  if(var_c6f34f8479e667d2 > 0) {
    self.var_83e013bcaf310285 dodamage(var_c6f34f8479e667d2, self.var_83e013bcaf310285.origin, undefined, undefined, "MOD_CRUSH");
  }
}

function function_5a4a8ef6d1c1e628(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  ob_activity_definition_utils::function_f23bdcfc447427ae(player_list, 0, 1);
}

function function_d183f3337a05ec08(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(utility::issharedfuncdefined(#"hash_f233d38fe7a838b9", #"playapproachconvoyvo")) {
    utility::callsharedfunc(#"hash_f233d38fe7a838b9", #"onplayerleftactivity", self, var_8fb6571535ac1544);
  }
}

function function_5be42cb831f8899e(var_8fb6571535ac1544) {
  function_8eeb50e8ea4082ae("<dev string:x312>", 4, (1, 1, 1));
  function_8eeb50e8ea4082ae("<dev string:x341>", 4, (1, 1, 1));

  player_list = var_8fb6571535ac1544.playerlist;
  function_c3a1d427fbaa5929(self, player_list);
}

function function_a5e78f80f7084627() {
  self.var_bb286ea295d083f1 = namespace_d7fa4530141146a5::function_de87bf7072515cd3("ob_rush_goal_marker", 1, 1);
  objidpoolmanager::update_objective_position(self.var_bb286ea295d083f1, self.goal.origin + (0, 0, 60));
  namespace_d7fa4530141146a5::function_e27cc6376feeb35c(self.var_bb286ea295d083f1, 1, 1);
  self waittill(#"activity_ended");
  namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_bb286ea295d083f1);
}

function function_522f8bbe82cab9db(enteringentity, trigger, payload) {
  if(enteringentity == payload.var_83e013bcaf310285) {
    occupants = vehicle_occupancy::get_all_occupants(enteringentity);

    foreach(occupant in occupants) {
      if(arraycontains(payload.playerparticipants, occupant)) {
        payload function_42d952d1294c7f02(1);
        break;
      }
    }
  }
}

function function_6b51cdcb5cf0fc82(enteringentity, trigger, payload) {
  if(enteringentity == payload.var_83e013bcaf310285 && payload.var_2ceffa90a800662c.var_542f31054a1d47a2) {
    occupants = vehicle_occupancy::get_all_occupants(enteringentity);

    foreach(occupant in occupants) {
      if(arraycontains(payload.playerparticipants, occupant)) {
        payload function_3ad6fdd612624394();
        thread namespace_e81a4357e5094976::function_639b0047db8aec67(payload, "rush_disarmed");
        break;
      }
    }
  }
}

function function_babd34fe09dc1bdc(vehicle) {
  switch (vehicle vehicle::get_ref()) {
    case % "hash_26998cb1252f2866":
      var_85c1572ce2d3e84b = (-60, 0, -10);
      break;
    case % "hash_e2d0d366f55399e":
      var_85c1572ce2d3e84b = (-50, 0, -10);
      break;
    case % "hash_6fda5ac100dc84e2":
      var_85c1572ce2d3e84b = (-60, 0, 5);
      break;
    case % "hash_3deeb37ce7d4d30e":
      var_85c1572ce2d3e84b = (-60, 0, 37);
      break;
    default:
      var_85c1572ce2d3e84b = (-50, 0, 47);
      break;
  }

  var_33279017460531a0 = spawnscriptable(self.var_ef091d37dff54373, vehicle.origin + var_85c1572ce2d3e84b);
  var_33279017460531a0 utility::scriptable_setparententity(vehicle, var_85c1572ce2d3e84b, (0, 90, 0));
  thread function_52edd3efbbea6116(vehicle);
  vehicle.var_7efd2ef630bd1000 = var_33279017460531a0;
  vehicle.var_7efd2ef630bd1000 setscriptablepartstate("body", #"hash_5c4ff74d9cab10b");
  self.var_8dddd9255c93bd16[self.var_8dddd9255c93bd16.size] = var_33279017460531a0;
}

function private function_3e52e23bd090bfb5() {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  activity_scriptables = getentitylessscriptablearray(self.var_141f38084f128fbe.targetname, "target");
  assert(activity_scriptables.size > 0, "<dev string:x363>");

  foreach(var_c21aeb30cf4c0311 in activity_scriptables) {
    if(var_c21aeb30cf4c0311.script_noteworthy == "mine") {
      var_c21aeb30cf4c0311.allowfriendlyfire = 1;
      var_8de6f80b3674ce04 = "bp_" + self.link.targetname + "_mine_" + self.mines.size;
      function_15c689ee8f9f079e(var_c21aeb30cf4c0311, var_8de6f80b3674ce04, undefined);
      self.mines[self.mines.size] = var_c21aeb30cf4c0311;
    }
  }
}

function private function_15c689ee8f9f079e(mine, var_8de6f80b3674ce04, var_bebe2f0ae3cf4820) {
  mine.bundle = self.var_2ceffa90a800662c.roadblock.var_a8b8ff9fb3797562;
  mine.radius = self.var_2ceffa90a800662c.roadblock.var_343912c2f5fc85a0;
  mine.activity_instance = self;

  if(var_8de6f80b3674ce04) {
    mine thread namespace_b5d6686c7416637::function_7f20eaac20704cd2(var_8de6f80b3674ce04);
  }

  mine.team = "team_hundred_ninety";
  mine.var_c1089798acb6ddaf = var_bebe2f0ae3cf4820 ? var_bebe2f0ae3cf4820 : self.var_2ceffa90a800662c.roadblock.var_343912c2f5fc85a0;
  mine.radius = mine.var_c1089798acb6ddaf;
  mine.var_b39fd266ee8b54ea = self.var_2ceffa90a800662c.roadblock.var_6b8acedd296bf16e;
  mine.damage_min = self.var_2ceffa90a800662c.roadblock.var_6bade0dd299260bc;
  mine setscriptablepartstate("visibility", "hide");
  mine thread at_mine::at_mine_watch_game_end();
}

function private function_649393ba80d8c549(mine, activityinstance) {
  mine endon(#"mine_destroyed");
  mine endon(#"death");

  if(activityinstance.agents.size <= 0) {
    return;
  }

  mine.owner = activityinstance.agents[0];
  mine setscriptablepartstate("visibility", "show", 0);
  mine.equipmentref = "equip_at_mine";
  mine.deletefunc = &at_mine::at_mine_delete;
  mine weapon::registermine();
  mine setscriptablepartstate("plant", "active");
  mine.planted = 1;
  mine notify(#"hash_fcf7f112146bb8f1");
  mine thread emp_debuff::set_apply_emp_callback(&namespace_4b1502c8e2b1856c::function_d5d1dd9e9993b1ab);
  mine setscriptablepartstate("arm", "active");
  mine thread landmine::function_bcb65ad5d65b57fd();
  mine thread landmine::function_163bff4204a0e9cf();
  mine thread function_e540475baef40d39();
  mine.weapon_name = "sat_landmine_mp";
  mine.bundle = namespace_9d8e359c3b1041e5::getsuperbundlefromoffhandweaponnamesharedfunc(mine.weapon_name);
}

function private function_de2311f2a2993e6f(mine, activityinstance) {
  mine setscriptablepartstate("plant", "neutral");
  mine setscriptablepartstate("arm", "neutral");
  mine setscriptablepartstate("visibility", "hide");
}

function private function_e540475baef40d39() {
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");
  self endon(#"hash_a849f29c25ca6c9c");
  self endon(#"mine_destroyed");
  self endon(#"death");

  while(true) {
    var_408d4c3617dcb11d = entity::function_cd55d7a649cb9c44(self.origin, 150);
    vehicles = vehicle_getarrayinradius(self.origin, 300);

    foreach(vehicle in vehicles) {
      if(vehicle.team && (vehicle.team == self.team || vehicle.team == "neutral")) {
        vehicles = arrayremove(vehicles, vehicle);
      }
    }

    foreach(person in var_408d4c3617dcb11d) {
      if(person.team == self.team) {
        var_408d4c3617dcb11d = arrayremove(var_408d4c3617dcb11d, person);
      }
    }

    ents = arraycombine(var_408d4c3617dcb11d, vehicles);

    if(ents.size > 0) {
      self notify(#"trigger_grenade", ents);
    }

    waitframe();
  }
}

function function_c3a1d427fbaa5929(activity_instance, player_list) {
  foreach(player in player_list) {
    namespace_e81a4357e5094976::function_639b0047db8aec67(self, "rush_brief", [player]);
  }
}

function function_fe68b6c682b5f13c(activity_instance, var_7e84a1b2d6501f11) {}

function function_dee09b211f23a6fd(activity_instance, var_8411d4fa278141f1) {
  foreach(player in activity_instance.playerparticipants) {
    squadmembers = player squad_utility::getsquadmembers();
    var_ed3bfe52a1af3641 = namespace_e81a4357e5094976::function_9d4e8b8c2a6ccc45(16095, "quest_s0a1t2_cnvy_vehicledestroyed", squadmembers);

    if(!var_ed3bfe52a1af3641 && var_8411d4fa278141f1) {
      activity_instance thread namespace_3192fb6d0258167::function_cb4750c84882dd07("activity_armored_convoy_vehicles_remain_broadcast", [player]);
    } else if(!var_ed3bfe52a1af3641) {
      activity_instance thread namespace_3192fb6d0258167::function_cb4750c84882dd07("activity_armored_convoy_vehicles_destroyed_broadcast", [player]);
    }

    player callback::callback("on_destroy_convoy");
  }
}

function function_163e42f49383891a(activity_instance, var_8fb6571535ac1544) {
  if(isDefined(activity_instance) && activity_instance.state != "Ended") {
    foreach(player in var_8fb6571535ac1544.playerlist) {
      player thread function_421792107922fbb2();
    }
  }
}

function function_421792107922fbb2() {
  self endon(#"death_or_disconnect");
  wait 120;
  player = self;

  if(namespace_e81a4357e5094976::function_ccd6521401b8950c(player, 16095)) {
    player utility::ent_flag_clear("quest_s0a1t2_cnvy_approach");
    player utility::ent_flag_clear("quest_s0a1t2_cnvy_engage");
    player utility::ent_flag_clear("quest_s0a1t2_cnvy_vehicledestroyed");
    player utility::ent_flag_clear("quest_s0a1t2_cnvy_closedestconvoy");
  }
}

function private function_52edd3efbbea6116(vehicle) {
  self endon(#"ActivityFailure");
  vehicle waittill(#"death");
  waitframe();

  if(isDefined(vehicle.var_7efd2ef630bd1000)) {
    var_283b6edd23a960d9 = 1;
    vehicle.var_7efd2ef630bd1000 utility::scriptable_clearparententity();
    v_angles = vehicle.angles;
    v_pos = vehicle.origin;
    var_f8837bb47fccdf08 = utility::cointoss() ? -90 : 90;
    var_cc24f9924f24eb22 = (96, 0, 0);
    var_1d71d60919352611 = v_angles + (0, var_f8837bb47fccdf08, 0);
    var_953e1ee90c78cb51 = v_pos + rotatevector(var_cc24f9924f24eb22, var_1d71d60919352611);
    var_879211ee042539a6 = getgroundposition(var_953e1ee90c78cb51, 32);
    vehicle.var_7efd2ef630bd1000.origin = var_879211ee042539a6;
    vehicle.var_7efd2ef630bd1000 setscriptablepartstate("body", #"closed_usable");
  }
}

function function_516bf0602f9e6263() {
  wait 5;
  devgui::function_9082edeb5db93280("<dev string:x383>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3b6>", "<dev string:x3dd>", &function_97e9d4101db0b6f2);
  devgui::function_77df7fe7dd273e10();
}

function private function_97e9d4101db0b6f2() {
  logstring("<dev string:x406>");
  params = [];
  params[0] = "<dev string:x425>";
  params[1] = "<dev string:x42e>";
  var_4f59973c28f149d6 = [[level.var_690cc31a674a33ec.var_2ca79148edf22998]](params[0], params[1], level.players[0].origin);

  if(isDefined(var_4f59973c28f149d6)) {
    [[level.var_690cc31a674a33ec.var_6af90d5c7779f340]](var_4f59973c28f149d6);
    var_4f59973c28f149d6 thread function_41d87777b1146a93();
  }
}

function private function_41d87777b1146a93() {
  level endon(#"game_ended");
  pathstruct = utility::getStruct(self.name, "<dev string:x43a>");
  var_336cee9e631eaae = [];
  var_559dc40761d8f91b = 0;
  currentnode = getvehiclenode(pathstruct.script_linkto, "<dev string:x445>");
  var_833008e1b61489db = undefined;
  var_7fcb11a5cd0459fe = undefined;

  while(isDefined(currentnode)) {
    var_336cee9e631eaae[var_336cee9e631eaae.size] = currentnode;

    if(isDefined(currentnode.target)) {
      cachenode = getvehiclenode(currentnode.target, "<dev string:x43a>");

      foreach(node in var_336cee9e631eaae) {
        if(node == cachenode) {
          var_559dc40761d8f91b = 1;
          break;
        }
      }

      if(!var_559dc40761d8f91b) {
        currentnode = cachenode;
      } else {
        currentnode = undefined;
        var_833008e1b61489db = var_336cee9e631eaae[var_336cee9e631eaae.size - 1];
        var_7fcb11a5cd0459fe = cachenode;
      }

      continue;
    }

    currentnode = undefined;
  }

  while(true) {
    for(i = 0; i < var_336cee9e631eaae.size; i++) {
      sphere(var_336cee9e631eaae[i].origin, 30);

      if(i < var_336cee9e631eaae.size - 1) {
        line(var_336cee9e631eaae[i].origin, var_336cee9e631eaae[i + 1].origin);
      }
    }

    if(isDefined(var_833008e1b61489db) && isDefined(var_7fcb11a5cd0459fe)) {
      line(var_833008e1b61489db.origin, var_7fcb11a5cd0459fe.origin);
    }

    waitframe();
  }
}

function private function_8eeb50e8ea4082ae(text, duration, textcolor) {
  if(!isDefined(duration)) {
    duration = 2;
  }

  if(getdvarint(@ "hash_f001af44f1acbd85", 0) <= 0) {
    return;
  }

  debug::function_9d6fee9cf5908ddc(text, textcolor, duration, 850, 350);
}

function function_40e4399d37d6f09e(value) {
  var_781bb2496bfe49e0 = activity_instance_common::function_4225efca86f0dea9(self);

  foreach(player in var_781bb2496bfe49e0) {
    player setclientomnvar("ui_rush_utv_bomb_state", value);
  }
}