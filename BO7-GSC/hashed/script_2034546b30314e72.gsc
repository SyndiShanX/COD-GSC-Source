/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2034546b30314e72.gsc
**********************************************/

#using script_1284b3cfbb3c5dff;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_53c2c322b3861114;
#using scripts\mp\loot\common_cache.gsc;
#using script_6c127c3e52a25f42;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\activities\ob_activity_vo_utility;

#namespace namespace_6644d1f9695489a4;

function private autoexec __init__system__() {
  system::register(#"hash_c8ce6556ae416f21", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_ROADSIDE_ASSISTANCE", &function_c62e44bdac9b84e3);
}

function function_c62e44bdac9b84e3() {
  activity_common::function_944074f3079c1d4e("REV_OB_ROADSIDE_ASSISTANCE", 0, &function_d14fff68028722e6);
  activity_common::function_944074f3079c1d4e("REV_OB_ROADSIDE_ASSISTANCE", 1, &function_3ff6e2e86fc5d86e);
  activity_common::function_944074f3079c1d4e("REV_OB_ROADSIDE_ASSISTANCE", 2, &function_b57920b1155d8eeb);
  activity_common::function_944074f3079c1d4e("REV_OB_ROADSIDE_ASSISTANCE", 3, &function_3e455fdae3f43b95);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_a3ae15899ef347c0, "REV_OB_ROADSIDE_ASSISTANCE");
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_d2227f455035385e, "REV_OB_ROADSIDE_ASSISTANCE");
  level._effect["vfx_sat_ob_gameplay_wc_core_vehicle_dmg_cargo_truck_smokestack"] = loadfxasset("vfx_sat_ob_gameplay_wc_core_vehicle_dmg_cargo_truck_smokestack");
  level._effect["vfx_sat_ob_gameplay_crate_destr"] = loadfxasset("vfx_sat_ob_gameplay_crate_destr");
}

function function_d14fff68028722e6() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  activity_instance.var_4555610f800bc20b = ["karm", "mars"];
  activity_instance.var_96d684e0d0653bca = 0;
  activity_instance.vehicle = function_51a2d45ce28c265e(var_91c91f4a631c481d);
  activity_instance.var_735604f6286e0e53 = [];
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function function_3ff6e2e86fc5d86e() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_671b55344bb0546d = function_1abaa02e25f7a286();
  activity_instance function_46e3851a32ddbf16();

  activity_instance thread debug_draw();
  activity_instance thread function_8eeb50e8ea4082ae("<dev string:x24>");
}

function function_b57920b1155d8eeb() {
  activity_instance = self;
  activity_succeeded = activity_instance_common::function_6bb0be4a3940d6e3(activity_instance);
  player_list = activity_instance_common::function_4225efca86f0dea9(activity_instance);
  thread function_eb3b31bfffc00b69(activity_instance, activity_succeeded, player_list);

  if(!self.var_a00973572e64 && self.vehicle && !self.vehicle vehicle_damage::function_b06b0d26ac291477()) {
    function_92c3ea82925a500f();

    if(self.vehicle.var_c11aa07698098fc2 && !self.vehicle.var_c11aa07698098fc2.looted) {
      self.vehicle.var_c11aa07698098fc2 function_7653c765b6c7b815();
    }
  }

  if(!isDefined(activity_succeeded)) {
    activity_succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);
  }

  thread function_8eeb50e8ea4082ae("<dev string:x35>" + (istrue(activity_succeeded) ? "<dev string:x3f>" : "<dev string:x49>"));
}

function function_eb3b31bfffc00b69(activity_instance, success, players) {
  level endon(#"game_ended");

  if(!success) {
    wait 1.5;
  }

  foreach(player in players) {
    if(success) {
      thread namespace_e81a4357e5094976::function_639b0047db8aec67(self, "roadside_assistance_success", [player]);
      continue;
    }

    thread namespace_e81a4357e5094976::function_639b0047db8aec67(self, "roadside_assistance_fail", [player]);
  }
}

function function_3e455fdae3f43b95() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  function_8bb06ea3d7b58bc3();
}

