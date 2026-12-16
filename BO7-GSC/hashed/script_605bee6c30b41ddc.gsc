/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_605bee6c30b41ddc.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_warhead;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_warhead", undefined, undefined, ["specialty_quickswap", "specialty_fastreload", "specialty_fastoffhand"]);
  }
}