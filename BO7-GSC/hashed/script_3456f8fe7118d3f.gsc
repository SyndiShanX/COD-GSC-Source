/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3456f8fe7118d3f.gsc
*********************************************/

#using script_4ca4a30b15eb95bb;
#using scripts\common\callbacks;

#namespace specialty_snapshot_immunity;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_snapshot_immunity", &function_6ce37c33262c0eae);
  }
}

function function_6ce37c33262c0eae() {
  perks::function_70e4256c5fb41ada("specialty_snapshot_immunity");
}