/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4e081c0441676c13.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using script_7df061afe12b8318;
#using scripts\common\system;

#namespace namespace_72c943209a0510e6;

function private autoexec __init__system__() {
  system::register("wall_power", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("wall_power", "event", &event, undefined, &disable);
  wallbuy::function_bc58312eca43bd81(&function_20c2961c820efde0);
}

function event() {
  self endon(#"disconnect");
  self endon(#"hash_b71db7cad8778fc0");
  self waittill(#"hash_1ca3f9339b98b409");
  bgb::function_b62ba460d1b3dac9("wall_power");
}

function disable() {
  self notify(#"hash_b71db7cad8778fc0");
}

function function_20c2961c820efde0(player) {
  if(player bgb::is_enabled("wall_power")) {
    player notify(#"hash_1ca3f9339b98b409");
    return true;
  }

  return false;
}