/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_382adc28cdadbba9.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_improved_field_upgrades;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_improved_field_upgrades", undefined, undefined, []);
  }
}