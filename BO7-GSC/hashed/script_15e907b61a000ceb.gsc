/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_15e907b61a000ceb.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\values;

#namespace specialty_faster_field_upgrade;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerperk);
}

function registerperk(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_faster_field_upgrade", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function function_6ce37c33262c0eae() {
  var_285aef9e90d5b24b = self.var_9842326056fd7207.var_7f51fbc2a4951e75 ?? 1;
  val::set("specialty_faster_field_upgrade", "field_upgrade_recharge_mult", var_285aef9e90d5b24b);
}

function function_eff5d9a49fdbc5cd() {
  val::reset("specialty_faster_field_upgrade", "field_upgrade_recharge_mult");
}