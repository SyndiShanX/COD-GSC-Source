/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_485e6f02b07f33fd.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_paranoia;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  bundle = level.perkbundles["specialty_paranoia"];

  if(!bundle) {
    return;
  }

  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_paranoia");
  }
}