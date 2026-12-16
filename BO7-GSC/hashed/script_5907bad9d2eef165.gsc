/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5907bad9d2eef165.gsc
**********************************************/

#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\common\callbacks;
#using scripts\mp\utility\shellshock_utility;

#namespace namespace_756f197ace00fa07;

function function_b9db4da0435f78c6(attacker, stun_duration) {
  if(self.type == "zombie") {
    namespace_f4f7019540228268::stun("shocking_reload", stun_duration, attacker, undefined, undefined, "electrical", 1);
    return;
  }

  if(self.type == "human") {
    self notify(#"flashbang", self.origin, 1, undefined, attacker, attacker.team, stun_duration);
    return;
  }

  if(isPlayer(self)) {
    thread shellshock_utility_cpmp::_shellshock(%"bomb_stun_mp", #"stun", stun_duration);
  }
}

function shock_fx(attacker, stun_duration) {
  self endon(#"death");

  if(self.type == "zombie") {
    if(self.classname == "actor_sat_spawner_zombie_base_ob_harrow") {
      function_a66ea1eb4963bfe2(stun_duration);
    } else {
      params = spawnStruct();
      params.attacker = attacker;
      callback::callback("shocked", params);
      wait stun_duration;
      callback::callback("shocked_end", params);
    }

    return;
  }

  if(self.type == "human") {
    firstshock = gettime() > self._blackboard.var_ba9517cfc0287af8 + stun_duration;
    self._blackboard.var_ba9517cfc0287af8 = gettime();

    if(self asmhaspainstate(self.asmname) && firstshock) {
      self asmevalpaintransition(self.asmname);
    }

    function_a66ea1eb4963bfe2(stun_duration);
  }
}

function private function_a66ea1eb4963bfe2(stun_duration) {
  self setscriptablepartstate("shockStickVfx", "vfx_start", 0);
  wait stun_duration;

  if(self getscriptablehaspart("shockStickVfx")) {
    self setscriptablepartstate("shockStickVfx", "off", 0);
  }
}