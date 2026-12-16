/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_549859aa16442ea3.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_hidden_from_location_callouts;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_hidden_from_location_callouts");
  }
}