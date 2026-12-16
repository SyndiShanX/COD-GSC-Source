/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6c9e04236b2b0469.gsc
**********************************************/

#using script_4ca4a30b15eb95bb;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\common\equipment\gas_grenade.gsc;
#using scripts\common\callbacks;

#namespace specialty_gas_grenade_resist;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_gas_grenade_resist", &function_7677e5d8f7c742ce, &function_4e32d86ebfb2dd4f, []);
  }
}

function function_7677e5d8f7c742ce() {
  perks::function_70e4256c5fb41ada("specialty_gas_grenade_resist");

  if(player::isreallyalive()) {
    return;
  }

  gas_grenade::gas_updateplayereffects();
}

function function_4e32d86ebfb2dd4f() {
  if(player::isreallyalive()) {
    return;
  }

  gas_grenade::gas_updateplayereffects();
}