/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_53df38078854d5d5.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_ammo_on_kill;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_ammo_on_kill", &function_c3ab919af19042b8);
    level callback::add(#"on_ai_killed", &function_48ca7485cd41b9e3);
  }
}

function private function_48ca7485cd41b9e3(params) {
  if(isPlayer(params.eattacker) && isDefined(params.eattacker.perks["specialty_ammo_on_kill"])) {
    params.eattacker endon(#"death");
    params.eattacker endon(#"hash_255a14471cab1008");
    weaponobj = params.eattacker getcurrentweapon();
    giveextraammo(params, weaponobj);
  }
}

function private giveextraammo(params, weaponobj) {
  var_b11feea92c35d08e = weaponclipsize(weaponobj);
  var_83e55048826dcd05 = params.eattacker getweaponammoclip(weaponobj);
  var_15ac9e3e7f01d917 = level.perkbundles["specialty_ammo_on_kill"].var_1d357a80f0734c49;
  var_473334703aff960b = var_b11feea92c35d08e * var_15ac9e3e7f01d917;
  var_69aa53f0f43e7f94 = var_b11feea92c35d08e - var_83e55048826dcd05;
  var_3979ac92dcea1e1 = min(var_473334703aff960b + var_83e55048826dcd05, var_b11feea92c35d08e);
  params.eattacker setweaponammoclip(weaponobj, int(var_3979ac92dcea1e1));
}

function function_c3ab919af19042b8() {
  if(isPlayer(self)) {
    self notify(#"hash_255a14471cab1008");
  }
}