/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_450251d7faaeb638.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\armor;

#namespace specialty_tempered_effect;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tempered_effect", &function_af198edb12d5951f, &function_d91f441ad23fe37e, []);
  }
}

function function_af198edb12d5951f() {
  self.var_84193fdcc9a49702 = &function_1b488e48e206eb59;
  self.var_cb082b28bfcfde57 = 1;
  armor::setarmoromnvars(1);
}

function function_d91f441ad23fe37e() {
  self.var_84193fdcc9a49702 = undefined;
  self.var_cb082b28bfcfde57 = undefined;
  armor::setarmoromnvars(1);
}

function function_1b488e48e206eb59() {
  var_7f13e861765071dd = armor::function_3988e68b87d5acc0();

  if(var_7f13e861765071dd > 1) {
    return ceil(self.maxarmorhealth / (var_7f13e861765071dd - 1));
  }

  return self.maxarmorhealth;
}