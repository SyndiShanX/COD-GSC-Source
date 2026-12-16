/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3845c36a88cfa78b.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_41192eca2fff2db6;
#using script_49ac83f84e13d6e6;
#using script_4a8c20678bd6a83e;
#using scripts\common\ai;
#using scripts\common\ai\subclass_to_aitype_map;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\zm\systems\agent_manager;
#using scripts\zm\systems\zone_manager;
#using scripts\zm\zm_utility;

#namespace zone_spawner;

function function_71659ad3b6a5684() {
  level endon(#"game_ended");
  agent_spawner::function_531211d6229eb8c8("zone", &spawn_agent);
  level.var_154a2bf8e4e46ed9 = throttle::throttle_initialize("zone_spawn_closet_check", 1, 0.25);

  if(!isDefined(level.var_1d03be60f0a95b1c)) {
    level.var_1d03be60f0a95b1c = [];
  }

  mapinfo = getactivemapinfobundle();
  level.var_ca22964f08eacf5c = function_4812746e22d1a576(mapinfo.var_4fb89debdad9bcb5);

  level.var_6a0ca82b96021d66 = [];

  var_6613bc9326b6d7b9 = level.var_a16b5dd6fd77ddf3 ?? [];
  level.var_a16b5dd6fd77ddf3 = utility::getStructArray("zone_agent_spawn", "targetname");
  level.var_a16b5dd6fd77ddf3 = arraycombine(level.var_a16b5dd6fd77ddf3, var_6613bc9326b6d7b9);
  utility::flag_wait("subclass_to_aitype_map_initialized");

  if(level.var_a16b5dd6fd77ddf3.size > 0) {
    foreach(spawn_loc in level.var_a16b5dd6fd77ddf3) {
      function_eeee6cc39266a2a3(spawn_loc);
    }

    foreach(spawn_loc in level.var_a16b5dd6fd77ddf3) {
      if(isDefined(level.var_1d03be60f0a95b1c[spawn_loc.zone_name])) {
        spawn_loc.var_b22f57e5ead24090 = utility::get_array_of_closest(spawn_loc.origin, level.var_1d03be60f0a95b1c[spawn_loc.zone_name], [spawn_loc], 5, 80);
      }
    }
  } else {
    assertmsg("<dev string:x24>" + "<dev string:x47>" + "<dev string:x58>");
    level.var_a16b5dd6fd77ddf3 = [];

    foreach(zone_name, zone in zone_manager::function_3a8bdac72d732eda()) {
      spawn_loc = spawnStruct();
      spawn_loc.origin = utility::groundpos(zone.origin);
      spawn_loc.zone_name = zone_name;
      level.var_a16b5dd6fd77ddf3[level.var_a16b5dd6fd77ddf3.size] = spawn_loc;

      if(!isDefined(level.var_1d03be60f0a95b1c[zone_name])) {
        level.var_1d03be60f0a95b1c[zone_name] = [];
      }

      level.var_1d03be60f0a95b1c[zone_name][level.var_1d03be60f0a95b1c[zone_name].size] = spawn_loc;
    }
  }

  function_b25f1f799772f078();

  function_8eb7e07b6604f338();
}

function function_ce10e453e7f7bb8e(spawn_loc, var_c56eee1a5e677d8b) {
  agent_spawner::function_ce10e453e7f7bb8e(spawn_loc, var_c56eee1a5e677d8b);
}

function private function_aadc23c1a676facb(var_759e4a55f4b07d78, spawn_loc, var_46f1327fcd04fb1e) {
  level endon(#"game_ended");
  utility::flag_wait(var_46f1327fcd04fb1e);

  if(!isDefined(level.var_1d03be60f0a95b1c[var_759e4a55f4b07d78])) {
    level.var_1d03be60f0a95b1c[var_759e4a55f4b07d78] = [];
  }

  level.var_1d03be60f0a95b1c[var_759e4a55f4b07d78][level.var_1d03be60f0a95b1c[var_759e4a55f4b07d78].size] = spawn_loc;
}

function function_dc63662f4c025b01(var_44cebb1964a3605b) {
  if(isDefined(var_44cebb1964a3605b)) {
    switch (var_44cebb1964a3605b) {
      case #"hash_c2a6f846c2619c3e":
        return "zombie_base";
      case #"hash_8091294679bbc52d":
        return "zombie_base";
    }
  }

  return var_44cebb1964a3605b;
}

function function_ca7b5a1450c13c10(var_284dd4a2d8657560, var_784bed7efde124df) {
  if(!isDefined(level.var_784bed7efde124df)) {
    level.var_784bed7efde124df = [];
  }

  level.var_784bed7efde124df[var_284dd4a2d8657560] = var_784bed7efde124df;
}

function function_5231afaf02b56212(var_9af53952daa1bce) {
  if(isDefined(level.var_784bed7efde124df[var_9af53952daa1bce])) {
    return [[level.var_784bed7efde124df[var_9af53952daa1bce]]]();
  }

  subclass = ai::function_29ab862ec4f51541(var_9af53952daa1bce);

  if(isDefined(level.var_784bed7efde124df[subclass])) {
    return [[level.var_784bed7efde124df[subclass]]]();
  }

  return 1;
}

function function_835973438f299e55(var_284dd4a2d8657560) {
  if(isDefined(level.var_a65dfdd0ad8655e2[var_284dd4a2d8657560])) {
    return level.var_a65dfdd0ad8655e2[var_284dd4a2d8657560];
  }

  return 0;
}

function private function_2a839257eeff3b70(agent) {
  if(!isDefined(level.var_a65dfdd0ad8655e2)) {
    level.var_a65dfdd0ad8655e2 = [];
  }

  if(!isDefined(level.var_a65dfdd0ad8655e2[agent.subclass])) {
    if(!isDefined(level.var_a65dfdd0ad8655e2[agent.subclass])) {
      level.var_a65dfdd0ad8655e2[agent.subclass] = 0;
    }
  }

  level.var_a65dfdd0ad8655e2[agent.subclass]++;
  agent callback::add(#"on_ai_killed", &function_937ee1f0cece290c);
}

function function_f9d3af30e993a949() {
  self endon(#"death");
  self.var_66f3cbed3259b86f = 1;
  self function_786bb6aa1b76c7ee("in_spawn_closet", 1);
  callback::callback("out_playable_space");

  if(utility::ent_flag("spawn_animating")) {
    utility::function_adae3a467e19ce3("spawn_animating");
  }

  var_860aab6127a35f98 = zone_manager::get_current_zone();

  if(isDefined(var_860aab6127a35f98) && var_860aab6127a35f98.is_enabled) {
    self.var_66f3cbed3259b86f = undefined;
    self function_f2df0257c63f229("in_spawn_closet");
    callback::callback("in_playable_space");
    return;
  }

  while(true) {
    throttle::throttle_wait_in_queue(level.var_154a2bf8e4e46ed9, self);
    var_860aab6127a35f98 = zone_manager::get_current_zone();

    if(isDefined(var_860aab6127a35f98) && var_860aab6127a35f98.is_enabled) {
      while(zombie_traverse::is_traversing()) {
        waitframe();
      }

      self.var_66f3cbed3259b86f = undefined;
      self function_f2df0257c63f229("in_spawn_closet");
      callback::callback("in_playable_space");
      return;
    }
  }
}

function private function_937ee1f0cece290c(params) {
  level.var_a65dfdd0ad8655e2[self.subclass]--;
  callback::remove(#"on_ai_killed", &function_937ee1f0cece290c);
}

function spawn_agent(ai_type, params) {
  var_ce31ff200039b4c1 = ai_type;
  var_89d9851001e180f6 = 0;

  if(!function_5231afaf02b56212(ai_type)) {
    return;
  }

  var_d206d64b38d405b2 = undefined;

  if(level.var_fea17bce20653bd0 || level.var_de533bedf48b22d9 && function_f3be239306de12c0(ai_type)) {
    var_89d9851001e180f6 = 1;
    var_d206d64b38d405b2 = level.var_8b53ffbed4b0c3ef;
    ai_type = level.var_ce15231a8fc0b26e;
  }

  if(isDefined(params.zones)) {
    var_d206d64b38d405b2 = params.zones;
  }

  subclass = ai::function_29ab862ec4f51541(ai_type) ?? subclass;
  spawn_loc = function_6776c0f9111aaf8f(subclass, var_d206d64b38d405b2, params.var_56b78e42f7e7024e);

  if(isDefined(level.var_4e7a53b0367f50de)) {
    spawn_loc = [[level.var_4e7a53b0367f50de]](subclass);
  }

  if(!isDefined(spawn_loc)) {
    return;
  }

  if(isDefined(spawn_loc.subclass_to_aitype_map)) {
    var_a181a029a419db5d = [spawn_loc.subclass_to_aitype_map];
    gametypebundle = getgametypescriptbundle();

    if(gametypebundle.var_d72ac83fac014227) {
      var_a181a029a419db5d[var_a181a029a419db5d.size] = gametypebundle.var_d72ac83fac014227;
    }

    ai_type = subclass_to_aitype_map::function_427ae77ce1056e01(subclass, var_a181a029a419db5d) ?? function_b3988325430ce242(subclass);
  }

  spawn_pos = spawn_loc.origin;
  spawn_angles = spawn_loc.angles ?? (0, 0, 0);

  if(!isDefined(spawn_loc.script_animation)) {
    spawn_pos = getgroundposition(spawn_loc.origin, 32);
  }

  agent = agent_manager::spawn_agent(ai_type, spawn_pos, spawn_angles);

  if(isDefined(agent)) {
    spawn_loc.var_f75026dba575871d++;
    spawn_loc.var_2306e1230e900f37++;
    spawn_loc.var_73a0903c3136ec8e = 0;
    level thread function_636cd02e6bd196c(spawn_loc, 3000);

    spawn_loc.var_70dffb4ad0a32c6 = gettime();

    if(isDefined(spawn_loc.var_b22f57e5ead24090)) {
      foreach(var_443319fd39b5cd43 in spawn_loc.var_b22f57e5ead24090) {
        var_443319fd39b5cd43.var_70dffb4ad0a32c6 = gettime();
      }
    }

    agent.spawn_loc = spawn_loc;

    if(var_89d9851001e180f6) {
      if(!isDefined(agent.var_8f7b67390c7a40b2)) {
        agent.var_8f7b67390c7a40b2 = var_ce31ff200039b4c1;
      }

      agent.var_a235eebb3854d1d6 = ai_type;
      level.var_7ca494dfc830114f--;

      if(!isDefined(level.var_d5beb84142393428)) {
        level.var_d5beb84142393428 = [];
      }

      level.var_d5beb84142393428[level.var_d5beb84142393428.size] = agent;
    }

    function_2a839257eeff3b70(agent);
    agent setbtgoalstationary(0);
    agent thread agent_spawner::function_ce10e453e7f7bb8e(spawn_loc, spawn_pos);
    agent thread function_f9d3af30e993a949();
  }

  return agent;
}

function function_f3be239306de12c0(aitype) {
  return issubstr(aitype, "zombie_parasite") || issubstr(aitype, "zombie_vermin") || issubstr(aitype, "zombie_base");
}

function private function_59fa1c533e8ae888(spawn_loc, subclass) {
  if(!isDefined(spawn_loc.var_d4e786d76c6edbd7)) {
    return false;
  }

  if(arraycontains(spawn_loc.var_d4e786d76c6edbd7, subclass)) {
    return true;
  }

  return false;
}

function function_20c574a6ba7cc5c6(zones, var_bc661ad67960c4e3) {
  subclass = ai::function_29ab862ec4f51541(var_bc661ad67960c4e3) ?? var_bc661ad67960c4e3;
  var_b5385e6aa4c877ea = [];

  if(!isarray(zones)) {
    zones = [zones];
  }

  foreach(zone in zones) {
    var_a8f32289faa2f30e = level.var_1d03be60f0a95b1c[zone];

    if(isDefined(var_a8f32289faa2f30e)) {
      foreach(spawn_loc in var_a8f32289faa2f30e) {
        if(!function_59fa1c533e8ae888(spawn_loc, subclass)) {
          continue;
        }

        var_b5385e6aa4c877ea[var_b5385e6aa4c877ea.size] = spawn_loc;
      }
    }
  }

  return var_b5385e6aa4c877ea;
}

function function_6776c0f9111aaf8f(subclass, var_d206d64b38d405b2, var_56b78e42f7e7024e = 0) {
  if(!isDefined(subclass)) {
    return;
  }

  zones = [];

  if(var_d206d64b38d405b2.size > 0) {
    zones = var_d206d64b38d405b2;
  } else {
    zones = function_3499f0d934761336(var_56b78e42f7e7024e);
  }

  if(!isDefined(zones) || zones.size <= 0) {
    return;
  }

  var_1a9b0f646392d240 = function_b3988325430ce242(subclass);

  if(!isDefined(var_1a9b0f646392d240)) {
    iprintlnbold("Cannot spawn due to failure to find aitype for subclass: " + subclass);
    return;
  }

  var_6f4e5327b90b04a1 = [];
  var_225048f114b1b166 = [];
  var_783c4a7b18561ebe = [];
  var_e0a64fe062650f1f = [];
  occupants = zones[0].occupants ?? [];

  foreach(zone in zones) {
    var_a8f32289faa2f30e = level.var_1d03be60f0a95b1c[zone.script_zone_name];

    if(isDefined(var_a8f32289faa2f30e)) {
      foreach(spawn_loc in var_a8f32289faa2f30e) {
        var_e0a64fe062650f1f[var_e0a64fe062650f1f.size] = spawn_loc;

        if(!function_59fa1c533e8ae888(spawn_loc, subclass)) {
          continue;
        }

        var_783c4a7b18561ebe[var_783c4a7b18561ebe.size] = spawn_loc;

        if(isDefined(spawn_loc.var_70dffb4ad0a32c6) && gettime() < spawn_loc.var_70dffb4ad0a32c6 + 3000) {
          continue;
        }

        var_225048f114b1b166[var_225048f114b1b166.size] = spawn_loc;
        var_88d74c305c695e24 = 0;

        foreach(occupant in occupants) {
          if(isalive(occupant) && distance2dsquared(occupant.origin, spawn_loc.origin) < squared(2000)) {
            var_88d74c305c695e24 = 1;
            break;
          }
        }

        if(!var_88d74c305c695e24) {
          continue;
        }

        var_6f4e5327b90b04a1[var_6f4e5327b90b04a1.size] = spawn_loc;
      }
    }
  }

  if(var_6f4e5327b90b04a1.size > 0) {
    return utility::array_random(var_6f4e5327b90b04a1);
  }

  if(var_225048f114b1b166.size > 0) {
    return utility::array_random(var_225048f114b1b166);
  }

  if(var_783c4a7b18561ebe.size > 0) {
    println("<dev string:x93>");
    return function_2026c4ea95322276(var_783c4a7b18561ebe);
  }

  var_20412c25a010ce09 = function_8264c19be2cc2395(subclass);

  if(var_20412c25a010ce09.size > 0) {
    iprintlnbold("<dev string:xf6>");

    return utility::array_random(var_20412c25a010ce09);
  }

  iprintlnbold("<dev string:x173>" + subclass + "<dev string:x19d>");

  assert("<dev string:x173>" + subclass + "<dev string:x19d>");
  logstring("[WARNING] No spawner match the subclass: " + subclass + " in all enabled zones!");

  foreach(zone_name, zone in level.zone_manager.inited_defs) {
    logstring("Zone (" + zone_name + ") is " + (zone.is_active ? "" : "not ") + "active. Zone is " + (zone.is_enabled ? "" : "not ") + "enabled");
  }

  level.var_93e06b805cf2692c = gettime();
  return;
}

function private function_2026c4ea95322276(var_395649a1ecde9e39) {
  var_f0ef876270482168 = undefined;
  var_c2dd3c670b06d734 = undefined;

  foreach(spawn_loc in var_395649a1ecde9e39) {
    if(!(isDefined(var_f0ef876270482168) && isDefined(var_c2dd3c670b06d734)) || spawn_loc.var_70dffb4ad0a32c6 < var_c2dd3c670b06d734) {
      var_f0ef876270482168 = spawn_loc;
      var_c2dd3c670b06d734 = spawn_loc.var_70dffb4ad0a32c6;
    }
  }

  return var_f0ef876270482168;
}

function private function_8264c19be2cc2395(subclass) {
  var_55ef29012ec9b63e = [];

  if(isDefined(level.var_a16b5dd6fd77ddf3)) {
    var_ab052a4c634b6d97 = [];
    var_b6301b8792618319 = [];

    foreach(spawn_location in level.var_a16b5dd6fd77ddf3) {
      if(isarray(level.var_13643baf50c26c92)) {
        if(arraycontains(level.var_13643baf50c26c92, spawn_location.zone_name ?? "")) {
          continue;
        }
      }

      if(function_59fa1c533e8ae888(spawn_location, subclass) && isDefined(spawn_location.zone_name)) {
        zone_struct = zone_manager::function_14488b22d0abde53(spawn_location.zone_name);

        if(isDefined(zone_struct) && zone_struct.is_enabled) {
          if(isDefined(spawn_location.var_70dffb4ad0a32c6) && gettime() < spawn_location.var_70dffb4ad0a32c6 + 3000) {
            var_ab052a4c634b6d97[var_ab052a4c634b6d97.size] = spawn_location;
            continue;
          }

          var_b6301b8792618319[var_b6301b8792618319.size] = spawn_location;
        }
      }
    }

    if(var_b6301b8792618319.size > 0) {
      var_55ef29012ec9b63e = var_b6301b8792618319;
    } else {
      var_55ef29012ec9b63e = var_ab052a4c634b6d97;
    }
  }

  return var_55ef29012ec9b63e;
}

function private function_636cd02e6bd196c(spawn_loc, wait_time) {
  level endon(#"game_ended");
  utility::wait_time_in_ms(wait_time);

  if(isDefined(spawn_loc.var_70dffb4ad0a32c6) && spawn_loc.var_70dffb4ad0a32c6 + 3000 <= gettime()) {
    spawn_loc.var_73a0903c3136ec8e = 1;
  }
}

function function_2ce7db1d59b307d8(var_16844d15159f04df) {
  if(!isDefined(level.var_13643baf50c26c92)) {
    level.var_13643baf50c26c92 = [];
  }

  level.var_13643baf50c26c92 = arraycombineunique(level.var_13643baf50c26c92, [var_16844d15159f04df]);
}

function function_8a020f24a3b73c79(var_16844d15159f04df) {
  if(!isDefined(level.var_13643baf50c26c92)) {
    level.var_13643baf50c26c92 = [];
  }

  if(arraycontains(level.var_13643baf50c26c92, var_16844d15159f04df)) {
    level.var_13643baf50c26c92 = arrayremove(level.var_13643baf50c26c92, var_16844d15159f04df);
  }
}

function private function_3499f0d934761336(var_56b78e42f7e7024e = 0) {
  var_7f0299429f474a98 = [];

  foreach(player in level.players) {
    if(!zm_utility::function_de1e44f3eebff7d(player)) {
      continue;
    }

    if(player val::get("round_spawning_ignore_player")) {
      continue;
    }

    current_zone = player zone_manager::get_current_zone();

    if(isDefined(current_zone)) {
      info = spawnStruct();
      info.player = player;
      info.var_d3b270f7f077bed2 = 0;
      info.zone = current_zone;
      info.nearby_players = [];

      foreach(var_e6a6685156f58031 in var_7f0299429f474a98) {
        var_88d74c305c695e24 = 0;

        if(info.zone == var_e6a6685156f58031.zone) {
          var_88d74c305c695e24 = 1;
        } else {
          var_c96b1c3cfbbd6aac = info.zone zone_manager::function_9be530aafa9bf229();

          if(arraycontains(var_c96b1c3cfbbd6aac, var_e6a6685156f58031.zone)) {
            var_88d74c305c695e24 = 1;
          }
        }

        if(var_88d74c305c695e24) {
          info.nearby_players[info.nearby_players.size] = var_e6a6685156f58031.player;
        }
      }

      var_7f0299429f474a98[player getentitynumber()] = info;
    }
  }

  zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    if(!isalive(zombie)) {
      continue;
    }

    if(zombie.ignore_enemy_count) {
      continue;
    }

    if(isPlayer(zombie.enemy)) {
      var_dff2abb4a1b05878 = zombie.enemy getentitynumber();

      if(isDefined(var_7f0299429f474a98[var_dff2abb4a1b05878])) {
        var_7f0299429f474a98[var_dff2abb4a1b05878].var_d3b270f7f077bed2 = (var_7f0299429f474a98[var_dff2abb4a1b05878].var_d3b270f7f077bed2 ?? 0) + 1;

        foreach(nearby_player in var_7f0299429f474a98[var_dff2abb4a1b05878].nearby_players ?? []) {
          if(isalive(nearby_player) && isDefined(var_7f0299429f474a98[nearby_player getentitynumber()])) {
            var_7f0299429f474a98[nearby_player getentitynumber()].var_d3b270f7f077bed2 = (var_7f0299429f474a98[nearby_player getentitynumber()].var_d3b270f7f077bed2 ?? 0) + 1;
          }
        }
      }
    }

    var_b48e3300d0c70d7 = zombie zone_manager::get_current_zone();

    if(!isDefined(var_b48e3300d0c70d7) && isDefined(zombie.spawn_loc.zone_name)) {
      var_b48e3300d0c70d7 = zone_manager::function_14488b22d0abde53(zombie.spawn_loc.zone_name);
    }

    if(!isDefined(var_b48e3300d0c70d7)) {
      continue;
    }

    foreach(info in var_7f0299429f474a98) {
      if(info.zone == var_b48e3300d0c70d7) {
        info.var_d3b270f7f077bed2 = (info.var_d3b270f7f077bed2 ?? 0) + 1;
      }
    }
  }

  function_2c394c8f97340a46(var_7f0299429f474a98);

  var_732b88e0978b28d6 = level.var_a009ab14ee0d3223.var_63a0ca44b877a390;

  if(var_7f0299429f474a98.size > 0) {
    var_732b88e0978b28d6 = int(level.var_a009ab14ee0d3223.var_63a0ca44b877a390 / var_7f0299429f474a98.size);
  }

  var_6b9886faea34fca6 = undefined;
  var_7941e857dec3fdef = undefined;
  var_232b356cc3aacf0a = undefined;
  var_7c9aa5c088023bee = undefined;

  foreach(info in var_7f0299429f474a98) {
    if(isDefined(level.var_13643baf50c26c92) && arraycontains(level.var_13643baf50c26c92, info.zone.zone_name)) {
      continue;
    }

    if(!isDefined(var_7941e857dec3fdef) || info.var_d3b270f7f077bed2 < var_7941e857dec3fdef.var_d3b270f7f077bed2) {
      var_7941e857dec3fdef = info;
    }

    var_45bf39a603e0dc8 = var_732b88e0978b28d6 * (info.nearby_players.size + 1);
    percentage = min(info.var_d3b270f7f077bed2 / var_45bf39a603e0dc8, 1);

    if(!isDefined(var_232b356cc3aacf0a) || percentage < var_7c9aa5c088023bee) {
      var_232b356cc3aacf0a = info;
      var_7c9aa5c088023bee = percentage;
    }
  }

  if(var_7c9aa5c088023bee < 1) {
    var_6b9886faea34fca6 = var_232b356cc3aacf0a;
  } else {
    var_6b9886faea34fca6 = var_7941e857dec3fdef;
  }

  var_21d08a8a60a7e9c7 = [];

  if(isDefined(var_6b9886faea34fca6.zone)) {
    var_21d08a8a60a7e9c7[var_21d08a8a60a7e9c7.size] = var_6b9886faea34fca6.zone;
    var_c96b1c3cfbbd6aac = var_6b9886faea34fca6.zone zone_manager::function_9be530aafa9bf229(1, 1);
    var_21d08a8a60a7e9c7 = arraycombine(var_21d08a8a60a7e9c7, var_c96b1c3cfbbd6aac);
  }

  if(isDefined(level.var_13643baf50c26c92)) {
    foreach(info in var_21d08a8a60a7e9c7) {
      if(arraycontains(level.var_13643baf50c26c92, info.zone_name)) {
        var_21d08a8a60a7e9c7 = arrayremove(var_21d08a8a60a7e9c7, info);
      }
    }
  }

  if(var_56b78e42f7e7024e) {
    foreach(info in var_21d08a8a60a7e9c7) {
      if(info.var_bf110b770f0797ff) {
        var_21d08a8a60a7e9c7 = arrayremove(var_21d08a8a60a7e9c7, info);
      }
    }
  }

  return var_21d08a8a60a7e9c7;
}

function private function_b25f1f799772f078() {
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_ee93cb69132540d7", &function_56c4e3fec7091228);
}

function private function_56c4e3fec7091228(params) {
  var_329596c2aabf99a = params[0];

  if(isDefined(var_329596c2aabf99a)) {
    if(var_329596c2aabf99a == "special" || var_329596c2aabf99a == "elite") {
      var_a677c6c89d4a4ba1 = namespace_c7157c2cd884c5d5::function_e05919b47b9a0cda(var_329596c2aabf99a);

      if(isDefined(var_a677c6c89d4a4ba1)) {
        var_329596c2aabf99a = utility::array_random(var_a677c6c89d4a4ba1);
      }
    }

    aitype = function_b3988325430ce242(var_329596c2aabf99a);

    if(!isDefined(aitype)) {
      iprintln("<dev string:x1b4>" + var_329596c2aabf99a + "<dev string:x1ea>");

      return;
    }

    spawn_agent(aitype);
  }
}

function private function_4812746e22d1a576(map_asset) {
  if(isstring(map_asset)) {
    if(!issubstr(map_asset, "zmspawnermapping:")) {
      map_asset = "zmspawnermapping:" + map_asset;
    }

    map_asset = getxhashasset(map_asset);
  }

  scriptbundle = getscriptbundle(map_asset);
  map = [];

  foreach(entry in scriptbundle.var_9ce8b61792329900) {
    kvp = entry.spawnerkvp.kvp;
    map[kvp] = [];

    foreach(subclass_struct in entry.subclass_list) {
      map[kvp][map[kvp].size] = getscriptbundlefieldvalue(subclass_struct.subclass, "name");
    }

    if(entry.var_9dd3c88d94233ec5) {
      subclass_names = getscriptbundlenames("ai_subclass");

      foreach(str_bundle in subclass_names) {
        name = getscriptbundlefieldvalue(str_bundle, "name");
        map[kvp][map[kvp].size] = name;
      }
    }
  }

  var_fa0c38a635ad7f7e = getDvar(@ "hash_834c9031cf7b5e81", "");

  if(var_fa0c38a635ad7f7e.size > 0) {
    var_9ce8b61792329900 = strtok(var_fa0c38a635ad7f7e, "|");

    foreach(var_70a0a51f07bfc85c in var_9ce8b61792329900) {
      var_5683376888deb557 = strtok(var_70a0a51f07bfc85c, ",");

      if(var_5683376888deb557.size > 1) {
        var_f938eea2eb207203 = 1;

        while(var_f938eea2eb207203 < var_5683376888deb557.size) {
          if(!isDefined(map[var_5683376888deb557[0]])) {
            map[var_5683376888deb557[0]] = [];
          }

          map[var_5683376888deb557[0]][map[var_5683376888deb557[0]].size] = var_5683376888deb557[var_f938eea2eb207203];
          var_f938eea2eb207203 += 1;
        }
      }
    }
  }

  return map;
}

function private function_8eb7e07b6604f338() {
  devgui::function_9082edeb5db93280("<dev string:x21d>" + "<dev string:x229>" + "<dev string:x22e>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x230>", "<dev string:x24c>", &function_766b83e668565f0f, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x26e>", "<dev string:x289>", &function_86e1a0681240ecf4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2a1>", "<dev string:x2bd>", &function_8a86ec026b3d6473);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2d6>", "<dev string:x2f5>", &function_ca314c9426eae6b0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x311>", "<dev string:x331>", &function_3940e3221e8dbf03);

  foreach(ai_subclass in getarraykeys(level.var_6a0ca82b96021d66)) {
    devgui::function_cd4e263c1f3018ae("<dev string:x355>" + ai_subclass + "<dev string:x36a>", "<dev string:x36e>" + ai_subclass, &function_a4313d963766760e);
    devgui::function_cd4e263c1f3018ae("<dev string:x355>" + ai_subclass + "<dev string:x38c>", "<dev string:x391>" + ai_subclass, &function_382d50f15764acad);
  }

  devgui::function_502a7d5e4d9dfa5b("<dev string:x3b0>", "<dev string:x3cf>", &function_8b71e74a000d195e, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_766b83e668565f0f() {
  if(!isDefined(level.var_a60e02238c772e13)) {
    function_86e1a0681240ecf4();
  }

  while(true) {
    zones = [];

    foreach(zone in function_3499f0d934761336()) {
      zones[zones.size] = zone.script_zone_name;
    }

    var_88adc8759fc4c6ef = [];
    var_62edb3a79b2bbb64 = [];

    foreach(var_c6afabfe054acafe in level.var_1d03be60f0a95b1c) {
      foreach(spawn_loc in var_c6afabfe054acafe) {
        if(isDefined(spawn_loc.var_d4e786d76c6edbd7) && isDefined(level.var_a60e02238c772e13) && !function_6dcedcf145226f1b(spawn_loc.var_d4e786d76c6edbd7)) {
          continue;
        }

        if(isDefined(spawn_loc.script_label) && !utility::flag(spawn_loc.script_label)) {
          continue;
        }

        var_8a463085b7421350 = (1, 0, 0);

        if(isDefined(spawn_loc.zone_name) && arraycontains(zones, spawn_loc.zone_name)) {
          var_8a463085b7421350 = (0, 1, 0);

          if(isDefined(spawn_loc.var_73a0903c3136ec8e) && !spawn_loc.var_73a0903c3136ec8e) {
            var_8a463085b7421350 = (1, 1, 0);
          }

          var_88adc8759fc4c6ef[var_88adc8759fc4c6ef.size] = spawn_loc;
        } else {
          var_62edb3a79b2bbb64[var_62edb3a79b2bbb64.size] = spawn_loc;
        }

        spawn_loc.var_f23db216e8be964 = var_8a463085b7421350;
      }

      foreach(spawn_loc in var_88adc8759fc4c6ef) {
        function_3364c1974a0508dd(spawn_loc, spawn_loc.var_f23db216e8be964);
      }

      foreach(spawn_loc in var_62edb3a79b2bbb64) {
        function_3364c1974a0508dd(spawn_loc, spawn_loc.var_f23db216e8be964);
      }

      waitframe();
    }
  }
}

function private function_3364c1974a0508dd(spawn_loc, var_8a463085b7421350) {
  sphere(spawn_loc.origin, 8, var_8a463085b7421350, 0, 1);
  text_origin = spawn_loc.origin + (20, 0, 0);
  print3d(text_origin, spawn_loc.zone_name, var_8a463085b7421350, 1, 1.5, 1);
  text_origin -= (0, 0, 5);

  if(isDefined(spawn_loc.var_d4e786d76c6edbd7)) {
    for(i = 0; i < spawn_loc.var_d4e786d76c6edbd7.size; i++) {
      print3d(text_origin - i * (0, 0, 5), spawn_loc.var_d4e786d76c6edbd7[i], var_8a463085b7421350, 1, 0.5, 1);
    }
  } else {
    print3d(text_origin, "<dev string:x3ee>", var_8a463085b7421350, 1, 0.5, 1);
  }

  cooldown_s = 0;

  if(isDefined(spawn_loc.var_70dffb4ad0a32c6)) {
    cooldown_s = spawn_loc.var_70dffb4ad0a32c6 + 3000 - gettime();
    cooldown_s = max(cooldown_s, 0);
  }

  if(cooldown_s > 0) {
    print3d(spawn_loc.origin, cooldown_s, (1, 0, 0), 1, 1, 1);
  }
}

function private function_86e1a0681240ecf4() {
  level.var_a60e02238c772e13 = getarraykeys(level.var_6a0ca82b96021d66);
}

function private function_8a86ec026b3d6473() {
  level.var_a60e02238c772e13 = [];
}

function private function_a4313d963766760e(params) {
  if(!isDefined(level.var_a60e02238c772e13)) {
    function_86e1a0681240ecf4();
  }

  if(isDefined(params[0])) {
    if(!arraycontains(level.var_a60e02238c772e13, params[0])) {
      level.var_a60e02238c772e13[level.var_a60e02238c772e13.size] = params[0];
    }
  }
}

function private function_382d50f15764acad(params) {
  if(!isDefined(level.var_a60e02238c772e13)) {
    function_86e1a0681240ecf4();
  }

  if(isDefined(params[0])) {
    level.var_a60e02238c772e13 = arrayremove(level.var_a60e02238c772e13, params[0]);
  }
}

function private function_6dcedcf145226f1b(var_d4e786d76c6edbd7) {
  if(!isDefined(level.var_a60e02238c772e13)) {
    return 0;
  }

  foreach(ai_subclass in var_d4e786d76c6edbd7) {
    if(arraycontains(level.var_a60e02238c772e13, ai_subclass)) {
      return 1;
    }
  }

  return 0;
}

function private function_8b71e74a000d195e() {
  var_78d6606d597fb76e = 0;

  foreach(ai_subclass in getarraykeys(level.var_6a0ca82b96021d66)) {
    var_78d6606d597fb76e = int(max(var_78d6606d597fb76e, ai_subclass.size));
  }

  while(true) {
    level debug::function_298a6c4895b8935d((400, 300, 0));

    foreach(ai_subclass in getarraykeys(level.var_6a0ca82b96021d66)) {
      function_b0a4496af3252ead(ai_subclass, var_78d6606d597fb76e);
    }

    level debug::function_9de8db536c079b2d();
    waitframe();
  }
}

function private function_b0a4496af3252ead(ai_subclass, var_78d6606d597fb76e) {
  text = ai_subclass;

  for(i = 0; i <= var_78d6606d597fb76e - ai_subclass.size; i++) {
    text += "<dev string:x3f2>";
  }

  if(function_6dcedcf145226f1b([ai_subclass])) {
    text += "<dev string:x3f4>";
  } else {
    text += "<dev string:x3f7>";
  }

  level debug::function_ce323c1a383e915(text, (1, 1, 0));
}

function function_ca314c9426eae6b0() {
  zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    zombie thread function_b2322ec8946d896b();
  }

  level callback::add("<dev string:x3fb>", &function_cbb18a32d1e7e6ba);
}

function function_cbb18a32d1e7e6ba(params) {
  thread function_b2322ec8946d896b();
}

function function_b2322ec8946d896b() {
  level endon(#"game_ended");
  self endon(#"death");

  if(isDefined(self.spawn_loc.zone_name)) {
    zone_name = self.spawn_loc.zone_name;
  }

  while(true) {
    if(isDefined(zone_name)) {
      print3d(self.origin, zone_name, (0, 1, 0), 1, 1);
    }

    waitframe();
  }
}

function function_3940e3221e8dbf03() {
  level callback::remove("<dev string:x3fb>", &function_cbb18a32d1e7e6ba);
}

function private function_2c394c8f97340a46(var_7f0299429f474a98) {
  level.var_7f0299429f474a98 = var_7f0299429f474a98;
}

function function_eeee6cc39266a2a3(spawn_loc) {
  assert(utility::flag("<dev string:x410>"));

  if(spawn_loc.processed) {
    return;
  }

  spawn_loc.processed = 1;
  var_759e4a55f4b07d78 = spawn_loc.target;

  if(!isDefined(var_759e4a55f4b07d78)) {
    var_759e4a55f4b07d78 = zone_manager::function_ac62281be3d43322(spawn_loc.origin);
  }

  spawn_loc.zone_name = var_759e4a55f4b07d78;

  if(isDefined(spawn_loc.script_noteworthy)) {
    spawn_loc.var_d4e786d76c6edbd7 = [];
    var_ffa98d725bd7a487 = strtok(spawn_loc.script_noteworthy, "|");

    foreach(candidate in var_ffa98d725bd7a487) {
      var_d52eee3f9e5a2fcf = function_dc63662f4c025b01(candidate);
      ai_type = function_b3988325430ce242(var_d52eee3f9e5a2fcf) ?? var_d52eee3f9e5a2fcf;
      subclass = ai::function_29ab862ec4f51541(ai_type);

      if(isDefined(subclass)) {
        spawn_loc.var_d4e786d76c6edbd7 = arraycombineunique(spawn_loc.var_d4e786d76c6edbd7, [var_d52eee3f9e5a2fcf]);
        spawn_loc.var_d4e786d76c6edbd7 = arraycombineunique(spawn_loc.var_d4e786d76c6edbd7, [ai::function_29ab862ec4f51541(ai_type)]);

        if(isDefined(level.var_ca22964f08eacf5c[subclass])) {
          spawn_loc.var_d4e786d76c6edbd7 = arraycombine(spawn_loc.var_d4e786d76c6edbd7, level.var_ca22964f08eacf5c[subclass]);
        }
      }

      if(isDefined(level.var_ca22964f08eacf5c[candidate])) {
        spawn_loc.var_d4e786d76c6edbd7 = arraycombine(spawn_loc.var_d4e786d76c6edbd7, level.var_ca22964f08eacf5c[candidate]);
      }
    }

    spawn_loc.var_d4e786d76c6edbd7 = arrayremoveduplicates(spawn_loc.var_d4e786d76c6edbd7);

    foreach(ai_subclass in spawn_loc.var_d4e786d76c6edbd7) {
      level.var_6a0ca82b96021d66[ai_subclass] = 1;
    }
  }

  if(isDefined(var_759e4a55f4b07d78)) {
    var_9e511321d524740 = zone_manager::function_14488b22d0abde53(var_759e4a55f4b07d78);
    spawn_loc.subclass_to_aitype_map = var_9e511321d524740.subclass_to_aitype_map;
  }

  spawn_loc.var_1c0e0c6ae48aa459 = istrue(spawn_loc.var_f0cfa8ccf9a999);

  if(!spawn_loc.var_1c0e0c6ae48aa459 && !spawn_loc.var_b6279e33503ba8f && !(spawn_loc.target == "zone_foundry" && spawn_loc.script_noteworthy == "hvt_large")) {
    var_44daa6498da19d5 = findclosesttacpoint(spawn_loc.origin);

    if(!isDefined(var_44daa6498da19d5) || function_93b6d3e8b4c58539(var_44daa6498da19d5) < 0.1) {
      spawn_loc.var_1c0e0c6ae48aa459 = 1;
    }
  }

  spawn_loc.var_f75026dba575871d = 0;
  spawn_loc.var_2306e1230e900f37 = 0;

  if(isDefined(spawn_loc.script_label)) {
    level thread function_aadc23c1a676facb(var_759e4a55f4b07d78, spawn_loc, spawn_loc.script_label);
    return;
  }

  assert(isDefined(var_759e4a55f4b07d78), "<dev string:x433>" + spawn_loc.origin);

  if(!isDefined(level.var_1d03be60f0a95b1c[var_759e4a55f4b07d78])) {
    level.var_1d03be60f0a95b1c[var_759e4a55f4b07d78] = [];
  }

  level.var_1d03be60f0a95b1c[var_759e4a55f4b07d78][level.var_1d03be60f0a95b1c[var_759e4a55f4b07d78].size] = spawn_loc;
}