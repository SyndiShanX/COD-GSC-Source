/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c51763878e291f8.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\system;
#using scripts\mp\common\powerups\nuke;

#namespace namespace_f6e2bdc9ef1ffc75;

function private autoexec __init__system__() {
  system::register("tactical_diffusion", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("tactical_diffusion", "event", &event, undefined, &disable);
  nuke::function_5fc13fc2a1497523(&function_fd7d724793ce9e01);
  level.var_49f88fccd9b10cde = &function_bfb364ac125e367e;
}

function event() {
  self endon(#"disconnect");
  self endon(#"hash_5618202e548d8c6b");
  self waittill(#"hash_c280a0e70dc71d4c");
  bgb::function_b62ba460d1b3dac9("tactical_diffusion");
}

function disable() {
  self notify(#"hash_5618202e548d8c6b");
}

function function_fd7d724793ce9e01(a_players, root) {
  if(bgb::is_enabled("tactical_diffusion")) {
    self notify(#"hash_c280a0e70dc71d4c");

    if(isDefined(root.var_f7fa4db43a2eba8e)) {
      foreach(player in a_players) {
        player playlocalsound(#"hash_83d35f3ab78437ad");
        player[[root.var_f7fa4db43a2eba8e]](#"powerup_nuke", 2000);
      }
    }

    self.var_e1e23a6d9f1887af = undefined;
    return true;
  }

  return false;
}

function function_bfb364ac125e367e(pickupplayer) {
  if(pickupplayer bgb::is_enabled("tactical_diffusion") && self.str_powerup == "nuke") {
    return 1;
  }
}