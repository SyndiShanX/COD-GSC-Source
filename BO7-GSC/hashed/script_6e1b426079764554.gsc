/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6e1b426079764554.gsc
**********************************************/

#using script_35ea2ad71d73089b;
#using scripts\mp\pack_a_punch.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\common\system;
#using scripts\common\weapon;

#namespace namespace_4c0c56b0f1aa8481;

function private autoexec __init__system__() {
  system::register("fully_packed", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("fully_packed", "activated", 1, undefined, undefined, &validation, &activation);
}

function activation() {
  weapon = self getcurrentweapon();
  pap_lvl = pack_a_punch::get_pap_level(weapon);
  pack_a_punch::pap_weapon(weapon, pap_lvl, undefined, undefined, undefined, undefined, undefined, 3);
  wait 0.1;
}

function validation() {
  weapon = self getcurrentweapon();
  pap_lvl = pack_a_punch::get_pap_level(weapon);

  if(!self isswitchingweapon() && !weapon::isfistweapon(weapon) && !weapon::iskillstreakweapon(weapon) && !killstreakdeploy::function_9670f0716ada309b(weapon.basename) && !bgb::is_active("hidden_power") && pack_a_punch::can_pap(weapon) && pap_lvl < 3) {
    return true;
  }

  return false;
}