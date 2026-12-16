/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_40e362932d009418.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_outlander_bongo;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  bundle = level.perkbundles["specialty_outlander_bongo"];

  if(!bundle) {
    return;
  }

  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_outlander_bongo");
  }
}