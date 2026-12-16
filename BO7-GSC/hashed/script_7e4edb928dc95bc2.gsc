/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7e4edb928dc95bc2.gsc
**********************************************/

#using script_148f412c569f3293;
#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_353e34c229ca1589;
#using script_3ab6e780a7cbd499;
#using script_49e4a4c208f44b76;
#using script_527a95758c08af24;
#using script_5c67a8e3564266df;
#using script_5dc2c78e95ce5a77;
#using script_60cd1c57e94be8d7;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using script_7b1e082b2533e255;
#using script_96d3ed6f46e10f4;
#using scripts\mp\ob\systems\ob_humans.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\turret;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_aianim;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_paths;
#using scripts\common\vehicle_spawn;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\supers;

#namespace namespace_c9d11ae8ba8f0b62;

function private autoexec __init__system__() {
  system::register(#"hash_8517770f2a9a46a5", #"activity_common", &function_2e8a5c986bf29933, undefined);
}

function private function_2e8a5c986bf29933() {
  activity_common::registeractivitytype("REV_OB_POSSESSED_CONVOY", &function_384091684b6960ba);
}

function private function_384091684b6960ba() {
  activity_common::function_944074f3079c1d4e("REV_OB_POSSESSED_CONVOY", 0, &function_a7f46c5a67a9e1c8);
  activity_common::function_944074f3079c1d4e("REV_OB_POSSESSED_CONVOY", 1, &function_7fa2a093caee7548);
  activity_common::function_944074f3079c1d4e("REV_OB_POSSESSED_CONVOY", 2, &function_2d317cce69cf8e84);
  activity_common::function_944074f3079c1d4e("REV_OB_POSSESSED_CONVOY", 3, &function_bcc0b746ca670d57);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_16b61f2e2dee08e9, "REV_OB_POSSESSED_CONVOY");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_11520660dfd8f169, "REV_OB_POSSESSED_CONVOY");
  activity_common::function_2dd4f07fa5c3e911("PlayerFocusedOnActivity", &function_feaae5fe969b09ca, "REV_OB_POSSESSED_CONVOY");
  activity_common::function_2dd4f07fa5c3e911("PlayerLoseFocusedOnActivity", &function_729b53f772f3cd08, "REV_OB_POSSESSED_CONVOY");
  level._effect["vfx_possessed_convoy_vehicle_smoke"] = loadfxasset("vfx_sat_wc_cradle_vehicle_core_smoke");
  level._effect["vfx_possessed_convoy_vehicle_destroyed"] = loadfxasset("vfx_sat_wc_cradle_vehicle_core_spawn");
  level._effect["vfx_possessed_convoy_core"] = loadfxasset("vfx_sat_wc_cradle_vehicle_core");
  level._effect["vfx_possessed_convoy_core_trail"] = loadfxasset("vfx_sat_wc_cradle_vehicle_core_trail");
  level._effect["vfx_possessed_convoy_core_impact"] = loadfxasset("vfx_sat_wc_cradle_vehicle_core_impact");
  level._effect["vfx_possessed_convoy_boss_spawn"] = loadfxasset("vfx_sat_wc_cradle_vehicle_core_boss_spawn_blast");
  level._effect["vfx_possessed_convoy_boss_cradle"] = loadfxasset("vfx_sat_wc_cradle_vehicle_core_boss_ambient");
  level._effect["vfx_possessed_convoy_boss_leg"] = loadfxasset("vfx_sat_wc_cradle_vehicle_core_boss_amb_leg");
}

function private function_a7f46c5a67a9e1c8() {
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_a0646ea679e6a7ef = [];
  self.var_4f13b854ede001b3 = [];
  self.var_8dddd9255c93bd16 = [];
  self.var_24bfbee1af3220e3 = undefined;
  self.var_c4ba58fd936d79f1 = utility::getStruct(self.varianttag, "targetname");

  if(!self.var_c4ba58fd936d79f1) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  self.var_24bfbee1af3220e3 = function_614c083b1ed89223();
  assert(self.var_24bfbee1af3220e3, "<dev string:x24>");
  function_7c841807160cd009(activityvariantdefinition);

  if(!self.var_c4ba58fd936d79f1) {
    assertmsg("<dev string:x4e>" + self.varianttag + "<dev string:x8a>");
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  self.var_9b040b9c079e0aed = "sg_" + self.varianttag;

  if(!function_ff2498f19618e5fa(self.var_9b040b9c079e0aed)) {
    stealthinitgroup(self.var_9b040b9c079e0aed);
  }

  iprintln("<dev string:x98>" + self.varianttag);

  self.var_d5ed03421f78dd64 = 0;
  self.var_f904fd9fe7b07a23 = 0;
  self.var_4b022c263b60c3d2 = [];
  self.var_89beb560ea6582d0 = self.defaultspeed;

  if(!level.var_e553079b4cb3ab15) {
    if(!level.var_c258c37af5be1295) {
      var_7c763fccabe32674 = [];
      regions = region_difficulty_manager::function_4f8f6054ecabf2dc();

      foreach(region in regions) {
        if(!level.var_e607236b193eb0c1.activityinstances[self.category][region.index]) {
          continue;
        }

        instances = level.var_e607236b193eb0c1.activityinstances[self.category][region.index][self.type];

        if(!instances) {
          continue;
        }

        foreach(var_1a214a8d43fddc40 in instances) {
          var_7c763fccabe32674[var_7c763fccabe32674.size] = var_1a214a8d43fddc40.name;
        }
      }

      level.var_c258c37af5be1295 = utility::array_random(var_7c763fccabe32674);
    }

    if(self.varianttag != level.var_c258c37af5be1295) {
      activity_instance_common::function_9aeeabe50fc9cc3e(self);
      return;
    }
  }

  start_time = self.var_e35542b25867e213;

  if(self.var_42bc5fe839764f5 > self.var_e35542b25867e213) {
    start_time = randomintrange(self.var_e35542b25867e213, self.var_42bc5fe839764f5);
  }

  start_time = function_b1d0019c5f98840c("start_wait", start_time);

  if(start_time) {
    wait start_time;
  }

  level.var_e553079b4cb3ab15 = 1;
  thread function_e0a33c63135e5652();
  self waittill(#"hash_7304c480251dd835");
  function_d76ad68a7ccfd2db();
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, self);
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, 0, self.var_4b022c263b60c3d2.size);
  activity_instance_common::function_46135a69bddfec2c(self);
}

function private function_7fa2a093caee7548() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread function_4787d393f31ccaf0();
  thread function_63eb981bb55153b7();
  thread function_1bcd8f3bb0880b12();
  thread function_43dc512863e62872();

  foreach(var_d2b4492f50b7f3b7 in self.var_4b022c263b60c3d2) {
    namespace_fc551ddb42d30e0b::function_9846981f8d3b8539(var_d2b4492f50b7f3b7);
  }

  self waittill(#"hash_86d1c5722e8dc5c7", var_4445b1552c9f5286);
  self.var_9fc1b1804429939 = 1;
  wait 1;
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, self);
  namespace_9085ae059032a84f::updateprogress(0, self, 1);
  namespace_fba73d9f6b95e388::function_faeba2b042cc0dd6(self);
  waittime = 2;

  if(self.var_ef25c7257619a9ea) {
    waittime = max(waittime, self.var_ef25c7257619a9ea - 2);
  }

  wait waittime;
  thread function_7030eb5333c955a2(var_4445b1552c9f5286);
  self waittill(#"boss_killed");
  self.boss_killed = 1;
  function_7e78683b28a5b7b4();
  wait 4;
  function_125852f491cf7e5d();
  activity_instance_common::endactivity(self, 1);
}

function private function_2d317cce69cf8e84() {
  function_21c9ac90c638bd6d();
}

function private function_bcc0b746ca670d57() {
  function_21c9ac90c638bd6d();
}

function private function_21c9ac90c638bd6d() {
  if(self.var_e814baa69305ee8a) {
    namespace_fc551ddb42d30e0b::function_27eb33c611286cd9(self.var_e814baa69305ee8a);
    self.var_e814baa69305ee8a = undefined;
  }

  if(self.var_4b022c263b60c3d2) {
    foreach(vehicle in self.var_4b022c263b60c3d2) {
      function_64ac8c4e752f4dca(vehicle.var_7cb62ed461d8c370, 1);
      namespace_76de21d55cf80789::function_1010ba035d94f9f1(vehicle.var_7cb62ed461d8c370);
      vehicle dodamage(vehicle.health, vehicle.origin, vehicle, vehicle, "MOD_CRUSH");
      vehicle.var_1c964b7c7f70ff9a = undefined;
      vehicle.var_ca0aadbba0844940 = undefined;
    }

    self.var_4b022c263b60c3d2 = undefined;
  }

  foreach(var_4b47655c33f51e24 in self.var_504cde334f2cc087) {
    var_4b47655c33f51e24 delete();
  }

  self.var_504cde334f2cc087 = undefined;

  if(self.var_d364d35080283290) {
    self.var_d364d35080283290 delete();
    self.var_d364d35080283290 = undefined;
  }

  if(self.var_f5c7f59b645e1f2c) {
    self.var_f5c7f59b645e1f2c = undefined;
  }

  game_utility::questcircle_delete();

  if(self.spatialzonecontainer) {
    spatial_zone_container::function_4f9fccd04a537897(self.spatialzonecontainer, "boss_fight_zone");
    spatial_zone_container::function_ddcd5f35f0032b25(self.spatialzonecontainer, "boss_fight_zone", self.var_3489737e43ed9b97);
    self.spatialzonecontainer = undefined;
  }

  function_8e302dfe57cb4d2e(self.playerparticipants);
  namespace_fba73d9f6b95e388::function_61aa7b6027b4191e(self);
}

function private function_16b61f2e2dee08e9(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(self.boss) {
    function_57ef2f4341a81279(player_list);
  }

  if(isDefined(self.objidnum)) {
    foreach(player in player_list) {
      objective_addclienttomask(self.objidnum, player);
    }
  }
}

function private function_11520660dfd8f169(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  function_8e302dfe57cb4d2e(player_list);

  if(game_utility::function_985c90b550503e0d()) {
    foreach(player in player_list) {
      game_utility::questcircle_hidefromplayer(player);
    }
  }

  if(isDefined(self.objidnum)) {
    foreach(player in player_list) {
      objective_removeclientfrommask(self.objidnum, player);
    }
  }
}

function private function_feaae5fe969b09ca(relevantinfostruct) {
  if(game_utility::function_985c90b550503e0d()) {
    foreach(player in relevantinfostruct.playerlist) {
      game_utility::questcircle_showtoplayer(player);
    }
  }
}

function private function_729b53f772f3cd08(relevantinfostruct) {
  if(game_utility::function_985c90b550503e0d()) {
    foreach(player in relevantinfostruct.playerlist) {
      game_utility::questcircle_hidefromplayer(player);
    }
  }
}

function function_614c083b1ed89223() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_ca257099ad30b077 = self.var_c4ba58fd936d79f1 game_utility_mp::get_linked_vehicle_nodes();
  var_ca257099ad30b077 = arrayrandomize(var_ca257099ad30b077);

  foreach(startnode in var_ca257099ad30b077) {
    player = function_47c86977a18df38b(level.players, startnode.origin, 1500);

    if(player) {
      continue;
    }

    players = player_utility::script_getplayersinradius(startnode.origin, 3000);

    if(players.size == 0) {
      return startnode;
    }

    foreach(player in players) {
      var_8eba82ead0f19157 = trace::ray_trace_passed(player getEye(), startnode.origin + (0, 0, 30), [player]);

      if(var_8eba82ead0f19157 == 0) {
        return startnode;
      }
    }
  }

  return utility::array_random(var_ca257099ad30b077);
}

