/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_389edbf225c8f103.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\perks\perks;

#namespace specialty_snapshot_immunity;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_snapshot_immunity");
  }
}

function function_6ce37c33262c0eae() {
  perks::function_70e4256c5fb41ada("specialty_snapshot_immunity");
}