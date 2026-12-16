/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5555ca219bd3fe8d.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_grenade_expert;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_grenade_expert", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function function_6ce37c33262c0eae() {
  self.var_4e965e2c106162e3 = self.var_9842326056fd7207.var_4e965e2c106162e3 ?? 1.15;
  self setgrenadethrowscale(self.var_4e965e2c106162e3);
}

function function_eff5d9a49fdbc5cd() {
  self.var_4e965e2c106162e3 = undefined;
  self setgrenadethrowscale(1);
}