/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b295a5bc75fb370.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_focus;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_focus", undefined, undefined, ["specialty_viewkick_override", "specialty_improvedholdbreath"]);
  }
}