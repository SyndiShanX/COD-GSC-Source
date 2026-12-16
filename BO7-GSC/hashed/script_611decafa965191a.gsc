/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_611decafa965191a.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace self_revive_advanced;

function autoexec init() {
  utility::registersharedfunc(#"wz_consumable_self_revive_advanced", #"hash_ff2d2762edd99b26", &function_e382292eb4d56db1);
  utility::registersharedfunc(#"wz_consumable_self_revive_advanced", #"hash_7af14c40ee3152a3", &function_3e9201f7cfd5aad0);
  level.var_85541c3274fc6581 = {
    #var_d233875cccca27fa: getdvarint(@ "hash_deff91a15861b9ff", 2)
  };
}

function private function_e382292eb4d56db1() {
  utility::callsharedfunc(#"player", #"hash_104a5cd5cbb639b6");
  level thread function_74724ccab069c785(self);
  level thread function_a4e13a9f54f1504f(self);
  callback::add(#"player_laststand_exit", &function_24f6cd28d703a1b4);
}

function private function_24f6cd28d703a1b4(params) {
  function_3e9201f7cfd5aad0(0);
}

function private function_3e9201f7cfd5aad0(successful) {
  callback::remove(#"player_laststand_exit", &function_24f6cd28d703a1b4);

  if(successful) {
    level thread function_e48146b551261a06(self);
  } else {
    utility::callsharedfunc(#"player", #"hash_64b07f4926bae8f8");
  }

  self notify(#"hash_a1aa044f9954bfc");
}

function private function_e48146b551261a06(player) {
  player utility::waittill_any_timeout(level.var_85541c3274fc6581.var_d233875cccca27fa, "death_or_disconnect", "weapon_fired", "grenade_fire", "offhand_fired");

  if(player) {
    player utility::callsharedfunc(#"player", #"hash_64b07f4926bae8f8");
  }
}

function private function_74724ccab069c785(player) {
  player endon(#"hash_a1aa044f9954bfc");
  player utility::waittill_any("death_or_disconnect", "meatshield_victim_grabbed");

  if(player) {
    player function_3e9201f7cfd5aad0(0);
  }
}

function private function_a4e13a9f54f1504f(player) {
  self notify(#"hash_b1464b3e1d8694fa");
  self endon(#"hash_b1464b3e1d8694fa");
  player endon(#"hash_a1aa044f9954bfc");
  player endon(#"death_or_disconnect");
  player endon(#"meatshield_victim_grabbed");
  level waittill(#"game_ended");
  player function_3e9201f7cfd5aad0(0);
}