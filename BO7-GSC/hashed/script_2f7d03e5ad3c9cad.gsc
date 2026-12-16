/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f7d03e5ad3c9cad.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_engineer_bongo;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  bundle = level.perkbundles["specialty_engineer_bongo"];

  if(!bundle) {
    return;
  }

  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_engineer_bongo");
  }
}