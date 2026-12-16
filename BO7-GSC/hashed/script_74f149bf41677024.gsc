/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_74f149bf41677024.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using script_4d0423a04b5e07d6;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;
#using scripts\mp\damage;
#using scripts\mp\entityheadicons;

#namespace namespace_31988a212daf9c39;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"technomancer", &init);
}

function init() {
  utility::registersharedfunc(#"technomancer", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"technomancer", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"technomancer", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
  level callback::add(#"on_ai_killed", &on_ai_killed);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_fb83c76fbd90750d, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_c70525a0c2564716, "<dev string:x57>");
  assert(var_337abaf6a67108d0.var_bf5bb7f56844ec36, "<dev string:x8b>");
  assert(var_337abaf6a67108d0.var_bfbc688873b3ea59, "<dev string:xbd>");
  assert(var_337abaf6a67108d0.var_15a651bda005112c, "<dev string:xf5>");
  assert(var_337abaf6a67108d0.var_aed2be7ebe4aaf48, "<dev string:x131>");
  assert(var_337abaf6a67108d0.var_f3c42d053a8f5a99, "<dev string:x16d>");
  self.var_1362e5bda773ed3a = {
    #var_bc95dd457b27434c: 0, #bundle: var_337abaf6a67108d0
  };

  if(isDefined(var_337abaf6a67108d0.var_617fa7df61d8df00)) {
    assert(!callback::exists(#"hash_2346898712859996", &function_613b69355f0a964));
    callback::add(#"hash_2346898712859996", &function_613b69355f0a964);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(isDefined(var_337abaf6a67108d0.var_617fa7df61d8df00)) {
    assert(callback::exists(#"hash_2346898712859996", &function_613b69355f0a964));
    callback::remove(#"hash_2346898712859996", &function_613b69355f0a964);
  }

  self.var_1362e5bda773ed3a = undefined;
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.var_91fef7736aaa3386];
}

function private on_ai_killed(params) {
  player = params.eattacker;
  var_da55798eb12048a0 = player.var_1362e5bda773ed3a;

  if(!var_da55798eb12048a0) {
    return;
  }

  bundle = var_da55798eb12048a0.bundle;

  if(bundle.var_b79bc30863d27708 && var_da55798eb12048a0.var_bc95dd457b27434c >= bundle.var_b79bc30863d27708) {
    return;
  }

  einflictor = params.einflictor;

  if(einflictor.targetname == "skill_technomancer_bomb_drone") {
    return;
  }

  if(bundle.var_bf2504b8f2486782 && player function_b44b73fa6251ea51(params)) {
    return;
  }

  if(self.type == "zombie") {
    var_c04e417f8531bdb5 = bundle.var_352d0693c277f931;
    var_135ad589eec078e1 = bundle.var_aed2be7ebe4aaf48;
  }

  if(self.type == "human") {
    var_c04e417f8531bdb5 = bundle.var_48813cd784dc85c0;
    var_135ad589eec078e1 = bundle.var_f3c42d053a8f5a99;
  }

  var_93732d4d5fac914 = namespace_56c17948148b183f::function_93ea8042dfa88681();

  if(var_c04e417f8531bdb5 && var_93732d4d5fac914 > var_c04e417f8531bdb5) {
    return;
  }

  if(var_135ad589eec078e1 && utility::percent_chance(var_135ad589eec078e1)) {
    drone = player spawn_drone(self, bundle);
    player function_5ac725e74cd15f66(drone, bundle);
    var_da55798eb12048a0.var_bc95dd457b27434c++;
    player thread function_65dcfaef5243b7c3(drone, var_da55798eb12048a0);
  }
}

function private function_b44b73fa6251ea51(dmg_struct) {
  if(dmg_struct.smeansofdeath != "MOD_CRUSH") {
    return false;
  }

  inflictor = dmg_struct.einflictor;

  if(!inflictor || !inflictor vehicle::is_vehicle() && inflictor.classname != "script_vehicle") {
    return false;
  }

  driver = vehicle_occupancy::get_driver(inflictor);

  if(driver != self) {
    return false;
  }

  return true;
}

function private function_2e3c87debb10e9ca(victim, spawn_distance) {
  victim_pos = victim getEye();

  if(!spawn_distance) {
    return victim_pos;
  }

  attacker_pos = self getEye();
  dir = vectorNormalize(victim_pos - attacker_pos);
  spawn_origin = victim_pos + dir * spawn_distance;
  result = trace::ray_trace(victim_pos, spawn_origin, self);

  if(result["fraction"] < 1) {
    return victim_pos;
  }

  if(getdvarint(@ "hash_977b8b4d72bc18f9", 0)) {
    sphere(victim_pos, 10, (1, 0, 0), 0, 100);
    sphere(spawn_origin, 10, (1, 0, 0), 0, 100);
  }

  return spawn_origin;
}

function private spawn_drone(victim, bundle) {
  var_dcf2a1bea4c29797 = bundle.var_3c7f962340f15ffd;
  spawn_data = {
    #modelname: bundle.var_bf5bb7f56844ec36, #vehicletype: bundle.var_c70525a0c2564716, #targetname: "skill_technomancer_bomb_drone", #angles: (0, 0, 0), #origin: function_2e3c87debb10e9ca(victim, var_dcf2a1bea4c29797)
  };
  var_b6b8af0e3de481af = {};
  return vehicle_tracking::spawn_vehicle(spawn_data, var_b6b8af0e3de481af);
}

function private function_5ac725e74cd15f66(drone, bundle) {
  drone.var_ef7442bad4acaf0e = 1;
  drone.var_a23474b3f693e18c = bundle.var_ee80e99aa595cee8;
  drone.owner = self;
  drone setotherent(self);
  drone.team = self.team;
  drone setvehicleteam(drone.team);
  drone.explosiondelay = bundle.var_8c3a6eb50c93b82d;
  drone vehicle_damage::set_can_damage(1);
  drone vehicle_damage::function_f22ce6c0cf2d903b(drone);
  vehicle_tracking::register_instance(drone);
  drone.weapon_name = bundle.var_91fef7736aaa3386;

  if(bundle.technomancerheadicon_enable) {
    drone.headiconid = drone entityheadicons::setheadicon_factionimage(bundle.var_fad3e1bc51902b2c, bundle.var_bd83653e0d40a4b2, bundle.var_15d4be5fcec46175, bundle.var_23474e1f95333a4f, bundle.var_badd7cf168758682, bundle.var_996e33afd52f56f9, bundle.var_81c2e45811ec8495, bundle.var_cbeeadd7134e28c8, undefined, bundle.var_bad1bd8332bf8649, bundle.var_f91e006932400564, bundle.var_a6efa70dcfc3687a);
  }

  max_health = bundle.var_fb83c76fbd90750d;
  drone thread damage::monitordamage(max_health, "hitequip", &drone_launcher::function_29a35e16524e5519, &drone_launcher::function_4cfd644e92efdde4);
  drone setscriptablepartstate(bundle.var_bfbc688873b3ea59, bundle.var_15a651bda005112c, 0);

  if(bundle.var_bd86007b6c72b383 && bundle.var_2202b5f8be47c902) {
    drone setscriptablepartstate(bundle.var_bd86007b6c72b383, bundle.var_2202b5f8be47c902, 1);
  }

  drone drone_launcher::function_990752ebe0ad52b5();
  drone thread drone_launcher::function_27c4a99167818c57();
  drone thread drone_launcher::function_4a25a230d1a8efba();
}

function private function_65dcfaef5243b7c3(drone, var_da55798eb12048a0) {
  self endon(#"death_or_disconnect");
  drone waittill(#"death");

  if(var_da55798eb12048a0.var_bc95dd457b27434c && var_da55798eb12048a0.var_bc95dd457b27434c > 0) {
    var_da55798eb12048a0.var_bc95dd457b27434c--;
  }
}

function private function_613b69355f0a964(params) {
  if(params.einflictor.targetname == "skill_technomancer_bomb_drone" && player_utility::isfriendly(params.einflictor.team, params.victim)) {
    params.idamage *= self.var_1362e5bda773ed3a.bundle.var_617fa7df61d8df00;
  }
}