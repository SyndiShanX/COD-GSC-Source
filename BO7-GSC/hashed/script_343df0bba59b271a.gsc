/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_343df0bba59b271a.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_reviver_time_mod;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_reviver_time_mod", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd);
  }
}

function function_6ce37c33262c0eae() {
  if(!isDefined(self.var_9842326056fd7207.var_e00586a2cf682662)) {
    return;
  }

  self.var_ee80ad773b7fac32 = {
    #var_81cdaf2a2b747524: self.var_9842326056fd7207.var_81cdaf2a2b747524, #var_996add39bd6ff1a5: self.var_9842326056fd7207.var_e00586a2cf682662
  };
}

function function_eff5d9a49fdbc5cd() {
  self.var_ee80ad773b7fac32 = undefined;
}