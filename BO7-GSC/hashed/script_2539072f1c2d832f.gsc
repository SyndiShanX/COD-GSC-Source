/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2539072f1c2d832f.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_silentkill;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  bundle = level.perkbundles["specialty_silentkill"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_silentkill", &function_f30878834c988577, &function_96305bc682a0cd22, [], &function_8e31caf9d8c4e7dd);
  }
}

function function_8e31caf9d8c4e7dd() {}

function function_f30878834c988577() {}

function function_96305bc682a0cd22() {}