/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7350b2e8753fbf5c.gsc
**********************************************/

#using script_4ccf8f7e270f2426;
#using script_aa3bac81ad4fc8e;
#using scripts\common\system;

#namespace namespace_e63da00c34c3caf9;

function private autoexec __init__system__() {
  system::register("crate_power", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("crate_power", "event", &event, undefined, &disable);
  magicbox::function_bc58312eca43bd81(&upgrade_weapon);
}

function event() {
  self endon(#"disconnect");
  self endon(#"hash_33780ba4f6ecb073");
  self waittill(#"hash_a28ea66e48e08ef6");
  bgb::function_b62ba460d1b3dac9("crate_power");
}

function disable() {
  self notify(#"hash_33780ba4f6ecb073");
}

function upgrade_weapon(player) {
  if(player bgb::is_enabled("crate_power")) {
    player notify(#"hash_a28ea66e48e08ef6");
    return true;
  }

  return false;
}