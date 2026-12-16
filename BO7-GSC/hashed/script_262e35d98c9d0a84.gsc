/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_262e35d98c9d0a84.gsc
**********************************************/

#using script_169d47bdecd29782;
#using scripts\mp\supers\drone_launcher.gsc;
#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_tracking;
#using scripts\mp\damage;
#using scripts\mp\entityheadicons;
#using scripts\mp\utility\player_utility;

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

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"technomancer"][rarity];
  var_3825c00e7564279 = {
    #worldsize: var_337abaf6a67108d0.var_a6efa70dcfc3687a, #delaytime: var_337abaf6a67108d0.var_996e33afd52f56f9, #naturaldist: var_337abaf6a67108d0.var_badd7cf168758682, #maxdrawdist: var_337abaf6a67108d0.var_23474e1f95333a4f, #offset: var_337abaf6a67108d0.var_bd83653e0d40a4b2, #var_68bcd4109b2d2f88: var_337abaf6a67108d0.var_bad1bd8332bf8649, #var_ed3628d65eca3b3f: var_337abaf6a67108d0.var_cbeeadd7134e28c8, #var_c6bd58f878e4420a: var_337abaf6a67108d0.var_81c2e45811ec8495, #drawthroughgeo: var_337abaf6a67108d0.var_15d4be5fcec46175, #showtoall: var_337abaf6a67108d0.var_fad3e1bc51902b2c, #enable: var_337abaf6a67108d0.technomancerheadicon_enable, #buffedheadicon: var_337abaf6a67108d0.var_f91e006932400564
  };
  self.var_bf7efcb47e1f0d02 = {
    #var_11f0fd7d01a3072e: var_337abaf6a67108d0.var_91fef7736aaa3386, #var_6d9a1a74b7521ed5: var_337abaf6a67108d0.var_3c7f962340f15ffd, #var_3825c00e7564279: var_3825c00e7564279, #var_16d03d7b745f1711: var_337abaf6a67108d0.var_48813cd784dc85c0, #var_2efad9ca89afecde: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_f3c42d053a8f5a99, "No Human Drone Spawn Chance defined for Technomancer Skill"), #var_37f169514477bd06: var_337abaf6a67108d0.var_352d0693c277f931, #var_c8a54a2fdc86cc3d: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_aed2be7ebe4aaf48, "No Zombie Drone Spawn Chance defined for Technomancer Skill"), #var_c4f55e5dc6f2d7ad: var_337abaf6a67108d0.var_617fa7df61d8df00 ?? 1, #var_3af4d5d92a253ebe: var_337abaf6a67108d0.var_8c3a6eb50c93b82d, #var_814dee2e42bb26cb: var_337abaf6a67108d0.var_2202b5f8be47c902, #var_1f153e288974ec58: var_337abaf6a67108d0.var_bd86007b6c72b383, #var_108c1ef8dba1bcc1: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_15a651bda005112c, "No Drone Scriptable State On defined for Technomancer Skill"), #var_41aa90a70f0609ea: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_bfbc688873b3ea59, "No Drone Scriptable Part defined for Technomancer Skill"), #var_8362dcf429eaa262: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_bf5bb7f56844ec36, "No Drone Model Ref defined for Technomancer Skill"), #var_f840ac37b77c89d5: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_c70525a0c2564716, "No Drone Vehicle Ref defined for Technomancer Skill"), #dronelifetime: var_337abaf6a67108d0.var_ee80e99aa595cee8, #dronehealth: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_fb83c76fbd90750d, "No Drone Max Health defined for Technomancer Skill"), #var_3d9d4611a1806b0b: var_337abaf6a67108d0.var_b79bc30863d27708, #var_bc95dd457b27434c: 0
  };

  if(self.var_bf7efcb47e1f0d02.var_c4f55e5dc6f2d7ad != 1) {
    assert(!callback::exists(#"hash_2346898712859996", &function_613b69355f0a964));
    callback::add(#"hash_2346898712859996", &function_613b69355f0a964);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  if(self.var_bf7efcb47e1f0d02.var_c4f55e5dc6f2d7ad != 1) {
    assert(callback::exists(#"hash_2346898712859996", &function_613b69355f0a964));
    callback::remove(#"hash_2346898712859996", &function_613b69355f0a964);
  }

  self.var_bf7efcb47e1f0d02 = undefined;
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.var_91fef7736aaa3386];
}

function private on_ai_killed(params) {
  player = params.eattacker;

  if(!player.var_bf7efcb47e1f0d02) {
    return;
  }

  if(player.var_bf7efcb47e1f0d02.var_3d9d4611a1806b0b && player.var_bf7efcb47e1f0d02.var_bc95dd457b27434c >= player.var_bf7efcb47e1f0d02.var_3d9d4611a1806b0b) {
    return;
  }

  einflictor = params.einflictor;

  if(einflictor.targetname == "skill_technomancer_bomb_drone") {
    return;
  }

  if(self.type == "zombie") {
    var_c04e417f8531bdb5 = player.var_bf7efcb47e1f0d02.var_37f169514477bd06;
    var_135ad589eec078e1 = player.var_bf7efcb47e1f0d02.var_c8a54a2fdc86cc3d;
  }

  if(self.type == "human") {
    var_c04e417f8531bdb5 = player.var_bf7efcb47e1f0d02.var_16d03d7b745f1711;
    var_135ad589eec078e1 = player.var_bf7efcb47e1f0d02.var_2efad9ca89afecde;
  }

  var_93732d4d5fac914 = namespace_56c17948148b183f::function_93ea8042dfa88681();

  if(var_c04e417f8531bdb5 && var_93732d4d5fac914 > var_c04e417f8531bdb5) {
    return;
  }

  if(var_135ad589eec078e1 && utility::percent_chance(var_135ad589eec078e1)) {
    drone = player spawn_drone(self);
    player function_5ac725e74cd15f66(drone);
    player.var_bf7efcb47e1f0d02.var_bc95dd457b27434c++;
    player thread function_65dcfaef5243b7c3(drone);
  }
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

function private spawn_drone(victim) {
  var_dcf2a1bea4c29797 = self.var_bf7efcb47e1f0d02.var_6d9a1a74b7521ed5;
  spawn_data = {
    #modelname: self.var_bf7efcb47e1f0d02.var_8362dcf429eaa262, #vehicletype: self.var_bf7efcb47e1f0d02.var_f840ac37b77c89d5, #targetname: "skill_technomancer_bomb_drone", #angles: (0, 0, 0), #origin: function_2e3c87debb10e9ca(victim, var_dcf2a1bea4c29797)
  };
  var_b6b8af0e3de481af = {};
  return vehicle_tracking::spawn_vehicle(spawn_data, var_b6b8af0e3de481af);
}

function private function_5ac725e74cd15f66(drone) {
  drone.var_ef7442bad4acaf0e = 1;
  drone.var_a23474b3f693e18c = self.var_bf7efcb47e1f0d02.dronelifetime;
  drone.owner = self;
  drone setotherent(self);
  drone.team = self.team;
  drone setvehicleteam(drone.team);
  drone.explosiondelay = self.var_bf7efcb47e1f0d02.var_3af4d5d92a253ebe;
  drone vehicle_damage::set_can_damage(1);
  drone vehicle_damage::function_f22ce6c0cf2d903b(drone);
  vehicle_tracking::register_instance(drone);
  drone.weapon_name = self.var_bf7efcb47e1f0d02.var_11f0fd7d01a3072e;
  var_3825c00e7564279 = self.var_bf7efcb47e1f0d02.var_3825c00e7564279;

  if(var_3825c00e7564279.enable) {
    image = self.var_bf7efcb47e1f0d02.var_3825c00e7564279.buffedheadicon;
    drone.headiconid = drone entityheadicons::setheadicon_factionimage(var_3825c00e7564279.showtoall, var_3825c00e7564279.offset, var_3825c00e7564279.drawthroughgeo, var_3825c00e7564279.maxdrawdist, var_3825c00e7564279.naturaldist, var_3825c00e7564279.delaytime, var_3825c00e7564279.var_c6bd58f878e4420a, var_3825c00e7564279.var_ed3628d65eca3b3f, undefined, var_3825c00e7564279.var_68bcd4109b2d2f88, image, var_3825c00e7564279.worldsize);
  }

  max_health = self.var_bf7efcb47e1f0d02.dronehealth;
  drone thread damage::monitordamage(max_health, "hitequip", &namespace_c4485d7fd049fa71::function_29a35e16524e5519, &namespace_c4485d7fd049fa71::function_4cfd644e92efdde4);
  drone setscriptablepartstate(self.var_bf7efcb47e1f0d02.var_41aa90a70f0609ea, self.var_bf7efcb47e1f0d02.var_108c1ef8dba1bcc1, 0);

  if(self.var_bf7efcb47e1f0d02.var_1f153e288974ec58 && self.var_bf7efcb47e1f0d02.var_814dee2e42bb26cb) {
    drone setscriptablepartstate(self.var_bf7efcb47e1f0d02.var_1f153e288974ec58, self.var_bf7efcb47e1f0d02.var_814dee2e42bb26cb, 1);
  }

  drone namespace_c4485d7fd049fa71::function_990752ebe0ad52b5();
  drone thread namespace_c4485d7fd049fa71::function_27c4a99167818c57();
  drone thread namespace_c4485d7fd049fa71::function_4a25a230d1a8efba();
}

function private function_65dcfaef5243b7c3(drone) {
  self endon(#"death_or_disconnect");
  drone waittill(#"death");

  if(self.var_bf7efcb47e1f0d02.var_bc95dd457b27434c && self.var_bf7efcb47e1f0d02.var_bc95dd457b27434c > 0) {
    self.var_bf7efcb47e1f0d02.var_bc95dd457b27434c--;
  }
}

function private function_613b69355f0a964(params) {
  if(params.einflictor.targetname == "skill_technomancer_bomb_drone" && player_utility::isfriendly(params.einflictor.team, params.victim)) {
    params.idamage *= self.var_bf7efcb47e1f0d02.var_c4f55e5dc6f2d7ad;
  }
}