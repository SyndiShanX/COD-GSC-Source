/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_vo.gsc
*******************************************/

#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\magicbox.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\battlechatter;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\dialogue_speaker;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\mp_dialogue;

#namespace zm_vo;

function private autoexec __init__system__() {
  system::register(#"zm_vo", undefined, &preinit, &function_8e6f42288af40642);
}

function preinit() {
  level.var_6d48ad2969d1b8b1 = spawnStruct();
  function_55319be40b828f47(#"game_over", level.var_6d48ad2969d1b8b1.var_a69fccf9d3f1d585[#"game_over"] ?? level.gametypebundle.var_fdec998a9d32583a ?? #"hash_fd694a011d51b5dc");
  level.var_e0b31e63f5a29e85 = &function_2470eb5923acd798;
  level.var_8b4ae0e9bea5384c = &function_c29df0727767e729;
  level.var_1c8477e400cdc8c4 = &function_2470eb5923acd798;
  level.var_649ee89b28667c15 = &function_c29df0727767e729;
  level.var_bbe2ae9963c25f75 = [];
  level.var_27d1beb8576f49c4 = 1;
  level.var_34e2903bffd9b28b = 1;
  level.var_ca1a245e2065ebbd = 1;
  level.var_7ff252f5a821e8be = &function_ea6b1a6950749adb;
  battlechatter::init_battlechatter();
  mp_dialogue::main();
  level callback::add(#"player_connect", &on_player_connect);
  level callback::add(#"player_damaged", &on_player_damaged);
  level callback::add(#"player_spawned", &on_player_spawned);
  level callback::add(#"player_laststand", &function_1bf279745a381587);
  level callback::add(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455);
  level callback::add(#"hash_10f8de150ae73452", &function_fd16026764564748);
  level callback::add(#"on_ai_killed", &function_9238338f068b6568);
  level callback::add("on_agent_ai_damaged", &on_agent_ai_damaged);
  level callback::add("zm_exfil_started", &on_exfil_start);
  level callback::add("on_pap_machine_purchase", &function_272071287d44401);
  level callback::add("magicbox_used", &function_5ce1e36558535c3c);
  level callback::add("magicbox_purchase", &function_9cece87b28333c16);
  level callback::add("on_round_end", &on_round_end);
  level callback::add("on_gobblegum_used", &on_gobblegum_used);
  level callback::add(#"hash_d558db2dac47d5f7", &function_e498c41fd90a8d6);
  level callback::add("on_zipline_attach", &on_zipline_attach);
  level callback::add("zm_perk_obtained", &function_c7e2d971d89f3ec3);
  level callback::add(#"hash_7432621eb6a7f04", &function_aea7873862de6fad);
  level callback::add(#"player_death", &on_player_death);
  level callback::add("on_turned", &on_turned);
  level callback::add(#"hash_285de7f1c47ba90d", &function_66eebfc0261222f6);
  scene::function_85b13b837056bc8b(&function_a9ae270d95b3b322);
  scene::function_53de0775d8452750(&function_2f16d001245d787);

  if(!isDefined(level.var_15b710391cd54936)) {
    level.var_15b710391cd54936 = &function_3cdfc8bcd8fef4b3;
  }

  level thread function_cd1fa76653c57dc2();
}

function function_cd1fa76653c57dc2() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2b>", "<dev string:x44>", &function_c412a45ddbb8a7d7, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_c412a45ddbb8a7d7() {
  while(true) {
    var_40fbc79658a286a8 = undefined;
    var_5291f8a8abc4dda7 = undefined;
    var_6c4ce348efa81d00 = undefined;
    var_28d182dbfd6e3007 = undefined;
    var_5fc3ad6fbe6ed844 = undefined;
    var_441b6045cd41bd4f = undefined;

    foreach(player in level.players) {
      if(player overlord::function_2a4336a2a72f769c()) {
        var_40fbc79658a286a8 = getxhashsourcename(player.var_5d3b2a20a597a075.eventref);
        var_28d182dbfd6e3007 = getxhashsourcename(player.var_3f334ef2f451c86[player.var_3f334ef2f451c86.size - 1]);
        break;
      }
    }

    foreach(player in level.players) {
      if(player overlord::function_5b9a94f0c7f2bb5b()) {
        var_5291f8a8abc4dda7 = getxhashsourcename(player.var_54025b165a4e02d8.conversationname);
        var_5fc3ad6fbe6ed844 = getxhashsourcename(player.var_3f334ef2f451c86[player.var_3f334ef2f451c86.size - 1]);
        break;
      }
    }

    if(isDefined(level.var_c97699fb53d374ee.var_d3b97339fa760067)) {
      var_6c4ce348efa81d00 = getxhashsourcename(level.var_c97699fb53d374ee.var_d3b97339fa760067);
    }

    foreach(player in level.players) {
      if(isDefined(player.var_cb00b5dec3739246)) {
        var_441b6045cd41bd4f = getxhashsourcename(player.var_cb00b5dec3739246);
        break;
      }
    }

    printtoscreen2d(500, 375, "<dev string:x74>" + (var_40fbc79658a286a8 ?? "<dev string:x90>"), isDefined(var_40fbc79658a286a8) ? (0, 1, 0) : (1, 0, 0), 1.5);
    printtoscreen2d(500, 400, "<dev string:x95>" + (var_28d182dbfd6e3007 ?? "<dev string:x90>"), isDefined(var_28d182dbfd6e3007) ? (0, 1, 0) : (1, 0, 0), 1.5);
    printtoscreen2d(500, 425, "<dev string:xb4>" + (var_5291f8a8abc4dda7 ?? "<dev string:x90>"), isDefined(var_5291f8a8abc4dda7) ? (0, 1, 0) : (1, 0, 0), 1.5);
    printtoscreen2d(500, 450, "<dev string:xd7>" + (var_5fc3ad6fbe6ed844 ?? "<dev string:x90>"), isDefined(var_5fc3ad6fbe6ed844) ? (0, 1, 0) : (1, 0, 0), 1.5);
    printtoscreen2d(500, 475, "<dev string:xfd>" + (var_6c4ce348efa81d00 ?? "<dev string:x90>"), isDefined(var_6c4ce348efa81d00) ? (0, 1, 0) : (1, 0, 0), 1.5);
    printtoscreen2d(500, 500, "<dev string:x118>" + (var_441b6045cd41bd4f ?? "<dev string:x90>"), isDefined(var_441b6045cd41bd4f) ? (0, 1, 0) : (1, 0, 0), 1.5);
    waitframe();
  }
}

function function_a9ae270d95b3b322() {
  if(utility::flag("exfil_start")) {
    return;
  }

  foreach(player in level.players) {
    player val::set("zm_vo", "allow_battlechatter_vo", 0);
  }

  overlord::function_2fb527a541b257(0);
  player_banter::function_575495aebfd95d01(1);
}

function function_2f16d001245d787() {
  foreach(player in level.players) {
    player val::reset("zm_vo", "allow_battlechatter_vo");
  }

  player_banter::function_575495aebfd95d01(0);
  overlord::function_2fb527a541b257(1);
}

function function_8c1a12974bd11f01(var_8984c1f1eeea88ec, var_1c360473c4174a43, var_6c43076207412790, var_90ab92fc48d46107 = 0) {
  if(!isalive(self)) {
    return 0;
  }

  if(!var_90ab92fc48d46107) {
    foreach(flag in level.var_bbe2ae9963c25f75) {
      if(level utility::flag(flag)) {
        return 0;
      }
    }
  }

  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(player_banter::function_4e1aff6241ebea8()) {
    player_banter::function_850de641659a4090();
  }

  var_db75d3de862ce072 = player_banter::function_3b5ae9db63bad39(var_8984c1f1eeea88ec, [self]);

  if(!var_db75d3de862ce072 && var_1c360473c4174a43) {
    var_db75d3de862ce072 = level battlechatter_mp::trysaylocalsound(self, var_1c360473c4174a43, var_6c43076207412790);
  }

  return var_db75d3de862ce072;
}

function function_ea6b1a6950749adb() {
  level.var_97d7c13d242bcb15 = &function_e79f0d8041b37c08;
  var_bdcb166b4dec597f = getscriptbundlenames("battlechatterlist");

  if(isDefined(level.gamemodebundle.battlechatterlist)) {
    if(isxhashasset(level.gamemodebundle.battlechatterlist)) {
      var_5ecbf573f88f8958 = level.gamemodebundle.battlechatterlist;
    } else {
      var_5ecbf573f88f8958 = hashcat(%"hash_1ea8b4cc1ebd1ff5", level.gamemodebundle.battlechatterlist);
    }
  }

  foreach(var_44da61be28eab612 in var_bdcb166b4dec597f) {
    if(var_44da61be28eab612 === var_5ecbf573f88f8958) {
      continue;
    }

    s_bundle = getscriptbundle(var_44da61be28eab612);

    if(isDefined(s_bundle)) {
      foreach(event in s_bundle.battlechatterevents) {
        if(!isDefined(level.bcinfo[event.eventname])) {
          battlechatter_mp::function_28c0b45728c50f98(event);
        }
      }

      if(isarray(s_bundle.pingevents)) {
        foreach(event in s_bundle.pingevents) {
          if(!isDefined(level.bcinfo[event.eventname])) {
            battlechatter_mp::function_28c0b45728c50f98(event);
          }
        }
      }
    }
  }

  level.var_c549dc94926fcc57 = &function_76d0d7d1ca7114b3;
}

function function_76d0d7d1ca7114b3(soundtype) {
  if(soundtype == #"bc_status_inform_on_your_six") {
    return false;
  }

  var_c1ee09583a26ff0b = 0;

  foreach(var_7754d41bef2a60a7 in self.bcinfolastsaytimes) {
    if(var_7754d41bef2a60a7 > var_c1ee09583a26ff0b) {
      var_c1ee09583a26ff0b = var_7754d41bef2a60a7;
    }
  }

  if(gettime() - var_c1ee09583a26ff0b < 4000) {
    return false;
  }

  return true;
}

function function_e79f0d8041b37c08(var_25d80124122c8304, pingindex) {
  if(!isPlayer(self)) {
    return;
  }

  self endon(#"disconnect");

  if(isDefined(var_25d80124122c8304)) {
    var_8f61757e9d1e9a0e = var_25d80124122c8304.type ?? var_25d80124122c8304.model;
  }

  var_6675b0888e2dbc2 = self function_689a4266a29aac13(pingindex);

  if(function_4c1b7cae739d9840(var_6675b0888e2dbc2) && !isent(var_25d80124122c8304)) {
    var_c8692c885ac9b10d = var_25d80124122c8304 function_f911103fc8a0b6e7();

    if(isagent(var_c8692c885ac9b10d)) {
      var_8d9916b163b2fd6b = var_c8692c885ac9b10d;
    }
  } else if(function_4095a4f8e53eb368(var_6675b0888e2dbc2)) {
    if(isagent(var_25d80124122c8304)) {
      var_8d9916b163b2fd6b = var_25d80124122c8304;
    } else if(isDefined(var_25d80124122c8304) && var_25d80124122c8304 vehicle::is_vehicle()) {
      var_b0ffacaa19dc1b6c = var_25d80124122c8304;
    }
  }

  if(var_b0ffacaa19dc1b6c) {
    return battlechatter_mp::function_694f04feb7ef7c08(#"ping_vehicle_generic_neutral");
  }

  if(var_8d9916b163b2fd6b) {
    iprintln("<dev string:x136>");

    if(var_8d9916b163b2fd6b.team != self.team) {
      if(var_8d9916b163b2fd6b.subclass == "zombie_hellhound") {
        return battlechatter_mp::function_694f04feb7ef7c08(#"ping_hellhound");
      } else if(isDefined(var_8d9916b163b2fd6b.aicategory)) {
        var_88d13efd88d2ed1 = getaiarrayinradius(var_8d9916b163b2fd6b.origin, 700, var_8d9916b163b2fd6b.team);

        if(var_88d13efd88d2ed1.size >= 10) {
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_f10a2d22ec9323d6");
        } else {
          switch (var_8d9916b163b2fd6b.aicategory) {
            case #"hash_84fcf5e68d7230b2":
              return battlechatter_mp::function_694f04feb7ef7c08(#"hash_92665c161fc68e36");
            case #"hash_8c089e813083e510":
              return battlechatter_mp::function_694f04feb7ef7c08(#"ping_special_elite");
            case #"hash_7b0e2f2ed84f34":
            case #"hash_4e47eb6c32f5b165":
              return battlechatter_mp::function_694f04feb7ef7c08(#"ping_special_elite");
            case #"hash_7e8a002ed096276c":
              return battlechatter_mp::function_694f04feb7ef7c08(#"ping_boss_zombie");
          }
        }
      }
    }

    return;
  }

  if(function_4c1b7cae739d9840(var_6675b0888e2dbc2)) {
    iprintln("<dev string:x15a>");

    itembundlename = common_item::function_33a2c00e46263d99(var_25d80124122c8304);

    if(isDefined(itembundlename)) {
      itembundle = getscriptbundle(itembundlename);

      if(isDefined(itembundle.pingvo)) {
        return itembundle.pingvo;
      }
    }

    if(isDefined(var_8f61757e9d1e9a0e) && (isDefined(var_25d80124122c8304.s_perk_machine) || isDefined(var_25d80124122c8304.entity.s_perk_machine))) {
      var_4e911727d39d6c68 = getxhash(var_8f61757e9d1e9a0e);

      switch (var_4e911727d39d6c68) {
        case #"t10_zm_machine_wunderfizz":
        case #"sat_zm_machine_wunderfizz":
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_d840ca3d4a673f21");
        case #"t10_zm_machine_deadshot":
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_b2442bd713b5c87a");
        case #"t10_zm_machine_death_perception":
          return battlechatter_mp::function_694f04feb7ef7c08(#"ping_perk_machine_death_perception");
        case #"t10_zm_machine_elemental_pop":
          return battlechatter_mp::function_694f04feb7ef7c08(#"ping_perk_machine_elemental_pop");
        case #"t10_zm_machine_juggernog":
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_27a818dfa76ad413");
        case #"t10_zm_machine_m_mod":
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_b542b4c02ee40de8");
        case #"t10_zm_machine_phd_flopper":
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_5bdc975dfd89f980");
        case #"t10_zm_machine_quick_revive":
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_5b1ae39f5de3b48c");
        case #"t10_zm_machine_speed_cola":
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_56ef57884b5ec460");
        case #"t10_zm_machine_staminup":
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_709621bd391d820e");
        case #"t10_zm_machine_vulture_aid":
          return battlechatter_mp::function_694f04feb7ef7c08(#"ping_perk_machine_vulture_aid");
        case #"hash_4034d9dd5bc0ddaa":
        case #"t10_zm_machine_d_mod":
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_a36afac8c79ea1fa");
        case #"sat_zm_machine_w_mod":
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_c2fe9a832c43c42b");
        case #"sat_zm_machine_z_mod":
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_c8eec66ea8257c2e");
      }

      return battlechatter_mp::function_694f04feb7ef7c08(#"hash_c8eec66ea8257c2e");
    } else if(isDefined(var_8f61757e9d1e9a0e) && (issubstr(var_8f61757e9d1e9a0e, "wallbuy") || issubstr(var_8f61757e9d1e9a0e, "chalk"))) {
      if(issubstr(var_8f61757e9d1e9a0e, "armor")) {
        return battlechatter_mp::function_694f04feb7ef7c08(#"ping_loot_armor");
      }

      return battlechatter_mp::function_694f04feb7ef7c08(#"hash_f1a6082d11c9008b");
    } else if(isDefined(var_8f61757e9d1e9a0e) && issubstr(var_8f61757e9d1e9a0e, "mystery_box")) {
      return battlechatter_mp::function_694f04feb7ef7c08(#"ping_mystery_box");
    } else if(var_25d80124122c8304.entity == level.var_f7b4ed545fb97f9b.mdl) {
      return battlechatter_mp::function_694f04feb7ef7c08(#"ping_zm_rampage_inducer");
    } else if(isDefined(var_8f61757e9d1e9a0e)) {
      var_55a29f99a0cef238 = getxhash(var_8f61757e9d1e9a0e);

      switch (var_55a29f99a0cef238) {
        case #"zm_sat_exfil_phone_booth":
          return battlechatter_mp::function_694f04feb7ef7c08(#"ping_phone");
        case #"sat_zm_quest_scarab_pap":
        case #"t10_zm_pap_fxanim":
        case #"hash_dbcfb9e19ad0a202":
        case #"sat_zm_pap_clean_fxanim":
          return battlechatter_mp::function_694f04feb7ef7c08(#"ping_pap");
        case #"t10_zm_tentacle_switch":
        case #"sat_zm_saw_blade_trap_switch":
        case #"t10_zm_dark_aether_field_generator":
        case #"sat_zm_saw_blade_trap":
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_6a266630b539ce53");
        case #"t10_zm_ammo_cache":
        case #"sat_zm_ammo_cache":
          return battlechatter_mp::function_694f04feb7ef7c08(#"ping_ammo_cache");
        case #"sat_zm_obelisk_tesla_tower_silver_scriptable":
        case #"sat_zm_obelisk_tesla_tower_set_scriptable":
          return battlechatter_mp::function_694f04feb7ef7c08(#"ping_zm_trial_machine");
        case #"t10_zm_gobblegum_machine":
          return battlechatter_mp::function_694f04feb7ef7c08(#"ping_zm_gobblegum_machine");
        case #"hash_d17ad532e30ab51e":
          return battlechatter_mp::function_694f04feb7ef7c08(#"ping_zm_jump_pad");
        case #"hash_d89c27d5c6c4e70b":
          if((utility::cointoss() || getdvarint(@ "hash_d205ed9ddf11b78a", 0)) && function_c8eac744bb525580() && battlechatter_mp::function_fb3633bb3479f698(#"hash_3c449568413f4815")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_3c449568413f4815");
          } else {
            return battlechatter_mp::function_694f04feb7ef7c08(#"ping_zipline");
          }
        case #"t10_zm_arsenal":
          return battlechatter_mp::function_694f04feb7ef7c08(#"ping_zm_arsenal");
        case #"t10_zm_machine_crafting_set_table":
          return battlechatter_mp::function_694f04feb7ef7c08(#"ping_zm_crafting_table");
        case #"zm_t10_bloodstone_rampart_cannon":
          if(battlechatter_mp::function_fb3633bb3479f698(#"hash_9d25ca83e43e614c")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_9d25ca83e43e614c");
          }
        case #"teleport_portal_zm_t10":
          if(battlechatter_mp::function_fb3633bb3479f698(#"hash_459d86c13783a22c")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_459d86c13783a22c");
          }
        case #"teleport_portal_zm_t10_red":
          if(battlechatter_mp::function_fb3633bb3479f698(#"hash_df519295515da7c")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_df519295515da7c");
          }
        case #"t10_zm_fasttravel_slide_switch":
          if(battlechatter_mp::function_fb3633bb3479f698(#"hash_edad429dc67c4876")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_edad429dc67c4876");
          }
        case #"teleport_portal_zm_t10_nofx":
          if(battlechatter_mp::function_fb3633bb3479f698(#"hash_f4f2a6e8970bb934")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_f4f2a6e8970bb934");
          }
        case #"teleport_portal_zm_t10_red_topaz":
          if(battlechatter_mp::function_fb3633bb3479f698(#"hash_e6b6728925efc30c")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_e6b6728925efc30c");
          }
        case #"t10_zm_zipline_icon":
          if(battlechatter_mp::function_fb3633bb3479f698(#"hash_9aaa7f2c930abb65")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_9aaa7f2c930abb65");
          }
        case #"aether_elevator_portal":
          if(battlechatter_mp::function_fb3633bb3479f698(#"hash_e6b08d05316165b5")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_e6b08d05316165b5");
          }
        case #"fasttravel_zm_t10":
          if(battlechatter_mp::function_fb3633bb3479f698(#"hash_b5d6ae01376c095d")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_b5d6ae01376c095d");
          }
        case #"hash_e94f641961172ef0":
          if(battlechatter_mp::function_fb3633bb3479f698(#"hash_26b2364f2476f421")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_26b2364f2476f421");
          }
        case #"sat_zm_interact_locust":
          if(battlechatter_mp::function_fb3633bb3479f698(#"hash_5b454106101b250d") && (var_25d80124122c8304.var_464c79a1c25fb248 == "enter" || var_25d80124122c8304.var_464c79a1c25fb248 == "exit")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_5b454106101b250d");
          } else if(battlechatter_mp::function_fb3633bb3479f698(#"hash_bf109276ea0f75c3") && var_25d80124122c8304.var_83e697c7b205b6a0) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_bf109276ea0f75c3");
          }
        case #"hash_b486b3ec1e1eebdb":
          if(battlechatter_mp::function_fb3633bb3479f698(#"hash_55b09063ff08a79c")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_55b09063ff08a79c");
          }
        case #"ncfd_pedestal_vfx":
          if(battlechatter_mp::function_fb3633bb3479f698(#"hash_4e40ddd38e60be9a")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_4e40ddd38e60be9a");
          }
        case #"hash_a29a5904532569af":
          if(battlechatter_mp::function_fb3633bb3479f698(#"hash_4d799a5623ce53ea")) {
            return battlechatter_mp::function_694f04feb7ef7c08(#"hash_4d799a5623ce53ea");
          }
        case #"zm_sat_firefly_pap_wood_barrier_02_left":
        case #"zm_sat_doorbuy_ping":
        case #"hash_ab4e67dc768ea764":
        case #"cp_mp_doorbuy_minimap_double_door_pingable":
        case #"cp_mp_doorbuy_minimap":
        case #"hash_ce97194b3427ffa2":
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_36e08540b5479900");
        case #"sat_zm_timetravel_timewarp":
          return battlechatter_mp::function_694f04feb7ef7c08(#"hash_687f63c9df3a2c9");
        case #"sat_zm_zombie_virgil_metabone_ping":
          return battlechatter_mp::function_694f04feb7ef7c08(#"ping_boss_zombie");
        case #"hash_f08cb493f6ad0f5e":
        default:
          return battlechatter_mp::function_694f04feb7ef7c08(#"ping_location_go");
      }
    }

    return;
  }

  if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(4)) {
    return #"hash_fe627f96d984fd11";
  }

  if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(6)) {
    gscobjectiveid = self calloutmarkerping_getgscobjectiveindex(pingindex);

    if(isarray(level.var_d59cf14644e9665e.var_c7cfc464905e7bcd)) {
      foreach(s_exfil in level.var_d59cf14644e9665e.var_c7cfc464905e7bcd) {
        if(s_exfil.var_c6883f07ae9a466 == gscobjectiveid) {
          return battlechatter_mp::function_694f04feb7ef7c08(#"ping_phone");
        }
      }
    }
  }
}

function private function_2470eb5923acd798(var_85f9b34a2668217c) {
  if(isPlayer(self)) {
    dialogue_speaker::function_b0416685f20159bb(var_85f9b34a2668217c);
    return;
  }

  dialogue_speaker::add(var_85f9b34a2668217c);
}

function private function_c29df0727767e729(var_8f504e21a91cd373) {
  if(isPlayer(self)) {
    dialogue_speaker::function_9ae8803cdfe7e69a(var_8f504e21a91cd373);
    return;
  }

  dialogue_speaker::remove(var_8f504e21a91cd373);
}

function function_8e6f42288af40642() {}

function function_3cdfc8bcd8fef4b3(a_players, str_vo_alias) {
  if(utility::flag("skip_powerup_vo") || utility::flag("special_round_vo_active")) {
    return;
  }

  overlord::function_724ca7b94bf1fb66(1);
  str_vo_alias = function_157326aa0e824343(self.str_powerup) ?? str_vo_alias;

  if(!isDefined(level.var_3c999517dff5f961)) {
    level.var_3c999517dff5f961 = 0;
  }

  while(level.var_3c999517dff5f961 > 0) {
    waitframe();
  }

  level.var_3c999517dff5f961++;

  foreach(player in a_players) {
    if(!isDefined(player) || player utility::ent_flag("scene_active") || player isplayingxcam()) {
      continue;
    }

    player val::set("powerup_announcer_vo", "allow_battlechatter_vo", 0);
    player utility::delaythreadendon(1.25, "disconnect", &val::reset, "powerup_announcer_vo", "allow_battlechatter_vo");
    player namespace_9d8e359c3b1041e5::playsoundtoplayersharedfunc(str_vo_alias, player);
  }

  wait 1;
  level.var_3c999517dff5f961--;

  if(level.var_3c999517dff5f961 <= 0) {
    overlord::function_724ca7b94bf1fb66(0);
  }
}

function function_bf5218ef598f0235(str_vo_alias, delay, priority, timeout, a_players) {
  if(!isDefined(str_vo_alias)) {
    return;
  }

  overlord::function_29d8b7aaf2aa133a();
  overlord::function_724ca7b94bf1fb66(1);

  if(isDefined(a_players)) {
    foreach(player in a_players) {
      player namespace_9d8e359c3b1041e5::playsoundtoplayersharedfunc(str_vo_alias, player);
    }

    wait lookupsoundlength(str_vo_alias, 1) / 1000;
  } else {
    level dialogue::say(str_vo_alias, priority, timeout, undefined, delay);
  }

  overlord::function_724ca7b94bf1fb66(0);
}

function function_55319be40b828f47(var_8fd3eb7841f45192, var_84c9dd7e50ec65ec) {
  if(isstring(var_8fd3eb7841f45192)) {
    var_8fd3eb7841f45192 = getxhash(var_8fd3eb7841f45192);
  }

  level.var_6d48ad2969d1b8b1.var_a69fccf9d3f1d585[var_8fd3eb7841f45192] = var_84c9dd7e50ec65ec;

  devgui::function_9082edeb5db93280("<dev string:x182>");
  var_a3fd068127cc93c9 = getxhashsourcename(var_8fd3eb7841f45192);
  devgui::function_cd4e263c1f3018ae(var_a3fd068127cc93c9, "<dev string:x1a5>" + var_a3fd068127cc93c9, &function_9350c498c333bea7);
  devgui::function_77df7fe7dd273e10();
}

function function_9350c498c333bea7(params) {
  var_8fd3eb7841f45192 = params[0];

  if(isDefined(var_8fd3eb7841f45192)) {
    level thread function_bf5218ef598f0235(function_157326aa0e824343(var_8fd3eb7841f45192));
  }
}

function function_157326aa0e824343(var_8fd3eb7841f45192) {
  if(isstring(var_8fd3eb7841f45192)) {
    var_8fd3eb7841f45192 = getxhash(var_8fd3eb7841f45192);
  }

  if(isarray(level.var_6d48ad2969d1b8b1.var_a69fccf9d3f1d585[var_8fd3eb7841f45192])) {
    return utility::array_random(level.var_6d48ad2969d1b8b1.var_a69fccf9d3f1d585[var_8fd3eb7841f45192]);
  }

  return level.var_6d48ad2969d1b8b1.var_a69fccf9d3f1d585[var_8fd3eb7841f45192];
}

function function_8464c50734af5965() {
  level callback::add(#"zm_mq_quest_complete", &function_c0b0828d1107c141);

  function_4f8e4f0072eb1938();
}

function function_2ebd003f037b5c32(params) {
  str_vo_alias = utility::array_random(params);

  if(isDefined(str_vo_alias)) {
    level thread function_bf5218ef598f0235(str_vo_alias);
  }
}

function function_4f8e4f0072eb1938() {
  devgui::function_9082edeb5db93280("<dev string:x1c1>");
  devgui::function_cd4e263c1f3018ae("<dev string:x1e2>", "<dev string:x1ec>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x261>", "<dev string:x26b>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x2a6>", "<dev string:x2b4>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x2ef>", "<dev string:x2fa>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x335>", "<dev string:x33f>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x37a>", "<dev string:x385>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x3c0>", "<dev string:x3c5>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x400>", "<dev string:x412>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x44d>", "<dev string:x458>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x493>", "<dev string:x49d>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x4d8>", "<dev string:x4e5>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x525>", "<dev string:x536>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x571>", "<dev string:x585>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x5c0>", "<dev string:x5c8>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x603>", "<dev string:x612>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x64d>", "<dev string:x664>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x69f>", "<dev string:x6b8>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x6ff>", "<dev string:x718>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x789>", "<dev string:x78e>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x7d2>", "<dev string:x7da>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x821>", "<dev string:x82d>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x878>", "<dev string:x87f>", &function_2ebd003f037b5c32);
  devgui::function_cd4e263c1f3018ae("<dev string:x8c5>", "<dev string:x8d1>", &function_2ebd003f037b5c32);
  devgui::function_77df7fe7dd273e10();
}

function function_c0b0828d1107c141(params, var_547f2b331a4cfe23) {
  function_55319be40b828f47(#"game_over", [#"hash_6e9994f8e50ccd8f", #"hash_6e9995f8e50ccf42", #"hash_6e9996f8e50cd0f5"]);
  function_55319be40b828f47(#"full_ammo", #"hash_4c62462c3023f1d6");
  function_55319be40b828f47(#"double_points", #"hash_4c51252c30154690");
  function_55319be40b828f47(#"insta_kill", #"hash_4c7d482c303abcf4");
  function_55319be40b828f47(#"fire_sale", #"hash_4c58302c301b77ef");
  function_55319be40b828f47(#"full_armor", #"hash_4c62412c3023e957");
  function_55319be40b828f47(#"nuke", #"hash_4c73482c3032686f");
  function_55319be40b828f47(#"bonus_points_team", #"hash_4c65292c3025f666");
  function_55319be40b828f47(#"full_power", #"hash_4c58312c301b79a2");
  function_55319be40b828f47(#"free_perk", #"hash_4c9c292c305538d6");
  function_55319be40b828f47(#"hash_82dd371e8c64b3f7", #"hash_c710fde6016ddd76");
  function_55319be40b828f47(#"hash_4546914e6080ced2", [#"hash_f9d182093bba0d8e", #"hash_f9d181093bba0bdb"]);
  magicbox::function_193ed9e2a7303c24(#"bunny_sound_mq_completed");

  if(var_547f2b331a4cfe23) {
    function_4f8e4f0072eb1938();
  }
}

function function_3bfffce632543338(var_f4b6d1cabea0bba1) {
  if(getdvarint(@ "hash_301b2077572fe731", 0)) {
    return false;
  }

  if(gettime() < self.var_6d48ad2969d1b8b1.var_e7ad2f6f6fb50f46[var_f4b6d1cabea0bba1]) {
    return true;
  }

  return false;
}

function function_444fab735389cd10(var_f4b6d1cabea0bba1, var_64445e29e30b138d) {
  if(!isDefined(self.var_6d48ad2969d1b8b1)) {
    self.var_6d48ad2969d1b8b1 = {};
  }

  self.var_6d48ad2969d1b8b1.var_e7ad2f6f6fb50f46[var_f4b6d1cabea0bba1] = gettime() + var_64445e29e30b138d;
}

function function_e8e3ebe31c2c48bb(str_vo_alias, var_98e5ca58d13c9029 = 0, var_f4b6d1cabea0bba1 = str_vo_alias, var_91cb9135ca1722dd = self) {
  b_success = 0;

  if(!var_91cb9135ca1722dd function_3bfffce632543338(var_f4b6d1cabea0bba1)) {
    b_success = dialogue::say(str_vo_alias);

    if(b_success) {
      var_91cb9135ca1722dd function_444fab735389cd10(var_f4b6d1cabea0bba1, var_98e5ca58d13c9029);
    }
  }

  return b_success;
}

function private function_e4b91ef97fc5eb0c(var_f4b6d1cabea0bba1) {
  if(getdvarint(@ "hash_301b2077572fe731", 0)) {
    return false;
  }

  if(gettime() < self.var_6d48ad2969d1b8b1.var_7e3a2cf03c54cfdf) {
    return true;
  }

  if(gettime() < self.var_6d48ad2969d1b8b1.var_e7ad2f6f6fb50f46[var_f4b6d1cabea0bba1]) {
    return true;
  }

  return false;
}

function function_5b2e2ad6f7c61c71(var_6910614316cc9571, var_98e5ca58d13c9029 = 4000, var_f4b6d1cabea0bba1 = var_6910614316cc9571, n_delay, var_a1228d7df1024e64, var_93614d161d75b206) {
  b_success = 0;

  if(!function_e4b91ef97fc5eb0c(var_f4b6d1cabea0bba1)) {
    b_success = battlechatter_mp::trysaylocalsound(self, var_6910614316cc9571, n_delay, undefined, undefined, undefined, undefined, var_a1228d7df1024e64, var_93614d161d75b206);

    if(b_success) {
      function_2eca337ff0ec3a94(var_f4b6d1cabea0bba1, var_98e5ca58d13c9029);
    }
  }

  return b_success;
}

function private function_2eca337ff0ec3a94(var_f4b6d1cabea0bba1, var_64445e29e30b138d) {
  if(!isDefined(self.var_6d48ad2969d1b8b1)) {
    self.var_6d48ad2969d1b8b1 = {
      #var_7e3a2cf03c54cfdf: 0, #var_e7ad2f6f6fb50f46: []
    };
  }

  if(isDefined(var_f4b6d1cabea0bba1) && isDefined(var_64445e29e30b138d)) {
    self.var_6d48ad2969d1b8b1.var_e7ad2f6f6fb50f46[var_f4b6d1cabea0bba1] = gettime() + var_64445e29e30b138d;
  }

  self.var_6d48ad2969d1b8b1.var_7e3a2cf03c54cfdf = gettime() + 4000;
}

function private on_player_connect(params) {
  self.var_6d48ad2969d1b8b1 = {
    #var_7e3a2cf03c54cfdf: 0, #var_e7ad2f6f6fb50f46: []
  };
}

function private function_1bf279745a381587(params) {
  self endon(#"disconnect");
  wait 1;

  if(!level.var_41e82ca9c2b4c55a) {
    function_5b2e2ad6f7c61c71(#"bc_status_player_last_stand", undefined, undefined, undefined, 1);

    if(isDefined(level.var_f160fb49d8c92d86)) {
      level thread[[level.var_f160fb49d8c92d86]](self);
    }
  }
}

function private function_fd16026764564748(params) {
  reviver = params.reviver;

  if(!isPlayer(reviver) || reviver == self) {
    return;
  }

  if(!isDefined(self.var_7a65a0af1a321257)) {
    self.var_7a65a0af1a321257 = reviver;
  }
}

function private function_b0f8cce4da821455(params) {
  reviver = params.reviver;

  if(!isPlayer(reviver) || reviver == self) {
    return;
  }

  var_4607de743dca5547 = utility::cointoss() || getdvarint(@ "hash_d205ed9ddf11b78a", 0);

  if(function_630da3147425980f()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_12bb17631972610b")) {
      var_b7ccbea27e88a8e7 = #"hash_12bb17631972610b";
    } else {
      var_b7ccbea27e88a8e7 = #"bc_status_action_reviving";
    }
  } else if(function_7ed0a81efeb7904c()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_2cf18ea759e7929a")) {
      var_b7ccbea27e88a8e7 = #"hash_2cf18ea759e7929a";
    } else {
      var_b7ccbea27e88a8e7 = #"bc_status_action_reviving";
    }
  } else if(function_d3785c098ea1f74b()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_298600705e485a23")) {
      var_b7ccbea27e88a8e7 = #"hash_298600705e485a23";
    } else {
      var_b7ccbea27e88a8e7 = #"bc_status_action_reviving";
    }
  } else if(function_8d8f944f384d6c84()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_db1d01650153238a")) {
      var_b7ccbea27e88a8e7 = #"hash_db1d01650153238a";
    } else {
      var_b7ccbea27e88a8e7 = #"bc_status_action_reviving";
    }
  } else if(function_ffbc5f3a740d86ad()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_be3a2729d7689499")) {
      var_b7ccbea27e88a8e7 = #"hash_be3a2729d7689499";
    } else {
      var_b7ccbea27e88a8e7 = #"bc_status_action_reviving";
    }
  } else if(function_eecd287e5dbc7e44()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_de5c78785596cc20")) {
      var_b7ccbea27e88a8e7 = #"hash_de5c78785596cc20";
    } else {
      var_b7ccbea27e88a8e7 = #"bc_status_action_reviving";
    }
  } else if(function_91b0f0914eff4e9d()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_faf99a4ebcad6cf")) {
      var_b7ccbea27e88a8e7 = #"hash_faf99a4ebcad6cf";
    } else {
      var_b7ccbea27e88a8e7 = #"bc_status_action_reviving";
    }
  } else if(function_c95e49b138c4dbe6()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_bb635f6e8b23b0c8")) {
      var_b7ccbea27e88a8e7 = #"hash_bb635f6e8b23b0c8";
    } else {
      var_b7ccbea27e88a8e7 = #"bc_status_action_reviving";
    }
  } else {
    var_b7ccbea27e88a8e7 = #"bc_status_action_reviving";
  }

  if(reviver function_630da3147425980f()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_1cdbd60dd7762adb")) {
      var_416dbb47b06df47 = #"hash_1cdbd60dd7762adb";
    } else {
      var_416dbb47b06df47 = #"bc_status_player_revived";
    }
  } else if(reviver function_7ed0a81efeb7904c()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_2b10a57e243777cc")) {
      var_416dbb47b06df47 = #"hash_2b10a57e243777cc";
    } else {
      var_416dbb47b06df47 = #"bc_status_player_revived";
    }
  } else if(reviver function_d3785c098ea1f74b()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_3b3d167ed9ac2273")) {
      var_416dbb47b06df47 = #"hash_3b3d167ed9ac2273";
    } else {
      var_416dbb47b06df47 = #"bc_status_player_revived";
    }
  } else if(reviver function_8d8f944f384d6c84()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_2a2e48cb51b87ebc")) {
      var_416dbb47b06df47 = #"hash_2a2e48cb51b87ebc";
    } else {
      var_416dbb47b06df47 = #"bc_status_player_revived";
    }
  } else if(reviver function_ffbc5f3a740d86ad()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_5e71f3aabde8a65")) {
      var_416dbb47b06df47 = #"hash_5e71f3aabde8a65";
    } else {
      var_416dbb47b06df47 = #"bc_status_player_revived";
    }
  } else if(reviver function_eecd287e5dbc7e44()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_2e6cac7356cd7166")) {
      var_416dbb47b06df47 = #"hash_2e6cac7356cd7166";
    } else {
      var_416dbb47b06df47 = #"bc_status_player_revived";
    }
  } else if(reviver function_91b0f0914eff4e9d()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_5a481e1108e32daf")) {
      var_416dbb47b06df47 = #"hash_5a481e1108e32daf";
    } else {
      var_416dbb47b06df47 = #"bc_status_player_revived";
    }
  } else if(reviver function_c95e49b138c4dbe6()) {
    if(var_4607de743dca5547 && battlechatter_mp::function_fb3633bb3479f698(#"hash_68b280795d1896e")) {
      var_416dbb47b06df47 = #"hash_68b280795d1896e";
    } else {
      var_416dbb47b06df47 = #"bc_status_player_revived";
    }
  } else {
    var_416dbb47b06df47 = #"bc_status_player_revived";
  }

  if(isDefined(level.var_e96fb1642242269f) && [[level.var_e96fb1642242269f]](self, reviver, var_416dbb47b06df47, var_b7ccbea27e88a8e7)) {
    self.var_7a65a0af1a321257 = undefined;
    return;
  }

  if(battlechatter_mp::function_fb3633bb3479f698(var_b7ccbea27e88a8e7) && self.var_7a65a0af1a321257 == reviver) {
    b_success = reviver function_5b2e2ad6f7c61c71(var_b7ccbea27e88a8e7, 15000, #"hash_cc0824fdc1f248d6");
  }

  if(!b_success) {
    return;
  }

  wait 3;

  if(battlechatter_mp::function_fb3633bb3479f698(var_416dbb47b06df47)) {
    b_success = function_5b2e2ad6f7c61c71(var_416dbb47b06df47, 15000, #"hash_833e92eeee7a04a4");
  }

  self.var_7a65a0af1a321257 = undefined;
}

function private on_player_spawned(params) {
  thread function_66f7ef62bd487d53();
  self.var_7a65a0af1a321257 = undefined;
  self notify(#"hash_e261f61410898d60");
}

function private function_66f7ef62bd487d53() {
  self notify(#"hash_8d018abb098d61e9");
  self endon(#"hash_8d018abb098d61e9");
  self endon(#"death_or_disconnect");
  var_46a827761402492a = 10;
  var_8b1aa7fcb59ee32a = 1000;

  while(true) {
    b_success = 0;
    var_187448a86b914658 = getaiarrayinradius(self.origin, 150, level.var_ece703e3d116381c);

    if(var_187448a86b914658.size >= var_46a827761402492a) {
      var_ec3f63a60581ef9c = 0;
      var_716687ea4ee25e8e = 0;

      foreach(ai in var_187448a86b914658) {
        if(ai.enemy === self) {
          if(math::is_point_in_front(ai.origin)) {
            var_ec3f63a60581ef9c++;
            continue;
          }

          var_716687ea4ee25e8e++;
        }
      }

      if(var_ec3f63a60581ef9c >= 3 && var_716687ea4ee25e8e >= 3 && function_f2b305dd9c5b8644()) {
        b_success = function_5b2e2ad6f7c61c71(#"hash_8f4d37186019f7d3", 90000, #"hash_b4a56cf11d93e178");

        if(b_success) {
          wait 4.5;
        }
      }
    }

    if(!b_success) {
      wait 1;
      continue;
    }

    if(isDefined(level.var_da39da765644d065)) {
      if(isDefined(level.var_6f48cd55dc6feea7)) {
        level thread[[level.var_6f48cd55dc6feea7]](self);
      }

      wait 1;
      continue;
    }

    var_a973697b8fe90e80 = utility::get_array_of_closest(self.origin, level.players, [self], undefined, var_8b1aa7fcb59ee32a);

    foreach(other_player in var_a973697b8fe90e80) {
      if(other_player function_205ccdaddcc68c66(self, var_8b1aa7fcb59ee32a)) {
        b_success = 0;

        if(other_player function_c8eac744bb525580() && (utility::cointoss() || getdvarint(@ "hash_d205ed9ddf11b78a", 0))) {
          if(function_630da3147425980f() && battlechatter_mp::function_fb3633bb3479f698(#"hash_d198da0f714398ed")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_d198da0f714398ed");
          } else if(function_7ed0a81efeb7904c() && battlechatter_mp::function_fb3633bb3479f698(#"hash_2d006a4519bb8202")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_2d006a4519bb8202");
          } else if(function_d3785c098ea1f74b() && battlechatter_mp::function_fb3633bb3479f698(#"hash_9c50fa283039d365")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_9c50fa283039d365");
          } else if(function_8d8f944f384d6c84() && battlechatter_mp::function_fb3633bb3479f698(#"hash_121563d024682952")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_121563d024682952");
          } else if(function_ffbc5f3a740d86ad() && battlechatter_mp::function_fb3633bb3479f698(#"hash_abbc9c6e42792d3")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_abbc9c6e42792d3");
          } else if(function_eecd287e5dbc7e44() && battlechatter_mp::function_fb3633bb3479f698(#"hash_3a59f0f0018cf000")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_3a59f0f0018cf000");
          } else if(function_91b0f0914eff4e9d() && battlechatter_mp::function_fb3633bb3479f698(#"hash_a4a7687ecf2ba7b1")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_a4a7687ecf2ba7b1");
          } else if(function_c95e49b138c4dbe6() && battlechatter_mp::function_fb3633bb3479f698(#"hash_d9870fe5d0496ba8")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_d9870fe5d0496ba8");
          } else {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_dcaf8bda34843186");
          }
        } else {
          b_success = other_player function_5b2e2ad6f7c61c71(#"hash_dcaf8bda34843186");
        }

        if(getdvarint(@ "hash_301b2077572fe731", 0)) {
          wait 3;
          continue;
        }

        level thread function_da39da765644d065();
      }
    }

    if(!var_a973697b8fe90e80.size && isDefined(level.var_fad8884bf9893ddd)) {
      level thread[[level.var_fad8884bf9893ddd]](self);
    }

    wait 1;
  }
}

function private function_da39da765644d065() {
  level endon(#"game_ended");
  level.var_da39da765644d065 = 1;
  wait 15;
  level.var_da39da765644d065 = undefined;
}

function private function_f2b305dd9c5b8644(var_65617b598e517621 = 0) {
  if(isalive(self) && self.sessionstate == "playing" && (!player::isinlaststand(self) || var_65617b598e517621)) {
    return true;
  }

  return false;
}

function private function_205ccdaddcc68c66(other_player, var_35e281b749d1e2ce = 1000, var_21b15663c1ebd7fd = 0, var_db23a6b321c02e16) {
  if(self === other_player) {
    return false;
  }

  if(var_21b15663c1ebd7fd && (!function_c8eac744bb525580() || !other_player function_c8eac744bb525580())) {
    return false;
  }

  if(function_f2b305dd9c5b8644() && other_player function_f2b305dd9c5b8644() && distance(self.origin, other_player.origin) <= var_35e281b749d1e2ce) {
    if(trace::can_see_origin(var_db23a6b321c02e16 ?? other_player getEye(), 0, undefined, [self, other_player], 0)) {
      return true;
    }
  }

  return false;
}

function function_5129ab1834cf276b() {
  if(function_5600317993be908b() > 0) {
    return true;
  }

  return false;
}

function function_5600317993be908b() {
  var_eee20cb4dd3ba017 = 0;

  foreach(player in level.players) {
    if(isalive(player) && player.sessionstate == "playing" && player function_c8eac744bb525580()) {
      var_eee20cb4dd3ba017++;
    }
  }

  return var_eee20cb4dd3ba017;
}

function function_45cca440418fb22b() {
  if(level.players.size <= 1) {
    return;
  }

  a_alive_players = utility::get_alive_players();
  a_alive_players = arrayrandomize(a_alive_players);
  var_ffe717ed2a5ffae1 = [];
  var_dedf2f2f52bf6272 = 1000;

  for(i = 0; i < a_alive_players.size; i++) {
    first_player = a_alive_players[i];

    if(first_player function_c8eac744bb525580()) {
      for(j = i + 1; j < a_alive_players.size; j++) {
        var_4e31f629f141cd7e = a_alive_players[j];

        if(var_4e31f629f141cd7e function_c8eac744bb525580() && !function_5cf61b74062b7a8b(first_player, var_4e31f629f141cd7e)) {
          var_55f7b3d19fbd8c26 = spawnStruct();
          var_55f7b3d19fbd8c26.a_players = [first_player, var_4e31f629f141cd7e];
          var_55f7b3d19fbd8c26.var_80712b7c194bb5a4 = [first_player function_470ff6ad4f437db1(), var_4e31f629f141cd7e function_470ff6ad4f437db1()];
          var_55f7b3d19fbd8c26.n_distance = distance(first_player.origin, var_4e31f629f141cd7e.origin);

          if(var_55f7b3d19fbd8c26.n_distance <= var_dedf2f2f52bf6272) {
            var_ffe717ed2a5ffae1[var_ffe717ed2a5ffae1.size] = var_55f7b3d19fbd8c26;
          }
        }
      }
    }
  }

  var_9ba5e1625fbdfe0a = var_dedf2f2f52bf6272;

  foreach(var_55f7b3d19fbd8c26 in var_ffe717ed2a5ffae1) {
    if(var_55f7b3d19fbd8c26.n_distance <= var_9ba5e1625fbdfe0a) {
      var_cab0bd887db6f30a = var_55f7b3d19fbd8c26;
      var_9ba5e1625fbdfe0a = var_55f7b3d19fbd8c26.n_distance;
    }
  }

  return var_cab0bd887db6f30a;
}

function function_470ff6ad4f437db1() {
  if(function_630da3147425980f()) {
    return "weaver";
  }

  if(function_d3785c098ea1f74b()) {
    return "maya";
  }

  if(function_7ed0a81efeb7904c()) {
    return "grey";
  }

  if(function_8d8f944f384d6c84()) {
    return "carver";
  }

  if(function_ffbc5f3a740d86ad()) {
    return "richtofen";
  }

  if(function_eecd287e5dbc7e44()) {
    return "dempsey";
  }

  if(function_91b0f0914eff4e9d()) {
    return "takeo";
  }

  if(function_c95e49b138c4dbe6()) {
    return "nikolai";
  }
}

function function_5cf61b74062b7a8b(first_player, var_4e31f629f141cd7e) {
  if(first_player.operatorcustomization.operatorref == var_4e31f629f141cd7e.operatorcustomization.operatorref) {
    return true;
  }

  return false;
}

function function_c8eac744bb525580() {
  if(function_630da3147425980f() || function_d3785c098ea1f74b() || function_7ed0a81efeb7904c() || function_8d8f944f384d6c84() || function_ffbc5f3a740d86ad() || function_eecd287e5dbc7e44() || function_91b0f0914eff4e9d() || function_c95e49b138c4dbe6()) {
    return true;
  }

  return false;
}

function function_630da3147425980f() {
  if(self.operatorcustomization.operatorref === % "t10_rus_pl_weaver" || self.operatorcustomization.operatorref === % "sat_rus_pl_weaver") {
    return true;
  }

  return false;
}

function function_d3785c098ea1f74b() {
  if(self.operatorcustomization.operatorref === % "t10_phl_pl_maya" || self.operatorcustomization.operatorref === % "sat_phl_pl_maya") {
    return true;
  }

  return false;
}

function function_7ed0a81efeb7904c() {
  if(self.operatorcustomization.operatorref === % "t10_gbr_pl_grey" || self.operatorcustomization.operatorref === % "sat_gbr_pl_grey") {
    return true;
  }

  return false;
}

function function_8d8f944f384d6c84() {
  if(self.operatorcustomization.operatorref === % "t10_usa_pl_carver" || self.operatorcustomization.operatorref === % "sat_usa_pl_carver") {
    return true;
  }

  return false;
}

function function_ffbc5f3a740d86ad() {
  if(self.operatorcustomization.operatorref === % "sat_ger_pl_purple") {
    return true;
  }

  return false;
}

function function_eecd287e5dbc7e44() {
  if(self.operatorcustomization.operatorref === % "sat_usa_pl_amber") {
    return true;
  }

  return false;
}

function function_91b0f0914eff4e9d() {
  if(self.operatorcustomization.operatorref === % "sat_jpn_pl_scarlet") {
    return true;
  }

  return false;
}

function function_c95e49b138c4dbe6() {
  if(self.operatorcustomization.operatorref === % "sat_rus_pl_magenta") {
    return true;
  }

  return false;
}

function function_e85dacef47230f38() {
  if(self.operatorcustomization.operatorref === % "sat_usa_pl_silver") {
    return true;
  }

  return false;
}

function function_32e56f0c4eda487d(var_f3e458453d505336 = 0) {
  var_23678b38e8a299c4 = [];

  foreach(player in level.players) {
    if(player function_e85dacef47230f38() && (!var_f3e458453d505336 || isalive(player))) {
      var_23678b38e8a299c4[var_23678b38e8a299c4.size] = player;
    }
  }

  return var_23678b38e8a299c4;
}

function on_player_damaged(params) {
  if(isalive(self) && self.sessionstate == "playing" && self.health <= 50) {
    thread function_338fabe32ddd22dc();
  }
}

function private function_338fabe32ddd22dc() {
  self notify(#"hash_dee1f44167558427");
  self endon(#"hash_dee1f44167558427");
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  self endon(#"hash_e261f61410898d60");

  while(isalive(self) && self.sessionstate == "playing") {
    if(self.health >= self.maxhealth) {
      function_5b2e2ad6f7c61c71(#"bc_flavor_player_closecall");
      return;
    }

    waitframe();
  }
}

function on_agent_ai_damaged(params) {
  if(isPlayer(params.eattacker) && params.biscritical && params.smeansofdeath != "MOD_GRENADE_SPLASH" && params.smeansofdeath != "MOD_EXPLOSIVE" && params.smeansofdeath != "MOD_MELEE" && params.idamage >= self.health && params.eattacker function_f2b305dd9c5b8644() && self.aicategory == "normal") {
    if(level.var_8ac0269a25056b07[self.subclass]) {
      return;
    }

    if(isDefined(level.var_8f451dc60be8e7a2) && !self[[level.var_8f451dc60be8e7a2]](params)) {
      return;
    }

    params.eattacker function_b504ad69c02cc0b6(params.vpoint);
  }
}

function function_9238338f068b6568(params) {
  if(isPlayer(params.eattacker)) {
    if(params.smeansofdeath === "MOD_MELEE" && params.eattacker function_f2b305dd9c5b8644() && self.aicategory == "normal") {
      if(params.eattacker function_c8eac744bb525580() && battlechatter_mp::function_fb3633bb3479f698(#"hash_bdff618d7762a5b4") && (utility::cointoss() || getdvarint(@ "hash_d205ed9ddf11b78a", 0))) {
        b_success = params.eattacker function_5b2e2ad6f7c61c71(#"hash_bdff618d7762a5b4", 60000, #"melee_kill");
        return;
      }

      b_success = params.eattacker function_5b2e2ad6f7c61c71(#"bc_general_kill_zombie_melee", 60000, #"melee_kill");
    }
  }
}

function private function_b504ad69c02cc0b6(var_7285fdc0affbf060) {
  self endon(#"disconnect");

  if(!function_e4b91ef97fc5eb0c(#"hash_f41c511214df3a89")) {
    b_success = 0;

    if(function_c8eac744bb525580() && battlechatter_mp::function_fb3633bb3479f698(#"hash_5b6919511550f5a1") && (utility::cointoss() || getdvarint(@ "hash_d205ed9ddf11b78a", 0))) {
      b_success = function_5b2e2ad6f7c61c71(#"hash_5b6919511550f5a1", 240000, #"hash_f41c511214df3a89");
    } else {
      b_success = function_5b2e2ad6f7c61c71(#"bc_general_kill_zombie_critical_kill", 240000, #"hash_f41c511214df3a89");
    }

    if(b_success) {
      wait 2.5;
    }
  }

  if(!b_success) {
    return;
  }

  b_success = 0;
  var_a973697b8fe90e80 = utility::get_array_of_closest(self.origin, level.players, [self], undefined, 1000);

  foreach(other_player in var_a973697b8fe90e80) {
    if(other_player function_205ccdaddcc68c66(self, 1000) || other_player function_205ccdaddcc68c66(self, 1000, undefined, var_7285fdc0affbf060)) {
      if(!other_player function_e4b91ef97fc5eb0c(#"hash_910b00bfc371b35")) {
        if(other_player function_c8eac744bb525580() && (utility::cointoss() || getdvarint(@ "hash_d205ed9ddf11b78a", 0))) {
          if(function_630da3147425980f() && battlechatter_mp::function_fb3633bb3479f698(#"hash_a1047d1d441d6710")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_a1047d1d441d6710", 60000, #"hash_910b00bfc371b35");
          } else if(function_7ed0a81efeb7904c() && battlechatter_mp::function_fb3633bb3479f698(#"hash_50bc992df5ee3727")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_50bc992df5ee3727", 60000, #"hash_910b00bfc371b35");
          } else if(function_d3785c098ea1f74b() && battlechatter_mp::function_fb3633bb3479f698(#"hash_32988889dd6b62d8")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_32988889dd6b62d8", 60000, #"hash_910b00bfc371b35");
          } else if(function_8d8f944f384d6c84() && battlechatter_mp::function_fb3633bb3479f698(#"hash_681f1db17a2edef7")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_681f1db17a2edef7", 60000, #"hash_910b00bfc371b35");
          } else if(function_ffbc5f3a740d86ad() && battlechatter_mp::function_fb3633bb3479f698(#"hash_6e861e4ed679c8fa")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_6e861e4ed679c8fa", 60000, #"hash_910b00bfc371b35");
          } else if(function_eecd287e5dbc7e44() && battlechatter_mp::function_fb3633bb3479f698(#"hash_ff4f6b80584fdbf1")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_ff4f6b80584fdbf1", 60000, #"hash_910b00bfc371b35");
          } else if(function_91b0f0914eff4e9d() && battlechatter_mp::function_fb3633bb3479f698(#"hash_f18a2f1a8806583c")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_f18a2f1a8806583c", 60000, #"hash_910b00bfc371b35");
          } else if(function_c95e49b138c4dbe6() && battlechatter_mp::function_fb3633bb3479f698(#"hash_bb7079235e6b8de9")) {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_bb7079235e6b8de9", 60000, #"hash_910b00bfc371b35");
          } else {
            b_success = other_player function_5b2e2ad6f7c61c71(#"hash_be00c9ac3def5e08", 60000, #"hash_910b00bfc371b35");
          }
        } else {
          b_success = other_player function_5b2e2ad6f7c61c71(#"hash_be00c9ac3def5e08", 60000, #"hash_910b00bfc371b35");
        }
      }

      if(b_success) {
        break;
      }
    }
  }

  if(!b_success && isDefined(level.var_599dcf0ecc48165b)) {
    level thread[[level.var_599dcf0ecc48165b]](self);
    b_success = 1;
  }

  if(!b_success && !var_a973697b8fe90e80.size && isDefined(level.var_939b7a7022fddd1e)) {
    level thread[[level.var_939b7a7022fddd1e]](self);
  }
}

function on_exfil_start(params) {
  var_5a5626a7d4b2feb = params.var_5a5626a7d4b2feb ?? params.s_exfil.activator;

  while(overlord::function_dce0a14273dfa0a8([var_5a5626a7d4b2feb])) {
    waitframe();
  }

  utility::flag_waitopen("player_banter_playing");

  if(!isDefined(var_5a5626a7d4b2feb)) {
    level utility::flag_set("exfil_start_operator_vo_played");
    return;
  }

  if(battlechatter_mp::function_fb3633bb3479f698(#"hash_748d420d941512fe") && (utility::cointoss() || getdvarint(@ "hash_d205ed9ddf11b78a", 0))) {
    var_5a5626a7d4b2feb function_5b2e2ad6f7c61c71(#"hash_748d420d941512fe", undefined, #"hash_e05c4fc44d347a16", 4);
  } else {
    var_5a5626a7d4b2feb function_5b2e2ad6f7c61c71(#"hash_b39b603ba5e4e6ef", undefined, #"hash_e05c4fc44d347a16", 4);
  }

  wait 8;
  level utility::flag_set("exfil_start_operator_vo_played");
}

function function_272071287d44401(params) {
  self endon(#"death_or_disconnect");
  wait 1.25;
  function_5b2e2ad6f7c61c71(#"hash_2fc2f827b9e17ed4", 10000);
}

function function_5ce1e36558535c3c(params) {
  function_5b2e2ad6f7c61c71(#"hash_2fe1240b33a1bc6d");
}

function function_65f03bd58b4aa(item_ref, var_2841f0faaa627db3) {
  if(!isDefined(level.var_908b655fc27b96b9)) {
    level.var_908b655fc27b96b9 = [];
  }

  level.var_908b655fc27b96b9[item_ref] = var_2841f0faaa627db3;
}

function function_9cece87b28333c16(params) {
  if(!isPlayer(self) || level.var_908b655fc27b96b9[params.itembundle.ref]) {
    return;
  }

  var_916df9ec353c4438 = [%"hash_79ebfdbcee5a2537", %"hash_464e33fda4f4fb2d", %"hash_10141b4c5be39107", %"hash_58cedef100bfc509", %"hash_61f91f1b57aa6c6b", %"hash_2ec859171f12ba69", %"hash_5bddc348d8568c04", %"hash_8f2a9ef1db2062"];

  if(params.var_15823e486f78cb79 && function_c8eac744bb525580() && player_banter::function_59ab3c2fe1424d34(hashcat(#"hash_538312d7694aa06c", params.itembundle.ref))) {
    function_8c1a12974bd11f01(hashcat(#"hash_538312d7694aa06c", params.itembundle.ref), #"hash_bd22a184ae51e3f3", 1.5);
    return;
  }

  if(params.var_15823e486f78cb79 && function_c8eac744bb525580() && player_banter::function_59ab3c2fe1424d34(#"hash_c7b0e3dc0201efbb")) {
    function_8c1a12974bd11f01(#"hash_c7b0e3dc0201efbb", #"hash_bd22a184ae51e3f3", 1.5);
    return;
  }

  if(params.var_4e0aa9a7c35d4dce || isDefined(params.itembundle.lootitemtype) && arraycontains(var_916df9ec353c4438, params.itembundle.lootitemtype)) {
    function_5b2e2ad6f7c61c71(#"hash_72fb08f469faf94d", undefined, undefined, 1.5);
    return;
  }

  if(params.itembundle.ref == "t10_pi_p19_raygun" || params.itembundle.ref == "sat_ww_raygun") {
    function_5b2e2ad6f7c61c71(#"hash_e995f6b55ecb536d", undefined, undefined, 1.5);
    return;
  }

  if(params.itembundle.subtype == "ww") {
    function_5b2e2ad6f7c61c71(#"hash_c0209d447fa27171", undefined, undefined, 1.5);
    return;
  }

  var_6d5d0b86fd27bb58 = item_weapon::function_fb81bd2fe070faa6(self getcurrentweapon());

  if(params.itembundle.rarity >= var_6d5d0b86fd27bb58) {
    function_5b2e2ad6f7c61c71(#"hash_bd22a184ae51e3f3", undefined, undefined, 1.5);
    return;
  }

  if(params.itembundle.rarity < var_6d5d0b86fd27bb58) {
    function_5b2e2ad6f7c61c71(#"hash_beb5102e4d2b333f", undefined, undefined, 1.5);
  }
}

function on_round_end(params) {
  self notify(#"hash_c6f7781968f155e3");
  self endon(#"hash_c6f7781968f155e3");
  var_ce3ed9b3b5f106bc = params.roundnumber ?? zm_utility::get_round_number();

  switch (var_ce3ed9b3b5f106bc) {
    case 14:
      if(!utility::flag("already_selected_round_15_react_vo")) {
        level notify(#"hash_70a00ba4c00e9339");
        var_6910614316cc9571 = #"hash_5a4021869f3e1b67";
        level utility::flag_set("already_selected_round_15_react_vo");
      }

      break;
    case 29:
      var_6910614316cc9571 = #"hash_5f3bc3964771d062";
      break;
    case 49:
      var_6910614316cc9571 = #"hash_fd966ad17bd8658";
      break;
    case 99:
      var_6910614316cc9571 = #"hash_3f14d7da87a78b0c";
      break;
  }

  if(isDefined(var_6910614316cc9571)) {
    zm_quest::function_8934bb2a9028bdc5();
    a_players = arrayrandomize(level.players);

    foreach(player in a_players) {
      if(player function_f2b305dd9c5b8644()) {
        utility::flag_waitopen("exfil_vo_event_playing");
        b_success = player function_5b2e2ad6f7c61c71(var_6910614316cc9571, undefined, undefined, 3);
        return;
      }
    }
  }
}

function on_gobblegum_used(params) {
  function_5b2e2ad6f7c61c71(#"hash_fa003b1b941f2b37", undefined, undefined, 1.5);
}

function on_ascender_attach(params) {
  function_5b2e2ad6f7c61c71(#"hash_5f741931c67451ab", undefined, undefined, 1);
}

function on_zipline_attach(params) {
  if(!params.isvertical) {
    function_5b2e2ad6f7c61c71(#"hash_5f741931c67451ab", undefined, undefined, 1);
  }
}

function function_aea7873862de6fad(params) {
  level thread function_bf5218ef598f0235(function_157326aa0e824343(#"hash_82dd371e8c64b3f7"), undefined, undefined, undefined, [self]);
}

function function_c7e2d971d89f3ec3(params) {
  if(!params.var_b12dc3d14c271171) {
    return;
  }

  var_485ee1acddf9abdd = 3.5;

  switch (params.var_ffc1674def575bfa) {
    case #"hash_8f7f900f28dfcf96":
      function_5b2e2ad6f7c61c71(#"hash_57167a1e9271c07e", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
    case #"hash_f8756efed2ffb6f4":
      function_5b2e2ad6f7c61c71(#"hash_d6603bd0f49a382d", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
    case #"hash_d5e621d55a8082dd":
      function_5b2e2ad6f7c61c71(#"hash_392595581d9be4e", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
    case #"hash_4485ea5afc8ef4ec":
      function_5b2e2ad6f7c61c71(#"hash_5dd587f08d0ba87", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
    case #"hash_ad7ceb3a37ee891c":
      function_5b2e2ad6f7c61c71(#"hash_be7ffb8769cc267c", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
    case #"hash_474f00cba8142b0b":
      function_5b2e2ad6f7c61c71(#"hash_cd8f3f3cb3656554", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
    case #"hash_47874f94af82bbae":
      function_5b2e2ad6f7c61c71(#"hash_1b0ef79cdafbd878", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
    case #"hash_5b88c6956390309e":
      function_5b2e2ad6f7c61c71(#"hash_6ddf1966e12cff54", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
    case #"hash_8ce81fd37af3e66b":
      function_5b2e2ad6f7c61c71(#"hash_8dbd18d346bc34fa", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
    case #"hash_8b9ba3dfc17ec0a4":
      function_5b2e2ad6f7c61c71(#"hash_a7051f4b81f42723", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
    case #"hash_a05b09269a304697":
      function_5b2e2ad6f7c61c71(#"hash_c7e459c40e17877e", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
    case #"hash_911728a3d7e223b2":
      function_5b2e2ad6f7c61c71(#"hash_9d86b4ec8280698f", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
    case #"hash_903fa971f2027571":
      function_5b2e2ad6f7c61c71(#"hash_79961a839c06c9a3", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
    case #"hash_e5e3d5b102e77800":
      function_5b2e2ad6f7c61c71(#"hash_fed26962c35e04ca", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
    default:
      function_5b2e2ad6f7c61c71(#"hash_b8474195b0e466b6", 10000, #"hash_751d4557b710b142", var_485ee1acddf9abdd);
      break;
  }
}

function function_e498c41fd90a8d6(params) {
  if(params.var_9c59d77c78951729) {
    function_5b2e2ad6f7c61c71(#"hash_bba063c0b5c2214f", undefined, undefined, 1);
  }
}

function on_player_death(params) {
  if(!level.var_41e82ca9c2b4c55a && level.gametype != "zm_rb" && !game_utility::function_21211f3255f8ea58() && level.gametype != "zm_guided" && !game_utility::function_d68874417f3eea5c()) {
    level thread function_bf5218ef598f0235(function_157326aa0e824343(#"hash_4546914e6080ced2"));
  }
}

function on_turned(params) {
  player = params.attacker;

  if(isPlayer(player)) {
    player function_5b2e2ad6f7c61c71(#"bc_ammomod_brainrot_convert", undefined, undefined, 1);
  }
}

function function_66eebfc0261222f6(params) {
  self endon(#"disconnect");
  var_9f6257f0ebc7d724 = 30000;

  if(!function_c8eac744bb525580()) {
    return;
  }

  if(level function_e4b91ef97fc5eb0c(#"hash_4bf6bab69fcaf7c1")) {
    return;
  }

  if(!self.var_f430f45707dbee08) {
    level function_2eca337ff0ec3a94(#"hash_4bf6bab69fcaf7c1", var_9f6257f0ebc7d724);
    wait 1;
    self.var_f430f45707dbee08 = function_8c1a12974bd11f01(#"hash_6eff64f6c6c963eb", #"bc_flavor_player_positive");

    if(!self.var_f430f45707dbee08) {
      level function_2eca337ff0ec3a94(#"hash_4bf6bab69fcaf7c1", 0);
    }

    return;
  }

  if(utility::percent_chance(60)) {
    level function_2eca337ff0ec3a94(#"hash_4bf6bab69fcaf7c1", var_9f6257f0ebc7d724);
    b_success = function_5b2e2ad6f7c61c71(#"hash_331aeece631b84f9", undefined, undefined, 1);

    if(!b_success) {
      level function_2eca337ff0ec3a94(#"hash_4bf6bab69fcaf7c1", 0);
    }
  }
}