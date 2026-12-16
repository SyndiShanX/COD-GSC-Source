/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_504be59841e1b250.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_explosive_regen_halt_immunity;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_explosive_regen_halt_immunity", &function_4099243f539876bf, &function_6059f2dd5382da06, []);
  }
}

function function_4099243f539876bf() {
  self.var_5391de7dd0fbd58b = 1;
}

function function_6059f2dd5382da06() {
  self.var_5391de7dd0fbd58b = 0;
}