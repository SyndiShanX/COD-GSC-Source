/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_532c98b8a7cb3c9f.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_reduce_regen_delay_on_plate;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_cb0d1a7e76480297);
}

function function_cb0d1a7e76480297(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_reduce_regen_delay_on_plate", undefined, undefined, []);
  }
}