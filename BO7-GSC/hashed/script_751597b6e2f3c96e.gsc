/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_751597b6e2f3c96e.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\system;
#using scripts\mp\armor;

#namespace namespace_122d27fb85a618eb;

function private autoexec __init__system__() {
  system::register("armor_gettin", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("armor_gettin", "activated", 1, undefined, undefined, &validation, &activation);
}

function activation() {
  function_fdbe2cad6d8bb7e7();
  armor::function_164c824617d7e8d7(armor::function_db9ebf086f67fe92());
}

function validation() {
  if(level.var_d387a7914df3c24a.var_2dc492758425fa76) {
    return false;
  }

  var_3dc0c4e27d22d986 = level.var_1e9e024bcfca2274.var_c02aad60bddb8f16 ?? 669;

  if(self.armorhealth >= var_3dc0c4e27d22d986 && armor::function_917d57b2f6b9d879()) {
    return false;
  }

  return true;
}

function function_fdbe2cad6d8bb7e7(platecarrierlevel) {
  var_3dc0c4e27d22d986 = level.var_1e9e024bcfca2274.var_c02aad60bddb8f16 ?? 669;
  self.platecarrierlevel = 3;
  self.maxarmorhealth = var_3dc0c4e27d22d986;
  armor::setarmorhealth(var_3dc0c4e27d22d986);
  self setclientomnvar("ui_armor_current_level", self.platecarrierlevel);
  self playsoundtoplayer(#"hash_5d23ab82236e9d91", self);
}