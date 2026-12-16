/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14ff68e04ce18545.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_tac_resist;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_8c08613018dc29a8);
}

function function_8c08613018dc29a8(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_tac_resist", undefined, undefined, ["specialty_stun_resistance", "specialty_emp_resist", "specialty_gas_grenade_resist", "specialty_scrambler_resist", "specialty_snapshot_immunity"]);
  }
}