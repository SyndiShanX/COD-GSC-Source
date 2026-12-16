/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_rb.gsc
*****************************************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_usurped_power.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_lighting.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_quest_fork_ee.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\doorbuy.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_phone.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_b390d82c7dc91370;

function init() {
  level callback::add("on_round_start", &on_round_start);
  level callback::add("special_round_start", &function_6a557739a5670f03);
  level callback::add("special_round_end", &function_67676c5dcf086796);
  level callback::add("doorbuy_opened", &function_16590b0715c21580);
  level callback::add("on_zombie_ai_killed", &function_702c650fe42c7f2a);
  level callback::add("on_zombie_ai_killed", &function_fe190410f2fa2802);
  level callback::add(#"game_ended", &on_game_ended);
  level callback::add(#"player_connect", &function_6dd3acc93fbb515e);
  level callback::add(#"player_disconnect", &function_762dcb6d5df2da6b);
  level callback::add(#"player_disconnect", &function_6c48546d2605cf48);
  level callback::add(#"hash_5b8b82c2527d7aa2", &function_25385c89de250b55);
  level callback::add(#"hash_347b41546632b85a", &function_272ebe68c945c463);
  level utility::registersharedfunc(#"scarab_rain", #"hash_bd3ce90cea3f86b5", &function_7b12e1e25549d6e4);
  level utility::registersharedfunc(#"scarab_rain", #"hash_efe074ec11372361", &function_f4ab1277de839732);
  level._effect[#"hash_5b258c3fd26f55c4"] = loadfxasset("vfx_sat_levels_zm_firefly_the_fog_despawn");
  level._effect[#"hash_5b5db66e0adb4b38"] = loadfxasset("vfx_sat_levels_zm_firefly_the_fog_despawn_callisto");
  level.var_824b6ad533e38010 = &function_b434e4e4797c7417;
  level.var_cf1e7c54e92a83ff = 0;
  level.var_a5c5eceb906ed2cc = 0;

  if(!isDefined(level.var_826c2033d912172c)) {
    level.var_826c2033d912172c = [];
  }

  if(!isDefined(level.var_ea59489f1916a390)) {
    level.var_ea59489f1916a390 = level.getspawnpoint;
  }

  level.getspawnpoint = &function_529cc4f7c5318b80;
  level.var_f94278b2fd45aaf3 = &function_3ba241a9b6b732d5;
  level.var_654073823a58b613 = &function_d540551039ceab39;

  foreach(zone_name in ["zone_safehouse_interior_upper_bedroom_1", "zone_safehouse_interior_upper_bedroom_2", "zone_safehouse_interior_lower", "zone_safehouse_interior_upper", "zone_safehouse_exterior"]) {
    zone_spawner::function_3d210dfed7f384df("zombie_loom", zone_name);
    zone_spawner::function_3d210dfed7f384df("zombie_abom", zone_name);
  }

  level thread function_a35b1ea4c087329f();
  level thread function_73d1a26d8a9a0ae6(0);
  level.var_7f29a2c7fe5ec0ef = &function_3e3297b71b785f46;
  level.var_609a4c84665ec35 = &function_391057f2a7d79035;
  zm_sat_scarab_phone::init();

  function_55c4ec54c30b01a1();

  level utility::flag_wait("scriptables_ready");
  var_b75aab2674b75dbd = utility::getStructArray("hotfix_rock", "targetname");

  foreach(rock in var_b75aab2674b75dbd) {
    spawnscriptable(rock.script_noteworthy, rock.origin, rock.angles, undefined, function_67b78af3c33ac9a8(rock.script_float));
  }

  var_11e67593d01bdef7 = utility::getStructArray("hotfix_doorbuy_clip", "targetname");

  foreach(clip in var_11e67593d01bdef7) {
    clip.var_ace3abd1d884f155 = spawnscriptable("sat_zm_hotfix_doorbuy_clip", clip.origin, clip.angles);

    if(clip.var_ace3abd1d884f155) {
      clip thread function_bc0d21fc8fe5d52d();
    }
  }

  level thread function_beb133c98d86cc9c();
  level thread function_95fac61c9dfe5b5d();
}

function function_95fac61c9dfe5b5d() {
  level endon(#"game_ended");
  level utility::flag_wait("airdrop_init_crate_data");

  if(level.cratedropdata && isDefined(level.cratedropdata.heliheight)) {
    level.cratedropdata.heliheight = undefined;
  }
}

function function_beb133c98d86cc9c() {
  level endon(#"game_ended");
  level utility::flag_wait("doorbuy_init_complete");

  foreach(door in level.a_s_doorbuys) {
    if(door.target2 == "doorbuy_door_5") {
      foreach(var_de4fa76953b002e5 in door.doors) {
        if(isDefined(var_de4fa76953b002e5) && isDefined(var_de4fa76953b002e5.classname) && var_de4fa76953b002e5.classname == "trigger_multiple" && isDefined(var_de4fa76953b002e5.var_954ab25ca7274839)) {
          var_de4fa76953b002e5.var_954ab25ca7274839 freescriptable();
        }
      }
    }
  }
}

function function_bc0d21fc8fe5d52d() {
  level endon(#"game_ended");

  if(!self.script_noteworthy) {
    return;
  }

  level utility::flag_wait(self.script_noteworthy);
  self.var_ace3abd1d884f155 freescriptable();
}

function private function_3ba241a9b6b732d5() {
  self endon(#"death_or_disconnect");

  if(!isalive(self)) {
    return;
  }

  if(utility::ent_flag("is_usurped_power_grabbed")) {
    namespace_e9c7b42a427c6c3a::function_3ba241a9b6b732d5();
    return;
  }

  if(namespace_4c64e8bb2b1438de::function_d7c5362769797706(self getcurrentweapon())) {
    namespace_4c64e8bb2b1438de::function_72a8e3b2588248bb(undefined, 1);
  }
}

function private function_529cc4f7c5318b80() {
  if(!self.hasspawned && !zm_save::function_fcccc3d2a616b1c7() && (!utility::flag("begin_round_logic") || !level.var_a4dcfacd7ce9e0f5)) {
    spawn_points = utility::getStructArray("initial_spawn_points", "targetname");
    var_ed5654f2cc053915 = [];
    var_777dd96d7b1fcabe = [];

    foreach(spawn_point in spawn_points) {
      if(spawn_point.script_label == "spawn_room_1") {
        var_ed5654f2cc053915[var_ed5654f2cc053915.size] = spawn_point;
        continue;
      }

      if(spawn_point.script_label == "spawn_room_2") {
        var_777dd96d7b1fcabe[var_777dd96d7b1fcabe.size] = spawn_point;
      }
    }

    if(var_ed5654f2cc053915.size > 0 && var_777dd96d7b1fcabe.size > 0) {
      if(!isDefined(level.var_75feb18bc1b1da09)) {
        if(utility::cointoss()) {
          level.var_75feb18bc1b1da09 = 0;
        } else {
          level.var_75feb18bc1b1da09 = 1;
        }
      }

      var_c3b4c6f6a1669a38 = function_6f6c6617bcd265e0();
      var_53a8ae1e8831d59c = var_ed5654f2cc053915;
      var_e2723c2c6425b7c6 = var_777dd96d7b1fcabe;

      if(var_c3b4c6f6a1669a38.room_index == 0) {
        var_2a89d5e7d3f0b14b = var_53a8ae1e8831d59c;
      } else {
        var_2a89d5e7d3f0b14b = var_e2723c2c6425b7c6;
      }

      spawn_point = var_2a89d5e7d3f0b14b[var_c3b4c6f6a1669a38.var_d97c1d887461ab3b % var_2a89d5e7d3f0b14b.size];
      spawn_point.index = self getentitynumber();
      return spawn_point;
    }
  }

  return [[level.var_ea59489f1916a390]]();
}

function private function_6f6c6617bcd265e0() {
  player_num = self getentitynumber();
  assignment = level.var_826c2033d912172c[player_num];

  if(isDefined(assignment)) {
    return assignment;
  }

  room_index = function_14b2923fbbd7c43f();
  assignment = {
    #var_d97c1d887461ab3b: function_41601bfaa8708bbe(room_index), #room_index: room_index
  };
  level.var_826c2033d912172c[player_num] = assignment;
  return assignment;
}

function private function_14b2923fbbd7c43f() {
  var_eb0555b8707b22e2 = function_41601bfaa8708bbe(0);
  var_148cb9bf3fd49fcc = function_41601bfaa8708bbe(1);

  if(var_eb0555b8707b22e2 < var_148cb9bf3fd49fcc) {
    return 0;
  }

  if(var_148cb9bf3fd49fcc < var_eb0555b8707b22e2) {
    return 1;
  }

  return level.var_75feb18bc1b1da09;
}

function private function_41601bfaa8708bbe(room_index) {
  player_count = 0;

  foreach(assignment in level.var_826c2033d912172c) {
    if(isDefined(assignment) && assignment.room_index == room_index) {
      player_count++;
    }
  }

  return player_count;
}

function private function_6c48546d2605cf48(params) {
  level.var_826c2033d912172c[self getentitynumber()] = undefined;
}

function function_3e3297b71b785f46() {
  if(level.var_cf1e7c54e92a83ff || level.var_a5c5eceb906ed2cc) {
    level.var_7f29a2c7fe5ec0ef = undefined;
    return 1;
  }

  return 1.5;
}

function function_d540551039ceab39() {
  level endon(#"game_ended");

  if(function_2e2efdce3be6826b()) {
    var_876df33c4d1c4f08 = ["zone_safehouse_interior_upper_bedroom_1", "zone_safehouse_interior_upper_bedroom_2", "zone_safehouse_interior_lower", "zone_safehouse_interior_upper", "zone_safehouse_exterior"];
  } else {
    if(!isDefined(level.var_9d6633638a1fd39d)) {
      level.var_9d6633638a1fd39d = [];
    }

    if(level.var_9d6633638a1fd39d.size == 0) {
      all_zones = zone_manager::function_3a8bdac72d732eda();

      foreach(zone in all_zones) {
        if(!function_95af7a773f7c57d1(zone.zone_name)) {
          if(!isDefined(level.var_9d6633638a1fd39d)) {
            level.var_9d6633638a1fd39d = [];
          }

          level.var_9d6633638a1fd39d[level.var_9d6633638a1fd39d.size] = zone.zone_name;
        }
      }
    }

    var_876df33c4d1c4f08 = level.var_9d6633638a1fd39d;
  }

  var_28dfa6f197d4d46a = zone_manager::function_90e5c3e2272b0130(self.origin + (0, 0, 32));

  if(isDefined(var_28dfa6f197d4d46a)) {
    var_54e21d144b3cd4d3 = var_28dfa6f197d4d46a.zone_name;
  }

  var_d741aeceea421b0e = utility::getStructArray("player_respawn_point", "targetname");
  var_7d2a636b261c6545 = [];

  foreach(var_1e4139ca72a33905 in var_d741aeceea421b0e) {
    var_8c4fe62d01999d1e = zone_manager::function_90e5c3e2272b0130(var_1e4139ca72a33905.origin);

    if(isDefined(var_8c4fe62d01999d1e) && isDefined(var_54e21d144b3cd4d3) && !arraycontains(var_876df33c4d1c4f08, var_8c4fe62d01999d1e.zone_name)) {
      continue;
    }

    if(zone_manager::function_65305a611c6226d9(var_1e4139ca72a33905.origin)) {
      var_7d2a636b261c6545[var_7d2a636b261c6545.size] = var_1e4139ca72a33905;
    }
  }

  var_a87104a582b02a9e = undefined;

  if(var_7d2a636b261c6545.size > 0) {
    var_ba4504ab9b6e7a9a = utility::array_random(var_7d2a636b261c6545);
    var_aa9244ac3dd1149 = utility::getStructArray(var_ba4504ab9b6e7a9a.target, "targetname");
    var_c4dbda4969a702ac = self getentitynumber();
    var_a87104a582b02a9e = var_aa9244ac3dd1149[var_c4dbda4969a702ac];
  }

  return var_a87104a582b02a9e;
}

function function_b434e4e4797c7417(var_bc661ad67960c4e3) {
  if(!var_bc661ad67960c4e3) {
    return;
  }

  if(level.players.size > 1) {
    foreach(player in level.players) {
      if(zm_utility::function_de1e44f3eebff7d(player) && !player.var_beca16e2387aa2d0 && !player.ignoreme) {
        aitype = function_b3988325430ce242(var_bc661ad67960c4e3) ?? var_bc661ad67960c4e3;
        zombie = zone_spawner::function_c5801414561a5dab(aitype, player, 1);

        if(zombie) {
          player.var_beca16e2387aa2d0 = 1;
          return zombie;
        }
      }
    }

    var_dc4fa75655c6106d = [];

    foreach(player in level.players) {
      player.var_beca16e2387aa2d0 = 0;

      if(zm_utility::function_de1e44f3eebff7d(player) && !player.ignoreme) {
        var_dc4fa75655c6106d[var_dc4fa75655c6106d.size] = player;
      }
    }

    if(var_dc4fa75655c6106d.size == 0) {
      return agent_spawner::spawn_agent(var_bc661ad67960c4e3, 1);
    }

    randomplayerindex = randomint(var_dc4fa75655c6106d.size);
    var_95b86e61b2c6a7 = var_dc4fa75655c6106d[randomplayerindex];
    aitype = function_b3988325430ce242(var_bc661ad67960c4e3) ?? var_bc661ad67960c4e3;
    zombie = zone_spawner::function_c5801414561a5dab(aitype, var_95b86e61b2c6a7, 1);

    if(zombie) {
      var_95b86e61b2c6a7.var_beca16e2387aa2d0 = 1;
      return zombie;
    }
  } else {
    aitype = function_b3988325430ce242(var_bc661ad67960c4e3) ?? var_bc661ad67960c4e3;

    if(level.mapinfobundle.var_b7bdaf6a2a733aaa && arraycontains(level.var_d24e66b3dd54be4a, aitype)) {
      zombie = zone_spawner::function_9fee1d04be2978b(aitype);
    } else {
      zombie = agent_spawner::spawn_agent(aitype, 1);
    }
  }

  return zombie;
}

function function_16590b0715c21580(params) {
  if(params.door.targetname == "doorbuy_safehouse_bedroom_1" || params.door.targetname == "doorbuy_safehouse_bedroom_2") {
    if(level.players.size <= 1) {
      if(params.door.targetname == "doorbuy_safehouse_bedroom_1" && !level.var_cf1e7c54e92a83ff) {
        level.var_cf1e7c54e92a83ff = 1;
        level.var_a5c5eceb906ed2cc = 1;
        var_689a5b2a338a0af4 = getEntArray("doorbuy_safehouse_bedroom_2", "targetname");

        foreach(door in var_689a5b2a338a0af4) {
          foreach(interact in door.var_fc824b622a52db8d) {
            if(isent(interact) && interact isusable()) {
              interact doorbuy::doorbuy_used(undefined, 0, 1);
              break;
            }
          }
        }
      } else if(params.door.targetname == "doorbuy_safehouse_bedroom_2" && !level.var_a5c5eceb906ed2cc) {
        level.var_cf1e7c54e92a83ff = 1;
        level.var_a5c5eceb906ed2cc = 1;
        var_689a5b2a338a0af4 = getEntArray("doorbuy_safehouse_bedroom_1", "targetname");

        foreach(door in var_689a5b2a338a0af4) {
          foreach(interact in door.var_fc824b622a52db8d) {
            if(isent(interact) && interact isusable()) {
              interact doorbuy::doorbuy_used(undefined, 0, 1);
              break;
            }
          }
        }
      }
    }

    if(params.door.targetname == "doorbuy_safehouse_bedroom_1") {
      level.var_cf1e7c54e92a83ff = 1;
    } else if(params.door.targetname == "doorbuy_safehouse_bedroom_2") {
      level.var_a5c5eceb906ed2cc = 1;
    }

    if(level.var_cf1e7c54e92a83ff && level.var_a5c5eceb906ed2cc || level.var_a4dcfacd7ce9e0f5) {
      level.var_824b6ad533e38010 = undefined;
    }
  }
}

function on_round_start(sparams) {
  foreach(player in level.players) {
    player.var_beca16e2387aa2d0 = 0;
  }

  if(sparams.roundnumber >= 10 && isDefined(level.var_824b6ad533e38010)) {
    level.var_824b6ad533e38010 = undefined;
  }
}

function function_64977c0d702cc59d() {
  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    if(!function_44d92249f25f7170(player)) {
      return false;
    }
  }

  return true;
}

function function_41160421ad0382b() {
  var_66565a6231a1994a = [];

  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    if(!function_44d92249f25f7170(player)) {
      continue;
    }

    if(!isDefined(var_66565a6231a1994a)) {
      var_66565a6231a1994a = [];
    }

    var_66565a6231a1994a[var_66565a6231a1994a.size] = player;
  }

  return var_66565a6231a1994a;
}

function function_44d92249f25f7170(player) {
  foreach(zone_name in ["zone_safehouse_interior_upper_bedroom_1", "zone_safehouse_interior_upper_bedroom_2", "zone_safehouse_interior_lower", "zone_safehouse_interior_upper", "zone_safehouse_exterior"]) {
    if(zone_manager::function_427ae6b3bc10b5ac(player.origin, zone_name)) {
      player.var_1562c243072577ee = 1;
      return true;
    }
  }

  player.var_1562c243072577ee = undefined;
  return false;
}

function function_89f7c15f453225c1(var_8af4bb0185feb88) {
  foreach(var_4cdafb4532dd9de4 in [undefined, ["zone_sw_temple_entrance", "zone_sw_temple_mainhall", "zone_sw_temple_sideroom_landing"], ["zone_nw_temple_entrance", "zone_nw_temple_interior_steps"], ["zone_ne_temple_exterior_steps", "zone_ne_temple_courtyard", "zone_ne_temple_westwing_exterior", "zone_ne_temple_eastwing_exterior"], ["zone_se_temple_entrance", "zone_se_temple_finalroom", "zone_se_temple_mainhall_north", "zone_se_temple_mainhall_south"]][var_8af4bb0185feb88]) {
    zone_struct = zone_manager::function_14488b22d0abde53(var_4cdafb4532dd9de4);
    var_ebf5adb85ab05c49 = zone_manager::function_ac62281be3d43322(self.origin);

    if(var_ebf5adb85ab05c49 && var_ebf5adb85ab05c49 === zone_struct.zone_name) {
      return true;
    }

    if(zone_manager::function_9058d1a09243c6d1(var_4cdafb4532dd9de4)) {
      return true;
    }
  }

  return false;
}

function private function_541c8f3425dc3b12(var_8af4bb0185feb88) {
  var_91bed5636f5f050d = getnoentvolumearray("tmp_lock_barrier_" + var_8af4bb0185feb88, #targetname);

  foreach(volume in var_91bed5636f5f050d) {
    if(ispointinvolume(self.origin, volume)) {
      return true;
    }
  }

  return false;
}

function private function_6dd3acc93fbb515e(params) {
  for(var_8af4bb0185feb88 = 1; var_8af4bb0185feb88 < 5; var_8af4bb0185feb88++) {
    var_2c73b77f1d14ca33 = getEnt("tmp_ld_barrier_" + var_8af4bb0185feb88, #targetname);

    if(var_2c73b77f1d14ca33) {
      var_2c73b77f1d14ca33 hidefromplayer(self, 1);
    }
  }
}

function private function_762dcb6d5df2da6b(params) {
  for(var_8af4bb0185feb88 = 1; var_8af4bb0185feb88 < 5; var_8af4bb0185feb88++) {
    var_2c73b77f1d14ca33 = getEnt("tmp_ld_barrier_" + var_8af4bb0185feb88, #targetname);

    if(var_2c73b77f1d14ca33) {
      var_2c73b77f1d14ca33 showtoplayer(self);
    }
  }
}

function private function_73d1a26d8a9a0ae6(var_50ab463b6be98fa4 = 1) {
  for(var_8af4bb0185feb88 = 1; var_8af4bb0185feb88 < 5; var_8af4bb0185feb88++) {
    var_2c73b77f1d14ca33 = getEnt("tmp_ld_barrier_" + var_8af4bb0185feb88, #targetname);

    if(!var_2c73b77f1d14ca33) {
      continue;
    }

    if(var_50ab463b6be98fa4) {
      var_2c73b77f1d14ca33 solid();
      continue;
    }

    var_2c73b77f1d14ca33 notsolid();
  }
}

function function_dba55b5c7bdfb0ed(var_8af4bb0185feb88, var_5d21dae3d611ba0d, var_8a19366359b425ca, var_b62df22c92ce3ebe) {
  doors = getEnt("tmp_ld_barrier_" + var_8af4bb0185feb88, #targetname);
  level thread function_8d6d797952f5d8b2(doors, var_8af4bb0185feb88, var_8a19366359b425ca);

  while(true) {
    if(!self[[var_5d21dae3d611ba0d]](var_8af4bb0185feb88)) {
      break;
    }

    foreach(player in level.players) {
      if(!isalive(player) || player.sessionstate != "playing") {
        continue;
      }

      if(player function_541c8f3425dc3b12(var_8af4bb0185feb88)) {
        continue;
      }

      if(player function_89f7c15f453225c1(var_8af4bb0185feb88)) {
        if(!player.var_3fc50054381a3946) {
          if(!doors.var_fd8e20f1180e8184) {
            doors solid();
            doors.var_fd8e20f1180e8184 = 1;
          }

          if(!isDefined(level.var_cd93870ee4d04f72)) {
            level.var_cd93870ee4d04f72 = [];
          }

          level.var_cd93870ee4d04f72[var_8af4bb0185feb88] = 1;
          level function_3192b44907a83439(doors, var_8af4bb0185feb88, player, var_b62df22c92ce3ebe);
        }

        continue;
      }

      if(player.var_3fc50054381a3946 == var_8af4bb0185feb88) {
        level function_112e752b30f6c444(doors, var_8af4bb0185feb88, player, var_b62df22c92ce3ebe);
      }
    }

    wait 0.25;
  }

  if(level.var_cd93870ee4d04f72[var_8af4bb0185feb88]) {
    level.var_cd93870ee4d04f72[var_8af4bb0185feb88] = undefined;
  }

  foreach(player in level.players) {
    if(!player.var_3fc50054381a3946) {
      continue;
    }

    level function_112e752b30f6c444(doors, var_8af4bb0185feb88, player, var_b62df22c92ce3ebe);
  }

  if(doors.var_fd8e20f1180e8184) {
    doors notsolid();
    doors.var_fd8e20f1180e8184 = undefined;
  }
}

function private function_112e752b30f6c444(doors, var_8af4bb0185feb88, player, var_b62df22c92ce3ebe) {
  profilestart();

  if(doors) {
    doors hidefromplayer(player, 1);
  }

  deactivateworldevent("we_sat_scarab_temple_blocker" + var_8af4bb0185feb88, 1, player);
  player.var_3fc50054381a3946 = undefined;
  player.var_e3ece88b671c9b77 = 0;

  if(var_b62df22c92ce3ebe) {
    player val::reset("ld_zone_spawns_off" + var_8af4bb0185feb88, "round_spawning_ignore_player");
  }

  profilestop();
}

function private function_3192b44907a83439(doors, var_8af4bb0185feb88, player, var_b62df22c92ce3ebe) {
  profilestart();

  if(doors) {
    doors showtoplayer(player);
  }

  activateworldevent("we_sat_scarab_temple_blocker" + var_8af4bb0185feb88, 1, player);
  doors playSound(#"hash_66ec797d3ac86c4e");
  player.var_3fc50054381a3946 = var_8af4bb0185feb88;
  player.var_e3ece88b671c9b77 = 1;

  if(var_b62df22c92ce3ebe) {
    player val::set("ld_zone_spawns_off" + var_8af4bb0185feb88, "round_spawning_ignore_player", 1);
  }

  profilestop();
}

function private function_8d6d797952f5d8b2(var_459b26943a946562, var_8af4bb0185feb88, var_8a19366359b425ca) {
  a_triggers = getnoentvolumearray("tmp_lock_barrier_" + var_8af4bb0185feb88, #targetname);

  foreach(trigger in a_triggers) {
    trigger thread function_924357734b5a0fea(var_459b26943a946562, var_8af4bb0185feb88, var_8a19366359b425ca);
  }

  level utility::flag_wait(var_8a19366359b425ca);

  foreach(player in level.players) {
    if(!player.var_8dbac81d75843e47) {
      continue;
    }

    player.var_8dbac81d75843e47[var_8af4bb0185feb88] = undefined;
  }
}

function private function_924357734b5a0fea(var_459b26943a946562, var_8af4bb0185feb88, var_8a19366359b425ca) {
  level endon(var_8a19366359b425ca);

  while(self) {
    self waittill(#"trigger", ent);

    if(isalive(ent) && !ent.var_8dbac81d75843e47[var_8af4bb0185feb88] && ent tagexists("j_spine4")) {
      if(isPlayer(ent) && ent.var_3fc50054381a3946 && ent.var_3fc50054381a3946 != var_8af4bb0185feb88) {
        continue;
      }

      ent.var_8dbac81d75843e47[var_8af4bb0185feb88] = 1;
      ent thread function_f99aa5144719ff33(var_459b26943a946562, var_8af4bb0185feb88, var_8a19366359b425ca);
    }
  }
}

function private function_f99aa5144719ff33(var_459b26943a946562, var_8af4bb0185feb88, var_8a19366359b425ca) {
  self endon(#"death");

  while(!level utility::flag(var_8a19366359b425ca)) {
    wait 0.2;

    if(!level utility::flag(var_8a19366359b425ca) && self istouching(var_459b26943a946562)) {
      function_333a567043cb115c(var_459b26943a946562, var_8af4bb0185feb88, var_8a19366359b425ca);
      self.var_8dbac81d75843e47[var_8af4bb0185feb88] = undefined;
      return;
    }
  }
}

function private function_333a567043cb115c(var_459b26943a946562, var_8af4bb0185feb88, var_8a19366359b425ca) {
  do {
    waitframe();
  }
  while(!level utility::flag(var_8a19366359b425ca) && self istouching(var_459b26943a946562));

  if(self.aicategory == "elite") {
    fx_id = level._effect[#"hash_5b5db66e0adb4b38"];
  } else {
    fx_id = level._effect[#"hash_5b258c3fd26f55c4"];
  }

  foreach(player in level.players) {
    if(player.var_3fc50054381a3946 == var_8af4bb0185feb88 && player != self) {
      playfxontagforclients(fx_id, self, "j_spine4", player);
      player playsoundtoplayer("evt_zm_dissolve_death_dissolve", player, self);
    }
  }
}

function private function_1e7a2b5231e27b22() {
  zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    waitframe();

    if(!isalive(zombie)) {
      continue;
    }

    if(zombie.aicategory != "elite") {
      continue;
    }

    if(zombie.subclass == "zombie_loom" || zombie.subclass == "zombie_abom") {
      zombie utility::callsharedfunc(#"zombie", #"hash_6c2d9080e508d382", 1);
      zombie ai::function_dd7b3233e5b07718(1);
    }
  }
}

function function_391057f2a7d79035() {
  var_b5aef5806a9f74c2 = function_64977c0d702cc59d();
  var_8d885b4aed0bef01 = zm_utility::get_round_number();
  var_be02c9784b10a30e = var_8d885b4aed0bef01 >= 100;

  if(var_b5aef5806a9f74c2) {
    if(!var_be02c9784b10a30e) {
      return false;
    }
  }

  return true;
}

function private function_a35b1ea4c087329f() {
  level endon(#"game_ended");

  while(true) {
    wait 0.5;

    if(!level.players.size) {
      continue;
    }

    var_b5aef5806a9f74c2 = function_64977c0d702cc59d();
    var_8d885b4aed0bef01 = zm_utility::get_round_number();
    var_be02c9784b10a30e = var_8d885b4aed0bef01 >= 100;

    if(var_b5aef5806a9f74c2 && !var_be02c9784b10a30e) {
      function_1e7a2b5231e27b22();
      continue;
    }

    if(var_be02c9784b10a30e) {
      foreach(zone_name in ["zone_safehouse_interior_upper_bedroom_1", "zone_safehouse_interior_upper_bedroom_2", "zone_safehouse_interior_lower", "zone_safehouse_interior_upper", "zone_safehouse_exterior"]) {
        zone_spawner::function_f990c5bb03b55b2f("zombie_loom", zone_name);
      }

      return;
    }
  }
}

function function_2e2efdce3be6826b() {
  level endon(#"death");
  self endon(#"death");

  if(!self.origin) {
    return false;
  }

  foreach(zone_name in ["zone_safehouse_interior_upper_bedroom_1", "zone_safehouse_interior_upper_bedroom_2", "zone_safehouse_interior_lower", "zone_safehouse_interior_upper", "zone_safehouse_exterior"]) {
    if(zone_manager::function_427ae6b3bc10b5ac(self.origin, zone_name)) {
      return true;
    }
  }

  return false;
}

function function_95af7a773f7c57d1(zone_name) {
  if(!zone_name) {
    return 0;
  }

  return arraycontains(["zone_safehouse_interior_upper_bedroom_1", "zone_safehouse_interior_upper_bedroom_2", "zone_safehouse_interior_lower", "zone_safehouse_interior_upper", "zone_safehouse_exterior"], zone_name);
}

function private function_6a557739a5670f03(params) {
  function_2a311bb411c253bc();
}

function private function_67676c5dcf086796(params) {
  function_8c76b7030e848cf6();
}

function function_2a311bb411c253bc(var_3ae82a7e79379f6f = 0) {
  level utility::flag_set("its_raining");
  function_9ddca84ef638a1d3();

  if(!var_3ae82a7e79379f6f && zm_round_spawning::function_2aca523b730669ad(zm_utility::get_round_number())) {
    namespace_93aa2e7de9b0da90::function_2925eaea9ad5e8e5();
  } else if(!var_3ae82a7e79379f6f) {
    if(!level utility::flag("sst_made_nice_all")) {
      namespace_93aa2e7de9b0da90::function_2925eaea9ad5e8e5();
    } else {
      namespace_93aa2e7de9b0da90::function_99b7bfd228b00ff6();
    }
  }

  foreach(player in level.players) {
    player function_7b12e1e25549d6e4();
  }

  activateworldevent("we_vfx_zm_sat_scarab_special_round_rain");
}

function function_8c76b7030e848cf6(var_3ae82a7e79379f6f = 0) {
  setglobalsoundcontext("zm_scarab_rain", "", 1);

  if(!var_3ae82a7e79379f6f && level utility::flag("sst_made_nice_all") && !level utility::flag("scarab_boss_fight_start")) {
    namespace_93aa2e7de9b0da90::function_99b7bfd228b00ff6();
  }

  if(level utility::flag("sst_made_nice_all") && !level utility::flag("enter_boss_fight_go")) {
    return;
  }

  level utility::flag_clear("its_raining");
  deactivateworldevent("we_vfx_zm_sat_scarab_special_round_rain");

  if(!var_3ae82a7e79379f6f && !level utility::flag("sst_made_nice_all")) {
    namespace_93aa2e7de9b0da90::function_9266f93608a1ec63();
  }

  foreach(player in level.players) {
    player function_f4ab1277de839732();
  }
}

function function_9ddca84ef638a1d3() {
  if(level utility::flag("pretty_rain_active")) {
    setglobalsoundcontext("zm_scarab_rain", "active_blessing", 1);
    return;
  }

  setglobalsoundcontext("zm_scarab_rain", "active", 1);
}

function function_25385c89de250b55(params) {
  self endon(#"disconnect");
  self endon(#"hash_347b41546632b85a");

  if(level utility::flag("its_raining")) {
    function_f4ab1277de839732();
  }

  while(!self.var_946d3fe38a85ecfb) {
    waitframe();
  }

  waitframe();

  if(level utility::flag("its_raining")) {
    function_7b12e1e25549d6e4();
  }

  self waittill(#"mutantinjection_end");

  if(level utility::flag("its_raining")) {
    function_f4ab1277de839732();
  }

  while(self.var_946d3fe38a85ecfb) {
    waitframe();
  }

  waitframe();

  if(level utility::flag("its_raining")) {
    function_7b12e1e25549d6e4();
  }
}

function function_272ebe68c945c463(var_1eaee829cd308d03) {
  self endon(#"disconnect");

  if(level utility::flag("its_raining")) {
    self notify(#"hash_347b41546632b85a");
    function_f4ab1277de839732();
    function_7b12e1e25549d6e4();
  }
}

function function_7b12e1e25549d6e4() {
  if(utility::ent_flag("WW_PLAYER_IN_A_P_SPACE") || self.var_ecdde94b952193a8) {
    return;
  }

  if(level utility::flag("sst_made_nice_all")) {
    self setscriptablepartstate("scarab_rain", "on_pretty", 0);
  } else {
    self setscriptablepartstate("scarab_rain", "on", 0);
  }

  utility::ent_flag_set("has_rain_fx");
}

function function_f4ab1277de839732() {
  if(utility::ent_flag("has_rain_fx")) {
    self setscriptablepartstate("scarab_rain", "off", 0);
    utility::ent_flag_clear("has_rain_fx");
  }
}

function on_game_ended(params) {
  if(!level.var_2a9fd82eb33e5ab1) {
    return;
  }

  foreach(dvar, value in level.var_2a9fd82eb33e5ab1) {
    setDvar(dvar, value);
  }
}

function function_702c650fe42c7f2a(params) {
  trap_attacker = params.einflictor;

  if(!isDefined(trap_attacker) || trap_attacker.targetname != "trap_attacker" || trap_attacker.var_fcda7168a743663a != "stone_titan_trap" || !isDefined(trap_attacker.activator)) {
    return;
  }

  player = trap_attacker.activator;

  if(!isPlayer(player)) {
    return;
  }

  player utility::delaythread(1, &zm_vo::function_8c1a12974bd11f01, #"hash_69d4cca16aea06e4", #"bc_flavor_player_positive");
  level callback::remove("on_zombie_ai_killed", &function_702c650fe42c7f2a);
}

function function_fe190410f2fa2802(params) {
  var_73f1a806a29b3d53 = isDefined(params.objweapon) && issubstr(params.objweapon.basename, "sat_grappling_hook_zm");

  if(!var_73f1a806a29b3d53) {
    return;
  }

  if(!isDefined(params.eattacker) || !isPlayer(params.eattacker) || !isDefined(params.eattacker zm_vo::function_470ff6ad4f437db1())) {
    return;
  }

  params.eattacker utility::delaythread(1, &zm_vo::function_8c1a12974bd11f01, #"hash_fcc11b9cafd0af94");
  level callback::remove("on_zombie_ai_killed", &function_fe190410f2fa2802);
}

function function_55c4ec54c30b01a1() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x37>", "<dev string:x3f>", &function_2a311bb411c253bc);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4a>", "<dev string:x53>", &function_8c76b7030e848cf6);
  devgui::function_77df7fe7dd273e10();
}

# /