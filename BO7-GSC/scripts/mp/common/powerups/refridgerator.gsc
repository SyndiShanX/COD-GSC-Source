/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\refridgerator.gsc
********************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\powerups;
#using scripts\common\utility;

#namespace refridgerator;

function autoexec main() {
  if(getdvarint(@ "hash_36becc54c0baa20b", 0)) {
    return;
  }

  function_3a7a38e9f354e291();
}

function private function_3a7a38e9f354e291(var_a53a6962d153065f) {
  powerups::register_powerup("refridgerator", &function_f8cba3ab07b4e0b5);
}

function private function_f8cba3ab07b4e0b5(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);
  root = powerups::function_8ee77fc699f9d8c3();
  n_lifetime = root.powerups["refridgerator"].var_3f03b937c69044df;

  if(isDefined(level.powerup_timeout_override)) {
    n_lifetime = self[[level.powerup_timeout_override]](n_lifetime);
  }

  foreach(player in a_players) {
    player thread function_99b1fd3d95e11877(n_lifetime, root);
  }

  level notify(#"hash_e3c910c0983dc51e");
}

function private function_99b1fd3d95e11877(n_lifetime, root) {
  self notify(#"hash_9d6e393ee9085708");
  self endon(#"hash_9d6e393ee9085708");
  self.var_8eb7f8a6cc85bcbb = 1;
  thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc("refridgerator", n_lifetime);
  utility::waittill_any_timeout(n_lifetime, "end_refridgerator", "death");

  if(isDefined(self)) {
    self.var_8eb7f8a6cc85bcbb = undefined;
    self notify(#"hash_572edd00ce1ff53");
  }
}