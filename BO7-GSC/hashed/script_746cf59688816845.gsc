/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_746cf59688816845.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace namespace_f7a8369ec41e8089;

function autoexec main() {
  level callback::add(#"register_perk", &perk_register);
}

function perk_register(params) {
  bundle = level.perkbundles["specialty_speedcola"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_speedcola", undefined, undefined, ["specialty_fastreload", "specialty_faster_field_upgrade", "specialty_quickswap", "specialty_fastoffhand"]);
  }
}