/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1e6ea23f2c4b4da0.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_980ec8c4257bd59a;

function private autoexec __init__system__() {
  system::register(#"hash_dcff2746caa49da9", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"snowman", #"create", &function_ce6b6102e947cbf2);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"snowman", #"hash_8cebbcca8d2f6a77", &function_dd69092e9f7a9a58);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_snowman_fire", "evt_ztron_hazard_snowman_fire");
}

function function_dd69092e9f7a9a58() {
  if(!isDefined(level.ztron.var_9b6f9b0f3846ad94)) {
    return;
  }

  level.ztron.var_e90e0e5087a80eff = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("snowman");

  foreach(trap in traps) {
    function_ce6b6102e947cbf2(trap);
  }
}

function function_ce6b6102e947cbf2(trap, var_d8cb42de70d3ce43 = 0) {
  if(var_d8cb42de70d3ce43) {
    level.ztron.var_e90e0e5087a80eff[level.ztron.var_e90e0e5087a80eff.size] = trap;
    return;
  }

  function_101854e8b1bd227d(trap);
}

function private function_101854e8b1bd227d(trap, var_d8cb42de70d3ce43) {
  if(!isDefined(trap)) {
    return;
  }

  hazard = utility::spawn_model("tag_origin", trap.origin, trap.angles);
  scriptable = spawnscriptable("ztron_snowman", trap.origin, trap.angles);
  waitframe();

  if(!isDefined(hazard)) {
    scriptable freescriptable();
    return;
  }

  scriptable scriptablesetparententity(hazard, (0, 0, 0), (0, 90, 0));
  trap.script_model = hazard;
  trap.scriptable = scriptable;
  trap thread function_56755172d5b3e5(hazard);
  trap thread function_63fe16e7d08df9e3(hazard);
  trap thread function_530ce0277561a6b(hazard);
  return trap;
}

function private function_6b7b89fbee972527(msg) {
  self notify(#"hash_7c25e07a601d6eea");
  self endon(#"hash_7c25e07a601d6eea");
  self waittill(msg, ent);
  self notify(#"returned", ent);
}

function private function_14e9ef44f3bad6b7() {
  self notify(#"hash_90ce455442268fb9");
  self endon(#"hash_90ce455442268fb9");
  lifetime = 10;

  while(lifetime > 0) {
    lifetime -= 0.5;
    println("<dev string:x24>" + lifetime);
    wait 0.5;
  }

  self notify(#"hash_8ac3ddd7bf779f83");
}

function private function_3c9019478935ca37(duration = 3) {
  self notify(#"hash_7314959eb3be3e5d");
  self endon(#"hash_7314959eb3be3e5d");

  if(!isPlayer(self)) {
    return;
  }

  if(self.var_3729e99427f12e73 || self.ztron.boss) {
    return;
  }

  if(self isscriptable() && self getscriptablehaspart("ltm_mode_fx")) {
    utility::function_32b24db3127bff40("ltm_mode_fx", "jh_freeze_on");
  }

  if(!namespace_8fc6e0acc4895634::function_8131aea7eb196354("ztron_snowball")) {
    namespace_8fc6e0acc4895634::function_4512b7715789e4cf("ztron_snowball", 0.5, 1);
  }

  wait duration;

  if(self isscriptable() && self getscriptablehaspart("ltm_mode_fx")) {
    utility::function_32b24db3127bff40("ltm_mode_fx", "jh_freeze_off");
  }

  if(namespace_8fc6e0acc4895634::function_8131aea7eb196354("ztron_snowball")) {
    namespace_8fc6e0acc4895634::function_986fc44dada307f4("ztron_snowball", 1);
  }
}

function private function_8935bb92247bcb4(duration = 3) {
  self notify(#"hash_64da5737d5b953a6");
  self endon(#"hash_64da5737d5b953a6");

  if(!isai(self)) {
    return;
  }

  if(self.var_3729e99427f12e73 || self.ztron.boss) {
    return;
  }

  if(self isscriptable() && self getscriptablehaspart("cryofreeze")) {
    utility::function_32b24db3127bff40("cryofreeze", "cryofreeze_on");
  }

  if(!effect_slow::function_6fab6266b5f636c3()) {
    effect_slow::slow("ztron_snowball", 0.5, 9999, undefined, undefined, 1, "cold");
  }

  wait duration;

  if(self isscriptable() && self getscriptablehaspart("cryofreeze")) {
    utility::function_32b24db3127bff40("cryofreeze", "cryofreeze_shatter");
  }

  if(effect_slow::function_6fab6266b5f636c3()) {
    effect_slow::function_80a4bd13b5ba303a("ztron_snowball");
  }
}

function function_15bcd092f286a6c8() {
  self notify(#"hash_f53f46d008d31fe");
  self endon(#"hash_f53f46d008d31fe");
  self endon(#"hash_8ac3ddd7bf779f83");
  thread function_14e9ef44f3bad6b7();
  self waittill(#"explode", origin, var_4cd1a139c1b0c2b7);
  triggerorigin = origin - (0, 0, 25);
  trigger = spawn("noent_volume_trigger_radius", triggerorigin, 0, 50, 50);

  println("<dev string:x44>" + origin);

  if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
    namespace_9b1aa3bb57fcf203::drawsphere(origin, 50, 1, (0, 1, 0));
    trigger thread namespace_9b1aa3bb57fcf203::drawtrigger();
  }

  zombies = getaiarrayinradius(origin, 150);
  players = namespace_5dacfe5e65973b06::getplayersinradius(origin, 22500);

  foreach(player in players) {
    if(player istouching(trigger)) {
      player thread function_3c9019478935ca37();
    }
  }

  foreach(zombie in zombies) {
    if(zombie istouching(trigger)) {
      zombie thread function_8935bb92247bcb4();
    }
  }

  trigger delete();
}

function private function_63fe16e7d08df9e3(hazard) {
  self notify(#"hash_927aa17ef8c2b887");
  self endon(#"hash_927aa17ef8c2b887");
  hazard endon(#"death");
  var_181e2caaac2fe15d = 2;

  while(true) {
    var_298ec28014bdca69 = hazard.angles + (0, 180, 0);
    hazard rotateTo(var_298ec28014bdca69, var_181e2caaac2fe15d);
    wait var_181e2caaac2fe15d;
  }
}

function private function_56755172d5b3e5(hazard) {
  self notify(#"hash_642fa187776b272f");
  self endon(#"hash_642fa187776b272f");
  level endon(#"ztron_game_is_over");
  hazard endon(#"death");
  minwait = 2;
  maxwait = 4;

  while(true) {
    closestplayer = namespace_52aba2f352ef9408::function_5daccb5b5c655ae5(hazard.origin, 1800);

    if(!isDefined(closestplayer)) {
      wait 2;
      continue;
    }

    for(rounds = randomint(3) + 1; rounds > 0; rounds--) {
      var_db2ccbc2bfce7c36 = hazard.angles;
      launchdir = anglesToForward(var_db2ccbc2bfce7c36);
      var_883ef4d2502c5b4 = hazard.origin + (0, 0, 52) + 20 * launchdir;
      start = var_883ef4d2502c5b4;
      end = start + 10000 * launchdir;
      missile = magicbullet("sat_snowball_ztron", start, end);
      missile thread namespace_52aba2f352ef9408::function_f7544bfa701db406(hazard);
      missile thread function_15bcd092f286a6c8();
      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_snowman_fire", undefined, self.hazard);
      wait randomfloatrange(0.5, 1.5);
    }

    wait randomfloatrange(minwait, maxwait);
  }
}

function private function_530ce0277561a6b(hazard) {
  self endon(#"death");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(1);
  self waittill(#"destroy_hazard");

  if(isDefined(self.script_model)) {
    self.script_model thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa();
    self.script_model = undefined;
  }

  if(isDefined(self.scriptable)) {
    self.scriptable freescriptable();
    self.scriptable = undefined;
  }
}