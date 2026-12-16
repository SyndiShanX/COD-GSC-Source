/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_74840acabe6780a2.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_3528d80049ffbcc0;
#using script_353e34c229ca1589;
#using scripts\mp\ob\systems\ob_music.gsc;
#using script_3ab6e780a7cbd499;
#using script_4f9ce8d249a99f4a;
#using script_5c67a8e3564266df;
#using script_5fc1b76d5342bc8c;
#using script_60cd1c57e94be8d7;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using script_6e05fdc2c6f5fa06;
#using script_78c71390bb3043df;
#using script_7b1e082b2533e255;
#using script_7eca8aa39a084054;
#using script_96d3ed6f46e10f4;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\turret;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_aianim;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_paths;
#using scripts\common\vehicle_spawn;
#using scripts\mp\ai_behavior;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\supers;

#namespace namespace_7a6b22dc0342d0a6;

function private autoexec __init__system__() {
  system::register(#"hash_90e2daae0f53ae94", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_CONTRACT_PRECIOUS_CARGO", &function_dfdf15981f9b7e89);
}

function function_dfdf15981f9b7e89() {
  setDvar(@ "hash_3061dc07aba9108", 0);
  activity_common::function_944074f3079c1d4e("REV_OB_CONTRACT_PRECIOUS_CARGO", 0, &function_6d61c297a2d74427);
  activity_common::function_944074f3079c1d4e("REV_OB_CONTRACT_PRECIOUS_CARGO", 1, &function_6e8f4e5d65664cbf);
  activity_common::function_944074f3079c1d4e("REV_OB_CONTRACT_PRECIOUS_CARGO", 2, &function_37de8ebdc986f737);
  activity_common::function_944074f3079c1d4e("REV_OB_CONTRACT_PRECIOUS_CARGO", 3, &function_322848ae1fe3ad24);
  activity_common::function_944074f3079c1d4e("REV_OB_CONTRACT_PRECIOUS_CARGO", 4, &function_fd967cc0edaf9f96);
  activity_common::function_944074f3079c1d4e("REV_OB_CONTRACT_PRECIOUS_CARGO", 5, &function_a3d96f670a1bf96c);
  activity_common::function_2dd4f07fa5c3e911("PlayerAbandon", &function_c7871b7129e9c0c8, "REV_OB_CONTRACT_PRECIOUS_CARGO");

  if(!isDefined(level.var_6185eb2ed44f2649)) {
    zombie_utils::function_dfae6a5bd222c586(&function_17fdfda41f9aa95a);
    level.var_6185eb2ed44f2649 = 1;
  }
}

function function_6d61c297a2d74427() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(!isDefined(level.var_209035fc1e63a988)) {
    level.var_209035fc1e63a988 = utility::getStructArray("heli_reinforceNode", "script_noteworthy");
  }

  if(!isDefined(level.var_ed667fc31da4622e)) {
    level.var_ed667fc31da4622e = utility::getStructArray("precious_cargo_end", "targetname");
  }

  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_91c91f4a631c481d = activityvariantdefinition;
  self.var_f4a8e02d94ead646 = 0;
  var_5c048b6d7b414502 = utility::getStructArray(self.varianttag, "target");
  self.var_a61db7e9c701432e = [];

  foreach(struct in var_5c048b6d7b414502) {
    if(struct.targetname == "ai_encounter_center") {
      self.var_a61db7e9c701432e[self.var_a61db7e9c701432e.size] = struct;
    }
  }

  self.spawnedvehicles = [];
  function_f58cf3ea3b58232e();
  function_ae1ba66a9f6aa998();
  waitframe();
  function_bf149612e565959a();
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_bf149612e565959a() {
  activityjoininteracts = level.activities.var_3a2ba6751c464ab7[self.id] ?? [];
  assert(activityjoininteracts.size == 1);
  joininteract = activityjoininteracts[0];
  self.var_3a202fbddb135222 = joininteract;
  joininteract setscriptablepartstate(#"nexus_activity_joiner_phone", #"hidden");
  self.difficulty_region = [[level.var_bd706167fc97713c]](activity_instance_common::function_776ee11e7acc64a5(self));
  namespace_b451b5202140ccde::function_3b7d5e996ba0c975(namespace_4a69edc3725e741::function_e55fda458ce2c4cc(self), self.playerparticipants);
  namespace_1d3efb0653be7db7::function_9c6b2d04234d7b5e(self, joininteract);

  var_4210bc097438591e = getdvarint(@ "hash_96bf67bf0c6433f9", 0);
  validposition = function_be4318402c9c1594(joininteract.origin);
  var_9119dfd5b0f6b135 = distance(validposition, joininteract.origin) > 100;

  if(var_4210bc097438591e && var_9119dfd5b0f6b135) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  while(true) {
    nearbyplayers = getplayersinradius(joininteract.origin, 5000);

    if(!nearbyplayers.size) {
      spawndata = spawnStruct();
      spawndata.origin = joininteract.origin;
      spawndata.angles = joininteract.angles;
      spawndata vehicle_spawn::prevent_respawn();
      spawndata.var_499a16b493ff31ed = 1;
      spawndata.triggerrecycle = 1;
      self.var_5c7da396dd9b745e = namespace_10644456bd81b45c::function_5ff6eedd0b208f48(%"hash_56311b5cc8c94835", spawndata);
      function_b7c1479decde7d2(self.var_5c7da396dd9b745e, 0);
      self.var_5c7da396dd9b745e vehicleshowonminimap(0);
      self.var_5c7da396dd9b745e vehicle_damage::set_can_damage(0);
      self.var_5c7da396dd9b745e utility::function_7c10ea82c1e305b8(#"single", #"vehicle_unusable");
      self.spawnedvehicles[self.spawnedvehicles.size] = self.var_5c7da396dd9b745e;
      self.var_5c7da396dd9b745e thread function_f9a7634cd79cc335(self);
      joininteract setscriptablepartstate(#"nexus_activity_joiner_phone", #"visible");
      joininteract utility::scriptable_setparententity(self.var_5c7da396dd9b745e, (0, 0, 0), (0, 0, 0));
      break;
    }

    wait 0.5;
  }
}

function function_f9a7634cd79cc335(activity_instance) {
  activity_instance endon(#"ActivityBegin");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_dbec53c43f819f1f = [];

  while(true) {
    msg = utility::waittill_any_timeout(1, "death", "vehicle_deleted");

    if(msg != "timeout" || !self || vehicle::is_destroyed()) {
      script::demoforcesre("The starter vehicle for the precious cargo contract has been destroyed unexpectedly " + activity_instance.varianttag);
      break;
    }

    var_6e07acb54f362252 = getplayersinradius(self.origin, 1000);

    foreach(player in var_6e07acb54f362252) {
      if(player::isreallyalive(player)) {
        var_984fd6b37ee7aa52 = player namespace_20068dc888f24d36::function_468428fa3b477b54();
        var_6325f7667bbb354c = arrayremove(var_984fd6b37ee7aa52, var_dbec53c43f819f1f);

        if(var_6325f7667bbb354c.size) {
          var_dbec53c43f819f1f = arraycombineunique(var_dbec53c43f819f1f, var_6325f7667bbb354c);
          activity_instance thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvepreccargobriefalert", var_6325f7667bbb354c);
        }
      }
    }
  }
}

function function_6e8f4e5d65664cbf() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvepreciouscargobrief");
  level namespace_bb51c84aaaa8188f::function_96d2da3192b28f8f(self, &function_1dd68b8826ec50a8, [self]);

  if(self.var_a61db7e9c701432e) {
    self.numagents = 0;
    thread function_f71d093ed802d1d0();
  }

  self.var_3a202fbddb135222 utility::scriptable_clearparententity();
  function_b7c1479decde7d2(self.var_5c7da396dd9b745e, 1);
  self.var_5c7da396dd9b745e vehicleshowonminimap(1);
  self.var_5c7da396dd9b745e vehicle_damage::set_can_damage(1);
  function_990013511a502756();
}

function function_37de8ebdc986f737() {
  self endon(#"instance_destroyed");
  level namespace_bb51c84aaaa8188f::function_be4c0727a998b18b(self);
  namespace_fc551ddb42d30e0b::function_27eb33c611286cd9(self.var_e814baa69305ee8a);
  self.var_e814baa69305ee8a = undefined;

  if(self.targetvehicle) {
    self.targetvehicle vehicle_settopspeedforward(self.targetvehicle.var_52dfac12181e4ef9);
    self.targetvehicle vehicle_settopspeedreverse(self.targetvehicle.var_80f99dc346cf1422);
  }

  if(self.end) {
    self.end.inuse = 0;
  }

  if(isDefined(self.var_56205fc45af46c07)) {
    self.var_56205fc45af46c07 thread[[self.var_e13ea20d2b31d303.flyaway]]();
  }

  function_ff10e052bbd1394();

  if(self.var_5b82bf749a80e42f) {
    namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_5b82bf749a80e42f);
  }

  if(self.var_113d2549e36bbe54) {
    foreach(id in self.var_113d2549e36bbe54) {
      namespace_d7fa4530141146a5::function_501e44ea1cb9219d(id);
    }
  }

  if(isDefined(self.var_a0646ea679e6a7ef)) {
    foreach(vehicle in self.var_a0646ea679e6a7ef) {
      vehicle notify(#"hash_39988b7639fb364e");
      vehicle function_bfe8c35fbb6bc63c(self);
    }
  }
}

function function_776b6ee239e293bd() {
  level namespace_bb51c84aaaa8188f::function_be4c0727a998b18b(self);

  if(isDefined(self.spawnedvehicles)) {
    foreach(vehicle in self.spawnedvehicles) {
      vehicle thread namespace_20068dc888f24d36::function_16f13e7feb0abb24(3000);
    }
  }

  if(isDefined(self.var_56205fc45af46c07)) {
    self.var_56205fc45af46c07 thread[[self.var_e13ea20d2b31d303.flyaway]]();
  }

  foreach(emp_grenade in self.var_2997099092a6861a) {
    common_item::function_869d7676e359a627(emp_grenade);
  }

  thread namespace_76de21d55cf80789::function_cb88eba0bb17a5e4();
}

function function_322848ae1fe3ad24() {
  if(self.var_e814baa69305ee8a) {
    namespace_fc551ddb42d30e0b::function_27eb33c611286cd9(self.var_e814baa69305ee8a);
  }

  function_ff10e052bbd1394();
  level thread function_3604220db3a0a0cf(self.var_da9112fb5199f4a2, self);
  namespace_20068dc888f24d36::function_efed3b94b1f93a();
  function_776b6ee239e293bd();
}

function function_fd967cc0edaf9f96() {
  return function_cdaa1d99e3a3ba24();
}

function function_cdaa1d99e3a3ba24() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  centerpoint = undefined;

  if(self.var_a0646ea679e6a7ef.size > 0) {
    vehicle = self.targetvehicle;

    if(isalive(vehicle)) {
      centerpoint = self.targetvehicle.origin;
    }
  }

  return centerpoint;
}

function function_1dd68b8826ec50a8(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  centerpoint = undefined;

  if(activityinstance.var_a0646ea679e6a7ef.size > 0) {
    vehicle = activityinstance.targetvehicle;

    if(isalive(vehicle)) {
      centerpoint = activityinstance.targetvehicle.origin;
    }
  }

  return centerpoint;
}

function function_a3d96f670a1bf96c(relevantinfostruct) {
  offset = (-100, 250, 0);
  var_a6365f40ac11641b = spawnStruct();
  navmeshpos = getclosestpointonnavmesh(self.end.origin + offset);
  var_a6365f40ac11641b.origin = utility::drop_to_ground(navmeshpos);
  var_a6365f40ac11641b.angles = self.end.angles;
  return var_a6365f40ac11641b;
}

function function_53995ed9b5653fc4() {
  activity_instance_common::endactivity(self, 0);
}

function function_c7871b7129e9c0c8(var_8fb6571535ac1544) {
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvepreccarabandon", var_8fb6571535ac1544.playerlist);
}

function function_f58cf3ea3b58232e() {
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  var_5c048b6d7b414502 = utility::getStructArray(self.varianttag, "target");

  foreach(struct in var_5c048b6d7b414502) {
    if(struct.script_noteworthy == "precious_cargo_spawn_vehicle") {
      self.var_ca1690fbe811ae9f = struct;
    }
  }

  self.var_a0646ea679e6a7ef = [];
  self.var_4f13b854ede001b3 = [];
  self.var_8dddd9255c93bd16 = [];
  self.var_24bfbee1af3220e3 = undefined;
  self.var_c4ba58fd936d79f1 = utility::getStruct(self.varianttag, "targetname");

  if(!self.var_c4ba58fd936d79f1) {
    assertmsg("<dev string:x24>" + self.varianttag + "<dev string:x5e>");
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  var_5c048b6d7b414502 = utility::getStructArray(self.varianttag, "target");
  self.var_5327a3e0f9a3f5d5 = [];

  foreach(struct in var_5c048b6d7b414502) {
    if(struct.targetname == "precious_cargo_horde") {
      self.horde_spawn = struct;
      self.var_5327a3e0f9a3f5d5[self.var_5327a3e0f9a3f5d5.size] = self.horde_spawn;
    }
  }

  function_f74d37856555967a(activityvariantdefinition);
  self.var_9b040b9c079e0aed = "sg_" + self.varianttag;

  if(!isDefined(function_ff2498f19618e5fa(self.var_9b040b9c079e0aed))) {
    stealthinitgroup(self.var_9b040b9c079e0aed);
  }

  iprintln("<dev string:x6c>" + self.varianttag);

  self.var_d5ed03421f78dd64 = 0;
  self.var_f904fd9fe7b07a23 = 0;
  self.var_4b022c263b60c3d2 = [];
  self.var_89beb560ea6582d0 = self.defaultspeed;
  function_35600a38e1b1f484();
  namespace_fc551ddb42d30e0b::function_9cdbb19f45afeec3();
}

function function_ae1ba66a9f6aa998() {
  var_99ef7409c0687e79 = utility::getStructArray("lootable_emp_" + self.varianttag, "targetname");
  self.var_2997099092a6861a = [];

  foreach(var_33471ded5fd488d0 in var_99ef7409c0687e79) {
    spawnoptions = common_item::function_65c7b093a7001815(var_33471ded5fd488d0.origin);
    spawnoptions.var_fd47e835523b473f = 1;
    emp_grenade = common_item::function_325e28c0fb65c36a("equip_emp", 2, spawnoptions);
    self.var_2997099092a6861a = arraycombineunique(self.var_2997099092a6861a, [emp_grenade]);
  }
}

function function_675457f1e24d6bc2() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_ca257099ad30b077 = self.var_c4ba58fd936d79f1 game_utility_mp::get_linked_vehicle_nodes();
  var_ca257099ad30b077 = arrayrandomize(var_ca257099ad30b077);

  foreach(startnode in var_ca257099ad30b077) {
    player = function_47c86977a18df38b(level.players, startnode.origin, 1500);

    if(isDefined(player)) {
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

function function_f74d37856555967a(activityvariantdefinition) {
  self.ai_team = activityvariantdefinition.aiteam ?? "team_hundred_ninety";
  self.var_5488f8dc3e113708 = activityvariantdefinition.var_6390b1bdd65a2481 ?? 0.75;
  self.var_128b623ecd6c2715 = activityvariantdefinition.var_183488776ec47d88 ?? 0.5;
  self.var_3834e5fcc52d11e1 = activityvariantdefinition.var_79640ae6634f6694 ?? 0.25;
  self.slowspeed = activityvariantdefinition.slowspeed ?? 12;
  self.medspeed = activityvariantdefinition.medspeed ?? 16;
  self.highspeed = activityvariantdefinition.highspeed ?? 25;
  self.var_8c0b9efa3145cbb4 = istrue(activityvariantdefinition.var_8c0b9efa3145cbb4);
  self.var_6659ca8173670617 = activityvariantdefinition.var_6659ca8173670617 ?? "EXIT_VEHICLE";

  if(isDefined(activityvariantdefinition)) {
    switch (activityvariantdefinition.defaultspeed) {
      case #"hash_3019364f12fc7058":
        self.defaultspeed = self.slowspeed;
        break;
      case #"hash_17bcce6c9cdcaab9":
        self.defaultspeed = self.medspeed;
        break;
      case #"hash_4fda5219ac1d2d5d":
        self.defaultspeed = self.highspeed;
        break;
      default:
        self.defaultspeed = self.slowspeed;
        break;
    }

    self.var_7d7a32be78c7fc98 = [];

    for(i = 0; i < activityvariantdefinition.convoyvehicles.size; i++) {
      self.var_7d7a32be78c7fc98[i] = spawnStruct();
      self.var_7d7a32be78c7fc98[i].riderencounter = "ai_encounter:" + activityvariantdefinition.convoyvehicles[i].variant_object.riderencounter;
      self.var_7d7a32be78c7fc98[i].vehicleref = activityvariantdefinition.convoyvehicles[i].variant_object.vehicle;
    }

    targetindex = int(activityvariantdefinition.convoyvehicles.size / 2);
    var_7477b724bbb47325 = spawnStruct();
    var_7477b724bbb47325.riderencounter = "ai_encounter:" + activityvariantdefinition.targetvehicle.riderencounter;
    var_7477b724bbb47325.vehicleref = activityvariantdefinition.targetvehicle.vehicle;
    var_7477b724bbb47325.istarget = 1;
    arrayinsert(self.var_7d7a32be78c7fc98, var_7477b724bbb47325, targetindex);
    return;
  }

  self.defaultspeed = self.slowspeed;
}

function function_35600a38e1b1f484() {
  self.var_e13ea20d2b31d303 = namespace_cf9a4f547edbca10::function_879241d6eca278b();
}

function function_990013511a502756() {
  self.numagents = 0;
  function_c0bbe0e9b39fcbe3();
  thread function_1277462f658ec78e(self.playerparticipants[0], 1);
  thread function_f2aba199d27cee91();
  thread function_bad6a34103e1a7af();
  thread function_a682390f15e4bf1c();
  thread function_e2761ea797e3ee0d();
  thread function_9eddf41fc064fc4e();
  self.var_e814baa69305ee8a = namespace_fc551ddb42d30e0b::function_8ccf719b775fd5a0(self.var_4b022c263b60c3d2);

  thread function_f1eb3689129b0cfd();

  wait 5;

  foreach(vehicle in self.var_4b022c263b60c3d2) {
    namespace_fc551ddb42d30e0b::function_9846981f8d3b8539(vehicle);
  }

  thread function_6b304406f3c3e631();
}

function function_c0bbe0e9b39fcbe3(var_63044e94c4414735) {
  self.var_4b022c263b60c3d2 = function_92447149ef661f8c(var_63044e94c4414735);
  self.var_a0646ea679e6a7ef = arraycombine(self.var_a0646ea679e6a7ef, self.var_4b022c263b60c3d2);
  self.var_d5ed03421f78dd64 = self.var_a0646ea679e6a7ef.size;
  self.spawnedvehicles = arraycombine(self.spawnedvehicles, self.var_a0646ea679e6a7ef);
  self.var_4b022c263b60c3d2 = utility::array_sort_by_script_index(self.var_4b022c263b60c3d2);
  thread function_3cbef36e9c2b2966();
  thread function_baf97f43dcf03e72();

  foreach(var_d2b4492f50b7f3b7 in self.var_4b022c263b60c3d2) {
    var_d2b4492f50b7f3b7 thread function_d99c3d25ec4c8974(self);
    var_d2b4492f50b7f3b7 thread namespace_fc551ddb42d30e0b::function_2159092914a60ce0();
    vehicle_interact::allow_use(var_d2b4492f50b7f3b7, 0);

    foreach(rider in var_d2b4492f50b7f3b7.riders) {
      rider.lastvehicle = var_d2b4492f50b7f3b7;
    }
  }
}

function private function_77ece7b5ae679543(var_2ce6b8a691499a8) {
  newarray = [];

  foreach(var_bb002b9a21dfc5dc in var_2ce6b8a691499a8) {
    if(!isalive(var_bb002b9a21dfc5dc) || !isalive(var_bb002b9a21dfc5dc.driver) || var_bb002b9a21dfc5dc vehicle_damage::get_state() == "heavy") {
      continue;
    }

    newarray[newarray.size] = var_bb002b9a21dfc5dc;
  }

  return newarray;
}

function function_a682390f15e4bf1c() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(self.var_4b022c263b60c3d2.size > 1) {
    self.var_a0646ea679e6a7ef = function_77ece7b5ae679543(self.var_a0646ea679e6a7ef);
    self.var_4b022c263b60c3d2 = function_77ece7b5ae679543(self.var_4b022c263b60c3d2);
    waitframe();
  }

  self notify(#"hash_da54f22db5499e74");
}

function function_b7c1479decde7d2(vehicle, var_bed9b53b2f85501d) {
  instancedataforvehicle = vehicle_interact::function_29894e0fa6bf739(vehicle, undefined, 1);

  if(!isDefined(instancedataforvehicle)) {
    return;
  }

  if(var_bed9b53b2f85501d) {
    if(instancedataforvehicle.disabledbyallow <= 0) {
      return;
    }
  }

  vehicle_interact::allow_use(vehicle, var_bed9b53b2f85501d);
}

function function_92447149ef661f8c(var_63044e94c4414735) {
  if(!isDefined(self.var_24bfbee1af3220e3)) {
    self.var_24bfbee1af3220e3 = function_675457f1e24d6bc2();

    if(!isDefined(self.var_24bfbee1af3220e3)) {
      script::demoforcesre("Precious Cargo - could not find a start vehicle node in " + self.varianttag);
      activity_instance_common::function_9aeeabe50fc9cc3e(self);
      return;
    }
  }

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
  var_337fbc7ea4e988db = 1;

  if(self.var_24bfbee1af3220e3.targetname == "SUPPLY_CHAIN_Q2_phase_3_1") {
    offsetstep = 400;
    var_337fbc7ea4e988db = 0;
  }

  self.var_3c36dd21087ec828 = [];

  for(index = 0; index < self.var_7d7a32be78c7fc98.size; index++) {
    var_77c8c5497c88f2e4 = randomfloatrange(10, 35);
    var_1b299177a948cca7 = offsetstep + var_77c8c5497c88f2e4;
    spawndata.origin = self.var_24bfbee1af3220e3.origin - offsetdirection * (index + var_337fbc7ea4e988db) * var_1b299177a948cca7 + (0, 0, 100);
    vehicle = undefined;
    self.var_3c36dd21087ec828[index] = spawnStruct();
    vehicle_ref = self.var_7d7a32be78c7fc98[index].vehicleref;

    if(isDefined(var_63044e94c4414735) && self.var_7d7a32be78c7fc98[index].istarget) {
      vehicle_ref = var_63044e94c4414735;
    }

    vehicle = namespace_10644456bd81b45c::function_5ff6eedd0b208f48(vehicle_ref, spawndata);
    assert(isDefined(vehicle), "<dev string:x8d>");
    vehicle.riders = [];
    vehicle.unloadque = [];
    vehicle.unload_group = "all";
    vehicledata = vehicle::get_data(self.var_7d7a32be78c7fc98[index].vehicleref);

    if(!isDefined(vehicledata.ai) || !vehicledata.ai.supportsai) {
      assertmsg("<dev string:xbd>" + getxhashsourcename(self.var_7d7a32be78c7fc98[index].vehicleref));
    }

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

    function_470a95acaa66d1e5(self, self.var_3c36dd21087ec828[index], spawndata.origin, index, vehicle);
    assert(self.var_3c36dd21087ec828[index].var_20b91e17abb8a3a8.size > 0, "<dev string:xdf>");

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
    vehicle.var_a5f34fcc4fb8b328 = 0;
    vehicle_occupancy::set_team(vehicle, "team_hundred_ninety");
    vehicle function_cc9426900a483604();
    vehicle thread function_5757dede554fe5c3(self);
    vehicle thread function_6e56f88af4c6cedd(self);
    vehicle thread namespace_fc551ddb42d30e0b::function_9ce1eb1748c8b4fa();

    if(self.var_7d7a32be78c7fc98[index].istarget) {
      vehicle.istarget = 1;
      self.targetvehicle = vehicle;
      thread function_8106f0d394dba93c();
      vehicle thread function_6e91fe7f91fe8622(self);
      vehicle thread function_dcf9f04b64ab6cb5(self);
    }

    vehiclearray[vehiclearray.size] = vehicle;
    waitframe();
  }

  self.targetvehicle.var_52dfac12181e4ef9 = self.targetvehicle vehicle_gettopspeedforward();
  self.targetvehicle.var_80f99dc346cf1422 = self.targetvehicle vehicle_gettopspeedreverse();
  thread function_d27264724f512efa();
  return vehiclearray;
}

function function_d327ab4c0ad1af1(target, turretindex) {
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

function function_cc9426900a483604(var_3c09ff595c6166a9 = 1, addpath = 1, var_d2b2b98d77c9c0 = 0) {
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
    self function_eb88c4e66edbc855("p2p", "throttleSpeedClose", 1);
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

function function_470a95acaa66d1e5(activityinstance, var_3c36dd21087ec828, origin, vehicleindex, vehicle) {
  assert(vehicleindex >= 0 && vehicleindex < activityinstance.var_7d7a32be78c7fc98.size, "<dev string:xf4>");
  var_3c36dd21087ec828.var_7cb62ed461d8c370 = activityinstance namespace_76de21d55cf80789::function_eb8506829193f5eb(activityinstance.var_7d7a32be78c7fc98[vehicleindex].riderencounter, origin, 128, 1, 0, 1, 2);
  vehicle.var_7cb62ed461d8c370 = var_3c36dd21087ec828.var_7cb62ed461d8c370;
  function_c505198907e0d306(var_3c36dd21087ec828.var_7cb62ed461d8c370, vehicle);
  function_ef57f478f96b050c(var_3c36dd21087ec828.var_7cb62ed461d8c370, 1, 1);

  if(!isDefined(var_3c36dd21087ec828.var_c7c801fd0b2bf1ee)) {
    var_3c36dd21087ec828.var_20b91e17abb8a3a8 = [];
  }

  if(isDefined(var_3c36dd21087ec828.var_7cb62ed461d8c370)) {
    activityinstance namespace_76de21d55cf80789::function_52d1342183200a8f(var_3c36dd21087ec828.var_7cb62ed461d8c370, &function_762b9a7c99fd71c4, var_3c36dd21087ec828);
    function_64ac8c4e752f4dca(var_3c36dd21087ec828.var_7cb62ed461d8c370, 0);
    activityinstance namespace_76de21d55cf80789::function_48582991402cac50(var_3c36dd21087ec828.var_7cb62ed461d8c370, 1);
    ai_spawn_director::function_3ce5298df1143d67("FinishedSpawningBucket", var_3c36dd21087ec828.var_7cb62ed461d8c370);

    foreach(agent in var_3c36dd21087ec828.var_20b91e17abb8a3a8) {
      activityinstance.var_4f13b854ede001b3[activityinstance.var_4f13b854ede001b3.size] = agent;
    }
  }
}

function function_762b9a7c99fd71c4(requestid, userdata, agent, data) {
  agent endon(#"death");

  if(isalive(agent)) {
    var_3c36dd21087ec828 = userdata;
    agent.vehiclerunexit = 1;
    var_3c36dd21087ec828.var_20b91e17abb8a3a8[var_3c36dd21087ec828.var_20b91e17abb8a3a8.size] = agent;
  }
}

function function_540e9915450e72bd() {
  var_6e25320a09102b32 = self.varianttag + "_end_point_reinforcement_ground_1";
  self.var_3f53c52e152ba6f0 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_6e25320a09102b32, 1, 0, 1, 2);

  if(self.var_3f53c52e152ba6f0) {
    function_1a9d724a960fa19d(self.var_3f53c52e152ba6f0, "ground_1", 1);
    ai_spawn_director::function_71b3c575c1426546(self.var_3f53c52e152ba6f0, &function_c6c7b4ef713e5, [self]);
  }

  var_6e25310a091028ff = self.varianttag + "_end_point_reinforcement_ground_2";
  self.var_3f53c82e152bad89 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_6e25310a091028ff, 1, 0, 1, 2);

  if(self.var_3f53c82e152bad89) {
    function_1a9d724a960fa19d(self.var_3f53c82e152bad89, "ground_2", 1);
    ai_spawn_director::function_71b3c575c1426546(self.var_3f53c82e152bad89, &function_c6c7b4ef713e5, [self]);
  }
}

function function_c6c7b4ef713e5(requestid, userdata, agent, data) {
  activity_instance = userdata[0];
  activity_instance.var_a02e3324e1573ce[activity_instance.var_a02e3324e1573ce.size] = agent;
  agent thread function_7f5352a2f8ddf6c6(activity_instance);
}

function function_7f5352a2f8ddf6c6(activity_instance) {
  self endon(#"death");
  self setstealthstate("combat");

  if(activity_instance.playerparticipants.size > 0) {
    var_95b86e61b2c6a7 = utility::array_random(activity_instance.playerparticipants);
    self getenemyinfo(var_95b86e61b2c6a7);
    self.favoriteenemy = var_95b86e61b2c6a7;
    self forcethreatupdate();
  }

  namespace_20068dc888f24d36::function_311417deee5b4c1c();
  thread ai_behavior::function_ec43a817c7bf1915(self, activity_instance.end, 128, 64);
}

function function_e2761ea797e3ee0d() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"target_driver_down");
  thread function_e5f5bc7cf6df68();

  if(self.var_6659ca8173670617 == "EXIT_VEHICLE") {
    utility::waittill_any("vehicle_down", "under_attack", "precious_cargo_stuck");
    function_169d636eb13de865();
    return;
  }

  if(issubstr(self.var_6659ca8173670617, "KEEP_DRIVING")) {
    var_feb6e7b1605c1bd8 = issubstr(self.var_6659ca8173670617, "_HIGH_SPEED");

    while(true) {
      msg = utility::waittill_any_in_array_return(["under_attack", "precious_cargo_stuck", "player_near_cargo"]);

      if(msg == "precious_cargo_stuck") {
        function_169d636eb13de865();
        break;
      }

      if(var_feb6e7b1605c1bd8) {
        var_feb6e7b1605c1bd8 = 0;
        function_cd5847b7b71c2db3(self.highspeed);
      }
    }
  }
}

function function_a7d0deda28edda56(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"entitydeleted");
  activityinstance.vehicle waittill(#"hash_48ca9fee07d6215");

  while(self.preventleave) {
    wait 0.2;
  }

  self.readytoleave = 1;
  self notify(#"hash_8182ff35fd9e24b8");
}

function function_e5f5bc7cf6df68() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"player_near_cargo");

  while(true) {
    if(!self.targetvehicle || self.targetvehicle vehicle::is_destroyed()) {
      break;
    }

    foreach(player in self.playerparticipants) {
      if(!isalive(player)) {
        continue;
      }

      if(distance2dsquared(self.targetvehicle.origin, player.origin) < 1000000) {
        namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvepreciouscconvoy");
        self notify(#"player_near_cargo");
      }
    }

    wait 0.1;
  }
}

function function_9eddf41fc064fc4e() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.targetvehicle endon(#"death");
  self.targetvehicle waittill(#"hash_48ca9fee07d6215");
  self.end = function_c1f0a3e9ac3cd880(self.targetvehicle.origin);
  thread function_7173a491eb97d903();
}

function function_6b304406f3c3e631() {
  if(!self.targetvehicle) {
    return;
  }

  foreach(vehicle in self.var_a0646ea679e6a7ef) {
    vehicle physics_registerforcollisioncallback();
  }

  if(getdvarint(@ "hash_3a2d4f17dd9ba711", 1)) {
    self.targetvehicle thread namespace_fc551ddb42d30e0b::function_8f20be5c36d00164();

    var_9e6992033559cdf8 = 0.2;

    switch (self.difficulty_region) {
      case #"hash_af83e47edfa8900a":
        var_9e6992033559cdf8 = 0.3;
        break;
      case #"hash_5343b465e56ec9a4":
        var_9e6992033559cdf8 = 0.4;
        break;
      case #"hash_651f76c0ad6741ec":
        var_9e6992033559cdf8 = 0.6;
        break;
      default:
        break;
    }

    foreach(vehicle in self.var_a0646ea679e6a7ef) {
      if(getdvarint(@ "hash_bf1df78d1e7799fa", 1)) {
        vehicle.var_92396dcf30699c66 = {
          #var_9e6992033559cdf8: var_9e6992033559cdf8
        };
      }

      vehicle thread namespace_fc551ddb42d30e0b::function_4b9cb0a28bb6273f();
    }

    thread function_8d05c3a2f3ffa54e(self.targetvehicle);
  }

  thread function_726957a46331bda8(self.targetvehicle);
  utility::waittill_any("activity_ended", "instance_destroyed", "precious_cargo_stuck", "precious_cargo_reach_goal", "target_driver_down");

  if(self.var_a0646ea679e6a7ef) {
    foreach(vehicle in self.var_a0646ea679e6a7ef) {
      if(!vehicle vehicle::is_husk()) {
        vehicle notify(#"hash_1902fa36c8689f67");
        vehicle physics_unregisterforcollisioncallback();
      }
    }
  }
}

function private function_8d05c3a2f3ffa54e(vehicle) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"precious_cargo_stuck");
  self endon(#"precious_cargo_reach_goal");
  self endon(#"target_driver_down");
  vehicle endon(#"death");
  var_7cca01653297820b = 1000;

  while(true) {
    vehicle waittill(#"hash_b9acb9c26bd92ca8");
    var_a3134a10ccbf4e13 = gettime();

    while(true) {
      waitframe();
      var_ea0e1ee7c3381d4e = gettime() - var_a3134a10ccbf4e13;

      if(var_ea0e1ee7c3381d4e >= var_7cca01653297820b) {
        break;
      }

      speedmph = vehicle vehicle_getspeed();

      if(speedmph <= 3) {
        self.var_e75951904f05551f = "intercept_pit";
        self notify(#"precious_cargo_stuck");
        return;
      }
    }
  }
}

function private function_726957a46331bda8(vehicle) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"precious_cargo_stuck");
  self endon(#"precious_cargo_reach_goal");
  self endon(#"target_driver_down");
  vehicle endon(#"death");
  var_7cca01653297820b = 3000;
  var_d1e3bc7dcf76c225 = 8;

  while(true) {
    vehicle waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);
    var_8e3652cb7d1ea936 = gettime();

    while(true) {
      waitframe();
      speed = vehicle vehicle_getspeed();

      if(speed > var_d1e3bc7dcf76c225) {
        break;
      }

      var_ea0e1ee7c3381d4e = gettime() - var_8e3652cb7d1ea936;

      if(var_ea0e1ee7c3381d4e >= var_7cca01653297820b) {
        self.var_e75951904f05551f = "intercept_low_speed";
        self notify(#"precious_cargo_stuck");
        return;
      }
    }
  }
}

function function_bad6a34103e1a7af() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"precious_cargo_stuck");
  self endon(#"precious_cargo_reach_goal");
  self.targetvehicle endon(#"leavepath_unload");
  wait 5;

  while(!self.var_b472256ca5164546) {
    if(self.var_e814baa69305ee8a.var_f3a3f0dcebe63aa6) {
      wait 0.1;
      continue;
    }

    foreach(vehicle in self.var_a0646ea679e6a7ef) {
      if(isDefined(vehicle)) {
        if(!isDefined(vehicle.lastposition)) {
          vehicle.lastposition = vehicle.origin;
          vehicle.stucktime = 0;
          continue;
        }

        var_4a9cacebf4290aee = vehicle.lastposition - vehicle.origin;
        difference = length2d(var_4a9cacebf4290aee);

        if(difference < 15) {
          vehicle.stucktime += 0.1;
        } else {
          vehicle.stucktime = 0;
        }

        drawdebug = getdvarint(@ "hash_67411f60c7ab4996", 0) > 0;

        if(drawdebug && vehicle.stucktime > 0) {
          print3d(vehicle getcentroid() + (0, 0, 100), string(vehicle.stucktime), (1, 1, 0), 1, 1, 1, 0);
        }

        if(vehicle.stucktime > 2) {
          self.var_e75951904f05551f = "stuck";
          self notify(#"precious_cargo_stuck");
        }

        vehicle.lastposition = vehicle.origin;
      }
    }

    wait 0.1;
  }
}

function function_6e56f88af4c6cedd(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death");
  self endon(#"entitydeleted");
  self endon(#"unloaded");

  while(!isDefined(self.driver)) {
    iprintln("<dev string:x130>");

    waitframe();
  }

  msg = utility::waittill_any_ents_return(self.driver, "death", self, "damage_heavy");
  self notify(#"leavepath_unload");
  thread function_62f5b4ce70e890c(activityinstance);

  if(self.istarget) {
    foreach(vehicle in activityinstance.var_4b022c263b60c3d2) {
      if(vehicle != self && vehicle.riders) {
        vehicle thread function_62f5b4ce70e890c(activityinstance);
      }
    }

    activityinstance notify(#"target_driver_down");
  }
}

function function_6e91fe7f91fe8622(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"entitydeleted");
  self waittill(#"death");
  earthquake(0.5, 1, self.origin, 1500);

  if(activityinstance.type == "REV_OB_CONTRACT_PRECIOUS_CARGO") {
    activityinstance namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvepreciouscargofail", undefined, undefined, undefined, undefined, &function_a3639c2dca24c91e);
    activityinstance function_53995ed9b5653fc4();
  }
}

function function_dcf9f04b64ab6cb5(activityinstance) {
  activityinstance endon(#"instance_destroyed");
  self endon(#"entitydeleted");

  while(!self.var_c19f7ef6f9c26682) {
    waitframe();

    foreach(rider in self.riders) {
      if(rider.using_vehicle_turret) {
        self.var_c19f7ef6f9c26682 = rider;
        break;
      }
    }
  }

  self.var_c19f7ef6f9c26682 endon(#"death");
  self waittill(#"hash_90c0d471c901c942");

  if(self.var_c19f7ef6f9c26682.using_vehicle_turret) {
    self.var_c19f7ef6f9c26682 kill();
  }
}

function function_fd1b700f7887418b(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self waittill(#"death");
  activityinstance notify(#"hash_8d06a61e58ecd228");
  activityinstance namespace_20068dc888f24d36::function_894ac80e038636c5("directhit");
  activityinstance.var_f4a8e02d94ead646 = 1;
}

function function_5757dede554fe5c3(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  self endon(#"death");
  self endon(#"entitydeleted");
  self endon(#"leavepath_unload");
  self endon(#"engage");
  var_2747cdcc610c7fd4 = [];
  n_distance = 16000000;
  activityinstance.var_35f3ffa518fd410e = 0;

  while(true) {
    if(self.isdestroyed) {
      return;
    }

    self waittill(#"damage", amount, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isPlayer(attacker) && distancesquared(self.origin, attacker.origin) <= n_distance && !activityinstance.var_35f3ffa518fd410e) {
      activityinstance notify(#"under_attack");
      activityinstance.var_35f3ffa518fd410e = 1;
    }

    var_2f393a8537efceb6 = getdvarfloat(@ "hash_6ba964aebf3a05d4", 0.75);

    if(self.health < self.maxhealth * var_2f393a8537efceb6) {
      self notify(#"damage_heavy");
      break;
    }

    waitframe();
  }
}

function private function_3cbef36e9c2b2966() {
  self notify(#"hash_a95f0a22266b696f");
  self endon(#"hash_a95f0a22266b696f");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"unloaded");
  self endon(#"precious_cargo_stuck");
  self endon(#"precious_cargo_reach_goal");
  assert(isDefined(self.var_a0646ea679e6a7ef));
  assert(isDefined(self.var_4b022c263b60c3d2));
  assert(isDefined(self.var_89beb560ea6582d0));

  while(self.var_4b022c263b60c3d2.size > 1) {
    self.var_4b022c263b60c3d2 = function_5713d46873b29625(self.var_4b022c263b60c3d2);
    convoyvehicles = self.var_4b022c263b60c3d2;

    if(self.var_e814baa69305ee8a.var_f3a3f0dcebe63aa6) {
      waitframe();
      continue;
    }

    drawdebug = getdvarint(@ "hash_67411f60c7ab4996", 0) > 0;

    if(drawdebug) {
      for(index = 0; index < convoyvehicles.size; index++) {
        print3d(convoyvehicles[index].origin, "<dev string:x14a>" + convoyvehicles[index].veh_speed + "<dev string:x14b>" + self.var_89beb560ea6582d0, (1, 1, 1), 1, 1, 1, 1);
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
        leadforward = vectorNormalize(anglesToForward(convoyvehicles[index - 1].angles * (0, 1, 0)));
        var_986b7951e7bc00e1 = vectorNormalize(projectedpositions[index] - offsetpositions[index]);
        var_415e27a7dd8fa602 = vectordot2(var_986b7951e7bc00e1, leadforward, 0);
        vehicleforward = vectorNormalize(anglesToForward(convoyvehicles[index].angles * (0, 1, 0)));
        var_505aba861041d728 = vectordot2(vehicleforward, leadforward, 0);

        if(var_505aba861041d728 > 0) {
          if(var_415e27a7dd8fa602 > cos(45)) {
            newspeed = self.var_89beb560ea6582d0 * 0.9;

            if(index > 1 && isDefined(convoyvehicles[index - 1].p2p_speed)) {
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

function function_7173a491eb97d903() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.targetvehicle vehicleshowonminimap(1);
  self.targetvehicle.godmode = 0;
  self.targetvehicle utility::ent_flag_init(self.type);
  areaorigin = self.targetvehicle.origin;
  var_44d2029c678f0425 = undefined;

  while(!isDefined(var_44d2029c678f0425) || !arraycontains(self.playerparticipants, var_44d2029c678f0425)) {
    var_44d2029c678f0425 = vehicle_occupancy::get_driver(self.targetvehicle, 1);
    wait 0.1;
  }

  self.targetvehicle notify(#"hash_832af53d22232490");
  objidpoolmanager::update_objective_position(self.var_21fb6576cbe2a679, self.end.origin);
  objidpoolmanager::objective_set_play_intro(self.var_21fb6576cbe2a679, 1);
  objidpoolmanager::function_b525bee82d7796da(self.var_21fb6576cbe2a679, &"sat_ob_activities/objective_extraction_point");
  namespace_b451b5202140ccde::function_33c02efd4a127b9e(1, self.playerparticipants);
  self.target = self.targetvehicle;
  function_64270a334c6a4029(undefined, 150);

  foreach(occupant in self.targetvehicle.occupants) {
    objidpoolmanager::objective_playermask_hidefrom(self.targetvehicle.var_ebc1fba7906655b0, occupant);
  }

  while(isDefined(self.targetvehicle) && distance2dsquared(self.targetvehicle.origin, areaorigin) < 2250000) {
    wait 0.1;
  }

  self.teams = [self.playerparticipants[0].team];
  var_1d847054e3aef4b0 = {
    #var_606f01dce2492f65: 1, #var_cec48ccf7bfb7369: 1, #var_41a7be88cbd991f0: 1, #isattacking: 1, #var_24954f14e27b448d: 1, #maxhealth: getdvarint(@ "hash_9c5e5c8918697acd", 8100), #target: self.targetvehicle, #spawnpoint: (self.targetvehicle.origin + self.end.origin) * 0.5
  };
  self.var_56205fc45af46c07 = self[[self.var_e13ea20d2b31d303.spawn]](var_1d847054e3aef4b0);
  self.var_56205fc45af46c07.var_7b10f1c2e1202450 = 1;
  self.var_56205fc45af46c07.var_b3dff6739efc2294 = 120;
  self.var_56205fc45af46c07 thread[[self.var_e13ea20d2b31d303.var_2f436ee6869ef2b2]](self.playerparticipants[0], 1, "ob_precious_cargo_end_point_marker");
  objidpoolmanager::function_b525bee82d7796da(self.var_56205fc45af46c07.var_e6d4a363bea28c56, &"sat_ob_activities/objective_guild_vtol");
  self.var_56205fc45af46c07 thread function_fd1b700f7887418b(self);
  self.var_56205fc45af46c07 vehicle_turnengineon();
  self.targetvehicle.var_2e2ed02cfb0c625d = var_44d2029c678f0425.team;
  self.targetvehicle makeentitysentient(self.targetvehicle.var_2e2ed02cfb0c625d);
  self.targetvehicle makeentitynomeleetarget();
  thread function_9c0070abe94f450f();
  namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_21fb6576cbe2a679);
  self.var_21fb6576cbe2a679 = undefined;
  self.targetvehicle.var_f5cb4dd2e863ee9c = 1;

  foreach(occupant in self.targetvehicle.occupants) {
    objidpoolmanager::objective_playermask_hidefrom(self.targetvehicle.var_ebc1fba7906655b0, occupant);
  }

  wait 2;
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvepreciouscargovtol");
  thread function_f6864b43200e8768();
  self waittill(#"cargo_delivered");

  if(isDefined(self.targetvehicle)) {
    function_b7c1479decde7d2(self.targetvehicle, 0);
    self.targetvehicle vehicleshowonminimap(0);
    self.targetvehicle utility::ent_flag_init("cargo_delivered");
  }

  namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvepreciouscarsuccess", undefined, undefined, undefined, undefined, &function_a3639c2dca24c91e);
  activity_instance_common::endactivity(self, 1);
}

function function_a3639c2dca24c91e(var_73f4f05f29c6770a) {
  if(var_73f4f05f29c6770a == "wcpvepreciouscarsuccess_voss" || var_73f4f05f29c6770a == "wcpvepreciouscargofail_voss") {
    return ["wcpvepreciouscargoclapback", "wcpveprcscargolastword"];
  }
}

function function_c1f0a3e9ac3cd880(start) {
  destinations = utility::get_array_of_closest(start, level.var_ed667fc31da4622e, undefined, undefined, 40000, 15000);

  if(destinations.size > 0) {
    destinations = arrayrandomize(destinations);

    foreach(dest in destinations) {
      if(self.difficulty_region == region_difficulty_manager::function_e95a73996d4d3229(dest.origin) && function_141fd165d8b2b8b4(dest)) {
        dest.inuse = 1;
        return dest;
      }
    }
  }

  var_17d135168fb0b8c5 = 10000;
  destinations = utility::get_array_of_closest(start, level.var_ed667fc31da4622e, undefined, undefined, 40000 + var_17d135168fb0b8c5, 15000 - var_17d135168fb0b8c5);
  destinations = arrayrandomize(destinations);

  foreach(dest in destinations) {
    if(self.difficulty_region == region_difficulty_manager::function_e95a73996d4d3229(dest.origin) && function_141fd165d8b2b8b4(dest)) {
      dest.inuse = 1;
      return dest;
    }
  }

  return utility::array_random(level.var_ed667fc31da4622e);
}

function function_141fd165d8b2b8b4(endpoint) {
  if(endpoint.inuse) {
    return false;
  }

  var_e23b23a888765dc6 = entity::getentitiesinradius(endpoint.origin, 120, undefined, undefined, trace::create_vehicle_contents());

  if(var_e23b23a888765dc6.size) {
    return false;
  }

  return true;
}

function function_97236387ca88aed3(start, var_9d5b4b250824f655, var_260fdb8cc5c9a62f, mindist, maxdist) {
  var_280cc49c9a8ad043 = start + var_9d5b4b250824f655 * 10000;
  destinations = utility::get_array_of_closest(var_280cc49c9a8ad043, var_260fdb8cc5c9a62f, undefined, undefined, maxdist, mindist);

  if(destinations.size > 0) {
    return destinations[0];
  }

  if(!isDefined(self.var_1a2b9e003c45d8db)) {
    var_17d135168fb0b8c5 = 10000;
    destinations = utility::get_array_of_closest(var_280cc49c9a8ad043, level.var_787c5800cfc5bec9, undefined, undefined, maxdist + var_17d135168fb0b8c5, mindist - var_17d135168fb0b8c5);

    if(destinations.size > 0) {
      return destinations[0];
    }
  }
}

function function_523f458d517fee35(offsets, axes) {
  x_axis = axes["forward"];
  y_axis = axes["right"];
  var_50f0a8bfb3128a6c = axes["up"];
  return offsets[0] * x_axis + offsets[1] * y_axis + offsets[2] * var_50f0a8bfb3128a6c;
}

function function_f71d093ed802d1d0() {
  foreach(center in self.var_a61db7e9c701432e) {
    function_b73e90ada04d3c5(center);
  }
}

function function_b73e90ada04d3c5(center) {
  var_a4c086caa1cbfd68 = "ai_encounter:" + center.script_noteworthy;
  requestid = namespace_76de21d55cf80789::function_eb8506829193f5eb(var_a4c086caa1cbfd68, center.origin, center.radius, 1, 0, 1, 0);

  if(isDefined(requestid)) {
    function_1a9d724a960fa19d(requestid, center.script_parameters, 1);
    namespace_76de21d55cf80789::function_52d1342183200a8f(requestid, &function_48065f055eb47aca, [self, center]);
  }
}

function function_17fdfda41f9aa95a(params) {
  if(self.var_aeba340c898b16db) {
    if(isDefined(self.attractor)) {
      if(isPlayer(params.eattacker)) {
        zombie_attractor_manager::remove_attractor(self.attractor);
      }
    }
  }

  return -1;
}

function function_48065f055eb47aca(requestid, userdata, agent, data) {
  activity = userdata[0];
  center = userdata[1];
  agent endon(#"death");
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");

  if(isalive(agent)) {
    activity thread function_ab5e30fc49e7e86(agent);
    activity.numagents += 1;
  }
}

function function_e753903a81ddb43e(agent, center) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  agent endon(#"death");

  if(center) {
    agent setstealthstate("hunt");
    agent forcethreatupdate();
    agent.angles = center.angles;
  }
}

function function_ab5e30fc49e7e86(agent) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  agent waittill(#"death");
  self.numagents -= 1;
}

function function_4df701155e8126fa(attractor, zombie) {
  if(isDefined(zombie.var_bd22ba6c600a23a3)) {
    return false;
  }

  if(isDefined(zombie.enemy)) {
    return false;
  }

  if(isalive(zombie) && isDefined(attractor)) {
    zombie.var_aeba340c898b16db = 1;
    zombie.attractor = attractor;
    return true;
  }

  return false;
}

function function_8106f0d394dba93c() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.targetvehicle endon(#"death");

  while(true) {
    wait 1;

    if(self.targetvehicle.health < self.targetvehicle.maxhealth / 4) {
      thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvepreciouscargoheavyda");
      break;
    }
  }
}

function function_d27264724f512efa() {
  level endon(#"game_ended");
  self endon(#"cargo_delivered");
  self.targetvehicle endon(#"death");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_8cf54a11b36b099a = 0;

  while(true) {
    if(isDefined(self.targetvehicle) && isDefined(self.targetvehicle.occupants)) {
      driver = vehicle_occupancy::get_driver(self.targetvehicle, 1);

      if(isDefined(driver)) {
        self.targetvehicle notify(#"hash_90c0d471c901c942");

        if(!arraycontains(self.playerparticipants, driver)) {
          function_53995ed9b5653fc4();
          return;
        } else if(!var_8cf54a11b36b099a) {
          namespace_20068dc888f24d36::function_894ac80e038636c5("wcpvepreccargdeliver");
          var_8cf54a11b36b099a = 1;
        }
      }
    }

    wait 1;
  }
}

function function_9c0070abe94f450f() {
  level endon(#"game_ended");
  self.targetvehicle endon(#"death");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_9eaddc66829ed9af = 0;
  var_590673e2ca0def9c = 40000;

  if(isDefined(self.end.radius)) {
    var_590673e2ca0def9c = self.end.radius * self.end.radius;
  }

  while(true) {
    wait 0.1;
    var_b25bbc176c93514 = distancesquared(self.targetvehicle.origin, self.end.origin) <= var_590673e2ca0def9c;

    if(var_b25bbc176c93514 && self.var_f4a8e02d94ead646) {
      if(self.targetvehicle.var_ebc1fba7906655b0) {
        namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.targetvehicle.var_ebc1fba7906655b0);
        self.targetvehicle.var_ebc1fba7906655b0 = undefined;
      }

      vehicle_occupancy::eject_all_occupants(self.targetvehicle);
      break;
    }
  }

  waitframe();
  self notify(#"cargo_delivered");
}

function function_eb150e7a907fc21f(activityinstance) {
  self endon(#"death");
  self endon(#"flyaway");
  self.guardvehicle = undefined;
  var_8d8a136092f7362d = 40;
  firerate = 0.125;

  while(true) {
    players = activityinstance.playerparticipants;

    if(players) {
      foreach(player in players) {
        if(player::isaliveandnotinlaststand(player)) {
          results = trace::ray_trace(self.origin, player.origin, [self, self.turret, self.var_795c9a23417e649c, self.var_bf973a4d1cadadc9, self.guardvehicle]);

          if(distance(results["position"], player.origin) < 100) {
            if(namespace_cf9a4f547edbca10::function_43ac45f2bf4fe748(player.origin)) {
              shots = 0;
              accumulatedtime = 0;
              totaltime = 0;
              self.turret.targetent.origin = player.origin;

              while(shots < var_8d8a136092f7362d && player::isaliveandnotinlaststand(player)) {
                if(totaltime > 5) {
                  break;
                }

                if(self.health <= 0) {
                  return;
                }

                self setlookatent(player);

                if(namespace_cf9a4f547edbca10::function_43ac45f2bf4fe748(player.origin)) {
                  results = trace::ray_trace(self.origin, player.origin, [self, self.turret, self.var_795c9a23417e649c, self.var_bf973a4d1cadadc9, self.guardvehicle]);

                  if(distance(results["position"], player.origin) < 100) {
                    self.turret.targetent.origin = player.origin;

                    if(self.turret turretcantarget(self.turret.targetent.origin)) {
                      self.turret snaptotargetentity(self.turret.targetent);
                    }

                    accumulatedtime += level.framedurationseconds;

                    while(accumulatedtime > 0) {
                      accumulatedtime -= firerate;
                      self.turret shootturret();
                      shots++;
                    }
                  }
                }

                totaltime += level.framedurationseconds;
                waitframe();
              }

              wait 3;
            }
          }

          break;
        }
      }

      waitframe();
    }
  }
}

function private function_99e7cf90c59368fe(currenthealth, maxhealth) {
  percentagecomplete = currenthealth / maxhealth * 100;
  var_4168e1b0a662402e = clamp(percentagecomplete, 0, 100);
  var_4168e1b0a662402e = int(var_4168e1b0a662402e);
  namespace_b451b5202140ccde::function_572260f3b30f1e52(1, var_4168e1b0a662402e, 100, self.playerparticipants);
}

function private function_cd573ddaafcb5653() {
  start_health = self.var_56205fc45af46c07.health;
  function_99e7cf90c59368fe(start_health, start_health);

  while(true) {
    msg = self.var_56205fc45af46c07 utility::waittill_any_return("damage", "death", "explode", "crashing");
    function_99e7cf90c59368fe(self.var_56205fc45af46c07.health, start_health);

    if(msg != "damage") {
      return;
    }
  }
}

function function_f6864b43200e8768() {
  level endon(#"game_ended");
  self.targetvehicle endon(#"death");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  namespace_b451b5202140ccde::function_724ff866fa7fb742("REV_OB_CONTRACT_PRECIOUS_CARGO_DESTROY_CHASING_VEHICLE");
  namespace_b451b5202140ccde::function_33c02efd4a127b9e(0, self.playerparticipants);
  childthread function_cd573ddaafcb5653();
  self.var_56205fc45af46c07 waittill(#"death");
  namespace_b451b5202140ccde::function_33c02efd4a127b9e(1, self.playerparticipants);
  assert(!self.var_21fb6576cbe2a679);
  self.var_21fb6576cbe2a679 = namespace_d7fa4530141146a5::function_de87bf7072515cd3("ob_precious_cargo_end_point_marker", 0, 1);
  objidpoolmanager::update_objective_position(self.var_21fb6576cbe2a679, self.end.origin);
  objidpoolmanager::function_b525bee82d7796da(self.var_21fb6576cbe2a679, &"sat_ob_activities/objective_extraction_point");
  self.targetvehicle.var_f5cb4dd2e863ee9c = 0;

  foreach(player in self.playerparticipants) {
    if(arraycontains(self.targetvehicle.occupants, player)) {
      objidpoolmanager::objective_playermask_hidefrom(self.targetvehicle.var_ebc1fba7906655b0, player);
      continue;
    }

    objidpoolmanager::objective_playermask_addshowplayer(self.targetvehicle.var_ebc1fba7906655b0, player);
  }
}

function function_6960c78676d73a75() {
  var_e3178798293db6f4 = utility::getStructArray("agent_camp", "targetname");
  self.var_1f52d9d308723a1c = [];

  if(var_e3178798293db6f4) {
    foreach(CAMP in var_e3178798293db6f4) {
      var_4764b4b3131cd907 = string(self.targetvehicle.var_ebc1fba7906655b0) + CAMP.targetname + "_" + CAMP.script_noteworthy;
      function_1c4c7ef874191be2(var_4764b4b3131cd907, CAMP.origin, 3000, 1);
      self.var_1f52d9d308723a1c[self.var_1f52d9d308723a1c.size] = var_4764b4b3131cd907;
    }
  }
}

function function_ff10e052bbd1394() {
  if(isDefined(self.var_9b2be84fba65ec74)) {
    function_71799ce2c69ce5a9(self.var_9b2be84fba65ec74);
  }
}

function function_f2aba199d27cee91() {
  self endon(#"activity_ended");
  msg = self.varianttag + "_setup_cover";
  level notify(msg);
  var_edd0cb6e9ee724e9 = "cargo_cover_" + self.varianttag;
  function_a315cc5d1dee425a(var_edd0cb6e9ee724e9);
}

function function_a315cc5d1dee425a(var_ffa9ec4fe50962c4, var_f2e5e4db54322ef6) {
  var_9619e4874be30e30 = utility::getStructArray(var_ffa9ec4fe50962c4, "targetname");

  if(var_9619e4874be30e30.size == 0) {
    return var_9619e4874be30e30;
  }

  self.var_2031c2a8a1e2e14c = var_9619e4874be30e30;
  thread function_56b5a3f3b79c11a3(var_f2e5e4db54322ef6);
}

function function_56b5a3f3b79c11a3(var_f2e5e4db54322ef6) {
  self endon(#"activity_ended");
  self.var_da9112fb5199f4a2 = [];

  while(self.var_2031c2a8a1e2e14c.size > 0) {
    var_1a92cc9f15bf3d19 = [];

    foreach(cover in self.var_2031c2a8a1e2e14c) {
      foreach(player in level.players) {
        cansee = player trace::can_see_origin(cover.origin + (0, 0, 50), undefined, undefined, undefined, 0);

        if(cansee) {
          var_1a92cc9f15bf3d19[var_1a92cc9f15bf3d19.size] = cover;
          break;
        }
      }
    }

    var_33893eb2184a009f = arrayremove(self.var_2031c2a8a1e2e14c, var_1a92cc9f15bf3d19);
    namespace_b5d6686c7416637::function_ae8fc52786f384b7(var_33893eb2184a009f, var_f2e5e4db54322ef6);
    self.var_da9112fb5199f4a2 = arraycombine(self.var_da9112fb5199f4a2, var_33893eb2184a009f);
    self.var_2031c2a8a1e2e14c = var_1a92cc9f15bf3d19;
    wait 3;
  }

  waitframe();
  namespace_20068dc888f24d36::function_32cfd42b1e17145d();
}

function function_3604220db3a0a0cf(var_da9112fb5199f4a2, activity_instance) {
  level endon(#"game_end");
  msg = activity_instance.varianttag + "_setup_cover";
  level endon(msg);

  if(var_da9112fb5199f4a2.size) {
    while(var_da9112fb5199f4a2.size > 0) {
      var_1a92cc9f15bf3d19 = [];

      foreach(cover in var_da9112fb5199f4a2) {
        foreach(player in level.players) {
          cansee = player trace::can_see_origin(cover.origin + (0, 0, 50), undefined, undefined, undefined, 0);
          inrange = distancesquared(player.origin, cover.origin) < 25000000;

          if(cansee || inrange) {
            var_1a92cc9f15bf3d19[var_1a92cc9f15bf3d19.size] = cover;
            break;
          }
        }
      }

      var_33893eb2184a009f = arrayremove(var_da9112fb5199f4a2, var_1a92cc9f15bf3d19);
      namespace_b5d6686c7416637::function_3604220db3a0a0cf(var_33893eb2184a009f);
      var_da9112fb5199f4a2 = var_1a92cc9f15bf3d19;
      wait 3;
    }
  }
}

function function_d99c3d25ec4c8974(activityinstance) {
  self endon(#"death");
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  var_6faf532ba54370ae = activityinstance.var_24bfbee1af3220e3;
  nodeindex = getvehiclenodeindex(var_6faf532ba54370ae.targetname, #targetname);

  if(isDefined(self)) {
    self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(activityinstance.var_89beb560ea6582d0));
    self.p2p_speed = activityinstance.var_89beb560ea6582d0;
    self function_eb88c4e66edbc855("path", "radiantId", nodeindex);
    self vehicle_turnengineon();
    thread function_b5e9532f9f9d07c2(var_6faf532ba54370ae, activityinstance);
  }
}

function function_b5e9532f9f9d07c2(node, activityinstance) {
  assert(isDefined(node) || isDefined(self.attachedpath), "<dev string:x14d>");
  self notify(#"newpath");

  if(isDefined(node)) {
    self.attachedpath = node;
  }

  pathstart = self.attachedpath;
  self.currentnode = self.attachedpath;

  if(!isDefined(pathstart)) {
    return;
  }

  self endon(#"newpath");
  self endon(#"death");
  activityinstance endon(#"precious_cargo_reach_goal");
  pathpoint = pathstart;
  lastpoint = undefined;
  nextpoint = pathstart;
  get_func = vehicle_paths::get_path_getfunc(pathstart);
  dist_sq = 40000;

  while(isDefined(nextpoint)) {
    if(!isstruct(nextpoint)) {
      vehicle_paths::node_wait(nextpoint, lastpoint, get_func);
    } else {
      vehicle_paths::struct_wait(nextpoint, lastpoint, dist_sq);
    }

    if(!isDefined(self)) {
      return;
    }

    vehicle_paths::trigger_process_node(nextpoint);
    self.currentnode = nextpoint;

    if(!isDefined(self)) {
      return;
    }

    lastpoint = nextpoint;
    nextpoint = get_nextpoint(get_func, nextpoint);

    if(!isDefined(nextpoint)) {
      nextpoint = lastpoint;
      break;
    }
  }

  activityinstance notify(#"precious_cargo_reach_goal");
}

function private function_baf97f43dcf03e72() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"unloaded");
  self endon(#"precious_cargo_stuck");
  self waittill(#"precious_cargo_reach_goal");

  foreach(vehicle in self.var_a0646ea679e6a7ef) {
    vehicle notify(#"reached_dynamic_path_end");
    vehicle thread function_bfe8c35fbb6bc63c(self);
  }
}

function private get_nextpoint(get_func, point) {
  if(isstring(self.veh_pathdir) && self.veh_pathdir == "reverse") {
    return point.prevpoint;
  } else if(!point.target) {
    return;
  }

  next_point = [[get_func]](point);

  if(!isDefined(next_point)) {
    assertmsg("<dev string:x172>" + point.origin);
  }

  return next_point;
}

function function_cd5847b7b71c2db3(speed, var_35239c52dcbd4b1d = 1) {
  if(var_35239c52dcbd4b1d == 1) {
    vehicles = self.var_4b022c263b60c3d2;
  } else {
    vehicles = self.var_a0646ea679e6a7ef;
  }

  foreach(vehicle in vehicles) {
    self.var_89beb560ea6582d0 = speed;

    if(vehicle hascomponent("p2p")) {
      vehicle function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(speed));
      vehicle.p2p_speed = speed;
      continue;
    }

    vehicle vehicle_setspeed(speed);
  }
}

function private function_e94532ee2156b562(activityinstance) {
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
  function_bfe8c35fbb6bc63c(activityinstance);
}

function private function_169d636eb13de865() {
  var_22f2ba557caf1adf = self.var_a0646ea679e6a7ef;
  self.var_b472256ca5164546 = 1;

  if(getdvarint(@ "hash_959bc8918394ee37", 0)) {
    debugstar(self.targetvehicle.origin, (1, 1, 1), 2000, "<dev string:x1c6>" + self.var_e75951904f05551f, 1);
  }

  if(self.var_e75951904f05551f == "intercept_pit") {
    var_4fd5817efcea9acc = randomfloatrange(level.framedurationseconds, 0.5);
    wait var_4fd5817efcea9acc;
    self.targetvehicle notify(#"engage");
    self.targetvehicle thread function_bfe8c35fbb6bc63c(self, randomfloatrange(1, 2));
  }

  foreach(vehicle in var_22f2ba557caf1adf) {
    if(!vehicle.var_a5f34fcc4fb8b328) {
      vehicle notify(#"engage");
      vehicle thread function_e94532ee2156b562(self);
    }

    n_wait = randomfloatrange(0.5, 1.1);
    wait n_wait;
  }
}

function function_9ea59fa73c0eb978() {
  foreach(rider in self.riders) {
    if(!utility::is_dead_or_dying(rider)) {
      rider thread namespace_20068dc888f24d36::function_798aace978e876b();
      turret = rider getturret();

      if(isDefined(turret)) {
        if(utility::flag("stealth_enabled") && isDefined(rider.stealth) && rider.stealth_enabled) {
          rider setstealthstate("combat");
        }
      } else {
        if(!isDefined(rider.vehicle_position) && isDefined(rider.script_startingposition)) {
          rider.vehicle_position = rider.script_startingposition;
        }

        if(isDefined(rider.vehicle_position)) {
          rider thread function_5d73206d6d0c0fa4(self.origin);
          thread vehicle_aianim::guy_unload(rider, rider.vehicle_position);
        }
      }

      n_wait = randomfloatrange(0.2, 0.3);
      wait n_wait;
    }
  }
}

function private function_bfe8c35fbb6bc63c(activityinstance, time_to_wait) {
  self endon(#"death");

  if(self.var_a5f34fcc4fb8b328) {
    return;
  }

  self.var_a5f34fcc4fb8b328 = 1;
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

  if(activityinstance.var_e814baa69305ee8a) {
    activityinstance.var_e814baa69305ee8a.vehicles = arrayremove(activityinstance.var_e814baa69305ee8a.vehicles, self);
  }

  self vehphys_parkingbrake(1);

  if(time_to_wait) {
    wait time_to_wait;
  } else {
    waitframe();
  }

  if(self.riders.size) {
    if(activityinstance.var_8c0b9efa3145cbb4) {
      function_64ac8c4e752f4dca(self.var_7cb62ed461d8c370, 1);
      activityinstance namespace_76de21d55cf80789::function_1010ba035d94f9f1(self.var_7cb62ed461d8c370);
    }

    function_9ea59fa73c0eb978();
    self endon(#"death");
    utility::waittill_notify_or_timeout("unloaded", 8);
    namespace_fc551ddb42d30e0b::function_1135e2200e03c5c5();
    thread namespace_fc551ddb42d30e0b::function_8d8088d29dcb67a2();
  }

  self.var_1f9d76cca64c48f6 = undefined;
  utility::self_func("vehicleClearAnims");
  vehicle_occupancy::set_team(self, "neutral");
  self notify(#"hash_48ca9fee07d6215");
  activityinstance function_b7c1479decde7d2(self, 1);
  self vehicleclearanims();
  self vehphys_parkingbrake(0);
}

function function_62f5b4ce70e890c(activityinstance) {
  self endon(#"death");
  self endon(#"entitydeleted");

  if(self.var_a5f34fcc4fb8b328) {
    return;
  }

  self.var_a5f34fcc4fb8b328 = 1;
  var_d33b58f599abbbbe = 0;

  if(self.script_index == activityinstance.var_4b022c263b60c3d2.size - 1) {
    var_d33b58f599abbbbe = 1;
  }

  crash_speed = activityinstance.slowspeed;
  var_b363a8cdd38c8d76 = 192;

  iprintln("<dev string:x1d5>");

  var_8c8c13c3c3a794e1 = randomfloatrange(10, 20);
  var_21de78005a63c185 = utility::cointoss() ? -1 * var_8c8c13c3c3a794e1 : var_8c8c13c3c3a794e1;
  var_287dd1eda5e53859 = (var_b363a8cdd38c8d76, 0, 0);
  var_bfa40987498bbd16 = self.angles + (0, var_21de78005a63c185, 0);
  var_84fbfb33b1b6b884 = self.origin + rotatevector(var_287dd1eda5e53859, var_bfa40987498bbd16);
  var_84fbfb33b1b6b884 = getgroundposition(var_84fbfb33b1b6b884, 128);
  self notify(#"hash_89cb3aad9261cf8a");
  self stoppath();
  self removecomponent("path");

  if(activityinstance.var_e814baa69305ee8a) {
    activityinstance.var_e814baa69305ee8a.vehicles = arrayremove(activityinstance.var_e814baa69305ee8a.vehicles, self);
  }

  waitframe();
  self function_eb88c4e66edbc855("p2p", "throttleSpeedFarBelow", 1);
  self function_eb88c4e66edbc855("p2p", "throttleSpeedFarAbove", 4);
  self function_eb88c4e66edbc855("p2p", "automaticFast", 1);
  self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(crash_speed));
  self function_eb88c4e66edbc855("p2p", "goalPoint", var_84fbfb33b1b6b884);
  self function_eb88c4e66edbc855("p2p", "goalThreshold", 50);
  self function_eb88c4e66edbc855("p2p", "brakeAtGoal", 1);
  utility::waittill_any_timeout(5, "goal", "near_goal", "path_blocked");
  self removecomponent("p2p");
  waitframe();
  activityinstance notify(#"vehicle_down");

  if(self.riders.size) {
    if(activityinstance.var_8c0b9efa3145cbb4) {
      function_64ac8c4e752f4dca(self.var_7cb62ed461d8c370, 1);
      activityinstance namespace_76de21d55cf80789::function_1010ba035d94f9f1(self.var_7cb62ed461d8c370);
    }

    function_9ea59fa73c0eb978();
    self endon(#"death");
    utility::waittill_notify_or_timeout("unloaded", 8);
    namespace_fc551ddb42d30e0b::function_1135e2200e03c5c5();
    thread namespace_fc551ddb42d30e0b::function_8d8088d29dcb67a2();
  }

  utility::self_func("vehicleClearAnims");
  vehicle_occupancy::set_team(self, "neutral");
  self notify(#"hash_48ca9fee07d6215");
  activityinstance function_b7c1479decde7d2(self, 1);
}

function function_5d73206d6d0c0fa4(var_465b20e0d8be9bfd) {
  self endon(#"death");
  self waittill(#"unload");

  if(utility::flag("stealth_enabled") && isDefined(self.stealth) && self.stealth_enabled) {
    self setstealthstate("combat");
  }

  self setgoalpos(var_465b20e0d8be9bfd, 750);
}

function function_64270a334c6a4029(var_afb0543ba7f72289, objectivezoffset) {
  self.targetvehicle.var_ebc1fba7906655b0 = namespace_d7fa4530141146a5::function_de87bf7072515cd3(var_afb0543ba7f72289 ?? "ob_precious_cargo_end_point_marker", 0, 1);

  if(!var_afb0543ba7f72289) {
    objidpoolmanager::function_b525bee82d7796da(self.targetvehicle.var_ebc1fba7906655b0, &"sat_ob_activities/objective_cargo_vehicle");
  } else {
    objidpoolmanager::function_b525bee82d7796da(self.targetvehicle.var_ebc1fba7906655b0, &"sat_ob_activities/objective_supply_truck");
  }

  objidpoolmanager::update_objective_onentity(self.targetvehicle.var_ebc1fba7906655b0, self.targetvehicle);

  if(objectivezoffset) {
    objidpoolmanager::update_objective_setzoffset(self.targetvehicle.var_ebc1fba7906655b0, objectivezoffset);
  }
}

function function_4e6fda26f9b30aa2(var_8c953eb201608663, shouldping, var_afb0543ba7f72289, objectivezoffset) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  wait 2.4;
  thread function_64270a334c6a4029(var_afb0543ba7f72289, objectivezoffset);

  if(isDefined(var_8c953eb201608663) && shouldping) {
    wait 2;
    var_8c953eb201608663 calloutmarkerping::function_5d7b7302e94b97c2(self.targetvehicle.var_ebc1fba7906655b0, self.targetvehicle.origin + (0, 0, 60));
  }
}

function function_80d66fe79213cedd() {
  self.var_21fb6576cbe2a679 = namespace_d7fa4530141146a5::function_de87bf7072515cd3("ob_precious_cargo_end_point_marker", 0, 1);
  objidpoolmanager::update_objective_onentity(self.var_21fb6576cbe2a679, self.targetvehicle);
  objidpoolmanager::update_objective_setzoffset(self.var_21fb6576cbe2a679, 150);
  objidpoolmanager::function_b525bee82d7796da(self.var_21fb6576cbe2a679, &"sat_ob_activities/objective_cargo_vehicle");
}

function function_1277462f658ec78e(var_8c953eb201608663, shouldping) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  wait 2.4;
  thread function_80d66fe79213cedd();

  if(isDefined(var_8c953eb201608663) && shouldping) {
    wait 2;
    var_8c953eb201608663 calloutmarkerping::function_5d7b7302e94b97c2(self.var_21fb6576cbe2a679, self.targetvehicle.origin + (0, 0, 60));
  }
}

function function_6acb71990a57a368() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.targetvehicle endon(#"hash_832af53d22232490");

  while(true) {
    if(!self.var_4b022c263b60c3d2) {
      wait 1;
      continue;
    }

    if(self.var_9b2be84fba65ec74) {
      function_71799ce2c69ce5a9(self.var_9b2be84fba65ec74);
    }

    self.var_2e50e339b711ff20 = activity_instance_common::function_776ee11e7acc64a5(self);
    self.var_9b2be84fba65ec74 = "precious_cargo_center" + string(self.var_21fb6576cbe2a679);
    function_1c4c7ef874191be2(self.var_9b2be84fba65ec74, self.var_2e50e339b711ff20, 3000, 1);
    wait 3;
  }
}

function function_f1eb3689129b0cfd() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.targetvehicle endon(#"hash_832af53d22232490");

  if(!getdvarint(@ "hash_8148f523096c4aa2", 0)) {
    return;
  }

  while(true) {
    end = function_c1f0a3e9ac3cd880(self.targetvehicle.origin);
    assert(isDefined(end), "<dev string:x1e8>" + self.targetvehicle.origin);
    waitframe();
  }
}

# /