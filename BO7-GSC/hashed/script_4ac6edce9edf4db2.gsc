/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ac6edce9edf4db2.gsc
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