/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_39fb6a2afbc9132c.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\weapons;

#namespace specialty_viewkick_override;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_viewkick_override", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function function_6ce37c33262c0eae() {
  self.overrideviewkickscale = self.var_9842326056fd7207.overrideviewkickscale ?? 0.7;
  self.overrideviewkickscaledmr = self.var_9842326056fd7207.overrideviewkickscaledmr ?? 0.7;
  self.overrideviewkickscalesniper = self.var_9842326056fd7207.overrideviewkickscalesniper ?? 0.7;
  self.overrideviewkickscalepistol = self.var_9842326056fd7207.overrideviewkickscalepistol ?? 0.7;
  weapons::updateviewkickscale();
}

function function_eff5d9a49fdbc5cd() {
  self.overrideviewkickscale = undefined;
  self.overrideviewkickscaledmr = undefined;
  self.overrideviewkickscalesniper = undefined;
  self.overrideviewkickscalepistol = undefined;
  weapons::updateviewkickscale();
}