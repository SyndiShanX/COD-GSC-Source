/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_706e6ff5e6be79e6.gsc
**********************************************/

#using script_16703a7a81b5d957;
#using scripts\common\callbacks;

#namespace specialty_reload_on_switch;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_reload_on_switch", &perkfunctions::function_b171574387e7502e, &perkfunctions::function_27bc83ee3dea9e27);
  }
}