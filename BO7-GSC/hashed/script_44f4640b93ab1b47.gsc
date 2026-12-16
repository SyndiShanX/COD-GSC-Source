/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_44f4640b93ab1b47.gsc
**********************************************/

#namespace uav_manager;

function function_7ec01a0dd5083696() {
  level.var_1de0def30019bb84 = [];
  level thread function_a0e799a2b9de8a1c();
  level thread function_ab166b49f4b3d675();
}

function function_a0e799a2b9de8a1c() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"hash_fc9491904a48b49d", uavowner, uavtype);

    if(!isDefined(uavowner) || isbot(uavowner)) {
      continue;
    }

    level.var_1de0def30019bb84[uavowner getentitynumber()] = uavowner;
  }
}

function function_ab166b49f4b3d675() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"uav_finished", uavowner);

    if(isbot(uavowner)) {
      continue;
    }

    if(isDefined(uavowner)) {
      level.var_1de0def30019bb84[uavowner getentitynumber()] = undefined;
    }

    level.var_1de0def30019bb84 = function_5713d46873b29625(level.var_1de0def30019bb84);
  }
}

function function_ed10eddbbc9b44ea() {
  return level.var_1de0def30019bb84.size > 0;
}