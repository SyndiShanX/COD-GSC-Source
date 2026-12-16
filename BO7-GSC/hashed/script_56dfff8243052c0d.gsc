/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_56dfff8243052c0d.gsc
**********************************************/

#using script_1284b3cfbb3c5dff;
#using script_16ea1b94f0f381b3;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\agents\agent_utils.gsc;
#using script_39d11000e476a42a;
#using script_4fa7e9e11630166c;
#using script_53c2c322b3861114;
#using script_60cd1c57e94be8d7;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\equipment\at_mine;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\outline;
#using scripts\mp\utility\player;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\ob_soldier_util;
#using scripts\ob\systems\ob_music;
#using scripts\stealth\utility;

#namespace namespace_18eb21d49735727d;

function private autoexec __init__system__() {
  system::register(#"hash_f8b4c55ff7217f8e", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_CONTRACT_HVT", &function_fad8935c81bb4f30);
}

function function_fad8935c81bb4f30() {
  activity_common::function_944074f3079c1d4e("REV_OB_CONTRACT_HVT", 0, &function_24c7963a92bdddc5);
  activity_common::function_944074f3079c1d4e("REV_OB_CONTRACT_HVT", 1, &function_d6a55645467ecd);
  activity_common::function_944074f3079c1d4e("REV_OB_CONTRACT_HVT", 2, &function_8da5bc4d130c7164);
  activity_common::function_944074f3079c1d4e("REV_OB_CONTRACT_HVT", 3, &function_5cb583c25a06ddc2);
  activity_common::function_944074f3079c1d4e("REV_OB_CONTRACT_HVT", 4, &function_d36698c8c8078cb5);
  activity_common::function_944074f3079c1d4e("REV_OB_CONTRACT_HVT", 5, &function_f6df66a4581624c2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_dd5f9b97aaa151bb, "REV_OB_CONTRACT_HVT");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_f7804f07728b5c1b, "REV_OB_CONTRACT_HVT");
  activity_common::function_2dd4f07fa5c3e911("PlayerAbandon", &function_7de9982c032c39c7, "REV_OB_CONTRACT_HVT");
}

