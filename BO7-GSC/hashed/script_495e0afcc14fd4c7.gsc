/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_495e0afcc14fd4c7.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\system;
#using scripts\mp\armor;

#namespace namespace_79a0d6920f7c6e7a;

function private autoexec __init__system__() {
  system::register("shields_up", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("shields_up", "time", 180, &enable, &disable, &validation);
}

function enable() {
  self.var_a48163c16d11e1b1 = &function_a01280595b8b126f;
  var_f7439ea00d6f2057 = isDefined(self.armorhealth) && self.maxarmorhealth > 0;

  if(var_f7439ea00d6f2057 && !armor::function_58727dc0f7f004f2()) {
    armor::repair_armor(self.maxarmorhealth);
  }
}

function disable() {
  self.var_a48163c16d11e1b1 = undefined;
}

function validation() {
  if(level.var_d387a7914df3c24a.var_2dc492758425fa76) {
    return false;
  }

  return true;
}

function function_a01280595b8b126f(damage, eattacker, smeansofdeath) {
  return damage * 0.5;
}