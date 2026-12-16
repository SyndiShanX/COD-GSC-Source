/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6e652e355970e590.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\gametypes\common;
#using scripts\mp\utility\weapon;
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

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"hit_and_run"][rarity];
  data = spawnStruct();
  data.var_eed789e6aeb04e11 = var_337abaf6a67108d0.var_4837d485bf108ca0;
  data.var_9f7d7b12a66c0d6a = var_337abaf6a67108d0.var_15c0bcdcaed76b0b;
  data.var_fc746282f82f4dc9 = var_337abaf6a67108d0.var_a137ad27cbd45923;
  self.var_c98df2ae78821cee = data;
  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_2d4e1dfca0b8dd34");
  self.var_c98df2ae78821cee = undefined;
}

function function_e610911f5c08da4a() {
  self notify("ad8ee92fec4126ad");
  self endon("ad8ee92fec4126ad");
  factor = self.var_c98df2ae78821cee.var_eed789e6aeb04e11;
  duration = self.var_c98df2ae78821cee.var_9f7d7b12a66c0d6a;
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

  if(isPlayer(self) && !player.var_fc746282f82f4dc9) {
    return;
  }

  if(player.var_c98df2ae78821cee) {
    inflictor = sparams.einflictor ?? sparams.inflictor;
    weapon = sparams.sweapon ?? sparams.objweapon;
    var_948365a2a619a794 = weapon && weapon != level.weaponnone && equipment_mp::function_65ff545a795c7f55(weapon);

    if((inflictor.isequipment || var_948365a2a619a794) && !weapon::issuperweapon(weapon)) {
      self endon(#"death_or_disconnect");
      self endon(#"hash_2d4e1dfca0b8dd34");
      player childthread function_e610911f5c08da4a();
    }
  }
}