function function_24c7963a92bdddc5() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_bf3e93c4275b67e8 = namespace_4a69edc3725e741::function_ee700758cb24d61f(self.varianttag);
  self.hvtcount = self.var_91c91f4a631c481d.hvtcount;

  if(!function_ced91adb6b90acdc()) {
    return;
  }

  self.var_11169ae0af2b5d18 = utility::getStruct(self.varianttag, "script_noteworthy");
  self.var_4f88fbc35f60d907 = [];
  self.var_21e89ca92a696e36 = [];
  self.var_b06de14f9ac851a5 = [];
  self.var_e7bab3ffc6588d73 = undefined;
  self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(self.var_11169ae0af2b5d18.origin);

  foreach(struct in utility::getStructArray(self.var_11169ae0af2b5d18.target, "targetname")) {
    switch (struct.script_noteworthy) {
      case #"hash_fc080b7822842783":
        self.var_4f88fbc35f60d907[self.var_4f88fbc35f60d907.size] = struct;
        break;
      case #"hash_6bbee1972ee0a8e8":
        self.var_e7bab3ffc6588d73 = struct;
      case #"hash_74e2f521aa352a6a":
      case #"hash_bfabb834c595ff16":
        self.var_21e89ca92a696e36[self.var_21e89ca92a696e36.size] = struct;
        break;
      default:
        assertmsg("<dev string:x24>" + struct.origin + "<dev string:x40>");
        break;
    }
  }

  foreach(var_4d782b4075f041ae in self.var_4f88fbc35f60d907) {
    foreach(struct in utility::getStructArray(var_4d782b4075f041ae.target, "targetname")) {
      if(!isDefined(struct.script_noteworthy)) {
        continue;
      }

      switch (struct.script_noteworthy) {
        case #"hash_74e2f521aa352a6a":
        case #"hash_bfabb834c595ff16":
          self.var_21e89ca92a696e36[self.var_21e89ca92a696e36.size] = struct;
          break;
        case #"hash_272a7509df5a3a0":
          self.var_b06de14f9ac851a5[self.var_b06de14f9ac851a5.size] = struct;
          break;
        case #"hash_43093d1144da5061":
          break;
        default:
          break;
      }
    }

    var_4d782b4075f041ae.var_f7b7c05acbf9f447 = getnoentvolumearray(var_4d782b4075f041ae.target, #targetname)[0];
    assert(isDefined(var_4d782b4075f041ae.var_f7b7c05acbf9f447), "<dev string:x68>" + var_4d782b4075f041ae.origin);
  }

  waitframe();
  activityjoininteracts = level.activities.var_3a2ba6751c464ab7[self.id] ?? [];

  foreach(var_bbc264f4bd50f301 in activityjoininteracts) {
    var_bbc264f4bd50f301 thread function_71f0aa2038cf2b14(self);
  }

  self.var_e382e2985a6886d9 = 0;
  function_785d41eccdfa9afb();
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_71f0aa2038cf2b14(activity_instance) {
  activity_instance endon(#"ActivityBegin");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_71f9a73a7ad2159a = spawn("noent_volume_trigger_radius", self.origin, 0, 1000, 200);
  var_dbec53c43f819f1f = [];

  while(true) {
    activity_instance.var_71f9a73a7ad2159a waittill(#"trigger", ent);

    if(isPlayer(ent) && player::isreallyalive(ent)) {
      var_984fd6b37ee7aa52 = ent namespace_20068dc888f24d36::function_468428fa3b477b54();
      var_6325f7667bbb354c = arrayremove(var_984fd6b37ee7aa52, var_dbec53c43f819f1f);

      if(var_6325f7667bbb354c.size) {
        var_dbec53c43f819f1f = arraycombineunique(var_dbec53c43f819f1f, var_6325f7667bbb354c);
        activity_instance thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvehvtdrone", var_6325f7667bbb354c);
      }
    }
  }
}

function function_d6a55645467ecd() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(!isDefined(self.var_11169ae0af2b5d18)) {
    iprintlnbold("Hvt contract named [ " + self.varianttag + " ]is currently being maintenanced, comming soon.");
    activity_instance_common::endactivity(self, 0);
    return;
  }

  namespace_b451b5202140ccde::function_3b7d5e996ba0c975(namespace_4a69edc3725e741::function_e55fda458ce2c4cc(self), self.playerparticipants);
  namespace_b451b5202140ccde::function_855fd697c30b090c(0);
  namespace_b451b5202140ccde::function_9025afff14ea9bee(self.hvtcount);
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvehvtbrief");
  function_514c0f530e19e8fa();
  self.var_45508395ef6c00e1 = [];
  self.var_23e165d519c09d13 = 0;
  namespace_bb51c84aaaa8188f::function_859fd7ab75f367c2(activity_instance);
  function_3daa2878c45d70df();
  function_4d0cc070a08c653f();
  function_19cfa1ba96d68f70();
  thread function_6d9da23594d26e2c();

  while(self.var_23e165d519c09d13 < self.hvtcount) {
    waitframe();
  }

  function_ea734c867a339807();
}

function function_4d0cc070a08c653f() {
  var_c9eabfcfc379c01b = self.var_4f88fbc35f60d907[0].origin[2] + 600;
  var_69385dcfd71caa3f = (self.var_11169ae0af2b5d18.origin[0], self.var_11169ae0af2b5d18.origin[1], var_c9eabfcfc379c01b);
  self.var_20c5d91dac05066c = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_hvt", 0, 0);
  objidpoolmanager::update_objective_position(self.var_20c5d91dac05066c, var_69385dcfd71caa3f);
  objidpoolmanager::function_b525bee82d7796da(self.var_20c5d91dac05066c, &"sat_ob_activities/objective_hvt_area");
  objective_showtoplayersinmask(self.var_20c5d91dac05066c);
  objective_removeallfrommask(self.var_20c5d91dac05066c);
  var_b4d080ce86bd7a01 = undefined;

  foreach(player in self.playerparticipants) {
    if(isalive(player) && !var_b4d080ce86bd7a01) {
      var_b4d080ce86bd7a01 = player;
    }

    function_421ca151b2062260(player, 1);
  }

  if(!isDefined(var_b4d080ce86bd7a01)) {
    return;
  }

  thread function_e56c00b301ef3d44(var_b4d080ce86bd7a01, 1, self.var_20c5d91dac05066c, self.var_11169ae0af2b5d18.origin);
}

function function_e56c00b301ef3d44(player, delay_time, var_1348ae8d95a313d0, var_69385dcfd71caa3f) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  wait delay_time;

  if(isDefined(player)) {
    player calloutmarkerping::function_5d7b7302e94b97c2(var_1348ae8d95a313d0, var_69385dcfd71caa3f);
  }
}

function function_785d41eccdfa9afb() {
  self.traps = spawnStruct();
  self.traps.mines = [];
}

function function_7fbacc9459d03d41(hvt) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  spawn_struct = hvt.spawn_struct;
  var_615f54d257e0c5d1 = hvt.var_615f54d257e0c5d1;
  hvt waittill(#"death");
  level spatial_zone_container::function_ddcd5f35f0032b25(self, "music_awareness_zone", var_615f54d257e0c5d1);
  self.var_23e165d519c09d13++;
  self.var_45508395ef6c00e1 = arrayremove(self.var_45508395ef6c00e1, hvt);
  thread namespace_d7fa4530141146a5::function_501e44ea1cb9219d(spawn_struct.var_1348ae8d95a313d0);
  self notify(#"hash_2e6f058853edf4dd");
  namespace_b451b5202140ccde::function_855fd697c30b090c(self.var_23e165d519c09d13);

  if(self.var_23e165d519c09d13 == self.hvtcount) {
    self.rewardspawnlocation = hvt.origin;
  }
}

function function_ea734c867a339807() {
  activity_instance = self;
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvehvtsuccess", undefined, undefined, undefined, undefined, &function_5080f1ae602fb9dc);
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_5080f1ae602fb9dc(var_73f4f05f29c6770a) {
  if(var_73f4f05f29c6770a == "wcpvehvtsuccess_voss") {
    return ["wcpvehvtclapback", "wcpvehvtlastword"];
  }
}

function function_f1750127a47998ea(hvt) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  hvt endon(#"hash_bf2f7a97cac8fb47");
  hvt endon(#"death");

  while(true) {
    foreach(player in self.playerparticipants) {
      dist = distancesquared(player.origin, hvt.origin);

      if(dist < squared(2000) && utility::within_fov(player.origin, player getplayerangles(), hvt.origin, 0.966)) {
        var_fbc561db82c402c0 = (hvt.origin[0], hvt.origin[1], hvt.origin[2] + 50);
        eyepos = player getEye();
        waitframe();

        if(sighttracepassed(eyepos, var_fbc561db82c402c0, 1, player, hvt)) {
          hvt.seen = 1;
          function_19ec1276a1aae0ca(hvt);
          hvt notify(#"hash_bf2f7a97cac8fb47");
        }
      }
    }

    wait 0.1;
  }
}

function function_d79c902ea887a49(hvt) {
  var_4382c572b64bda5 = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_hvt_boss", 0, 0);
  objidpoolmanager::update_objective_onentity(var_4382c572b64bda5, hvt);
  objidpoolmanager::function_b525bee82d7796da(var_4382c572b64bda5, &"sat_ob_activities/objective_hvt");
  objective_showtoplayersinmask(var_4382c572b64bda5);
  objective_removeallfrommask(var_4382c572b64bda5);
  hvt.spawn_struct.var_1348ae8d95a313d0 = var_4382c572b64bda5;
}

function function_25dc5352d9d2485b(activity_instance) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self endon(#"death");
  self setbtgoalstationary(4);
  var_f7b7c05acbf9f447 = self.spawn_struct.var_f7b7c05acbf9f447;

  if(!isDefined(var_f7b7c05acbf9f447)) {
    assertmsg("<dev string:x9c>" + self.origin);
    return;
  }

  var_f7b7c05acbf9f447 thread function_5437a3fd457bfb9c(activity_instance, self);
  thread function_f2579707219ac88(activity_instance);
  utility::function_687d8d65c40a5f86("combat", &function_6952a5c94151c1eb);

  while(true) {
    msg = utility::waittill_any_return("player_approach", "damage", "guards_down", "hvt_stealth_event");
    self notify(#"hash_5db12ece0aec0abf");
    self.var_8e5986b9c82e153e = 1;

    if(getdvarint(@ "hash_e95032023f170d47", 1)) {
      debugstar(self.origin, (1, 1, 0), 800, "<dev string:xd0>" + msg, 0.7);
    }

    self clearbtgoal(4);
    return;
  }
}

function function_5437a3fd457bfb9c(activity_instance, hvt) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  hvt endon(#"death");
  hvt endon(#"hash_5db12ece0aec0abf");

  while(true) {
    self waittill(#"trigger", ent);

    if(!isPlayer(ent) && !ent vehicle::is_vehicle()) {
      continue;
    }

    if(ent vehicle::is_vehicle()) {
      var_de8a698c54e1b4c2 = 0;
      occupants = vehicle_occupancy::function_b6077e40739ebc4b(ent);

      foreach(occupant in occupants) {
        if(isPlayer(occupant)) {
          var_de8a698c54e1b4c2 = 1;
        }
      }

      if(!var_de8a698c54e1b4c2) {
        continue;
      }
    }

    hvt notify(#"player_approach");
    return;
  }
}

function function_6952a5c94151c1eb(var_3a722e056be190b2) {
  if(self.var_8e5986b9c82e153e) {
    return;
  }

  foreach(event in self.var_6f5a9ad2b9763d93) {
    self addaieventlistener(event);
  }
}

function function_f2579707219ac88(activity_instance) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self endon(#"death");
  self endon(#"hash_5db12ece0aec0abf");
  self.var_6f5a9ad2b9763d93 = ["sight", "saw_corpse", "bulletwhizby", "object_whizby", "projectile_ping", "throwingknife_whizby", "grenade danger", "grenade_ping", "explosion", "explosion_small", "decoy_grenade"];
  var_4f6a3672b39fc5e = ["decoy_grenade": 256, "explosion_small": 256, "explosion": 256, "grenade danger": 256, "grenade_ping": 256];

  foreach(event in self.var_6f5a9ad2b9763d93) {
    self addaieventlistener(event);
  }

  while(true) {
    utility::ent_flag_wait("stealth_enabled");
    self waittill(#"ai_events", events);

    if(!utility::ent_flag("stealth_enabled")) {
      continue;
    }

    foreach(event in events) {
      if(getdvarint(@ "hash_e95032023f170d47", 0)) {
        debugstar(event.origin, (0, 0, 1), 100, "<dev string:xde>" + event.type, 0.7);
      }

      if(arraycontains(self.var_6f5a9ad2b9763d93, event.type)) {
        dist = var_4f6a3672b39fc5e[event.type];

        if(dist && distancesquared(event.origin, self.origin) > dist * dist) {
          continue;
        }

        if(getdvarint(@ "hash_e95032023f170d47", 1)) {
          debugstar(event.origin + (0, 0, 30), (1, 1, 0), 800, "<dev string:xe7>" + event.type, 0.7);
          line(self.origin, event.origin + (0, 0, 30), (1, 1, 0), 1, 0, 800);
        }

        self notify(#"hvt_stealth_event");
        break;
      }
    }
  }
}

function function_bd699fe433e50d16(requestid, userdata, agent, data) {
  print3d(agent.origin, "<dev string:xf4>", (1, 1, 0), 0.9, 0.7, 3600, 1);
}

function function_d3d1f8f2530044ba(requestid, userdata) {
  activity_instance = userdata[0];
  spawn_struct = userdata[1];

  if(!isDefined(activity_instance) || activity_instance.state != "Active") {
    script::demoforcesre("[HVT] hvt group spawned but activity is not in active state!");
    return;
  }

  data = function_9b649316adcccbaa(requestid);
  hvt = undefined;
  var_2854f94bebba5429 = [];

  foreach(agent in data.ai) {
    if(isalive(agent)) {
      var_6dc70df829f1c073 = agent.directorspawndata.spawnfilter == #"hvt_jugg";

      if(var_6dc70df829f1c073) {
        hvt = agent;
        hvt.spawn_struct = spawn_struct;
        hvt.var_e94a0381e288005e = #"juggerbot_hvt";
        agent.var_a0925a855e8fa2de = 1;
        activity_instance.var_45508395ef6c00e1[activity_instance.var_45508395ef6c00e1.size] = hvt;
        hvt.var_615f54d257e0c5d1 = level spatial_zone_container::function_847140d2863dfbf8(activity_instance, "music_awareness_zone", hvt.origin, 2500);

        foreach(player in activity_instance.playerparticipants) {
          outline::outlineenableforplayer(hvt, player, "sat_ob_activity_stronghold_boss_outline", "level_script");
        }

        activity_instance thread function_7fbacc9459d03d41(hvt);
        continue;
      }

      var_2854f94bebba5429[var_2854f94bebba5429.size] = agent;

      print3d(agent.origin, "<dev string:xfd>", (0, 1, 1), 0.9, 0.7, 3600, 1);
    }
  }

  if(isDefined(hvt)) {
    hvt.var_2854f94bebba5429 = var_2854f94bebba5429;

    foreach(agent in hvt.var_2854f94bebba5429) {
      agent.hvt = hvt;
      agent agent_utils::function_1874e18b42e6d814(&function_943d8dd3946c8611);
    }
  } else {
    activity_instance.var_23e165d519c09d13++;
    activity_instance namespace_b451b5202140ccde::function_855fd697c30b090c(activity_instance.var_23e165d519c09d13);
    script::demoforcesre("[HVT] hvt group spawned but no hvt alive! encounter:" + data.encounterbundle + data.origin);
  }

  activity_instance.var_e382e2985a6886d9++;

  if(activity_instance.var_e382e2985a6886d9 >= activity_instance.hvtcount) {
    activity_instance notify(#"hash_786bd037d20d0d80");
  }
}

function function_943d8dd3946c8611(dmg_struct) {
  if(isalive(self.hvt) && self.hvt.var_2854f94bebba5429 && dmg_struct.idamage >= self.health) {
    var_85488894d604da5b = 0;

    foreach(agent in self.hvt.var_2854f94bebba5429) {
      if(isalive(agent) && agent != self) {
        var_85488894d604da5b++;
      }
    }

    if(var_85488894d604da5b <= 3) {
      self.hvt notify(#"guards_down");
    }

    self.hvt.var_2854f94bebba5429 = arrayremove(self.hvt.var_2854f94bebba5429, self);
  }

  return -1;
}

function function_19cfa1ba96d68f70() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"hash_d60f4c5ebbb538c");
  var_4327a42b3d3871c0 = getdvarint(@ "hash_3db2eebf7ffb7b43", 0);
  var_c3fbca2e21ef566 = function_59c51b346780fb30();

  if(var_c3fbca2e21ef566.size < self.hvtcount) {
    assertmsg("<dev string:x109>");
    activity_instance_common::endactivity(activity_instance, 0);
    function_5cb583c25a06ddc2();
    return;
  }

  thread function_56f90eb83f964207();

  if(var_4327a42b3d3871c0) {
    spawn_hvt(var_c3fbca2e21ef566);
  }

  self.var_a52bae01c07ab50 = 0;

  while(!self.var_a52bae01c07ab50) {
    foreach(player in self.playerparticipants) {
      if(distance2dsquared(player.origin, self.var_11169ae0af2b5d18.origin) <= squared(self.circleradius)) {
        if(!var_4327a42b3d3871c0) {
          spawn_hvt(var_c3fbca2e21ef566);
        }

        foreach(hvt in self.var_45508395ef6c00e1) {
          if(isalive(hvt) && isDefined(hvt.spawn_struct)) {
            function_d79c902ea887a49(hvt);
          }
        }

        self.var_a52bae01c07ab50 = 1;
        self notify(#"hash_d60f4c5ebbb538c");
      }
    }

    wait 0.1;
  }
}

function private function_a4cdfe7e9b41e14c(player, isvisible) {
  if(!isDefined(self.var_f66fedb97aef24a)) {
    self.var_f66fedb97aef24a = [];
  }

  var_70e13df0d88147fa = arraycontains(self.var_f66fedb97aef24a, player);

  if(var_70e13df0d88147fa == isvisible) {
    return;
  }

  foreach(hvt in self.var_45508395ef6c00e1) {
    var_1348ae8d95a313d0 = hvt.spawn_struct.var_1348ae8d95a313d0;

    if(var_1348ae8d95a313d0) {
      if(isvisible) {
        namespace_d7fa4530141146a5::function_7c5730b9151d91([player], var_1348ae8d95a313d0);
        self.var_f66fedb97aef24a[self.var_f66fedb97aef24a.size] = player;
        continue;
      }

      namespace_d7fa4530141146a5::function_831cf83f2b250537([player], var_1348ae8d95a313d0);
      self.var_f66fedb97aef24a = arrayremove(self.var_f66fedb97aef24a, player);
    }
  }
}

function private function_421ca151b2062260(player, isvisible) {
  if(!isDefined(self.var_22bfaf81d930e0f0)) {
    self.var_22bfaf81d930e0f0 = [];
  }

  var_70e13df0d88147fa = arraycontains(self.var_22bfaf81d930e0f0, player);

  if(var_70e13df0d88147fa == isvisible) {
    return;
  }

  if(!game_utility::function_985c90b550503e0d()) {
    return;
  }

  if(isvisible) {
    namespace_d7fa4530141146a5::function_7c5730b9151d91([player], self.var_20c5d91dac05066c);
    game_utility::questcircle_showtoplayer(player);
    self.var_22bfaf81d930e0f0[self.var_22bfaf81d930e0f0.size] = player;
    return;
  }

  namespace_d7fa4530141146a5::function_831cf83f2b250537([player], self.var_20c5d91dac05066c);
  game_utility::questcircle_hidefromplayer(player);
  self.var_22bfaf81d930e0f0 = arrayremove(self.var_22bfaf81d930e0f0, player);
}

function private function_bce9037b484ee476(player) {
  if(!isDefined(self.var_22bfaf81d930e0f0)) {
    self.var_22bfaf81d930e0f0 = [];
  }

  if(!isDefined(self.var_f66fedb97aef24a)) {
    self.var_f66fedb97aef24a = [];
  }

  if(!isDefined(self.var_543ae12d7a379111)) {
    self.var_543ae12d7a379111 = [];
  }

  var_5cb71e08cc75bc8d = distance2dsquared(player.origin, self.var_11169ae0af2b5d18.origin) <= squared(self.circleradius);
  var_7d5851a1566d61b = arraycontains(self.var_22bfaf81d930e0f0, player);
  var_6d0d773899b5aaa7 = arraycontains(self.var_f66fedb97aef24a, player);

  if(var_5cb71e08cc75bc8d) {
    if(!var_6d0d773899b5aaa7) {
      function_a4cdfe7e9b41e14c(player, 1);
    }

    if(var_7d5851a1566d61b) {
      function_421ca151b2062260(player, 0);
    }

    if(!arraycontains(self.var_543ae12d7a379111, player)) {
      namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvehvtintelsecure", [player]);
      self.var_543ae12d7a379111[self.var_543ae12d7a379111.size] = player;
    }

    return;
  }

  if(!var_7d5851a1566d61b) {
    function_421ca151b2062260(player, 1);
  }

  if(var_6d0d773899b5aaa7) {
    function_a4cdfe7e9b41e14c(player, 0);
  }
}

function private function_6d9da23594d26e2c() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    foreach(player in self.playerparticipants) {
      function_bce9037b484ee476(player);
    }

    wait 0.1;
  }
}

function private spawn_hvt(var_c3fbca2e21ef566) {
  self.var_89f976db652f5d2b = [];

  for(i = 0; i < self.hvtcount; i++) {
    spawn_struct = var_c3fbca2e21ef566[i];

    if(!isDefined(spawn_struct.radius)) {
      iprintlnbold("<dev string:x152>");
    }

    encounter_name = spawn_struct.script_parameters ?? "sat_ob_contract_hvt_encounter_hvt";
    var_b7e6d2d89bfacd6 = spawn_struct.radius ?? 2000;
    var_6bad780df9856ad8 = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:" + encounter_name, spawn_struct.origin, var_b7e6d2d89bfacd6, 1, 0, 1, 2);
    function_64ac8c4e752f4dca(var_6bad780df9856ad8, 0);
    namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(var_6bad780df9856ad8, &function_d3d1f8f2530044ba, [self, spawn_struct]);
    self.var_89f976db652f5d2b[self.var_89f976db652f5d2b.size] = var_6bad780df9856ad8;
  }

  self waittill(#"hash_786bd037d20d0d80");
  var_b564d06c6abe9c09 = namespace_20068dc888f24d36::function_d12ca4c58fe5faf0();
  thread function_4020e6e2f32d2ab8(var_c3fbca2e21ef566, var_b564d06c6abe9c09);

  foreach(hvt in self.var_45508395ef6c00e1) {
    thread function_f1750127a47998ea(hvt);
    hvt thread function_25dc5352d9d2485b(self);
  }
}

function function_ba0be0e2b8cbedb0(var_edbd4062d5dad4a2) {
  self endon(#"engaging");
  self endon(#"death");
  self clearbtgoal(4);
  patroltarget = var_edbd4062d5dad4a2;

  while(true) {
    waitframe();
    self setbtgoalpos(4, getclosestpointonnavmesh(patroltarget.origin));

    while(distance2dsquared(self.origin, patroltarget.origin) > squared(200)) {
      waitframe();
    }

    var_14cfd715a8b90058 = undefined;

    if(isDefined(patroltarget.target)) {
      var_14cfd715a8b90058 = utility::getStruct(patroltarget.target, "targetname");
    }

    if(isDefined(var_14cfd715a8b90058)) {
      patroltarget = var_14cfd715a8b90058;
      continue;
    }

    self function_fa32376aaa88a7a2(self.origin, 5000);
    self setbtgoalstationary(4);
    break;
  }
}

function function_ca280f0ae2aa14e6(var_6dc70df829f1c073 = 1) {
  var_b42d1b496526aeda = var_6dc70df829f1c073 ? "ob_tactician_hvt" : "ob_soldier";

  if(isDefined(self.script_parameters)) {
    switch (self.script_parameters) {
      case #"hash_2453c9ffec9f5c20":
        var_b42d1b496526aeda = "ob_juggernaut_hvt";
        break;
      case #"hash_6191aaef9f922f96":
        var_b42d1b496526aeda = "ob_commander_hvt";
        break;
      case #"hash_62809a88ac559a3b":
        var_b42d1b496526aeda = "ob_hvt_bodyguard_cqb";
        break;
      case #"hash_739c251d9f76a270":
        var_b42d1b496526aeda = "ob_sniper";
        break;
      case #"hash_d5d252eb91d1700b":
        var_b42d1b496526aeda = "zombie_mangler_hvt";
        break;
      case #"hash_57f1e1130e644c8e":
        var_b42d1b496526aeda = "zombie_mimic_hvt";
        break;
      case #"hash_eb2d6ae532806496":
        var_b42d1b496526aeda = "zombie_ghoul";
        break;
      default:
        break;
    }
  }

  aitype = namespace_9d8e359c3b1041e5::get_aitype_by_subclass_sharedfunc(var_b42d1b496526aeda);
  return aitype;
}

function function_4020e6e2f32d2ab8(var_9bf8f6e8774348a4, owner) {
  foreach(struct in self.var_21e89ca92a696e36) {
    if(isDefined(struct.targetname)) {
      if(struct.targetname == self.var_11169ae0af2b5d18.target) {
        struct.var_75d90fd298f5aed1 = 1;
        continue;
      }

      foreach(p in var_9bf8f6e8774348a4) {
        if(struct.targetname == p.target) {
          struct.var_75d90fd298f5aed1 = 1;
          break;
        }
      }
    }
  }

  foreach(struct in self.var_21e89ca92a696e36) {
    if(!struct.var_75d90fd298f5aed1) {
      continue;
    }

    if(struct.script_noteworthy == "sentry") {
      if(self.difficulty_region != "difficulty_easy") {
        struct.var_39d44780b528c773 = 1;
        struct.var_b9ac62a4e325b4be = #"killstreak";
        namespace_20068dc888f24d36::function_dc1df167aa3886ac(struct, undefined, owner, 0, 1);
      }

      continue;
    }

    if(struct.script_noteworthy == "mine") {
      mine = namespace_b5d6686c7416637::function_9e645c16d9c070a7(struct.origin, undefined, owner, undefined, struct.angles, 1);

      if(getdvarint(@ "hash_d670f137f06e577f", 0)) {
        namespace_10644456bd81b45c::function_4d956586279ad989(mine);
      }

      self.traps.mines[self.traps.mines.size] = mine;
    }
  }
}

function function_70148327f63c5f4c(hvt, var_1c3dab802f8058bf) {
  hvt.var_de26f3e8433e0a1d = [];

  foreach(struct in self.var_b06de14f9ac851a5) {
    if(struct.targetname != var_1c3dab802f8058bf.target) {
      continue;
    }

    agent_type = struct function_ca280f0ae2aa14e6(0);
    agent = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(agent_type[0], struct.origin, struct.angles, "team_hundred_ninety");
    agent.var_8a9ba2c5037b5e33 = hvt;
    hvt.var_de26f3e8433e0a1d[hvt.var_de26f3e8433e0a1d.size] = agent;

    if(isDefined(agent)) {
      print3d(agent.origin, "<dev string:xfd>", (0, 1, 1), 0.9, 0.7, 3600, 1);
    }
  }
}

function private function_514c0f530e19e8fa() {
  var_f53b9668ae989029 = self.var_e7bab3ffc6588d73;

  if(isDefined(var_f53b9668ae989029)) {
    encounter_name = var_f53b9668ae989029.script_parameters;
    var_b7e6d2d89bfacd6 = var_f53b9668ae989029.radius ?? 2000;

    if(isDefined(encounter_name)) {
      self.var_3b81e97c7cad4f5a = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:" + encounter_name, var_f53b9668ae989029.origin, var_b7e6d2d89bfacd6, 1, 0, 1, 2);

      if(isDefined(self.var_3b81e97c7cad4f5a)) {
        userdata = spawnStruct();
        userdata.var_1cbf42a60beddd7f = self;
        namespace_76de21d55cf80789::function_52d1342183200a8f(self.var_3b81e97c7cad4f5a, &function_bd699fe433e50d16, userdata);
      }
    }
  }

  self.var_93c87cb64f5fd849 = [];
  var_2449df89c059dfea = "hvt_blocker_" + self.varianttag;
  scriptables = getentitylessscriptablearray(var_2449df89c059dfea, "targetname");

  foreach(scriptable in scriptables) {
    if(isDefined(scriptable.classname) && issubstr(scriptable.classname, "scriptable_blocker")) {
      scriptable utility::function_32b24db3127bff40("state", "visible");
      self.var_93c87cb64f5fd849[self.var_93c87cb64f5fd849.size] = scriptable;
    }
  }

  var_edd0cb6e9ee724e9 = "hvt_cover_" + self.varianttag;
  self.var_da9112fb5199f4a2 = namespace_b5d6686c7416637::function_a315cc5d1dee425a(var_edd0cb6e9ee724e9);
  waitframe();
  namespace_20068dc888f24d36::function_32cfd42b1e17145d();
}

function private function_59c51b346780fb30() {
  var_da7420b0bbfab014 = utility::array_randomize(self.var_4f88fbc35f60d907);
  var_4f88fbc35f60d907 = [];
  var_d932b462b3538148 = undefined;

  var_a63af39d5ec11874 = getDvar(@ "hash_41025d66893ffece", "<dev string:x1ac>");

  if(var_a63af39d5ec11874 != "<dev string:x1ac>") {
    foreach(p in var_da7420b0bbfab014) {
      if(p.script_label == var_a63af39d5ec11874) {
        var_d932b462b3538148 = var_a63af39d5ec11874;
        break;
      }
    }

    if(!isDefined(var_d932b462b3538148)) {
      iprintlnbold("<dev string:x1ad>" + var_a63af39d5ec11874 + "<dev string:x1cf>");
    } else {
      iprintlnbold("<dev string:x1d2>" + var_a63af39d5ec11874 + "<dev string:x1cf>");
    }
  }

  foreach(p in var_da7420b0bbfab014) {
    print3d(p.origin, p.script_label ?? "<dev string:x1e8>", (1, 0, 0), 1, 1, 3600, 1);

    if(!isDefined(var_d932b462b3538148) || p.script_label == var_d932b462b3538148) {
      var_4f88fbc35f60d907[var_4f88fbc35f60d907.size] = p;

      print3d(p.origin + (0, 0, 30), "<dev string:x1f8>", (0, 1, 0), 1, 1, 3600, 1);

      if(!isDefined(var_d932b462b3538148) && isDefined(p.script_label)) {
        var_d932b462b3538148 = p.script_label;
      }

      if(var_4f88fbc35f60d907.size >= self.hvtcount) {
        break;
      }
    }
  }

  if(var_4f88fbc35f60d907.size < self.hvtcount) {
    var_36a8b23c9e20ac18 = arrayremove(var_da7420b0bbfab014, var_4f88fbc35f60d907);

    foreach(p in var_36a8b23c9e20ac18) {
      var_4f88fbc35f60d907[var_4f88fbc35f60d907.size] = p;

      print3d(p.origin + (0, 0, 30), "<dev string:x1f8>", (0, 1, 0), 1, 1, 3600, 1);

      if(var_4f88fbc35f60d907.size == self.hvtcount) {
        break;
      }
    }
  }

  return var_4f88fbc35f60d907;
}

function function_8da5bc4d130c7164(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  level namespace_bb51c84aaaa8188f::function_be4c0727a998b18b(activity_instance);
  function_298ff085d8113e29();

  if(isDefined(self.var_89f976db652f5d2b)) {
    foreach(encounter in self.var_89f976db652f5d2b) {
      function_b43716082f77e5e5(encounter);
    }
  }

  if(isDefined(self.var_3b81e97c7cad4f5a)) {
    function_b43716082f77e5e5(self.var_3b81e97c7cad4f5a);
  }

  if(self.var_45508395ef6c00e1) {
    foreach(hvt in self.var_45508395ef6c00e1) {
      if(isalive(hvt)) {
        hvt clearbtgoal(4);
      }
    }
  }
}

function function_5cb583c25a06ddc2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  level namespace_bb51c84aaaa8188f::function_be4c0727a998b18b(activity_instance);
  function_298ff085d8113e29();

  if(self.var_45508395ef6c00e1) {
    foreach(hvt in self.var_45508395ef6c00e1) {
      hvt kill();
    }
  }

  namespace_b5d6686c7416637::function_3604220db3a0a0cf(self.var_da9112fb5199f4a2);
  namespace_20068dc888f24d36::function_efed3b94b1f93a();

  foreach(blocker in self.var_93c87cb64f5fd849) {
    blocker utility::function_32b24db3127bff40("state", "Hidden");
  }

  foreach(mine in self.traps.mines) {
    if(isDefined(mine)) {
      mine thread at_mine::at_mine_destroy();
    }
  }

  namespace_20068dc888f24d36::function_1467dab20b2d22();
}

function function_d36698c8c8078cb5() {
  if(isDefined(self.var_11169ae0af2b5d18)) {
    return self.var_11169ae0af2b5d18.origin;
  }
}

function function_f6df66a4581624c2(relevantinfostruct) {
  var_c786523ebe9c85c0 = 1;
  rewardspawnlocation = self.rewardspawnlocation ?? self.playerparticipants[0].origin;
  var_983974fc347bb3cb = namespace_e3929a09068f219a::function_f23d5e30cd73e104(rewardspawnlocation, var_c786523ebe9c85c0, self.var_75e77b50edf2374e);
  return var_983974fc347bb3cb;
}

function function_dd5f9b97aaa151bb(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(!self.var_a52bae01c07ab50 && isDefined(self.var_20c5d91dac05066c)) {
    foreach(player in player_list) {
      function_421ca151b2062260(player, 1);
    }
  }
}

function function_f7804f07728b5c1b(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    function_a4cdfe7e9b41e14c(player, 0);
    function_421ca151b2062260(player, 0);
  }
}

function function_7de9982c032c39c7(var_8fb6571535ac1544) {
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvehvtabandon", var_8fb6571535ac1544.playerlist);
}

function function_3daa2878c45d70df() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  waitframe();
  self.circleradius = self.var_11169ae0af2b5d18.radius ?? 3000;
  game_utility::questcircle_create("Search_Area_Contract_Ob", self.var_11169ae0af2b5d18.origin, self.circleradius);
}

function function_680831729806ee54(var_897dae3075ed501f, origin, radius, hvt) {
  if(!isDefined(self.var_a6d611a619ed094e)) {
    self.var_a6d611a619ed094e = [];
  }

  var_449d7f1417496a14 = utility::getrandompointincircle(origin, 800);
  var_683d73e5f436dc89 = spawnStruct();
  var_683d73e5f436dc89 game_utility::questcircle_create(var_897dae3075ed501f, var_449d7f1417496a14, radius);

  foreach(player in self.playerparticipants) {
    var_683d73e5f436dc89 game_utility::questcircle_showtoplayer(player);
  }

  hvt.mapcircle = var_683d73e5f436dc89.mapcircle;
  var_683d73e5f436dc89.var_446438f393921b41 = hvt.origin[2];
  self.var_a6d611a619ed094e[self.var_a6d611a619ed094e.size] = var_683d73e5f436dc89;
}

function function_298ff085d8113e29() {
  if(game_utility::function_985c90b550503e0d()) {
    game_utility::questcircle_delete();
  }

  if(isDefined(self.var_a6d611a619ed094e) && self.var_a6d611a619ed094e.size > 0) {
    foreach(var_fcb964ac6f23a112 in self.var_a6d611a619ed094e) {
      if(var_fcb964ac6f23a112 game_utility::function_985c90b550503e0d()) {
        var_fcb964ac6f23a112 game_utility::questcircle_delete();
      }
    }
  }
}

function function_19ec1276a1aae0ca(hvt) {
  if(!isDefined(hvt.mapcircle)) {
    return;
  }

  if(isDefined(self.var_a6d611a619ed094e) && self.var_a6d611a619ed094e.size > 0) {
    foreach(var_fcb964ac6f23a112 in self.var_a6d611a619ed094e) {
      if(var_fcb964ac6f23a112.mapcircle == hvt.mapcircle) {
        var_fcb964ac6f23a112 game_utility::questcircle_delete();
        hvt.mapcircle = undefined;
        return;
      }
    }

    hvt game_utility::questcircle_delete();
  }
}

function function_ced91adb6b90acdc() {
  var_3b734c3528e0386f = utility::getStructArray(self.varianttag, "script_noteworthy");

  if(var_3b734c3528e0386f.size != 1) {
    if(var_3b734c3528e0386f.size == 0) {
      logstring("HVT contract [ " + self.varianttag + " ] is not prpoerly set, make sure all Radiant entities assembled in new format ");
    } else {
      logstring("Duplicated master struct for HVT contract [ " + self.varianttag + " ] is detected, makesure the old hvt structure in Radiant be deleted and recompile the map ");
    }

    activity_instance_common::function_46135a69bddfec2c(self);
    return false;
  }

  return true;
}

function function_56f90eb83f964207() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(true) {
    if(getdvarint(@ "hash_f390306e771dad03", 0) == 1) {
      foreach(hvt in self.var_45508395ef6c00e1) {
        sphere(hvt.origin, 30, (0, 1, 0));

        if(isDefined(hvt.script_stealthgroup)) {
          print3d(hvt.origin + (0, 0, 15), "<dev string:x208>" + hvt.script_stealthgroup);
        }
      }
    }

    if(getdvarint(@ "hash_7b274659d11a613b", 0) == 1) {
      setDvar(@ "hash_7b274659d11a613b", 0);

      foreach(hvt in self.var_45508395ef6c00e1) {
        if(isalive(hvt)) {
          hvt kill();
          break;
        }
      }
    }

    waitframe();
  }
}

function function_6082e7865577c740() {
  activity_instance = self.activity_instance;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_f390306e771dad03", 0) == 1) {
      sphere(self.origin, 20, (0, 1, 0));
      var_163cfb28145ba080 = anglesToForward(self.angles) * 10;
      line(self.origin, self.origin + var_163cfb28145ba080, (0.9, 0.7, 0.6));
    }

    waitframe();
  }
}

function function_29031a45c0e5e511() {
  self endon(#"death");

  while(true) {
    var_be0fd60fa3aa8a4 = getdvarint(@ "hash_d78cd64e35bc256c", -1);

    if(var_be0fd60fa3aa8a4 != -1) {
      setDvar(@ "hash_d78cd64e35bc256c", -1);
      self setbtgoalstationary(var_be0fd60fa3aa8a4);
    }

    var_a3372e2f3e615746 = getdvarint(@ "hash_9897125fee85c93e", -1);

    if(var_a3372e2f3e615746 != -1) {
      setDvar(@ "hash_9897125fee85c93e", -1);
      self clearbtgoal(var_a3372e2f3e615746);
    }

    wait 1;
  }
}

# /