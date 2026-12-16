/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7cf71d8fc5759771.gsc
**********************************************/

#using scripts\mp\swim_cp_mp.gsc;
#using scripts\common\callbacks;

#namespace specialty_underwater_breath_time_scaler;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_underwater_breath_time_scaler", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd);
  }
}

function function_6ce37c33262c0eae() {
  self.var_87ca408e836d56cf = &getbreathtime;
  self.var_92e86eaabeacf9ac = self.var_9842326056fd7207.var_92e86eaabeacf9ac;
}

function function_eff5d9a49fdbc5cd() {
  self.var_87ca408e836d56cf = undefined;
  self.var_92e86eaabeacf9ac = undefined;
}

function getbreathtime() {
  var_a496e9668c173020 = swim_cp_mp::getbreathtime();
  return var_a496e9668c173020 * self.var_92e86eaabeacf9ac;
}