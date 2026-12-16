/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7520fed0c59c48c1.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_321a88832f81574b;

function autoexec main() {
  if(getdvarint(@ "hash_5f4c8ff726eb8e87", 0) && !getdvarint(@ "hash_470805a9cd7bcb56", 0)) {
    init();
  }
}

function init() {
  utility::registersharedfunc(#"powerup_full_armor", #"should_drop", &function_66646fcceb16b26f);
  utility::registersharedfunc(#"powerup_full_armor", #"hash_e4345b51bb8f8242", &function_10ea51ee8ff1a4f5);
}

function function_66646fcceb16b26f() {
  return true;
}

function function_10ea51ee8ff1a4f5(chance, context) {
  player = context.player;
  var_bf13b755b360618c = player.armorhealth / player.maxarmorhealth;

  if(var_bf13b755b360618c >= 1) {
    return (chance * 0.25);
  }

  if(var_bf13b755b360618c > 0.5) {
    return chance;
  }

  return chance * 3;
}