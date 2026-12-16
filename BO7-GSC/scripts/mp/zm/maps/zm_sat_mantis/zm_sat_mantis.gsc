/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis.gsc
**************************************************************/

#using scripts\mp\electric_power_switch.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_lighting.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_fx.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_quest_mq.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_script_game_over_scenes_create_script.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_boss_fight.gsc;
#using scripts\mp\zm\traps\electro_shock_trap.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_5260134e41589c6e;
#using script_63a79d0f226d9220;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using scripts\mp\zm\systems\zm_round_accelerant.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_radiation_cloud.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scripted_widgets;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\loot\common_item;

#namespace zm_sat_mantis;

function main() {
  namespace_2e1214150733e063::main();
  namespace_93649496ea8bd030::main();
  namespace_a761a184cfb031b8::main();
  namespace_8b4e47056228bec6::main();
  namespace_87f0903b1036fcc3::main();
  zm_vo::function_c0b0828d1107c141(undefined, 1);
  load::main();
  compass::setupminimap("compass_map_zm_sat_mantis");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  setdvarifuninitialized(@ "hash_bb4d4e9d5661c0f9", 0);
  level.ttlos_suppressasserts = 1;
  level.var_41b52e54c6e6ac2c = &function_791601c1d3d804e9;
  level thread zm_round_spawning::function_c134fd55f45903e6(%"hash_3c513ee76e77f2c6");
  level thread namespace_9f30f5390242b251::function_84fea488c9cd2064();
  level.vending_machines_powered_on_at_start = 1;
  electric_power_switch::function_2d462dbfcc76b0db(1);
  namespace_b1351fbb6d4618e0::main();
  level thread namespace_4bf3b19b149f3b7f::init();
  level thread function_28795cf8d887e305();
  level thread function_106995f636a91960();
  level thread function_3286ae3de33f992f();
  level thread function_6d7ba853093ced3b();
  level thread function_f1a57d3cd8b53a23();
  level thread function_c682e94af51a3ee7();
  level thread function_9b5013bf1e6a6be4();
  level thread function_15e610769d64e7f();
  activateworldevent("we_vfx_nuke_vista");
  level thread function_b0403080fa98cfa2();
  level thread function_dd911324c56a9f26("door_cul_to_truck_f");
  level thread function_946ccb0df66e0d8d("door_cul_to_truck_p");
  level thread function_d7180f56274dafaa();
  level thread function_f35e4a6ef1b4545b();
  level thread function_18d7a0868d0f3dc0();
  level thread function_16728bb45eecbf91();
  function_97f071991b379f23(1);

  level function_ab7a1916ea8a4939();

  level.var_59f211cd543ad7ea = ["zone_backyard1_b_p", "zone_backyard2_b_p", "zone_backyard1_a_p", "zone_backyard2_a_p", "zone_culdesac_1_p", "zone_culdesac_2_p", "zone_culdesac_3_p", "zone_culdesac_4_p", "zone_street_1_p", "zone_street_2_p", "zone_street_3_p", "zone_street_4_p", "zone_street_5_p", "zone_street_6_p", "zone_street_7_p", "zone_house1_garage_p", "zone_house1_downstairs_p", "zone_house1_upstairs_p", "zone_house2_garage_p", "zone_house2_downstairs_p", "zone_house2_upstairs_p", "zone_truck_top_p", "zone_truck_p", "zone_bus_top_p", "zone_deck1_p", "zone_deck2_p"];
  level.var_1b3c422d98197927 = ["zone_backyard1_b_f", "zone_backyard2_b_f", "zone_backyard1_a_f", "zone_backyard2_a_f", "zone_culdesac_1_f", "zone_culdesac_2_f", "zone_culdesac_3_f", "zone_culdesac_4_f", "zone_street_1_f", "zone_street_2_f", "zone_street_3_f", "zone_street_4_f", "zone_street_5_f", "zone_street_6_f", "zone_street_7_f", "zone_house1_garage_f", "zone_house1_downstairs_f", "zone_house1_upstairs_f", "zone_house2_garage_f", "zone_house2_downstairs_f", "zone_house2_upstairs_f", "zone_truck_top_f", "zone_truck_f", "zone_bus_top_f", "zone_deck1_f", "zone_deck2_f"];
  utility::registersharedfunc(#"hash_be7eb02741915d95", #"hash_be7eb02741915d95", &function_8990be05f8594a2c);
  utility::registersharedfunc(#"hash_1d7f6cc83b109f24", #"hash_1d7f6cc83b109f24", &function_c890b7670ca21799);
  utility::registersharedfunc(#"hash_c322c0fabceb2f63", #"hash_f09f680a0b4acd00", &function_67dce7c33a01cd09);
  level callback::add("on_zombie_methone_spawned", &function_5823a84d39a2f4e2);
}

function private function_5823a84d39a2f4e2(params) {
  self enabletraversals(1, "dog");
}

function function_d7180f56274dafaa() {
  level endon(#"game_ended");
  level._effect["lost_soul_orb"] = loadfxasset("vfx_sat_levels_zm_mantis_mq_energy_ball");
  level._effect["piano_teacher_despawn"] = loadfxasset("vfx_sat_levels_zm_mantis_music_sheet_piano_teacher_despawn");
  level utility::flag_wait("begin_round_logic");
  var_7bb7f76253ce460a = utility::getStructArray("lost_soul_fire_start_pos");

  foreach(pos in var_7bb7f76253ce460a) {
    pos thread namespace_2d09656773c0c203::function_c442449c28833212(3, 10, 15);
  }
}

function function_c682e94af51a3ee7() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  function_601b968c34f35caf(0);
  var_6f062f6b6dd39249 = getEntArray("mw_ee_clip", "script_noteworthy");

  if(var_6f062f6b6dd39249) {
    foreach(mw_ee_clip in var_6f062f6b6dd39249) {
      mw_ee_clip connectpaths();
      mw_ee_clip notsolid();
      mw_ee_clip hide();
    }
  }

  clip = getEnt("scarf_mannequin_clip", "script_noteworthy");

  if(clip) {
    clip connectpaths();
    clip notsolid();
  }

  clip = getEnt("lost_key_crate_clip", "script_noteworthy");

  if(clip) {
    clip connectpaths();
    clip notsolid();
  }

  namespace_cace12b3d18a26e6::function_908d83d7abfab440();
}

function function_9b5013bf1e6a6be4() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  var_ebf5dd32e0a9ded3 = utility::getent_or_struct_array("pap_collision", "script_noteworthy");

  if(!isDefined(var_ebf5dd32e0a9ded3) || var_ebf5dd32e0a9ded3.size <= 0) {
    iprintlnbold("<dev string:x24>");

    return;
  }

  foreach(var_f2b4cfcb58285092 in var_ebf5dd32e0a9ded3) {
    if(!isDefined(var_f2b4cfcb58285092)) {
      continue;
    }

    if(var_f2b4cfcb58285092.classname == "script_brushmodel") {
      var_f2b4cfcb58285092 connectpaths();
      var_f2b4cfcb58285092 hide();
      var_f2b4cfcb58285092 hide();
    }
  }
}

function function_15e610769d64e7f() {
  if(getdvarint(@ "hash_ae6d72cc003b6461", 1) >= 0) {
    var_776284601ef2481c = utility::getStructArray("teleport_room", "targetname");

    foreach(struct in var_776284601ef2481c) {
      struct.origin += (20000, 0, 0);
    }
  }
}

function private function_6d7ba853093ced3b() {
  utility::flag_wait("subclass_to_aitype_map_initialized");
  zone_spawner::function_eeee6cc39266a2a3({
    #target: "zone_backyard2_b_f", #script_animation: "spawn", #script_noteworthy: "zombie_base|zombie_base_armored_light|zombie_base_armored_heavy", #origin: (55870, -31958, -109)
  });
  zone_spawner::function_eeee6cc39266a2a3({
    #target: "zone_backyard2_b_p", #script_animation: "spawn", #script_noteworthy: "zombie_base|zombie_base_armored_light|zombie_base_armored_heavy", #origin: (78381, -31975, -109)
  });
}

function function_f1a57d3cd8b53a23() {
  var_95b6d59473871cdb = getnodearray("dynamic_traversal", #script_noteworthy);

  if(var_95b6d59473871cdb.size < 0) {
    return;
  }

  foreach(var_85b597ea50b4bcc7 in var_95b6d59473871cdb) {
    function_30dc1efdafe7681e(var_85b597ea50b4bcc7, 0);
    var_85b597ea50b4bcc7 thread function_f1115d0c53240e07();
  }
}

function function_f1115d0c53240e07() {
  level endon(#"game_ended");

  if(self.script_flag_wait) {
    utility::flag_wait(self.script_flag_wait);
  }

  function_30dc1efdafe7681e(self, 1);
}

function function_97f071991b379f23(var_94df53508b7a5a75) {
  if((var_94df53508b7a5a75 ?? 0) == (level.var_ccc6013a81b23680 ?? 0)) {
    return;
  }

  level.var_ccc6013a81b23680 = var_94df53508b7a5a75 ?? 0;

  if(var_94df53508b7a5a75) {
    var_b9cef759cae4d552 = getEnt("bf_bus_nav_island", #script_noteworthy);
    var_b9cef759cae4d552 dockmovingplatform(undefined);
    var_3b182908e2e9749f = getEnt("bf_truck_nav_island", #script_noteworthy);
    var_3b182908e2e9749f dockmovingplatform(undefined);
    var_cb3d2f59d8be0aea = getEnt("bf_car_nav_island", #script_noteworthy);

    if(var_cb3d2f59d8be0aea) {
      var_cb3d2f59d8be0aea dockmovingplatform(undefined);
    }
  } else {
    var_b9cef759cae4d552 = getEnt("bf_bus_nav_island", #script_noteworthy);
    var_b9cef759cae4d552 undockmovingplatform(undefined);
    var_3b182908e2e9749f = getEnt("bf_truck_nav_island", #script_noteworthy);
    var_3b182908e2e9749f undockmovingplatform(undefined);
    var_cb3d2f59d8be0aea = getEnt("bf_car_nav_island", #script_noteworthy);

    if(var_cb3d2f59d8be0aea) {
      var_cb3d2f59d8be0aea undockmovingplatform(undefined);
    }
  }

  var_10b0ce95e7e29116 = getnodearray("traversals_hide_in_bossfight", #script_noteworthy);

  foreach(start_node in var_10b0ce95e7e29116) {
    end_node = getnode(start_node.target, "targetname");
    var_2a64224d16d95eff = 0;
    var_4e80ec96fc63db18 = 0;

    if(start_node.animscript == "traverse_warp_down") {
      var_2a64224d16d95eff = 200;
      var_4e80ec96fc63db18 = 0;
    } else if(start_node.animscript == "traverse_warp_up") {
      var_2a64224d16d95eff = 0;
      var_4e80ec96fc63db18 = 200;
    }

    var_2a64224d16d95eff = start_node.script_int ?? var_2a64224d16d95eff;
    var_4e80ec96fc63db18 = end_node.script_int ?? var_4e80ec96fc63db18;

    if(var_94df53508b7a5a75) {
      destroynavlink(start_node);
      createnavlink(start_node.target, start_node.origin + (0, 0, var_2a64224d16d95eff), end_node.origin + (0, 0, var_4e80ec96fc63db18));
      continue;
    }

    destroynavlink(start_node);
  }
}

function function_b0403080fa98cfa2() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"pre_timetravel_done");
    var_f5a228ba6b1cbdbb = level.timetravel.timeline.name;

    foreach(player in level.players) {
      if(player.var_4650205471d46d22) {
        player waittill(#"timetravel_player_done");
      }

      if(var_f5a228ba6b1cbdbb == "past") {
        activateworldevent("we_vfx_nuke_vista", 1, player);
        continue;
      }

      if(var_f5a228ba6b1cbdbb == "future") {
        deactivateworldevent("we_vfx_nuke_vista", 1, player);
      }
    }
  }
}

function function_dd911324c56a9f26(flag_wait) {
  utility::flag_wait(flag_wait);
  activateworldevent("we_lgt_truck_future", 1);
}

function function_946ccb0df66e0d8d(flag_wait) {
  utility::flag_wait(flag_wait);
  activateworldevent("we_lgt_truck_past", 1);
}

function function_f35e4a6ef1b4545b() {
  if(!getdvarint(@ "hash_bb9c6e9d56b8b577", 0)) {
    return;
  }

  if(game_utility::function_21211f3255f8ea58()) {
    return;
  }

  level._effect["dbee_cover_fx"] = loadfxasset("vfx_sat_levels_zm_firefly_fog_spawning");
  level utility::flag_wait_all("zm_quest_initialized", "scriptables_ready", "begin_round_logic");

  if(zm_quest::function_73720cdf21c3cfd7(#"mantis_ee_lost_key", #"hash_f5470ae7b63284be") != 1) {
    level thread function_9c7cbc0a516037f5();
  }
}

function function_9c7cbc0a516037f5() {
  while(true) {
    level waittill(#"timetravel_done", var_e1602be2522e3e23);

    if(utility::flag("start_boss_fight")) {
      continue;
    }

    if(level.var_1afbd4d6fe9ef1fe.current_time == "1:3" && var_e1602be2522e3e23 == "past") {
      var_c620d7130d574875 = utility::getStruct("sq_clock_reward_loc", "targetname");
      var_db849b97f9ecdb72 = utility::getStruct(var_c620d7130d574875.target, "targetname");
      level thread function_7090600b7759a94(var_c620d7130d574875.origin + (0, 0, 50), var_db849b97f9ecdb72.origin);

      foreach(player in level.players) {
        player playsoundtoplayer("evt_ee_complete_success_stinger", player);
      }

      break;
    }

    waitframe();
  }
}

function function_7090600b7759a94(var_eb6cb8fc7a6abd1, var_54ab98a98b57d4a3) {
  level endon(#"game_ended");
  var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1("zm_round_reward_bundle_mantis_dbee_rewards", "default");
  playFX(level._effect["dbee_cover_fx"], var_eb6cb8fc7a6abd1);

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    if(var_8b5270de14dff72e[i]) {
      random_point = getrandomnavpoint(var_54ab98a98b57d4a3, 100) + (0, 0, 4);
      common_item::function_47324f290423b2d1(var_8b5270de14dff72e[i], var_eb6cb8fc7a6abd1, random_point, undefined, 1);
      wait 0.1;
    }
  }

  zm_quest::function_4eefe6de31f5ddab(#"mantis_ee_lost_key", #"hash_f5470ae7b63284be", 1);
}

function function_8990be05f8594a2c(var_f574de4c5a0aa702) {
  var_f5a228ba6b1cbdbb = level.timetravel.timeline.name;

  if(!isDefined(var_f5a228ba6b1cbdbb)) {
    return 1;
  }

  foreach(player in level.players) {
    if(player.var_4650205471d46d22) {
      player waittill(#"timetravel_player_done");
    }
  }

  if(var_f5a228ba6b1cbdbb == "past") {
    if(arraycontains(level.var_59f211cd543ad7ea, var_f574de4c5a0aa702.zone_name)) {
      return 1;
    }

    return;
  }

  if(var_f5a228ba6b1cbdbb == "future") {
    if(arraycontains(level.var_1b3c422d98197927, var_f574de4c5a0aa702.zone_name)) {
      return 1;
    }
  }
}

function function_67dce7c33a01cd09() {
  if(level.poiname == "future" && level.var_1b3c422d98197927) {
    foreach(loc in level.var_31998b7ccf36d152) {
      if(!arraycontains(level.var_1b3c422d98197927, loc.script_location)) {
        level.var_31998b7ccf36d152 = arrayremove(level.var_31998b7ccf36d152, loc);
      }
    }

    return;
  }

  if(level.poiname == "past" && level.var_59f211cd543ad7ea) {
    foreach(loc in level.var_31998b7ccf36d152) {
      if(!arraycontains(level.var_59f211cd543ad7ea, loc.script_location)) {
        level.var_31998b7ccf36d152 = arrayremove(level.var_31998b7ccf36d152, loc);
      }
    }
  }
}

function function_c890b7670ca21799() {
  var_f5a228ba6b1cbdbb = level.timetravel.timeline.name;

  foreach(player in level.players) {
    if(var_f5a228ba6b1cbdbb == "past") {
      level.var_bf936ccc57156561 = "past";
      continue;
    }

    if(var_f5a228ba6b1cbdbb == "future") {
      level.var_bf936ccc57156561 = "future";
    }
  }
}

function function_4c205241ff09e996(var_7059ca8671fd637b, var_b3af7664a9874e0b, var_43186c83e53eaa0e, var_e061d879ae4637c2 = 0) {
  if(!isDefined(level.var_1afbd4d6fe9ef1fe)) {
    level.var_1afbd4d6fe9ef1fe = spawnStruct();
  }

  if(!isDefined(level.var_1afbd4d6fe9ef1fe.var_8f054850ff3df110)) {
    level.var_1afbd4d6fe9ef1fe.var_8f054850ff3df110 = [];
  }

  if(!isDefined(level.var_1afbd4d6fe9ef1fe.var_8f054850ff3df110[var_b3af7664a9874e0b])) {
    level.var_1afbd4d6fe9ef1fe.var_8f054850ff3df110[var_b3af7664a9874e0b] = spawnStruct();
  }

  level.var_1afbd4d6fe9ef1fe.var_8f054850ff3df110[var_b3af7664a9874e0b].var_7059ca8671fd637b = var_7059ca8671fd637b;
  level.var_1afbd4d6fe9ef1fe.var_8f054850ff3df110[var_b3af7664a9874e0b].var_b239242e92309dc0 = var_43186c83e53eaa0e;
  level.var_1afbd4d6fe9ef1fe.var_8f054850ff3df110[var_b3af7664a9874e0b].var_e061d879ae4637c2 = var_e061d879ae4637c2;
}

function function_106995f636a91960() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");

  if(!isDefined(level.var_1afbd4d6fe9ef1fe)) {
    level.var_1afbd4d6fe9ef1fe = spawnStruct();
  }

  level.var_1afbd4d6fe9ef1fe.var_5dc0cb5a45082cad = getEntArray("clock_hand", #targetname);

  foreach(clock_hand in level.var_1afbd4d6fe9ef1fe.var_5dc0cb5a45082cad) {
    clock_hand setCanDamage(1);
    clock_hand thread function_b448f58632b30211();
    clock_hand.var_f5a543a5f1e2755e = -63;

    if(clock_hand.script_noteworthy == "hour") {
      level.var_1afbd4d6fe9ef1fe.var_6d18a09fb1a59ed4 = clock_hand;
      continue;
    }

    if(clock_hand.script_noteworthy == "minute") {
      level.var_1afbd4d6fe9ef1fe.var_b05d5ab7261f1292 = clock_hand;
    }
  }

  level.var_1afbd4d6fe9ef1fe.var_abac0a810e144f57 = level.var_1afbd4d6fe9ef1fe.var_6d18a09fb1a59ed4.angles[2];
  var_5997e8a524e6688e = function_a0e7ad215d844870("hour");
  var_b90bb8191bcda085 = function_a0e7ad215d844870("min");
  level.var_1afbd4d6fe9ef1fe.var_6d18a09fb1a59ed4.angles += (0, 0, var_5997e8a524e6688e * 30 * -1);
  level.var_1afbd4d6fe9ef1fe.var_b05d5ab7261f1292.angles += (0, 0, var_b90bb8191bcda085 * 30 * -1);
  level.var_1afbd4d6fe9ef1fe.var_6d18a09fb1a59ed4.angles += (0, 0, var_b90bb8191bcda085 * 2.5 * -1);
  level.var_1afbd4d6fe9ef1fe.var_6d18a09fb1a59ed4 function_8fe7c5778fbca935();
  level.var_1afbd4d6fe9ef1fe.var_b05d5ab7261f1292 function_8fe7c5778fbca935();
  level.var_1afbd4d6fe9ef1fe.current_time = string(var_5997e8a524e6688e) + ":" + string(var_b90bb8191bcda085);

  iprintlnbold("<dev string:x6d>" + level.var_1afbd4d6fe9ef1fe.current_time);

  level.var_1afbd4d6fe9ef1fe thread function_abc3cfcb73c83e3();
}

function function_8fe7c5778fbca935() {
  if(self == level.var_1afbd4d6fe9ef1fe.var_b05d5ab7261f1292) {
    var_e6521aa07fcf81ab = mod(round(self.angles[2]), 360);
  } else {
    var_e6521aa07fcf81ab = mod(self.angles[2], 360);
  }

  if(var_e6521aa07fcf81ab < 0) {
    var_e6521aa07fcf81ab += 360;
  }

  self.angles = (self.angles[0], self.angles[1], var_e6521aa07fcf81ab);
}

function function_abc3cfcb73c83e3() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"hash_8e605aa68308d14");
    var_301fdec0da00288 = level.var_1afbd4d6fe9ef1fe.var_6d18a09fb1a59ed4 function_480c03b11721dc89();
    var_f7f959612d852d07 = level.var_1afbd4d6fe9ef1fe.var_b05d5ab7261f1292 function_480c03b11721dc89();

    iprintlnbold("<dev string:x6d>" + string(var_301fdec0da00288) + "<dev string:x7c>" + string(var_f7f959612d852d07));

    level.var_1afbd4d6fe9ef1fe.current_time = string(var_301fdec0da00288) + ":" + string(var_f7f959612d852d07);

    if(isDefined(level.var_1afbd4d6fe9ef1fe.var_8f054850ff3df110)) {
      foreach(var_b3af7664a9874e0b, var_60e55fe9c29498ec in level.var_1afbd4d6fe9ef1fe.var_8f054850ff3df110) {
        if(var_60e55fe9c29498ec.var_7059ca8671fd637b == string(var_301fdec0da00288) + ":" + string(var_f7f959612d852d07)) {
          if(!var_60e55fe9c29498ec.var_e061d879ae4637c2) {
            if(!level utility::flag("timetravel_ongoing")) {
              continue;
            }

            iprintlnbold("<dev string:x7e>" + var_b3af7664a9874e0b);

            level thread function_edfe31fc161fbb20(var_b3af7664a9874e0b);
          } else {
            level utility::flag_set(var_b3af7664a9874e0b);

            if(var_60e55fe9c29498ec.var_b239242e92309dc0) {
              function_a5c1175d3ea3c25a(level.var_1afbd4d6fe9ef1fe.var_8f054850ff3df110, var_60e55fe9c29498ec);
            }
          }

          continue;
        }

        level utility::flag_clear(var_b3af7664a9874e0b);
      }
    }
  }
}

function function_edfe31fc161fbb20(var_b3af7664a9874e0b) {
  level endon(#"game_ended");
  level utility::flag_waitopen("timetravel_ongoing");
  var_3d4e9ce4d5b3a63c = level.var_1afbd4d6fe9ef1fe.var_8f054850ff3df110[var_b3af7664a9874e0b].var_7059ca8671fd637b;
  var_da037ab89ef17d36 = strtok(level.var_1afbd4d6fe9ef1fe.current_time, ":");

  if(var_3d4e9ce4d5b3a63c == string(var_da037ab89ef17d36[0]) + ":" + string(var_da037ab89ef17d36[1])) {
    level utility::flag_set(var_b3af7664a9874e0b);

    if(level.var_1afbd4d6fe9ef1fe.var_8f054850ff3df110[var_b3af7664a9874e0b].var_b239242e92309dc0) {
      function_a5c1175d3ea3c25a(level.var_1afbd4d6fe9ef1fe.var_8f054850ff3df110, level.var_1afbd4d6fe9ef1fe.var_8f054850ff3df110[var_b3af7664a9874e0b]);
    }
  }
}

function function_480c03b11721dc89() {
  var_e6521aa07fcf81ab = mod(self.var_f5a543a5f1e2755e - self.angles[2] + 360, 360);

  if(var_e6521aa07fcf81ab < 0) {
    var_e6521aa07fcf81ab += 360;
  }

  return int(var_e6521aa07fcf81ab / 30);
}

function function_b448f58632b30211() {
  self endon(#"game_ended");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(!isPlayer(attacker)) {
      continue;
    }

    if(level utility::flag("clock_hand_damage_taken")) {
      continue;
    }

    level utility::flag_set("clock_hand_damage_taken");

    if(self == level.var_1afbd4d6fe9ef1fe.var_b05d5ab7261f1292) {
      level.var_1afbd4d6fe9ef1fe.var_b05d5ab7261f1292 rotateby((0, 0, -30), 0.5);
      level.var_1afbd4d6fe9ef1fe.var_6d18a09fb1a59ed4 rotateby((0, 0, -2.5), 0.5);
      playsoundatpos(level.var_1afbd4d6fe9ef1fe.var_b05d5ab7261f1292.origin, #"hash_8b18089424717c95");
    } else {
      level.var_1afbd4d6fe9ef1fe.var_6d18a09fb1a59ed4 rotateby((0, 0, -30), 0.5);
      playsoundatpos(level.var_1afbd4d6fe9ef1fe.var_6d18a09fb1a59ed4.origin, #"hash_3619888d2223a197");
    }

    wait 0.6;
    level.var_1afbd4d6fe9ef1fe.var_6d18a09fb1a59ed4 function_8fe7c5778fbca935();
    level.var_1afbd4d6fe9ef1fe.var_b05d5ab7261f1292 function_8fe7c5778fbca935();
    level notify(#"hash_8e605aa68308d14");
    wait 0.5;
    level utility::flag_clear("clock_hand_damage_taken");
  }
}

function function_a0e7ad215d844870(var_3d54b67f4a304edb) {
  level endon(#"game_ended");

  while(true) {
    if(var_3d54b67f4a304edb == "hour") {
      var_5997e8a524e6688e = randomint(12);

      if(var_5997e8a524e6688e != 1) {
        return var_5997e8a524e6688e;
      }
    } else if(var_3d54b67f4a304edb == "min") {
      var_b90bb8191bcda085 = randomint(12);

      if(var_b90bb8191bcda085 != 3) {
        return var_b90bb8191bcda085;
      }
    }

    waitframe();
  }
}

function function_28795cf8d887e305() {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("zm_sat_mantis_quest_mq_cs_completed");
  var_4aa4a842013b93ba = utility::getStruct("garage_door", "targetname");
  var_4aa4a842013b93ba.sbl = spawnscriptable(var_4aa4a842013b93ba.script_noteworthy, var_4aa4a842013b93ba.origin, var_4aa4a842013b93ba.angles);
}

function function_791601c1d3d804e9(s_exfil) {
  return ["zone_bus"];
}

function function_16728bb45eecbf91() {
  level endon(#"game_ended");
  level utility::flag_wait("loading_screen_over");
  var_2a345ab3ef50328c = getEntArray("hidden_prop", #script_noteworthy);

  foreach(model in var_2a345ab3ef50328c) {
    a_clips = getEntArray(model.targetname, #target);

    foreach(clip in a_clips) {
      clip linkTo(model);

      if(clip.script_noteworthy == "island") {
        clip dockmovingplatform(undefined);
      }
    }

    foreach(clip in a_clips) {
      if(clip.script_noteworthy == "nav_cut") {
        wait 0.2;
        createnavbadplacebyent(clip);
      }
    }
  }

  level thread function_443c9e011db1a06b();
}

function function_443c9e011db1a06b() {
  level endon(#"game_ended");
  var_95b6d59473871cdb = getnodearray("dynamic_traversal", #script_noteworthy);

  if(var_95b6d59473871cdb.size > 0) {
    foreach(var_533decbd75b1af7e in var_95b6d59473871cdb) {
      if(var_533decbd75b1af7e.script_flag_wait == "door_cul_to_truck_f") {
        end_node = getnode(var_533decbd75b1af7e.target, #targetname);

        if(isDefined(end_node)) {
          destroynavlink(var_533decbd75b1af7e);
        }
      }
    }

    level utility::flag_wait("door_cul_to_truck_f");

    foreach(var_533decbd75b1af7e in var_95b6d59473871cdb) {
      if(var_533decbd75b1af7e.script_flag_wait == "door_cul_to_truck_f") {
        end_node = getnode(var_533decbd75b1af7e.target, #targetname);

        if(isDefined(end_node)) {
          var_6a8f9d2bd26c68e0 = var_533decbd75b1af7e.script_int ?? 0;
          var_2073f210b8fb10a3 = end_node.script_int ?? 0;
          createnavlink(var_533decbd75b1af7e.target, var_533decbd75b1af7e.origin + (0, 0, var_6a8f9d2bd26c68e0), end_node.origin + (0, 0, var_2073f210b8fb10a3), var_533decbd75b1af7e);
        }
      }
    }
  }
}

function function_ae0561e420148611() {
  if(isDefined(level.var_8b88f7d5701efd7d) && !level.var_8b88f7d5701efd7d) {
    return;
  }

  level.var_8b88f7d5701efd7d = 0;
  var_95b6d59473871cdb = getnodearray("dynamic_traversal", #script_noteworthy);

  if(var_95b6d59473871cdb.size > 0) {
    foreach(var_533decbd75b1af7e in var_95b6d59473871cdb) {
      if(var_533decbd75b1af7e.script_flag_wait == "door_cul_to_truck_f") {
        destroynavlink(var_533decbd75b1af7e);
      }
    }
  }

  var_2a345ab3ef50328c = getEntArray("hidden_prop", #script_noteworthy);

  foreach(model in var_2a345ab3ef50328c) {
    a_clips = getEntArray(model.targetname, #target);
    waitframe();

    foreach(clip in a_clips) {
      if(clip.script_noteworthy == "island") {}

      if(clip.script_noteworthy == "nav_cut") {
        clip connectpaths();
      }
    }

    model.origin += (0, 0, -10000);
  }

  var_8f711d5a4b615ba2 = getscriptablearray("doorbuy_truck_1_f", #targetname);

  foreach(doorbuy in var_8f711d5a4b615ba2) {
    if(isDefined(doorbuy)) {
      doorbuy.current_state = doorbuy getscriptablepartstate("base");
      waitframe();
      doorbuy setscriptablepartstate("base", "hidden");
    }
  }
}

function function_a15e37d395e34804() {
  if(level.var_8b88f7d5701efd7d) {
    return;
  }

  level.var_8b88f7d5701efd7d = 1;
  var_2a345ab3ef50328c = getEntArray("hidden_prop", #script_noteworthy);

  foreach(model in var_2a345ab3ef50328c) {
    model.origin += (0, 0, 10000);
    a_clips = getEntArray(model.targetname, #target);
    waitframe();

    foreach(clip in a_clips) {
      if(clip.script_noteworthy == "island") {}

      if(clip.script_noteworthy == "nav_cut") {
        createnavobstaclebyent(clip);
      }
    }
  }

  var_8f711d5a4b615ba2 = getscriptablearray("doorbuy_truck_1_f", #targetname);

  foreach(doorbuy in var_8f711d5a4b615ba2) {
    if(isDefined(doorbuy)) {
      doorbuy setscriptablepartstate("base", "idle");
      waitframe();
      waitframe();
      doorbuy setscriptablepartstate("base", doorbuy.current_state);
    }
  }

  wait 1;
  var_95b6d59473871cdb = getnodearray("dynamic_traversal", #script_noteworthy);

  if(var_95b6d59473871cdb.size > 0) {
    foreach(var_533decbd75b1af7e in var_95b6d59473871cdb) {
      if(var_533decbd75b1af7e.script_flag_wait == "door_cul_to_truck_f") {
        end_node = getnode(var_533decbd75b1af7e.target, #targetname);

        if(isDefined(end_node)) {
          destroynavlink(var_533decbd75b1af7e);
          var_6a8f9d2bd26c68e0 = var_533decbd75b1af7e.script_int ?? 0;
          var_2073f210b8fb10a3 = end_node.script_int ?? 0;
          createnavlink(var_533decbd75b1af7e.target, var_533decbd75b1af7e.origin + (0, 0, var_6a8f9d2bd26c68e0), end_node.origin + (0, 0, var_2073f210b8fb10a3), var_533decbd75b1af7e);
        }
      }
    }
  }
}

function function_80daf2f20b4e6e6d() {
  if(getdvarint(@ "hash_70ef86ad43e08120", 0)) {
    return true;
  }

  if(game_utility::function_d68874417f3eea5c()) {
    return true;
  }

  return false;
}

function function_3286ae3de33f992f() {
  if(!function_80daf2f20b4e6e6d()) {
    var_59f7f111db91ecea = utility::getStruct("fn_mb");
    var_d97b5de1d2c2cf44 = utility::getStruct("pn_mb");
    level.var_f8e01a3e6c352dbd = spawnscriptable("zm_sat_mb_fn", var_59f7f111db91ecea.origin, var_59f7f111db91ecea.angles);
    level.var_95fc474b1a5731af = spawnscriptable("zm_sat_mb_pn", var_d97b5de1d2c2cf44.origin, var_d97b5de1d2c2cf44.angles);
  }

  if(function_80daf2f20b4e6e6d()) {
    level utility::waittill_notify_or_timeout("relic_level_set", 15);

    if(level.var_7b4a8d359bf67f40 < 2) {
      var_59f7f111db91ecea = utility::getStruct("fn_mb");
      var_d97b5de1d2c2cf44 = utility::getStruct("pn_mb");
      level.var_f8e01a3e6c352dbd = spawnscriptable("zm_sat_mb_fn", var_59f7f111db91ecea.origin, var_59f7f111db91ecea.angles);
      level.var_95fc474b1a5731af = spawnscriptable("zm_sat_mb_pn", var_d97b5de1d2c2cf44.origin, var_d97b5de1d2c2cf44.angles);
    }
  }
}

function function_601b968c34f35caf(var_eb195b4c7913a47a) {
  if(var_eb195b4c7913a47a) {
    var_bb37cfa5b54c79c4 = getEntArray("bf_house_clp", "targetname");

    foreach(clip in var_bb37cfa5b54c79c4) {
      clip solid();
      clip disconnectPaths();
    }

    if(!isDefined(level.var_36c93a18dd09d19c)) {
      level.var_36c93a18dd09d19c = [];
    }

    var_f144346027c675dd = utility::getStructArray("bf_door_mdl", "targetname");

    foreach(loc in var_f144346027c675dd) {
      my_mdl = utility::spawn_model(loc.script_label, loc.origin, loc.angles);
      level.var_36c93a18dd09d19c[level.var_36c93a18dd09d19c.size] = my_mdl;
    }

    var_bcf97992c06a203c = utility::getStructArray("bf_window_mdl", "targetname");

    foreach(win in var_bcf97992c06a203c) {
      win.var_87a25d5a6e6d3288 = spawnscriptable(win.script_label, win.origin, win.angles);
      win.var_87a25d5a6e6d3288 setscriptablepartstate("base", "closed");
    }

    return;
  }

  var_bb37cfa5b54c79c4 = getEntArray("bf_house_clp", "targetname");

  foreach(clip in var_bb37cfa5b54c79c4) {
    clip notsolid();
    clip connectpaths();
  }

  foreach(mdl in level.var_36c93a18dd09d19c) {
    if(mdl) {
      mdl delete();
    }
  }

  var_bcf97992c06a203c = utility::getStructArray("bf_window_mdl", "targetname");

  foreach(win in var_bcf97992c06a203c) {
    if(isDefined(win.var_87a25d5a6e6d3288)) {
      win.var_87a25d5a6e6d3288 freescriptable();
    }
  }

  var_dd5147eb36a3795b = utility::getStructArray("hold_out_pos", "targetname");

  foreach(var_ed100f9a07836d02 in var_dd5147eb36a3795b) {
    clip = getEnt("boss_black_dome_clip_" + var_ed100f9a07836d02.script_noteworthy, #targetname);

    if(clip) {
      clip notsolid();
      clip connectpaths();
    }
  }
}

function private function_18d7a0868d0f3dc0() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_init_done");
  level utility::flag_wait("begin_round_logic");
  level.var_4c33e1cd56ccc717 = getEnt("rh_col_coffin", #targetname);

  if(!isDefined(level.var_4c33e1cd56ccc717)) {
    return;
  }

  level.var_4c33e1cd56ccc717 connectpaths();
  level.var_4c33e1cd56ccc717 notsolid();
}

function private function_ab7a1916ea8a4939() {
  devgui::function_9082edeb5db93280("<dev string:x8d>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb4>", "<dev string:xd1>", &function_cbdccce38bb68171);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf5>", "<dev string:x113>", &function_7a242d6c4c3e8663);
  devgui::function_77df7fe7dd273e10();
}

function function_cbdccce38bb68171() {
  position = {
    #vertical_anchor: 1, #horizontal_anchor: 1, #top: 0, #left: 0
  };
  widget_struct = {
    #position: position
  };
  ui::lui_registercallback("<dev string:x138>", &function_33247e9064cc31cf);
  ui::lui_registercallback("<dev string:x150>", &function_e5fa50de8648e801);
  level.players[0] scripted_widgets::create("<dev string:x166>", "<dev string:x173>", widget_struct);
}

function function_33247e9064cc31cf(value) {}

function function_e5fa50de8648e801(value) {
  function_7a242d6c4c3e8663();
}

function function_7a242d6c4c3e8663() {
  ui::function_c2505ff7b7fc55a4("<dev string:x138>", &function_33247e9064cc31cf);
  ui::function_c2505ff7b7fc55a4("<dev string:x150>", &function_e5fa50de8648e801);
  level.players[0] scripted_widgets::destroy("<dev string:x166>");
}

function function_288672b38940d8b1() {
  level endon(#"game_ended");

  while(true) {
    level utility::flag_set("<dev string:x193>");
    level.var_1afbd4d6fe9ef1fe.var_b05d5ab7261f1292 rotateby((0, 0, -30), 0.05);
    level.var_1afbd4d6fe9ef1fe.var_6d18a09fb1a59ed4 rotateby((0, 0, -2.5), 0.05);
    wait 0.1;
    level.var_1afbd4d6fe9ef1fe.var_6d18a09fb1a59ed4 function_8fe7c5778fbca935();
    level.var_1afbd4d6fe9ef1fe.var_b05d5ab7261f1292 function_8fe7c5778fbca935();
    level notify(#"hash_8e605aa68308d14");
    wait 0.1;

    if(level.var_1afbd4d6fe9ef1fe.current_time == "<dev string:x1ab>") {
      break;
    }
  }

  level utility::flag_clear("<dev string:x193>");
  iprintlnbold("<dev string:x1af>");
}

# /