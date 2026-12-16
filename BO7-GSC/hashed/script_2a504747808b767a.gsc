/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2a504747808b767a.gsc
**********************************************/

#using script_5a394a0da1540be7;
#using scripts\common\callbacks;

#namespace namespace_a6faf1ef37255d91;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  namespace_e6b8ff332c074970::register("super_grappling_hook_sm", &function_4e71ecace8426526, &unset_super, &begin_use, &function_42b8ffb39222aa83, undefined, undefined, undefined);
}

function private function_4e71ecace8426526() {
  namespace_e6b8ff332c074970::function_251d165b4a7c89fd("super_grappling_hook_sm");
}

function private unset_super() {
  namespace_e6b8ff332c074970::function_3eefe88676c66a("super_grappling_hook_sm");
}

function private function_198ca32d460c6f1a(callbackparams) {
  namespace_e6b8ff332c074970::function_8b5c1e5efaeccd48("super_grappling_hook_sm", callbackparams, &function_e17dc08128380813, &function_44acf016f264110c, &function_f5003f9cde4967d5);
}

function private begin_use() {
  return namespace_e6b8ff332c074970::beginuse("super_grappling_hook_sm", &function_e17dc08128380813, &function_44acf016f264110c, &function_f5003f9cde4967d5, &cancel, &function_198ca32d460c6f1a);
}

function private function_42b8ffb39222aa83(fromdeath, attacker) {
  return namespace_e6b8ff332c074970::function_44fb742853607576("super_grappling_hook_sm");
}

function private cancel(params) {
  namespace_e6b8ff332c074970::function_4c805b1719fe0f8f("super_grappling_hook_sm");
}

function private function_e17dc08128380813() {
  namespace_e6b8ff332c074970::function_e17dc08128380813("super_grappling_hook_sm");
}

function private function_44acf016f264110c() {
  namespace_e6b8ff332c074970::function_44acf016f264110c("super_grappling_hook_sm");
}

function private function_f5003f9cde4967d5() {
  namespace_e6b8ff332c074970::function_f5003f9cde4967d5("super_grappling_hook_sm");
}