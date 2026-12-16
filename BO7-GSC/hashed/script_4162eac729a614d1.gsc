/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4162eac729a614d1.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_adaptive_ads_speed;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_75836d9c57d82380);
}

function private function_75836d9c57d82380(params) {
  if(isDefined(params.var_a2358848c4408242)) {
    level[[params.var_a2358848c4408242]]("specialty_adaptive_ads_speed", undefined, undefined, []);
  }
}