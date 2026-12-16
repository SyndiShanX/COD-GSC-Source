/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7fbd05e331c8c231.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace namespace_ebe8e779e2f749fd;

function init() {
  callback::add(#"player_connect", &on_player_connect);
  callback::add(#"player_death", &on_player_death);
}

function on_player_connect(params) {
  self.var_e2daa50d590f8732 = -1;
  self.var_bd549e376e2b3ff2 = 0;
  thread function_c3c9ab69c1cb5885();
}

function on_player_death(deathdata) {
  if(!deathdata) {
    return;
  }

  victim = deathdata.victim;

  if(!victim || !isPlayer(victim)) {
    return;
  }

  attacker = deathdata.attacker;

  if(attacker && isPlayer(attacker) && attacker != victim) {
    victim.var_e2daa50d590f8732 = attacker getentitynumber();
  } else {
    victim.var_e2daa50d590f8732 = -1;
  }

  victim.var_bd549e376e2b3ff2 = 1;
}

function function_c3c9ab69c1cb5885() {
  self endon(#"disconnect");

  while(true) {
    self waittill(#"hash_1876fb9368cf7c9", var_979eb7eecd7f7f08);

    if(!self.var_bd549e376e2b3ff2) {
      continue;
    }

    if(self.var_e2daa50d590f8732 < 0) {
      continue;
    }

    self.var_bd549e376e2b3ff2 = 0;
    self function_14481c5cc24994b0(self.var_e2daa50d590f8732, var_979eb7eecd7f7f08);
  }
}