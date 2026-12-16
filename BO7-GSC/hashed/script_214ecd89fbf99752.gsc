/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_214ecd89fbf99752.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_iron_lungs;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  bundle = level.perkbundles["specialty_iron_lungs"];

  if(!bundle) {
    return;
  }

  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_iron_lungs");
  }
}