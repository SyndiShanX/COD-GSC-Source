/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3f26875b5f123350.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_tac_resist_br;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_8c08613018dc29a8);
}

function function_8c08613018dc29a8(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tac_resist_br", undefined, undefined, ["specialty_stun_resistance", "specialty_gas_grenade_resist", "specialty_snapshot_immunity", "specialty_frangible_resist", "specialty_shock_resist"]);
  }
}