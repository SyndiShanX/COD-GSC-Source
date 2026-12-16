/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7dde60c091bb787.gsc
*********************************************/

#using scripts\common\callbacks;

#namespace specialty_supersprint;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_a8a4a034df7e7ae2);
}

function function_a8a4a034df7e7ae2(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_supersprint", &setsupersprint, &unsetsupersprint, []);
  }
}

function setsupersprint() {}

function unsetsupersprint() {}