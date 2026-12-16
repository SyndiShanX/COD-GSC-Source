/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_19e52b43990cf47b.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace namespace_97a502304ee203ff;

function autoexec main() {
  level callback::add(#"register_perk", &perk_register);
}

function perk_register(params) {
  bundle = level.perkbundles["specialty_vulture_aid"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_vulture_aid", undefined, undefined, ["specialty_scavenger_ammo_and_equipment"]);
  }
}