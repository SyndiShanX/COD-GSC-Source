/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_474983755094a89b.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_fastcrouchmovement;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_fastcrouchmovement", undefined, undefined, []);
  }
}