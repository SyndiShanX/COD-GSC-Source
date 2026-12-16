/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_71587c41c92c1746.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\gametypes\common;
#using scripts\mp\weapons;

#namespace specialty_speed_boost_on_kill;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_speed_boost_on_kill", undefined, &function_50291db250ca502c);
    level callback::add(#"on_ai_killed", &function_5c16900141eac7c1);
  }
}

function private function_50291db250ca502c() {
  if(isPlayer(self)) {
    self notify(#"hash_243111cc8b42a2df");
    function_fbd2dea11644ab9b();
  }
}

function private function_5c16900141eac7c1(params) {
  if(isPlayer(params.eattacker) && isDefined(params.eattacker.perks["specialty_speed_boost_on_kill"])) {
    params.eattacker endon(#"death");
    params.eattacker endon(#"hash_243111cc8b42a2df");
    var_8b75d0fc1cbe0996 = level.perkbundles["specialty_speed_boost_on_kill"].var_1550bd9e5939ae67;
    var_a6ed241596794a47 = level.perkbundles["specialty_speed_boost_on_kill"].var_453ed96e884de01e;

    if(!params.eattacker common::function_8ff835bf23198a0("speed_on_kill")) {
      params.eattacker common::function_ac4bf3256b2545e3("speed_on_kill", var_8b75d0fc1cbe0996);
    }

    if(!params.eattacker weapons::function_67041fa03f87323c("speed_on_kill")) {
      params.eattacker weapons::addextramovespeed("speed_on_kill", var_8b75d0fc1cbe0996);
    }

    params.eattacker weapons::updatemovespeedscale();
    wait var_a6ed241596794a47;
    params.eattacker function_fbd2dea11644ab9b();
  }
}

function private function_fbd2dea11644ab9b() {
  if(common::function_8ff835bf23198a0("speed_on_kill")) {
    common::function_d85a92c557ea5a52("speed_on_kill");
  }

  if(weapons::function_67041fa03f87323c("speed_on_kill")) {
    weapons::removeextramovespeed("speed_on_kill");
  }

  weapons::updatemovespeedscale();
}