/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_26c221dbf6b6d9f1.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\system;

#namespace namespace_8af9e49601260c0f;

function private autoexec __init__system__() {
  system::register(#"hash_d9d452697611cb28", undefined, undefined, &post_main);
}

function private post_main() {
  level zombie_utils::function_dfae6a5bd222c586(&function_17fdfda41f9aa95a);
}

function private function_17fdfda41f9aa95a(dmg_struct) {
  if(dmg_struct.sweapon.basename != "sat_sm_serval_mp") {
    return dmg_struct.idamage;
  }

  if(dmg_struct.smeansofdeath != "MOD_MELEE") {
    return dmg_struct.idamage;
  }

  if(!dmg_struct.objweapon hasattachmenthash(%"sat_bar_spike_sm_serval")) {
    return dmg_struct.idamage;
  }

  idamage = dmg_struct.idamage;
  current_round = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  var_badf3969c180f704 = isalive(self) ? zombie_utils::function_4bf8f8029470b1a() : undefined;

  if(isDefined(var_badf3969c180f704)) {
    var_4feed796664d10af = int(max(current_round, var_badf3969c180f704));
  } else {
    var_4feed796664d10af = current_round;
  }

  var_bf311a89c929edce = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", var_4feed796664d10af);

  if(isDefined(var_bf311a89c929edce)) {
    idamage = max(var_bf311a89c929edce * 1, idamage);
  }

  return idamage;
}