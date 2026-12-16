/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6e87829a702e2189.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_mountaineer;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  bundle = level.perkbundles["specialty_mountaineer"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_mountaineer");
  }
}