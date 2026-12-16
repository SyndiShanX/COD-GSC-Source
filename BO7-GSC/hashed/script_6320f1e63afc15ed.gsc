/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6320f1e63afc15ed.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_sixth_sense_immune;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_sixth_sense_immune");
  }
}