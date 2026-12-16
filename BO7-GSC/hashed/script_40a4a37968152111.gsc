/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_40a4a37968152111.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_mq_quest_cs.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_lighting.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_pap_quest_cs.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_falling_rocks_cs.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_sq_quest_cs.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_fx.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_rb.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ww_quest_cs.gsc;
#using script_499f8a0858894eae;
#using scripts\mp\magicbox.gsc;
#using script_5a0c375c28690264;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_falling_rocks.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_script_game_over_scenes_cs.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_audio.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_pap_quest.gsc;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace zm_sat_hornet;

function main() {
  namespace_bd15e012d7ee1c2b::main();
  namespace_4bd6af98aaca1218::main();
  namespace_b8848f1c398ab880::main();
  namespace_769e5c1e6a15d44e::main();
  namespace_79102bf1a4a43f61::main();
  namespace_fd691906c74600e0::main();
  namespace_2cd272c8b50eb3c4::main();
  namespace_8a7a45f3ee7b52bf::main();
  namespace_37366e52af8f3476::main();
  namespace_feca9c28828dcbfc::main();
  level.var_a681fe81093a1924 = &function_c7d76ffe1455b59;
  load::main();
  namespace_b8dca11c39ebace2::init();
  compass::setupminimap("compass_map_zm_sat_hornet");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level.ttlos_suppressasserts = 1;
  level.vending_machines_powered_on_at_start = 1;
  level val::set("power_on", "task_logic_activate", 0);
  level thread function_702b9eaed3d5f7b();
  level namespace_923cf551235ca152::main();
  level namespace_eda35935b3eb9374::main();

  if(isusingmatchrulesdata() && getmatchrulesdata("zmData", "papQuest")) {
    level thread namespace_b3e148c395ea82a6::init();
  }

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"katana", &function_c04de7e7132caec0);
  setdvarifuninitialized(@ "hash_ea917e1597aab9a0", 1);
  level thread function_c6028f04a34db234();
  level thread function_e6607c54c4fa7aec();
  utility::registersharedfunc(#"arsenal", #"hash_713b8231d6897f0c", &function_28bdc2f0cf5c3f87);
  level thread function_18d7a0868d0f3dc0();

  level function_e076c3d367c3896b();
}

function function_c7d76ffe1455b59(var_f1fbc291f2430b1e) {
  var_8c4fe62d01999d1e = zone_manager::get_current_zone(0, 1);

  if(!isDefined(var_8c4fe62d01999d1e)) {
    var_694f3a89867d3674 = getclosestpointonnavmesh(self.origin);
    var_8c4fe62d01999d1e = zone_manager::function_90e5c3e2272b0130(var_694f3a89867d3674);
  }

  if(var_f1fbc291f2430b1e) {
    if(var_8c4fe62d01999d1e.zone_name == "zone_lava_garden_a") {
      self setscriptablepartstate("beam_higher", "on");
    } else {
      self setscriptablepartstate("beam", "on");
    }

    return;
  }

  if(var_8c4fe62d01999d1e.zone_name == "zone_lava_garden_a") {
    self setscriptablepartstate("beam_higher", "off");
    return;
  }

  self setscriptablepartstate("beam", "off");
}

function function_702b9eaed3d5f7b() {
  level utility::flag_wait("power_on");
  level thread zm_fasttravel::post_init();
}

function function_c04de7e7132caec0(params) {
  var_dfaf1359054cbf1e = ["green", "blue", "purple", "orange"];
  str_color = "orange";

  foreach(param in params) {
    if(issubstr(param, "color")) {
      str_color = removesubstr(param, "color_");

      if(!arraycontains(var_dfaf1359054cbf1e, str_color)) {
        str_color = utility::array_random(var_dfaf1359054cbf1e);
      }

      continue;
    }

    if(issubstr(param, "pap")) {
      var_951c89546ec50477 = int(removesubstr(param, "pap_"));
    }
  }

  var_8a61d4195b4b6e64 = getscriptbundle("itemspawnentry:zm_sat_item_weapon_me_elnath_" + str_color);

  foreach(player in level.players) {
    v_pos = vectorNormalize(anglesToForward(player.angles)) * 100 + player.origin;
    spawnoptions = common_item::function_bc5ff2958b71a708(v_pos, (180, 0, 0));
    spawnoptions.var_545526f5ef64607 = var_951c89546ec50477;
    var_186458bd9b683e2d = item_weapon::function_b960bc85ea91de14(var_8a61d4195b4b6e64, spawnoptions);
  }
}

function function_c6028f04a34db234() {
  self notify(#"hash_f66cfc346fda2e03");
  self endon(#"hash_f66cfc346fda2e03");
  level magicbox::function_2e49cd8681e36211(1);
  utility::flag_wait("completed_ww_step_6");
  level magicbox::function_2e49cd8681e36211(0);
  level magicbox::function_6c4ffb8218367c4b(%"hash_63159478bc89ba97", 4);
}

function function_e6607c54c4fa7aec() {
  level endon(#"game_ended");

  while(true) {
    if(level.contentmanager.spawnedinstances && level.contentmanager.spawnedinstances.size >= 10) {
      level utility::flag_set("content_manager_populated");
    }

    wait 1;
  }
}

function function_28bdc2f0cf5c3f87(ARSENAL) {
  var_2d388c591643add7 = zone_manager::function_90e5c3e2272b0130(ARSENAL.var_ed56d91af64d44bc.origin);

  if(var_2d388c591643add7.script_zone_name == "zone_second_bailey_c") {
    return 1;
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
  level utility::flag_set("rh_col_set");
}

function private function_e076c3d367c3896b() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x41>", "<dev string:x62>", &function_9d257137508aadb, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6c>", "<dev string:x8c>", &function_bf409c9f3fd73e00, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_9d257137508aadb() {
  current_zone = level.players[0] zone_manager::get_current_zone();

  if(!isDefined(current_zone)) {
    return;
  }

  zm_utility::function_549e7bc8f78816f2([zm_utility::function_fbb7d4c98261e273(current_zone.zone_name)], level.var_6f89b56853b0e818);
}

function private function_bf409c9f3fd73e00() {
  current_zone = level.players[0] zone_manager::get_current_zone();

  if(!isDefined(current_zone)) {
    return;
  }

  zm_utility::function_81ecff068420355d([zm_utility::function_fbb7d4c98261e273(current_zone.zone_name)], level.var_6f89b56853b0e818);
}

# /