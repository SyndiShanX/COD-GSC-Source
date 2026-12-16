/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4c975b4a3db50a06.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_gas_damage_mod;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_gas_damage_mod", &function_269a0e60e8e4acc2, &function_bb5a1e97765e5f0f, []);
  }
}

function function_269a0e60e8e4acc2() {
  self.var_a5ac861674d151de = self.var_9842326056fd7207.var_53856aa3bce16192 ?? -0.1;
}

function function_bb5a1e97765e5f0f() {
  self.var_a5ac861674d151de = undefined;
}