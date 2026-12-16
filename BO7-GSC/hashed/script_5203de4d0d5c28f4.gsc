/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5203de4d0d5c28f4.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_enemy_ads_awareness_immunity;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_enemy_ads_awareness_immunity", &function_df44041306d64b9b, &function_a1865ea45108dc28, []);
  }
}

function function_df44041306d64b9b() {
  self.var_36a00ee4342585a9 = 1;
}

function function_a1865ea45108dc28() {
  self.var_36a00ee4342585a9 = undefined;
}