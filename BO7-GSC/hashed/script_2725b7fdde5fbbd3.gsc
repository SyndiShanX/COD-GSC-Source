/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2725b7fdde5fbbd3.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_mobility;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  bundle = level.perkbundles["specialty_mobility"];

  if(!bundle) {
    return;
  }

  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_mobility");
  }
}