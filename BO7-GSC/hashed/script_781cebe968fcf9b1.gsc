/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_781cebe968fcf9b1.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_restock;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_6a21be1544039dc5);
}

function function_6a21be1544039dc5(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_restock", undefined, undefined, []);
  }
}