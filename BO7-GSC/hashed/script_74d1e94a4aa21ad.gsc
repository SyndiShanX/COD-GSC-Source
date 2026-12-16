/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_74d1e94a4aa21ad.gsc
*********************************************/

#using scripts\common\callbacks;

#namespace specialty_fastreload;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_fastreload");
  }
}