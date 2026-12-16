/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_452527e0e870697.gsc
*********************************************/

#using scripts\common\callbacks;

#namespace namespace_aa990b672ca9f125;

function autoexec main() {
  level callback::add(#"register_perk", &perk_register);
}

function perk_register(params) {
  bundle = level.perkbundles["specialty_death_perception"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_death_perception", undefined, undefined, ["specialty_operative"]);
  }
}