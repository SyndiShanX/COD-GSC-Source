/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_11104e5b63e51325.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_reinforced;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  bundle = level.perkbundles["specialty_reinforced"];

  if(!bundle) {
    return;
  }

  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_reinforced");
  }
}