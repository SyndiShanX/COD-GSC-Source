/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5f4ad25b77b8fee5.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_squad_link;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  bundle = level.perkbundles["specialty_squad_link"];

  if(!bundle) {
    return;
  }

  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_squad_link");
  }
}