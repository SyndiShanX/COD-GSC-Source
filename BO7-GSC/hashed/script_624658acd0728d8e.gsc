/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_624658acd0728d8e.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_heartbreaker;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  bundle = level.perkbundles["specialty_heartbreaker"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_heartbreaker", undefined, undefined, []);
  }
}

function function_fb898e8c8df42098() {}

function function_e6ae320515aa0e2() {}

function function_d90cebad923a8bf7() {}