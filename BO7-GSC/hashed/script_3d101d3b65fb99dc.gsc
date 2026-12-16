/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3d101d3b65fb99dc.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_fire_resistance;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_fire_resistance", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, [], undefined);
  }
}

function function_6ce37c33262c0eae() {
  if(isDefined(self.var_25bf9cab220c6b00)) {
    return;
  }

  self.var_25bf9cab220c6b00 = self.var_9842326056fd7207.var_f7a12ed204e7125a ?? 50;
}

function function_eff5d9a49fdbc5cd() {
  self.var_25bf9cab220c6b00 = undefined;
}