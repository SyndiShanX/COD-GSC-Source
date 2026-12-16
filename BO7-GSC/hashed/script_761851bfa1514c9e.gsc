/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_761851bfa1514c9e.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_nodeathicon;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec) && !isDefined(level.scriptperks["specialty_nodeathicon"])) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_nodeathicon", undefined, undefined, []);
  }
}