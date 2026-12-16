/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_10ca030284f826a1.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace agility;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_a9cc26118dbe6ea);
}

function function_a9cc26118dbe6ea(params) {
  bundle = level.perkbundles["specialty_agility"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_agility");
  }
}