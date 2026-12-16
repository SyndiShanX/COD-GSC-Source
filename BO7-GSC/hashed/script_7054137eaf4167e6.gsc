/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7054137eaf4167e6.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace namespace_c053ab415f5bd8c0;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_71883647e87f9448);
}

function function_71883647e87f9448(params) {
  bundle = level.perkbundles["specialty_guerrilla"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_guerrilla", &function_24816d648631fa27, &function_df3077d9dc30b500, ["specialty_ghost", "specialty_heartbreaker"], &function_75279892a24eb359);
  }
}

function private function_75279892a24eb359() {}

function private function_24816d648631fa27() {}

function private function_df3077d9dc30b500() {}