function function_7c841807160cd009(var_9d6023f5007b33a6) {
  self.difficulty_region = "difficulty5";

  if(!var_9d6023f5007b33a6) {
    assertmsg("<dev string:xbb>");
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  self.ai_team = var_9d6023f5007b33a6.aiteam ?? "team_hundred_ninety";
  self.slowspeed = var_9d6023f5007b33a6.slowspeed ?? 12;
  self.highspeed = var_9d6023f5007b33a6.highspeed ?? 25;
  self.disablecaralarm = var_9d6023f5007b33a6.disablecaralarm;
  self.defaultspeed = self.slowspeed;
  self.var_7d7a32be78c7fc98 = [];

  for(i = 0; i < var_9d6023f5007b33a6.convoyvehicles.size; i++) {
    self.var_7d7a32be78c7fc98[i] = spawnStruct();
    self.var_7d7a32be78c7fc98[i].riderencounter = "ai_encounter:" + var_9d6023f5007b33a6.convoyvehicles[i].variant_object.riderencounter;
    self.var_7d7a32be78c7fc98[i].vehicleref = var_9d6023f5007b33a6.convoyvehicles[i].variant_object.vehicle;
  }

  self.var_2c7df72824504573 = 0;
  self.var_124d37318b71248a = var_9d6023f5007b33a6.var_b0e7811b12bc18cd;
  self.var_124d37318b71248a = function_b1d0019c5f98840c("min_boss_damage_ratio", self.var_124d37318b71248a);
  self.var_e35542b25867e213 = var_9d6023f5007b33a6.minstarttime;
  self.var_42bc5fe839764f5 = var_9d6023f5007b33a6.maxstarttime;
}

function function_e0a33c63135e5652() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_6faf532ba54370ae = self.var_24bfbee1af3220e3;

  while(true) {
    wait 1;
    players = player_utility::script_getplayersinradius(var_6faf532ba54370ae.origin, 2000);

    if(players.size == 0) {
      break;
    }
  }

  self notify(#"hash_7304c480251dd835");
}

function function_d76ad68a7ccfd2db() {
  self.var_4b022c263b60c3d2 = function_b74570f234379cf9();
  self.var_a0646ea679e6a7ef = arraycombine(self.var_a0646ea679e6a7ef, self.var_4b022c263b60c3d2);
  self.var_d5ed03421f78dd64 = self.var_a0646ea679e6a7ef.size;
  self.spawned_vehicles = self.var_a0646ea679e6a7ef;
  self.var_4b022c263b60c3d2 = utility::array_sort_by_script_index(self.var_4b022c263b60c3d2);

  foreach(var_d2b4492f50b7f3b7 in self.var_4b022c263b60c3d2) {
    var_d2b4492f50b7f3b7 thread function_9ce1e03040093ca9(self);
    var_d2b4492f50b7f3b7 thread namespace_fc551ddb42d30e0b::function_2159092914a60ce0();

    foreach(rider in var_d2b4492f50b7f3b7.riders) {
      rider.lastvehicle = var_d2b4492f50b7f3b7;
    }
  }

  thread function_57bb4ee3aafa6aa5();
  namespace_fc551ddb42d30e0b::function_9cdbb19f45afeec3();
  self.var_e814baa69305ee8a = namespace_fc551ddb42d30e0b::function_8ccf719b775fd5a0(self.var_4b022c263b60c3d2);
}

function function_b74570f234379cf9(var_1ebf041fca0a7187, var_51e40484914ec439) {
  vehiclearray = [];
  spawndata = spawnStruct();
  spawndata.angles = self.var_24bfbee1af3220e3.angles;
  spawndata.team = self.ai_team;
  spawndata.initai = 1;
  spawndata vehicle_spawn::prevent_respawn();
  spawndata.var_499a16b493ff31ed = 1;
  spawndata.triggerrecycle = 1;
  offsetdirection = vectorNormalize(anglesToForward(self.var_24bfbee1af3220e3.angles) * (1, 1, 0));
  offsetstep = 640;
  self.var_3c36dd21087ec828 = [];

  for(index = 0; index < self.var_7d7a32be78c7fc98.size; index++) {
    var_77c8c5497c88f2e4 = randomfloatrange(10, 35);
    var_1b299177a948cca7 = offsetstep + var_77c8c5497c88f2e4;
    spawndata.origin = self.var_24bfbee1af3220e3.origin - offsetdirection * index * var_1b299177a948cca7 + (0, 0, 100);
    vehicle = undefined;
    self.var_3c36dd21087ec828[index] = spawnStruct();
    vehicle = vehicle::spawn(self.var_7d7a32be78c7fc98[index].vehicleref, spawndata);
    assert(vehicle, "<dev string:xf0>");
    var_b3585af3ed752977 = getdvarfloat(@ "hash_b28aec22f9245ae7", 1.43);
    vehicle forcenetfieldhighlod(1);
    vehicle.riders = [];
    vehicle.unloadque = [];
    vehicle.unload_group = "all";
    vehicle.maxhealth *= var_b3585af3ed752977;
    vehicle.health = vehicle.maxhealth;
    vehicle utility::ent_flag_init("armored_convoy_spawned");
    vehicle vehicle_aianim::handle_attached_guys();
    turrets = vehicle::get_turrets(vehicle);

    if(turrets.size > 0) {
      var_dc5156131000b997 = getarraykey(turrets, 0);
      vehicle.mgturret = [];
      vehicle.mgturret[0] = turrets[var_dc5156131000b997];
      vehicle turret::function_2e0a246d12d5e047(&function_d327ab4c0ad1af1);
      vehicle turret::function_40a195262f7f99ab(1, level.teamnamelist);
      vehicle.var_8d709d1797b48f07 = 1;
    }

    function_98170e604b0c65fe(self, self.var_3c36dd21087ec828[index], spawndata.origin, index, vehicle);
    assert(self.var_3c36dd21087ec828[index].var_20b91e17abb8a3a8.size > 0, "<dev string:x10f>");
    vehicledata = vehicle::get_data(self.var_7d7a32be78c7fc98[index].vehicleref);

    if(self.var_3c36dd21087ec828[index].var_20b91e17abb8a3a8.size > vehicledata.aiseats.size) {
      errormsg = "Error - AI encounter " + self.var_7d7a32be78c7fc98[index].riderencounter;
      errormsg = errormsg + " spawned " + self.var_3c36dd21087ec828[index].var_20b91e17abb8a3a8.size;
      errormsg = errormsg + " riders, but vehicle " + self.var_7d7a32be78c7fc98[index].vehicleref;
      errormsg = errormsg + " has only " + vehicledata.aiseats.size + " seats!";
      assertmsg(errormsg);
    }

    vehicle.script_index = index;
    vehicle.var_3a92d7abfab8b5d9 = 0;
    vehicle.var_1f9d76cca64c48f6 = 1;

    if(self.disablecaralarm) {
      vehicle.playedcaralarm = 1;
    }

    vehicle.var_a5f34fcc4fb8b328 = 0;
    vehicle_occupancy::set_team(vehicle, "team_hundred_ninety");
    function_3eba74df17ff1b63(vehicle, 0);
    vehicle.var_ca0aadbba0844940 = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_activity_possessed_convoy_vehicle_tac_map_marker", 0, 0);
    objidpoolmanager::update_objective_onentity(vehicle.var_ca0aadbba0844940, vehicle);
    objidpoolmanager::update_objective_setzoffset(vehicle.var_ca0aadbba0844940, 200);
    function_34727259ee427d0c(vehicle.var_ca0aadbba0844940);
    vehicle.var_1c964b7c7f70ff9a = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_activity_possessed_convoy_vehicle_marker", 0, 1);
    objidpoolmanager::update_objective_onentity(vehicle.var_1c964b7c7f70ff9a, vehicle);
    objidpoolmanager::update_objective_setzoffset(vehicle.var_1c964b7c7f70ff9a, 200);
    objective_showtoplayersinmask(vehicle.var_1c964b7c7f70ff9a);
    objective_removeallfrommask(vehicle.var_1c964b7c7f70ff9a);
    playFXOnTag(utility::getfx("vfx_possessed_convoy_vehicle_smoke"), vehicle, "tag_attach");
    vehicle setscriptablepartstate(#"single", #"vehicle_unusable_pingable");
    vehicle function_dcec66d7b085ac29();
    vehicle.attractor = zombie_attractor_manager::add_attractor(vehicle, 4, 2000, 0, undefined, &function_b9bad04b80b67f19);
    vehicle.attractor.ownervehicle = vehicle;
    vehicle.attractor.skipteamcheck = 1;
    vehicle thread function_55953ac4e7f96bc8(self);
    vehicle thread function_5a36dda54b02ffe7(self);
    vehicle thread function_8a47a3111e9ff27a(self);
    vehicle thread function_151f845316f5e109(self);
    thread activity_participation::function_d041ee0ec570299d(vehicle);
    vehiclearray[vehiclearray.size] = vehicle;
    waitframe();
  }

  return vehiclearray;
}

function function_dcec66d7b085ac29(var_3c09ff595c6166a9 = 1, addpath = 1, var_d2b2b98d77c9c0 = 0) {
  if(var_3c09ff595c6166a9) {
    if(!self hascomponent("p2p")) {
      self addcomponent("p2p");
    }
  }

  if(addpath) {
    if(!self hascomponent("path")) {
      self addcomponent("path");
    }
  }

  if(var_d2b2b98d77c9c0) {
    if(!self hascomponent("animator")) {
      self addcomponent("animator");
    }
  }

  if(self hascomponent("p2p")) {
    self function_eb88c4e66edbc855("p2p", "checkStuck", 0);
    self function_eb88c4e66edbc855("p2p", "brakeAtGoal", 1);
    self function_eb88c4e66edbc855("p2p", "automaticNormal", 1);
    self function_eb88c4e66edbc855("p2p", "brakeOnGoalGasbrake", 1);
    self function_eb88c4e66edbc855("p2p", "goalPoint", self.origin);
    self function_eb88c4e66edbc855("p2p", "goalThreshold", 200);
    self function_eb88c4e66edbc855("p2p", "throttleSpeedThreshold", 1);
    self function_eb88c4e66edbc855("p2p", "automaticFastTopspeedFraction", 1);
    self function_eb88c4e66edbc855("p2p", "throttleSpeedFarBelow", 1);
    self function_eb88c4e66edbc855("p2p", "throttleSpeedFarAbove", 4);
    self function_eb88c4e66edbc855("p2p", "throttleSpeedClose", 2);
    self function_eb88c4e66edbc855("p2p", "gasToStopMovement", 0.9);
    self function_eb88c4e66edbc855("p2p", "steeringMultiplier", 2);
  }

  if(self hascomponent("path")) {
    self function_eb88c4e66edbc855("path", "radiusToStep", 300);
  }

  self.dontunloadonend = 1;
}

function private function_d327ab4c0ad1af1(target, turretindex) {
  if(!isalive(target)) {
    return false;
  }

  if(target.notarget) {
    return false;
  }

  if(target.inlaststand) {
    return false;
  }

  if(target supers_mp::function_60dbd7e2f1b02c22()) {
    return false;
  }

  return true;
}

function private function_57bb4ee3aafa6aa5() {
  self notify(#"hash_7757e429b76edc18");
  self endon(#"hash_7757e429b76edc18");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"under_attack");
  self endon(#"unloaded");
  assert(self.var_a0646ea679e6a7ef);
  assert(self.var_4b022c263b60c3d2);
  assert(self.var_89beb560ea6582d0);
  thread function_6cc16cd7159dc72();

  while(self.var_4b022c263b60c3d2.size > 1) {
    self.var_a0646ea679e6a7ef = function_46f9072493651dc9(self.var_a0646ea679e6a7ef);
    self.var_4b022c263b60c3d2 = function_46f9072493651dc9(self.var_4b022c263b60c3d2);
    convoyvehicles = self.var_4b022c263b60c3d2;

    if(self.var_e814baa69305ee8a.var_f3a3f0dcebe63aa6) {
      waitframe();
      continue;
    }

    drawdebug = getdvarint(@ "hash_67411f60c7ab4996", 0) > 0;

    if(drawdebug) {
      for(index = 0; index < convoyvehicles.size; index++) {
        print3d(convoyvehicles[index].origin, "<dev string:x124>" + convoyvehicles[index].veh_speed + "<dev string:x125>" + self.var_89beb560ea6582d0, (1, 1, 1), 1, 1, 1, 1);
      }
    }

    var_4adbd49fa8ee3cb5 = convoyvehicles[0].var_c533293b01e34038 < 2250000;

    if(self.var_89beb560ea6582d0 == 0 || convoyvehicles[0].veh_speed < self.var_89beb560ea6582d0 * 0.8 || var_4adbd49fa8ee3cb5) {
      if(var_4adbd49fa8ee3cb5) {
        for(index = 0; index < convoyvehicles.size; index++) {
          if(convoyvehicles[index].p2p_speed > self.var_89beb560ea6582d0) {
            convoyvehicles[index] function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(self.var_89beb560ea6582d0));
            convoyvehicles[index].p2p_speed = self.var_89beb560ea6582d0;
          }
        }
      }

      waitframe();
      continue;
    }

    offsetpositions = [];
    offsetdistance = 640;
    projectedpositions = [];

    for(index = 0; index < convoyvehicles.size; index++) {
      if(index > 0) {
        leadorigin = convoyvehicles[index - 1].origin;
        leadforward = vectorNormalize(anglesToForward(convoyvehicles[index - 1].angles * (0, 1, 0)));
        offsetpositions[offsetpositions.size] = leadorigin - leadforward * offsetdistance;
        vehicledirection = convoyvehicles[index].origin - leadorigin;
        var_45f4531f94229ec5 = vectordot2(vehicledirection, leadforward, 0);
        projectedpositions[projectedpositions.size] = leadorigin + leadforward * var_45f4531f94229ec5;
        continue;
      }

      offsetpositions[offsetpositions.size] = convoyvehicles[index].origin;
      projectedpositions[projectedpositions.size] = convoyvehicles[index].origin;
    }

    if(offsetpositions.size > 1) {
      drawdebug = getdvarint(@ "hash_67411f60c7ab4996", 0) > 0;

      if(drawdebug) {
        for(index = 1; index < offsetpositions.size; index++) {
          color = (1, 0.5, 0.1);
          line(convoyvehicles[index - 1].origin, offsetpositions[index], color, 1, 0, 1);
          sphere(offsetpositions[index], 10, color, 0, 1);
        }
      }

      for(index = 1; index < projectedpositions.size; index++) {
        if(convoyvehicles[index].var_d92971aa060653fd) {
          continue;
        }

        leadforward = vectorNormalize(anglesToForward(convoyvehicles[index - 1].angles * (0, 1, 0)));
        var_986b7951e7bc00e1 = vectorNormalize(projectedpositions[index] - offsetpositions[index]);
        var_415e27a7dd8fa602 = vectordot2(var_986b7951e7bc00e1, leadforward, 0);
        vehicleforward = vectorNormalize(anglesToForward(convoyvehicles[index].angles * (0, 1, 0)));
        var_505aba861041d728 = vectordot2(vehicleforward, leadforward, 0);

        if(var_505aba861041d728 > 0) {
          if(var_415e27a7dd8fa602 > cos(45)) {
            newspeed = self.var_89beb560ea6582d0 * 0.9;

            if(index > 1 && convoyvehicles[index - 1].p2p_speed) {
              newspeed = convoyvehicles[index - 1].p2p_speed * 0.9;
            }

            convoyvehicles[index] function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(newspeed));
            convoyvehicles[index].p2p_speed = newspeed;
          } else if(!var_4adbd49fa8ee3cb5) {
            newspeed = self.var_89beb560ea6582d0 * 1.1;
            convoyvehicles[index] function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(newspeed));
            convoyvehicles[index].p2p_speed = newspeed;
          }
        } else if(!var_4adbd49fa8ee3cb5) {
          var_a5c3db95671ed9af = distance2dsquared(convoyvehicles[index - 1].origin, convoyvehicles[index].origin);

          if(var_a5c3db95671ed9af > 1000000) {
            newspeed = self.var_89beb560ea6582d0 * 1.1;
            convoyvehicles[index] function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(newspeed));
            convoyvehicles[index].p2p_speed = newspeed;
          }
        }

        drawdebug = getdvarint(@ "hash_67411f60c7ab4996", 0) > 0;

        if(drawdebug) {
          color = (1, 0.75, 0.8);

          if(var_415e27a7dd8fa602 > cos(45)) {
            color = (0, 1, 0);
          }

          line(projectedpositions[index], convoyvehicles[index].origin, color, 1, 0, 1);

          if(var_505aba861041d728 > 0) {
            sphere(projectedpositions[index], 8, color, 0, 1);
          }
        }

      }
    }

    waitframe();
  }
}

function function_3eba74df17ff1b63(vehicle, var_bed9b53b2f85501d) {
  instancedataforvehicle = vehicle_interact::function_29894e0fa6bf739(vehicle, undefined, 1);

  if(!instancedataforvehicle) {
    return;
  }

  if(var_bed9b53b2f85501d) {
    if(instancedataforvehicle.disabledbyallow <= 0) {
      return;
    }
  }

  vehicle_interact::allow_use(vehicle, var_bed9b53b2f85501d);
}

function private function_34727259ee427d0c(objidnum) {
  var_69d5f874185e2a53 = function_43b5ed5a14a56573(#"hash_44b3eaaef88d4051", %"hovercard:hovercard_sat_ob_possessed_convoy_objective_marker");
  function_3f1a6a0ae5901866(objidnum, var_69d5f874185e2a53);
}

function function_55953ac4e7f96bc8(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death");
  self endon(#"entitydeleted");
  self endon(#"leavepath_unload");
  n_distance = 16000000;

  if(!isDefined(activityinstance.var_35f3ffa518fd410e)) {
    activityinstance.var_35f3ffa518fd410e = 0;
  }

  while(true) {
    if(self.isdestroyed) {
      return;
    }

    self waittill(#"damage", amount, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);
    attackerplayer = isPlayer(attacker) ? attacker : attacker.owner;

    if(isPlayer(attackerplayer)) {
      activityinstance function_52488353fe53e7b8(attackerplayer);
    }

    if(isPlayer(attacker) && distancesquared(self.origin, attacker.origin) <= n_distance && !activityinstance.var_35f3ffa518fd410e) {
      activityinstance notify(#"under_attack");
      activityinstance.var_35f3ffa518fd410e = 1;
      function_89d3ca1269040368(activityinstance, 0, attacker);
    }

    if(self.health < self.maxhealth * 0.5) {
      self notify(#"damage_heavy");
      break;
    }

    waitframe();
  }
}

function function_151f845316f5e109(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death");
  self endon(#"entitydeleted");
  self endon(#"leavepath_unload");

  while(true) {
    if(self.isdestroyed) {
      return;
    }

    self waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent, collzone);

    if(ent.streakinfo && ent.streakinfo.streakname == "remote_turret") {
      ent dodamage(ent.maxhealth, ent.origin, self, self, "MOD_CRUSH");
    }

    waitframe();
  }
}

function function_89d3ca1269040368(activity_instance, var_7e84a1b2d6501f11, attacker) {
  activity_instance namespace_20068dc888f24d36::function_894ac80e038636c5("wcaconvoyfight", [attacker]);
}

function function_5a36dda54b02ffe7(activityinstance) {
  self endon(#"entitydeleted");
  self waittill(#"death");
  activityinstance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_1c964b7c7f70ff9a);
  self.var_1c964b7c7f70ff9a = undefined;
  activityinstance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_ca0aadbba0844940);
  self.var_ca0aadbba0844940 = undefined;
  earthquake(0.5, 1, self.origin, 1500);
  stopFXOnTag(utility::getfx("vfx_possessed_convoy_vehicle_smoke"), self, "tag_origin");

  if(activity_instance_common::getactivitystate(activityinstance) == "Active") {
    activityinstance notify(#"vfx_move_stop");
    function_64ac8c4e752f4dca(self.var_7cb62ed461d8c370, 1);
    activityinstance namespace_76de21d55cf80789::function_1010ba035d94f9f1(self.var_7cb62ed461d8c370);
    activityinstance.var_4b022c263b60c3d2 = arrayremove(activityinstance.var_4b022c263b60c3d2, self);

    if(activityinstance.var_4b022c263b60c3d2.size == 0) {
      angle = randomfloat(360);
      var_4445b1552c9f5286 = (self.origin[0] + 500 * cos(angle), self.origin[1] + 500 * sin(angle), self.origin[2]);
      var_4445b1552c9f5286 = getclosestpointonnavmesh(var_4445b1552c9f5286);
      activityinstance.var_4445b1552c9f5286 = var_4445b1552c9f5286;
      activityinstance notify(#"hash_86d1c5722e8dc5c7", var_4445b1552c9f5286);
    }

    progress = activityinstance.var_7d7a32be78c7fc98.size - activityinstance.var_4b022c263b60c3d2.size;
    progress = max(0, progress);
    namespace_9085ae059032a84f::updateprogress(progress, activityinstance);
    var_4b47655c33f51e24 = spawn("script_model", self.origin + (0, 0, 100));
    var_4b47655c33f51e24 setModel("tag_origin");
    playFXOnTag(utility::getfx("vfx_possessed_convoy_vehicle_destroyed"), var_4b47655c33f51e24, "tag_origin");

    if(!isDefined(activityinstance.var_504cde334f2cc087)) {
      activityinstance.var_504cde334f2cc087 = [];
    }

    activityinstance.var_504cde334f2cc087[activityinstance.var_504cde334f2cc087.size] = var_4b47655c33f51e24;
    activityinstance function_d7ac5ab3846e73fa();
    activityinstance thread function_e7a6e3115fd5d2ca(var_4b47655c33f51e24);
  }
}

function function_e7a6e3115fd5d2ca(var_4b47655c33f51e24) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_4b47655c33f51e24 endon(#"death");
  var_4b47655c33f51e24 endon(#"entitydeleted");
  var_4b47655c33f51e24 moveTo(var_4b47655c33f51e24.origin + (0, 0, 100), 0.5);
  wait 0.5;
  playFXOnTag(utility::getfx("vfx_possessed_convoy_core"), var_4b47655c33f51e24, "tag_origin");
  playFXOnTag(utility::getfx("vfx_possessed_convoy_core_trail"), var_4b47655c33f51e24, "tag_origin");
  wait 0.5;
  stopFXOnTag(utility::getfx("vfx_possessed_convoy_vehicle_destroyed"), var_4b47655c33f51e24, "tag_origin");
  var_b6eefb5a1ed14f8c = 0;

  if(self.var_4b022c263b60c3d2.size == 0) {
    var_b6eefb5a1ed14f8c = 1;
  }

  while(true) {
    closest_point = self.var_4445b1552c9f5286;
    target_ent = undefined;

    foreach(vehicle in self.var_4b022c263b60c3d2) {
      if(!closest_point || distance2dsquared(var_4b47655c33f51e24.origin, vehicle.origin) < distance2dsquared(var_4b47655c33f51e24.origin, closest_point)) {
        target_ent = vehicle;
        closest_point = vehicle.origin;
      }
    }

    if(!closest_point) {
      assert(closest_point, "<dev string:x127>");
      return;
    }

    movetime = self.var_ef25c7257619a9ea;

    if(var_b6eefb5a1ed14f8c) {
      movetime -= 1;
    }

    thread function_6c658cbe87d25d30(var_4b47655c33f51e24, var_4b47655c33f51e24.origin, closest_point, target_ent, movetime);
    results = utility::waittill_any_ents_return_params(self, "vfx_move_stop", var_4b47655c33f51e24, "vfx_move_finished");

    if(results["message"] == "vfx_move_finished") {
      break;
    }
  }

  wait 2;
  stopFXOnTag(utility::getfx("vfx_possessed_convoy_core_impact"), var_4b47655c33f51e24, "tag_origin");
  self.var_504cde334f2cc087 = arrayremove(self.var_504cde334f2cc087, var_4b47655c33f51e24);
  var_4b47655c33f51e24 delete();
}

function function_d7ac5ab3846e73fa() {
  var_f0d8f523b93232e4 = 0;

  foreach(var_4b47655c33f51e24 in self.var_504cde334f2cc087) {
    closest_point = self.var_4445b1552c9f5286;

    foreach(vehicle in self.var_4b022c263b60c3d2) {
      if(!closest_point || distance2dsquared(var_4b47655c33f51e24.origin, vehicle.origin) < distance2dsquared(var_4b47655c33f51e24.origin, closest_point)) {
        closest_point = vehicle.origin;
      }
    }

    move_time = distance2d(closest_point, var_4b47655c33f51e24.origin) / 1000;

    if(move_time > var_f0d8f523b93232e4) {
      var_f0d8f523b93232e4 = move_time;
    }
  }

  var_f0d8f523b93232e4 = max(2, var_f0d8f523b93232e4);
  self.var_ef25c7257619a9ea = var_f0d8f523b93232e4;
}

function function_6c658cbe87d25d30(var_4b47655c33f51e24, start_pos, end_pos, target_ent, duration) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"vfx_move_stop");
  var_4b47655c33f51e24 endon(#"death");
  var_4b47655c33f51e24 endon(#"entitydeleted");
  var_5101094910e8d1bf = vectorNormalize(anglestoleft(vectortoangles(end_pos - start_pos)));
  var_a8acd0b6c91e3da8 = var_5101094910e8d1bf * 150 * randomfloatrange(-1, 1);
  var_39fac6699352a642 = (0, 0, randomint(50) * 2 + 50);
  control_pos = (start_pos + end_pos) / 2 + var_a8acd0b6c91e3da8 + var_39fac6699352a642;
  var_e60a1bd3f33bc47d = 0;

  var_e60a1bd3f33bc47d = function_a5cd5a36ccebe58("<dev string:x142>", 0);

  if(var_e60a1bd3f33bc47d) {
    sphere(control_pos, 15, (1, 0, 0), 0, int(duration * 10 / level.framedurationseconds));
  }

  start_point = start_pos;
  control_point = control_pos;
  end_point = end_pos;
  t = 0;
  move_start = gettime();

  while(true) {
    if(target_ent) {
      end_point = target_ent.origin + (0, 0, 80);
    }

    t = (gettime() - move_start) / 1000 / duration;

    if(t < 1) {
      position = utility::function_6600b8c9962021e(t, start_point, end_point, control_point);
      move_dir = position - var_4b47655c33f51e24.origin;

      if(lengthsquared(move_dir) > 1) {
        var_4b47655c33f51e24 rotateTo(vectortoangles(move_dir), level.framedurationseconds);
      }

      var_4b47655c33f51e24 moveTo(position, level.framedurationseconds);
      var_4b47655c33f51e24 waittill(#"movedone");
      continue;
    }

    var_4b47655c33f51e24 moveTo(end_point, level.framedurationseconds);
    var_4b47655c33f51e24 waittill(#"movedone");
    break;
  }

  stopFXOnTag(utility::getfx("vfx_possessed_convoy_core"), var_4b47655c33f51e24, "tag_origin");
  stopFXOnTag(utility::getfx("vfx_possessed_convoy_core_trail"), var_4b47655c33f51e24, "tag_origin");
  playFXOnTag(utility::getfx("vfx_possessed_convoy_core_impact"), var_4b47655c33f51e24, "tag_origin");
  var_4b47655c33f51e24 notify(#"vfx_move_finished");
}

function function_8a47a3111e9ff27a(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death");
  self endon(#"entitydeleted");
  self endon(#"vehicle_unloaded");

  while(!self.driver) {
    iprintln("<dev string:x14c>");

    waitframe();
  }

  msg = utility::waittill_any_ents_return(self.driver, "death", self, "damage_heavy");
  self notify(#"leavepath_unload");
  thread function_b81a8841894e0b37(activityinstance);
  activityinstance.var_a0646ea679e6a7ef = arrayremove(activityinstance.var_a0646ea679e6a7ef, self);
}

function function_b81a8841894e0b37(activityinstance) {
  self endon(#"death");
  self endon(#"entitydeleted");
  crash_speed = 35;
  var_b363a8cdd38c8d76 = 768;

  iprintln("<dev string:x166>");

  var_8c8c13c3c3a794e1 = randomfloatrange(25, 35);
  var_21de78005a63c185 = utility::cointoss() ? -1 * var_8c8c13c3c3a794e1 : var_8c8c13c3c3a794e1;
  var_287dd1eda5e53859 = (var_b363a8cdd38c8d76, 0, 0);
  var_bfa40987498bbd16 = self.angles + (0, var_21de78005a63c185, 0);
  var_84fbfb33b1b6b884 = self.origin + rotatevector(var_287dd1eda5e53859, var_bfa40987498bbd16);
  var_84fbfb33b1b6b884 = getgroundposition(var_84fbfb33b1b6b884, 128);
  self notify(#"hash_89cb3aad9261cf8a");
  self stoppath();
  self removecomponent("path");
  activityinstance.var_e814baa69305ee8a.vehicles = arrayremove(activityinstance.var_e814baa69305ee8a.vehicles, self);
  waitframe();
  self function_eb88c4e66edbc855("p2p", "throttleSpeedFarBelow", 2);
  self function_eb88c4e66edbc855("p2p", "throttleSpeedFarAbove", 8);
  self function_eb88c4e66edbc855("p2p", "automaticFast", 1);
  self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(crash_speed));
  self function_eb88c4e66edbc855("p2p", "goalPoint", var_84fbfb33b1b6b884);
  self function_eb88c4e66edbc855("p2p", "goalThreshold", 50);
  self function_eb88c4e66edbc855("p2p", "brakeAtGoal", 1);
  utility::waittill_any_timeout(5, "goal", "near_goal", "path_blocked");
  self removecomponent("p2p");
  function_3e16b2c5db9ffdc();
  waitframe();

  if(self.riders.size) {
    thread function_7038cd5e6c37cf57();
    self endon(#"death");
    utility::waittill_notify_or_timeout("unloaded", 8);
    namespace_fc551ddb42d30e0b::function_1135e2200e03c5c5();
    thread namespace_fc551ddb42d30e0b::function_8d8088d29dcb67a2();
  }

  self.var_a5f34fcc4fb8b328 = 1;
  self notify(#"vehicle_unloaded");
  function_6b8c8c5465a95f28(activityinstance);
  self vehicleclearanims();
}

function function_9ce1e03040093ca9(activityinstance) {
  self endon(#"death");
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  var_6faf532ba54370ae = activityinstance.var_24bfbee1af3220e3;
  nodeindex = getvehiclenodeindex(var_6faf532ba54370ae.targetname, #targetname);
  waitframe();
  self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(activityinstance.var_89beb560ea6582d0));
  self function_eb88c4e66edbc855("path", "radiantId", nodeindex);
  thread function_41ea77e8bc3ef9db(var_6faf532ba54370ae);
  self vehicle_turnengineon();
}

function function_41ea77e8bc3ef9db(node) {
  assert(node || self.attachedpath, "<dev string:x179>");
  self notify(#"newpath");

  if(node) {
    self.attachedpath = node;
  }

  pathstart = self.attachedpath;
  self.currentnode = self.attachedpath;

  if(!pathstart) {
    return;
  }

  self endon(#"newpath");
  self endon(#"death");
  lastpoint = undefined;
  nextpoint = pathstart;
  get_func = vehicle_paths::get_path_getfunc(pathstart);
  dist_sq = 40000;

  while(nextpoint) {
    if(!isstruct(nextpoint)) {
      vehicle_paths::node_wait(nextpoint, lastpoint, get_func);
    } else {
      vehicle_paths::struct_wait(nextpoint, lastpoint, dist_sq);
    }

    vehicle_paths::trigger_process_node(nextpoint);
    self.currentnode = nextpoint;
    lastpoint = nextpoint;
    nextpoint = get_nextpoint(get_func, nextpoint);

    if(!nextpoint) {
      nextpoint = lastpoint;
      break;
    }
  }

  self notify(#"reached_dynamic_path_end");
}

function private get_nextpoint(get_func, point) {
  if(isstring(self.veh_pathdir) && self.veh_pathdir == "reverse") {
    return point.prevpoint;
  } else if(!point.target) {
    return;
  }

  next_point = [[get_func]](point);

  if(!next_point) {
    assertmsg("<dev string:x19e>" + point.origin);
  }

  return next_point;
}

function private function_6cc16cd7159dc72() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"reached_path_end");
  wait 5;

  while(self.var_a0646ea679e6a7ef.size > 0) {
    if(self.var_e814baa69305ee8a.var_f3a3f0dcebe63aa6) {
      wait 0.1;
      continue;
    }

    foreach(vehicle in self.var_a0646ea679e6a7ef) {
      if(vehicle) {
        if(!vehicle.lastposition) {
          vehicle.lastposition = vehicle.origin;
          vehicle.stucktime = 0;
          continue;
        }

        var_4a9cacebf4290aee = vehicle.lastposition - vehicle.origin;
        difference = length2d(var_4a9cacebf4290aee);

        if(difference < 15) {
          vehicle.stucktime += 0.1;

          sphere(vehicle.origin, 50, (1, 0, 0), 0, 100);
        } else {
          vehicle.stucktime = 0;
          vehicle.lastposition = vehicle.origin;
        }

        drawdebug = getdvarint(@ "hash_67411f60c7ab4996", 0) > 0;

        if(drawdebug && vehicle.stucktime > 0) {
          print3d(vehicle getcentroid() + (0, 0, 100), string(vehicle.stucktime), (1, 1, 0), 1, 1, 1, 0);
        }

        if(vehicle.stucktime > 2) {
          vehicle thread function_184d46820753ddf(self);
          self.var_a0646ea679e6a7ef = arrayremove(self.var_a0646ea679e6a7ef, vehicle);
        }
      }
    }

    wait 0.1;
  }
}

function private function_184d46820753ddf(activityinstance) {
  crash_speed = self vehicle_getspeed();
  var_b363a8cdd38c8d76 = randomfloatrange(150, 225);
  var_8c8c13c3c3a794e1 = randomfloatrange(15, 30);
  var_21de78005a63c185 = utility::cointoss() ? -1 * var_8c8c13c3c3a794e1 : var_8c8c13c3c3a794e1;
  var_287dd1eda5e53859 = (var_b363a8cdd38c8d76, 0, 0);
  var_bfa40987498bbd16 = self.angles + (0, var_21de78005a63c185, 0);
  var_84fbfb33b1b6b884 = self.origin + rotatevector(var_287dd1eda5e53859, var_bfa40987498bbd16);
  var_84fbfb33b1b6b884 = getgroundposition(var_84fbfb33b1b6b884, 128);
  self notify(#"hash_89cb3aad9261cf8a");
  self stoppath();
  self removecomponent("path");
  waitframe();
  self function_eb88c4e66edbc855("p2p", "throttleSpeedFarBelow", 1);
  self function_eb88c4e66edbc855("p2p", "throttleSpeedFarAbove", 4);
  self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(crash_speed));
  self function_eb88c4e66edbc855("p2p", "goalPoint", var_84fbfb33b1b6b884);
  self function_eb88c4e66edbc855("p2p", "goalThreshold", 50);
  self function_eb88c4e66edbc855("p2p", "brakeAtGoal", 1);
  utility::waittill_any_timeout(2, "goal", "near_goal", "path_blocked");
  function_f18c679d55f1971d(activityinstance);
}

function private function_f18c679d55f1971d(activityinstance) {
  self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(0));
  self vehicle_setspeedimmediate(0, 1, 1);
  self vehicle_cleardrivingstate();

  if(self hascomponent("p2p")) {
    self removecomponent("p2p");
  }

  if(self hascomponent("path")) {
    self removecomponent("path");
  }

  if(self hascomponent("animator")) {
    self removecomponent("animator");
  }

  self vehphys_parkingbrake(1);

  if(activityinstance.var_e814baa69305ee8a) {
    activityinstance.var_e814baa69305ee8a.vehicles = arrayremove(activityinstance.var_e814baa69305ee8a.vehicles, self);
  }

  waitframe();
  function_3e16b2c5db9ffdc();

  if(self.riders.size) {
    thread function_7038cd5e6c37cf57();
    self endon(#"death");
    utility::waittill_notify_or_timeout("unloaded", 8);
    namespace_fc551ddb42d30e0b::function_1135e2200e03c5c5();
    thread namespace_fc551ddb42d30e0b::function_8d8088d29dcb67a2();
  }

  self.var_1f9d76cca64c48f6 = undefined;
  self.var_a5f34fcc4fb8b328 = 1;
  self notify(#"vehicle_unloaded");
  function_6b8c8c5465a95f28(activityinstance);
  self vehicleclearanims();
  self vehphys_parkingbrake(0);
}

function function_98170e604b0c65fe(activityinstance, var_3c36dd21087ec828, origin, vehicleindex, vehicle) {
  assert(vehicleindex >= 0 && vehicleindex < activityinstance.var_7d7a32be78c7fc98.size, "<dev string:x1f2>");
  var_3c36dd21087ec828.var_7cb62ed461d8c370 = activityinstance namespace_76de21d55cf80789::function_eb8506829193f5eb(activityinstance.var_7d7a32be78c7fc98[vehicleindex].riderencounter, origin, 128, 1, 1, 1, 2);
  vehicle.var_7cb62ed461d8c370 = var_3c36dd21087ec828.var_7cb62ed461d8c370;
  function_c505198907e0d306(var_3c36dd21087ec828.var_7cb62ed461d8c370, vehicle);
  function_1a9d724a960fa19d(var_3c36dd21087ec828.var_7cb62ed461d8c370, "difficulty5", 1);

  if(!var_3c36dd21087ec828.var_c7c801fd0b2bf1ee) {
    var_3c36dd21087ec828.var_20b91e17abb8a3a8 = [];
  }

  if(var_3c36dd21087ec828.var_7cb62ed461d8c370) {
    activityinstance namespace_76de21d55cf80789::function_52d1342183200a8f(var_3c36dd21087ec828.var_7cb62ed461d8c370, &function_8939a62bb5e35a11, var_3c36dd21087ec828);
    function_64ac8c4e752f4dca(var_3c36dd21087ec828.var_7cb62ed461d8c370, 0);
    activityinstance namespace_76de21d55cf80789::function_48582991402cac50(var_3c36dd21087ec828.var_7cb62ed461d8c370, 1);
    ai_spawn_director::function_3ce5298df1143d67("FinishedSpawningBucket", var_3c36dd21087ec828.var_7cb62ed461d8c370);

    foreach(agent in var_3c36dd21087ec828.var_20b91e17abb8a3a8) {
      agent thread function_db7d1ff08f6dc559(activityinstance);
      activityinstance thread activity_participation::function_d041ee0ec570299d(agent);
      activityinstance.var_4f13b854ede001b3[activityinstance.var_4f13b854ede001b3.size] = agent;
    }
  }
}

function function_8939a62bb5e35a11(requestid, userdata, agent, data) {
  agent endon(#"death");

  if(isalive(agent)) {
    var_3c36dd21087ec828 = userdata;
    agent.vehiclerunexit = 1;
    agent.var_437f238159c83b57 = 1;
    agent namespace_6280c51a6036a58a::function_5bc0e59d126a6295("difficulty5");
    var_3c36dd21087ec828.var_20b91e17abb8a3a8[var_3c36dd21087ec828.var_20b91e17abb8a3a8.size] = agent;
  }
}

function function_db7d1ff08f6dc559(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  childthread function_8f1e2b9553af9646(activityinstance);
  childthread function_4934c05f6b2d609b(activityinstance);
}

function function_8f1e2b9553af9646(activityinstance) {
  while(true) {
    self waittill(#"death", attacker);
    attackerplayer = isPlayer(attacker) ? attacker : attacker.owner;

    if(isPlayer(attackerplayer)) {
      activityinstance function_52488353fe53e7b8(attackerplayer);
    }

    break;
  }
}

function function_4934c05f6b2d609b(activityinstance) {
  self endon(#"death");

  while(true) {
    self waittill(#"bulletwhizby", attacker);
    attackerplayer = isPlayer(attacker) ? attacker : attacker.owner;

    if(isPlayer(attackerplayer)) {
      activityinstance function_52488353fe53e7b8(attackerplayer);
    }
  }
}

function function_7038cd5e6c37cf57() {
  foreach(rider in self.riders) {
    if(!utility::is_dead_or_dying(rider)) {
      rider thread namespace_20068dc888f24d36::function_798aace978e876b();
      turret = rider getturret();

      if(turret) {
        if(utility::flag("stealth_enabled") && rider.stealth && rider.stealth_enabled) {
          rider setstealthstate("combat");
        }
      } else {
        if(!rider.vehicle_position && rider.script_startingposition) {
          rider.vehicle_position = rider.script_startingposition;
        }

        if(rider.vehicle_position) {
          rider thread function_8257ae157ff3bbe9(self.origin);
          thread vehicle_aianim::guy_unload(rider, rider.vehicle_position);
        }
      }

      n_wait = randomfloatrange(0.2, 0.3);
      wait n_wait;
    }
  }
}

function function_8257ae157ff3bbe9(var_465b20e0d8be9bfd) {
  self endon(#"death");
  self waittill(#"unloaded");

  if(utility::flag("stealth_enabled") && self.stealth && self.stealth_enabled) {
    self setstealthstate("combat");
  }

  self setgoalpos(var_465b20e0d8be9bfd, 750);
}

function private function_4787d393f31ccaf0() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    msg = utility::waittill_any_in_array_return(["under_attack", "ai_combat", "out_of_combat_30s"]);

    if(msg == "out_of_combat_30s") {
      function_8dc57f5fcd654012(self.slowspeed);
      continue;
    }

    function_8dc57f5fcd654012(self.highspeed);
  }
}

function function_8dc57f5fcd654012(speed, var_35239c52dcbd4b1d = 1) {
  if(var_35239c52dcbd4b1d == 1) {
    vehicles = self.var_4b022c263b60c3d2;
  } else {
    vehicles = self.var_a0646ea679e6a7ef;
  }

  foreach(vehicle in vehicles) {
    self.var_89beb560ea6582d0 = speed;

    if(!vehicle) {
      continue;
    }

    if(vehicle hascomponent("p2p")) {
      vehicle function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(speed));
      vehicle.p2p_speed = speed;
      continue;
    }

    vehicle vehicle_setspeed(speed);
  }
}

function function_63eb981bb55153b7() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_ea5b7a595a1f4f3 = 0;

  while(true) {
    var_daf2d1bb3db839f7 = 0;

    foreach(ai in self.var_4f13b854ede001b3) {
      if(isalive(ai) && ai isincombat()) {
        var_daf2d1bb3db839f7 = 1;

        if(!self.var_ea5b7a595a1f4f3) {
          self.var_ea5b7a595a1f4f3 = 1;
          self.var_11e6443c6810c92e = undefined;
          self notify(#"ai_combat");
        }

        break;
      }
    }

    if(!var_daf2d1bb3db839f7 && self.var_ea5b7a595a1f4f3) {
      if(!self.var_11e6443c6810c92e) {
        self.var_11e6443c6810c92e = gettime();
      }

      if(gettime() - self.var_11e6443c6810c92e >= 30000) {
        self.var_ea5b7a595a1f4f3 = 0;
        self notify(#"out_of_combat_30s");
      }
    }

    wait 0.5;
  }
}

function function_1bcd8f3bb0880b12() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  foreach(var_d2b4492f50b7f3b7 in self.var_4b022c263b60c3d2) {
    var_d2b4492f50b7f3b7 thread function_cf674b664e62a61c(self);
    var_d2b4492f50b7f3b7 thread function_8a46f7e2300f3118(self);
  }
}

function function_8a46f7e2300f3118(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");

  while(true) {
    results = utility::waittill_any_ents_return_params(self, "death", self, "vehicle_unloaded", activityinstance, "out_of_combat_30s");

    if(results["message"] == "death") {
      if(self.var_a38bf2dfb444a1ff) {
        activityinstance namespace_76de21d55cf80789::function_1010ba035d94f9f1(self.var_a38bf2dfb444a1ff.request_id);
        self.var_a38bf2dfb444a1ff = undefined;
      }

      if(self.var_b5c479a3dc39429a) {
        activityinstance namespace_76de21d55cf80789::function_1010ba035d94f9f1(self.var_b5c479a3dc39429a.request_id);
        self.var_b5c479a3dc39429a = undefined;
      }

      return;
    }

    if(self.var_a38bf2dfb444a1ff) {
      activityinstance namespace_76de21d55cf80789::function_1010ba035d94f9f1(self.var_a38bf2dfb444a1ff.request_id);
      self.var_a38bf2dfb444a1ff = undefined;
    }
  }
}

function function_cf674b664e62a61c(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death");
  self endon(#"vehicle_unloaded");

  while(true) {
    msg = activityinstance utility::waittill_any_return("ai_combat");

    if(msg == "ai_combat") {
      thread function_8bd312228cbb0ee3(activityinstance);
    }
  }
}

function function_5835b62b323af208() {
  pathstart = self.attachedpath;
  get_func = vehicle_paths::get_path_getfunc(pathstart);
  nextpoint = get_nextpoint(get_func, self.currentnode);

  if(nextpoint) {
    nextpoint = get_nextpoint(get_func, nextpoint);
  }

  var_bc67b7b536fe0843 = self.angles;
  _origin = self.origin;

  if(nextpoint) {
    _origin = nextpoint.origin;
    var_bc67b7b536fe0843 = nextpoint.angles;
  }

  offset = 200;

  if(randomint(2) == 0) {
    offset = -200;
  }

  right = anglestoright(var_bc67b7b536fe0843);
  spawn_origin = _origin + right * offset;
  spawn_origin = getclosestpointonnavmesh(spawn_origin);
  return spawn_origin;
}

function function_8bd312228cbb0ee3(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death");
  self endon(#"vehicle_unloaded");
  activityinstance endon(#"out_of_combat_30s");

  while(true) {
    var_2e694f21d3e977cb = 0;

    if(self.var_a38bf2dfb444a1ff) {
      if(distance2dsquared(self.origin, self.var_a38bf2dfb444a1ff.origin) < 250000) {
        var_2e694f21d3e977cb = 1;
      }
    }

    if(!var_2e694f21d3e977cb) {
      var_9e4c4317a159e3b5 = spawnStruct();
      spawn_origin = function_5835b62b323af208();
      var_9e4c4317a159e3b5.origin = spawn_origin;
      request_id = activityinstance namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_enc_ob_possessed_convoy_flood", spawn_origin, 5, 1, 0, 1, 2);
      ai_spawn_director::function_c99d360d62c49a9c(request_id, &function_1da4cd860cdb0fdd, [self, var_9e4c4317a159e3b5]);
      ai_spawn_director::function_53289c032f506bb1(request_id, &function_26b39e4eb75b8e00, [self, var_9e4c4317a159e3b5]);
      activityinstance namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_ff7016fc59e3b855, [self, var_9e4c4317a159e3b5, activityinstance]);
      function_64ac8c4e752f4dca(request_id, 1);
      var_9e4c4317a159e3b5.request_id = request_id;

      if(self.var_a38bf2dfb444a1ff) {
        activityinstance namespace_76de21d55cf80789::function_1010ba035d94f9f1(self.var_a38bf2dfb444a1ff.request_id);
        self.var_a38bf2dfb444a1ff = undefined;
      }

      self.var_a38bf2dfb444a1ff = var_9e4c4317a159e3b5;
    }

    wait 15;
  }
}

function private function_1da4cd860cdb0fdd(requestid, userdata, agent, data) {
  vehicle = userdata[0];
  var_9e4c4317a159e3b5 = userdata[1];

  if(!vehicle || vehicle.var_a5f34fcc4fb8b328) {
    return false;
  }

  if(distance2dsquared(vehicle.origin, var_9e4c4317a159e3b5.origin) >= 4000000) {
    return false;
  }

  currenttime = gettime();

  if(!var_9e4c4317a159e3b5.lastspawntime || currenttime - var_9e4c4317a159e3b5.lastspawntime >= 15000) {
    var_9e4c4317a159e3b5.lastspawntime = currenttime;
    var_4c6516944983d5d8 = function_da26e38f24f90f2f(requestid);
    var_9e4c4317a159e3b5.spawncount = 3 - var_4c6516944983d5d8;
    var_a311c3b771133106 = getaiarrayinradius(var_9e4c4317a159e3b5.origin, 2500);
    var_cc78cad8d55103b5 = [];

    foreach(zombie in var_a311c3b771133106) {
      if(zombie.ownervehicle) {
        var_cc78cad8d55103b5[var_cc78cad8d55103b5.size] = zombie;
      }
    }

    var_f646720e44e75e8c = 10 - var_cc78cad8d55103b5.size;
    var_9e4c4317a159e3b5.spawncount = min(var_f646720e44e75e8c, var_9e4c4317a159e3b5.spawncount);
  }

  if(var_9e4c4317a159e3b5.spawncount <= 0) {
    return false;
  }

  var_9e4c4317a159e3b5.spawncount--;
  return true;
}

function private function_26b39e4eb75b8e00(requestid, userdata, agent, data) {
  vehicle = userdata[0];
  var_9e4c4317a159e3b5 = userdata[1];

  if(!vehicle) {
    return true;
  }

  if(var_9e4c4317a159e3b5.lastspawntime && distance2dsquared(vehicle.origin, var_9e4c4317a159e3b5.origin) >= 4000000) {
    return true;
  }

  return false;
}

function private function_ff7016fc59e3b855(requestid, userdata, agent, data) {
  agent endon(#"death");
  vehicle = userdata[0];
  activityinstance = userdata[2];

  if(isalive(agent)) {
    agent region_difficulty_manager::function_410b4f83b0a5b98("difficulty5");
    agent.ownervehicle = vehicle;
    agent.spawntime = gettime();
    agent.var_437f238159c83b57 = 1;
    agent callback::add(#"on_ai_killed", &on_ai_killed, activityinstance);
    agent thread function_7a5ae0b94396c7e7(activityinstance);
  }
}

function private on_ai_killed(params, activityinstance) {
  eattacker = params.eattacker;
  attackerplayer = isPlayer(eattacker) ? eattacker : eattacker.owner;

  if(attackerplayer) {
    activityinstance function_52488353fe53e7b8(attackerplayer, 0);
  }
}

function private function_7a5ae0b94396c7e7(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"damage", damage, attacker);
    attackerplayer = isPlayer(attacker) ? attacker : attacker.owner;
    activityinstance function_52488353fe53e7b8(attackerplayer, 0);
  }
}

function function_b9bad04b80b67f19(attractor, zombie) {
  if(zombie.var_bd22ba6c600a23a3) {
    return false;
  }

  if(zombie.enemy) {
    if(!zombie.ownervehicle) {
      return false;
    }

    if(zombie.ownervehicle.var_a5f34fcc4fb8b328) {
      return false;
    }

    if(distance2dsquared(zombie.enemy.origin, zombie.origin) <= distance2dsquared(zombie.ownervehicle.origin, zombie.origin) && distance2dsquared(zombie.enemy.origin, zombie.origin) <= 640000) {
      return false;
    }
  }

  if(isalive(zombie) && attractor) {
    if(!zombie.var_5d3cda2ac712c70f && zombie.ownervehicle == attractor.ownervehicle) {
      if(gettime() - zombie.spawntime <= 15000) {
        return true;
      } else if(distance2dsquared(zombie.ownervehicle.origin, zombie.origin) < 4000000) {
        return true;
      }
    } else if(zombie.ownervehicle && zombie.var_5d3cda2ac712c70f == attractor) {
      return true;
    }
  }

  return false;
}

function function_3e16b2c5db9ffdc() {
  var_255232a5c5895cf6 = getaiarrayinradius(self.origin, 500);

  foreach(zombie in var_255232a5c5895cf6) {
    if(zombie.ownervehicle && !zombie.var_5d3cda2ac712c70f) {
      zombie.var_5d3cda2ac712c70f = self.attractor;
    }
  }
}

function function_6b8c8c5465a95f28(activityinstance) {
  self.var_b5c479a3dc39429a = spawnStruct();
  request_id = activityinstance namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_enc_ob_possessed_convoy_flood", self.origin, 200, 1, 0, 1, 2);
  self.var_b5c479a3dc39429a.request_id = request_id;
  ai_spawn_director::function_c99d360d62c49a9c(request_id, &function_bd4347e30dedd5d2, [self]);
  ai_spawn_director::function_53289c032f506bb1(request_id, &function_478d32aea78a42fd, [self]);
  activityinstance namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_828f14a287e569ee, [self, activityinstance]);
  function_64ac8c4e752f4dca(request_id, 1);
  thread function_e6393dba06ac1f12(activityinstance);
}

function private function_bd4347e30dedd5d2(requestid, userdata, agent, data) {
  vehicle = userdata[0];
  var_9e4c4317a159e3b5 = vehicle.var_b5c479a3dc39429a;

  if(!vehicle) {
    return false;
  }

  if(!var_9e4c4317a159e3b5.hasspawned) {
    var_9e4c4317a159e3b5.hasspawned = 1;
    var_a311c3b771133106 = getaiarrayinradius(vehicle.origin, 2500);
    var_cc78cad8d55103b5 = [];

    foreach(zombie in var_a311c3b771133106) {
      if(zombie.ownervehicle) {
        var_cc78cad8d55103b5[var_cc78cad8d55103b5.size] = zombie;
      }
    }

    var_9e4c4317a159e3b5.spawncount = 5 - var_cc78cad8d55103b5.size;
  }

  if(var_9e4c4317a159e3b5.spawncount <= 0) {
    return false;
  }

  var_9e4c4317a159e3b5.spawncount--;
  return true;
}

function private function_478d32aea78a42fd(requestid, userdata, agent, data) {
  vehicle = userdata[0];

  if(!vehicle) {
    return true;
  }

  return false;
}

function private function_828f14a287e569ee(requestid, userdata, agent, data) {
  agent endon(#"death");
  vehicle = userdata[0];
  activityinstance = userdata[1];

  if(isalive(agent)) {
    agent region_difficulty_manager::function_410b4f83b0a5b98("difficulty5");
    agent.ownervehicle = vehicle;
    agent.var_5d3cda2ac712c70f = vehicle.attractor;
    agent.var_437f238159c83b57 = 1;
    agent callback::add(#"on_ai_killed", &on_ai_killed, activityinstance);
    agent thread function_7a5ae0b94396c7e7(activityinstance);
  }
}

function function_e6393dba06ac1f12(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death");
  level waittill("ai_encounter_despawning_" + self.var_b5c479a3dc39429a.request_id);
  self.var_b5c479a3dc39429a.hasspawned = 0;
}

function function_7030eb5333c955a2(var_4445b1552c9f5286) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_4b47655c33f51e24 = spawn("script_model", var_4445b1552c9f5286);
  var_4b47655c33f51e24 setModel("tag_origin");
  playFXOnTag(utility::getfx("vfx_possessed_convoy_boss_spawn"), var_4b47655c33f51e24, "tag_origin");
  self.var_d364d35080283290 = var_4b47655c33f51e24;
  wait 2.8;
  request_id = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_enc_ob_possessed_convoy_boss", var_4445b1552c9f5286, 1, 1, 0, 1, 0);
  namespace_76de21d55cf80789::function_48582991402cac50(request_id, 1);
  namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &function_cae05f2e19790a98, self);
  function_64ac8c4e752f4dca(request_id, 0);
  game_utility::questcircle_create("Toxin_Bomb_Boss_Ob", var_4445b1552c9f5286, 2000);
  game_utility::questcircle_hidefromall();
  var_d4cda8b8daf85cba = namespace_9085ae059032a84f::function_9a67de09579cf0a2();

  foreach(player in var_d4cda8b8daf85cba) {
    game_utility::questcircle_showtoplayer(player);
  }

  spatialzonecontainer = spawnStruct();
  spatialzonecontainer.var_8339fb4f2d23dabf = spatial_zone_container::function_bf9b65032b29d653();
  spatialzonecontainer.activityinstance = self;
  spatial_zone_container::function_5252f95edcf9e32c(spatialzonecontainer, "boss_fight_zone", &function_982a9a191d7b9d92, [self]);
  self.var_3489737e43ed9b97 = spatial_zone_container::function_847140d2863dfbf8(spatialzonecontainer, "boss_fight_zone", undefined, 2000, 1);
  spatial_zone_container::function_3b687b8681411c9f(spatialzonecontainer, "boss_fight_zone", &function_f0a5886e0807f306);
  self.spatialzonecontainer = spatialzonecontainer;
  wait 5;
  self.var_d364d35080283290 delete();
  self.var_d364d35080283290 = undefined;
}

function private function_bdd726d8cd503150() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"boss_killed");
  self.boss endon(#"death");

  while(true) {
    game_utility::questcircle_move(self.boss.origin);
    objidpoolmanager::update_objective_position(self.objidnum, self.boss.origin + (0, 0, 200));
    waitframe();
  }
}

function private function_982a9a191d7b9d92(activityinstance) {
  if(activityinstance.boss) {
    activityinstance.var_37c1234a681df6e3 = activityinstance.boss.origin;
  }

  if(activityinstance.var_37c1234a681df6e3) {
    return activityinstance.var_37c1234a681df6e3;
  }

  return activityinstance.var_4445b1552c9f5286;
}

function function_f0a5886e0807f306(params) {
  if(!params.enteredzone) {
    params.player thread function_a424e8c478be4d0d(self.activityinstance);
  } else {
    params.player notify(#"hash_362d67b2f3bf0b11");
  }

  if(self.activityinstance.var_946a5a954be1335b && self.activityinstance.var_946a5a954be1335b[params.player getentitynumber()]) {
    self.activityinstance.var_946a5a954be1335b[params.player getentitynumber()] = undefined;
  }
}

function function_a424e8c478be4d0d(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death_or_disconnect");
  self endon(#"hash_362d67b2f3bf0b11");
  wait 2;
  activity_participation::function_61aa2b2879f2c0a2(activityinstance, self);
}

function private function_cae05f2e19790a98(requestid, userdata, agent, data) {
  activity_instance = userdata;
  agent._blackboard.var_b213ded5043dfa2b = agent.origin;
  agent._blackboard.var_8d11b98561e1eb81 = 100;
  agent._blackboard.var_8d34ab856208146f = 400;
  agent.var_aed908ffd655a777 = 1;
  agent.spawn_point = agent.origin;
  agent.var_a13bed1ac47e1b2c = 1;
  agent.var_1c0e0c6ae48aa459 = 1;
  agent.var_397efe49c831b963 = 1;
  agent.disallow_knockdown = 1;
  agent.var_437f238159c83b57 = 1;
  agent.var_f3dd8db0265edd68 = 1;
  agent utility::ent_flag_set("callisto_charge_disable_ledge_drop");
  agent region_difficulty_manager::function_410b4f83b0a5b98("difficulty5");
  agent callback::add(#"on_ai_killed", &function_13263ee1611d9147, activity_instance);
  agent thread function_12661dcd9f79d33e(activity_instance);
  activity_instance.boss = agent;

  if(!isDefined(activity_instance.var_e45112c70c3b2a70)) {
    activity_instance.var_e45112c70c3b2a70 = {
      #radius: 3000, #origin: agent.origin
    };
  }

  activity_instance function_86480c6e88f59dbc();
  activity_instance function_2fbb33a91d0e7760(agent);
  activity_instance function_44b0693643a47152(agent);
  activity_instance.var_2c7df72824504573 = agent.health;
  activity_instance thread function_bdd726d8cd503150();
  activity_instance thread function_31fa84baab4abfb7();
  activity_instance thread function_b569eae03a609f80();
  activity_instance thread function_12fa995bfbb5301f();
  var_4b47655c33f51e24 = spawn("script_model", agent.origin + (0, 0, 100));
  var_4b47655c33f51e24 setModel("tag_origin");
  playFXOnTag(utility::getfx("vfx_possessed_convoy_boss_cradle"), var_4b47655c33f51e24, "tag_origin");
  var_4b47655c33f51e24 linkTo(agent, "j_spine4", (0, 0, 0), (0, 0, 0));
  agent.var_4b47655c33f51e24 = var_4b47655c33f51e24;
  var_1bb0796a92aa365f = spawn("script_model", agent.origin + (0, 0, 100));
  var_1bb0796a92aa365f setModel("tag_origin");
  playFXOnTag(utility::getfx("vfx_possessed_convoy_boss_leg"), var_1bb0796a92aa365f, "tag_origin");
  var_1bb0796a92aa365f linkTo(agent, "j_palm_ri", (0, 0, 0), (0, 0, 0));
  agent.var_1bb0796a92aa365f = var_1bb0796a92aa365f;
  var_1bb07a6a92aa3892 = spawn("script_model", agent.origin + (0, 0, 100));
  var_1bb07a6a92aa3892 setModel("tag_origin");
  playFXOnTag(utility::getfx("vfx_possessed_convoy_boss_leg"), var_1bb07a6a92aa3892, "tag_origin");
  var_1bb07a6a92aa3892 linkTo(agent, "j_palm_le", (0, 0, 0), (0, 0, 0));
  agent.var_1bb07a6a92aa3892 = var_1bb07a6a92aa3892;
  var_1bb07b6a92aa3ac5 = spawn("script_model", agent.origin + (0, 0, 100));
  var_1bb07b6a92aa3ac5 setModel("tag_origin");
  playFXOnTag(utility::getfx("vfx_possessed_convoy_boss_leg"), var_1bb07b6a92aa3ac5, "tag_origin");
  var_1bb07b6a92aa3ac5 linkTo(agent, "j_ball_ri", (0, 0, 0), (0, 0, 0));
  agent.var_1bb07b6a92aa3ac5 = var_1bb07b6a92aa3ac5;
  var_1bb0746a92aa2b60 = spawn("script_model", agent.origin + (0, 0, 100));
  var_1bb0746a92aa2b60 setModel("tag_origin");
  playFXOnTag(utility::getfx("vfx_possessed_convoy_boss_leg"), var_1bb0746a92aa2b60, "tag_origin");
  var_1bb0746a92aa2b60 linkTo(agent, "j_ball_le", (0, 0, 0), (0, 0, 0));
  agent.var_1bb0746a92aa2b60 = var_1bb0746a92aa2b60;
}

function private function_31fa84baab4abfb7() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"boss_killed");
  self.boss endon(#"death");
  self.var_164b72a540d9e2fc = 0;
  self.var_7c1732b0c055fa33 = 0;
  self.var_da76755357df425b = [];
  self.var_a7d15888ac29b39e = [];
  self.var_47caaff8e9ff990 = 0;
  self.var_c67b9fff13fe632b = 0;

  while(true) {
    currenttime = gettime();
    var_a7c2348fecd77429 = player_utility::script_getplayersinradius(self.boss.origin, 2000);

    if(var_a7c2348fecd77429.size > 0) {
      if(currenttime - self.var_164b72a540d9e2fc > 60000 && self.var_da76755357df425b.size < 2 && self.var_47caaff8e9ff990 + self.var_da76755357df425b.size < 4) {
        self.var_164b72a540d9e2fc = currenttime;
        var_3b8162822795abe3 = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_enc_ob_possessed_convoy_boss_hvt_flood", self.boss.origin, 500, 1, 0, 1, 0);
        namespace_76de21d55cf80789::function_52d1342183200a8f(var_3b8162822795abe3, &function_44a817c0e1c3e534, [self, 1]);
      }

      if(currenttime - self.var_7c1732b0c055fa33 > 5000 && self.var_a7d15888ac29b39e.size < 20 && self.var_c67b9fff13fe632b + self.var_a7d15888ac29b39e.size < 100) {
        self.var_7c1732b0c055fa33 = currenttime;
        var_e7c153bb29bb6444 = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_enc_ob_possessed_convoy_boss_flood", self.boss.origin, 500, 1, 0, 1, 0);
        namespace_76de21d55cf80789::function_52d1342183200a8f(var_e7c153bb29bb6444, &function_44a817c0e1c3e534, [self, 0]);
      }
    }

    wait 1;
  }
}

function private function_b569eae03a609f80() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"boss_killed");
  self.boss endon(#"death");

  while(true) {
    if(self.boss function_c607805e62ad17af() >= 5000) {
      self.boss notify(#"spawn_bees");
    }

    wait 2;
  }
}

function private function_44a817c0e1c3e534(requestid, userdata, agent, data) {
  agent endon(#"death");
  activityinstance = userdata[0];
  var_8035279fe7a4be04 = userdata[1];

  if(isalive(agent)) {
    agent region_difficulty_manager::function_410b4f83b0a5b98("difficulty5");
    agent callback::add(#"on_ai_killed", &function_8e2dc438f10dba3, [activityinstance, var_8035279fe7a4be04, requestid]);
    agent.var_437f238159c83b57 = 1;

    if(var_8035279fe7a4be04) {
      activityinstance.var_da76755357df425b[activityinstance.var_da76755357df425b.size] = agent;
      return;
    }

    activityinstance.var_a7d15888ac29b39e[activityinstance.var_a7d15888ac29b39e.size] = agent;
  }
}

function private function_8e2dc438f10dba3(params, userdata) {
  activityinstance = userdata[0];
  var_8035279fe7a4be04 = userdata[1];
  requestid = userdata[2];

  if(var_8035279fe7a4be04) {
    activityinstance.var_da76755357df425b = arrayremove(activityinstance.var_da76755357df425b, self);
  } else {
    activityinstance.var_a7d15888ac29b39e = arrayremove(activityinstance.var_a7d15888ac29b39e, self);
  }

  var_4c6516944983d5d8 = function_da26e38f24f90f2f(requestid);

  if(var_4c6516944983d5d8 <= 1) {
    activityinstance namespace_76de21d55cf80789::function_1010ba035d94f9f1(requestid);
  }

  if(self.var_b6fba264632f0984 == "despawn") {
    return;
  }

  if(var_8035279fe7a4be04) {
    activityinstance.var_47caaff8e9ff990++;
    return;
  }

  activityinstance.var_c67b9fff13fe632b++;
}

function private function_12fa995bfbb5301f() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.boss endon(#"death");
  boss = self.boss;
  var_661a20e7b7caad8a = self.var_e45112c70c3b2a70;

  while(true) {
    var_7aee24f83316d659 = distance2d(boss.origin, var_661a20e7b7caad8a.origin) > var_661a20e7b7caad8a.radius;

    if(function_a5cd5a36ccebe58("<dev string:x22e>", 0)) {
      var_956b18bbcf4fdd86 = level.players[0].origin;

      foreach(var_c8707f312f3379a7 in self.var_2e18d2ace34ed3c) {
        color = (1, 0, 0);
        var_55670fac0516cdab = "<dev string:x124>";

        if(var_956b18bbcf4fdd86) {
          var_55670fac0516cdab = distance2d(var_956b18bbcf4fdd86, var_c8707f312f3379a7);

          if(var_55670fac0516cdab <= 7000) {
            color = (0, 0, 1);
          }
        }

        sphere(var_c8707f312f3379a7, 50, color, 0, 1);
        cylinder(var_c8707f312f3379a7, var_c8707f312f3379a7 + (0, 0, 10), 7000, color, 0, 1);
        print3d(var_c8707f312f3379a7, "<dev string:x237>" + var_55670fac0516cdab, color, 1, 1, 1);
      }

      cylinder(var_661a20e7b7caad8a.origin, var_661a20e7b7caad8a.origin + (0, 0, 10), var_661a20e7b7caad8a.radius, (1, 1, 0), 0, 1);
      print3d(var_661a20e7b7caad8a.origin, "<dev string:x24a>" + var_661a20e7b7caad8a.radius, (1, 1, 0), 1, 1, 1);
    }

    if(var_7aee24f83316d659) {
      if(boss val::get("push_player")) {
        boss namespace_7bf9c7d90634c36f::stop_charge();
      }

      var_8ebe2309324d74d = function_60f1bf665f6d65ed();

      if(var_8ebe2309324d74d) {
        var_8ebe2309324d74d = getclosestpointonnavmesh(var_8ebe2309324d74d, boss);

        if(function_a5cd5a36ccebe58("<dev string:x22e>", 0)) {
          var_a0a51261374b507b = 600;

          if(var_8ebe2309324d74d) {
            sphere(var_8ebe2309324d74d, 50, (1, 0, 0), 0, var_a0a51261374b507b);
            print3d(var_8ebe2309324d74d, "<dev string:x263>", (0, 1, 0), 1, 1, var_a0a51261374b507b);
          }
        }

        if(!boss function_86e8446c583cf643(var_8ebe2309324d74d)) {
          wait 10;
        }
      }
    }

    waitframe();
  }
}

function private function_60f1bf665f6d65ed() {
  boss = self.boss;
  var_8ebe2309324d74d = boss.spawn_point;

  if(self.var_2e18d2ace34ed3c.size && distance2d(boss.origin, boss.spawn_point) > 7000) {
    var_8ebe2309324d74d = utility::function_4325398d215ecda5(boss.origin, self.var_2e18d2ace34ed3c, 7000);
  }

  return var_8ebe2309324d74d;
}

function private function_86e8446c583cf643(position) {
  agent = self;
  agent endon(#"death");
  agent clearbtgoal(0);
  agent clearbtgoal(1);
  agent clearbtgoal(3);
  wait randomfloatrange(1, 2);
  agent setbtgoalpos(0, position);
  agent setbtgoalpos(1, position);
  agent setbtgoalRadius(0, 256);
  agent setbtgoalRadius(1, 256);
  agent zombie_utils::function_a8ce00e0448cb6f0("sprint", "oob", 1000);

  while(true) {
    msg = agent utility::waittill_any_timeout(1, "goal", "bad_path", "goal_reached", "bt_goal");

    if(msg != "timeout") {
      if(msg == "bad_path") {
        debugstar(agent.origin, (1, 0, 0), 10000, "<dev string:x279>", 1);
        debugstar(position, (1, 0, 0), 10000, "<dev string:x287>", 1);

        bad_path = 1;
      } else {
        goalreached = 1;
      }
    }

    if(bad_path || goalreached || distance(agent.origin, position) <= 256) {
      break;
    }
  }

  agent clearbtgoal(0);
  agent clearbtgoal(1);
  agent clearbtgoal(3);
  agent setbtgoalRadius(0, 24);
  agent clearenemy();
  agent zombie_utils::function_a8ce00e0448cb6f0(undefined, "oob", 1000);
  return goalreached;
}

function private function_13263ee1611d9147(params, activityinstance) {
  eattacker = params.eattacker;
  attackerplayer = isPlayer(eattacker) ? eattacker : eattacker.owner;
  activityinstance function_137ecc3aa80a8dc7(attackerplayer, params.idamage);
  activityinstance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(activityinstance.var_f5c7f59b645e1f2c);
  activityinstance.var_fa2e5a0ae52718f4 = activityinstance.boss.origin;
  activityinstance.var_f5c7f59b645e1f2c = undefined;
  activityinstance.boss = undefined;
  activityinstance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(activityinstance.objidnum);
  activityinstance.objidnum = undefined;
  stopFXOnTag(utility::getfx("vfx_possessed_convoy_boss_cradle"), self.var_4b47655c33f51e24, "tag_origin");
  self.var_4b47655c33f51e24 unlink();
  self.var_4b47655c33f51e24 delete();
  self.var_4b47655c33f51e24 = undefined;
  stopFXOnTag(utility::getfx("vfx_possessed_convoy_boss_leg"), self.var_1bb0796a92aa365f, "tag_origin");
  self.var_1bb0796a92aa365f unlink();
  self.var_1bb0796a92aa365f delete();
  self.var_1bb0796a92aa365f = undefined;
  stopFXOnTag(utility::getfx("vfx_possessed_convoy_boss_leg"), self.var_1bb07a6a92aa3892, "tag_origin");
  self.var_1bb07a6a92aa3892 unlink();
  self.var_1bb07a6a92aa3892 delete();
  self.var_1bb07a6a92aa3892 = undefined;
  stopFXOnTag(utility::getfx("vfx_possessed_convoy_boss_leg"), self.var_1bb07b6a92aa3ac5, "tag_origin");
  self.var_1bb07b6a92aa3ac5 unlink();
  self.var_1bb07b6a92aa3ac5 delete();
  self.var_1bb07b6a92aa3ac5 = undefined;
  stopFXOnTag(utility::getfx("vfx_possessed_convoy_boss_leg"), self.var_1bb0746a92aa2b60, "tag_origin");
  self.var_1bb0746a92aa2b60 unlink();
  self.var_1bb0746a92aa2b60 delete();
  self.var_1bb0746a92aa2b60 = undefined;
  activityinstance notify(#"boss_killed");
}

function private function_12661dcd9f79d33e(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"damage", damage, attacker);
    attackerplayer = isPlayer(attacker) ? attacker : attacker.owner;
    activityinstance function_137ecc3aa80a8dc7(attackerplayer, damage);
  }
}

function private function_2fbb33a91d0e7760(agent) {
  self.var_f5c7f59b645e1f2c = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_objectivemarker_possessed_convoy_boss", 0, 1);
  function_34727259ee427d0c(self.var_f5c7f59b645e1f2c);
  objidpoolmanager::update_objective_onentity(self.var_f5c7f59b645e1f2c, agent);
}

function private function_137ecc3aa80a8dc7(player, damage) {
  if(!isPlayer(player)) {
    return;
  }

  var_37c1234a681df6e3 = function_982a9a191d7b9d92(self);

  if(self.var_3489737e43ed9b97 && distance2d(var_37c1234a681df6e3, player.origin) <= self.var_3489737e43ed9b97.radius) {
    activity_participation::function_bc67362dace4370c(self, player, "PlayerJoinedDamage");
  }

  if(!isDefined(self.var_d37b5fa0bcc48a74)) {
    self.var_d37b5fa0bcc48a74 = [];
  }

  var_d37b5fa0bcc48a74 = self.var_d37b5fa0bcc48a74;

  if(!isDefined(var_d37b5fa0bcc48a74[player getxuid()])) {
    var_d37b5fa0bcc48a74[player getxuid()] = 0;
  }

  var_d37b5fa0bcc48a74[player getxuid()] += damage;
}

function private function_7e78683b28a5b7b4() {
  if(self.var_124d37318b71248a > 0) {
    var_77013cab2cfe49a5 = [];
    var_ce8e547981b990fb = [];
    var_bfd2870910858fe = self.var_124d37318b71248a * self.var_2c7df72824504573 / 100;

    foreach(player in self.playerparticipants) {
      var_3f000c9156465fcf = self.var_d37b5fa0bcc48a74[player getxuid()];

      if(!var_3f000c9156465fcf || var_3f000c9156465fcf < var_bfd2870910858fe) {
        var_77013cab2cfe49a5[player getxuid()] = player;
        continue;
      }

      var_ce8e547981b990fb[player getxuid()] = player;
    }

    foreach(player in var_77013cab2cfe49a5) {
      var_b0427e6db659a73d = 0;
      squad = teams::function_72b89edf6b47c40a(player);

      foreach(squadmate in squad.players) {
        if(squadmate == player) {
          continue;
        }

        if(isPlayer(var_ce8e547981b990fb[squadmate getxuid()])) {
          var_b0427e6db659a73d = 1;
          break;
        }
      }

      if(!var_b0427e6db659a73d) {
        var_3f000c9156465fcf = self.var_d37b5fa0bcc48a74[player getxuid()];
        logstring("[POSSESSED CONVOY] player " + player.name + " removed from activity rewards due to insufficient boss damage: " + (var_3f000c9156465fcf ?? 0) + " / " + self.var_2c7df72824504573);
        activity_participation::function_61aa2b2879f2c0a2(self, player);
      }
    }
  }
}

function private function_125852f491cf7e5d() {
  spawn_pos = self.var_fa2e5a0ae52718f4 + (0, 0, 100);
  spawn_options = common_item::function_65c7b093a7001815(spawn_pos);
  var_33eb9653c605b125 = common_item::function_61c2c0251e742ffd(%"hash_6746660b468e32bb", undefined, spawn_options);
  var_33eb9653c605b125.var_a9f68714997a078a = var_33eb9653c605b125 getscriptableindex();
  namespace_1df2b87c9ee61204::function_1dfd8b3bc8e33dd8(var_33eb9653c605b125);
  namespace_1df2b87c9ee61204::function_923ddf97f6cdbee(var_33eb9653c605b125, self.playerparticipants);

  foreach(player in self.playerparticipants) {
    var_4ad71f4b8d1454b6 = player calloutmarkerping::function_920a63c06abdefe8(var_33eb9653c605b125.var_a9f68714997a078a);
    player calloutmarkerping_hide(var_4ad71f4b8d1454b6);
    player calloutmarkerping_show(var_4ad71f4b8d1454b6, player);
  }
}

function private function_44b0693643a47152(boss) {
  self.var_ea31c9eabad4314c = "ob_boss_callisto";
  self.var_54955d39ffc63279 = boss;
  boss.var_de78bb36bf41406e = 1;
  boss.activityinstance = self;
  boss callback::add("on_zombie_ai_damaged", &function_7f4f2763d6ce8403);
  function_57ef2f4341a81279(self.playerparticipants);
}

function private function_7f4f2763d6ce8403(params) {
  visible_players = self.activityinstance.playerparticipants;
  self.activityinstance function_57ef2f4341a81279(visible_players);
}

function private function_57ef2f4341a81279(players) {
  foreach(player in players) {
    thread function_8878a4153f4ddcbd(player);
  }
}

function private function_8878a4153f4ddcbd(player) {
  if(!self.var_54955d39ffc63279) {
    return;
  }

  player endon(#"disconnect");

  if(!player namespace_83b3fe93c7a4b9b4::function_44d523f97fcaa324()) {
    if(!player.var_71c37977095602df) {
      player ob_story_mission_utils::function_16e0adef86e5d052(self.var_ea31c9eabad4314c, self.var_54955d39ffc63279);
    } else if(player.var_71c37977095602df == self.var_ea31c9eabad4314c) {
      player ob_story_mission_utils::function_8461cd72518a3a5b();
    }
  }

  if(player.var_71c37977095602df == self.var_ea31c9eabad4314c) {
    if(self.var_54955d39ffc63279.immune || self.var_54955d39ffc63279 getaiblackboarddynamic("immune")) {
      player ob_story_mission_utils::function_c3ec2281422ef667();
    }

    player ob_story_mission_utils::function_e231206f1628d4c6(1);
  }
}

function private function_8e302dfe57cb4d2e(players) {
  foreach(player in players) {
    if(player.var_71c37977095602df == self.var_ea31c9eabad4314c) {
      player ob_story_mission_utils::function_5a707116af438c92();
    }
  }
}

function private function_43dc512863e62872() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    currenttime = gettime();
    var_a3ecbe36b238bb54 = [];

    foreach(var_1ee85e954b093146 in self.var_946a5a954be1335b) {
      if(var_1ee85e954b093146.player) {
        if(currenttime - var_1ee85e954b093146.var_64df9b854c2153d7 >= 60000) {
          activity_participation::function_61aa2b2879f2c0a2(self, var_1ee85e954b093146.player);
          continue;
        }

        var_a3ecbe36b238bb54[var_1ee85e954b093146.player getentitynumber()] = var_1ee85e954b093146;
      }
    }

    self.var_946a5a954be1335b = var_a3ecbe36b238bb54;
    wait 1;
  }
}

function private function_52488353fe53e7b8(player, var_a3dfc106574c437c = 1) {
  if(!isPlayer(player) || self.var_9fc1b1804429939) {
    return;
  }

  currenttime = gettime();

  if(!isDefined(self.var_946a5a954be1335b)) {
    self.var_946a5a954be1335b = [];
  }

  var_1ee85e954b093146 = self.var_946a5a954be1335b[player getentitynumber()];

  if(!var_1ee85e954b093146) {
    var_1ee85e954b093146 = spawnStruct();
    var_1ee85e954b093146.player = player;
  }

  var_1ee85e954b093146.var_64df9b854c2153d7 = currenttime;
  self.var_946a5a954be1335b[player getentitynumber()] = var_1ee85e954b093146;

  if(var_a3dfc106574c437c) {
    activity_participation::function_bc67362dace4370c(self, player, "PlayerJoinedDamage");
  }
}

function private function_86480c6e88f59dbc() {
  self.objidnum = namespace_d7fa4530141146a5::function_de87bf7072515cd3("sat_ob_activity_possessed_convoy_vehicle_tac_map_marker", 0, 0);
  function_34727259ee427d0c(self.objidnum);
  function_38b84cb3d4357dd7(self.objidnum);
  objective_hidefromplayersinmask(self.objidnum);

  foreach(player in self.playerparticipants) {
    objective_addclienttomask(self.objidnum, player);
  }
}

function private function_b1d0019c5f98840c(name, defaultvalue) {
  return getdvarint(hashcat(@ "hash_417fb929c79e35f4", name), defaultvalue);
}

function private function_a5cd5a36ccebe58(name, defaultvalue) {
  return function_b1d0019c5f98840c(name, defaultvalue);
}

# /