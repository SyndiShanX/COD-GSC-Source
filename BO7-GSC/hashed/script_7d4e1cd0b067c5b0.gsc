/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7d4e1cd0b067c5b0.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace skill_hit_and_run;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"hit_and_run", &init);
}

function init() {
  utility::registersharedfunc(#"hit_and_run", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"hit_and_run", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  callback::add(#"on_ai_killed", &function_169d1ccb4f276163);
  callback::add(#"player_death", &function_169d1ccb4f276163);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_2ce3ef5dbff170ce = {
    #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_2d4e1dfca0b8dd34");
  self.var_2ce3ef5dbff170ce = undefined;
}

function function_e610911f5c08da4a(bundle) {
  self notify(#"hash_3ae2635655a951fd");
  self endon(#"hash_3ae2635655a951fd");
  factor = bundle.var_4837d485bf108ca0;
  duration = bundle.var_15c0bcdcaed76b0b;
  var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

  if(var_6b3038b8c446034e) {
    if(!common::function_8ff835bf23198a0("skill_hit_and_run")) {
      common::function_ac4bf3256b2545e3("skill_hit_and_run", factor);
    }
  } else if(!weapons::function_67041fa03f87323c("skill_hit_and_run")) {
    weapons::addextramovespeed("skill_hit_and_run", factor);
  }

  weapons::updatemovespeedscale();
  wait duration;
  var_6b3038b8c446034e = weapons::function_1a21795a419517d7();

  if(var_6b3038b8c446034e) {
    if(common::function_8ff835bf23198a0("skill_hit_and_run")) {
      common::function_d85a92c557ea5a52("skill_hit_and_run");
    }
  } else if(weapons::function_67041fa03f87323c("skill_hit_and_run")) {
    weapons::removeextramovespeed("skill_hit_and_run");
  }

  weapons::updatemovespeedscale();
}

function function_169d1ccb4f276163(sparams) {
  if(self.var_b6fba264632f0984 == "despawn") {
    return;
  }

  player = sparams.eattacker ?? sparams.attacker;
  var_da55798eb12048a0 = player.var_2ce3ef5dbff170ce;

  if(!var_da55798eb12048a0) {
    return;
  }

  bundle = var_da55798eb12048a0.bundle;

  if(isPlayer(self) && !bundle.var_a137ad27cbd45923) {
    return;
  }

  inflictor = sparams.einflictor ?? sparams.inflictor;
  weapon = sparams.sweapon ?? sparams.objweapon;
  var_948365a2a619a794 = weapon && weapon != level.weaponnone && equipment_mp::function_65ff545a795c7f55(weapon);

  if((inflictor.isequipment || var_948365a2a619a794) && !weapon::issuperweapon(weapon)) {
    self endon(#"death_or_disconnect");
    self endon(#"hash_2d4e1dfca0b8dd34");
    player childthread function_e610911f5c08da4a(bundle);
  }
}