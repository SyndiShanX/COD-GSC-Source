/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_28580d94b5dbbb8b.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_tactical_recon;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tactical_recon", undefined, undefined, ["specialty_engineer", "specialty_markequipment", "specialty_hack"]);
  }
}