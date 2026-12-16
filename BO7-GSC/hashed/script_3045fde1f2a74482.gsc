/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3045fde1f2a74482.gsc
**********************************************/

#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_murder_holes.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\gametypes\zm_rb_survival.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_pap_quest.gsc;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_df63222e81d7b3dd;

function private autoexec __init__system__() {
  system::register(#"hash_fea238716a02c6b2", undefined, &function_408dbe4a2e047034, &function_ca005139d3dfffeb);
}

function private function_408dbe4a2e047034() {
  if(!function_494616db66c84e53()) {
    return;
  }
}

function private function_ca005139d3dfffeb() {
  if(!function_494616db66c84e53()) {
    return;
  }

  level.var_d78277198d5eb19c = ["zone_main_keep_roof", "zone_keep_east_path", "zone_keep_phd"];
  level utility::flag_wait("scriptables_ready");
  var_7c06ccff26c8744e = utility::getStruct("pedestal");
  var_871e06c56fc8ad07 = spawnscriptable(%"hash_689538f63d2319e2", var_7c06ccff26c8744e.origin, var_7c06ccff26c8744e.angles);
  var_871e06c56fc8ad07 utility::function_7c10ea82c1e305b8("visual", "pedestal");
  var_1aa42e0234c5d37d = utility::getStruct("seed");
  var_254898f77e247928 = utility::spawn_model(%"sat_zm_world_seed", var_1aa42e0234c5d37d.origin, var_1aa42e0234c5d37d.angles);
  level thread function_6e768e27593c3006();
  level thread function_27d2fd641bfe2f13();
  level thread function_afc850e22470f90f();
  level thread function_ed12c05f934569c0();
  level thread function_78bc51641649e16b();
  level utility::flag_set("completed_ww_step_6");
}

function function_ed12c05f934569c0() {
  level endon(#"game_ended");
  utility::flag_wait("zone_setup_finished");
  zone_manager::function_b59ce32b3b1a7b17("zone_main_keep_west_path_b", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_main_keep_west_path_a", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_main_keep_jump_zone_02_eave", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_main_keep_jump_zone_02", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_main_keep_top", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_main_keep_roof_b", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_main_keep_roof_a", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_main_keep_east_path_b", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_main_keep_east_path_a", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_main_keep_2nd_floor_a", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_main_keep_2nd_floor_b", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_main_keep_2nd_floor_c", 0);
  zone_manager::function_b59ce32b3b1a7b17("zone_main_keep_2nd_floor_d", 0);
}

function private function_6e768e27593c3006() {
  level utility::flag_wait("doorbuy_init_complete");

  for(i = 1; i <= 7; i++) {
    foreach(door_trigger in getEntArray("doorbuy_powered_door_" + i, "target2")) {
      door_trigger triggerdisable();
    }
  }
}

function private function_494616db66c84e53() {
  if(!game_utility::function_21211f3255f8ea58()) {
    return false;
  }

  poiname = zm_rb_survival::function_64c3a9143299dacb();

  if(poiname != "castle") {
    return false;
  }

  return true;
}

function private function_27d2fd641bfe2f13() {
  level endon(#"game_ended");
  level thread namespace_b3e148c395ea82a6::function_fa6edc60a0aca661();
  level utility::flag_wait("door_main_keep_to_top");
  level thread namespace_b3e148c395ea82a6::function_12458eec1bd8398a();
  level thread namespace_b3e148c395ea82a6::function_c5c35251fae794dc();
  level val::set("power_on", "task_logic_activate", 1);
  level utility::flag_set("power_on");
}

function function_afc850e22470f90f() {
  level endon(#"game_ended");
  level utility::flag_wait("mh_ready");
  wait 2;
  var_e64021cb4535c962 = utility::getStructArray("murder_holes_trap");

  foreach(s in var_e64021cb4535c962) {
    if(s.script_noteworthy != "mh_root_4") {
      continue;
    }

    namespace_2a44b5ee81b1439d::function_9ceca8d29317aa92(s);

    if(s.var_7c2b709771f7223c) {
      foreach(Komainu in s.var_7c2b709771f7223c) {
        Komainu freescriptable();
      }
    }

    foreach(s_switch in s.var_8cb293bbcf96b67) {
      if(s_switch.interact) {
        s_switch.interact freescriptable();
      }
    }

    foreach(Ghost in s.var_86e98321458786e6) {
      Ghost.var_df00f5fbf4a6d195 = 1;
    }
  }
}

function function_78bc51641649e16b() {
  level endon(#"game_ended");
  var_985cb145ab84e15b = 300;

  for(var_7d106c051f8f731 = 0; var_7d106c051f8f731 < var_985cb145ab84e15b; var_7d106c051f8f731++) {
    if(!isDefined(level.var_a16b5dd6fd77ddf3) || !isDefined(level.var_1d03be60f0a95b1c)) {
      waitframe();
      continue;
    }

    var_ac0856a130fa4e3c = 1;

    foreach(zone_spawner in level.var_a16b5dd6fd77ddf3) {
      if(!isDefined(zone_spawner.processed)) {
        var_ac0856a130fa4e3c = 0;
        break;
      }
    }

    if(var_ac0856a130fa4e3c) {
      break;
    }

    waitframe();
  }

  if(!isDefined(level.var_a16b5dd6fd77ddf3)) {
    level.var_a16b5dd6fd77ddf3 = utility::getStructArray("zone_agent_spawn", "targetname");
  }

  if(!isDefined(level.var_a16b5dd6fd77ddf3) || !isDefined(level.var_1d03be60f0a95b1c)) {
    return;
  }

  var_9374e356f0c0616e = [];

  foreach(zone_spawner in level.var_a16b5dd6fd77ddf3) {
    if(!isDefined(zone_spawner.origin)) {
      continue;
    }

    if(distancesquared(zone_spawner.origin, (509.487, -19148.8, 710.55)) <= squared(64)) {
      var_9374e356f0c0616e[var_9374e356f0c0616e.size] = zone_spawner;
    }
  }

  if(var_9374e356f0c0616e.size <= 0) {
    return;
  }

  var_8f5968adf783a8ef = [];

  foreach(zone_spawner in level.var_a16b5dd6fd77ddf3) {
    if(arraycontains(var_9374e356f0c0616e, zone_spawner)) {
      continue;
    }

    var_8f5968adf783a8ef[var_8f5968adf783a8ef.size] = zone_spawner;
  }

  level.var_a16b5dd6fd77ddf3 = var_8f5968adf783a8ef;

  foreach(zone_name, zone_spawners in level.var_1d03be60f0a95b1c) {
    if(!isDefined(zone_spawners)) {
      continue;
    }

    var_7bd68029193a6a94 = [];

    foreach(zone_spawner in zone_spawners) {
      if(arraycontains(var_9374e356f0c0616e, zone_spawner)) {
        continue;
      }

      var_7bd68029193a6a94[var_7bd68029193a6a94.size] = zone_spawner;
    }

    level.var_1d03be60f0a95b1c[zone_name] = var_7bd68029193a6a94;
  }

  foreach(zone_spawner in level.var_a16b5dd6fd77ddf3) {
    if(!isDefined(zone_spawner.var_b22f57e5ead24090)) {
      continue;
    }

    var_cfdb7fe1ef9b8288 = [];

    foreach(var_443319fd39b5cd43 in zone_spawner.var_b22f57e5ead24090) {
      if(arraycontains(var_9374e356f0c0616e, var_443319fd39b5cd43)) {
        continue;
      }

      var_cfdb7fe1ef9b8288[var_cfdb7fe1ef9b8288.size] = var_443319fd39b5cd43;
    }

    zone_spawner.var_b22f57e5ead24090 = var_cfdb7fe1ef9b8288;
  }
}