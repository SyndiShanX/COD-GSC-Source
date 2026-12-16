/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_39998c5adfbe9193.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_brawler;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  bundle = level.perkbundles["specialty_brawler"];

  if(!bundle) {
    return;
  }

  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_brawler");
  }
}