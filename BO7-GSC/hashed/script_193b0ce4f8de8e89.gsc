/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_193b0ce4f8de8e89.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_no_killstreaks;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_6e11cc74221486f3);
}

function function_6e11cc74221486f3(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_no_killstreaks", &function_a6d8527e3c42e59c, &function_b55dfa7fc1655247);
  }
}

function private function_a6d8527e3c42e59c() {
  callback::add(#"hash_62785a5e7e758499", &function_5d2f362cccc3afbf);
}

function private function_b55dfa7fc1655247() {
  callback::remove(#"hash_62785a5e7e758499", &function_5d2f362cccc3afbf);
}

function function_5d2f362cccc3afbf(params) {
  params.var_d9f054ec9d2d6bdd = 0;
}