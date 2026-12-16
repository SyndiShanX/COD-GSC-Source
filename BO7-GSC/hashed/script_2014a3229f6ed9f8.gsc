/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2014a3229f6ed9f8.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace namespace_92d1be8e5bc32cbc;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_cb394207d02fee2a);
}

function function_cb394207d02fee2a(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_glint_smart", &function_ef3bae4b2eb34153, &function_29403771e2524fda);
  }
}

function private function_ef3bae4b2eb34153() {}

function private function_29403771e2524fda() {}