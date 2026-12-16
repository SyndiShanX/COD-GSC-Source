/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4fd6f044dee48fc3.gsc
**********************************************/

#using script_4ca4a30b15eb95bb;
#using scripts\common\callbacks;

#namespace specialty_emp_resist;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_emp_resist", &function_af25be738f0359e9, &function_aa6c4ae592b43ee2, []);
  }
}

function function_af25be738f0359e9() {
  perks::function_70e4256c5fb41ada("specialty_emp_resist");
  self.var_a28afc32eacfeb65 = self.var_9842326056fd7207.var_916d966f87074c5d ?? 2;
}

function function_aa6c4ae592b43ee2() {
  self.var_a28afc32eacfeb65 = undefined;
}