/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5cd9fc967ec1355d.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_enemy_proximity_awareness_immunity;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_enemy_proximity_awareness_immunity", &function_594cb0735525551a, &function_31aa28c7a2831dc5, []);
  }
}

function function_594cb0735525551a() {
  self.var_d8921f45ab85950 = 1;
}

function function_31aa28c7a2831dc5() {
  self.var_d8921f45ab85950 = undefined;
}