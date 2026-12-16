/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3f9ffea2d56cd514.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_hack_immunity;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_hack_immunity");
  }

  level.var_104d17502c98b3b3 = "specialty_hack_immunity";
}