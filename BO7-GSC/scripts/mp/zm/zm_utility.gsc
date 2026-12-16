/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\zm_utility.gsc
****************************************/

#using scripts\mp\electric_power_switch.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\currency.gsc;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using script_49e4a4c208f44b76;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using script_5440ce5a82ec5485;
#using scripts\mp\doorbuy.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_7b1e082b2533e255;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\content_manager.gsc;
#using script_7ebf3468c1644f46;
#using script_9b5f893c39bde3a;
#using scripts\anim\utility;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\agents\agent_utility;
#using scripts\mp\equipment;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\playerlogic;
#using scripts\mp\supers;

#namespace zm_utility;

function autoexec function_1501231b903aad49() {
  utility::registersharedfunc(#"zm_utility", #"hash_664f6f3563adae69", &function_922d522db5f1ceda);
  utility::registersharedfunc(#"zm_utility", #"hash_845af08812d1a34", &function_2bfd8f5c93636b35);
  utility::registersharedfunc(#"zm_utility", #"hash_aa5e3e963ec5ea62", &teleport_player);
}

function function_bd2c15d9f0354e97() {
  if(!isDefined(level.var_ece703e3d116381c)) {
    level.var_ece703e3d116381c = "team_two_hundred";
  }

  return level.var_ece703e3d116381c;
}

function function_90d4623569c6a861() {
  zombies = getaiarray(function_bd2c15d9f0354e97());
  var_4c6516944983d5d8 = [];

  foreach(zombie in zombies) {
    if(function_b93288512cab9b8c(zombie)) {
      var_4c6516944983d5d8[var_4c6516944983d5d8.size] = zombie;
    }
  }

  return var_4c6516944983d5d8;
}

function function_cf67225ad7a03071() {
  zombies = getaiarray(function_bd2c15d9f0354e97());
  var_6a22e4e713e41f90 = 0;

  foreach(zombie in zombies) {
    if(function_b93288512cab9b8c(zombie)) {
      var_6a22e4e713e41f90++;
    }
  }

  return var_6a22e4e713e41f90;
}

function function_205b7482cb035d0e(var_c60105d2445aa45f) {
  assert(isDefined(var_c60105d2445aa45f), "<dev string:x24>");
  zombies = getaiarray(function_bd2c15d9f0354e97());
  var_cf0c50d091419bbd = [];

  foreach(zombie in zombies) {
    if(function_b93288512cab9b8c(zombie)) {
      if(zombie.subclass == var_c60105d2445aa45f) {
        var_cf0c50d091419bbd[var_cf0c50d091419bbd.size] = zombie;
      }
    }
  }

  return var_cf0c50d091419bbd;
}

function function_b93288512cab9b8c(zombie) {
  return !zombie utility::ent_flag("scene_active") && isalive(zombie) && !zombie utility::doinglongdeath() && !zombie utility::ent_flag("death_engaged") && !zombie._blackboard.zombieindespawn;
}

function function_2453a16ad4a092f8(var_e22515fa4eb37b17 = 0, var_53b9cbd8aea1973e) {
  var_aad97459ddb147b7 = var_53b9cbd8aea1973e ?? level.var_a009ab14ee0d3223.var_63a0ca44b877a390;
  var_1dd17952f61c8b4 = function_cf67225ad7a03071();
  var_df6cc62701a843ad = var_1dd17952f61c8b4 - var_aad97459ddb147b7;
  var_c8706d5f80eaaf74 = getfreeagentcount();
  var_2147d6bd4119fbe0 = var_e22515fa4eb37b17 - var_c8706d5f80eaaf74;
  var_df6cc62701a843ad = maxint(var_df6cc62701a843ad, var_2147d6bd4119fbe0);
  return var_df6cc62701a843ad;
}

function function_de1e44f3eebff7d(player) {
  return isalive(player) && player.sessionstate != "spectator";
}

function get_round_number() {
  if(isDefined(level.var_3e1f2c9181cb3691)) {
    return [[level.var_3e1f2c9181cb3691]]();
  }

  return 1;
}

function function_1588b24fa1d03f3b(movespeed) {
  var_b556b23ce8934397 = 0;

  switch (movespeed) {
    case #"hash_bdea5e7441323370":
      var_b556b23ce8934397 = 0;
      break;
    case #"hash_9710f96c58beeaaa":
      var_b556b23ce8934397 = 1;
      break;
    case #"hash_eb06fed69a41dab5":
      var_b556b23ce8934397 = 2;
      break;
    case #"hash_941b91394072b0c1":
      var_b556b23ce8934397 = 3;
      break;
  }

  return var_b556b23ce8934397;
}

function function_3aa660fdfe227adb(movespeed) {
  var_8fe94c9033386371 = "walk";

  if(movespeed >= 1 && movespeed <= 35) {
    var_8fe94c9033386371 = "walk";
  } else if(movespeed >= 36 && movespeed <= 70) {
    var_8fe94c9033386371 = "run";
  } else if(movespeed >= 71 && movespeed <= 236) {
    var_8fe94c9033386371 = "sprint";
  } else if(movespeed >= 237) {
    var_8fe94c9033386371 = "super_sprint";
  }

  return var_8fe94c9033386371;
}

function function_d65026d5f7ec85db() {
  zombies = getaiarray(function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    if(!isalive(zombie) || zombie utility::ent_flag("scene_active") || !zombie val::get("death")) {
      continue;
    }

    if(zombie.var_698cf8d8d4a8cbb9) {
      zombie val::reset("fog_zombie_shield", "damageshield");
      zombie.nocorpse = 1;
      zombie.var_b6fba264632f0984 = "zm_fog";
    }

    if(zombie val::get("damageshield_allow_delete")) {
      zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
    }

    if(zombie.magic_bullet_shield || zombie.damageshield) {
      continue;
    }

    zombie.var_b6fba264632f0984 = "zm_utility_kill_all_zombies";
    zombie kill();
    waitframe();
  }
}

function function_1bd2eda42461fad1(round) {
  if(round > 999) {
    level thread function_3fe383361d9c293c();
    round = 999;
    return;
  }

  setomnvar("ui_round_num", round);

  if(zm_round_spawning::function_2aca523b730669ad(round)) {
    setomnvar("ui_is_special_round", 1);
    return;
  }

  setomnvar("ui_is_special_round", 0);
}

function private function_3fe383361d9c293c() {
  level endon(#"game_ended");
  setomnvar("ui_round_num", 0);
  waitframe();
  setomnvar("ui_round_num", 999);
}

function function_3558e91cc9f432c1(round) {
  setomnvar("ui_round_cap", round);
}

function function_71d7c0e7375ef487(var_5da531956c557870, var_ab1fe7a61bd9497a, excluders, var_e09dcd6fa16709eb = 1, var_f91d560f10f09779, var_5a18d551d834f089, var_e7d7d7b914b773f0, process, sparams) {
  assert(isint(var_5da531956c557870) && var_5da531956c557870 > 0, "<dev string:x39>");
  now = gettime();

  if(level.var_21a155c9f2141948 == now) {
    return false;
  }

  level.var_21a155c9f2141948 = now;

  if(!isDefined(var_ab1fe7a61bd9497a) || var_ab1fe7a61bd9497a.size < 1) {
    return false;
  }

  var_ee0e7a7788a0daa4 = function_b2a68488b81704f5(1, function_bd2c15d9f0354e97());
  var_a8ed9dcd9413dc0a = undefined;

  if(!isarray(excluders) || excluders.size <= 0) {
    excluders = [];
  } else {
    var_ee0e7a7788a0daa4 = arrayremove(var_ee0e7a7788a0daa4, excluders);
  }

  var_1d6c9472858bf4c0 = 0;
  max_agents = getmaxagents();
  assert(var_5da531956c557870 <= max_agents, "<dev string:x7e>" + var_5da531956c557870 + "<dev string:x8e>");

  if(var_e09dcd6fa16709eb) {
    var_a4dde51d51153d2c = var_f91d560f10f09779 ?? 0.5;
  }

  for(var_81a672f382a47d80 = 0; var_81a672f382a47d80 < var_5da531956c557870; var_81a672f382a47d80++) {
    if(isDefined(process) && level.var_147ae5306edffb63 == gettime()) {
      var_81a672f382a47d80--;
      waitframe();
      continue;
    }

    if(var_ee0e7a7788a0daa4.size > 0) {
      for(i = var_ee0e7a7788a0daa4.size - 1; i >= 0; i--) {
        zombie = var_ee0e7a7788a0daa4[i];

        if(!isalive(zombie) || zombie.health < 1 || zombie utility::ent_flag("scene_active") || zombie.b_ignore_cleanup || zombie._blackboard.zombieindespawn) {
          continue;
        }

        if(!arraycontains(var_ab1fe7a61bd9497a, zombie.aicategory) && !arraycontains(var_ab1fe7a61bd9497a, zombie.subclass)) {
          continue;
        }

        foreach(excluder in excluders) {
          if(zombie == excluder) {
            excluded = 1;
            break;
          }
        }

        if(excluded) {
          continue;
        }

        if(var_5a18d551d834f089) {
          nearby_players = player_utility::script_getplayersinradius(zombie.origin, var_e7d7d7b914b773f0);
          var_a8ed9dcd9413dc0a = nearby_players.size > 0 ? undefined : zombie;

          if(isDefined(var_a8ed9dcd9413dc0a)) {
            break;
          }

          continue;
        }

        var_a8ed9dcd9413dc0a = zombie;
        break;
      }
    }

    if(isDefined(var_a8ed9dcd9413dc0a)) {
      var_a8ed9dcd9413dc0a zm_cleanup_manager::function_dd62e2042418b7e5();
      despawned = 0;

      if(isDefined(var_a4dde51d51153d2c) && agent_utility::getnumactiveagents() + var_1d6c9472858bf4c0 < max_agents && getplayerinfluenceatposition(var_a8ed9dcd9413dc0a.origin) >= var_a4dde51d51153d2c) {
        despawned = var_a8ed9dcd9413dc0a zombie_utils::function_46ea1b3f9d0c30e9();

        if(despawned) {
          var_1d6c9472858bf4c0++;
        }
      }

      if(!despawned) {
        var_a8ed9dcd9413dc0a.var_b6fba264632f0984 = "zm_utility_recycle_furthest_zombie";
        var_a8ed9dcd9413dc0a kill();
      }

      if(isDefined(process)) {
        zombie = [[process]](sparams);

        if(isDefined(zombie) && isDefined(sparams)) {
          if(!isDefined(sparams.var_98ac9ed44d003a59)) {
            sparams.var_98ac9ed44d003a59 = [];
          }

          sparams.var_98ac9ed44d003a59[sparams.var_98ac9ed44d003a59.size] = zombie;
        }
      }

      if(var_81a672f382a47d80 < var_5da531956c557870 - 1) {
        waitframe();
      }

      continue;
    }

    return false;
  }

  return true;
}

function function_922d522db5f1ceda(var_f6ea54cdc54d753, var_ab1fe7a61bd9497a, excluders, var_53b9cbd8aea1973e, var_e09dcd6fa16709eb, var_f91d560f10f09779, var_5a18d551d834f089, var_e7d7d7b914b773f0) {
  assert(isint(var_f6ea54cdc54d753) && var_f6ea54cdc54d753 > 0, "<dev string:x39>");

  if(level.var_21a155c9f2141948 == gettime()) {
    return false;
  }

  var_50e48382a36fbea8 = function_2453a16ad4a092f8(var_f6ea54cdc54d753, var_53b9cbd8aea1973e);

  if(var_50e48382a36fbea8 > 0) {
    var_dc8f3cc07a2c7cee = function_71d7c0e7375ef487(var_50e48382a36fbea8, var_ab1fe7a61bd9497a, excluders, var_e09dcd6fa16709eb, var_f91d560f10f09779, var_5a18d551d834f089, var_e7d7d7b914b773f0);

    if(var_dc8f3cc07a2c7cee == 0) {
      return false;
    }
  }

  return true;
}

function function_5f46b6e741572ed0(var_e22515fa4eb37b17, var_ab1fe7a61bd9497a, var_7f7440d7b70d996a, sparams, excluders, var_53b9cbd8aea1973e, var_e09dcd6fa16709eb, var_f91d560f10f09779, var_5a18d551d834f089, var_e7d7d7b914b773f0) {
  assert(isint(var_e22515fa4eb37b17) && var_e22515fa4eb37b17 > 0, "<dev string:x39>");
  sparams.var_98ac9ed44d003a59 = [];

  while(var_e22515fa4eb37b17 > 0) {
    var_df6cc62701a843ad = function_2453a16ad4a092f8(var_e22515fa4eb37b17, var_53b9cbd8aea1973e);

    if(var_df6cc62701a843ad > 0) {
      function_922d522db5f1ceda(1, var_ab1fe7a61bd9497a, excluders, var_e09dcd6fa16709eb, var_f91d560f10f09779, var_5a18d551d834f089, var_e7d7d7b914b773f0);
      waitframe();
      continue;
    }

    if(level.var_147ae5306edffb63 != gettime()) {
      if(var_df6cc62701a843ad == 0) {
        if(function_71d7c0e7375ef487(1, var_ab1fe7a61bd9497a, excluders, var_e09dcd6fa16709eb, var_f91d560f10f09779, var_5a18d551d834f089, var_e7d7d7b914b773f0, var_7f7440d7b70d996a, sparams)) {
          var_e22515fa4eb37b17--;
        }
      } else {
        zombie = [[var_7f7440d7b70d996a]](sparams);

        if(isDefined(zombie)) {
          sparams.var_98ac9ed44d003a59[sparams.var_98ac9ed44d003a59.size] = zombie;
          var_e22515fa4eb37b17--;

          if(var_e22515fa4eb37b17 == 0) {
            break;
          }
        }
      }
    }

    waitframe();
  }

  return sparams.var_98ac9ed44d003a59;
}

function function_9f6754719bfeaeb1(var_ab1fe7a61bd9497a, var_7f7440d7b70d996a, sparams, excluders, var_53b9cbd8aea1973e, var_e09dcd6fa16709eb, var_f91d560f10f09779, var_5a18d551d834f089, var_e7d7d7b914b773f0) {
  var_98ac9ed44d003a59 = function_5f46b6e741572ed0(1, var_ab1fe7a61bd9497a, var_7f7440d7b70d996a, sparams, excluders, var_53b9cbd8aea1973e, var_e09dcd6fa16709eb, var_f91d560f10f09779, var_5a18d551d834f089, var_e7d7d7b914b773f0);

  if(var_98ac9ed44d003a59.size == 0) {
    println("<dev string:xc9>");
  } else if(var_98ac9ed44d003a59.size > 1) {
    println("<dev string:x113>");
  }

  return var_98ac9ed44d003a59[0];
}

function killstreak_assigntargetmarkers(user) {
  enemies = getaiarray(function_bd2c15d9f0354e97());
  friendlies = getaiarray(self.team);

  foreach(player in level.players) {
    if(level.teambased && player.team != self.team) {
      continue;
    }

    friendlies[friendlies.size] = player;
  }

  groupsstruct = spawnStruct();
  groupsstruct.enemytargetmarkergroup = enemies;
  groupsstruct.friendlytargetmarkergroup = friendlies;
  groupsstruct.var_d164bd71a2690aba = enemies;
  return groupsstruct;
}

function open_sesame() {
  iprintlnbold("OPEN SESAME!");
  electric_power_switch::function_2d462dbfcc76b0db(1);

  foreach(player in level.players) {
    player currency::add_currency_amount(#"essence", 10000);
    player currency::add_currency_amount(#"salvage", 2500);
    player currency::add_currency_amount(#"rare_salvage", 2500);
  }

  doorbuy::function_c709b3a87635155e();
  level utility::flag_set("open_sesame");
}

function function_1c9c2fe2e9936f90(timeout) {
  self endon(#"death");
  ent = spawnStruct();
  childthread function_2496dbcbbf5d937f(ent);
  ent childthread utility::timeout_struct(timeout);
  ent waittill(#"returned", var_941f4a21980977c5);
  ent notify(#"die");
  return var_941f4a21980977c5;
}

function private function_2496dbcbbf5d937f(ent) {
  ent endon(#"die");
  self waittill(#"trigger", var_38e917398d4a17bd);
  ent notify(#"returned", var_38e917398d4a17bd);
}

function function_9a02825c59859e49(v_origin, n_distance = 2000, var_6b553f8d178bee38 = 60) {
  assert(isPlayer(self), "<dev string:x184>");

  if(n_distance > 0 && distancesquared(self.origin, v_origin) > squared(n_distance)) {
    return false;
  }

  if(utility::within_fov(self getEye(), self getplayerangles(), v_origin, cos(var_6b553f8d178bee38))) {
    return true;
  }

  return false;
}

function function_157b74f7b9e1ef04(v_origin, n_distance = 2000, var_6b553f8d178bee38 = 60) {
  for(i = 0; i < level.players.size; i++) {
    player = level.players[i];

    while(isDefined(player.origin) && isDefined(player.angles) && player function_9a02825c59859e49(v_origin, n_distance, var_6b553f8d178bee38)) {
      i = 0;
      wait 0.5;
    }
  }
}

function function_ba69bfe327f773ea(n_rarity) {
  self setclientomnvar("ui_current_weapon_tier", n_rarity);
}

function function_92275a9d3969d91d(var_4896d96362aaa9cd = 0, var_675470c52a36ae4d = 0, var_439e79675a2635bf = 0, var_17ffd96134c8b558 = 0, var_9b918a0c3b22552f = 0, var_9b97ff209e4a2e8 = 0, var_12e0c712ca4ae30f = 0, var_9d7bf4d023909cad) {
  assert(isPlayer(self), "<dev string:x1a9>");
  player = self;
  player utility::ent_flag_set("taking_zombie_loadout");
  var_bbbda94bff1fab15 = [];

  if(!var_4896d96362aaa9cd) {
    primary_weapon = player item_weapon::function_e7484276ad85f220(#"hash_95573b006ee1ee86");

    if(isDefined(primary_weapon) && (!var_9b97ff209e4a2e8 || var_9b97ff209e4a2e8 && primary_weapon != level.defaultfist)) {
      var_bbbda94bff1fab15[var_bbbda94bff1fab15.size] = primary_weapon;
    }
  }

  if(!var_675470c52a36ae4d) {
    secondary_weapon = player item_weapon::function_e7484276ad85f220(#"hash_95573c006ee1f039");

    if(isDefined(secondary_weapon) && (!var_9b97ff209e4a2e8 || var_9b97ff209e4a2e8 && secondary_weapon != level.defaultfist)) {
      var_bbbda94bff1fab15[var_bbbda94bff1fab15.size] = secondary_weapon;
    }
  }

  if(!var_12e0c712ca4ae30f && player zombie_perks::has_perk("specialty_z_mod")) {
    third_weapon = player.var_3bf72dcd2775aa78;

    if(isDefined(third_weapon) && (!var_9b97ff209e4a2e8 || var_9b97ff209e4a2e8 && third_weapon != level.defaultfist)) {
      var_bbbda94bff1fab15[var_bbbda94bff1fab15.size] = third_weapon;
    }
  }

  if(!var_439e79675a2635bf) {
    if(isDefined(player.var_cc1262e66dbb1c79)) {
      var_bbbda94bff1fab15[var_bbbda94bff1fab15.size] = player.var_cc1262e66dbb1c79;
    }
  }

  var_59de2a13c311d37f = var_bbbda94bff1fab15.size;

  if(var_9d7bf4d023909cad && isarray(var_9d7bf4d023909cad)) {
    for(i = 0; i < var_59de2a13c311d37f; i++) {
      if(var_bbbda94bff1fab15[i].basename) {
        if(arraycontains(var_9d7bf4d023909cad, var_bbbda94bff1fab15[i].basename)) {
          var_bbbda94bff1fab15[i] = undefined;
        }
      }
    }
  }

  foreach(weapon in var_bbbda94bff1fab15) {
    if(weapon) {
      player takeweapon(weapon);
    }
  }

  if(!var_17ffd96134c8b558) {
    equipment = player item_equipment::function_ba3a484954eaadec("primary");
    player equipment_mp::takeequipment("primary");
  }

  if(!var_9b918a0c3b22552f) {
    equipment = player item_equipment::function_ba3a484954eaadec("secondary");
    player equipment_mp::takeequipment("secondary");
  }

  player utility::ent_flag_clear("taking_zombie_loadout");
}

function function_d47920bb0d5fa327(save_source = "UNKNOWN") {
  if(!isDefined(self)) {
    return;
  }

  player = self;
  player utility::ent_flag("saving_zombie_loadout");
  player endon(#"death");
  player.var_9c6db090585d2df2 = player getcurrentweapon();
  var_3df86f0b126863ab = [];
  var_3df86f0b126863ab["save_source"] = save_source;
  var_3df86f0b126863ab["primary"] = [];
  var_3df86f0b126863ab["primary"]["weapon"] = player item_weapon::function_e7484276ad85f220(#"hash_95573b006ee1ee86");

  if(isDefined(var_3df86f0b126863ab["primary"]["weapon"])) {
    altweapon = var_3df86f0b126863ab["primary"]["weapon"] getaltweapon();
    var_3df86f0b126863ab["primary"]["clip_left"] = self getweaponammoclip(var_3df86f0b126863ab["primary"]["weapon"], "left");
    var_3df86f0b126863ab["primary"]["clip_right"] = self getweaponammoclip(var_3df86f0b126863ab["primary"]["weapon"], "right");
    var_3df86f0b126863ab["primary"]["stock"] = self getweaponammostock(var_3df86f0b126863ab["primary"]["weapon"]);
    var_3df86f0b126863ab["primary"]["pap_level"] = pack_a_punch::get_pap_level(var_3df86f0b126863ab["primary"]["weapon"]);
    var_3df86f0b126863ab["primary"]["rarity"] = item_weapon::function_fb81bd2fe070faa6(var_3df86f0b126863ab["primary"]["weapon"]);
    var_3df86f0b126863ab["primary"]["ammo_mod"] = ammo_mod::get_ammo_mod_name(var_3df86f0b126863ab["primary"]["weapon"]);
    var_3df86f0b126863ab["primary"]["alt_clip"] = self getweaponammoclip(altweapon);
    var_3df86f0b126863ab["primary"]["alt_stock"] = self getweaponammostock(altweapon);
    var_3df86f0b126863ab["primary"]["is_in_alt_mode"] = self isalternatemode(var_3df86f0b126863ab["primary"]["weapon"]);
  }

  var_3df86f0b126863ab["secondary"] = [];
  var_3df86f0b126863ab["secondary"]["weapon"] = player item_weapon::function_e7484276ad85f220(#"hash_95573c006ee1f039");

  if(isDefined(var_3df86f0b126863ab["secondary"]["weapon"])) {
    altweapon = var_3df86f0b126863ab["secondary"]["weapon"] getaltweapon();
    var_3df86f0b126863ab["secondary"]["clip_left"] = self getweaponammoclip(var_3df86f0b126863ab["secondary"]["weapon"], "left");
    var_3df86f0b126863ab["secondary"]["clip_right"] = self getweaponammoclip(var_3df86f0b126863ab["secondary"]["weapon"], "right");
    var_3df86f0b126863ab["secondary"]["stock"] = self getweaponammostock(var_3df86f0b126863ab["secondary"]["weapon"]);
    var_3df86f0b126863ab["secondary"]["pap_level"] = pack_a_punch::get_pap_level(var_3df86f0b126863ab["secondary"]["weapon"]);
    var_3df86f0b126863ab["secondary"]["rarity"] = item_weapon::function_fb81bd2fe070faa6(var_3df86f0b126863ab["secondary"]["weapon"]);
    var_3df86f0b126863ab["secondary"]["ammo_mod"] = ammo_mod::get_ammo_mod_name(var_3df86f0b126863ab["secondary"]["weapon"]);
    var_3df86f0b126863ab["secondary"]["alt_clip"] = self getweaponammoclip(altweapon);
    var_3df86f0b126863ab["secondary"]["alt_stock"] = self getweaponammostock(altweapon);
    var_3df86f0b126863ab["secondary"]["is_in_alt_mode"] = self isalternatemode(var_3df86f0b126863ab["secondary"]["weapon"]);
  }

  var_3df86f0b126863ab["third_weapon"] = [];

  if(isDefined(player.var_3bf72dcd2775aa78) && player zombie_perks::has_perk("specialty_z_mod") && player hasweapon(player.var_3bf72dcd2775aa78)) {
    var_3df86f0b126863ab["third_weapon"]["weapon"] = player.var_3bf72dcd2775aa78;
    altweapon = var_3df86f0b126863ab["third_weapon"]["weapon"] getaltweapon();
    var_3df86f0b126863ab["third_weapon"]["clip_left"] = self getweaponammoclip(var_3df86f0b126863ab["third_weapon"]["weapon"], "left");
    var_3df86f0b126863ab["third_weapon"]["clip_right"] = self getweaponammoclip(var_3df86f0b126863ab["third_weapon"]["weapon"], "right");
    var_3df86f0b126863ab["third_weapon"]["stock"] = self getweaponammostock(var_3df86f0b126863ab["third_weapon"]["weapon"]);
    var_3df86f0b126863ab["third_weapon"]["pap_level"] = pack_a_punch::get_pap_level(var_3df86f0b126863ab["third_weapon"]["weapon"]);
    var_3df86f0b126863ab["third_weapon"]["rarity"] = item_weapon::function_fb81bd2fe070faa6(var_3df86f0b126863ab["third_weapon"]["weapon"]);
    var_3df86f0b126863ab["third_weapon"]["ammo_mod"] = ammo_mod::get_ammo_mod_name(var_3df86f0b126863ab["third_weapon"]["weapon"]);
    var_3df86f0b126863ab["third_weapon"]["alt_clip"] = self getweaponammoclip(altweapon);
    var_3df86f0b126863ab["third_weapon"]["alt_stock"] = self getweaponammostock(altweapon);
    var_3df86f0b126863ab["third_weapon"]["is_in_alt_mode"] = self isalternatemode(var_3df86f0b126863ab["third_weapon"]["weapon"]);
  }

  var_3df86f0b126863ab["tertiary"] = [];
  var_3df86f0b126863ab["tertiary"]["weapon"] = player.var_cc1262e66dbb1c79;

  if(isDefined(var_3df86f0b126863ab["tertiary"]["weapon"])) {
    altweapon = var_3df86f0b126863ab["tertiary"]["weapon"] getaltweapon();
    var_3df86f0b126863ab["tertiary"]["clip_right"] = self getweaponammoclip(var_3df86f0b126863ab["tertiary"]["weapon"], "right");
    var_3df86f0b126863ab["tertiary"]["stock"] = self getweaponammostock(var_3df86f0b126863ab["tertiary"]["weapon"]);
    var_3df86f0b126863ab["tertiary"]["pap_level"] = pack_a_punch::get_pap_level(var_3df86f0b126863ab["tertiary"]["weapon"]);
    var_3df86f0b126863ab["tertiary"]["rarity"] = item_weapon::function_fb81bd2fe070faa6(var_3df86f0b126863ab["tertiary"]["weapon"]);
    var_3df86f0b126863ab["tertiary"]["ammo_mod"] = ammo_mod::get_ammo_mod_name(var_3df86f0b126863ab["tertiary"]["weapon"]);
    var_3df86f0b126863ab["tertiary"]["alt_clip"] = self getweaponammoclip(altweapon);
    var_3df86f0b126863ab["tertiary"]["alt_stock"] = self getweaponammostock(altweapon);
    var_3df86f0b126863ab["tertiary"]["is_in_alt_mode"] = self isalternatemode(var_3df86f0b126863ab["tertiary"]["weapon"]);
  }

  var_3df86f0b126863ab["equip_primary"] = [];
  var_3df86f0b126863ab["equip_primary"]["weapon"] = player item_equipment::function_ba3a484954eaadec("primary");
  var_3df86f0b126863ab["equip_secondary"] = [];
  var_3df86f0b126863ab["equip_secondary"]["weapon"] = player item_equipment::function_ba3a484954eaadec("secondary");
  var_3df86f0b126863ab["super"] = [];
  var_3df86f0b126863ab["super"]["ref"] = player supers_mp::getcurrentsuperref();
  var_3df86f0b126863ab["super"]["points"] = player supers_mp::getcurrentsuperbasepoints();
  var_3df86f0b126863ab["super"]["extra_points"] = player.overclockcharge ?? 0;
  player.a_saved_weapons = var_3df86f0b126863ab;
  player utility::ent_flag_clear("saving_zombie_loadout");
}

function function_663d59490abc834f(var_20231d0ef435c90e, var_413e5c73facaba4a = 0, var_e0d49dac3fa9e1ae = 0, var_409ac28b4167c42d = 0, var_d1967ab318474405 = 0, var_dd61a26591447836 = 0, var_34c9dcb053df0fd4 = 0) {
  player = self;
  player utility::ent_flag_waitopen_all_array(["saving_zombie_loadout", "taking_zombie_loadout"]);

  if(!player) {
    return;
  }

  if(!isDefined(player.a_saved_weapons)) {
    assert(isDefined(player.a_saved_weapons), "<dev string:x1d4>");
    return;
  }

  a_saved_weapons = player.a_saved_weapons;

  if(!isDefined(var_20231d0ef435c90e)) {
    var_20231d0ef435c90e = player.var_9c6db090585d2df2;
  }

  player function_92275a9d3969d91d(undefined, undefined, var_dd61a26591447836, var_e0d49dac3fa9e1ae, var_409ac28b4167c42d, undefined, var_d1967ab318474405);

  if(isDefined(a_saved_weapons["primary"]["weapon"])) {
    var_f5014f8d49ac38 = a_saved_weapons["primary"];
    weapon = var_f5014f8d49ac38["weapon"];
    var_347c97b7b60df1ea = 1;

    if(isweapon(weapon) && weapon::iswonderweapon(weapon) && var_34c9dcb053df0fd4 && isDefined(level.var_16044f6f91277648)) {
      var_347c97b7b60df1ea = [[level.var_16044f6f91277648]]();
    }

    if(isweapon(weapon) && var_347c97b7b60df1ea) {
      is_in_alt_mode = var_f5014f8d49ac38["is_in_alt_mode"];
      altweapon = weapon getaltweapon();
      var_5d8cc93233d1451a = weapon;

      if(is_in_alt_mode && !isnullweapon(altweapon)) {
        var_5d8cc93233d1451a = altweapon;
      }

      player giveweapon(var_5d8cc93233d1451a, undefined, 0, -1, 1);
      player assignweaponprimaryslot(weapon);
      player.primaryweaponobj = weapon;
      player setweaponammoclip(weapon, var_f5014f8d49ac38["clip_left"], "left");
      player setweaponammoclip(weapon, var_f5014f8d49ac38["clip_right"], "right");
      player setweaponammostock(weapon, var_f5014f8d49ac38["stock"]);

      if(!isnullweapon(altweapon)) {
        player setweaponammoclip(altweapon, var_f5014f8d49ac38["alt_clip"]);
        player setweaponammostock(altweapon, var_f5014f8d49ac38["alt_stock"]);
      }

      var_8214e49c845021b5 = weapon == var_20231d0ef435c90e;

      if(var_f5014f8d49ac38["pap_level"] > 0) {
        player pack_a_punch::function_3f3b9cdbb4843e45(weapon, var_f5014f8d49ac38["pap_level"], var_8214e49c845021b5);
      }

      player item_weapon::function_40e1cbd0e1f47d1a(weapon, var_f5014f8d49ac38["rarity"], var_8214e49c845021b5);

      if(var_f5014f8d49ac38["ammo_mod"]) {
        player ammo_mod::add_ammo_mod_to_weapon(weapon, var_f5014f8d49ac38["ammo_mod"], var_8214e49c845021b5);
      }
    }
  }

  if(isDefined(a_saved_weapons["secondary"]["weapon"])) {
    var_f5014f8d49ac38 = a_saved_weapons["secondary"];
    weapon = var_f5014f8d49ac38["weapon"];
    var_347c97b7b60df1ea = 1;

    if(isweapon(weapon) && weapon::iswonderweapon(weapon) && var_34c9dcb053df0fd4 && isDefined(level.var_16044f6f91277648)) {
      var_347c97b7b60df1ea = [[level.var_16044f6f91277648]]();
    }

    if(isweapon(weapon) && var_347c97b7b60df1ea) {
      is_in_alt_mode = var_f5014f8d49ac38["is_in_alt_mode"];
      altweapon = weapon getaltweapon();
      var_5d8cc93233d1451a = weapon;

      if(is_in_alt_mode && !isnullweapon(altweapon)) {
        var_5d8cc93233d1451a = altweapon;
      }

      player giveweapon(var_5d8cc93233d1451a, undefined, 0, -1, 1);
      player assignweaponprimaryslot(weapon);
      player.secondaryweaponobj = weapon;
      player setweaponammoclip(weapon, var_f5014f8d49ac38["clip_left"], "left");
      player setweaponammoclip(weapon, var_f5014f8d49ac38["clip_right"], "right");
      player setweaponammostock(weapon, var_f5014f8d49ac38["stock"]);

      if(!isnullweapon(altweapon)) {
        player setweaponammoclip(altweapon, var_f5014f8d49ac38["alt_clip"]);
        player setweaponammostock(altweapon, var_f5014f8d49ac38["alt_stock"]);
      }

      var_8214e49c845021b5 = weapon == var_20231d0ef435c90e;

      if(var_f5014f8d49ac38["pap_level"] > 0) {
        player pack_a_punch::function_3f3b9cdbb4843e45(weapon, var_f5014f8d49ac38["pap_level"], var_8214e49c845021b5);
      }

      player item_weapon::function_40e1cbd0e1f47d1a(weapon, var_f5014f8d49ac38["rarity"], var_8214e49c845021b5);

      if(var_f5014f8d49ac38["ammo_mod"]) {
        player ammo_mod::add_ammo_mod_to_weapon(weapon, var_f5014f8d49ac38["ammo_mod"], var_8214e49c845021b5);
      }
    }
  }

  if(!var_d1967ab318474405 && player zombie_perks::has_perk("specialty_z_mod")) {
    if(isDefined(a_saved_weapons["third_weapon"]["weapon"])) {
      var_f5014f8d49ac38 = a_saved_weapons["third_weapon"];
      weapon = var_f5014f8d49ac38["weapon"];
      var_347c97b7b60df1ea = 1;

      if(isweapon(weapon) && weapon::iswonderweapon(weapon) && var_34c9dcb053df0fd4 && isDefined(level.var_16044f6f91277648)) {
        var_347c97b7b60df1ea = [[level.var_16044f6f91277648]]();
      }

      if(isweapon(weapon) && var_347c97b7b60df1ea) {
        is_in_alt_mode = var_f5014f8d49ac38["is_in_alt_mode"];
        altweapon = weapon getaltweapon();
        var_5d8cc93233d1451a = weapon;

        if(is_in_alt_mode && !isnullweapon(altweapon)) {
          var_5d8cc93233d1451a = altweapon;
        }

        player giveweapon(var_5d8cc93233d1451a, undefined, 0, -1, 1);
        player assignweaponprimaryslot(weapon);
        player.var_3bf72dcd2775aa78 = weapon;
        player setweaponammoclip(weapon, var_f5014f8d49ac38["clip_left"], "left");
        player setweaponammoclip(weapon, var_f5014f8d49ac38["clip_right"], "right");
        player setweaponammostock(weapon, var_f5014f8d49ac38["stock"]);

        if(!isnullweapon(altweapon)) {
          player setweaponammoclip(altweapon, var_f5014f8d49ac38["alt_clip"]);
          player setweaponammostock(altweapon, var_f5014f8d49ac38["alt_stock"]);
        }

        var_8214e49c845021b5 = weapon == var_20231d0ef435c90e;

        if(var_f5014f8d49ac38["pap_level"] > 0) {
          player pack_a_punch::function_3f3b9cdbb4843e45(weapon, var_f5014f8d49ac38["pap_level"], var_8214e49c845021b5);
        }

        player item_weapon::function_40e1cbd0e1f47d1a(weapon, var_f5014f8d49ac38["rarity"], var_8214e49c845021b5);

        if(var_f5014f8d49ac38["ammo_mod"]) {
          player ammo_mod::add_ammo_mod_to_weapon(weapon, var_f5014f8d49ac38["ammo_mod"], var_8214e49c845021b5);
        }

        player.var_1dbdf5cd10dc5432 = item_weapon::function_1464d1c9177c4934(weapon);
      }
    }
  }

  if(!var_dd61a26591447836 && isDefined(a_saved_weapons["tertiary"]["weapon"])) {
    var_f5014f8d49ac38 = a_saved_weapons["tertiary"];
    weapon = a_saved_weapons["tertiary"]["weapon"];
    var_347c97b7b60df1ea = 1;

    if(isweapon(weapon) && weapon::iswonderweapon(weapon) && var_34c9dcb053df0fd4 && isDefined(level.var_16044f6f91277648)) {
      var_347c97b7b60df1ea = [[level.var_16044f6f91277648]]();
    }

    if(isweapon(weapon) && !isnullweapon(weapon) && var_347c97b7b60df1ea) {
      is_in_alt_mode = var_f5014f8d49ac38["is_in_alt_mode"];
      altweapon = weapon getaltweapon();
      var_5d8cc93233d1451a = weapon;

      if(is_in_alt_mode && !isnullweapon(altweapon)) {
        var_5d8cc93233d1451a = altweapon;
      }

      player giveweapon(var_5d8cc93233d1451a, undefined, 0, -1, 1);
      player assignweaponmeleeslot(weapon);
      player.var_cc1262e66dbb1c79 = weapon;
      player setweaponammoclip(weapon, var_f5014f8d49ac38["clip_right"]);
      player setweaponammostock(weapon, var_f5014f8d49ac38["stock"]);

      if(!isnullweapon(altweapon)) {
        player setweaponammoclip(altweapon, var_f5014f8d49ac38["alt_clip"]);
        player setweaponammostock(altweapon, var_f5014f8d49ac38["alt_stock"]);
      }

      var_8214e49c845021b5 = weapon == var_20231d0ef435c90e;

      if(var_f5014f8d49ac38["pap_level"] > 0) {
        player pack_a_punch::function_3f3b9cdbb4843e45(weapon, var_f5014f8d49ac38["pap_level"], var_8214e49c845021b5);
      }

      player item_weapon::function_40e1cbd0e1f47d1a(weapon, var_f5014f8d49ac38["rarity"], var_8214e49c845021b5);

      if(var_f5014f8d49ac38["ammo_mod"]) {
        player ammo_mod::add_ammo_mod_to_weapon(weapon, var_f5014f8d49ac38["ammo_mod"], var_8214e49c845021b5);
      }
    }
  }

  if(!var_e0d49dac3fa9e1ae && isDefined(a_saved_weapons["equip_primary"]["weapon"])) {
    equipment = a_saved_weapons["equip_primary"]["weapon"];
    item = getscriptbundle(equipment.name);
    player equipment_mp::giveequipment(item.ref, "primary");
    player equipment_mp::setequipmentammo(item.ref, equipment.count);
  }

  if(!var_409ac28b4167c42d && isDefined(a_saved_weapons["equip_secondary"]["weapon"])) {
    equipment = a_saved_weapons["equip_secondary"]["weapon"];
    item = getscriptbundle(equipment.name);
    player equipment_mp::giveequipment(item.ref, "secondary");
    player equipment_mp::setequipmentammo(item.ref, equipment.count);
  }

  if(!var_413e5c73facaba4a) {
    if(isDefined(a_saved_weapons["super"]["ref"])) {
      player supers_mp::clearsuper();
      player perkpackage::perkpackage_giveimmediate(a_saved_weapons["super"]["ref"], undefined, undefined, undefined, 0);
      points = a_saved_weapons["super"]["points"];

      if(isDefined(points)) {
        player supers_mp::setsuperbasepoints(points);
      }

      if(isDefined(player.overclockcharge) && isDefined(player.perks["specialty_overcharge_field_upgrade"])) {
        extra_points = a_saved_weapons["super"]["extra_points"];

        if(extra_points > 0) {
          player supers_mp::givesuperpoints(extra_points, undefined, 1);
        }
      }
    } else {
      player supers_mp::clearsuper();
    }
  }

  if(!isDefined(var_20231d0ef435c90e)) {
    [var_20231d0ef435c90e] = self getweaponslistprimaries();
  }

  player switchtoweaponimmediate(var_20231d0ef435c90e);
  player.a_saved_weapons = undefined;
}

function teleport_player(v_origin, v_angles, str_id, var_41fbce870ab6901b = 0, var_64344c2915be3ecc = 1, var_542d3ab52291af53 = 0.5, var_7435ff9da24d9524 = 0.5) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  function_bc948fc39bbbb4bc(1, str_id);

  if(var_542d3ab52291af53 >= 0) {
    if(var_41fbce870ab6901b) {
      game_utility::fadetoblackforplayerkeepui(self, 1, var_542d3ab52291af53);
    } else {
      game_utility::fadetoblackforplayer(self, 1, var_542d3ab52291af53);
    }
  }

  wait var_64344c2915be3ecc;
  val::set("teleport_player_ignores", "ignore_afk", 1);

  if(!self.var_c6d48777fc700ed8) {
    self dontinterpolate();
    self setOrigin(v_origin);
    self setplayerangles(v_angles);
  }

  self notify(#"afk_tracking_resume");
  utility::delaythreadendon(level.framedurationseconds, "disconnect", &val::reset_all, "teleport_player_ignores");

  if(var_7435ff9da24d9524 >= 0) {
    if(var_41fbce870ab6901b) {
      level thread game_utility::fadetoblackforplayerkeepui(self, 0, var_7435ff9da24d9524);
    } else {
      level thread game_utility::fadetoblackforplayer(self, 0, var_7435ff9da24d9524);
    }

    utility::delaythreadendon(var_7435ff9da24d9524, "disconnect", &function_bc948fc39bbbb4bc, 0, str_id);
  } else {
    function_bc948fc39bbbb4bc(0, str_id);
  }

  callback::callback("player_on_teleport");
}

function function_bc948fc39bbbb4bc(var_94d1ab5da995e573, str_id, var_8bf4281d159987c4 = 1) {
  if(var_94d1ab5da995e573) {
    if(player::isinlaststand(self) || self.var_e39ecdb6e8092826 || self.dark_flare_active) {
      val::set(str_id, "fire", 0);
    } else {
      val::set(str_id, "weapon", 0);
    }

    val::set(str_id, "allow_movement", 0);
    val::set(str_id, "ignoreme", 1);
    val::set(str_id, "freezecontrols", 1);
    val::set(str_id, "killstreaks", 0);

    if(var_8bf4281d159987c4) {
      val::set(str_id, "health_regen", 0);
    }

    self.var_40ecaafdee9445f1 = 1;
    return;
  }

  self.var_40ecaafdee9445f1 = 0;
  val::reset_all(str_id);
}

function play_repair_animation() {
  self endon(#"hash_be0e54b9b2c97ce2");
  inventory_utility::givegunlessweapon();

  if(isPlayer(self)) {
    val::set("play_repair_animation", "allow_movement", 0);
    self.is_crafting = 1;
    thread utility::function_72b6372d2d8c997("jup_war_ges_wrench_02", 1);
  }
}

function function_3b267d5d8f911307() {
  self notify(#"hash_be0e54b9b2c97ce2");
  inventory_utility::takegunlessweapon();

  if(isPlayer(self)) {
    val::reset_all("play_repair_animation");
    self takeweapon("jup_war_ges_wrench_02");
    self.is_crafting = undefined;
  }
}

function function_9cf333522f114129(wait_time, fade_in_time, n_target_alpha, fade_out_time = 0.5, var_49c01b80bd6371ab) {
  self notify(#"hash_a71f322fc70ec58c");
  self endon(#"death_or_disconnect");
  self endon(#"hash_a71f322fc70ec58c");

  if(!isDefined(wait_time)) {
    wait_time = 1;
  }

  if(!isDefined(fade_in_time)) {
    fade_in_time = 0.18;
  }

  if(!isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 = newclienthudelem(self);
    self.var_893a22cc81088643.x = 0;
    self.var_893a22cc81088643.y = 0;
    var_ca7cc3cf41a40aa6 = self.pers["sharedGamerProfiles"]["invertedFlashEnabled"];

    if(var_ca7cc3cf41a40aa6) {
      self.var_893a22cc81088643 setshader("black", 640, 480);
    } else {
      self.var_893a22cc81088643 setshader("white", 640, 480);
    }

    self.var_893a22cc81088643.alignx = "left";
    self.var_893a22cc81088643.aligny = "top";
    self.var_893a22cc81088643.sort = 1;
    self.var_893a22cc81088643.horzalign = "fullscreen";
    self.var_893a22cc81088643.vertalign = "fullscreen";
    self.var_893a22cc81088643.alpha = 0;
    self.var_893a22cc81088643.foreground = 1;
    self.var_893a22cc81088643.archived = 0;
    self.var_893a22cc81088643.scramblerdisabled = 1;
  }

  if(var_49c01b80bd6371ab) {
    val::set("zm_util_white_screen", "show_hud", 0);
  }

  var_24c3037417857a23 = fade_in_time;

  if(!isDefined(n_target_alpha)) {
    n_target_alpha = 1;
  }

  self.var_893a22cc81088643 fadeovertime(var_24c3037417857a23);
  self.var_893a22cc81088643.alpha = n_target_alpha;
  wait wait_time;

  if(self && var_49c01b80bd6371ab) {
    val::reset("zm_util_white_screen", "show_hud");
  }

  if(!isDefined(self) || !isDefined(self.var_893a22cc81088643)) {
    return;
  }

  var_24c3037417857a23 = fade_out_time;
  self.var_893a22cc81088643 fadeovertime(var_24c3037417857a23);
  self.var_893a22cc81088643.alpha = 0;
  wait var_24c3037417857a23;

  if(isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 destroy();
  }
}

function function_6fca5749e8c5007a(var_c6969b9fb8f1cf23) {
  interact = var_c6969b9fb8f1cf23.interact;

  if(!isDefined(interact.var_5c5167560f751114)) {
    interact.var_5c5167560f751114 = var_c6969b9fb8f1cf23;
  }

  var_c6969b9fb8f1cf23.var_69e627af243988c = &function_4a3b25f8a29f99dd;
  interact.var_83ed92f76a8975ea = self[[var_c6969b9fb8f1cf23.var_aadb7535959da099]](var_c6969b9fb8f1cf23);

  if(!interact.var_83ed92f76a8975ea.var_71dcc241ec928818) {
    thread function_4a3b25f8a29f99dd(interact);
    return;
  }

  var_c5d8db5557c29078 = interact.var_83ed92f76a8975ea.var_269248f5af0b05f5 ?? 0;
  self setclientomnvar("ui_zm_doorbuy_can_afford_only_half_buy", var_c5d8db5557c29078);

  if(self.var_327d451e334f824d || interact.var_cb043f8d1b046284 || !function_963cf8e82e514f4e(interact) || interact function_95cbc76fde6cf35c()) {
    return;
  }

  use_ent = self getplayeruseentity(1);

  if(use_ent != interact) {
    thread function_4a3b25f8a29f99dd(interact);
    return;
  }

  if(isDefined(interact.interact_hint_callback)) {
    interact.var_cb043f8d1b046284 = 1;
    hintstring = level[[interact.interact_hint_callback]](interact, self);
    interact.var_cb043f8d1b046284 = undefined;

    if(!hintstring.interactable) {
      return;
    }
  }

  self.var_327d451e334f824d = 1;
  interact.var_d8e3b07237845727 = arraycombine([ &function_b27a193891ebe0b0], interact.var_d8e3b07237845727);
  self setclientomnvar("ui_zm_doorbuy_is_doorbuy", 1);
  thread function_90b78bdfc193403d(interact);
  thread function_60f13efd81d5db11(interact);
  thread function_648dbcda7860f66a(var_c6969b9fb8f1cf23);
  self notifyonplayercommand("try_alternate_interact_kbm", "+reload");
  self notifyonplayercommand("try_alternate_interact_gpad", "-usereload");
}

function private function_b27a193891ebe0b0(player) {
  thread function_9fd54532e7eb27e1();
}

function private function_9fd54532e7eb27e1() {
  delay = self.var_83ed92f76a8975ea.var_8c429812367b06d9 ?? 1;

  if(!isDefined(delay) || delay <= 0) {
    return;
  }

  self.var_16925bc91537f335 = 0;
  wait delay;
  self.var_16925bc91537f335 = undefined;
}

function private function_95cbc76fde6cf35c() {
  return isDefined(self.var_16925bc91537f335) && !self.var_16925bc91537f335;
}

function function_88e4b637acad25e8(var_c6969b9fb8f1cf23, var_80e49e533bb80aa0) {
  interact = var_c6969b9fb8f1cf23.interact;

  if(!isDefined(interact.var_5c5167560f751114)) {
    interact.var_5c5167560f751114 = var_c6969b9fb8f1cf23;
  }

  var_c6969b9fb8f1cf23.var_aadb7535959da099 = &function_3eff39726a95991d;

  if(isDefined(var_80e49e533bb80aa0)) {
    var_c6969b9fb8f1cf23.var_aadb7535959da099 = self[[var_80e49e533bb80aa0]](var_c6969b9fb8f1cf23);
  }

  function_6fca5749e8c5007a(var_c6969b9fb8f1cf23);
}

function private function_3eff39726a95991d(var_c6969b9fb8f1cf23) {
  interact = var_c6969b9fb8f1cf23.interact;
  var_83ed92f76a8975ea = spawnStruct();
  currency = var_c6969b9fb8f1cf23.script_currency ?? #"essence";
  var_83ed92f76a8975ea.var_71dcc241ec928818 = !var_c6969b9fb8f1cf23.var_6f1622c6d6cc8ac2 && currency::function_a1686337d9f29f1f(currency, int(var_c6969b9fb8f1cf23.script_cost / 2));

  if(!var_83ed92f76a8975ea.var_71dcc241ec928818) {
    return var_83ed92f76a8975ea;
  }

  var_83ed92f76a8975ea.var_269248f5af0b05f5 = !currency::function_a1686337d9f29f1f(currency, int(var_c6969b9fb8f1cf23.script_cost));

  if(!isDefined(var_83ed92f76a8975ea.var_b5410045d7e4b8c4)) {
    var_83ed92f76a8975ea.var_b5410045d7e4b8c4 = &function_740216cda394ee77;
  }

  return var_83ed92f76a8975ea;
}

function private function_4a3b25f8a29f99dd(interact) {
  self notify(#"hash_5685d0accbf8c84e");
  self endon(#"hash_5685d0accbf8c84e");

  if(!isalive(self)) {
    return;
  }

  self.var_327d451e334f824d = 0;

  if(isDefined(interact) && isarray(interact.var_d8e3b07237845727)) {
    arrayremove(interact.var_d8e3b07237845727, &function_b27a193891ebe0b0);
  }

  self setclientomnvar("ui_zm_doorbuy_can_afford_only_half_buy", 0);
  self setclientomnvar("ui_zm_doorbuy_is_doorbuy", 0);

  if(!isbot(self)) {
    self notifyonplayercommandremove("try_alternate_interact_kbm", "+reload");
    self notifyonplayercommandremove("try_alternate_interact_gpad", "-usereload");
  }

  self notify(#"hash_ff8ba9941b273618");
  self notify(#"hash_fcd971810dc9c4c");
  self notify(#"hash_38f0c4ecfe32d7df");
}

function private function_963cf8e82e514f4e(var_245f2ddc341c37f2) {
  if(isDefined(var_245f2ddc341c37f2) && isDefined(var_245f2ddc341c37f2.classname) && issubstr(var_245f2ddc341c37f2.classname, "trigger_use_touch")) {
    if(self istouching(var_245f2ddc341c37f2)) {
      return 1;
    } else {
      thread function_4a3b25f8a29f99dd(var_245f2ddc341c37f2);
      return 0;
    }

    return;
  }

  if(isDefined(var_245f2ddc341c37f2) && distancesquared(self.origin, var_245f2ddc341c37f2.origin) <= squared(var_245f2ddc341c37f2.var_cfb168905b4e59ca + 16)) {
    return 1;
  }

  thread function_4a3b25f8a29f99dd(var_245f2ddc341c37f2);
  return 0;
}

function private function_90b78bdfc193403d(interact) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_ff8ba9941b273618");

  while(isDefined(interact)) {
    wait 0.1;
  }

  thread function_4a3b25f8a29f99dd();
}

function private function_60f13efd81d5db11(interact) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_fcd971810dc9c4c");

  while(function_963cf8e82e514f4e(interact)) {
    wait 0.1;
  }
}

function private function_648dbcda7860f66a(var_c6969b9fb8f1cf23) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_38f0c4ecfe32d7df");
  interact = var_c6969b9fb8f1cf23.interact;

  while(true) {
    notifies = ["try_alternate_interact_kbm", "try_alternate_interact_gpad"];
    event = utility::waittill_any_in_array_return(notifies);
    var_d6856a1d46421edc = 0;

    if(event == "try_alternate_interact_kbm" && !self usinggamepad()) {
      var_d6856a1d46421edc = 1;
    }

    if(event == "try_alternate_interact_gpad" && self usinggamepad()) {
      var_d6856a1d46421edc = 1;
    }

    if(isDefined(interact) && isDefined(interact.var_83ed92f76a8975ea.var_b5410045d7e4b8c4) && var_d6856a1d46421edc && !interact function_95cbc76fde6cf35c()) {
      interact thread[[interact.var_83ed92f76a8975ea.var_b5410045d7e4b8c4]](self, var_d6856a1d46421edc);
    }

    wait 0.2;
  }
}

function private function_740216cda394ee77(player, var_4f0e7120eb49ca49) {
  var_c6969b9fb8f1cf23 = self.var_5c5167560f751114;
  var_c6969b9fb8f1cf23.var_8a2163db64e3827d = var_c6969b9fb8f1cf23.script_cost;
  var_301378ec7119abe0 = int(var_c6969b9fb8f1cf23.script_cost / 2);
  str_currency = var_c6969b9fb8f1cf23.script_currency ?? #"essence";

  if(!player currency::function_a1686337d9f29f1f(str_currency, var_301378ec7119abe0) || var_c6969b9fb8f1cf23.var_6f1622c6d6cc8ac2) {
    player playsoundtoplayer("ui_zm_core_door_purchase_deny", player);
    return;
  }

  var_87a61a281906b856 = player currency::get_currency_amount(str_currency);

  if(var_87a61a281906b856 > 0) {
    var_c6969b9fb8f1cf23.script_cost -= var_301378ec7119abe0;
    var_c6969b9fb8f1cf23.var_6f1622c6d6cc8ac2 = 1;
    var_c6969b9fb8f1cf23.var_82715ba80990f81e = player;
    player currency::function_b5fe1e05c892a7f3(str_currency, var_301378ec7119abe0);
    player playsoundtoplayer("ui_zm_core_door_purchase_partial", player);
    var_779c2c832b8369c1 = var_c6969b9fb8f1cf23.f_notify;

    if(isfunction(var_779c2c832b8369c1)) {
      var_c6969b9fb8f1cf23 thread[[var_779c2c832b8369c1]](player, 1);
    }

    params = spawnStruct();
    params.cost = var_301378ec7119abe0;
    params.currency = str_currency;
    params.var_1861bb0ab1c8aef6 = var_c6969b9fb8f1cf23.origin;
    player callback::callback("interact_contributed", params);
    player thread function_4a3b25f8a29f99dd(self);
    return;
  }
}

function function_5bbd540197e3fd(var_8c26f9b5c791d427 = 100, var_e3d09e0a75f7ca46 = 0.1, var_e3f3b00a761e3994 = 0.5, var_61a78a04a35b1514 = 1, var_110cc40fad107c09 = 0) {
  self endon(#"death");
  self.nuked = 1;
  self.no_powerups = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.full_gib = 1;
  self.var_65522105f3bdca37 = 1;

  if(var_8c26f9b5c791d427) {
    thread zombie_stun::stun_ai(var_8c26f9b5c791d427);
  }

  if(!isDefined(level._effect["zombie_impact"])) {
    level._effect["zombie_impact"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact");
  }

  if(!isDefined(level._effect["zombie_impact_blood"])) {
    level._effect["zombie_impact_blood"] = loadfxasset("vfx_t10_levels_zm_quartz_machine_amp_impact_blood");
  }

  var_d8c7a0fac844e6b = utility::getfx("zombie_impact");
  var_b0a812f37b404b6e = utility::getfx("zombie_impact_blood");

  if(var_61a78a04a35b1514) {
    if(isalive(self) && self tagexists("j_spine4")) {
      self.var_6cd99d11f4ac6027 = playFXOnTag(var_d8c7a0fac844e6b, self, "j_spine4");
    }

    wait randomfloatrange(var_e3d09e0a75f7ca46, var_e3f3b00a761e3994);
  }

  if(isalive(self) && self tagexists("j_spine4")) {
    self.var_6cd99d11f4ac6027 = stopFXOnTag(var_d8c7a0fac844e6b, self, "j_spine4");
    self.var_8b88f4ee09048bdd = playFXOnTag(var_b0a812f37b404b6e, self, "j_spine4");
  }

  wait randomfloatrange(0.1, 0.25);

  if(isalive(self)) {
    if(var_110cc40fad107c09 && !self.ignore_enemy_count) {
      zm_cleanup_manager::function_dd62e2042418b7e5();
    }

    if(self.magic_bullet_shield || val::get("damageshield")) {
      ai::stop_magic_bullet_shield();
    }

    self kill();
  }
}

function function_1d82e63812f9640a(var_e397b30e7ef49596, n_radius, var_f55170cfcc61bc4f = 1, var_5838405cfc936093 = "damage_heavy", var_907e91687498d736 = 0.5, var_32b5f0bc77155033, var_ba94bb1f499445dc = "damage_light", var_c4076bd4c6f8f8c1 = 0.2) {
  level endon(#"game_ended");
  assert(isvector(var_e397b30e7ef49596) || isent(var_e397b30e7ef49596), "<dev string:x226>");

  if(isent(var_e397b30e7ef49596)) {
    var_dac75f4116c98678 = var_e397b30e7ef49596.origin;
    var_e397b30e7ef49596 endon(#"end_rumble");
  } else {
    var_dac75f4116c98678 = var_e397b30e7ef49596;
  }

  a_players = getplayersinradius(var_dac75f4116c98678, n_radius);

  foreach(player in a_players) {
    player playRumbleOnEntity(var_5838405cfc936093);
    player earthquakeforplayer(var_907e91687498d736, var_f55170cfcc61bc4f, var_dac75f4116c98678, n_radius);
  }

  if(isDefined(var_32b5f0bc77155033)) {
    a_players = getplayersinradius(var_dac75f4116c98678, var_32b5f0bc77155033);

    foreach(player in a_players) {
      if(distance2dsquared(player.origin, var_dac75f4116c98678) > squared(n_radius)) {
        player playRumbleOnEntity(var_ba94bb1f499445dc);
        player earthquakeforplayer(var_c4076bd4c6f8f8c1, var_f55170cfcc61bc4f, var_dac75f4116c98678, var_32b5f0bc77155033);
      }
    }
  }

  wait var_f55170cfcc61bc4f;
}

function function_9b91e8ba219b49ba() {
  var_62638af37653ded7 = utility::getStructArray("teddtask", "script_noteworthy");

  foreach(destination in var_62638af37653ded7) {
    function_f78ef2b017ee16c2(destination);
  }

  var_62638af37653ded7 = utility::getStructArray("teddtask_killzone", "script_noteworthy");

  foreach(destination in var_62638af37653ded7) {
    function_f78ef2b017ee16c2(destination);
  }

  var_62638af37653ded7 = utility::getStructArray("teddtask_holdzone", "script_noteworthy");

  foreach(destination in var_62638af37653ded7) {
    function_f78ef2b017ee16c2(destination);
  }

  var_62638af37653ded7 = utility::getStructArray("teddtask_holdzone_and_killzone", "script_noteworthy");

  foreach(destination in var_62638af37653ded7) {
    function_f78ef2b017ee16c2(destination);
  }
}

function function_f78ef2b017ee16c2(instance) {
  var_90db3ca596abe899 = function_3627db2cb6b33dfe(instance.script_location);

  foreach(col in var_90db3ca596abe899) {
    col notsolid();
    col connectpaths();
  }
}

function function_3627db2cb6b33dfe(var_be0b569819ed320) {
  var_90db3ca596abe899 = [];
  var_5d90897eaecbeed3 = getEntArray("task_col", #targetname);

  if(isDefined(var_5d90897eaecbeed3)) {
    foreach(task_col in var_5d90897eaecbeed3) {
      if(task_col.script_location == var_be0b569819ed320) {
        var_90db3ca596abe899[var_90db3ca596abe899.size] = task_col;
      }
    }
  }

  return var_90db3ca596abe899;
}

function function_4c161e50ce2233e6(var_c0f0e681f6ab932d, weight) {
  var_48b8c5671f32f36a = createnavbadplacebyent(self, weight);
  utility::waittill_any_in_array(var_c0f0e681f6ab932d);
  destroynavobstacle(var_48b8c5671f32f36a);
}

function function_87c7047a00d0f447() {
  if(utility::ent_flag("napalm_burned")) {
    return true;
  }

  if(utility::ent_flag("cryofreeze_active")) {
    return true;
  }

  if(utility::ent_flag("deadwire_stun_kill") || utility::ent_flag("deadwire_stunned")) {
    return true;
  }

  if(self.var_ac25c83cc83c04c5) {
    return true;
  }

  if(self.var_232e2d8941b0fabf) {
    return true;
  }

  if(self.var_bd22ba6c600a23a3) {
    return true;
  }

  if(utility::ent_flag("fw_damage")) {
    return true;
  }

  if(utility::ent_flag("lightray_damage")) {
    return true;
  }

  return false;
}

function function_86ededfa5f558206() {
  if(self.var_6b1845284e358d3e) {
    return 1;
  }

  if(self.var_c13640c265c43c23) {
    return 1;
  }
}

function function_ed775d79fcf2a27(sweapon) {
  if(sweapon.var_1616e6fbba9a722d == % "energy_mine") {
    return true;
  }

  if(sweapon.var_1616e6fbba9a722d == % "toxic_growth") {
    return true;
  }

  if(sweapon.var_1616e6fbba9a722d == % "mary_paris") {
    return true;
  }

  if(sweapon.var_1616e6fbba9a722d == % "dark_flare") {
    return true;
  }

  if(sweapon.var_1616e6fbba9a722d == % "frost_blast") {
    return true;
  }

  if(sweapon.var_1616e6fbba9a722d == % "tesla_storm") {
    return true;
  }

  return false;
}

function function_3954de7ad69d2e6d(params) {
  assert(isai(self));
  assert(isalive(self));

  if(!isDefined(params)) {
    params = spawnStruct();
  }

  self setscriptablepartstate("base", params.var_245ab3f42c3e1f06 ?? "base_purple_eyes", 0);
  val::set("zm_quest", "ignore_cleanup", params.b_ignore_cleanup ?? 1);
  self.var_772c1d46c61305f8 = params.var_772c1d46c61305f8 ?? 1;
  self.var_15598d8e493afe88 = params.var_15598d8e493afe88 ?? 1;
  self.var_825b17c932865df = params.var_825b17c932865df ?? 1;
  self.ignore_enemy_count = params.ignore_enemy_count ?? 1;
  self.var_50c96a5c56dab386 = params.var_50c96a5c56dab386;
  self.no_powerups = params.no_powerups ?? 1;

  if(!self.var_50c96a5c56dab386) {
    self.var_a13bed1ac47e1b2c = params.var_a13bed1ac47e1b2c ?? 1;
  }

  if(!isDefined(params.var_11b929f53440cb1)) {
    params.var_11b929f53440cb1 = get_round_number();
  }

  zombie_utils::function_b9f07a39b299f9d6(params.var_11b929f53440cb1);

  if(!isDefined(params.var_7e8f334b4563c8d3)) {
    params.var_7e8f334b4563c8d3 = zm_round_spawning::function_6211dbc10409aa10(params.var_11b929f53440cb1);
  }

  zombie_utils::function_a8ce00e0448cb6f0(params.var_7e8f334b4563c8d3, "zm_quest", 6);

  if(!params.kiastring) {
    if(self.aicategory == "elite") {
      self.kiastring = #"zombie_kia_mission_kill_elite";
    } else if(self.aicategory == "special") {
      self.kiastring = #"zombie_kia_mission_kill_special";
    } else {
      self.kiastring = #"zombie_kia_mission_kill";
    }

    return;
  }

  self.kiastring = params.kiastring;
}

function function_549e7bc8f78816f2(var_566be53f7c461bc8, var_96b98a5c6cd91b06 = getarraykeys(level.contentmanager.var_88c662fa91328513)) {
  foreach(var_7b2ed0ff567880d9 in var_96b98a5c6cd91b06) {
    content_manager::function_150b588eee953686(var_7b2ed0ff567880d9, &function_6b031707d6ac6bc7, {
      #var_566be53f7c461bc8: var_566be53f7c461bc8
    });
  }
}

function function_81ecff068420355d(var_566be53f7c461bc8, var_96b98a5c6cd91b06 = getarraykeys(level.contentmanager.var_88c662fa91328513)) {
  foreach(var_7b2ed0ff567880d9 in var_96b98a5c6cd91b06) {
    content_manager::function_d87b461e00238279(var_7b2ed0ff567880d9, &function_6b031707d6ac6bc7, {
      #var_566be53f7c461bc8: var_566be53f7c461bc8
    });
  }
}

function private function_6b031707d6ac6bc7(sparams) {
  var_87886397e909c08b = sparams.var_566be53f7c461bc8;

  if(!isDefined(self.zone_name)) {
    var_2b9a979296fbd1bb = zone_manager::function_90e5c3e2272b0130(self.origin);
    zone_name = var_2b9a979296fbd1bb.zone_name;

    if(!isDefined(zone_name)) {
      tacpoint = ai::function_20e2b5e7fcba9f36(self.origin, 256, 0, 128);
      zone_name = tacpoint.var_6f9c4e415e80942f;
    }

    self.zone_name = zone_name;
  }

  var_ed0268456daaf2df = function_fbb7d4c98261e273(self.zone_name);

  if(arraycontains(var_87886397e909c08b, var_ed0268456daaf2df)) {
    return true;
  }

  return false;
}

function function_fbb7d4c98261e273(zone_name, var_1cb5ff2f8f06b8bf = 3) {
  var_93d84a67723d6fe6 = strtok(zone_name, "_");

  if(var_93d84a67723d6fe6.size > var_1cb5ff2f8f06b8bf) {
    var_ed0268456daaf2df = "";

    for(i = 0; i < var_1cb5ff2f8f06b8bf; i++) {
      var_ed0268456daaf2df += var_93d84a67723d6fe6[i];

      if(i < var_1cb5ff2f8f06b8bf - 1) {
        var_ed0268456daaf2df += "_";
      }
    }

    return var_ed0268456daaf2df;
  }

  return zone_name;
}

function function_81b8d5704842d1ea(duration) {
  self endon(#"death_or_disconnect");

  if(!isPlayer(self) || self.inlaststand) {
    return;
  }

  gestureref = "vm_ges_shockstick_react";
  curweapon = self getcurrentweapon();

  if(weapon::isfistweapon(curweapon)) {
    gestureref = "vm_ges_shockstick_react_fists";
  }

  while(!self isgestureplaying(gestureref)) {
    self forceplaygestureviewmodel(gestureref);
    waitframe();
  }

  shock_stick::function_904e61c3aefb61c2(1);
  self setscriptablepartstate("shockStickVfx", "vfx_start", 0);
  shock_stick::function_ef03efbecb279b8a(1);
  self setmovespeedscale(0.8);
  self setempjammed(1);
  wait duration;
  shock_stick::function_904e61c3aefb61c2(0);
  self stopgestureviewmodel(gestureref);
  self setscriptablepartstate("shockStickVfx", "off", 0);
  shock_stick::function_ef03efbecb279b8a(0);
  self setmovespeedscale(1);
  self setempjammed(0);
}

function function_814e28ebc00f977d(str_name) {
  if(!isDefined(self.var_261d73e8d56c6f87)) {
    self.var_261d73e8d56c6f87 = [];
  }

  var_d7cea369c5fc90c3 = 0;

  if(!self hasweapon(level.defaultfist)) {
    inventory_utility::_giveweapon(level.defaultfist);
    var_d7cea369c5fc90c3 = 1;
  }

  self.var_261d73e8d56c6f87[str_name] = {
    #var_7a8e113802fe302e: var_d7cea369c5fc90c3, #var_44c5c317e629ce2e: self getcurrentweapon()
  };

  if(self getcurrentweapon() != level.defaultfist) {
    self switchtoweapon(level.defaultfist);
  }
}

function function_426e6f86e4a9fbac(str_name) {
  if(!isDefined(self.var_261d73e8d56c6f87[str_name])) {
    return;
  }

  data = self.var_261d73e8d56c6f87[str_name];

  if(data.var_7a8e113802fe302e) {
    inventory_utility::_takeweapon(level.defaultfist);
  }

  if(isDefined(data.var_44c5c317e629ce2e) && self hasweapon(data.var_44c5c317e629ce2e)) {
    if(data.var_44c5c317e629ce2e != level.defaultfist) {
      self switchtoweapon(data.var_44c5c317e629ce2e);
    }
  } else if(val::get("weapon")) {
    inventory_utility::forcevalidweapon();
  }

  self.var_261d73e8d56c6f87[str_name] = undefined;
}

function function_2bfd8f5c93636b35(var_f59112f841c0e3b3 = "last_stand_revived", reviver = self, var_72b1f7539a5f7032) {
  self.var_287f29fa987acd1c = var_72b1f7539a5f7032;

  if(!isalive(self) || self.sessionstate == "spectator") {
    self.var_14955bc056bab547 = 1;
    thread playerlogic::spawnclient();
    utility::waittill_any_timeout(3, "spawned_player");
    return;
  }

  if(player::isinlaststand(self)) {
    laststand::exit(var_f59112f841c0e3b3, reviver);
  }
}