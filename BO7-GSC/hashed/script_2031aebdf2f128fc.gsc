/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2031aebdf2f128fc.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_gungho;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_gungho", undefined, undefined, []);
  }
}