function function_a3ae15899ef347c0(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  ob_activity_definition_utils::function_f23bdcfc447427ae(player_list, 0, 1);
  function_4972e69c3d362e81();
  function_a11ef51bce0e2320(self, player_list);
}

function function_d2227f455035385e(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  thread namespace_e81a4357e5094976::function_639b0047db8aec67(self, "roadside_assistance_brief", player_list);
}

function private function_51a2d45ce28c265e(var_91c91f4a631c481d) {
  var_570f637bd5582f4b = utility::getStructArray(self.varianttag + "_vehicle", "targetname");
  var_fa03aab8480fdb3b = utility::getStructArray(self.varianttag + "_cargo", "targetname");
  assert(var_570f637bd5582f4b.size <= 1 && var_fa03aab8480fdb3b.size <= 1);

  if(var_570f637bd5582f4b.size > 0) {
    var_465b20e0d8be9bfd = var_570f637bd5582f4b[0].origin;
    var_79858549043f6653 = var_570f637bd5582f4b[0].angles;
  } else {
    var_465b20e0d8be9bfd = activity_instance_common::function_776ee11e7acc64a5(self);
    var_79858549043f6653 = (0, 0, 0);
  }

  var_7b4c86496dc7d3ed = var_465b20e0d8be9bfd + (-60, 0, 77);
  var_d54ffc7fc9f84043 = combineangles(var_79858549043f6653, (0, 90, 0));

  if(var_fa03aab8480fdb3b.size > 0) {
    var_7b4c86496dc7d3ed = var_fa03aab8480fdb3b[0].origin;
    var_d54ffc7fc9f84043 = var_fa03aab8480fdb3b[0].angles;
  }

  vehicle_ref = var_91c91f4a631c481d.vehicleref ?? "veh_sat_medium_truck_mg_mp";
  spawndata = spawnStruct();
  spawndata.origin = var_465b20e0d8be9bfd;
  spawndata.angles = var_79858549043f6653;
  faildata = spawnStruct();
  vehicle = namespace_10644456bd81b45c::function_5ff6eedd0b208f48(vehicle_ref, spawndata, faildata);
  vehicle.var_1f9d76cca64c48f6 = 1;
  vehicle_occupancy::set_team(vehicle, "team_hundred_ninety");
  vehicle_interact::allow_use(vehicle, 0);
  vehicle setscriptablepartstate(#"single", #"hash_b85b5550258f1310");
  vehicle.var_abb8daad06a77cab = function_6c3f91273371d5c9(vehicle);
  vehicle.var_c11aa07698098fc2 = function_85375abb5a43d2b0(vehicle, var_7b4c86496dc7d3ed, var_d54ffc7fc9f84043);
  vehicle.var_d17d7176fa6477c9 = var_91c91f4a631c481d.var_86f5b66c96f3e141 ?? 120;
  vehicle function_5459898ab70d64d7();
  vehicle thread vehicle_death_watcher(self);
  vehicle.var_c11aa07698098fc2 thread function_cda6562900e0d552(self, vehicle.var_c11aa07698098fc2, vehicle);
  return vehicle;
}

function private vehicle_death_watcher(activity_instance) {
  if(!isDefined(activity_instance)) {
    return;
  }

  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self endon(#"entitydeleted");
  self waittill(#"death");

  if(isDefined(activity_instance) && activity_instance_common::getactivitystate(activity_instance) == "Active") {
    activity_instance_common::endactivity(activity_instance, 0);
  }
}

function private function_cda6562900e0d552(activity_instance, cargo, vehicle) {
  level endon(#"game_ended");
  cargo endon(#"entitydeleted");
  vehicle waittill(#"death");
  playFX(utility::getfx("vfx_sat_ob_gameplay_crate_destr"), cargo.origin);
  cargo freescriptable();
}

function private function_6c3f91273371d5c9(vehicle) {
  if(!isDefined(vehicle)) {
    return;
  }

  smoke = spawnscriptable("sat_ob_activity_roadside_assistance_vehicle_smoke", vehicle.origin);
  smoke utility::scriptable_setparententity(vehicle);
  smoke setscriptablepartstate(#"smoke", #"on", 0);
  return smoke;
}

function private function_85375abb5a43d2b0(vehicle, origin, angles) {
  if(!isDefined(vehicle)) {
    return;
  }

  var_4319d0955a2b5694 = getgroundposition(origin, 32);
  var_c11aa07698098fc2 = common_cache::function_9bc018c1b8aad720(#"activity_roadside_assistance", var_4319d0955a2b5694, angles);
  var_c11aa07698098fc2.contents = [];
  var_c11aa07698098fc2.var_6e39895e14c70e34 = &function_1dbe7e2c6cc8f214;
  var_c11aa07698098fc2.activity_instance = self;
  return var_c11aa07698098fc2;
}

function private function_3e6b0d231d8abef5(player, position) {
  var_6c6bb39840cbed96 = undefined;

  if(utility::issharedfuncdefined(#"hash_ffee3e5d5e51da13", #"hash_b5deae02f491843f")) {
    var_6c6bb39840cbed96 = utility::callsharedfunc(#"hash_ffee3e5d5e51da13", #"hash_b5deae02f491843f", player, position);
  } else {
    var_6c6bb39840cbed96 = namespace_20068dc888f24d36::function_11635f111a5a5ae3(position);
  }

  return var_6c6bb39840cbed96;
}

function private function_d36c4558d8d6232(activity_instance, var_c11aa07698098fc2, player) {
  var_6c6bb39840cbed96 = function_3e6b0d231d8abef5(player, var_c11aa07698098fc2.origin);

  if(!var_6c6bb39840cbed96) {
    assertmsg("<dev string:x50>");
  }

  var_e7476cf4916b5a8 = getscriptbundlefieldvalues("itemspawnzonedef:" + var_6c6bb39840cbed96, [#"hash_32a95aa45b53f917"]);

  foreach(entry in var_e7476cf4916b5a8.var_a72bc938c97bce90) {
    if(entry.scriptkey == #"activity_roadside_assistance") {
      assert(entry.cacheitemspawnentry, "<dev string:x81>");
      common_cache::function_a136b84fc5c0dfab(var_c11aa07698098fc2, hashcat(%"itemspawnlist:", entry.itemspawnlist), entry.var_71cdf4b87112e3c1, 1);
    }
  }
}

function private function_1dbe7e2c6cc8f214(instance, player) {
  activity_instance = instance.activity_instance;

  if(isDefined(activity_instance) && activity_instance_common::getactivitystate(activity_instance) == "Active") {
    namespace_9085ae059032a84f::updateprogress(1, activity_instance);
    activity_participation::function_bc67362dace4370c(activity_instance, player, "PlayerJoinedInteract");
    function_d36c4558d8d6232(activity_instance, instance, player);
    instance.looted = 1;
    activity_instance function_4972e69c3d362e81();
    activity_instance_common::endactivity(activity_instance, 1);
  }
}

function private function_1abaa02e25f7a286() {
  self.var_2e101d9bcea22fa7 = [];
  self.guards = [];
  var_671b55344bb0546d = namespace_76de21d55cf80789::function_92b671064b0b1ce2(self.varianttag + "_enc_vol", 1, 1, 1, 2);
  namespace_76de21d55cf80789::function_52d1342183200a8f(var_671b55344bb0546d, &function_a6a78a7e4f736a9b, self);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(var_671b55344bb0546d, &function_ded9ce81ba97ddd3, self);
  return var_671b55344bb0546d;
}

function private function_ded9ce81ba97ddd3(requestid, activity_instance) {
  activity_instance endon(#"instance_destroyed");
  self endon(#"activity_ended");
  level endon(#"game_ended");
  var_41f9287c4987add7 = function_9b649316adcccbaa(requestid);
  guards = var_41f9287c4987add7.ai;

  foreach(guard in guards) {
    guard function_fa32376aaa88a7a2(activity_instance_common::function_776ee11e7acc64a5(activity_instance), 1181.1);
  }
}

function private function_a6a78a7e4f736a9b(requestid, userdata, agent, data) {
  activity_instance = userdata;
  activity_instance.guards = arraycombineunique(activity_instance.guards, [agent]);
  activity_instance notify(#"hash_83193a92a418bfb6");

  if(isDefined(agent)) {
    agent.var_88af750d8cd349c1 = 1;
    agent thread function_1184307b2e8e8939(activity_instance);
  }
}

function private function_1184307b2e8e8939(activity_instance) {
  if(!isDefined(activity_instance)) {
    return;
  }

  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  childthread function_30d42906618981e7(activity_instance);
  childthread function_84c0f1d347ad70e5(activity_instance);
  childthread function_c3dd92524980b6d1(activity_instance);
}

function private function_30d42906618981e7(activity_instance) {
  self endon(#"death");

  while(true) {
    self waittill(#"stealth_combat", attacker);

    if(isPlayer(attacker)) {
      activity_participation::function_bc67362dace4370c(activity_instance, attacker);
    }

    activity_instance function_bab4623f8ab9d5f6(self);
  }
}

function private function_84c0f1d347ad70e5(activity_instance) {
  self endon(#"death");

  while(true) {
    self waittill(#"stealth_combat_exited");
    activity_instance function_5a363187d6f327a0(self);
  }
}

function private function_c3dd92524980b6d1(activity_instance) {
  self waittill(#"death", attacker);
  activity_instance function_5a363187d6f327a0(self);

  if(isPlayer(attacker)) {
    activity_participation::function_bc67362dace4370c(activity_instance, attacker);
  }

  if(isPlayer(attacker) && isDefined(activity_instance) && !activity_instance.var_a0fd0f6a1fa38c07) {
    activity_instance.var_a0fd0f6a1fa38c07 = 1;
    activity_instance function_4972e69c3d362e81();
  }

  if(arraycontains(activity_instance.guards, self)) {
    activity_instance.guards = arrayremove(activity_instance.guards, self);
  }

  if(activity_instance.guards.size == 2 && activity_instance.var_96d684e0d0653bca == 0) {
    namespace_e81a4357e5094976::function_639b0047db8aec67(activity_instance, "roadside_assistance_enemies");
    activity_instance.var_96d684e0d0653bca = 1;
  }
}

function private function_bab4623f8ab9d5f6(guard) {
  if(!isDefined(guard)) {
    return;
  }

  self.var_2e101d9bcea22fa7 = arraycombineunique(self.var_2e101d9bcea22fa7, [guard]);
  function_4972e69c3d362e81();
}

function private function_5a363187d6f327a0(guard) {
  if(!isDefined(guard)) {
    return;
  }

  if(arraycontains(self.var_2e101d9bcea22fa7, guard)) {
    self.var_2e101d9bcea22fa7 = arrayremove(self.var_2e101d9bcea22fa7, guard);
  }
}

function private function_46e3851a32ddbf16() {
  activity_instance = self;
  var_246539b146a42ca8 = utility::getStructArray(activity_instance.varianttag + "_bot_spawn", "targetname");
  activity_instance.var_735604f6286e0e53 = namespace_299913de46d0a77::function_a02051276eee66cf(var_246539b146a42ca8, "activate");
}

function private function_4972e69c3d362e81() {
  if(function_2baf0d7ac1e0e8a8()) {
    function_92c3ea82925a500f();

    if(self.var_735604f6286e0e53 && isarray(self.var_735604f6286e0e53)) {
      foreach(bot in self.var_735604f6286e0e53) {
        bot notify(#"activate");

        if(!bot isincombat()) {
          bot aieventlistenerevent("gunshot", self.vehicle, self.vehicle.origin);
        }
      }
    }

    if(self.guards && isarray(self.guards)) {
      foreach(guard in self.guards) {
        if(!guard isincombat()) {
          guard aieventlistenerevent("gunshot", self.vehicle, self.vehicle.origin);
        }
      }
    }
  }
}

function private function_2baf0d7ac1e0e8a8() {
  if(!isDefined(self) || self.var_a00973572e64) {
    return false;
  }

  if(!isDefined(self.vehicle) || self.vehicle vehicle_damage::function_b06b0d26ac291477()) {
    return false;
  }

  if(activity_instance_common::getactivitystate(self) != "Active") {
    return false;
  }

  if(self.var_a0fd0f6a1fa38c07) {
    return true;
  }

  if(self.vehicle && self.vehicle.var_c11aa07698098fc2 && self.vehicle.var_c11aa07698098fc2.looted) {
    return true;
  }

  if(!isDefined(self.var_2e101d9bcea22fa7) || self.var_2e101d9bcea22fa7.size == 0) {
    return false;
  }

  return true;
}

function private function_92c3ea82925a500f() {
  vehicle = self.vehicle;

  if(isDefined(vehicle.var_abb8daad06a77cab)) {
    vehicle.var_abb8daad06a77cab freescriptable();
    playFXOnTag(utility::getfx("vfx_sat_ob_gameplay_wc_core_vehicle_dmg_cargo_truck_smokestack"), self.vehicle, "tag_origin");
  }

  var_ac16d72b892ec66 = vehicle_damage::function_8c4b44320250db18(vehicle);
  damage_amount = max(int(vehicle.health - var_ac16d72b892ec66), 0);

  if(damage_amount > 0) {
    vehicle dodamage(damage_amount, vehicle.origin, undefined, undefined, "MOD_CRUSH");
  }

  self.var_a00973572e64 = 1;
  thread function_5fcaa4da5c1ed3e2(vehicle);

  thread function_8eeb50e8ea4082ae("<dev string:x9c>");
}

function private function_5459898ab70d64d7() {
  vehicle = self.vehicle;

  if(!isDefined(vehicle)) {
    return;
  }

  var_ac16d72b892ec66 = vehicle_damage::function_a5c118b954f2ccba(vehicle);
  damage_amount = max(int(vehicle.health - var_ac16d72b892ec66), 0);

  if(damage_amount > 0) {
    vehicle dodamage(damage_amount, vehicle.origin, undefined, undefined, "MOD_CRUSH");
  }

  thread function_8eeb50e8ea4082ae("<dev string:xb8>");
}

function private function_8bb06ea3d7b58bc3() {
  thread namespace_76de21d55cf80789::function_ef590f5a067bcaf5();

  if(isDefined(self.vehicle) && isDefined(self.vehicle.var_abb8daad06a77cab)) {
    self.vehicle.var_abb8daad06a77cab freescriptable();
  }

  if(isDefined(self.var_671b55344bb0546d)) {
    function_b43716082f77e5e5(self.var_671b55344bb0546d);
  }
}

function private function_a11ef51bce0e2320(activity_instance, player_list) {
  thread namespace_e81a4357e5094976::function_639b0047db8aec67(self, "roadside_assistance_cargo", player_list);
}

function private function_5fcaa4da5c1ed3e2(vehicle) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level endon(#"game_ended");
  vehicle endon(#"death");
  var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  var_a036fd076e8a1455 = (var_91c91f4a631c481d.var_86f5b66c96f3e141 ?? 120) / 2;
  wait var_a036fd076e8a1455;
  thread namespace_e81a4357e5094976::function_639b0047db8aec67(self, "roadside_assistance_warning");
}

function private debug_draw() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_2aa33fbce658254b", 0)) {
      if(isDefined(self.vehicle)) {
        print3d(self.vehicle getcentroid() + (0, 0, 100), string(self.vehicle.health), (1, 1, 0), 1, 1, 1, 0);
      }
    }

    waitframe();
  }
}

function private function_8eeb50e8ea4082ae(text) {
  if(!getdvarint(@ "hash_2aa33fbce658254b", 0)) {
    return;
  }

  print3d(activity_instance_common::function_776ee11e7acc64a5(self) + (0, 0, 150), text, (1, 0, 0), 1, 1, 100, 1);
}

# /