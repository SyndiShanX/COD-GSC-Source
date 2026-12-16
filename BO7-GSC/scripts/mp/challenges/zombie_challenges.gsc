/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\challenges\zombie_challenges.gsc
*******************************************************/

#using script_16ea1b94f0f381b3;
#using script_1ade2fa7cae9593d;
#using scripts\mp\currency.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_734dce84c468439b;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\challenges\zombie_shared_challenges.gsc;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\loot\common_item;

#namespace namespace_b645faa035c740a7;

function private autoexec __init__system__() {
  system::register(#"zombie_challenges", undefined, &function_b9593d5a885e8266, undefined);
}

function function_b9593d5a885e8266() {
  level thread function_6842218e19dd6a25();
  level utility::flag_init("zm_challenges_initialized");
}

function function_6842218e19dd6a25() {
  level endon(#"game_ended");
  wait 1;

  if(!challenges::challengesenabled()) {
    return;
  }

  level.var_78b06bc85775ee0 = [];
  level.var_73d6fa41113ea1a8 = [];
  level.var_495da479d5fbbec7 = 1;
  callback::add("magicbox_purchase", &function_bdcc5e9dfecd8a55);
  callback::add(#"hash_1044cd83bc65db2a", &function_9e54e5130f31aa82);
  callback::add("wallbuy_purchase", &function_b17e1618d76e2537);
  callback::add(#"on_ai_killed", &function_4dbc0f4c240c401e);
  callback::add(#"player_item_pickup", &function_27fb966df3001e3);
  callback::add("loot_crystal_destroyed", &loot_crystal_destroyed);
  callback::add("on_pap_machine_purchase", &function_9fb4d64326eadfda);
  callback::add("zm_packed_weapon", &function_9f675ac37fb9cc33);
  callback::add("ammomod_proc", &function_7c5758499baefdf5);
  callback::add("special_ammomod_proc", &function_7c5758499baefdf5);
  callback::add("zm_exfil_success", &function_d138191ce239a10b);
  callback::add("on_soldier_ai_damaged", &function_b5178a27f638123b);
  callback::add("on_zombie_ai_damaged", &function_b5178a27f638123b);
  callback::add("zm_perk_purchased", &function_c539cf5c6db3329b);
  callback::add("on_powerup_pickup", &function_239aa0ccfc3b16c0);
  callback::add("on_round_start", &function_c044e69f57984f00);
  callback::add("on_round_end", &function_807b1cffbacdf0a1);
  callback::add(#"player_used_item", &function_4926a00c84ab47ba);
  callback::add("on_rapid_kill_end", &function_f679c2f26700e62e);
  callback::add("zm_perk_obtained", &function_e15a297978fd0e62);
  callback::add("doorbuy_bought", &function_2d91ac6a98189679);
  callback::add("wallbuy_armor_purchased", &function_d2f4b465ee4f4d0f);
  callback::add("doorbuy_contributed", &function_2d91ac6a98189679);
  callback::add("arsenal_craft_weapon_tier", &function_79b4c95960d83f1);
  callback::add("arsenal_craft_ammo_mod", &function_79b4c95960d83f1);
  callback::add("on_crafting_item_success", &function_63cb1b56d737b4ce);
  callback::add(#"zm_mq_quest_complete", &function_4fc593c58798bebd);
  callback::add("zm_sq_quest_complete", &function_4fc593c58798bebd);
  callback::add("zm_super_ee_quest_complete", &function_4fc593c58798bebd);
  callback::add("zm_ee_quest_complete", &function_4fc593c58798bebd);
  callback::add("sam_trial_end", &function_9e1ba07ffb3d264d);
  callback::add("tedd_task_end", &function_9e1ba07ffb3d264d);
  callback::add(#"hash_476fcd5501956e2c", &function_41194474b3eaeaf3);
  callback::add("on_essence_gained", &on_essence_gained);
  callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  callback::add(#"on_used_super", &function_4ffb717a2eb9fec0);
  callback::add(#"on_super_use_finished", &function_5f428c4c3ec7ef15);
  callback::add("zm_ee_discovered", &function_16cada0ca12d7ba1);
  callback::add("killstreak_end", &function_a67f6dad6a2f07bc);
  callback::add("killstreak_equipped", &function_317950ebee39b5fa);
  callback::add("ammo_mod_equipped", &function_a6efb885d18c6597);
  callback::add(#"player_damaged", &on_player_damaged);
  callback::add(#"player_laststand", &function_3a1defe7d6d76819);
  callback::add(#"player_connect", &on_player_connect);
  callback::add("on_player_augment_given", &on_player_augment_given);
  callback::add("on_gobblegum_activated", &on_gobblegum_activated);
  callback::add("blackhole_bomb_end", &function_f58ffb28c637144d);
  callback::add(#"hash_a6fef0a8a142afb1", &function_56b999378fe58366);
  callback::add("powerup_insta_kill_end", &function_3f09835c08b09733);
  callback::add("on_gobblegum_consumed", &on_gobblegum_consumed);
  callback::add(#"hash_7ffe271d1b78be18", &function_3306064ab1dbaa74);
  callback::add(#"hash_ba09e0678d865ab6", &function_4d1a7ca08f8d6c4f);
  callback::add(#"hash_24c992da2403a55e", &function_c1e782d2b1efc015);
  callback::add(#"hash_ab8dca76e6e4b303", &function_c1e782d2b1efc015);
  callback::add(#"hash_342f380b82a1456a", &function_af7d3364b83e2d2d);
  callback::add(#"hash_f994b5010602c07d", &function_4d5ce745868a7fd6);
  callback::add("on_rapid_kill_counted", &function_c67ef634ef9b96d3);
  callback::add(#"hash_eee96f780807d870", &function_704e55c96eef0c91);
  callback::add(#"medal_earned", &function_b014cc2869194602);
  callback::add("on_weapon_rarity_set_complete", &function_44c1b7c7fc44c6ad);
  callback::add("ammo_cache_used", &function_f53d30e3d2841fc9);
  callback::add("zone_changed", &function_ae049c12c2d76943);
  callback::add(#"hash_c732ce615c8866c9", &function_c2d2c5e8d279228);
  callback::add(#"hash_61f86c098a175fd0", &function_c2d2c5e8d279228);
  callback::add(#"hash_bc5df80f274f1e34", &function_d0d158594d322667);
  callback::add("zombie_score_event", &function_a27755e71d40c47d);
  callback::add("usurped_power_deploying", &function_797103ecc3c2e68);
  callback::add(#"hash_e2e09c56a5c74f2f", &function_63497fd598c9c232);
  zombie_utils::function_dfae6a5bd222c586(&function_a9403b28b7a4ae8e);
  utility::registersharedfunc(#"zombie_challenges", #"hash_25e2d68792d7b86a", &function_5c7437ecf44bc3);
  utility::registersharedfunc(#"zombie_challenges", #"hash_134d493924be6c4", &function_71dd86fcdbbdd5ef);
  utility::registersharedfunc(#"zombie_challenges", #"hash_15800b43a7bb4ab8", &function_37e122b643059d9);
  utility::registersharedfunc(#"zombie_challenges", #"hash_9d1f38c29e4aa24a", &function_418c0f0bce7d095b);
  utility::registersharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", &function_a482047f6afd7f23);
  utility::registersharedfunc(#"zombie_challenges", #"hash_1ecbe1cb707c4156", &function_19ce2b86e77773b7);
  utility::registersharedfunc(#"zombie_challenges", #"hash_87e01be9659e3568", &function_39299860f4a62121);
  level utility::flag_set("zm_challenges_initialized");
}

function function_f53d30e3d2841fc9(params) {
  if(!isPlayer(self)) {
    return;
  }

  self.var_f3bec54b0f7c7f42 = 1;
}

function function_ae049c12c2d76943(params) {
  eventname = #"zm_area_unlock";
  eventid = ae_utility::function_8645a430dc4bffb9(eventname);

  if(!isDefined(eventid)) {
    return;
  }

  if(!isDefined(self.var_a98d4900b8f0860c)) {
    self.var_a98d4900b8f0860c = [];
  }

  zone_name = zone_manager::function_2bcd755aabfd3cad(params.zone_struct);

  if(isDefined(zone_name)) {
    self.var_a98d4900b8f0860c = arraycombineunique(self.var_a98d4900b8f0860c, [getxhash(zone_name)]);
  }

  var_dd833ed58798d2db = 0;
  var_f60de91cdab0c34b = 0;
  var_ea3fb1284f044ce5 = function_de3647be2b1f89d8();
  var_dd833ed58798d2db = function_fa9ed9671f89990f(var_dd833ed58798d2db, var_ea3fb1284f044ce5, self);

  if(var_dd833ed58798d2db == 0 && var_f60de91cdab0c34b == 0) {
    return;
  }

  eventparams = [];
  challenges::function_f4c306eea6673ab0(eventname, eventparams);
  eventparams[ae_utility::function_70b8bc68f3d8031e(eventname, #"zm_all_areas_unlocked")] = var_dd833ed58798d2db;
  eventparams[ae_utility::function_70b8bc68f3d8031e(eventname, #"zm_areas_unlocked")] = var_f60de91cdab0c34b;

  if(isPlayer(self)) {
    self function_2e45314624fdfdb8(eventid, eventparams);
  }
}

function function_de3647be2b1f89d8() {
  var_ea3fb1284f044ce5 = [];
  var_ea3fb1284f044ce5[#"hash_153aed48eb5628da"] = ae_utility::function_2d1565a236387b2(#"zm_all_areas_unlocked", #"hash_153aed48eb5628da");
  return var_ea3fb1284f044ce5;
}

function function_fa9ed9671f89990f(var_dd833ed58798d2db, var_ea3fb1284f044ce5, player) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(!player.var_207668ae3120d53) {
    var_e7dcc3c3cfc7ce46 = function_bee58f50413c897f();

    if(!isDefined(var_e7dcc3c3cfc7ce46)) {
      return var_dd833ed58798d2db;
    }

    var_db000c35d50cd79a = 0;

    foreach(zones in var_e7dcc3c3cfc7ce46) {
      foreach(var_36c136ac3432d77 in player.var_a98d4900b8f0860c) {
        if(arraycontains(zones, var_36c136ac3432d77)) {
          var_db000c35d50cd79a++;
          break;
        }

        waitframe();
      }

      waitframe();
    }

    iprintlnbold(var_db000c35d50cd79a + "<dev string:x24>" + var_e7dcc3c3cfc7ce46.size + "<dev string:x29>");

    if(var_db000c35d50cd79a == var_e7dcc3c3cfc7ce46.size) {
      player.var_207668ae3120d53 = 1;
      var_dd833ed58798d2db = challenges::function_a23641f33e985edb(var_dd833ed58798d2db, var_ea3fb1284f044ce5[#"hash_153aed48eb5628da"]);
    }
  }

  return var_dd833ed58798d2db;
}

function function_bee58f50413c897f() {
  switch (getxhash(level.mapname)) {
    case #"zm_sat_firefly":
      return [[#"hash_c42927b5c2efca90"], [#"zone_lakefront_path_south", #"hash_a0f23b23bbe66dac"], [#"zone_farm_close_to_tower", #"hash_de305231a3e035bf", #"hash_ffa95bcd59c3273e"], [#"hash_f31edbe5031c73c4", #"zone_sunken_south"], [#"zone_launchpad_close_to_sunken", #"zone_launchpad_close_to_exit115"], [#"hash_9a9e1894f61e09a3", #"hash_d0bf63b229067899"]];
    default:
      return;
  }
}

function function_b014cc2869194602(params) {
  var_1b87b14ec25ab214 = params.ref;
  eventname = #"zm_get_medals";
  aeeventid = ae_utility::function_8645a430dc4bffb9(eventname);

  if(!isDefined(aeeventid)) {
    return;
  }

  var_255a933363706cec = function_5355ce24d6ae2018();
  var_7ce941ef357bf57f = 0;
  var_161b08ee57f44811 = level.var_61098ea01390d8f4[var_1b87b14ec25ab214];

  if(isDefined(var_161b08ee57f44811)) {
    scriptbundle = getscriptbundle(var_161b08ee57f44811);

    if(isDefined(scriptbundle)) {
      if(scriptbundle.var_ef87850cf8aae8a2.var_ed6c1633d62a12c3) {
        var_7ce941ef357bf57f = challenges::function_a23641f33e985edb(var_7ce941ef357bf57f, var_255a933363706cec[#"hash_5627429a74a37b7"]);
      }
    }
  }

  foreach(var_5e210b800f15d219, data in var_255a933363706cec) {
    if(var_5e210b800f15d219 == var_1b87b14ec25ab214) {
      var_7ce941ef357bf57f = challenges::function_a23641f33e985edb(var_7ce941ef357bf57f, var_255a933363706cec[var_5e210b800f15d219]);
    }
  }

  if(var_7ce941ef357bf57f == 0) {
    return;
  }

  eventparams = [];
  challenges::function_f4c306eea6673ab0(eventname, eventparams);
  var_1f2c0e75481f12a4 = function_5c7437ecf44bc3();
  eventparams[ae_utility::function_70b8bc68f3d8031e(eventname, #"zm_medal_bitfield")] = var_7ce941ef357bf57f;
  eventparams[ae_utility::function_70b8bc68f3d8031e(eventname, #"zm_map_name")] = var_1f2c0e75481f12a4;
  self function_2e45314624fdfdb8(aeeventid, eventparams);
}

function function_4dbc0f4c240c401e(sparams) {
  if(!isagent(self)) {
    return;
  }

  victimstruct = namespace_b433f9a6ab521c93::function_e7dd3022963df094(sparams.eattacker, sparams.einflictor, sparams.sweapon, sparams.smeansofdeath);
  var_2c80d6c4e950c1f0 = sparams.einflictor.glgrenadeparent;

  if(!isDefined(level.zombieChallengesOnAiKilled_throttle)) {
    level.zombieChallengesOnAiKilled_throttle = throttle::throttle_initialize("zombieChallengesOnAiKilled_throttle", 1);
  }

  level throttle::throttle_wait_in_queue(level.zombieChallengesOnAiKilled_throttle, victimstruct);
  var_402b24cf11902d1 = 0;
  var_eaf102363a015939 = 0;
  var_28a4e946f259e5d9 = 0;
  var_c0f0d3ca6839224e = 0;
  var_694e9e1151e96c0b = 0;
  player = sparams.eattacker;
  var_8cfaaaee70c4b907 = 0;
  var_1ba6aac9d041823c = 0;
  squadsize = 0;
  var_ce2a0630fe0b3dad = 0;
  var_3eb75dd4eb6b534b = 0;
  var_e11397be4609d91f = 0;
  sweapon = sparams.sweapon;

  if(isPlayer(player) && isweapon(var_2c80d6c4e950c1f0)) {
    sweapon = var_2c80d6c4e950c1f0;
  }

  if(isDefined(victimstruct.var_56d69f6ef35661b0)) {
    var_cea50c249de646c = int(abs(victimstruct.var_56d69f6ef35661b0 - victimstruct.var_e26538d32bf084ea));
  }

  var_36006ff03baee124 = sparams.einflictor.targetname == "trap_attacker" && isDefined(sparams.einflictor.var_7aec9808165fa725);

  if(isPlayer(player) && !var_36006ff03baee124) {
    if(victimstruct.unittype == "soldier") {} else {
      var_c0f0d3ca6839224e = namespace_b433f9a6ab521c93::function_f603dd218dbf4618(victimstruct, var_c0f0d3ca6839224e);
    }

    var_ee41a752b96bd7fc = player.perks_active;

    foreach(perk in var_ee41a752b96bd7fc) {
      var_159fac47584985ef = level function_92b358bedf399fa();
      perk_name = getxhash(perk);

      if(isDefined(var_159fac47584985ef[perk_name])) {
        var_694e9e1151e96c0b = challenges::function_a23641f33e985edb(var_694e9e1151e96c0b, var_159fac47584985ef[perk_name]);
        continue;
      }

      println("<dev string:x39>" + getxhashsourcename(perk_name) + "<dev string:x58>");
    }

    var_28a4e946f259e5d9 = player function_ded30f1b66bab244(victimstruct);
    var_8cfaaaee70c4b907 = player namespace_b433f9a6ab521c93::function_216bb7c532af802f(victimstruct, sparams.smeansofdeath, sweapon);
    sweapon = player namespace_b433f9a6ab521c93::function_e755757ca2b10ec9(sweapon, victimstruct);
    rarity = player namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(sweapon);
    var_59ace7b4f7c31dab = player pack_a_punch::get_pap_level(sweapon);
    player namespace_b433f9a6ab521c93::function_814eb8fe3432a1ca(victimstruct, sweapon, sparams.smeansofdeath, sparams.einflictor);
    var_1ba6aac9d041823c = player currency::get_currency_amount(#"essence");
    armorlevel = player.platecarrierlevel;
    var_402b24cf11902d1 = function_c9d258b22d7613ae(player, var_402b24cf11902d1, sweapon, victimstruct);
    var_eaf102363a015939 = function_31880e8a5fc733de(player, var_eaf102363a015939, sweapon, victimstruct, var_28a4e946f259e5d9);
    var_ce2a0630fe0b3dad = player function_a18982b98d8c1910(var_ce2a0630fe0b3dad, victimstruct);
    player function_49d793381ff3116b(sweapon, sparams.smeansofdeath);

    if(victimstruct.var_a1d8dd4f840adb9 != % "sat_mini_sentry_turret") {
      level.var_71d163e3f8f5b14f = 0;
    }

    var_e11397be4609d91f = player function_f11dd746392bbbbf(var_e11397be4609d91f);
    var_917e9352cd43c0dc = function_de8dd95bf4f43af();
  } else {
    if(isDefined(sparams.eattacker) && isPlayer(sparams.eattacker.var_bd22ba6c600a23a3)) {
      var_348824142f3f1f89 = level function_a4617805bca49724();
      var_b259704fa68ea81a = level function_b6811d8825ae7875();
      var_8cfaaaee70c4b907 = sparams.eattacker namespace_b433f9a6ab521c93::function_ebe3b18f036aacae();
      player = sparams.eattacker.var_bd22ba6c600a23a3;

      if(sparams.eattacker.var_6d31abe6b171ada8) {
        sweapon = sparams.eattacker.var_6d31abe6b171ada8;
      }

      var_c0f0d3ca6839224e = namespace_b433f9a6ab521c93::function_f603dd218dbf4618(victimstruct, var_c0f0d3ca6839224e);

      if(sparams.eattacker.aicategory == "elite") {
        var_ce2a0630fe0b3dad = challenges::function_a23641f33e985edb(var_ce2a0630fe0b3dad, var_348824142f3f1f89[#"brainrot_big_game"]);
      }

      if(sparams.eattacker.subclass === victimstruct.subclass) {
        var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"betrayal_brainrot"]);
      }

      if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
        player utility::callsharedfunc(#"medal", #"track_rapid_kill", "ammomod");
      }
    }

    if(isDefined(sparams.eattacker) && isPlayer(sparams.eattacker.var_fb2e0070ae6f04e4)) {
      var_b259704fa68ea81a = level function_b6811d8825ae7875();
      player = sparams.eattacker.var_fb2e0070ae6f04e4;

      if(victimstruct.var_a00e421c491cccb3) {
        var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_a9e32cb31b4d50f1"]);
      }
    }

    if(sparams.einflictor.targetname == "trap_attacker" && isDefined(sparams.einflictor.var_7aec9808165fa725) || sparams.eattacker.targetname == "trap_attacker" && isDefined(sparams.eattacker.var_7aec9808165fa725)) {
      player = sparams.einflictor.activator;
      var_3eb75dd4eb6b534b = sparams.einflictor.var_59419e7814190b1d;
      var_b259704fa68ea81a = level function_b6811d8825ae7875();
      var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"trap_kill"]);

      if(isDefined(sparams.einflictor.var_fcda7168a743663a)) {
        var_63f54ac5cdaf09a6 = 0;
        var_63b76a6ebbb4d05a = ae_utility::function_2d1565a236387b2(#"zm_trap_kill_bitfield", getxhash(sparams.einflictor.var_fcda7168a743663a));

        if(isDefined(var_63b76a6ebbb4d05a)) {
          var_63f54ac5cdaf09a6 = challenges::function_a23641f33e985edb(var_63f54ac5cdaf09a6, var_63b76a6ebbb4d05a);
        }
      }
    }

    if(victimstruct.var_c513c9032dfc2f0d) {
      if((victimstruct.subclass == "zombie_viper" || issubstr(victimstruct.subclass, "zombie_viper_hvt")) && issubstr(victimstruct.var_c513c9032dfc2f0d, "zombie_viper_mini") && !issubstr(victimstruct.var_c513c9032dfc2f0d, "popcorn")) {
        var_b259704fa68ea81a = level function_b6811d8825ae7875();
        var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_ff0130ef8ee8765c"]);

        if(victimstruct.var_cda6c8bc587acedf && victimstruct.var_cda6c8bc587acedf.size > 0) {
          player = victimstruct.var_cda6c8bc587acedf[0];

          foreach(var_3834f5380012aaa4 in victimstruct.var_cda6c8bc587acedf) {
            if(isPlayer(var_3834f5380012aaa4) && var_3834f5380012aaa4 != player) {
              var_3834f5380012aaa4 function_8c4b87e9914a3388(#"hash_ff0130ef8ee8765c");
            }
          }
        }
      }
    }

    if(isPlayer(player)) {
      if(var_c0f0d3ca6839224e == 0) {
        var_c0f0d3ca6839224e = namespace_b433f9a6ab521c93::function_f603dd218dbf4618(victimstruct, var_c0f0d3ca6839224e);
      }
    }

    if(isDefined(sparams.eattacker.var_456d7e952c40ccba) && sparams.smeansofdeath == "MOD_EXPLOSIVE" && sparams.eattacker.targetname == "zm_urchin") {
      player = sparams.eattacker.var_456d7e952c40ccba;
      var_b259704fa68ea81a = level function_b6811d8825ae7875();
      var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"urchin_explosive_kill"]);
    }

    if(isPlayer(player) && victimstruct.var_a1d8dd4f840adb9 != % "sat_mini_sentry_turret") {
      level.var_71d163e3f8f5b14f = 0;
    }
  }

  if(isPlayer(player)) {
    var_1f2c0e75481f12a4 = function_5c7437ecf44bc3();
    additionaleventparams = [];
    additionaleventparams[#"zm_zombie_type_bitfield"] = var_c0f0d3ca6839224e ?? 0;
    additionaleventparams[#"zm_perk_type_bitfield"] = var_694e9e1151e96c0b ?? 0;
    additionaleventparams[#"zm_kill_bitfield"] = var_402b24cf11902d1 ?? 0;
    additionaleventparams[#"hash_94380a81ceea17af"] = var_eaf102363a015939 ?? 0;
    additionaleventparams[#"zm_field_upgrade_lootid"] = var_28a4e946f259e5d9 ?? 0;
    additionaleventparams[#"zm_elemental_ammomod_bitfield"] = var_8cfaaaee70c4b907 ?? 0;
    additionaleventparams[#"zm_rarity"] = rarity ?? 0;
    additionaleventparams[#"zm_pap_level"] = var_59ace7b4f7c31dab ?? 0;
    additionaleventparams[#"zm_essence_amount"] = var_1ba6aac9d041823c ?? 0;
    additionaleventparams[#"zm_armor_tier"] = armorlevel ?? 0;
    additionaleventparams[#"team_size"] = level.players.size ?? 0;
    additionaleventparams[#"zm_trap_kill_amount"] = var_3eb75dd4eb6b534b ?? 0;
    additionaleventparams[#"zm_parts_broken"] = victimstruct.var_8a1185d821a93b21 ?? 0;
    additionaleventparams[#"zm_augments"] = var_ce2a0630fe0b3dad ?? 0;
    additionaleventparams[#"critical_kill_chain"] = player.var_36dd293efdeb360 ?? 0;
    additionaleventparams[#"zm_gobblegum_bitfield"] = var_e11397be4609d91f ?? 0;
    additionaleventparams[#"zm_trap_kill_bitfield"] = var_63f54ac5cdaf09a6 ?? 0;
    additionaleventparams[#"timestamp_ms"] = var_cea50c249de646c ?? 0;
    additionaleventparams[#"zm_map_name"] = var_1f2c0e75481f12a4;
    additionaleventparams[#"zm_relics_active_bitfield"] = var_917e9352cd43c0dc;
    additionaleventparams[#"zm_relic_tier"] = level.var_7b4a8d359bf67f40;
    challenges::onagentkilled(self, sparams.einflictor, player, sparams.idamage, sparams.smeansofdeath, sweapon, player.modifiers, additionaleventparams);
    function_f84f936412e18900(player, victimstruct, additionaleventparams);
  }
}

function private function_f84f936412e18900(player, victimstruct, additionaleventparams) {
  if(!isPlayer(player)) {
    return;
  }

  if(isarray(victimstruct.var_57700436ec65d38c)) {
    foreach(assistplayer in victimstruct.var_57700436ec65d38c) {
      if(assistplayer != player) {
        if(!isPlayer(assistplayer)) {
          continue;
        }

        var_402b24cf11902d1 = 0;
        var_eaf102363a015939 = 0;
        currentweapon = assistplayer getcurrentweapon();
        victimstruct.var_9908bb4c86f01f8f = undefined;
        rarity = assistplayer namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(assistplayer.primaryweaponobj);
        var_59ace7b4f7c31dab = assistplayer pack_a_punch::get_pap_level(assistplayer.primaryweaponobj);
        var_28a4e946f259e5d9 = assistplayer function_ded30f1b66bab244(victimstruct);
        victimstruct.var_9908bb4c86f01f8f = namespace_b433f9a6ab521c93::function_b23fb0c74ffd6362(assistplayer);
        armorlevel = assistplayer.platecarrierlevel;
        var_ee41a752b96bd7fc = assistplayer.perks_active;

        foreach(perk in var_ee41a752b96bd7fc) {
          var_159fac47584985ef = level function_92b358bedf399fa();
          perk_name = getxhash(perk);
          var_694e9e1151e96c0b = 0;

          if(isDefined(var_159fac47584985ef[perk_name])) {
            var_694e9e1151e96c0b = challenges::function_a23641f33e985edb(var_694e9e1151e96c0b, var_159fac47584985ef[perk_name]);
            continue;
          }

          println("<dev string:x39>" + getxhashsourcename(perk_name) + "<dev string:x58>");
        }

        var_402b24cf11902d1 = function_c9d258b22d7613ae(assistplayer, var_402b24cf11902d1, currentweapon, victimstruct);
        var_eaf102363a015939 = function_31880e8a5fc733de(assistplayer, var_eaf102363a015939, currentweapon, victimstruct, var_28a4e946f259e5d9);
        additionaleventparams[#"zm_perk_type_bitfield"] = var_694e9e1151e96c0b ?? 0;
        additionaleventparams[#"zm_field_upgrade_lootid"] = var_28a4e946f259e5d9 ?? 0;
        additionaleventparams[#"zm_rarity"] = rarity ?? 0;
        additionaleventparams[#"zm_pap_level"] = var_59ace7b4f7c31dab ?? 0;
        additionaleventparams[#"zm_kill_bitfield"] = var_402b24cf11902d1 ?? 0;
        additionaleventparams[#"hash_94380a81ceea17af"] = var_eaf102363a015939 ?? 0;
        additionaleventparams[#"zm_armor_tier"] = armorlevel ?? 0;
        assistplayer challenges::function_3ef859e4837f4249(victimstruct, assistplayer, currentweapon, additionaleventparams);
      }
    }
  }
}

function function_8c4b87e9914a3388(var_bd154b61614cf582, additionaleventparams) {
  if(!isPlayer(self)) {
    return;
  }

  aeeventname = #"zm_kill";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  var_b259704fa68ea81a = level function_b6811d8825ae7875();
  var_402b24cf11902d1 = 0;

  if(isDefined(var_b259704fa68ea81a[var_bd154b61614cf582])) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[var_bd154b61614cf582]);
  } else {
    println("<dev string:x88>" + getxhashsourcename(var_bd154b61614cf582) + "<dev string:x9d>");
  }

  eventparams = [];
  challenges::function_f4c306eea6673ab0(aeeventname, eventparams);
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_kill_bitfield")] = var_402b24cf11902d1;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_field_upgrade_lootid")] = 0;

  if(isDefined(additionaleventparams)) {
    foreach(paramkey, paramval in additionaleventparams) {
      eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, paramkey)] = paramval;
    }
  }

  self function_2e45314624fdfdb8(aeeventid, eventparams);
}

function private function_c9d258b22d7613ae(player, var_402b24cf11902d1, weapon, victimstruct) {
  if(!isPlayer(player)) {
    return;
  }

  var_b259704fa68ea81a = level function_b6811d8825ae7875();

  if(level.var_78b06bc85775ee0 && arraycontains(level.var_78b06bc85775ee0, weapon) && weapon.basenamehash != % "none") {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"wallbuy_kill"]);

    if(!isDefined(player.var_1eeb908de6f0aece)) {
      player.var_1eeb908de6f0aece = [];

      foreach(key, val in level.var_e69afc14a07b4f3d) {
        player.var_1eeb908de6f0aece[key] = int(0);
      }
    } else {
      if(isDefined(player.var_1eeb908de6f0aece[weapon.var_1616e6fbba9a722d])) {
        player.var_1eeb908de6f0aece[weapon.var_1616e6fbba9a722d] += 1;

        if(player.var_1eeb908de6f0aece[weapon.var_1616e6fbba9a722d] == 10) {
          player.var_1eeb908de6f0aece[weapon.var_1616e6fbba9a722d] = undefined;
        }
      }

      if(player.var_1eeb908de6f0aece.size == 0) {
        var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_b6eed3492ac1cc0"]);
      }
    }
  }

  if(level.var_73d6fa41113ea1a8 && arraycontains(level.var_73d6fa41113ea1a8, weapon) && weapon.basenamehash != % "none") {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"magicbox_kill"]);
  } else if(weapon::iskillstreakweapon(weapon)) {
    weaponname = weapon::getweaponname(weapon);

    if(!isDefined(player.var_158d47166012e78c)) {
      player.var_158d47166012e78c = [];
    }

    if(arraycontains(player.var_158d47166012e78c, level.killstreakweaponmap[weaponname])) {
      var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"magicbox_kill"]);
    }
  }

  if(weapon::iskillstreakweapon(weapon)) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"killstreak_kill"]);
  }

  if(victimstruct.last_dmg_struct.biscritical || victimstruct.var_1480bf6f03b7e0be.biscritical) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"critical_kill"]);

    if(!isDefined(player.var_36dd293efdeb360)) {
      player.var_36dd293efdeb360 = int(0);
    }

    player.var_36dd293efdeb360++;
  } else {
    player.var_36dd293efdeb360 = int(0);
  }

  if(player utility::ent_flag("powerup_insta_kill_active")) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"instakill_active"]);

    if(player.var_5940e8eafaf36688) {
      var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_88fddad2bf7dbf2"]);
    }
  }

  if(player.var_e39ecdb6e8092826) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"zm_minj"]);
  }

  if(isarray(player.var_581a52d13206a1ea) && player.var_581a52d13206a1ea.size >= 4) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_77c4ba7d8cde02aa"]);
    player.var_581a52d13206a1ea = [];
  }

  if(isarray(player.var_733f91fe71fc6e22) && player.var_733f91fe71fc6e22.size >= 3) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_256db123e3c7e79a"]);
    player.var_733f91fe71fc6e22 = [];
  }

  if(victimstruct.var_7ff4a6a3ceadd15e) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"all_parts_broken"]);
  }

  if(isDefined(player.var_ebbf54a154def53a) && player.var_ebbf54a154def53a != 0 && player.var_ebbf54a154def53a % 20 == 0) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_8a95de6eb781a166"]);
  }

  var_402b24cf11902d1 = function_5ee02188ec14bc43(player, victimstruct, var_b259704fa68ea81a, var_402b24cf11902d1);

  if(isDefined(level.var_8cff5e93e7f5e8) && (level.var_4c46644122fad513 || level.var_fd94a3cfab1edb0)) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_ffdfddffb9a631b"]);
  }

  if(player.var_95fba532131152c) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_8b85d4daa2d43ffc"]);
  }

  if(player.var_d3e2938f77d566a5) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_6de439b5bd984657"]);
  }

  if(victimstruct.var_1ea85eb65d2a34e) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_5a31eb9d9fe07465"]);
  }

  if(isDefined(player.var_d6913f5f1b92e528) && gettime() <= player.var_d6913f5f1b92e528 + 5000) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_96036ea48f33edf7"]);
  }

  if(isweapon(weapon)) {
    if(!isDefined(player.var_bfe6c18bf28d5d06)) {
      player.var_bfe6c18bf28d5d06 = [];
    }

    if((player weapon::function_d57c5d3783f44042(weapon) || arraycontains(player.var_bfe6c18bf28d5d06, weapon)) && player namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(weapon) >= 4) {
      var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_cd8953e705c263f1"]);
    }
  }

  if(player.var_410da1ddd36f0142) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_ae92f2c04afbddc5"]);
    player.var_410da1ddd36f0142 = 0;
  }

  if(victimstruct.var_df39243c50acee) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"melee_macchiato_kill"]);
  }

  if(victimstruct.var_d0b858d417b2fc81) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"phd_kill"]);
  }

  if(isarray(player.var_d7743ccc595c990)) {
    foreach(key, val in player.var_d7743ccc595c990) {
      if(player.var_d7743ccc595c990[key] > 0) {
        var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[key]);
        player.var_d7743ccc595c990[key] -= 1;
        continue;
      }

      player.var_d7743ccc595c990[key] = undefined;
    }
  }

  if(player utility::ent_flag("is_mutant_injection_disciple")) {
    if(victimstruct.var_455a1156e4873285) {
      var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_a8358d1c5e3f11fd"]);
    }

    if(victimstruct.var_d1bd56975b2c12be) {
      var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_2c412731e3af63ca"]);
    }
  }

  if(victimstruct.var_592c67bb7c3220ba) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_46da7ac2fade01e3"]);
  }

  if(victimstruct.var_a1d8dd4f840adb9 == % "sat_pluto_dg2") {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_80651614a0bef3f1"]);
  }

  if(victimstruct.var_ad4af291e0eefaa3) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"jumppad_kill"]);
  }

  if(victimstruct.var_a00e421c491cccb3) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_b259704fa68ea81a[#"hash_a9e32cb31b4d50f1"]);
  }

  return var_402b24cf11902d1;
}

function private function_31880e8a5fc733de(player, var_eaf102363a015939, weapon, victimstruct, var_28a4e946f259e5d9) {
  if(!isPlayer(player)) {
    return 0;
  }

  var_b259704fa68ea81a = level function_b6811d8825ae7875();

  if(victimstruct.var_dd22e69947766504) {
    var_eaf102363a015939 = challenges::function_a23641f33e985edb(var_eaf102363a015939, var_b259704fa68ea81a[#"hash_7258ee946dcf863f"]);
  }

  if(victimstruct.var_81b4cdec2f289400) {
    var_eaf102363a015939 = challenges::function_a23641f33e985edb(var_eaf102363a015939, var_b259704fa68ea81a[#"hash_53c6a7a1d6cf773c"]);
  }

  if(weapon::iskillstreakweapon(weapon)) {
    weaponname = weapon::getweaponname(weapon);

    if(isarray(player.var_489e0f352d75f224) && arraycontains(player.var_489e0f352d75f224, level.killstreakweaponmap[weaponname])) {
      var_eaf102363a015939 = challenges::function_a23641f33e985edb(var_eaf102363a015939, var_b259704fa68ea81a[#"hash_320282153bf66912"]);
    }
  }

  if(var_28a4e946f259e5d9 > 0 || victimstruct.var_9908bb4c86f01f8f) {
    var_eaf102363a015939 = challenges::function_a23641f33e985edb(var_eaf102363a015939, var_b259704fa68ea81a[#"hash_3941d8d4e4376858"]);
  }

  if(victimstruct.var_31bef6a9b871492e) {
    var_eaf102363a015939 = challenges::function_a23641f33e985edb(var_eaf102363a015939, var_b259704fa68ea81a[#"hash_943931480f65ce20"]);
  }

  if(victimstruct.var_6086f2544ca810e3) {
    var_eaf102363a015939 = challenges::function_a23641f33e985edb(var_eaf102363a015939, var_b259704fa68ea81a[#"hash_aa52978160ebc1b3"]);
  }

  if(victimstruct.var_a1d8dd4f840adb9 == % "sat_zm_wunderbarrage_missile_proj") {
    var_eaf102363a015939 = challenges::function_a23641f33e985edb(var_eaf102363a015939, var_b259704fa68ea81a[#"hash_2f10a0cc7e452168"]);
  }

  if(player.var_beebcae9dc0d087a) {
    var_eaf102363a015939 = challenges::function_a23641f33e985edb(var_eaf102363a015939, var_b259704fa68ea81a[#"hash_cce1d2563fa78bbb"]);
  }

  if(isPlayer(player) && victimstruct.cyclone_kill) {
    var_eaf102363a015939 = challenges::function_a23641f33e985edb(var_eaf102363a015939, var_b259704fa68ea81a[#"hash_6fdcf0669aac1891"]);
  }

  if(victimstruct.var_a1d8dd4f840adb9 == % "t10_inc_fire_zm_scarab_torch" || victimstruct.var_a1d8dd4f840adb9 == % "sat_molotov_zm_scarab_torch" || victimstruct.var_a1d8dd4f840adb9 == % "sat_molotov_zm_purple" || victimstruct.var_a1d8dd4f840adb9 == % "t10_inc_fire_zm_scarab_torch_cosmic") {
    var_eaf102363a015939 = challenges::function_a23641f33e985edb(var_eaf102363a015939, var_b259704fa68ea81a[#"hash_1f4ebdd51afcea5e"]);
  }

  return var_eaf102363a015939;
}

function function_5ee02188ec14bc43(player, victimstruct, var_a9a7b9c85da97c1f, var_402b24cf11902d1) {
  if(!isDefined(victimstruct)) {
    return;
  }

  var_11153868f4d7e6b4 = undefined;
  var_7692b65019120977 = 0;

  if(isDefined(victimstruct.target_attractor.source)) {
    if(victimstruct.target_attractor.source.grenade.equipmentref == "equip_monkey_bomb" || victimstruct.var_a1d8dd4f840adb9 == % "cer_monkey_bomb_zm" || victimstruct.var_a1d8dd4f840adb9 == % "sat_monkey_bomb_zm") {
      var_11153868f4d7e6b4 = "equip_monkey_bomb";
      var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_a9a7b9c85da97c1f[#"monkey_bomb_affected_kill"]);
      var_7692b65019120977 = 1;
    } else if(isDefined(victimstruct.target_attractor.source.equipmentref)) {
      var_11153868f4d7e6b4 = "equip_decoy";
      var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_a9a7b9c85da97c1f[#"decoy_grenade_affected_kill"]);
      var_7692b65019120977 = 1;
    }
  } else if(victimstruct.var_a1d8dd4f840adb9 == % "cer_monkey_bomb_zm" || victimstruct.var_a1d8dd4f840adb9 == % "sat_monkey_bomb_zm") {
    var_11153868f4d7e6b4 = "equip_monkey_bomb";
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_a9a7b9c85da97c1f[#"monkey_bomb_affected_kill"]);
    var_7692b65019120977 = 1;
  }

  if(victimstruct.var_f142682e078001d1 && victimstruct.var_a8e9ab5fba96d982) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_a9a7b9c85da97c1f[#"stun_grenade_affected_kill"]);
    var_7692b65019120977 = 1;
  }

  if(victimstruct.var_2b0a191e23e4d460) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_a9a7b9c85da97c1f[#"blackhole_bomb_affected_kill"]);
    var_7692b65019120977 = 1;
  }

  if(isDefined(var_11153868f4d7e6b4)) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_a9a7b9c85da97c1f[#"attractor_tactical_affected_kill"]);
    var_7692b65019120977 = 1;
  }

  if(isarray(victimstruct.var_81b406cea4293e1d) && victimstruct.var_81b406cea4293e1d.size > 0) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_a9a7b9c85da97c1f[#"shockstick_affected_kill"]);
    var_7692b65019120977 = 1;

    foreach(shockstick in victimstruct.var_81b406cea4293e1d) {
      if(isDefined(shockstick)) {
        if(shockstick.var_aed1f09804388af2 >= 15 || shockstick.var_ed334b7d3e808371) {
          if(!isDefined(shockstick.var_e871177115128f0f)) {
            shockstick.var_e871177115128f0f = int(0);
          }

          shockstick.var_ed334b7d3e808371 = 1;
          shockstick.var_e871177115128f0f++;

          if(shockstick.var_e871177115128f0f === 15) {
            var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_a9a7b9c85da97c1f[#"hash_d7ffb2525d1076cd"]);
          }
        }
      }
    }
  }

  if(victimstruct.var_616dfb87dac698a6) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_a9a7b9c85da97c1f[#"smoke_grenade_affected_kill"]);
    var_7692b65019120977 = 1;
  }

  if(isDefined(player.var_2bee526696230275[#"hash_b028df5cbe70fa3b"])) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_a9a7b9c85da97c1f[#"stim_shot_kill"]);
  }

  if(var_7692b65019120977 == 1) {
    var_402b24cf11902d1 = challenges::function_a23641f33e985edb(var_402b24cf11902d1, var_a9a7b9c85da97c1f[#"tactical_affected_kill"]);
  }

  return var_402b24cf11902d1;
}

function private function_ded30f1b66bab244(victimstruct) {
  var_e421b5ef339f2be6 = undefined;

  if(victimstruct.energy_mine_kill || victimstruct.var_a1d8dd4f840adb9 == % "energy_mine" || victimstruct.var_7f8f0ee3e5799bcc == % "energy_mine") {
    var_e421b5ef339f2be6 = makeweapon(%"energy_mine_zm");
  } else if(victimstruct.mary_paris_kill || victimstruct.var_a1d8dd4f840adb9 == % "mary_paris" || victimstruct.var_7f8f0ee3e5799bcc == % "mary_paris") {
    var_e421b5ef339f2be6 = makeweapon(%"mary_paris_zm");
  } else if(utility::ent_flag("tesla_storm_active") && !utility::ent_flag("tesla_storm_buff_active")) {
    var_e421b5ef339f2be6 = makeweapon(%"tesla_storm_zm");
  } else if(victimstruct.frost_blast_active) {
    var_e421b5ef339f2be6 = makeweapon(%"frost_blast_zm");
  } else if(utility::ent_flag("frenzied_guard_active")) {
    var_e421b5ef339f2be6 = makeweapon(%"frenzied_guard_zm");
  } else if(victimstruct.var_e3a2860aa01bf9e9) {
    var_e421b5ef339f2be6 = makeweapon(%"dark_flare_zm");

    if(!isDefined(self.var_29c29a6b4c12bc6)) {
      self.var_29c29a6b4c12bc6 = [];
    }

    if(isDefined(victimstruct.subclass)) {
      self.var_733f91fe71fc6e22[victimstruct.subclass] = 1;
    }
  } else if(self.var_1136ead1ffb2b240) {
    var_e421b5ef339f2be6 = makeweapon(%"aether_shroud_zm");
  } else if(isDefined(self.var_f63c536af17c9d97) && victimstruct.var_e26538d32bf084ea <= self.var_f63c536af17c9d97 + 5000) {
    var_e421b5ef339f2be6 = makeweapon(%"healing_aura_zm");
  } else if(victimstruct.var_2259f0a89be4759f) {
    var_e421b5ef339f2be6 = makeweapon(%"toxic_growth_zm");
  } else if(self.var_8276a20b2d5e847e.active || victimstruct.var_a1d8dd4f840adb9 == % "sat_molotov_zm_wileyfox" || victimstruct.var_a1d8dd4f840adb9 == % "wiley_fox_zm") {
    var_e421b5ef339f2be6 = makeweapon(%"wiley_fox_zm");
  }

  if(isDefined(var_e421b5ef339f2be6)) {
    var_28a4e946f259e5d9 = challenges::getweaponlootid(var_e421b5ef339f2be6, var_e421b5ef339f2be6.basename);
  }

  return var_28a4e946f259e5d9;
}

function private function_a18982b98d8c1910(var_ce2a0630fe0b3dad, victimstruct) {
  var_348824142f3f1f89 = level function_a4617805bca49724();

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"aether_shroud_shadow_blade") && self.var_1136ead1ffb2b240 && isDefined(victimstruct.aicategory)) {
    var_ce2a0630fe0b3dad = challenges::function_a23641f33e985edb(var_ce2a0630fe0b3dad, var_348824142f3f1f89[#"aether_shroud_shadowblade"]);

    if(!isDefined(self.var_56d069534ac2ca05)) {
      self.var_56d069534ac2ca05 = [];
    }

    if(!isDefined(self.var_56d069534ac2ca05[victimstruct.aicategory])) {
      self.var_56d069534ac2ca05[victimstruct.aicategory] = int(0);
    }

    self.var_56d069534ac2ca05[victimstruct.aicategory]++;

    if(!isDefined(self.var_56d069534ac2ca05["normal"])) {
      self.var_56d069534ac2ca05["normal"] = 0;
    }

    if(!isDefined(self.var_56d069534ac2ca05["special"])) {
      self.var_56d069534ac2ca05["special"] = 0;
    }

    if(!isDefined(self.var_56d069534ac2ca05["elite"])) {
      self.var_56d069534ac2ca05["elite"] = 0;
    }

    if(self.var_56d069534ac2ca05["normal"] >= 3 && self.var_56d069534ac2ca05["special"] >= 2 && self.var_56d069534ac2ca05["elite"] >= 1) {
      var_ce2a0630fe0b3dad = challenges::function_a23641f33e985edb(var_ce2a0630fe0b3dad, var_348824142f3f1f89[#"hash_63eaf7070e3cb19e"]);
      self.var_56d069534ac2ca05 = [];
    }
  }

  if(victimstruct.napalm_burned && victimstruct.aicategory == "elite") {
    var_ce2a0630fe0b3dad = challenges::function_a23641f33e985edb(var_ce2a0630fe0b3dad, var_348824142f3f1f89[#"napalm_burst_big_game"]);
  }

  if(victimstruct.var_6b1845284e358d3e) {
    var_ce2a0630fe0b3dad = challenges::function_a23641f33e985edb(var_ce2a0630fe0b3dad, var_348824142f3f1f89[#"frenzied_guard_retribution"]);
  }

  if(victimstruct.var_131e47171c5da8d0 || victimstruct.var_443189a33694d681) {
    var_ce2a0630fe0b3dad = challenges::function_a23641f33e985edb(var_ce2a0630fe0b3dad, var_348824142f3f1f89[#"electric_cherry"]);
  }

  if(victimstruct.var_c13640c265c43c23) {
    var_ce2a0630fe0b3dad = challenges::function_a23641f33e985edb(var_ce2a0630fe0b3dad, var_348824142f3f1f89[#"hash_c8046af3c161d22"]);
  }

  if(victimstruct.var_6a65a4347605dac6) {
    var_ce2a0630fe0b3dad = challenges::function_a23641f33e985edb(var_ce2a0630fe0b3dad, var_348824142f3f1f89[#"napalmburst_incendiary_burnt"]);
  }

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_m_mod", #"m_mod_overwhelming_force") && victimstruct.var_df39243c50acee) {
    var_ce2a0630fe0b3dad = challenges::function_a23641f33e985edb(var_ce2a0630fe0b3dad, var_348824142f3f1f89[#"m_mod_augment_o"]);
  }

  if(victimstruct.var_bc48b971394e713e) {
    var_ce2a0630fe0b3dad = challenges::function_a23641f33e985edb(var_ce2a0630fe0b3dad, var_348824142f3f1f89[#"phdflopper_augment_s"]);
  }

  if(isDefined(self.var_4df597be2980bf60) && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"toxic_growth_pollination") && victimstruct.var_a1d8dd4f840adb9 == % "toxic_growth_zm" && !self.var_901b08308f13264a) {
    self.var_4df597be2980bf60++;

    if(self.var_4df597be2980bf60 >= 20) {
      iprintlnbold("<dev string:xbb>");

      self.var_901b08308f13264a = 1;
      var_ce2a0630fe0b3dad = challenges::function_a23641f33e985edb(var_ce2a0630fe0b3dad, var_348824142f3f1f89[#"hash_dcda5709152f888f"]);
    }
  }

  if(victimstruct.target_attractor.source.state == "monkey") {
    var_ce2a0630fe0b3dad = challenges::function_a23641f33e985edb(var_ce2a0630fe0b3dad, var_348824142f3f1f89[#"hash_a4befdb0657fe9e1"]);
  }

  if(utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_z_mod")) {
    if(self.var_3bf72dcd2775aa78.basenamehash == victimstruct.var_a1d8dd4f840adb9) {
      var_ce2a0630fe0b3dad = challenges::function_a23641f33e985edb(var_ce2a0630fe0b3dad, var_348824142f3f1f89[#"hash_3e49aa4afbd1c2b5"]);
    }
  }

  return var_ce2a0630fe0b3dad;
}

function on_player_augment_given(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(level.var_d387a7914df3c24a.var_883a0291ac45b227) {
    return;
  }

  self.var_8ba28984e9b77eb8 = 1;
}

function function_b5178a27f638123b(sparams) {
  if(!isagent(self)) {
    return;
  }

  if(isDefined(self.health) && isDefined(self.maxhealth) && self.health >= self.maxhealth) {
    self.var_d3a7b3f093df2ff1 = gettime();
  }

  if(sparams.idamage > 0) {
    if(!isDefined(self.var_56d69f6ef35661b0)) {
      self.var_56d69f6ef35661b0 = gettime();
    }
  }
}

function function_a9403b28b7a4ae8e(params) {
  if(!isagent(self) || !isDefined(self.subclass)) {
    return params.idamage;
  }

  if(isPlayer(params.eattacker) && getxhash(self.subclass) == #"zombie_triton" && isweapon(params.sweapon)) {
    if(isDefined(params.sweapon.var_1616e6fbba9a722d)) {
      weapon = params.sweapon.var_1616e6fbba9a722d;

      if(!isDefined(params.eattacker.var_6323ff254aa88129)) {
        params.eattacker.var_6323ff254aa88129 = 3;
      }

      switch (weapon) {
        case % "hash_31a0ad83eb48e6f":
        case % "hash_d4c4ab4be4a68d5":
        case % "t10_me_p19_bloodstoneww":
        case % "hash_13e556c1bc36777e":
        case % "t10_me_p19_bloodstonelife":
        case % "t10_me_p19_bloodstonedope":
        case % "t10_me_p19_bloodstonefun":
        case % "t10_me_p19_bloodstoneeasy":
        case % "hash_570e95bba6bcb9c5":
        case % "none":
        case % "hash_7c242fcd65f30b99":
          break;
        default:
          params.eattacker.var_6323ff254aa88129 = max(0, params.eattacker.var_6323ff254aa88129 - 1);
          break;
      }
    }
  }

  return params.idamage;
}

function private function_4d5ce745868a7fd6(params) {
  if(isPlayer(params.player)) {
    params.player function_8c4b87e9914a3388(#"hash_7652dbc72bd2299d");
  }
}

function on_player_damaged(params) {
  if(!isPlayer(self)) {
    return;
  }

  self.var_1a750b53551a95c3 = 1;

  if(isDefined(self.var_955aea0d916a87f7)) {
    self.var_955aea0d916a87f7 = 0;
  }
}

function function_3a1defe7d6d76819(params) {
  if(!isPlayer(self)) {
    return;
  }

  self.var_bf28468f33958718 = 1;

  if(isDefined(self.var_52b527f146b1e929) && gettime() <= self.var_52b527f146b1e929 + 10000) {
    function_39299860f4a62121(#"hash_985b6810f4f14798");
  }
}

function function_a27755e71d40c47d(params) {
  if(params.scoreevent == #"loose_change" && isPlayer(self)) {
    function_39299860f4a62121(#"loose_change_collected");
  }
}

function private function_49d793381ff3116b(weapon, meansofdeath) {
  if(!isPlayer(self)) {
    return;
  }

  if(weapon.basenamehash == % "none") {
    return;
  }

  switch (meansofdeath) {
    case #"hash_a5123f4d02745600":
      return;
    case #"hash_b1078ff213fddba6":
      if(isweapon(weapon) && weapon.classname == "throwingknife") {
        return;
      }
    case #"hash_a911a1880d996edb":
    case #"hash_daad53adb4557616":
      if(weapon.damagemodcategory == #"melee" || weapon.ismelee) {
        return;
      }
    default:
      self.var_b8e6a8c9bfecb39 = 1;
      break;
  }

  self.var_b8e6a8c9bfecb39 = 1;
}

function on_player_connect(params) {
  if(level.players.size == 1) {
    level.var_98490f0292873839 = 1;
  } else {
    level.var_98490f0292873839 = 0;
  }

  round_number = level.var_6781718da4f78d1c.roundnumber;

  if(isDefined(self) && round_number > 1) {
    self.var_b8e6a8c9bfecb39 = 1;
    self.var_1a750b53551a95c3 = 1;
    self.var_8ba28984e9b77eb8 = 1;
    self.var_bf28468f33958718 = 1;
    self.var_998090d04c25480b = 1;
  }

  level endon(#"game_ended");
  self endon(#"disconnect");
  wait 2;

  if(isPlayer(self)) {
    self.var_bfe6c18bf28d5d06 = [];

    if(isDefined(self.var_cc1262e66dbb1c79)) {
      self.var_bfe6c18bf28d5d06[self.var_bfe6c18bf28d5d06.size] = self.var_cc1262e66dbb1c79;
    }
  }
}

function on_zombie_ai_spawned(sparams) {
  if(self.subclass == "zombie_base_armored_heavy" || self.subclass == "zombie_base_armored_light" || self.subclass == "zombie_amalgam") {
    callback::add("metabone_destroyed", &function_d0c24960d0ce64d2);
  }
}

function private function_d0c24960d0ce64d2(params) {
  var_7ff4a6a3ceadd15e = 1;

  if(!isDefined(self.var_8a1185d821a93b21)) {
    self.var_8a1185d821a93b21 = int(0);
  }

  metabones_def = metabone::get_metabones_def(self.metabones.bundle_name);

  foreach(metabone in metabones_def.metabones) {
    metabone_state = self getscriptablepartstate(metabone.name);

    if(isDefined(metabone_state) && metabone_state != "exposed" && metabone_state != "destroyed" && metabone_state != "off") {
      var_7ff4a6a3ceadd15e = 0;
    }
  }

  self.var_7ff4a6a3ceadd15e = var_7ff4a6a3ceadd15e;
  self.var_8a1185d821a93b21++;
}

function function_7c5758499baefdf5(params) {
  if(!isent(self) || !isPlayer(self)) {
    return;
  }

  if(!isent(params.victim) || !isagent(params.victim)) {
    return;
  }

  aeeventname = #"zm_ammo_mod_proc";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  weaponlootid = int(0);
  var_26ac81b0923da84d = params.sweapon;
  var_49a734ae41b667b3 = challenges::getweaponclass(params.sweapon) ?? int(0);
  lootid = ammo_mod::function_b174a7af5fbbf917(params.ammomod_name) ?? int(0);
  var_285b99084d3252f0 = namespace_b433f9a6ab521c93::function_f603dd218dbf4618(params.victim);
  var_3bb68d1c22cc6b57 = self.var_a7deecafeff95c7 ?? 0;

  if(isweapon(var_26ac81b0923da84d)) {
    weaponlootid = weapon::function_57559cfce1d2812d(var_26ac81b0923da84d);
  }

  eventparams = [];
  challenges::function_f4c306eea6673ab0(aeeventname, eventparams);
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"weapon_loot_id")] = challenges::function_4dc87d9356c76d42(weaponlootid, aeeventname);
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"weapon_class_bitfield")] = challenges::function_4dc87d9356c76d42(var_49a734ae41b667b3, aeeventname);
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"loot_id")] = challenges::function_4dc87d9356c76d42(lootid, aeeventname);
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_zombie_type_bitfield")] = challenges::function_4dc87d9356c76d42(var_285b99084d3252f0, aeeventname);
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_brainrot_count")] = challenges::function_4dc87d9356c76d42(var_3bb68d1c22cc6b57, aeeventname);
  self function_2e45314624fdfdb8(aeeventid, eventparams);
}

function private function_a6efb885d18c6597(params) {
  function_a8c9fe83f718e077();
  self.var_8ba28984e9b77eb8 = 1;
}

function private function_56b999378fe58366(params) {
  if(!isPlayer(params.player)) {
    return;
  }

  params.player function_39299860f4a62121(#"ammomod_lightray_healed");
}

function function_b17e1618d76e2537(sparams) {
  if(!isPlayer(self)) {
    return;
  }

  if(isweapon(sparams.objweapon)) {
    level.var_78b06bc85775ee0[level.var_78b06bc85775ee0.size] = sparams.objweapon;

    if(sparams.objweapon.hasalternate) {
      altweapon = sparams.objweapon getaltweapon();
      level.var_78b06bc85775ee0[level.var_78b06bc85775ee0.size] = altweapon;
    }
  }

  var_30151b5e639c9482 = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"zm_purchase_source", #"wallbuy"));
  buy_action = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"buy_action", #"buy"));

  if(isweapon(sparams.objweapon)) {
    rarity = namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(sparams.objweapon);
  }

  var_c138ce31d36e2211 = function_7f8b5a0febd331eb();
  currencytype = getxhash(sparams.currency);
  var_1518721ee86d9719 = challenges::function_a23641f33e985edb(0, var_c138ce31d36e2211[currencytype]);
  var_ca33a9a5e94c4810 = 0;
  var_525400e9f597dfc9 = function_382d3c7f02ecfbe6();

  if(sparams.var_6691fe43150a092f && sparams.cost == 10) {
    var_ca33a9a5e94c4810 = challenges::function_a23641f33e985edb(var_ca33a9a5e94c4810, var_525400e9f597dfc9[#"hash_16dcd68e635c9cbe"]);
  }

  additionaleventparams = [];
  additionaleventparams[#"zm_purchase_source"] = var_30151b5e639c9482 ?? 0;
  additionaleventparams[#"zm_rarity"] = rarity ?? 0;
  additionaleventparams[#"zm_currency_type"] = var_1518721ee86d9719 ?? 0;
  additionaleventparams[#"zm_purchase_bitfield"] = var_ca33a9a5e94c4810 ?? 0;
  challenges::function_efec954cceb5599d(self, sparams.lootid, undefined, undefined, 1, sparams.cost, buy_action, additionaleventparams);
  self.var_8ba28984e9b77eb8 = 1;
}

function function_27fb966df3001e3(sparams) {
  if(!isPlayer(self)) {
    return;
  }

  if(isDefined(sparams.item) && isDefined(sparams.itembundle)) {
    rarity = sparams.itembundle.rarity ?? 0;
    lootid = loot::getlootidfromref(sparams.itembundle.ref) ?? 0;
    quantity = sparams.item.count ?? 0;
    quantity = maxint(0, quantity);
    additionaleventparams = [];
    additionaleventparams[#"zm_rarity"] = rarity ?? 0;
    challenges::reportlootitemevent(self, lootid, undefined, 0, quantity, 0, 0, additionaleventparams);
  }

  if(isweapon(sparams.item.weaponobj) && weapon::isprimaryweapon(sparams.item.weaponobj)) {
    function_a8c9fe83f718e077();
  }

  if(isweapon(sparams.item.weaponobj) && !weapon::function_d57c5d3783f44042(sparams.item.weaponobj)) {
    self.var_8ba28984e9b77eb8 = 1;
  }
}

function private function_4926a00c84ab47ba(sparams) {
  if(!isPlayer(self)) {
    return;
  }

  if(isDefined(sparams.item) && isDefined(sparams.itembundle)) {
    rarity = sparams.itembundle.rarity ?? 0;
    lootid = loot::getlootidfromref(sparams.itembundle.ref) ?? 0;
    quantity = sparams.item.count ?? 0;
    quantity = maxint(0, quantity);
    var_1ba6aac9d041823c = currency::get_currency_amount(#"essence") ?? 0;
    additionaleventparams = [];
    additionaleventparams[#"zm_rarity"] = rarity;
    additionaleventparams[#"zm_essence_amount"] = var_1ba6aac9d041823c;
    challenges::function_4cfe18f48cc7a55c(self, lootid, undefined, undefined, quantity, additionaleventparams);
  }
}

function function_45c0a258de6e39d4(raritydef) {
  if(isDefined(raritydef)) {
    raritybundle = getscriptbundle(raritydef);
    rarityname = raritybundle.magicboxrarity;

    switch (rarityname) {
      case #"hash_db653a4972b3c13b":
        return 0;
      case #"hash_540f19f4cb02adc3":
        return 1;
      case #"hash_209fa8900070d83d":
        return 2;
      case #"hash_95068103fe897bc8":
        return 3;
      case #"hash_d6c98e710a88aa4a":
        return 4;
      case #"hash_22aea56c1711fd5":
        return 5;
      default:
        return 0;
    }
  }
}

function private function_c1e782d2b1efc015(params) {
  if(params.source == #"wallbuy") {
    if(isweapon(params.objweapon)) {
      level.var_78b06bc85775ee0[level.var_78b06bc85775ee0.size] = params.objweapon;

      if(params.objweapon.hasalternate) {
        altweapon = params.objweapon getaltweapon();
        level.var_78b06bc85775ee0[level.var_78b06bc85775ee0.size] = altweapon;
      }
    }

    return;
  }

  if(params.source == #"magicbox") {
    if(isweapon(params.objweapon)) {
      level.var_73d6fa41113ea1a8[level.var_73d6fa41113ea1a8.size] = params.objweapon;

      if(params.objweapon.hasalternate) {
        altweapon = params.objweapon getaltweapon();
        level.var_73d6fa41113ea1a8[level.var_73d6fa41113ea1a8.size] = altweapon;
      }
    }
  }
}

function private function_a8c9fe83f718e077() {
  if(!isPlayer(self)) {
    return;
  }

  weaponlist = self getweaponslistprimaries();
  var_5342f855fac69352 = int(0);

  foreach(weapon in weaponlist) {
    if(isweapon(weapon) && !weapon.isalternate) {
      pap_lvl = pack_a_punch::get_pap_level(weapon);
      rarity = namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(weapon);
      ammomod = ammo_mod::get_ammo_mod_name(weapon);

      if(pap_lvl >= 3 && rarity >= 4 && ammomod != "") {
        var_5342f855fac69352++;
      }
    }
  }

  if(var_5342f855fac69352 >= 3 && isarray(self.perks_active) && self.perks_active.size >= 8) {
    function_39299860f4a62121(#"hash_3b7cd73ecd7266ed");
  }
}

function function_bdcc5e9dfecd8a55(sparams) {
  if(!isPlayer(self)) {
    return;
  }

  waitframe();
  self.var_8ba28984e9b77eb8 = 1;
  var_ca33a9a5e94c4810 = 0;
  var_525400e9f597dfc9 = function_382d3c7f02ecfbe6();

  if(isweapon(sparams.objweapon)) {
    level.var_73d6fa41113ea1a8[level.var_73d6fa41113ea1a8.size] = sparams.objweapon;

    if(sparams.objweapon.hasalternate) {
      altweapon = sparams.objweapon getaltweapon();
      level.var_73d6fa41113ea1a8[level.var_73d6fa41113ea1a8.size] = altweapon;
    }

    if(!isDefined(self.var_6d1d06db345acd6e)) {
      self.var_6d1d06db345acd6e = [];
    }

    self.var_6d1d06db345acd6e[sparams.objweapon.var_1616e6fbba9a722d] = 1;

    if(self.var_6d1d06db345acd6e.size >= level.var_c94175b5e96b794c.size || self.var_6d1d06db345acd6e.size >= 37) {
      var_ca33a9a5e94c4810 = challenges::function_a23641f33e985edb(var_ca33a9a5e94c4810, var_525400e9f597dfc9[#"hash_802e17ea8d5c269d"]);
    }
  } else if(sparams.var_4e0aa9a7c35d4dce) {
    if(!isDefined(self.var_6d1d06db345acd6e)) {
      self.var_6d1d06db345acd6e = [];
    }

    self.var_6d1d06db345acd6e[getxhashasset(sparams.itembundle.ref)] = 1;

    if(self.var_6d1d06db345acd6e.size >= level.var_c94175b5e96b794c.size || self.var_6d1d06db345acd6e.size >= 37) {
      var_ca33a9a5e94c4810 = challenges::function_a23641f33e985edb(var_ca33a9a5e94c4810, var_525400e9f597dfc9[#"hash_802e17ea8d5c269d"]);
    }
  }

  var_30151b5e639c9482 = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"zm_purchase_source", #"magicbox"));
  buy_action = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"buy_action", #"buy"));

  if(isweapon(sparams.objweapon)) {
    rarity = namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(sparams.objweapon);
  }

  var_c138ce31d36e2211 = function_7f8b5a0febd331eb();
  currencytype = getxhash(sparams.currency);
  var_1518721ee86d9719 = challenges::function_a23641f33e985edb(0, var_c138ce31d36e2211[currencytype]);

  if(sparams.var_6691fe43150a092f && sparams.cost === 10) {
    var_ca33a9a5e94c4810 = challenges::function_a23641f33e985edb(var_ca33a9a5e94c4810, var_525400e9f597dfc9[#"hash_16dcd68e635c9cbe"]);
  }

  additionaleventparams = [];
  additionaleventparams[#"zm_rarity"] = rarity ?? 0;
  additionaleventparams[#"zm_purchase_source"] = var_30151b5e639c9482 ?? 0;
  additionaleventparams[#"zm_currency_type"] = var_1518721ee86d9719 ?? 0;
  additionaleventparams[#"zm_purchase_bitfield"] = var_ca33a9a5e94c4810 ?? 0;
  challenges::function_efec954cceb5599d(self, sparams.lootid, undefined, undefined, 1, sparams.cost, buy_action, additionaleventparams);
}

function function_9e54e5130f31aa82(params) {
  if(level.players.size > 1) {
    function_39299860f4a62121(#"magicbox_melee_share");
  }
}

function private function_9fb4d64326eadfda(params) {
  if(!isPlayer(self)) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"disconnect");
  waitframe();

  if(!self) {
    return;
  }

  self.var_c8b1851d6380bd28 = 1;
  var_1b697978a3640779 = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"zm_purchase_source", #"pack_a_punch"));
  buy_action = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"buy_action", #"buy"));
  var_1b697978a3640779 = function_252a237ad2d4f650(var_1b697978a3640779, params.model);
  lootid = 0;
  rarity = 0;

  if(isDefined(params.weapon)) {
    if(isweapon(params.weapon)) {
      rarity = params.rarity ?? namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(params.weapon) ?? 0;
      lootid = weapon::function_57559cfce1d2812d(params.weapon) ?? 0;
    }
  }

  var_c138ce31d36e2211 = function_7f8b5a0febd331eb();
  currencytype = getxhash(params.currency);
  var_1518721ee86d9719 = challenges::function_a23641f33e985edb(0, var_c138ce31d36e2211[currencytype]);
  additionaleventparams = [];
  additionaleventparams[#"zm_rarity"] = rarity ?? 0;
  additionaleventparams[#"zm_purchase_source"] = var_1b697978a3640779 ?? 0;
  additionaleventparams[#"zm_pap_level"] = params.var_951c89546ec50477 ?? 0;
  additionaleventparams[#"zm_currency_type"] = var_1518721ee86d9719 ?? 0;
  challenges::function_efec954cceb5599d(self, lootid, undefined, undefined, 1, params.cost, buy_action, additionaleventparams);
}

function function_252a237ad2d4f650(var_1b697978a3640779, model_name) {
  if(model_name && issubstr(model_name, "pluto")) {
    bit = ae_utility::function_2d1565a236387b2(#"zm_purchase_source", #"tessie_pack");

    if(isDefined(bit)) {
      var_1b697978a3640779 = challenges::function_a23641f33e985edb(var_1b697978a3640779, bit);
    }
  }

  return var_1b697978a3640779;
}

function private function_9f675ac37fb9cc33(params) {
  if(!isPlayer(self)) {
    return;
  }

  var_24f4060128be2b2f = params.var_101633ed971732ba getaltweapon();
  oldweapon = params.var_39044599845b54cf;
  var_7bdf08af13d4f1a9 = params.var_101633ed971732ba;
  self.var_b728f74baa7e0b47 = 1;

  if(isDefined(oldweapon)) {
    if(isDefined(var_7bdf08af13d4f1a9)) {
      params.objweapon = var_7bdf08af13d4f1a9;
      level thread function_704e55c96eef0c91(params);
    }

    if(isDefined(var_24f4060128be2b2f)) {
      params.objweapon = var_24f4060128be2b2f;
      level thread function_704e55c96eef0c91(params);
    }
  }

  var_285b99084d3252f0 = 0;
  aeeventname = #"zm_pack_a_punched_weapon";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  weaponlootid = 0;
  var_26ac81b0923da84d = oldweapon;
  var_49a734ae41b667b3 = challenges::getweaponclass(oldweapon) ?? 0;
  rarity = params.rarity ?? namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(oldweapon) ?? 0;
  var_59ace7b4f7c31dab = params.var_951c89546ec50477 ?? 0;

  if(isweapon(var_26ac81b0923da84d)) {
    weaponlootid = weapon::function_57559cfce1d2812d(var_26ac81b0923da84d);
  }

  eventparams = [];
  challenges::function_f4c306eea6673ab0(aeeventname, eventparams);
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"weapon_loot_id")] = weaponlootid;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"weapon_class_bitfield")] = var_49a734ae41b667b3;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_rarity")] = rarity;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_pap_level")] = var_59ace7b4f7c31dab;
  self function_2e45314624fdfdb8(aeeventid, eventparams);
  function_a8c9fe83f718e077();
}

function private function_704e55c96eef0c91(params) {
  var_da9895ad63747df9 = params.var_39044599845b54cf getaltweapon();
  player = params.player;

  if(arraycontains(level.var_78b06bc85775ee0, params.var_39044599845b54cf) || arraycontains(level.var_78b06bc85775ee0, var_da9895ad63747df9)) {
    level.var_78b06bc85775ee0[level.var_78b06bc85775ee0.size] = params.objweapon;
    return;
  }

  if(arraycontains(level.var_73d6fa41113ea1a8, params.var_39044599845b54cf) || arraycontains(level.var_73d6fa41113ea1a8, var_da9895ad63747df9)) {
    level.var_73d6fa41113ea1a8[level.var_73d6fa41113ea1a8.size] = params.objweapon;
    return;
  }

  if(isarray(player.var_bfe6c18bf28d5d06)) {
    if(player weapon::function_d57c5d3783f44042(params.var_39044599845b54cf) || arraycontains(player.var_bfe6c18bf28d5d06, params.var_39044599845b54cf) || arraycontains(player.var_bfe6c18bf28d5d06, var_da9895ad63747df9)) {
      player.var_bfe6c18bf28d5d06[player.var_bfe6c18bf28d5d06.size] = params.objweapon;
    }
  }
}

function private function_c539cf5c6db3329b(params) {
  if(!isPlayer(self)) {
    return;
  }

  var_30151b5e639c9482 = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"zm_purchase_source", #"perk_machine"));
  buy_action = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"buy_action", #"buy"));
  lootid = loot::getlootidfromref(params.perkref) ?? 0;
  cost = params.cost ?? 0;
  var_c138ce31d36e2211 = function_7f8b5a0febd331eb();
  currencytype = getxhash(params.currency);
  var_1518721ee86d9719 = challenges::function_a23641f33e985edb(0, var_c138ce31d36e2211[currencytype]);
  additionaleventparams = [];
  additionaleventparams[#"zm_purchase_source"] = var_30151b5e639c9482 ?? 0;
  additionaleventparams[#"zm_currency_type"] = var_1518721ee86d9719 ?? 0;
  challenges::function_efec954cceb5599d(self, lootid, undefined, undefined, 1, cost, buy_action, additionaleventparams);
  self.var_8ba28984e9b77eb8 = 1;
  self.var_ef61cba7fbdff827 = 1;
}

function private function_239aa0ccfc3b16c0(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.str_powerup)) {
    return;
  }

  aeeventname = #"zm_power_up_pickup";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  powerup = params.str_powerup;
  var_d9fe77d870af7ee1 = function_9da34a48981e280c();
  var_21fa4a654998f4ea = 0;
  var_21fa4a654998f4ea = challenges::function_a23641f33e985edb(var_21fa4a654998f4ea, var_d9fe77d870af7ee1[getxhash(params.str_powerup)] ?? 0);
  var_91998106239b9c2c = function_4de082d6f8a9089();

  if(!isDefined(params.powerup_source)) {
    params.powerup_source = "drop";
  }

  source_name = getxhash(params.powerup_source);
  powerup_source = 0;
  powerup_source = challenges::function_a23641f33e985edb(powerup_source, var_91998106239b9c2c[source_name] ?? 0);

  if(params.powerup_source == "gobblegum") {
    self.var_5940e8eafaf36688 = 1;
  }

  var_1ba6aac9d041823c = currency::get_currency_amount(#"essence") ?? 0;
  eventparams = [];
  challenges::function_f4c306eea6673ab0(aeeventname, eventparams);
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_powerup_bitfield")] = var_21fa4a654998f4ea;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_powerup_source_bitfield")] = powerup_source;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_essence_amount")] = var_1ba6aac9d041823c;
  self function_2e45314624fdfdb8(aeeventid, eventparams);

  if(params.str_powerup == "free_perk") {
    function_5f8e5f3037fa760f(aeeventid, eventparams);
  }
}

function private function_5f8e5f3037fa760f(aeeventid, eventparams) {
  foreach(player in level.players) {
    if(isPlayer(player) && self != player) {
      player function_2e45314624fdfdb8(aeeventid, eventparams);
    }
  }
}

function private function_3f09835c08b09733(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(params.ref == "insta_kill") {
    self.var_5940e8eafaf36688 = undefined;
  }

  aeeventname = #"zm_power_up_instakill_end";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  eventparams = [];
  challenges::function_f4c306eea6673ab0(aeeventname, eventparams);
  self function_2e45314624fdfdb8(aeeventid, eventparams);
}

function private function_807b1cffbacdf0a1(params) {
  foreach(player in level.players) {
    if(!isPlayer(player)) {
      continue;
    }

    roundnumber = params.roundnumber;

    if(!zone_manager::function_215a1f8a5989e55f("zone_safehouse_exterior") && roundnumber >= 30) {
      level.var_c37dcd11f92ca540 = 1;
    }

    eventname = #"zm_round_completed";
    eventid = ae_utility::function_8645a430dc4bffb9(eventname);

    if(!isDefined(eventid)) {
      return;
    }

    var_57eaa35157351a84 = 0;
    var_defcdf3c93bbae4a = function_53fb55561443adaf();
    var_57eaa35157351a84 = function_29e7744e27b957ee(player, var_57eaa35157351a84, var_defcdf3c93bbae4a);
    team_size = level.players.size;
    var_fe328dca487c661d = function_5c7437ecf44bc3();
    eventparams = [];
    challenges::function_f4c306eea6673ab0(eventname, eventparams);
    eventparams[ae_utility::function_70b8bc68f3d8031e(eventname, #"zm_round_bitfield")] = var_57eaa35157351a84;
    eventparams[ae_utility::function_70b8bc68f3d8031e(eventname, #"zm_round_number")] = roundnumber;
    eventparams[ae_utility::function_70b8bc68f3d8031e(eventname, #"team_size")] = team_size;
    eventparams[ae_utility::function_70b8bc68f3d8031e(eventname, #"zm_relic_tier")] = level.var_7b4a8d359bf67f40;
    eventparams[ae_utility::function_70b8bc68f3d8031e(eventname, #"zm_map_name")] = var_fe328dca487c661d;

    if(game_utility::function_21211f3255f8ea58() && isDefined(level.poiname)) {
      var_8fcd95ce6e82af4b = 0;
      var_15622187c60344f1 = function_996564cd0853c418();
      var_8fcd95ce6e82af4b = challenges::function_a23641f33e985edb(var_8fcd95ce6e82af4b, var_15622187c60344f1[getxhash(level.poiname)]);
      eventparams[ae_utility::function_70b8bc68f3d8031e(eventname, #"zm_survival_poi")] = var_8fcd95ce6e82af4b;
    }

    player function_2e45314624fdfdb8(eventid, eventparams);
    challenges::function_21b5f21603591966(player);
  }

  level.var_71d163e3f8f5b14f = undefined;
}

function private function_c044e69f57984f00(params) {
  foreach(player in level.players) {
    if(!isPlayer(player)) {
      continue;
    }

    aeeventname = #"zm_round_start";
    aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
    roundnumber = params.roundnumber;
    var_1ba6aac9d041823c = player currency::get_currency_amount(#"essence") ?? 0;
    var_77f4c3219608aa4 = level.var_4a38700181272d10;
    var_fe328dca487c661d = 0;

    if(isDefined(level.mapname)) {
      map_name = getxhash(level.mapname);
      var_b7047ee1b7352a20 = function_4e695aee1675ae93();
      var_fe328dca487c661d = challenges::function_a23641f33e985edb(0, var_b7047ee1b7352a20[map_name]);
    }

    var_afe573a70491728 = function_bc811eafc788dd35();
    var_4436673616e1e61f = 0;
    var_4436673616e1e61f = function_2fa89a888c84750c(player, var_4436673616e1e61f, var_afe573a70491728);
    var_917e9352cd43c0dc = function_de8dd95bf4f43af();
    eventparams = [];
    challenges::function_f4c306eea6673ab0(aeeventname, eventparams);
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_round_number")] = roundnumber;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_essence_amount")] = var_1ba6aac9d041823c;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_rampage_consecutive_rounds")] = var_77f4c3219608aa4;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_round_bitfield")] = var_4436673616e1e61f;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_doors_bought")] = player.var_dca93285457bf509 ?? 0;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_map_name")] = var_fe328dca487c661d ?? 0;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_relics_active_bitfield")] = var_917e9352cd43c0dc;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_relic_tier")] = level.var_7b4a8d359bf67f40;
    player function_2e45314624fdfdb8(aeeventid, eventparams);
  }
}

function private function_2fa89a888c84750c(player, var_4436673616e1e61f, var_afe573a70491728) {
  if(player.var_79944c65fa2e5812) {
    var_4436673616e1e61f = challenges::function_a23641f33e985edb(var_4436673616e1e61f, var_afe573a70491728[#"was_frozen"]);
  }

  if(!player.var_1a750b53551a95c3) {
    var_4436673616e1e61f = challenges::function_a23641f33e985edb(var_4436673616e1e61f, var_afe573a70491728[#"hash_25db9d7573e5e3bf"]);
  }

  if(!player.var_8ba28984e9b77eb8) {
    var_4436673616e1e61f = challenges::function_a23641f33e985edb(var_4436673616e1e61f, var_afe573a70491728[#"hash_efa7699c5e0ba053"]);
  }

  if(!player.var_bf28468f33958718) {
    var_4436673616e1e61f = challenges::function_a23641f33e985edb(var_4436673616e1e61f, var_afe573a70491728[#"never_downed"]);
  }

  if(!player.var_b8e6a8c9bfecb39) {
    if(level.var_98490f0292873839) {
      var_4436673616e1e61f = challenges::function_a23641f33e985edb(var_4436673616e1e61f, var_afe573a70491728[#"hash_39bbd352b0711afd"]);
    }
  }

  if(!level.var_1ef53da1fb9bf43d) {
    var_4436673616e1e61f = challenges::function_a23641f33e985edb(var_4436673616e1e61f, var_afe573a70491728[#"no_doorbuys_opened"]);
  }

  if(!player.var_998090d04c25480b) {
    var_4436673616e1e61f = challenges::function_a23641f33e985edb(var_4436673616e1e61f, var_afe573a70491728[#"hash_25e909303a59d8a0"]);
  }

  if(!player.var_f3bec54b0f7c7f42) {
    var_4436673616e1e61f = challenges::function_a23641f33e985edb(var_4436673616e1e61f, var_afe573a70491728[#"hash_51d929a6bc477559"]);
  }

  if(level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
    var_4436673616e1e61f = challenges::function_a23641f33e985edb(var_4436673616e1e61f, var_afe573a70491728[#"hash_7e6473ab6bf6f1fe"]);
  }

  if(level.var_98490f0292873839) {
    if(player.var_fd11612ab6b01a53) {
      if(!isDefined(player.var_8d495fa9f3ccdb1)) {
        player.var_8d495fa9f3ccdb1 = int(0);
      }

      player.var_8d495fa9f3ccdb1++;

      if(player.var_8d495fa9f3ccdb1 == 5) {
        var_4436673616e1e61f = challenges::function_a23641f33e985edb(var_4436673616e1e61f, var_afe573a70491728[#"hash_5af92d0965e172b9"]);
      }
    }
  }

  return var_4436673616e1e61f;
}

function private function_29e7744e27b957ee(player, var_8e2022e2c9ca4d35, var_b2a88f77c966be46) {
  if(player.var_79944c65fa2e5812) {
    var_8e2022e2c9ca4d35 = challenges::function_a23641f33e985edb(var_8e2022e2c9ca4d35, var_b2a88f77c966be46[#"was_frozen"]);
  }

  if(!isDefined(level.var_71d163e3f8f5b14f)) {
    var_8e2022e2c9ca4d35 = challenges::function_a23641f33e985edb(var_8e2022e2c9ca4d35, var_b2a88f77c966be46[#"hash_a7a59d75caaf58fa"]);
  }

  if(!player.var_f3bec54b0f7c7f42) {
    var_8e2022e2c9ca4d35 = challenges::function_a23641f33e985edb(var_8e2022e2c9ca4d35, var_b2a88f77c966be46[#"hash_51d929a6bc477559"]);
  }

  if(!player.var_c8b1851d6380bd28) {
    var_8e2022e2c9ca4d35 = challenges::function_a23641f33e985edb(var_8e2022e2c9ca4d35, var_b2a88f77c966be46[#"hash_7a4e6dfddc99401d"]);
  }

  if(!player.var_ef61cba7fbdff827) {
    var_8e2022e2c9ca4d35 = challenges::function_a23641f33e985edb(var_8e2022e2c9ca4d35, var_b2a88f77c966be46[#"hash_8f576fcf4ee3db88"]);
  }

  if(!player.var_998090d04c25480b) {
    var_8e2022e2c9ca4d35 = challenges::function_a23641f33e985edb(var_8e2022e2c9ca4d35, var_b2a88f77c966be46[#"hash_25e909303a59d8a0"]);
  }

  if(!player.var_b728f74baa7e0b47) {
    var_8e2022e2c9ca4d35 = challenges::function_a23641f33e985edb(var_8e2022e2c9ca4d35, var_b2a88f77c966be46[#"hash_40bc34d46eeefe4b"]);
  }

  if(level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
    var_8e2022e2c9ca4d35 = challenges::function_a23641f33e985edb(var_8e2022e2c9ca4d35, var_b2a88f77c966be46[#"hash_7e6473ab6bf6f1fe"]);
  }

  if(!level.var_1ef53da1fb9bf43d) {
    var_8e2022e2c9ca4d35 = challenges::function_a23641f33e985edb(var_8e2022e2c9ca4d35, var_b2a88f77c966be46[#"no_doorbuys_opened"]);
  }

  if(level.var_c37dcd11f92ca540) {
    var_8e2022e2c9ca4d35 = challenges::function_a23641f33e985edb(var_8e2022e2c9ca4d35, var_b2a88f77c966be46[#"hash_e712874f2a4d1e3b"]);
  }

  return var_8e2022e2c9ca4d35;
}

function function_fc27a0b9674db4d5() {
  if(!isPlayer(self)) {
    return;
  }
}

function loot_crystal_destroyed(sparams) {}

function private function_d138191ce239a10b(params) {
  var_957e9d25e3f9e03 = params.var_957e9d25e3f9e03 ?? level.players;

  foreach(player in var_957e9d25e3f9e03) {
    if(!isPlayer(player)) {
      continue;
    }

    aeeventname = #"zm_exfil";
    aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
    roundnumber = level.var_6781718da4f78d1c.roundnumber ?? 0;
    var_1ba6aac9d041823c = player currency::get_currency_amount(#"essence") ?? 0;
    eventparams = [];
    challenges::function_f4c306eea6673ab0(aeeventname, eventparams);
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"essence_extracted")] = var_1ba6aac9d041823c;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_round_number")] = roundnumber;
    player function_2e45314624fdfdb8(aeeventid, eventparams);
  }
}

function function_71dd86fcdbbdd5ef(player, eventparams = []) {
  if(utility::issharedfuncdefined(#"zombie_challenges", #"hash_25e2d68792d7b86a")) {
    var_cfa6cdca214a31be = utility::callsharedfunc(#"zombie_challenges", #"hash_25e2d68792d7b86a");
  }

  eventparams[#"zm_essence_collected"] = player.var_261e247f6094462;
  eventparams[#"zm_map_name"] = var_cfa6cdca214a31be;
  eventparams[#"zm_round_number"] = level.var_6781718da4f78d1c.roundnumber;
  return eventparams;
}

function private function_f11dd746392bbbbf(var_e5cfb22425ef049c) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(self.var_8d1d0d504c72cca3)) {
    return;
  }

  var_ca3c6e63d9865d12 = level function_b42a6901df822ab();

  foreach(name, var_6616340f3419ea2d in self.var_8d1d0d504c72cca3) {
    if(isDefined(name)) {
      var_2f16113990727c5a = getxhash(name);

      if(isDefined(var_ca3c6e63d9865d12[var_2f16113990727c5a])) {
        var_e5cfb22425ef049c = challenges::function_a23641f33e985edb(var_e5cfb22425ef049c, var_ca3c6e63d9865d12[var_2f16113990727c5a]);
      }

      continue;
    }

    assertmsg("<dev string:xeb>");
  }

  return var_e5cfb22425ef049c;
}

function function_c67ef634ef9b96d3(params) {
  if(!isPlayer(params.player)) {
    return;
  }

  if(params.var_21a2c50f743c2799 == "critical" && params.rapidkill_count == 25) {
    var_e5cfb22425ef049c = 0;
    var_e5cfb22425ef049c = params.player function_f11dd746392bbbbf(var_e5cfb22425ef049c);
    additionaleventparams[#"zm_gobblegum_bitfield"] = var_e5cfb22425ef049c ?? 0;
    params.player function_8c4b87e9914a3388(#"hash_ae92f2c04afbddc5", additionaleventparams);
  }

  if(params.var_21a2c50f743c2799 == "critical" && params.rapidkill_count >= 25) {
    params.player.var_410da1ddd36f0142 = 1;
  }
}

function private function_f679c2f26700e62e(params) {
  if(!isDefined(params.var_21a2c50f743c2799)) {
    return;
  }

  if(params.rapidkill_count < 5) {
    return;
  }

  var_1fca3c4a5462d810 = spawnStruct();

  if(!isDefined(level.zombieChallengesMultiKill_throttle)) {
    level.zombieChallengesMultiKill_throttle = throttle::throttle_initialize("zombieChallengesMultiKill_throttle", 1);
  }

  level throttle::throttle_wait_in_queue(level.zombieChallengesMultiKill_throttle, var_1fca3c4a5462d810);

  if(!isPlayer(self)) {
    return;
  }

  var_17e247477cb2b639 = function_9d53d6dbb6ca3b97();
  var_fcdc40faddc82496 = function_a4617805bca49724();
  var_554902ddd7a0e36c = params.var_21a2c50f743c2799;
  var_554902ddd7a0e36c = getxhash(params.var_21a2c50f743c2799);
  var_6b3a524051a04fcd = 0;
  var_412d10e75a0490fb = 0;
  round_number = level.var_6781718da4f78d1c.roundnumber ?? 0;

  if(isDefined(var_17e247477cb2b639[var_554902ddd7a0e36c])) {
    var_6b3a524051a04fcd = challenges::function_a23641f33e985edb(var_6b3a524051a04fcd, var_17e247477cb2b639[var_554902ddd7a0e36c]);
  } else if(isDefined(var_fcdc40faddc82496[var_554902ddd7a0e36c])) {
    var_412d10e75a0490fb = challenges::function_a23641f33e985edb(var_412d10e75a0490fb, var_fcdc40faddc82496[var_554902ddd7a0e36c]);
  } else {
    println("<dev string:x11f>" + getxhashsourcename(var_554902ddd7a0e36c) + "<dev string:x134>");
    return;
  }

  weaponlootid = 0;
  var_49a734ae41b667b3 = 0;
  rarity = 0;

  if(isweapon(params.var_62a29b648adb460d)) {
    weaponlootid = challenges::getweaponlootid(params.var_62a29b648adb460d, params.var_62a29b648adb460d.basename);

    if(!isDefined(weaponlootid)) {
      weaponlootid = 0;
    }

    if(weaponlootid == 0) {
      equipmentweaponname = challenges::function_ff0a3bbd357d5501(params.var_62a29b648adb460d);
      equipmentstruct = level.equipment.table[equipmentweaponname];

      if(isDefined(equipmentstruct)) {
        weaponlootid = loot::getlootidfromref(equipmentstruct.ref);
      }

      if(weaponlootid == 0 && isDefined(equipmentweaponname)) {
        var_8a5f18011c5f8ab0 = "super_" + equipmentweaponname;
        weaponlootid = loot::getlootidfromref(var_8a5f18011c5f8ab0);
      }
    }

    if(isDefined(weaponlootid) && weaponlootid != 0) {
      weaponref = loot::function_f54ecb89dfab8e8c(weaponlootid);
      assetname = weapon::getweaponassetname(weaponref);
      var_49a734ae41b667b3 = 0;

      if(isDefined(assetname)) {
        weapon = makeweapon(assetname);
        var_49a734ae41b667b3 = 0;

        if(weapon.var_1616e6fbba9a722d != % "none") {
          var_49a734ae41b667b3 = challenges::getweaponclass(weapon) ?? 0;
        }
      }
    }

    if(isPlayer(self)) {
      rarity = namespace_9d8e359c3b1041e5::getplayerweaponraritysharedfunc(params.var_62a29b648adb460d);
    }
  }

  var_e5cfb22425ef049c = 0;
  var_e5cfb22425ef049c = function_f11dd746392bbbbf(var_e5cfb22425ef049c);
  additionaleventparams = [];
  additionaleventparams[#"zm_rarity"] = rarity ?? 0;
  additionaleventparams[#"zm_multikill_type_bitfield"] = var_6b3a524051a04fcd;
  additionaleventparams[#"zm_augments"] = var_412d10e75a0490fb ?? 0;
  additionaleventparams[#"zm_round_number"] = round_number ?? 0;
  additionaleventparams[#"weapon_class_bitfield"] = var_49a734ae41b667b3 ?? 0;
  additionaleventparams[#"zm_gobblegum_bitfield"] = var_e5cfb22425ef049c ?? 0;
  additionaleventparams[#"weapon_loot_id"] = weaponlootid;
  challenges::function_28e766b836fbfc46(self, 0, params.rapidkill_count, additionaleventparams);
}

function private function_e15a297978fd0e62(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.var_ffc1674def575bfa)) {
    return;
  }

  aeeventname = #"zm_perk_gain";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  lootid = loot::getlootidfromref(params.var_ffc1674def575bfa);
  round_number = level.var_6781718da4f78d1c.roundnumber ?? 0;
  eventparams = [];
  challenges::function_f4c306eea6673ab0(aeeventname, eventparams);
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"loot_id")] = lootid ?? 0;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_consecutive_perks")] = self.perks_active.size ?? 0;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_round_number")] = round_number;
  self function_2e45314624fdfdb8(aeeventid, eventparams);
  function_a8c9fe83f718e077();
  self.var_998090d04c25480b = 1;
}

function private function_2d91ac6a98189679(params) {
  if(!isPlayer(self)) {
    return;
  }

  var_30151b5e639c9482 = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"zm_purchase_source", #"doorbuy"));
  buy_action = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"buy_action", #"buy"));
  lootid = 0;
  cost = params.cost ?? 0;
  var_c138ce31d36e2211 = function_7f8b5a0febd331eb();
  currencytype = getxhash(params.currency);
  var_1518721ee86d9719 = challenges::function_a23641f33e985edb(0, var_c138ce31d36e2211[currencytype]);
  additionaleventparams = [];
  additionaleventparams[#"zm_purchase_source"] = var_30151b5e639c9482 ?? 0;
  additionaleventparams[#"zm_currency_type"] = var_1518721ee86d9719 ?? 0;
  challenges::function_efec954cceb5599d(self, lootid, undefined, undefined, 1, cost, buy_action, additionaleventparams);
}

function private function_d2f4b465ee4f4d0f(params) {
  if(!isPlayer(self)) {
    return;
  }

  var_30151b5e639c9482 = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"zm_purchase_source", #"armor_wallbuy"));
  buy_action = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"buy_action", #"buy"));
  lootid = 0;
  cost = params.cost ?? 0;
  var_c138ce31d36e2211 = function_7f8b5a0febd331eb();
  currencytype = getxhash(params.currency);
  var_1518721ee86d9719 = challenges::function_a23641f33e985edb(0, var_c138ce31d36e2211[currencytype]);
  additionaleventparams = [];
  additionaleventparams[#"zm_rarity"] = params.var_8700ddf7cce34e8 ?? 0;
  additionaleventparams[#"zm_purchase_source"] = var_30151b5e639c9482 ?? 0;
  additionaleventparams[#"zm_currency_type"] = var_1518721ee86d9719 ?? 0;
  challenges::function_efec954cceb5599d(self, lootid, undefined, undefined, 1, cost, buy_action, additionaleventparams);
}

function private function_63cb1b56d737b4ce(params) {
  if(!isPlayer(self)) {
    return;
  }

  var_30151b5e639c9482 = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"zm_purchase_source", #"crafting_table"));
  buy_action = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"buy_action", #"buy"));
  lootid = 0;
  cost = params.cost ?? 0;
  var_c138ce31d36e2211 = function_7f8b5a0febd331eb();
  currencytype = getxhash(params.currency);
  var_1518721ee86d9719 = challenges::function_a23641f33e985edb(0, var_c138ce31d36e2211[currencytype]);

  if(isweapon(params.weapon)) {
    lootid = weapon::function_57559cfce1d2812d(params.weapon);
  } else if(isDefined(params.item.itemref)) {
    lootid = loot::getlootidfromref(params.item.itemref);
  }

  additionaleventparams = [];
  additionaleventparams[#"zm_rarity"] = params.rarity ?? 0;
  additionaleventparams[#"zm_purchase_source"] = var_30151b5e639c9482 ?? 0;
  additionaleventparams[#"zm_currency_type"] = var_1518721ee86d9719 ?? 0;
  challenges::function_efec954cceb5599d(self, lootid, undefined, undefined, 1, cost, buy_action, additionaleventparams);
}

function private function_79b4c95960d83f1(params) {
  if(!isPlayer(self)) {
    return;
  }

  var_30151b5e639c9482 = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"zm_purchase_source", #"arsenal"));
  buy_action = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"buy_action", #"buy"));
  lootid = 0;
  cost = params.cost ?? 0;
  var_c138ce31d36e2211 = function_7f8b5a0febd331eb();
  currencytype = getxhash(params.currency);
  var_1518721ee86d9719 = challenges::function_a23641f33e985edb(0, var_c138ce31d36e2211[currencytype]);

  if(isweapon(params.weapon)) {
    lootid = weapon::function_57559cfce1d2812d(params.weapon);
  } else if(isDefined(params.item)) {
    lootid = loot::getlootidfromref(params.item);
  }

  additionaleventparams = [];
  additionaleventparams[#"zm_rarity"] = params.rarity ?? 0;
  additionaleventparams[#"zm_purchase_source"] = var_30151b5e639c9482 ?? 0;
  additionaleventparams[#"zm_currency_type"] = var_1518721ee86d9719 ?? 0;
  challenges::function_efec954cceb5599d(self, lootid, undefined, undefined, 1, cost, buy_action, additionaleventparams);
}

function private function_63497fd598c9c232(params) {
  if(!isPlayer(self)) {
    return;
  }

  var_30151b5e639c9482 = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"zm_purchase_source", #"hash_366eb1c988903443"));
  buy_action = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"buy_action", #"buy"));
  lootid = 0;
  cost = params.cost ?? 0;
  var_c138ce31d36e2211 = function_7f8b5a0febd331eb();
  currencytype = getxhash(params.currency);
  var_1518721ee86d9719 = challenges::function_a23641f33e985edb(0, var_c138ce31d36e2211[currencytype]);

  if(isDefined(params.var_1344b6c6ccd6e526)) {
    if(params.var_1344b6c6ccd6e526.type == "item" && params.var_1344b6c6ccd6e526.var_827e6c420604dd2) {
      lootid = common_item::function_b01955b20c77371d(params.var_1344b6c6ccd6e526.var_827e6c420604dd2);
    }
  }

  additionaleventparams = [];
  additionaleventparams[#"zm_purchase_source"] = var_30151b5e639c9482 ?? 0;
  additionaleventparams[#"zm_currency_type"] = var_1518721ee86d9719 ?? 0;
  challenges::function_efec954cceb5599d(self, lootid, undefined, undefined, 1, cost, buy_action, additionaleventparams);
}

function private function_901eabfdc9577bb6(params) {
  if(!isPlayer(self)) {
    return;
  }

  aeeventname = #"hash_f743625c92c548a3";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  var_1f2c0e75481f12a4 = function_5c7437ecf44bc3();
  eventparams = [];
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"playlist_id")] = getplaylistid();
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_rarity")] = params.rarity;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_map_name")] = var_1f2c0e75481f12a4;
  self function_2e45314624fdfdb8(aeeventid, eventparams);
}

function private function_44c1b7c7fc44c6ad(params) {
  thread function_901eabfdc9577bb6(params);
  function_a8c9fe83f718e077();
}

function private function_4fc593c58798bebd(params) {
  if(!isDefined(params.questname)) {
    return;
  }

  if(params.var_b109f2cfa7459e97 && utility::flag("mq_complete_on_load")) {
    return;
  }

  level endon(#"game_ended");
  wait 1;
  a_players = params.var_be82617e5e8087bd ?? level.players;

  foreach(player in a_players) {
    if(!isPlayer(player)) {
      return;
    }

    var_bddb08d06fd14b82 = function_77862a3ac198ca62();
    var_dc0bac267ec0b6dc = challenges::function_a23641f33e985edb(0, var_bddb08d06fd14b82[params.questname]);
    var_dc0bac267ec0b6dc = player function_77e189e77dddccc6(var_dc0bac267ec0b6dc, params);
    var_7f59740e1d828d3e = function_e5f7d63b6e91046d();

    if(getmatchrulesdata("zmData", "useModeRulesZombieSnacks")) {
      var_488f6962b039e568 = challenges::function_a23641f33e985edb(0, var_7f59740e1d828d3e[#"hash_2db6418a72d47cd0"]);
    }

    if(getmatchrulesdata("zmData", "useModeChallengeVersion")) {
      var_488f6962b039e568 = challenges::function_a23641f33e985edb(0, var_7f59740e1d828d3e[#"hash_59ea62cf052daf65"]);
    }

    var_1f2c0e75481f12a4 = function_5c7437ecf44bc3();
    var_917e9352cd43c0dc = function_de8dd95bf4f43af();
    timestamp = player.pers["telemetry"].var_53b694fabbb2a7f ?? params.timestamp;
    aeeventname = #"zm_quest_complete";
    aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
    roundnumber = level.var_6781718da4f78d1c.roundnumber ?? 0;
    team_size = level.players.size;
    operatorlootid = player challenges::function_6a3bd1af73a5a390();
    eventparams = [];
    challenges::function_f4c306eea6673ab0(aeeventname, eventparams);
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"timestamp_ms")] = timestamp ?? 0;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_quest_bitfield")] = var_dc0bac267ec0b6dc ?? 0;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"score")] = params.score ?? 0;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_round_number")] = roundnumber;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_gametype_mrules")] = var_488f6962b039e568;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_map_name")] = var_1f2c0e75481f12a4;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_relics_active_bitfield")] = var_917e9352cd43c0dc;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_relic_tier")] = level.var_7b4a8d359bf67f40;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"team_size")] = team_size;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"operator_id")] = operatorlootid;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_5ee126c936835014")] = level.var_ce5e5942087ede11.size;
    player function_2e45314624fdfdb8(aeeventid, eventparams);
  }
}

function private function_77e189e77dddccc6(var_dc0bac267ec0b6dc = 0, params) {
  var_bddb08d06fd14b82 = function_77862a3ac198ca62();

  if(self.var_6323ff254aa88129 > 0) {
    var_dc0bac267ec0b6dc = challenges::function_a23641f33e985edb(var_dc0bac267ec0b6dc, var_bddb08d06fd14b82[#"hash_386c8969bdff903a"]);
  }

  if(utility::ent_flag("player_has_finished_rcxd_racing") && !self.var_d6f653dbf5426557) {
    var_dc0bac267ec0b6dc = challenges::function_a23641f33e985edb(var_dc0bac267ec0b6dc, var_bddb08d06fd14b82[#"hash_4bfb1e1d1b7518e2"]);
    self.var_d6f653dbf5426557 = 1;
  }

  if(params.var_b109f2cfa7459e97 && isDefined(var_bddb08d06fd14b82[#"hash_f538a27ae3e4064a"])) {
    var_dc0bac267ec0b6dc = challenges::function_a23641f33e985edb(var_dc0bac267ec0b6dc, var_bddb08d06fd14b82[#"hash_f538a27ae3e4064a"]);
  }

  if(level.timetravel) {
    if(!isDefined(level.var_cea2fe0ea477724a)) {
      level.var_cea2fe0ea477724a = 0;
    }

    if(level.var_cea2fe0ea477724a <= 1) {
      var_dc0bac267ec0b6dc = challenges::function_a23641f33e985edb(var_dc0bac267ec0b6dc, var_bddb08d06fd14b82[#"hash_429e3b403a0d6aad"]);
    }
  }

  return var_dc0bac267ec0b6dc;
}

function private function_af7d3364b83e2d2d(params) {
  if(!isPlayer(self)) {
    return;
  }

  function_39299860f4a62121(#"hash_342f380b82a1456a");
}

function function_37e122b643059d9(var_1d326eaf2cb0b19f, var_be82617e5e8087bd) {
  if(!isxhash(var_1d326eaf2cb0b19f)) {
    assertmsg("<dev string:x15d>");
    return;
  }

  params = {
    #event: #"zm_sq_quest_complete", #var_be82617e5e8087bd: var_be82617e5e8087bd ?? level.players, #questname: var_1d326eaf2cb0b19f, #timestamp: gettime()
  };
  level callback::callback(#"hash_6c71d319dc089c27", params);
  level callback::callback("zm_sq_quest_complete", params);
}

function function_418c0f0bce7d095b(var_1d326eaf2cb0b19f, var_be82617e5e8087bd) {
  if(!isxhash(var_1d326eaf2cb0b19f)) {
    assertmsg("<dev string:x15d>");
    return;
  }

  params = {
    #event: #"zm_mq_quest_complete", #var_be82617e5e8087bd: var_be82617e5e8087bd ?? level.players, #var_b109f2cfa7459e97: 1, #questname: var_1d326eaf2cb0b19f, #timestamp: gettime()
  };
  level callback::callback(#"zm_mq_quest_complete", params);
  level callback::callback(#"hash_6c71d319dc089c27", params);
}

function function_a482047f6afd7f23(var_1d326eaf2cb0b19f, var_be82617e5e8087bd) {
  if(!isxhash(var_1d326eaf2cb0b19f)) {
    assertmsg("<dev string:x15d>");
    return;
  }

  params = {
    #event: #"hash_7a32172d9106caeb", #var_be82617e5e8087bd: var_be82617e5e8087bd ?? level.players, #questname: var_1d326eaf2cb0b19f, #timestamp: gettime()
  };
  level callback::callback(#"hash_6c71d319dc089c27", params);
  level callback::callback("zm_super_ee_quest_complete", params);
}

function function_19ce2b86e77773b7(var_1d326eaf2cb0b19f, var_be82617e5e8087bd) {
  if(!isxhash(var_1d326eaf2cb0b19f)) {
    assertmsg("<dev string:x15d>");
    return;
  }

  params = {
    #event: #"hash_4e0c5e5e46ea8fef", #var_be82617e5e8087bd: var_be82617e5e8087bd ?? level.players, #questname: var_1d326eaf2cb0b19f, #timestamp: gettime()
  };
  level callback::callback(#"hash_6c71d319dc089c27", params);
  level callback::callback("zm_ee_quest_complete", params);
}

function private function_9e1ba07ffb3d264d(params) {
  trial_result = 0;
  result = level utility::function_61754ffd8e0a4959(5, "trial_result");

  if(result["message"] != "timeout" && isDefined(result[0])) {
    trial_result = result[0];
  }

  foreach(player in level.players) {
    if(!isPlayer(player)) {
      return;
    }

    var_94e03bab50cd7cb2 = params.var_7c00f823b7c297d4;
    var_f134887ca9630c29 = params.var_f134887ca9630c29;
    aeeventname = #"zm_trial_end";
    aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
    var_b7d1de47cbb818b3 = 0;
    var_b7d1de47cbb818b3 = function_a310958d5265bb26(var_b7d1de47cbb818b3, params.var_c2afe1a671205584);
    reward_level = trial_result;
    eventparams = [];
    challenges::function_f4c306eea6673ab0(aeeventname, eventparams);
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"value")] = var_94e03bab50cd7cb2 ?? 0;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"completed")] = var_f134887ca9630c29;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_e576037392c126c0")] = var_b7d1de47cbb818b3;
    eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"hash_525b4303e8019ae2")] = reward_level;
    player function_2e45314624fdfdb8(aeeventid, eventparams);
  }
}

function function_a310958d5265bb26(var_b7d1de47cbb818b3, var_51f10bc7cd4273c) {
  var_ab8e9fd832a5670b = function_843f8b4c377ef508();

  if(isDefined(var_ab8e9fd832a5670b[var_51f10bc7cd4273c])) {
    var_b7d1de47cbb818b3 = challenges::function_a23641f33e985edb(var_b7d1de47cbb818b3, var_ab8e9fd832a5670b[var_51f10bc7cd4273c]);
  }

  return var_b7d1de47cbb818b3;
}

function private function_41194474b3eaeaf3(params) {
  var_421961f0ecaecd92 = utility::getsharedfunc(#"intel", #"hash_e95998f599062eec");

  if(!var_421961f0ecaecd92) {
    script::demoforcesre("No shared function defined for sending 'collected Zombie Intel' AE Event, this event will be dropped!");
    return;
  }

  if(!isPlayer(self)) {
    return;
  }

  [[var_421961f0ecaecd92]](self, params);
}

function private on_essence_gained(params) {
  var_1cfbd626ab5d25a7 = #"none";
  currency_type = #"none";

  if(!isDefined(self.var_7fa66e4f618737f3)) {
    self.var_7fa66e4f618737f3 = 0;
  }

  self.var_7fa66e4f618737f3 += params.points;

  if(self.var_7fa66e4f618737f3 >= 50000) {
    self.var_7fa66e4f618737f3 -= 50000;
    var_1cfbd626ab5d25a7 = #"hash_937f899d919a161f";
    currency_type = #"essence";
    function_33c62d6e2cb6253c(var_1cfbd626ab5d25a7, currency_type);
  }

  if(self.var_ba9fb2cbfdff1497 && self.var_4d9aa99d337cc8b9) {
    if(!isDefined(self.var_955aea0d916a87f7)) {
      self.var_955aea0d916a87f7 = int(0);
    }

    self.var_955aea0d916a87f7 += params.points;

    if(self.var_955aea0d916a87f7 >= 20000) {
      var_1cfbd626ab5d25a7 = #"hash_8982114859ce236c";
      currency_type = #"essence";
      function_33c62d6e2cb6253c(var_1cfbd626ab5d25a7, currency_type);
    }
  }
}

function private function_33c62d6e2cb6253c(var_1cfbd626ab5d25a7, currency_type) {
  if(!isPlayer(self)) {
    return;
  }

  str_name = var_1cfbd626ab5d25a7;
  var_53674496015a9b89 = currency_type;
  var_b944b94878a53098 = function_7f8b5a0febd331eb();
  var_d2147da4d33b340e = challenges::function_a23641f33e985edb(0, var_b944b94878a53098[var_53674496015a9b89]);
  var_bfb3c9e569e5b013 = function_f20f7e04183bd432();
  var_1518721ee86d9719 = challenges::function_a23641f33e985edb(0, var_bfb3c9e569e5b013[str_name]);
  aeeventname = #"zm_interact";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  eventparams = [];
  challenges::function_f4c306eea6673ab0(aeeventname, eventparams);
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_currency_bitfield")] = var_1518721ee86d9719;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_currency_type")] = var_d2147da4d33b340e;
  self function_2e45314624fdfdb8(aeeventid, eventparams);
}

function private function_39299860f4a62121(var_1cfbd626ab5d25a7) {
  if(!isPlayer(self)) {
    return;
  }

  str_name = var_1cfbd626ab5d25a7;
  var_c62c0464f5ef150a = function_d646b1ccb49e5d5();
  var_b49086900a644544 = challenges::function_a23641f33e985edb(0, var_c62c0464f5ef150a[str_name]);
  aeeventname = #"zm_interact";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  eventparams = [];
  challenges::function_f4c306eea6673ab0(aeeventname, eventparams);
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_interact_bitfield")] = var_b49086900a644544;
  self function_2e45314624fdfdb8(aeeventid, eventparams);
}

function private function_4ffb717a2eb9fec0(params) {
  if(!isPlayer(params.player)) {
    return;
  }

  if(!isDefined(params.superinfo.staticdata.objweapon)) {
    return;
  }

  loot_id = challenges::getweaponlootid(params.superinfo.staticdata.objweapon, params.superinfo.staticdata.weaponname);
  aeeventname = #"zm_field_upgrade_start";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  eventparams = [];
  challenges::function_f4c306eea6673ab0(aeeventname, eventparams);
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"loot_id")] = loot_id ?? 0;
  params.player function_2e45314624fdfdb8(aeeventid, eventparams);
  params.player.var_8ba28984e9b77eb8 = 1;
  params.player.var_d6913f5f1b92e528 = gettime();
}

function private function_5f428c4c3ec7ef15(params) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  wait 1.5;

  if(!self) {
    return;
  }

  if(params.staticdata.var_efcbef98efb5e5d == #"super_dark_flare") {
    self.var_733f91fe71fc6e22 = [];
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"aether_shroud_shadow_blade")) {
    self.var_56d069534ac2ca05 = [];
  }
}

function private function_16cada0ca12d7ba1(params) {
  if(!isDefined(params.ee_name)) {
    return;
  }

  if(!isDefined(level.var_6391c64c9f788c56)) {
    level.var_6391c64c9f788c56 = [];
  }

  if(!isDefined(level.var_6391c64c9f788c56[params.ee_name])) {
    level.var_6391c64c9f788c56[params.ee_name] = 1;

    foreach(player in level.players) {
      if(!isPlayer(player)) {
        return;
      }

      var_bddb08d06fd14b82 = function_77862a3ac198ca62();
      var_dc0bac267ec0b6dc = challenges::function_a23641f33e985edb(0, var_bddb08d06fd14b82[#"any_hidden_ee"]);
      timestamp = params.timestamp;
      aeeventname = #"zm_quest_complete";
      aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
      eventparams = [];
      challenges::function_f4c306eea6673ab0(aeeventname, eventparams);
      eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"timestamp_ms")] = timestamp ?? 0;
      eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_quest_bitfield")] = var_dc0bac267ec0b6dc ?? 0;
      player function_2e45314624fdfdb8(aeeventid, eventparams);
    }
  }
}

function function_5c7437ecf44bc3() {
  if(level.mapname) {
    map_name = getxhash(level.mapname);
    var_b7047ee1b7352a20 = function_4e695aee1675ae93();

    if(isDefined(var_b7047ee1b7352a20[map_name])) {
      var_fe328dca487c661d = challenges::function_a23641f33e985edb(0, var_b7047ee1b7352a20[map_name]);
    }
  }

  return var_fe328dca487c661d;
}

function private function_a67f6dad6a2f07bc(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(isDefined(params.streakname)) {
    if(!isDefined(self.var_67a385d4db036c6)) {
      self.var_67a385d4db036c6 = [];
    }

    if(!isDefined(self.var_67a385d4db036c6[params.streakname]) && params.kills >= 10) {
      function_8c4b87e9914a3388(#"hash_e0b671345973108b");
      self.var_67a385d4db036c6[params.streakname] = 1;
    }
  }

  level endon(#"game_ended");
  self endon(#"disconnect");
  wait 2;

  if(!self) {
    return;
  }

  var_ebaf6674f8057859 = self.var_158d47166012e78c;
  streakname = params.streakname;

  if(isPlayer(self) && isarray(var_ebaf6674f8057859) && isDefined(streakname)) {
    var_ebaf6674f8057859 = function_5713d46873b29625(var_ebaf6674f8057859);
    self.var_158d47166012e78c = utility::function_d751969553a4bddd(var_ebaf6674f8057859, streakname);
  }

  if(isarray(self.var_489e0f352d75f224) && isDefined(streakname)) {
    self.var_489e0f352d75f224 = utility::function_d751969553a4bddd(self.var_489e0f352d75f224, streakname);
  }
}

function private function_317950ebee39b5fa(params) {
  if(!isPlayer(self) || !isDefined(params.streakname)) {
    return;
  }

  if(params.streakitem.source == "magicbox") {
    if(!isDefined(self.var_158d47166012e78c)) {
      self.var_158d47166012e78c = [];
    }

    self.var_158d47166012e78c[self.var_158d47166012e78c.size] = params.streakname;
    return;
  }

  if(params.streakitem.source == "presentbox") {
    if(!isDefined(self.var_489e0f352d75f224)) {
      self.var_489e0f352d75f224 = [];
    }

    self.var_489e0f352d75f224[self.var_489e0f352d75f224.size] = params.streakname;
  }
}

function private on_gobblegum_activated(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(params.name == "perkaholic") {
    self.var_52b527f146b1e929 = gettime();
  }

  if(params.rarity == "Legendary") {
    self.var_95fba532131152c = 1;
  }

  if(params.rarity == "Ultra") {
    self.var_d3e2938f77d566a5 = 1;
  }
}

function private on_gobblegum_consumed(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(params.rarity == "Legendary") {
    self.var_95fba532131152c = 1;
  }

  if(params.rarity == "Ultra") {
    self.var_d3e2938f77d566a5 = 1;
  }
}

function private function_3306064ab1dbaa74(params) {
  if(!isPlayer(params.player)) {
    return;
  }

  var_ca3c6e63d9865d12 = level function_b42a6901df822ab();
  var_e5cfb22425ef049c = 0;
  var_e5cfb22425ef049c = challenges::function_a23641f33e985edb(var_e5cfb22425ef049c, var_ca3c6e63d9865d12[#"anywhere_but_here"]);
  additionaleventparams[#"zm_gobblegum_bitfield"] = var_e5cfb22425ef049c ?? 0;
  params.player function_8c4b87e9914a3388(#"none", additionaleventparams);
}

function private function_f58ffb28c637144d(params) {
  if(!isPlayer(self.owner)) {
    return;
  }

  if(self.var_57f414b27eb1f59f && isDefined(self.agents_killed) && self.agents_killed >= 10) {
    self.owner function_39299860f4a62121(#"mad_science");
  }
}

function private function_797103ecc3c2e68(params) {
  player = params.player;

  if(!isPlayer(player)) {
    return;
  }

  player.var_11231ee61267ee36 = int(0);
}

function private function_4d1a7ca08f8d6c4f(params) {
  if(!isPlayer(self)) {
    return;
  }

  self.var_8d495fa9f3ccdb1 = int(0);
}

function function_de8dd95bf4f43af() {
  if(level.var_691c22ced4bc15ed) {
    return level.var_691c22ced4bc15ed;
  }

  var_796a979bb1c0bae5 = 0;
  var_16de63e653a8a411 = function_6798e022779f5638();

  if(level.var_ce5e5942087ede11 && level.var_c4ffb30e278ebec8) {
    foreach(var_596590136b015a9e in level.var_ce5e5942087ede11) {
      var_ea012ed8b56727b4 = level.var_c4ffb30e278ebec8[var_596590136b015a9e].lootid;

      if(!isDefined(var_ea012ed8b56727b4)) {
        continue;
      }

      var_b4972287fb8f7b83 = loot::function_f54ecb89dfab8e8c(var_ea012ed8b56727b4);
      var_17383c99dc15f05a = getxhash(var_b4972287fb8f7b83);

      if(var_17383c99dc15f05a) {
        var_796a979bb1c0bae5 = challenges::function_a23641f33e985edb(var_796a979bb1c0bae5, var_16de63e653a8a411[var_17383c99dc15f05a]);
      }
    }
  }

  level.var_691c22ced4bc15ed = var_796a979bb1c0bae5;
  return var_796a979bb1c0bae5;
}

function private function_c2d2c5e8d279228(params) {
  level.var_691c22ced4bc15ed = undefined;
}

function private function_2da03be5aed13eb9(str_id, func) {
  if(!isDefined(level.var_b626b7280fca71fa)) {
    level.var_b626b7280fca71fa = [];
  }

  level.var_b626b7280fca71fa[str_id] = func;
}

function function_47029385d52b30b8(params) {}

function function_92b358bedf399fa() {
  if(isDefined(level.var_5719f7f37d2fe312) && isDefined(level.var_5719f7f37d2fe312.size) && level.var_5719f7f37d2fe312.size != 0) {
    return level.var_5719f7f37d2fe312;
  }

  var_5719f7f37d2fe312 = [];
  var_5719f7f37d2fe312[#"specialty_juggernog"] = ae_utility::function_2d1565a236387b2(#"zm_perk_type_bitfield", #"specialty_juggernog");
  var_5719f7f37d2fe312[#"specialty_staminup"] = ae_utility::function_2d1565a236387b2(#"zm_perk_type_bitfield", #"specialty_staminup");
  var_5719f7f37d2fe312[#"specialty_speedcola"] = ae_utility::function_2d1565a236387b2(#"zm_perk_type_bitfield", #"specialty_speedcola");
  var_5719f7f37d2fe312[#"specialty_deadshot"] = ae_utility::function_2d1565a236387b2(#"zm_perk_type_bitfield", #"specialty_deadshot");
  var_5719f7f37d2fe312[#"specialty_death_perception"] = ae_utility::function_2d1565a236387b2(#"zm_perk_type_bitfield", #"specialty_death_perception");
  var_5719f7f37d2fe312[#"specialty_quickrevive"] = ae_utility::function_2d1565a236387b2(#"zm_perk_type_bitfield", #"specialty_quickrevive");
  var_5719f7f37d2fe312[#"specialty_elemental_pop"] = ae_utility::function_2d1565a236387b2(#"zm_perk_type_bitfield", #"specialty_elemental_pop");
  var_5719f7f37d2fe312[#"specialty_phd_flopper"] = ae_utility::function_2d1565a236387b2(#"zm_perk_type_bitfield", #"specialty_phd_flopper");
  var_5719f7f37d2fe312[#"specialty_tombstone"] = ae_utility::function_2d1565a236387b2(#"zm_perk_type_bitfield", #"specialty_tombstone");
  var_5719f7f37d2fe312[#"specialty_m_mod"] = ae_utility::function_2d1565a236387b2(#"zm_perk_type_bitfield", #"specialty_m_mod");
  var_5719f7f37d2fe312[#"specialty_vulture_aid"] = ae_utility::function_2d1565a236387b2(#"zm_perk_type_bitfield", #"specialty_vulture_aid");
  var_5719f7f37d2fe312[#"specialty_d_mod"] = ae_utility::function_2d1565a236387b2(#"zm_perk_type_bitfield", #"specialty_d_mod");
  level.var_5719f7f37d2fe312 = var_5719f7f37d2fe312;
  return var_5719f7f37d2fe312;
}

function function_b6811d8825ae7875() {
  if(isDefined(level.var_b259704fa68ea81a) && isDefined(level.var_b259704fa68ea81a.size) && level.var_b259704fa68ea81a.size != 0) {
    return level.var_b259704fa68ea81a;
  }

  var_b259704fa68ea81a = [];
  var_b259704fa68ea81a[#"magicbox_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"magicbox_kill");
  var_b259704fa68ea81a[#"wallbuy_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"wallbuy_kill");
  var_b259704fa68ea81a[#"critical_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"critical_kill");
  var_b259704fa68ea81a[#"instakill_active"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"instakill_active");
  var_b259704fa68ea81a[#"trap_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"trap_kill");
  var_b259704fa68ea81a[#"zm_minj"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"zm_minj");
  var_b259704fa68ea81a[#"betrayal_brainrot"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"betrayal_brainrot");
  var_b259704fa68ea81a[#"hash_77c4ba7d8cde02aa"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_77c4ba7d8cde02aa");
  var_b259704fa68ea81a[#"hash_256db123e3c7e79a"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_256db123e3c7e79a");
  var_b259704fa68ea81a[#"phd_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"phd_kill");
  var_b259704fa68ea81a[#"hash_e0b671345973108b"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_e0b671345973108b");
  var_b259704fa68ea81a[#"all_parts_broken"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"all_parts_broken");
  var_b259704fa68ea81a[#"hash_ac9c3b94e1b00d8"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_ac9c3b94e1b00d8");
  var_b259704fa68ea81a[#"melee_macchiato_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"melee_macchiato_kill");
  var_b259704fa68ea81a[#"hash_8a95de6eb781a166"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_8a95de6eb781a166");
  var_b259704fa68ea81a[#"medal_hideandseek"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_hideandseek");
  var_b259704fa68ea81a[#"medal_beamed"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_beamed");
  var_b259704fa68ea81a[#"medal_maintank"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_maintank");
  var_b259704fa68ea81a[#"medal_combatmedic"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_combatmedic");
  var_b259704fa68ea81a[#"medal_fulmination"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_fulmination");
  var_b259704fa68ea81a[#"medal_fullycharged"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_fullycharged");
  var_b259704fa68ea81a[#"medal_bombingrun"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_bombingrun");
  var_b259704fa68ea81a[#"medal_fireaway"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_fireaway");
  var_b259704fa68ea81a[#"medal_obliterator"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_obliterator");
  var_b259704fa68ea81a[#"medal_scorchedearth"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_scorchedearth");
  var_b259704fa68ea81a[#"tactical_affected_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"tactical_affected_kill");
  var_b259704fa68ea81a[#"medal_megalomaniac"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_megalomaniac");
  var_b259704fa68ea81a[#"medal_alchemist"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_alchemist");
  var_b259704fa68ea81a[#"stun_grenade_affected_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"stun_grenade_affected_kill");
  var_b259704fa68ea81a[#"blackhole_bomb_affected_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"blackhole_bomb_affected_kill");
  var_b259704fa68ea81a[#"attractor_tactical_affected_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"attractor_tactical_affected_kill");
  var_b259704fa68ea81a[#"decoy_grenade_affected_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"decoy_grenade_affected_kill");
  var_b259704fa68ea81a[#"shockstick_affected_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"shockstick_affected_kill");
  var_b259704fa68ea81a[#"smoke_grenade_affected_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"smoke_grenade_affected_kill");
  var_b259704fa68ea81a[#"monkey_bomb_affected_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"monkey_bomb_affected_kill");
  var_b259704fa68ea81a[#"stim_shot_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"stim_shot_kill");
  var_b259704fa68ea81a[#"medal_rapidkill_5"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_rapidkill_5");
  var_b259704fa68ea81a[#"medal_immolate"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_immolate");
  var_b259704fa68ea81a[#"medal_glaciate"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_glaciate");
  var_b259704fa68ea81a[#"medal_voltaic"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_voltaic");
  var_b259704fa68ea81a[#"medal_cystemic"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_cystemic");
  var_b259704fa68ea81a[#"hash_ffdfddffb9a631b"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_ffdfddffb9a631b");
  var_b259704fa68ea81a[#"hash_d7ffb2525d1076cd"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_d7ffb2525d1076cd");
  var_b259704fa68ea81a[#"medal_monkeybusiness"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_monkeybusiness");
  var_b259704fa68ea81a[#"medal_antiparasitic"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_antiparasitic");
  var_b259704fa68ea81a[#"hash_cd8953e705c263f1"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_cd8953e705c263f1");
  var_b259704fa68ea81a[#"hash_b6eed3492ac1cc0"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_b6eed3492ac1cc0");
  var_b259704fa68ea81a[#"hash_8b85d4daa2d43ffc"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_8b85d4daa2d43ffc");
  var_b259704fa68ea81a[#"hash_6de439b5bd984657"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_6de439b5bd984657");
  var_b259704fa68ea81a[#"medal_graviton"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"medal_graviton");
  var_b259704fa68ea81a[#"hash_5a31eb9d9fe07465"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_5a31eb9d9fe07465");
  var_b259704fa68ea81a[#"hash_88fddad2bf7dbf2"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_88fddad2bf7dbf2");
  var_b259704fa68ea81a[#"hash_96036ea48f33edf7"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_96036ea48f33edf7");
  var_b259704fa68ea81a[#"hash_7652dbc72bd2299d"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_7652dbc72bd2299d");
  var_b259704fa68ea81a[#"killstreak_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"killstreak_kill");
  var_b259704fa68ea81a[#"hash_ae92f2c04afbddc5"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_ae92f2c04afbddc5");
  var_b259704fa68ea81a[#"hash_ff0130ef8ee8765c"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_ff0130ef8ee8765c");
  var_b259704fa68ea81a[#"hash_a8358d1c5e3f11fd"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_a8358d1c5e3f11fd");
  var_b259704fa68ea81a[#"hash_2c412731e3af63ca"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_2c412731e3af63ca");
  var_b259704fa68ea81a[#"hash_46da7ac2fade01e3"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_46da7ac2fade01e3");
  var_b259704fa68ea81a[#"hash_80651614a0bef3f1"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_80651614a0bef3f1");
  var_b259704fa68ea81a[#"hash_ed3f3e3f00753415"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_ed3f3e3f00753415");
  var_b259704fa68ea81a[#"jumppad_kill"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"jumppad_kill");
  var_b259704fa68ea81a[#"hash_a9e32cb31b4d50f1"] = ae_utility::function_2d1565a236387b2(#"zm_kill_bitfield", #"hash_a9e32cb31b4d50f1");
  var_b259704fa68ea81a[#"hash_7258ee946dcf863f"] = ae_utility::function_2d1565a236387b2(#"hash_94380a81ceea17af", #"hash_7258ee946dcf863f");
  var_b259704fa68ea81a[#"hash_53c6a7a1d6cf773c"] = ae_utility::function_2d1565a236387b2(#"hash_94380a81ceea17af", #"hash_53c6a7a1d6cf773c");
  var_b259704fa68ea81a[#"hash_320282153bf66912"] = ae_utility::function_2d1565a236387b2(#"hash_94380a81ceea17af", #"hash_320282153bf66912");
  var_b259704fa68ea81a[#"hash_3941d8d4e4376858"] = ae_utility::function_2d1565a236387b2(#"hash_94380a81ceea17af", #"hash_3941d8d4e4376858");
  var_b259704fa68ea81a[#"hash_943931480f65ce20"] = ae_utility::function_2d1565a236387b2(#"hash_94380a81ceea17af", #"hash_943931480f65ce20");
  var_b259704fa68ea81a[#"hash_aa52978160ebc1b3"] = ae_utility::function_2d1565a236387b2(#"hash_94380a81ceea17af", #"hash_aa52978160ebc1b3");
  var_b259704fa68ea81a[#"hash_2f10a0cc7e452168"] = ae_utility::function_2d1565a236387b2(#"hash_94380a81ceea17af", #"hash_2f10a0cc7e452168");
  var_b259704fa68ea81a[#"hash_cce1d2563fa78bbb"] = ae_utility::function_2d1565a236387b2(#"hash_94380a81ceea17af", #"hash_cce1d2563fa78bbb");
  var_b259704fa68ea81a[#"hash_6fdcf0669aac1891"] = ae_utility::function_2d1565a236387b2(#"hash_94380a81ceea17af", #"hash_6fdcf0669aac1891");
  var_b259704fa68ea81a[#"hash_1f4ebdd51afcea5e"] = ae_utility::function_2d1565a236387b2(#"hash_94380a81ceea17af", #"hash_1f4ebdd51afcea5e");
  level.var_b259704fa68ea81a = var_b259704fa68ea81a;
  return var_b259704fa68ea81a;
}

function function_a4617805bca49724() {
  if(isDefined(level.var_348824142f3f1f89) && isDefined(level.var_348824142f3f1f89.size) && level.var_348824142f3f1f89.size != 0) {
    return level.var_348824142f3f1f89;
  }

  var_348824142f3f1f89 = [];
  var_348824142f3f1f89[#"brainrot_big_game"] = ae_utility::function_2d1565a236387b2(#"zm_augments", #"brainrot_big_game");
  var_348824142f3f1f89[#"aether_shroud_shadowblade"] = ae_utility::function_2d1565a236387b2(#"zm_augments", #"aether_shroud_shadowblade");
  var_348824142f3f1f89[#"phdflopper_augment_s"] = ae_utility::function_2d1565a236387b2(#"zm_augments", #"phd_slider");
  var_348824142f3f1f89[#"m_mod_augment_o"] = ae_utility::function_2d1565a236387b2(#"zm_augments", #"m_mod_overwhelming_force");
  var_348824142f3f1f89[#"hash_63eaf7070e3cb19e"] = ae_utility::function_2d1565a236387b2(#"zm_augments", #"hash_63eaf7070e3cb19e");
  var_348824142f3f1f89[#"napalm_burst_big_game"] = ae_utility::function_2d1565a236387b2(#"zm_augments", #"napalm_burst_big_game");
  var_348824142f3f1f89[#"electric_cherry"] = ae_utility::function_2d1565a236387b2(#"zm_augments", #"electric_cherry");
  var_348824142f3f1f89[#"frenzied_guard_retribution"] = ae_utility::function_2d1565a236387b2(#"zm_augments", #"frenzied_guard_retribution");
  var_348824142f3f1f89[#"hash_c8046af3c161d22"] = ae_utility::function_2d1565a236387b2(#"zm_augments", #"hash_c8046af3c161d22");
  var_348824142f3f1f89[#"napalmburst_incendiary_burnt"] = ae_utility::function_2d1565a236387b2(#"zm_augments", #"napalmburst_incendiary_burnt");
  var_348824142f3f1f89[#"hash_dcda5709152f888f"] = ae_utility::function_2d1565a236387b2(#"zm_augments", #"hash_dcda5709152f888f");
  var_348824142f3f1f89[#"hash_a4befdb0657fe9e1"] = ae_utility::function_2d1565a236387b2(#"zm_augments", #"hash_a4befdb0657fe9e1");
  var_348824142f3f1f89[#"hash_3e49aa4afbd1c2b5"] = ae_utility::function_2d1565a236387b2(#"zm_augments", #"hash_3e49aa4afbd1c2b5");
  level.var_348824142f3f1f89 = var_348824142f3f1f89;
  return var_348824142f3f1f89;
}

function function_9da34a48981e280c() {
  if(isDefined(level.var_dbebc0719094ed3a) && isDefined(level.var_dbebc0719094ed3a.size) && level.var_dbebc0719094ed3a.size != 0) {
    return level.var_dbebc0719094ed3a;
  }

  var_dbebc0719094ed3a = [];
  var_dbebc0719094ed3a[#"nuke"] = ae_utility::function_2d1565a236387b2(#"zm_powerup_bitfield", #"nuke");
  var_dbebc0719094ed3a[#"insta_kill"] = ae_utility::function_2d1565a236387b2(#"zm_powerup_bitfield", #"insta_kill");
  var_dbebc0719094ed3a[#"full_armor"] = ae_utility::function_2d1565a236387b2(#"zm_powerup_bitfield", #"full_armor");
  var_dbebc0719094ed3a[#"full_ammo"] = ae_utility::function_2d1565a236387b2(#"zm_powerup_bitfield", #"full_ammo");
  var_dbebc0719094ed3a[#"full_power"] = ae_utility::function_2d1565a236387b2(#"zm_powerup_bitfield", #"full_power");
  var_dbebc0719094ed3a[#"fire_sale"] = ae_utility::function_2d1565a236387b2(#"zm_powerup_bitfield", #"fire_sale");
  var_dbebc0719094ed3a[#"double_points"] = ae_utility::function_2d1565a236387b2(#"zm_powerup_bitfield", #"double_points");
  var_dbebc0719094ed3a[#"bonus_points"] = ae_utility::function_2d1565a236387b2(#"zm_powerup_bitfield", #"bonus_points");
  var_dbebc0719094ed3a[#"free_perk"] = ae_utility::function_2d1565a236387b2(#"zm_powerup_bitfield", #"free_perk");
  var_dbebc0719094ed3a[#"bonus_points_team"] = ae_utility::function_2d1565a236387b2(#"zm_powerup_bitfield", #"bonus_points_team");
  level.var_dbebc0719094ed3a = var_dbebc0719094ed3a;
  return var_dbebc0719094ed3a;
}

function function_9d53d6dbb6ca3b97() {
  if(isDefined(level.var_16729c72d450e85b) && isDefined(level.var_16729c72d450e85b.size) && level.var_16729c72d450e85b.size != 0) {
    return level.var_16729c72d450e85b;
  }

  var_16729c72d450e85b = [];
  var_16729c72d450e85b[#"primary"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"primary");
  var_16729c72d450e85b[#"single_explosive_kill"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"single_explosive_kill");
  var_16729c72d450e85b[#"vehicle_crush_or_kill"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"vehicle_crush_or_kill");
  var_16729c72d450e85b[#"killstreak_kill"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"killstreak_kill");
  var_16729c72d450e85b[#"elemental_kill_fire"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"elemental_kill_fire");
  var_16729c72d450e85b[#"elemental_kill_cold"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"elemental_kill_cold");
  var_16729c72d450e85b[#"elemental_kill_electrical"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"elemental_kill_electrical");
  var_16729c72d450e85b[#"elemental_kill_toxic"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"elemental_kill_toxic");
  var_16729c72d450e85b[#"burn_kill"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"burn_kill");
  var_16729c72d450e85b[#"freeze_kill"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"freeze_kill");
  var_16729c72d450e85b[#"electrocuted_kill"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"electrocuted_kill");
  var_16729c72d450e85b[#"hash_96373ebcbabb8e7f"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"hash_96373ebcbabb8e7f");
  var_16729c72d450e85b[#"critical"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"critical");
  var_16729c72d450e85b[#"deadwire"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"deadwire");
  var_16729c72d450e85b[#"cryofreeze"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"cryofreeze");
  var_16729c72d450e85b[#"napalmburst"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"napalmburst");
  var_16729c72d450e85b[#"multi_ammomod"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"multi_ammomod");
  var_16729c72d450e85b[#"ammomod"] = ae_utility::function_2d1565a236387b2(#"zm_multikill_type_bitfield", #"ammomod");
  level.var_16729c72d450e85b = var_16729c72d450e85b;
  return var_16729c72d450e85b;
}

function function_4de082d6f8a9089() {
  if(isDefined(level.var_838d341c244bb7f5) && isDefined(level.var_838d341c244bb7f5.size) && level.var_838d341c244bb7f5.size != 0) {
    return level.var_838d341c244bb7f5;
  }

  var_838d341c244bb7f5 = [];
  var_838d341c244bb7f5[#"drop"] = ae_utility::function_2d1565a236387b2(#"zm_powerup_source_bitfield", #"drop");
  var_838d341c244bb7f5[#"gobblegum"] = ae_utility::function_2d1565a236387b2(#"zm_powerup_source_bitfield", #"gobblegum");
  var_838d341c244bb7f5[#"quest"] = ae_utility::function_2d1565a236387b2(#"zm_powerup_source_bitfield", #"quest");
  var_838d341c244bb7f5[#"hidden_ee"] = ae_utility::function_2d1565a236387b2(#"zm_powerup_source_bitfield", #"hidden_ee");
  level.var_838d341c244bb7f5 = var_838d341c244bb7f5;
  return var_838d341c244bb7f5;
}

function function_7f8b5a0febd331eb() {
  if(isDefined(level.zm_currency_type) && isDefined(level.zm_currency_type.size) && level.zm_currency_type.size != 0) {
    return level.zm_currency_type;
  }

  zm_currency_type = [];
  zm_currency_type[#"essence"] = ae_utility::function_2d1565a236387b2(#"zm_currency_type", #"essence");
  zm_currency_type[#"salvage"] = ae_utility::function_2d1565a236387b2(#"zm_currency_type", #"salvage");
  level.zm_currency_type = zm_currency_type;
  return zm_currency_type;
}

function function_f20f7e04183bd432() {
  if(isDefined(level.var_27d25c1336416f11) && isDefined(level.var_27d25c1336416f11.size) && level.var_27d25c1336416f11.size != 0) {
    return level.var_27d25c1336416f11;
  }

  var_27d25c1336416f11 = [];
  var_27d25c1336416f11[#"hash_937f899d919a161f"] = ae_utility::function_2d1565a236387b2(#"zm_currency_bitfield", #"hash_937f899d919a161f");
  var_27d25c1336416f11[#"hash_8982114859ce236c"] = ae_utility::function_2d1565a236387b2(#"zm_currency_bitfield", #"hash_8982114859ce236c");
  level.var_27d25c1336416f11 = var_27d25c1336416f11;
  return var_27d25c1336416f11;
}

function function_d646b1ccb49e5d5() {
  if(isDefined(level.var_6b7a2c9bc9715cfa) && isDefined(level.var_6b7a2c9bc9715cfa.size) && level.var_6b7a2c9bc9715cfa.size != 0) {
    return level.var_6b7a2c9bc9715cfa;
  }

  var_6b7a2c9bc9715cfa = [];
  var_6b7a2c9bc9715cfa[#"hash_3b7cd73ecd7266ed"] = ae_utility::function_2d1565a236387b2(#"zm_interact_bitfield", #"hash_3b7cd73ecd7266ed");
  var_6b7a2c9bc9715cfa[#"hash_985b6810f4f14798"] = ae_utility::function_2d1565a236387b2(#"zm_interact_bitfield", #"hash_985b6810f4f14798");
  var_6b7a2c9bc9715cfa[#"mad_science"] = ae_utility::function_2d1565a236387b2(#"zm_interact_bitfield", #"mad_science");
  var_6b7a2c9bc9715cfa[#"ammomod_lightray_healed"] = ae_utility::function_2d1565a236387b2(#"zm_interact_bitfield", #"ammomod_lightray_healed");
  var_6b7a2c9bc9715cfa[#"hash_342f380b82a1456a"] = ae_utility::function_2d1565a236387b2(#"zm_interact_bitfield", #"hash_342f380b82a1456a");
  var_6b7a2c9bc9715cfa[#"magicbox_melee_share"] = ae_utility::function_2d1565a236387b2(#"zm_interact_bitfield", #"magicbox_melee_share");
  var_6b7a2c9bc9715cfa[#"loose_change_collected"] = ae_utility::function_2d1565a236387b2(#"zm_interact_bitfield", #"loose_change_collected");
  var_6b7a2c9bc9715cfa[#"hash_cfd61d3a394ba4eb"] = ae_utility::function_2d1565a236387b2(#"zm_interact_bitfield", #"hash_cfd61d3a394ba4eb");
  var_6b7a2c9bc9715cfa[#"hash_95b9f27cb6a4f4eb"] = ae_utility::function_2d1565a236387b2(#"zm_interact_bitfield", #"hash_95b9f27cb6a4f4eb");
  level.var_6b7a2c9bc9715cfa = var_6b7a2c9bc9715cfa;
  return var_6b7a2c9bc9715cfa;
}

function function_bc811eafc788dd35() {
  if(isDefined(level.var_4257fd5a5df71bc4) && isDefined(level.var_4257fd5a5df71bc4.size) && level.var_4257fd5a5df71bc4.size != 0) {
    return level.var_4257fd5a5df71bc4;
  }

  var_4257fd5a5df71bc4 = [];
  var_4257fd5a5df71bc4[#"hash_25db9d7573e5e3bf"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_25db9d7573e5e3bf");
  var_4257fd5a5df71bc4[#"hash_efa7699c5e0ba053"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_efa7699c5e0ba053");
  var_4257fd5a5df71bc4[#"never_downed"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"never_downed");
  var_4257fd5a5df71bc4[#"hash_39bbd352b0711afd"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_39bbd352b0711afd");
  var_4257fd5a5df71bc4[#"no_doorbuys_opened"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"no_doorbuys_opened");
  var_4257fd5a5df71bc4[#"hash_25e909303a59d8a0"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_25e909303a59d8a0");
  var_4257fd5a5df71bc4[#"hash_5af92d0965e172b9"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_5af92d0965e172b9");
  var_4257fd5a5df71bc4[#"hash_51d929a6bc477559"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_51d929a6bc477559");
  var_4257fd5a5df71bc4[#"was_frozen"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"was_frozen");
  var_4257fd5a5df71bc4[#"hash_7e6473ab6bf6f1fe"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_7e6473ab6bf6f1fe");
  level.var_4257fd5a5df71bc4 = var_4257fd5a5df71bc4;
  return var_4257fd5a5df71bc4;
}

function function_53fb55561443adaf() {
  var_4257fd5a5df71bc4 = [];
  var_4257fd5a5df71bc4[#"hash_a7a59d75caaf58fa"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_a7a59d75caaf58fa");
  var_4257fd5a5df71bc4[#"hash_e712874f2a4d1e3b"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_e712874f2a4d1e3b");
  var_4257fd5a5df71bc4[#"hash_7a4e6dfddc99401d"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_7a4e6dfddc99401d");
  var_4257fd5a5df71bc4[#"hash_51d929a6bc477559"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_51d929a6bc477559");
  var_4257fd5a5df71bc4[#"hash_25e909303a59d8a0"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_25e909303a59d8a0");
  var_4257fd5a5df71bc4[#"hash_8f576fcf4ee3db88"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_8f576fcf4ee3db88");
  var_4257fd5a5df71bc4[#"hash_40bc34d46eeefe4b"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_40bc34d46eeefe4b");
  var_4257fd5a5df71bc4[#"hash_7e6473ab6bf6f1fe"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"hash_7e6473ab6bf6f1fe");
  var_4257fd5a5df71bc4[#"no_doorbuys_opened"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"no_doorbuys_opened");
  var_4257fd5a5df71bc4[#"was_frozen"] = ae_utility::function_2d1565a236387b2(#"zm_round_bitfield", #"was_frozen");
  return var_4257fd5a5df71bc4;
}

function function_5355ce24d6ae2018() {
  var_7b409abd25e4951f = [];
  var_7b409abd25e4951f[#"hash_5627429a74a37b7"] = ae_utility::function_2d1565a236387b2(#"zm_medal_bitfield", #"hash_5627429a74a37b7");
  var_7b409abd25e4951f[#"medal_crispy"] = ae_utility::function_2d1565a236387b2(#"zm_medal_bitfield", #"medal_crispy");
  var_7b409abd25e4951f[#"hash_eda2670de6cc9568"] = ae_utility::function_2d1565a236387b2(#"zm_medal_bitfield", #"hash_eda2670de6cc9568");
  var_7b409abd25e4951f[#"hash_c9d6f81ae0904675"] = ae_utility::function_2d1565a236387b2(#"zm_medal_bitfield", #"hash_c9d6f81ae0904675");
  var_7b409abd25e4951f[#"hash_9ad349ba2b1cd705"] = ae_utility::function_2d1565a236387b2(#"zm_medal_bitfield", #"hash_9ad349ba2b1cd705");
  return var_7b409abd25e4951f;
}

function function_382d3c7f02ecfbe6() {
  if(isDefined(level.var_b073dd10ef1953b1) && isDefined(level.var_b073dd10ef1953b1.size) && level.var_b073dd10ef1953b1.size != 0) {
    return level.var_b073dd10ef1953b1;
  }

  var_b073dd10ef1953b1 = [];
  var_b073dd10ef1953b1[#"hash_802e17ea8d5c269d"] = ae_utility::function_2d1565a236387b2(#"zm_purchase_bitfield", #"hash_802e17ea8d5c269d");
  var_b073dd10ef1953b1[#"hash_16dcd68e635c9cbe"] = ae_utility::function_2d1565a236387b2(#"zm_purchase_bitfield", #"hash_16dcd68e635c9cbe");
  level.var_b073dd10ef1953b1 = var_b073dd10ef1953b1;
  return var_b073dd10ef1953b1;
}

function function_77862a3ac198ca62() {
  if(isDefined(level.var_f91298e07a7e4b07) && isDefined(level.var_f91298e07a7e4b07.size) && level.var_f91298e07a7e4b07.size != 0) {
    return level.var_f91298e07a7e4b07;
  }

  var_f91298e07a7e4b07 = [];
  var_f91298e07a7e4b07[#"zm_t10_garnet_mq"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"zm_t10_garnet_mq");
  var_f91298e07a7e4b07[#"hash_35d9cda6e2eb2d59"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_35d9cda6e2eb2d59");
  var_f91298e07a7e4b07[#"any_hidden_ee"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"any_hidden_ee");
  var_f91298e07a7e4b07[#"hash_14fd2df8c657c9e4"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_14fd2df8c657c9e4");
  var_f91298e07a7e4b07[#"hash_18e6f3365db404a1"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_18e6f3365db404a1");
  var_f91298e07a7e4b07[#"hash_b7bed27835857d00"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_b7bed27835857d00");
  var_f91298e07a7e4b07[#"hash_8067331e537e4778"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_8067331e537e4778");
  var_f91298e07a7e4b07[#"hash_386c8969bdff903a"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_386c8969bdff903a");
  var_f91298e07a7e4b07[#"zm_t10_jade_mq"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"zm_t10_jade_mq");
  var_f91298e07a7e4b07[#"zm_sat_firefly_mq"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"zm_sat_firefly_mq");
  var_f91298e07a7e4b07[#"hash_4bfb1e1d1b7518e2"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_4bfb1e1d1b7518e2");
  var_f91298e07a7e4b07[#"hash_dadc92b0d2ba4a4c"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_dadc92b0d2ba4a4c");
  var_f91298e07a7e4b07[#"zm_sat_firefly_dmps_ee"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"zm_sat_firefly_dmps_ee");
  var_f91298e07a7e4b07[#"zm_sat_firefly_slorpy_quest"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"zm_sat_firefly_slorpy_quest");
  var_f91298e07a7e4b07[#"bullseye_ee"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"bullseye_ee");
  var_f91298e07a7e4b07[#"hash_f538a27ae3e4064a"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_f538a27ae3e4064a");
  var_f91298e07a7e4b07[#"ruby_pap"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"ruby_pap");
  var_f91298e07a7e4b07[#"r_mod_unlock"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"r_mod_unlock");
  var_f91298e07a7e4b07[#"zm_sat_ruby_mq"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"zm_sat_ruby_mq");
  var_f91298e07a7e4b07[#"zm_sat_ruby_sq_echoes"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"zm_sat_ruby_sq_echoes");
  var_f91298e07a7e4b07[#"r_mod_unlock_ruby"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"r_mod_unlock_ruby");
  var_f91298e07a7e4b07[#"hash_27822ef1318a56d"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_27822ef1318a56d");
  var_f91298e07a7e4b07[#"hash_d8480ab5fe951793"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_d8480ab5fe951793");
  var_f91298e07a7e4b07[#"zm_sat_mantis_mq"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"zm_sat_mantis_mq");
  var_f91298e07a7e4b07[#"hash_429e3b403a0d6aad"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_429e3b403a0d6aad");
  var_f91298e07a7e4b07[#"zm_sat_locust_mq"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"zm_sat_locust_mq");
  var_f91298e07a7e4b07[#"hash_f4e9aa4b1cdb96a9"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_f4e9aa4b1cdb96a9");
  var_f91298e07a7e4b07[#"hash_b0a4a3586a7d8781"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_b0a4a3586a7d8781");
  var_f91298e07a7e4b07[#"hash_7a419acaa1cd605f"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_7a419acaa1cd605f");
  var_f91298e07a7e4b07[#"hash_c600658fe1a5ad9f"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_c600658fe1a5ad9f");
  var_f91298e07a7e4b07[#"hash_f9f817db9f222614"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_f9f817db9f222614");
  var_f91298e07a7e4b07[#"hash_affe19b75ae41ebb"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_affe19b75ae41ebb");
  var_f91298e07a7e4b07[#"hash_f5f18eb278d8e8dd"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_f5f18eb278d8e8dd");
  var_f91298e07a7e4b07[#"hash_40a87ea5e50a468b"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_40a87ea5e50a468b");
  var_f91298e07a7e4b07[#"hash_58325bc2d2c7df55"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_58325bc2d2c7df55");
  var_f91298e07a7e4b07[#"hash_d9803c2cd329e3ab"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_d9803c2cd329e3ab");
  var_f91298e07a7e4b07[#"hash_33247e43e074586c"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_33247e43e074586c");
  var_f91298e07a7e4b07[#"hash_d8231004a6da13db"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_d8231004a6da13db");
  var_f91298e07a7e4b07[#"hash_c4ee866a99e123b1"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_c4ee866a99e123b1");
  var_f91298e07a7e4b07[#"hash_41fe2d401527b850"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_41fe2d401527b850");
  var_f91298e07a7e4b07[#"hash_8f4de46115e0d713"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_8f4de46115e0d713");
  var_f91298e07a7e4b07[#"hash_560db69c562e574c"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_560db69c562e574c");
  var_f91298e07a7e4b07[#"hash_694a5d1c212cf189"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_694a5d1c212cf189");
  var_f91298e07a7e4b07[#"hash_c160143b866710ac"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_c160143b866710ac");
  var_f91298e07a7e4b07[#"hash_7f142f510dae3c5f"] = ae_utility::function_2d1565a236387b2(#"zm_quest_bitfield", #"hash_7f142f510dae3c5f");
  level.var_f91298e07a7e4b07 = var_f91298e07a7e4b07;
  return var_f91298e07a7e4b07;
}

function function_b42a6901df822ab() {
  if(isDefined(level.var_e7a84b6a743fe441) && isDefined(level.var_e7a84b6a743fe441.size) && level.var_e7a84b6a743fe441.size != 0) {
    return level.var_e7a84b6a743fe441;
  }

  var_e7a84b6a743fe441 = [];
  var_e7a84b6a743fe441[#"idle_eyes"] = ae_utility::function_2d1565a236387b2(#"zm_gobblegum_bitfield", #"idle_eyes");
  var_e7a84b6a743fe441[#"free_fire"] = ae_utility::function_2d1565a236387b2(#"zm_gobblegum_bitfield", #"free_fire");
  var_e7a84b6a743fe441[#"shields_up"] = ae_utility::function_2d1565a236387b2(#"zm_gobblegum_bitfield", #"shields_up");
  var_e7a84b6a743fe441[#"anywhere_but_here"] = ae_utility::function_2d1565a236387b2(#"zm_gobblegum_bitfield", #"anywhere_but_here");
  level.var_e7a84b6a743fe441 = var_e7a84b6a743fe441;
  return var_e7a84b6a743fe441;
}

function function_4e695aee1675ae93() {
  if(level.var_b18d652388a10a0a.size > 0) {
    return level.var_b18d652388a10a0a;
  }

  var_b18d652388a10a0a = [];
  var_b18d652388a10a0a[#"zm_t10_bloodstone"] = ae_utility::function_2d1565a236387b2(#"zm_map_name", #"zm_t10_bloodstone");
  var_b18d652388a10a0a[#"zm_t10_garnet"] = ae_utility::function_2d1565a236387b2(#"zm_map_name", #"zm_t10_garnet");
  var_b18d652388a10a0a[#"zm_t10_opal"] = ae_utility::function_2d1565a236387b2(#"zm_map_name", #"zm_t10_opal");
  var_b18d652388a10a0a[#"zm_t10_quartz"] = ae_utility::function_2d1565a236387b2(#"zm_map_name", #"zm_t10_quartz");
  var_b18d652388a10a0a[#"zm_t10_topaz"] = ae_utility::function_2d1565a236387b2(#"zm_map_name", #"zm_t10_topaz");
  var_b18d652388a10a0a[#"zm_t10_jade"] = ae_utility::function_2d1565a236387b2(#"zm_map_name", #"zm_t10_jade");
  var_b18d652388a10a0a[#"zm_sat_firefly"] = ae_utility::function_2d1565a236387b2(#"zm_map_name", #"zm_sat_firefly");
  var_b18d652388a10a0a[#"zm_sat_ruby"] = ae_utility::function_2d1565a236387b2(#"zm_map_name", #"zm_sat_ruby");
  var_b18d652388a10a0a[#"zm_sat_mantis"] = ae_utility::function_2d1565a236387b2(#"zm_map_name", #"zm_sat_mantis");
  var_b18d652388a10a0a[#"zm_sat_locust"] = ae_utility::function_2d1565a236387b2(#"zm_map_name", #"zm_sat_locust");
  var_b18d652388a10a0a[#"zm_sat_hornet"] = ae_utility::function_2d1565a236387b2(#"zm_map_name", #"zm_sat_hornet");
  var_b18d652388a10a0a[#"zm_sat_scarab"] = ae_utility::function_2d1565a236387b2(#"zm_map_name", #"zm_sat_scarab");
  level.var_b18d652388a10a0a = var_b18d652388a10a0a;
  return var_b18d652388a10a0a;
}

function function_996564cd0853c418() {
  if(level.var_9290f6b09a9cf137.size > 0) {
    return level.var_9290f6b09a9cf137;
  }

  var_9290f6b09a9cf137 = [];
  var_9290f6b09a9cf137[#"zone_farm"] = ae_utility::function_2d1565a236387b2(#"zm_survival_poi", #"zone_farm");
  var_9290f6b09a9cf137[#"hash_e47fc5f9660bedc1"] = ae_utility::function_2d1565a236387b2(#"zm_survival_poi", #"hash_e47fc5f9660bedc1");
  var_9290f6b09a9cf137[#"zone_launchpad"] = ae_utility::function_2d1565a236387b2(#"zm_survival_poi", #"zone_launchpad");
  var_9290f6b09a9cf137[#"Ashwood"] = ae_utility::function_2d1565a236387b2(#"zm_survival_poi", #"Ashwood");
  var_9290f6b09a9cf137[#"zone_temple"] = ae_utility::function_2d1565a236387b2(#"zm_survival_poi", #"zone_temple");
  var_9290f6b09a9cf137[#"future"] = ae_utility::function_2d1565a236387b2(#"zm_survival_poi", #"future");
  var_9290f6b09a9cf137[#"hash_db725b70fe68c0a0"] = ae_utility::function_2d1565a236387b2(#"zm_survival_poi", #"hash_db725b70fe68c0a0");
  var_9290f6b09a9cf137[#"castle"] = ae_utility::function_2d1565a236387b2(#"zm_survival_poi", #"castle");
  level.var_9290f6b09a9cf137 = var_9290f6b09a9cf137;
  return var_9290f6b09a9cf137;
}

function function_e5f7d63b6e91046d() {
  if(level.var_bd6697cfade438f0.size > 0) {
    return level.var_bd6697cfade438f0;
  }

  var_bd6697cfade438f0 = [];
  var_bd6697cfade438f0[#"hash_2db6418a72d47cd0"] = ae_utility::function_2d1565a236387b2(#"zm_gametype_mrules", #"hash_2db6418a72d47cd0");
  var_bd6697cfade438f0[#"hash_59ea62cf052daf65"] = ae_utility::function_2d1565a236387b2(#"zm_gametype_mrules", #"hash_59ea62cf052daf65");
  level.var_bd6697cfade438f0 = var_bd6697cfade438f0;
  return var_bd6697cfade438f0;
}

function function_6798e022779f5638() {
  if(level.var_11cf1223381245f5.size > 0) {
    return level.var_11cf1223381245f5;
  }

  var_11cf1223381245f5 = [];
  var_11cf1223381245f5[#"hash_aacd4365e60dc230"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_ae70861ea4724b05");
  var_11cf1223381245f5[#"sat_zm_firefly_beta_relic"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_66f0baa821882c01");
  var_11cf1223381245f5[#"sat_zm_firefly_delta_relic"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_dadaaa3ffed3e777");
  var_11cf1223381245f5[#"sat_zm_firefly_epsilon_relic"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_aa6811b1d42dbbb7");
  var_11cf1223381245f5[#"sat_zm_firefly_eta_relic"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_1ee903da88ae081");
  var_11cf1223381245f5[#"hash_adfdde6553b39411"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_ed196f1a52ef8db4");
  var_11cf1223381245f5[#"hash_d912ee4d2e5cb507"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_7e0b5fdba8a59e50");
  var_11cf1223381245f5[#"sat_zm_firefly_kappa_relic"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_6531293583c77dfe");
  var_11cf1223381245f5[#"hash_c132ef48706d5ca7"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_45a316821c9948a8");
  var_11cf1223381245f5[#"hash_c566bb736cbb8f26"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_1b3adfee45425fd");
  var_11cf1223381245f5[#"sat_zm_firefly_nu_relic"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_92f033fa523029de");
  var_11cf1223381245f5[#"hash_2afa05937b627fcb"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_11b3ebc134bd2c42");
  var_11cf1223381245f5[#"hash_8b3726fa245ee210"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_d077909a8a10d705");
  var_11cf1223381245f5[#"sat_zm_firefly_xi_relic"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_d1488d3fcd1e53b4");
  var_11cf1223381245f5[#"hash_215217151651f692"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_bcbb82ba0e502259");
  var_11cf1223381245f5[#"sat_zm_ruby_phi_relic"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_95d9c2eb028b5c5");
  var_11cf1223381245f5[#"sat_zm_ruby_pi_relic"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_e3b9c9a3c2a56ea9");
  var_11cf1223381245f5[#"sat_zm_ruby_rho_relic"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_bf8749d1001c3e71");
  var_11cf1223381245f5[#"sat_zm_ruby_sigma_relic"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_61709547aac73a95");
  var_11cf1223381245f5[#"sat_zm_ruby_tau_relic"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_71f107b0a6870fac");
  var_11cf1223381245f5[#"sat_zm_ruby_upsilon_relic"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_c6b4df8fdf196164");
  var_11cf1223381245f5[#"hash_ee5a9cedff97ac9d"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_ee5a9cedff97ac9d");
  var_11cf1223381245f5[#"hash_9e4568cc6317269a"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_9e4568cc6317269a");
  var_11cf1223381245f5[#"hash_99794024dce8dc4b"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_99794024dce8dc4b");
  var_11cf1223381245f5[#"hash_9ccfb81bd4d0be59"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_ddfc781d487c49c4");
  var_11cf1223381245f5[#"hash_cf482189724420ab"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_4ea875d4c5f155a0");
  var_11cf1223381245f5[#"hash_34d77197a983623e"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_a635e248f06290e3");
  var_11cf1223381245f5[#"hash_5a011d923704b1c6"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_eda8b630f5a27675");
  var_11cf1223381245f5[#"hash_e529be8ebae8423d"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_356ba8d26e7f1da4");
  var_11cf1223381245f5[#"hash_a4b214489e40a06b"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_285f7e1bf4718ac8");
  var_11cf1223381245f5[#"hash_a04bf8924a51558d"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_bc0c8b6ed4791460");
  var_11cf1223381245f5[#"hash_cccf3546fd2ffb9a"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_77c4a79619817f73");
  var_11cf1223381245f5[#"hash_1fc7cb59dbbfcee"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_7af3212979ca5ccd");
  var_11cf1223381245f5[#"hash_2efc350b1167e37f"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_5a6b2951439d6aa2");
  var_11cf1223381245f5[#"hash_184d1e56b412676"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_1aef9279537e0577");
  var_11cf1223381245f5[#"hash_617a7afcdd8a1d6b"] = ae_utility::function_2d1565a236387b2(#"zm_relics_active_bitfield", #"hash_2ee2204115fc3c70");
  level.var_11cf1223381245f5 = var_11cf1223381245f5;
  return var_11cf1223381245f5;
}

function function_843f8b4c377ef508() {
  if(level.var_a653e329656d421f.size > 0) {
    return level.var_a653e329656d421f;
  }

  var_a653e329656d421f = [];
  var_a653e329656d421f[#"hash_292de6481f568fc8"] = ae_utility::function_2d1565a236387b2(#"hash_e576037392c126c0", #"hash_292de6481f568fc8");
  level.var_a653e329656d421f = var_a653e329656d421f;
  return var_a653e329656d421f;
}

function private function_d0d158594d322667(sparams) {
  player = sparams.player;

  if(!isPlayer(player)) {
    return;
  }

  victimstruct = sparams.victimstruct;

  if(!isDefined(victimstruct.subclass)) {
    return;
  }

  var_2bd99a492ce52d96 = getxhash(victimstruct.subclass);

  if(!isDefined(player.var_45a4ac1d19aac911)) {
    player.var_45a4ac1d19aac911 = [];
  }

  if(!isDefined(player.var_45a4ac1d19aac911[var_2bd99a492ce52d96])) {
    player.var_45a4ac1d19aac911[var_2bd99a492ce52d96] = 0;
  }

  player.var_45a4ac1d19aac911[var_2bd99a492ce52d96]++;

  if(isDefined(player.var_45a4ac1d19aac911[#"zombie_amalgam"]) && player.var_45a4ac1d19aac911[#"zombie_amalgam"] >= 2) {
    player function_8c4b87e9914a3388(#"hash_ac9c3b94e1b00d8");
  }
}