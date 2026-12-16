/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4cc3d82b122287d5.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_missileprediction;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_missileprediction");
  }
}