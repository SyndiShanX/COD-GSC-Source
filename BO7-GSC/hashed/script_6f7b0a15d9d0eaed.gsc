/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6f7b0a15d9d0eaed.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_awareness;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  bundle = level.perkbundles["specialty_awareness"];

  if(!bundle) {
    return;
  }

  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_awareness");
  }
}