/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_51dae16929e39f3b.gsc
**********************************************/

#using script_35ea2ad71d73089b;
#using script_aa3bac81ad4fc8e;
#using scripts\common\system;
#using scripts\common\weapon;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_d3f5c682742fd98e;

function private autoexec __init__system__() {
  system::register("hidden_power", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("hidden_power", "activated", 1, undefined, undefined, &validation, &activation);
}

function validation() {
  weapon = self getcurrentweapon();

  if(!self isswitchingweapon() && !weapon::isfistweapon(weapon) && !weapon::iswonderweapon(weapon) && !weapon::iskillstreakweapon(weapon) && !killstreakdeploy::function_9670f0716ada309b(weapon.basename) && !bgb::is_active("fully_packed") && item_weapon::function_fb81bd2fe070faa6(weapon) < 4) {
    return true;
  }

  return false;
}

function activation() {
  weapon = self getcurrentweapon();
  item_weapon::function_40e1cbd0e1f47d1a(weapon, 4);
  wait 0.1;
}