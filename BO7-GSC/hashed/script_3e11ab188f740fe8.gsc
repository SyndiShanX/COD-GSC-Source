/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e11ab188f740fe8.gsc
**********************************************/

#using script_169d47bdecd29782;
#using scripts\common\status_effects\effect_stun.gsc;
#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_e58b8811e50c8fed;

function private autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"shocking_grappling_hook", &init);
}

function private init() {
  utility::registersharedfunc(#"shocking_grappling_hook", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"shocking_grappling_hook", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  skillbundle = level.var_5ff959d4abc65644[#"shocking_grappling_hook"][rarity];
  var_2311027cefd3cfb3 = {
    #var_59bf57c37484929c: skillbundle.var_2682238442e0553d, #var_e11df4de2d9bfc7: skillbundle.var_1d1e8fdd1bcf7ca2, #stunduration: skillbundle.var_b0f8d525c2c775b3, #var_29fd03e3975c86c1: 1
  };
  thread function_a8f0878c67effbd3(var_2311027cefd3cfb3);
  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_3c3556409265bf87");
}

function private function_a8f0878c67effbd3(var_2311027cefd3cfb3) {
  self endon(#"hash_3c3556409265bf87");

  while(true) {
    self waittill(#"grapple_takeoff");
    function_a48ad481c924f300(var_2311027cefd3cfb3);
  }
}

function private function_54da1deb2bbb51f2(cooldowntime) {
  self endon(#"death_or_disconnect");
  self.var_8c3be48e4f2942eb = 1;
  wait cooldowntime;

  if(isPlayer(self)) {
    self.var_8c3be48e4f2942eb = 0;
  }
}

function private function_a48ad481c924f300(var_2311027cefd3cfb3) {
  if(!isDefined(self.var_8c3be48e4f2942eb)) {
    self.var_8c3be48e4f2942eb = 0;
  }

  if(self.var_8c3be48e4f2942eb) {
    return;
  }

  targetentity = self getgrappletargetentity();

  if(!isDefined(targetentity)) {
    return;
  }

  var_59bf57c37484929c = var_2311027cefd3cfb3.var_59bf57c37484929c;

  if(isalive(self) && targetentity function_4de5a741f5baa1c4(var_59bf57c37484929c)) {
    stunduration = var_2311027cefd3cfb3.stunduration;
    targetentity function_1309def3a8d13375(self, stunduration);
    targetentity thread shock_fx(self, stunduration);
    cooldowntime = var_2311027cefd3cfb3.var_e11df4de2d9bfc7;
    thread function_54da1deb2bbb51f2(cooldowntime);
  }
}

function private function_4de5a741f5baa1c4(var_4bdaa0ce0e924a5a) {
  if(!isalive(self)) {
    return false;
  }

  if(!namespace_f4f7019540228268::function_75ca528f26ee06d(self)) {
    return false;
  }

  if(isDefined(var_4bdaa0ce0e924a5a)) {
    tiernumber = namespace_56c17948148b183f::function_93ea8042dfa88681();
    assert(isDefined(tiernumber), "<dev string:x24>");
    return (var_4bdaa0ce0e924a5a >= tiernumber);
  }

  return true;
}

function private function_1309def3a8d13375(attacker, stun_duration) {
  if(self.type == "zombie") {
    namespace_f4f7019540228268::stun("grappling_hook", stun_duration, attacker, undefined, undefined, "electrical", 1);
    return;
  }

  if(self.type == "human") {
    self notify(#"flashbang", self.origin, 1, undefined, attacker, attacker.team, stun_duration);
  }
}

function private shock_fx(attacker, stun_duration) {
  self endon(#"death");

  if(self.type == "zombie") {
    var_35df8334b42dadce = 0;

    if(var_35df8334b42dadce) {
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