/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_galileo\zombie_galileo_audio.gsc
*****************************************************************************/

#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_dc7a7cf054decf5b;

function function_96a6cb0c0b5c98de() {
  if(utility::flag("galileo_audio")) {
    return;
  }

  utility::flag_set("galileo_audio");
  level callback::add(#"player_laststand", &function_60986d7e97ab760f);
}

function function_a7e7cf26c29cc4a8() {
  self.var_9daebfa5cea5ab88 = [];
  thread function_204f4716f9ffa148();
}

function function_a1facf180db60d06(alias) {
  cooldown_s = 30;
  play_chance = 50;

  switch (alias) {
    case #"hash_e27f5b58f846680d":
      cooldown_s = 60;
      play_chance = 100;
      break;
    case #"hash_f7cd2ef61325c6ba":
      play_chance = 100;
    default:
      break;
  }

  if(getdvarint(@ "hash_7a4309841f91b09e", 0)) {
    self.var_9daebfa5cea5ab88[alias] = 0;
    play_chance = 100;
  }

  if(!utility::percent_chance(play_chance)) {
    return;
  }

  if(gettime() < self.var_9daebfa5cea5ab88[alias]) {
    return;
  }

  thread dialogue::say(alias);
  self.var_9daebfa5cea5ab88[alias] = gettime() + utility::function_4b74c15943231980(cooldown_s);
}

function private function_204f4716f9ffa148() {
  self endon(#"death");

  while(true) {
    self waittill(#"enemy");

    if(self.var_da70eaab8c150c82 && self.enemy) {
      function_a1facf180db60d06("dx_zm_agal_aiga_gali_agst");
    }
  }
}

function private function_60986d7e97ab760f(params) {
  if(isagent(params.attacker) && params.attacker.subclass == "zombie_galileo") {
    params.attacker function_a1facf180db60d06("dx_zm_agal_aiga_gali_agpd");
  }
}