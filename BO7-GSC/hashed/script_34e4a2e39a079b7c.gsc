/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_34e4a2e39a079b7c.gsc
**********************************************/

#using script_15e6b184d5b89912;
#using script_2dd474dd34f5b91d;
#using script_3209986df625a813;
#using script_39d6745b45df6997;
#using script_4107cebe8eda1cd9;
#using script_4a1f816afb4feb90;
#using script_4d02849d4f22cc43;
#using script_4ee830036b13cf86;
#using script_52b84e9c2380dcaf;
#using script_56413c6de5ff86d4;
#using script_568e616e7bced6de;
#using script_61c8255f1a851f23;
#using script_66e44b031800298f;
#using script_6f918cddb2eb977e;
#using scripts\common\utility;
#using scripts\common\vehicle_omnvar_utility;
#using scripts\killstreaks\killstreak_shared;
#using scripts\killstreaks\sentry_gun;
#using scripts\killstreaks\toma_strike;
#using scripts\mp\killstreaks\helper_drone;
#using scripts\mp\killstreaks\hover_jet;
#using scripts\mp\killstreaks\nuke;
#using scripts\mp\utility\game_utility;

#namespace init;

function init() {
  if(getdvarint(@ "hash_e6afce2cf5cf7515", 0) == 1) {
    return;
  }

  if(getdvarint(@ "hash_742caa13b3c2e685", 0) == 1) {
    return;
  }

  utility::issharedfuncdefined(#"killstreak", #"init", 1);

  [[utility::getsharedfunc(#"killstreak", #"init")]]();
  function_a1338798aedc37e0();
  killstreak_shared::function_38dc8b5c461532cb();
  level thread function_98488fc133c50316();
  level thread airdrop::init();
  level thread airstrike::init();
  level thread juggernaut::init();
  level thread toma_strike::init();
  level thread uav::init();
  level thread helper_drone::init();
  level thread manual_turret::init();
  level thread emp_drone_targeted::init();
  level thread nuke::init();
  level thread emp_drone::init();
  level thread auto_drone::init();
  level thread cluster_spike::init();
  level thread assault_drone::init();
  level thread sentry_gun::init();
  level thread uav_bigmap::init();

  if(!isbrgamemode()) {
    level thread hover_jet::init();
    level thread cruise_predator::init();
    level thread white_phosphorus::init();
    level thread chopper_support::init();
  }
}

function function_a1338798aedc37e0() {
  leveldataforvehicle = vehicle_omnvar::clear_data("killstreak", 1);
  leveldataforvehicle.warningbits["missileLocking"] = 2;
  leveldataforvehicle.warningbits["burningDown"] = 1;
  leveldataforvehicle.warningbits["missileIncoming"] = 4;
}

function function_98488fc133c50316() {
  if(level.scripted_spawner_func && level.scripted_spawner_func.size > 0) {
    utility::flag_wait("strike_init_done");
  }

  level.heli_structs_entrances = game_utility::getlocalestructarray("ks_heli_entrance");
  level.heli_structs_goals = game_utility::getlocalestructarray("ks_heli_goal");
  level.heli_structs_paths = game_utility::getlocalestructarray("ks_heli_path");
}