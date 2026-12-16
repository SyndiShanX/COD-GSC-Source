/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\weapons\underbarrel.gsc
*****************************************************/

#namespace underbarrel;

function function_ad8d55243cf37b5b(var_999d006505f44d71, callbackfn) {
  if(!isDefined(level.var_a62610653347fd8d)) {
    level.var_a62610653347fd8d = [];
  }

  if(!isDefined(callbackfn)) {
    callbackfn = &function_81a7b68207304f08;
  }

  level.var_a62610653347fd8d[var_999d006505f44d71] = callbackfn;
}

function function_c4e95594ac422588(var_999d006505f44d71) {
  if(isDefined(level.var_a62610653347fd8d)) {
    return level.var_a62610653347fd8d[var_999d006505f44d71];
  }
}

function function_81a7b68207304f08() {}