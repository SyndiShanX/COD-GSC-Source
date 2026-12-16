/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2c52fb6d8d2b9900.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\powerups;
#using scripts\common\utility;

#namespace namespace_584f3c4836eddab6;

function autoexec main() {
  if(getdvarint(@ "hash_413fd1c1e39153e6", 0)) {
    return;
  }

  init();
}

function init() {
  powerups::register_powerup("zombie_vision", &function_6638234b060fb05d, &function_3478d59f33c91a70);
}

function function_6638234b060fb05d(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);

  foreach(player in a_players) {
    player thread function_45a100bd472e0989();
  }
}

function function_3478d59f33c91a70() {
  return true;
}

function function_45a100bd472e0989(n_lifetime) {
  self notify(#"hash_e2f1c34395f20370");
  self endon(#"hash_e2f1c34395f20370");
  self endon(#"disconnect");

  if(!isDefined(n_lifetime)) {
    n_lifetime = powerups::function_f379817a62e3850c("zombie_vision");
  }

  thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc("zombie_vision", n_lifetime);

  if(!self.var_bfbec6f94457a756) {
    self.var_bfbec6f94457a756 = 1;
    namespace_9d8e359c3b1041e5::giveperksharedfunc("specialty_zombie_vision");
    thread function_2a4c443657270442();
    thread function_3e3673490956253f();
  }

  pbgpostfxbundlestart(self, "sat_mp_stealth_perks");
  utility::waittill_any_timeout(n_lifetime, "end_powerup_zombie_vision", "death");
  function_82c8acd260a04507();
}

function function_82c8acd260a04507() {
  self notify(#"hash_316041f9f5c357cc");
  namespace_9d8e359c3b1041e5::removeperksharedfunc("specialty_zombie_vision");
  self.var_bfbec6f94457a756 = undefined;
  pbgpostfxbundleend(self, "sat_mp_stealth_perks");
}

function function_2a4c443657270442() {
  self endon(#"hash_316041f9f5c357cc");
  self endon(#"death_or_disconnect");

  while(self.var_bfbec6f94457a756) {
    self waittill(#"giveloadout");
    namespace_9d8e359c3b1041e5::giveperksharedfunc("specialty_zombie_vision");
  }
}

function function_3e3673490956253f() {
  self endon(#"hash_316041f9f5c357cc");
  self endon(#"death_or_disconnect");
  level waittill(#"game_ended");
  self notify(#"end_powerup_zombie_vision");
}