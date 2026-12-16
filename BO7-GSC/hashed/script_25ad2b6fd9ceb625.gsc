/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_25ad2b6fd9ceb625.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\powerups;
#using scripts\common\utility;

#namespace namespace_bb0a05dcd8306b9b;

function autoexec main() {
  if(getdvarint(@ "hash_e57295eeedbf41eb", 0)) {
    return;
  }

  init();
}

function init() {
  powerups::register_powerup("zombie_legs", &function_6638234b060fb05d, &function_3478d59f33c91a70);
}

function function_6638234b060fb05d(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);

  foreach(player in a_players) {
    player thread function_e35e0623da0e89ec();
  }
}

function function_3478d59f33c91a70() {
  return true;
}

function function_e35e0623da0e89ec(n_lifetime) {
  self notify(#"hash_81c3cb306caaedf5");
  self endon(#"hash_81c3cb306caaedf5");
  self endon(#"disconnect");

  if(!isDefined(n_lifetime)) {
    n_lifetime = powerups::function_f379817a62e3850c("zombie_legs");
  }

  thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc("zombie_legs", n_lifetime);

  if(!self.var_c7db4a5f206339af) {
    self.var_c7db4a5f206339af = 1;
    namespace_9d8e359c3b1041e5::giveperksharedfunc("specialty_zombie_legs");
    thread function_2a4c443657270442();
  }

  utility::waittill_any_timeout(n_lifetime, "end_powerup_zombie_legs", "death");
  function_574219c5e8771baa();
}

function function_574219c5e8771baa() {
  self notify(#"hash_d18da2883157b811");
  namespace_9d8e359c3b1041e5::removeperksharedfunc("specialty_zombie_legs");
  self.var_c7db4a5f206339af = undefined;
}

function function_2a4c443657270442() {
  self endon(#"hash_d18da2883157b811");
  self endon(#"death_or_disconnect");

  while(self.var_c7db4a5f206339af) {
    self waittill(#"giveloadout");
    namespace_9d8e359c3b1041e5::giveperksharedfunc("specialty_zombie_legs");
  }
}