/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6598d184badc5570.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\playerhealth;

#namespace specialty_regen_delay_reduced;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_da6626d07f713a85);
}

function function_da6626d07f713a85(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_regen_delay_reduced", &setreduceregendelay, &unsetreduceregendelay, []);
  }
}

function setreduceregendelay() {
  playerhealth::function_fd91e6d94cab77e7(#"hash_9a74bc348f8739cb", getdvarfloat(@ "hash_396fbb6db81e3ff6", 1));
}

function unsetreduceregendelay() {
  playerhealth::function_b1fb4d148779580e(#"hash_9a74bc348f8739cb");
}