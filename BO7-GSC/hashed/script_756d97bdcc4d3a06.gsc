/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_756d97bdcc4d3a06.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_2c67144a48009054;

function private autoexec __init__system__() {
  system::register(#"hash_cf0968878c1b5c87", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"bump_mushroom", #"create", &function_8bc7d5d5c9565b66);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"bump_mushroom", #"hash_8cebbcca8d2f6a77", &function_67b7b730c3deb945);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_bump_mushroom_hit", "evt_ztron_mushroom_bounce");
}

function function_67b7b730c3deb945() {
  if(!isDefined(level.ztron.var_9b6f9b0f3846ad94)) {
    return;
  }

  level.ztron.var_3a0f2eb4309a99ad = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("bump_mushroom");

  foreach(trap in traps) {
    function_8bc7d5d5c9565b66(trap);
  }
}

function function_8bc7d5d5c9565b66(trap, var_d8cb42de70d3ce43 = 0) {
  if(var_d8cb42de70d3ce43) {
    level.ztron.var_3a0f2eb4309a99ad[level.ztron.var_3a0f2eb4309a99ad.size] = trap;
    return;
  }

  function_4d711bee0c662534(trap);
}

function private function_4d711bee0c662534(trap, var_d8cb42de70d3ce43 = 0) {
  if(!isDefined(trap)) {
    return;
  }

  var_4d080f710fb8349e = trap function_31f494692c1b11c0("sat_zm_ztron_props_dark_aether_mushroom_01", trap.origin, trap.angles);
  trap.script_model = var_4d080f710fb8349e;
  trap.var_d8cb42de70d3ce43 = var_d8cb42de70d3ce43;
  return trap;
}

function private function_31f494692c1b11c0(model, origin, angles) {
  var_4d080f710fb8349e = utility::spawn_model(model, origin, angles);

  if(!isDefined(var_4d080f710fb8349e)) {
    return;
  }

  var_4d080f710fb8349e.var_2195964c8e7ab55e = "bump_mushroom";
  var_4d080f710fb8349e disconnectPaths();
  thread function_e538c9db824366cd(var_4d080f710fb8349e);
  return var_4d080f710fb8349e;
}

function private function_e538c9db824366cd(var_4d080f710fb8349e) {
  self notify(#"hash_571c45d7178a2692");
  self endon(#"hash_571c45d7178a2692");
  level endon(#"ztron_game_is_over");
  self endon(#"death", #"destroy_hazard");
  thread function_39ec2ecdeae1bea(var_4d080f710fb8349e);
  thread function_76b39cdfa87ea0(var_4d080f710fb8349e);
}

function private function_76b39cdfa87ea0(var_4d080f710fb8349e) {
  self notify(#"hash_dcee74d75967aac4");
  self endon(#"hash_dcee74d75967aac4");
  self endon(#"death", #"destroy_hazard");
  var_4d080f710fb8349e.offset = (0, 0, 176);
  var_4d080f710fb8349e.trigger = spawn("trigger_radius", self.origin + var_4d080f710fb8349e.offset, 0, 144, 64);
  var_4d080f710fb8349e.trigger.owner = var_4d080f710fb8349e;
  var_4d080f710fb8349e.script_noteworthy = "hazard_mushroom";

  if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
    var_4d080f710fb8349e.trigger thread namespace_9b1aa3bb57fcf203::drawtrigger();
  }

  while(true) {
    var_4d080f710fb8349e.trigger waittill(#"trigger", ent);

    if(ent.origin[2] < var_4d080f710fb8349e.trigger.origin[2]) {
      continue;
    }

    if(isPlayer(ent.owner) && isDefined(ent.owner.ztron.vehicle)) {
      ent.owner thread function_6696567b9146f17b();
      wait 1;
    }
  }
}

function private function_6696567b9146f17b(duration = 3) {
  vehicle = self.ztron.vehicle;

  if(!isDefined(vehicle)) {
    return;
  }

  vehicle endon(#"death");
  vehicle notify(#"hash_13103ab133cfbea9");
  vehicle endon(#"hash_13103ab133cfbea9");
  utility::ent_flag_set("vehicle_change_speed");
  var_d1cd6c2d8086cdb = "mushroom";
  vehicle thread namespace_52aba2f352ef9408::function_5bd5e2f5c01a2138(getdvarfloat(@ "hash_ffb269eee72f6481", 1.2), 1, var_d1cd6c2d8086cdb);
  velocity = vehicle vehicle_getvelocity();
  var_abaeb2779e3915b8 = getdvarfloat(@ "hash_434c62c3182fb759", 500);
  deltavelocity = var_abaeb2779e3915b8 - velocity[2];

  if(deltavelocity > 0) {
    var_4346f15cfa96c85c = vehicle namespace_52aba2f352ef9408::function_9737472712bf3b7e(deltavelocity);
    vehicle vehphys_impulse((0, 0, 1), var_4346f15cfa96c85c, 1);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_bump_mushroom_hit", vehicle.origin);
    println("<dev string:x24>" + velocity + "<dev string:x4c>" + deltavelocity + "<dev string:x5d>" + var_4346f15cfa96c85c);
  }

  wait duration;
  vehicle thread namespace_52aba2f352ef9408::function_5bd5e2f5c01a2138(undefined, 1, var_d1cd6c2d8086cdb);
  utility::ent_flag_init("vehicle_change_speed");
}

function private function_39ec2ecdeae1bea(var_4d080f710fb8349e) {
  self endon(#"death");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(1);
  self waittill(#"destroy_hazard");

  if(isDefined(self.script_model)) {
    self.script_model thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa();
    self.script_model = undefined;
  }
}