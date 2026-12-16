/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_417a9e9e14b84fe0.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace specialty_survivor;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerperk);
  utility::registersharedfunc(#"specialty_survivor", #"hasselfrevive", &function_6be713e6520a2559);
}

function registerperk(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_survivor", &setsurvivor, &unsetsurvivor, []);
  }
}

function setsurvivor() {
  perkbundle = self.var_9842326056fd7207;
  self.var_f99ab24a63e63de7 = perkbundle.var_f99ab24a63e63de7;
}

function unsetsurvivor() {
  self.var_f99ab24a63e63de7 = undefined;
}

function function_6be713e6520a2559() {
  return isDefined(self.perks["specialty_survivor"]) && self.var_f99ab24a63e63de7;
}