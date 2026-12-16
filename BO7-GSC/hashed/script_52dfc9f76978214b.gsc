/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_52dfc9f76978214b.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4775ad0a02cebe9c;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ammo_cache.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_round_reward_bundle.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_exfil_sat.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\bots\bots;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;

#namespace namespace_6ea62d0732b92856;

function private autoexec __init__system__() {
  system::register(#"zm_sat_firefly_dmps_ee", undefined, &pre_init, &post_init);
}

function private pre_init() {
  if(!getdvarint(@ "hash_dfe5227c40e9c4e0", 0)) {
    return;
  }

  level.var_b171481be469074a = &function_333bde7572c80112;
}

function private post_init() {
  if(!getdvarint(@ "hash_dfe5227c40e9c4e0", 0)) {
    return;
  }

  if(game_utility::function_21211f3255f8ea58()) {
    return;
  }

  zm_quest::function_3c363613c60958f5("progressing_dmps_ee");
  level utility::flag_wait("zm_sat_firefly_script_dmps_ee_cs_completed");
  level._effect["ee_dempsey_confetti"] = loadfxasset("vfx_present_box_opening");
  level._effect["ee_dempsey_outro_teleport"] = loadfxasset("vfx_t10_gameplay_zm_bgb_anywhere_but_here_teleport_zmb_3p");
  level utility::flag_wait("begin_round_logic");

  if(zm_quest::function_73720cdf21c3cfd7(#"hash_a6217f7c54f7fe9b", #"hash_a7f8f3b406850dc7") == 1) {
    return;
  }

  level.dempsey_ee = spawnStruct();
  level.dempsey_ee.var_d28d9482cfeff43a = utility::getStruct("ee_dempsey_corpse_interact", "script_noteworthy");
  level.dempsey_ee.var_f49b6a5d2ee8687f = spawnscriptable("zm_sat_firefly_dmps_ee_dog_tag", level.dempsey_ee.var_d28d9482cfeff43a.origin, level.dempsey_ee.var_d28d9482cfeff43a.var_70c0cfdd8a1dc7fc);
  var_7a7d2a7c40f92e6 = zm_quest::function_91f9590e98d57ff6(level.dempsey_ee.var_d28d9482cfeff43a.origin + (0, 0, 40), &function_3f9de58378affab6, &function_a83d1b634592a8aa, "extrasmallnohint");

  if(!isDefined(level.var_5000c3c1cd028258)) {
    level.var_5000c3c1cd028258 = undefined;
  }

  level callback::add(#"player_laststand", &function_b1a70274e9508a18);
  level callback::add(#"player_disconnect", &on_player_disconnect);
  level callback::add(#"player_death", &on_player_death);
  level callback::add("on_round_start", &on_round_start);
  var_c1431bb87d1ae18f = utility::getStructArray("dempsey_ee_ammo_cache", "script_noteworthy");

  foreach(var_c08325a9a6586e42 in var_c1431bb87d1ae18f) {
    ammo_cache::function_48881059553792e5(var_c08325a9a6586e42);
  }

  level.dempsey_ee.var_f49b6a5d2ee8687f thread function_74a033df096e13f7(360);

  function_dc9575c570392624();
}

function private function_74a033df096e13f7(n_radius) {
  level endon(#"hash_6c3c8bdf0685121", #"game_ended");
  self endon(#"death");
  distance = n_radius * n_radius;
  cooldown = 0;
  level.var_dd91b52f035361f1 = function_969ac5856f00b60d(12);

  while(true) {
    waitframe();

    foreach(player in level.players) {
      if(!player) {
        continue;
      }

      if(!player function_c3a6af58f5d35581()) {
        continue;
      }

      if(player.var_ead23cb79813e5c8) {
        continue;
      }

      if(distance2dsquared(player.origin, self.origin) < distance) {
        if(!isDefined(player.var_e1daef9711417e0a)) {
          player.var_e1daef9711417e0a = 0;
        }

        if(gettime() >= player.var_e1daef9711417e0a) {
          player function_e7758575f2df091d();

          if(player) {
            cooldown = randomintrange(10, 16);
            player.var_e1daef9711417e0a = gettime() + cooldown * 1000;
          }
        }
      }
    }
  }
}

function private function_333bde7572c80112(struct, model) {
  struct.zone = zone_manager::function_90e5c3e2272b0130(model.origin);

  if(issubstr(struct.zone.zone_name, "dempsey")) {
    model utility::function_7c10ea82c1e305b8(#"icon", #"idle");
    return;
  }

  utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", model, "icon");
}

function private function_3f9353521140519a(player) {
  level endon(#"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");
  player endon(#"death_or_disconnect");
  player zm_utility::function_d47920bb0d5fa327("firefly_eedmps_progresswatcher");
  player.var_d91bc3888438ec5d = player laststand::function_7072b516e6cffb7c();
  player laststand::function_39844c1e879cc048(0);
  player utility::ent_flag_set("dmp_loadout_saved");
  level thread function_ec810f013ce9dc70(player, getdvarint(@ "hash_fed72ff304b8fb85", 90));
  wait 1;
  player playlocalsound(#"evt_ee_dmps_memory_oneshot_1");
  level thread function_7938ae2780b6c1a9();
  level thread function_5da12109f922c4a9("ee_dempsey_scene_node_1st");
  level thread function_5da12109f922c4a9("ee_dempsey_scene_node_2nd");
  level thread function_5da12109f922c4a9("ee_dempsey_scene_node_3rd");

  level thread function_c021d724e05ab662();

  player thread function_369a9e46dcc66b79();
  var_4960ab80458481ac = utility::getStruct("ee_dempsey_path_1_1", "script_noteworthy");
  level function_ae078525075bf167(var_4960ab80458481ac, 0);
  var_4960ae8045848845 = utility::getStruct("ee_dempsey_path_1_2", "script_noteworthy");
  level function_ae078525075bf167(var_4960ae8045848845, 0);
  var_4960ad8045848612 = utility::getStruct("ee_dempsey_path_1_3", "script_noteworthy");
  level function_ae078525075bf167(var_4960ad8045848612, 1, 1);
  player function_f1bbee8fd5d8e521(var_4960ad8045848612, "_1st");
  function_9464570ccdf080fd(var_4960ad8045848612, 1, 5);
  level notify(#"end_timer");
  level utility::flag_set("stop_dempsey_anguished_thoughts");
  level utility::flag_waitopen("stop_dempsey_anguished_thoughts");
  level thread function_ec810f013ce9dc70(player, getdvarint(@ "hash_fed72cf304b8f4ec", 120));
  var_7525b28065b130d1 = utility::getStruct("ee_dempsey_path_2_1", "script_noteworthy");
  level function_ae078525075bf167(var_7525b28065b130d1, 0, 0);
  var_7525af8065b12a38 = utility::getStruct("ee_dempsey_path_2_2", "script_noteworthy");
  level function_ae078525075bf167(var_7525af8065b12a38, 1, 1);
  player function_f1bbee8fd5d8e521(var_7525af8065b12a38, "_2nd");
  level utility::flag_wait("weaver_zombie");
  wait 5;
  function_9464570ccdf080fd(var_7525af8065b12a38, 1, 10);
  function_9464570ccdf080fd(var_7525af8065b12a38, 2, 10);
  level notify(#"end_timer");
  level utility::flag_set("stop_dempsey_anguished_thoughts");
  level utility::flag_waitopen("stop_dempsey_anguished_thoughts");
  level thread function_ec810f013ce9dc70(player, getdvarint(@ "hash_fed72df304b8f71f", 150));
  player playlocalsound(#"evt_ee_dmps_memory_oneshot_3");
  var_6863f9805cfbcaf6 = utility::getStruct("ee_dempsey_path_3_1", "script_noteworthy");
  level function_ae078525075bf167(var_6863f9805cfbcaf6, 0);
  var_6863f8805cfbc8c3 = utility::getStruct("ee_dempsey_path_3_2", "script_noteworthy");
  level function_ae078525075bf167(var_6863f8805cfbc8c3, 0);
  var_6863f7805cfbc690 = utility::getStruct("ee_dempsey_path_3_3", "script_noteworthy");
  level function_ae078525075bf167(var_6863f7805cfbc690, 0);
  var_6863fe805cfbd5f5 = utility::getStruct("ee_dempsey_path_3_4", "script_noteworthy");
  level function_ae078525075bf167(var_6863fe805cfbd5f5, 1, 1);
  player function_f1bbee8fd5d8e521(var_6863fe805cfbd5f5, "_3rd");
  function_9464570ccdf080fd(var_6863fe805cfbd5f5, 1, 15);
  function_9464570ccdf080fd(var_6863fe805cfbd5f5, 2, 15);
  level utility::flag_set("stop_dempsey_anguished_thoughts");
  level utility::flag_set("final_zombies");
  level thread function_9464570ccdf080fd(var_6863fe805cfbd5f5, 3, 15);
  level utility::flag_waitopen("stop_dempsey_anguished_thoughts");
  level utility::flag_waitopen("final_zombies");
  level notify(#"end_timer");
  wait 2;
  utility::fadetoblackforplayerkeepui(player, 1, 1);
  zm_quest::function_d5ef98341fd6a057([#"hash_cd18ff635690b728"], [player]);
  level thread function_2752e506ed65c7e2(player, 1);
}

function private function_369a9e46dcc66b79() {
  level endon(#"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");
  self endon(#"death_or_disconnect");
  var_4960ad8045848612 = utility::getStruct("ee_dempsey_path_1_3", "script_noteworthy");
  function_c4ee29c73ef1fcd4(var_4960ad8045848612.origin, 0.9);
  zm_quest::function_d5ef98341fd6a057([#"hash_35748cc8737d1f20"], [self]);

  if(!level utility::flag("ee_dempsey_player_aproach_1st")) {
    level utility::flag_wait("ee_dempsey_player_aproach_1st");
    zm_quest::function_d5ef98341fd6a057([#"hash_a441228c07a01103"], [self]);
  }

  thread function_60f1468014d292ae(1);
  level utility::flag_wait("stop_dempsey_anguished_thoughts");
  wait 1.5;
  zm_quest::function_d5ef98341fd6a057([#"hash_185512b6f5e2466f"], [self]);
  zm_vo::function_8c1a12974bd11f01(#"hash_e9ee6801a40955e");
  wait 1;
  zm_quest::function_d5ef98341fd6a057([#"hash_185514b6f5e249d5"], [self]);
  level utility::flag_clear("stop_dempsey_anguished_thoughts");
  var_7525af8065b12a38 = utility::getStruct("ee_dempsey_path_2_2", "script_noteworthy");
  function_c4ee29c73ef1fcd4(var_7525af8065b12a38.origin, 0.95);
  self playlocalsound(#"evt_ee_dmps_memory_oneshot_2");
  zm_quest::function_d5ef98341fd6a057([#"hash_35748fc8737d2439"], [self]);
  level utility::flag_wait("ee_dempsey_player_aproach_2nd");
  function_4d0081e243efa5a7();
  wait 1;
  thread function_60f1468014d292ae(2);
  level utility::flag_wait("stop_dempsey_anguished_thoughts");
  wait 1.5;
  zm_vo::function_8c1a12974bd11f01(#"hash_f5521d41e914d3a2");
  zm_vo::function_8c1a12974bd11f01(#"hash_f5521c41e914d1ef");
  zm_quest::function_d5ef98341fd6a057([#"hash_e278e0a10416c460"], [self], 1);
  level utility::flag_clear("stop_dempsey_anguished_thoughts");
  var_6863fe805cfbd5f5 = utility::getStruct("ee_dempsey_path_3_4", "script_noteworthy");
  function_c4ee29c73ef1fcd4(var_6863fe805cfbd5f5.origin, 0.9);
  zm_quest::function_d5ef98341fd6a057([#"hash_5231859c3da24e85"], [self]);

  if(!level utility::flag("ee_dempsey_player_aproach_3rd")) {
    zm_quest::function_d5ef98341fd6a057([#"hash_5231829c3da2496c"], [self]);
  }

  level utility::flag_wait("ee_dempsey_player_aproach_3rd");
  zm_vo::function_8c1a12974bd11f01(#"hash_1aa9253ac34db4a6");
  wait 0.5;
  zm_vo::function_8c1a12974bd11f01(#"hash_c59ac25c28984abc");
  wait 0.5;
  zm_vo::function_8c1a12974bd11f01(#"hash_c59ac55c28984fd5");
  wait 2;
  thread function_60f1468014d292ae(3);
  level utility::flag_wait("stop_dempsey_anguished_thoughts");
  wait 2;
  zm_vo::function_8c1a12974bd11f01(#"hash_87233230102f8dfb");
  zm_vo::function_8c1a12974bd11f01(#"hash_87233330102f8fae");
  level utility::flag_clear("stop_dempsey_anguished_thoughts");
  thread function_dd9ac7b8a6a8d8d8();
  zm_vo::function_8c1a12974bd11f01(#"hash_87233430102f9161");
}

function private function_4d0081e243efa5a7() {
  if(!level.var_e7624f154d32ca39) {
    return;
  }

  level.var_e7624f154d32ca39 endon(#"death");
  level.var_e7624f154d32ca39 dialogue::say_dialogue("dx_zm_ffds_ffde_weav_ds2szaln1", [self]);
  zm_vo::function_8c1a12974bd11f01(#"hash_472d0c4f06bd9a57");
  level.var_e7624f154d32ca39 dialogue::say_dialogue("dx_zm_ffds_ffde_weav_ds2szaln3", [self]);
  level.var_e7624f154d32ca39 delete();
}

function private function_7938ae2780b6c1a9() {
  level endon(#"game_ended");
  utility::waittill_any("ee_dempsey_success", "ee_dempsey_fail_time_out", "ee_dempsey_fail_death", "ee_quit_dempsey");

  if(!level.var_ecdf2ac1463b43f7) {
    return;
  }

  foreach(node in level.var_ecdf2ac1463b43f7) {
    node scene::cleanup(1);
  }

  level.var_ecdf2ac1463b43f7 = undefined;
}

function private function_8aecabb31a4a9b1(player, b_success) {
  self notify(#"hash_d5f3ae24b932d880");
  self endon(#"hash_d5f3ae24b932d880");
  level endon(#"game_ended");

  if(!player) {
    return;
  }

  player endon(#"death_or_disconnect");
  level.var_48adb603fa373e5a = player;
  var_e690706d325e4ea5 = utility::getStruct("Align_Node_tag_align_dempsey_sq_Node", "script_noteworthy");
  var_e690706d325e4ea5 scene::add_scene_func(var_e690706d325e4ea5, &function_49119fc6f5340249, "callback_play");
  var_e690706d325e4ea5 thread scene::play([player], "outro", "sat_cin_zm_fly_dempsey_sq");
  var_7208b27864e40fd2 = var_e690706d325e4ea5 scene::function_b3c7b792a7a154fa("outro");
  player thread function_caf545443688a4c2(20 + var_7208b27864e40fd2);
  frametime = 7.659;
  var_e690706d325e4ea5 utility::delaythread(frametime, &function_987623e8b5f03a26);
  return var_7208b27864e40fd2;
}

function private function_3f9de58378affab6(player) {
  if(!player) {
    return;
  }

  if(player.interactions_disabled) {
    return;
  }

  if(isDefined(level.var_5000c3c1cd028258)) {
    return;
  }

  if(!zm_quest::function_f98968f17772726c(1)) {
    return;
  }

  if(utility::flag("ee_dempsey_success")) {
    return;
  }

  if(utility::flag("ee_dempsey_in_cd")) {
    return;
  }

  if(!player function_c3a6af58f5d35581()) {
    return;
  }

  if(namespace_6538eb3d75c4239b::function_3b6fdecae0ef008a()) {
    return;
  }

  if(utility::flag("ee_zone_enabled")) {
    return;
  }

  zone = zone_manager::function_14488b22d0abde53("zone_dempsey");

  if(zone.is_enabled) {
    return;
  }

  level notify(#"hash_6c3c8bdf0685121");
  player.var_ead23cb79813e5c8 = 1;
  level thread function_f9a11ebb2a692ae7(player);
}

function private function_a83d1b634592a8aa(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function private function_ec810f013ce9dc70(player, var_3cd5bea2a8d3e74) {
  self notify(#"hash_de4501463f07b504");
  self endon(#"hash_de4501463f07b504");
  level endon(#"game_ended", #"end_timer", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey", #"hash_d99fc4364f826d8d", #"hash_8d599488361bba0b");

  if(getdvarint(@ "hash_8460eb89406c8c79", 0)) {
    return;
  }

  wait var_3cd5bea2a8d3e74;
  level thread function_2752e506ed65c7e2(player, 2);
}

function private function_5c150f0f70075281(var_4152716875a1b083) {
  self notify(#"hash_b70e79bf12d069ff");
  self endon(#"hash_b70e79bf12d069ff");
  level endon(#"game_ended");
  utility::flag_set("ee_dempsey_in_cd");
  level endon(#"ee_dempsey_in_cd");
  level.dempsey_ee.var_587158e5201d2f03 = zm_utility::get_round_number() + var_4152716875a1b083;
  level waittill(#"hash_6c80ae5b7350fb87");
  utility::flag_clear("ee_dempsey_in_cd");
  level.dempsey_ee.var_587158e5201d2f03 = undefined;
}

function private function_88a419361b00442f(s_des, fade_time, fade_out = 1, fade_in = 1, wait_time = 1) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(self.isdisconnecting) {
    return;
  }

  val::set("teleporting", "ignoreme", 1);

  if(fade_out) {}

  self predictstreamposuntilcleared(s_des.origin);
  wait wait_time + 1;
  self setOrigin(s_des.origin);

  if(fade_in) {}

  val::reset("teleporting", "ignoreme");
}

function private function_ae078525075bf167(var_4b4e6b999024cf0d, var_c311e6c84f3cb2f8, var_1156c808813c79b) {
  self notify(#"hash_b2d6c34b970c9248");
  self endon(#"hash_b2d6c34b970c9248");
  level endon(#"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");

  if(!isDefined(var_1156c808813c79b)) {
    var_1156c808813c79b = 0;
  }

  if(!isDefined(level.var_9422388247d2fdc3)) {
    var_394c654dd839693a = utility::getStruct(level.dempsey_ee.var_d28d9482cfeff43a.target, "targetname").origin + (0, 0, 70);
    level.var_9422388247d2fdc3 = utility::spawn_model("tag_origin", var_394c654dd839693a, (0, 0, 0));
    level.var_9422388247d2fdc3.fx = spawnscriptable(%"zm_sat_firefly_dmps_ee_wisp", (0, 0, 0), level.var_9422388247d2fdc3.angles, level.var_9422388247d2fdc3);
  } else {
    var_394c654dd839693a = level.var_9422388247d2fdc3.origin;
  }

  level.var_9422388247d2fdc3 endon(#"death");
  var_e9b40caab3ce7ddf = var_4b4e6b999024cf0d.origin;
  state = level.var_9422388247d2fdc3.fx getscriptablepartstate("trail");

  if(state == "off") {
    level.var_9422388247d2fdc3.fx setscriptablepartstate("base", "spawn");
    wait 1;
    level.var_9422388247d2fdc3.fx setscriptablepartstate("base", "hide");
    level.var_9422388247d2fdc3.fx setscriptablepartstate("trail", "on");
  }

  playsoundatpos(level.var_9422388247d2fdc3.origin, #"hash_92ceb7c21253ce83");
  level.var_9422388247d2fdc3 playLoopSound(#"hash_8acb238bee3c5990");
  n_travel_time = distance(var_394c654dd839693a, var_e9b40caab3ce7ddf) / 200;
  level.var_9422388247d2fdc3 moveTo(var_e9b40caab3ce7ddf, n_travel_time, 0.1, 0.1);
  level.var_9422388247d2fdc3 waittill(#"movedone");

  var_c311e6c84f3cb2f8 = getdvarint(@ "hash_caf42acfdba7ba97", 0) == 1 ? 0 : var_c311e6c84f3cb2f8;

  if(var_c311e6c84f3cb2f8) {
    while(true) {
      if(!level.var_9422388247d2fdc3 || !level.var_5000c3c1cd028258) {
        return;
      }

      if(distance(level.var_9422388247d2fdc3.origin, level.var_5000c3c1cd028258.origin) <= 500 && level.var_5000c3c1cd028258 trace::can_see_origin(level.var_9422388247d2fdc3.origin, 0, undefined, undefined, 0)) {
        break;
      }

      wait 0.1;
    }
  }

  if(var_1156c808813c79b) {
    playsoundatpos(level.var_9422388247d2fdc3.origin, #"hash_567799dd736a6842");
    level.var_9422388247d2fdc3.fx setscriptablepartstate("base", "despawn");
    waitframe();
    level.var_9422388247d2fdc3.fx setscriptablepartstate("trail", "off");
    wait 1;
    level.var_9422388247d2fdc3.fx setscriptablepartstate("base", "hide");
  }
}

function private function_f1bbee8fd5d8e521(s_des, suffix = "") {
  level endon(#"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");

  if(!self) {
    assertmsg("<dev string:x24>");
    return;
  }

  self endon(#"death_or_disconnect");

  while(isDefined(self)) {
    if(distance(s_des.origin, self.origin) < 300) {
      level utility::flag_set("ee_dempsey_player_aproach" + suffix);
      return;
    }

    wait 0.5;
  }
}

function private function_9464570ccdf080fd(var_6469c1e4d3ac4060, var_909487a97fce4608, var_64971a396b32cb6c) {
  level endon(#"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");

  if(!isDefined(level.var_ff46eb8f8b48e51e)) {
    level.var_ff46eb8f8b48e51e = [];
  }

  a_s_spawners = utility::getStructArray(var_6469c1e4d3ac4060.target, "targetname");

  foreach(spawner in a_s_spawners) {
    if(spawner.script_int && int(spawner.script_int) == var_909487a97fce4608) {
      wait randomfloatrange(0.1, 0.7);
      agent = agent_manager::spawn_agent(spawner.script_label, spawner.origin);

      if(!agent) {
        continue;
      }

      agent val::set("ee_dempsey", "ignore_cleanup", 1);
      agent.no_powerups = 1;
      agent.var_7ee152b43c7188e1 = 1;
      agent.var_a13bed1ac47e1b2c = 1;
      agent.ignore_enemy_count = 1;
      agent.var_eb92c31552620100 = 1;
      agent val::set("ee_dempsey", "show_healthbar", 0);

      if(getdvarint(@ "hash_d7aaef916a6664a6", 0) == 1) {
        agent val::set("<dev string:x49>", "<dev string:x54>", 1);
      }

      agent val::set("ee_dempsey", "allow_dismember", 0);
      agent zombie_utils::function_dfae6a5bd222c586(&function_e1d01fbd58de8041);
      agent thread zone_spawner::function_ce10e453e7f7bb8e(spawner, spawner.origin);
      var_49f7091014d2c59 = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(spawner.origin);
      agent zombie_utils::function_b9f07a39b299f9d6(var_49f7091014d2c59 + var_64971a396b32cb6c);
      agent zombie_utils::function_a8ce00e0448cb6f0("run", "dempsey_ee", 6);
      agent thread function_ee95d57c246635af();

      if(!isDefined(level.var_ff46eb8f8b48e51e)) {
        level.var_ff46eb8f8b48e51e = [];
      }

      level.var_ff46eb8f8b48e51e[level.var_ff46eb8f8b48e51e.size] = agent;
    }

    waitframe();
  }

  while(level.var_ff46eb8f8b48e51e.size > 0) {
    level.var_ff46eb8f8b48e51e = function_46f9072493651dc9(level.var_ff46eb8f8b48e51e);
    waitframe();
  }

  if(level utility::flag("final_zombies")) {
    level utility::flag_clear("final_zombies");
  }
}

function private function_ee95d57c246635af() {
  self endon(#"death");
  level endon(#"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");

  while(true) {
    if(self._blackboard && self._blackboard.var_ea5eb773cb969ee1) {
      level.var_ff46eb8f8b48e51e = arrayremove(level.var_ff46eb8f8b48e51e, self);
      break;
    }

    waitframe();
  }
}

function private function_e1d01fbd58de8041(params) {
  params.var_d20799805edf0194 = 1;
  return params.idamage;
}

function private function_f9a11ebb2a692ae7(player) {
  self notify(#"hash_ed262864e0780708");
  self endon(#"hash_ed262864e0780708");

  if(!player) {
    assertmsg("<dev string:x63>");
    return;
  }

  level endon(#"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");
  player endon(#"death_or_disconnect");
  level.var_5000c3c1cd028258 = player;
  level.var_48adb603fa373e5a = undefined;

  if(player.var_7c12ff1f16e900ce) {
    player.var_7c12ff1f16e900ce utility::callsharedfunc(#"europa", #"hash_461d60a67b99be95");
    player.var_7c12ff1f16e900ce utility::callsharedfunc(#"europa", #"hash_128edca9c946949c");
  }

  if(player.var_e39ecdb6e8092826 || player.var_946d3fe38a85ecfb) {
    player thread namespace_543b7a436c37c5c8::function_6fa2b0b46d2abcf7(1);
  }

  level utility::flag_set("progressing_dmps_ee");
  player notify(#"progressing_dmps_ee");
  player val::set("dmps_ee_intro", "ignoreme", 1);
  player val::set("dmps_ee_hud", "show_hud", 0);
  player val::set("dmps_ee", "killstreaks", 0);
  player val::set("dmps_ee", "round_spawning_ignore_player", 1);
  player val::set("dmps_ee", "allow_battlechatter_vo", 0);
  player val::set("dmps_ee", "show_compass", 0);
  player player::hideminimap(1);
  namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 1, 1);
  player.w_current = player getcurrentweapon();
  player playlocalsound(#"evt_ee_dmps_intro_oneshot_design");
  level musicbank_utility::function_5aca66c390aa347d(player, #"dmps_ee");
  level.dempsey_ee.var_f49b6a5d2ee8687f utility::function_7c10ea82c1e305b8("base", "hide");
  player inventory_utility::givegunlessweapon();
  level thread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 0, 1);
  var_e690706d325e4ea5 = utility::getStruct("Align_Node_tag_align_dempsey_sq_Node", "script_noteworthy");
  player predictstreamposuntilcleared(var_e690706d325e4ea5.origin);
  var_e690706d325e4ea5 thread scene::play([player], "intro", "sat_cin_zm_fly_dempsey_sq");
  var_260d27bd8f3f0772 = var_e690706d325e4ea5 scene::function_b3c7b792a7a154fa("intro");
  var_902111f313d946b2 = 5.5;
  wait var_902111f313d946b2;
  player thread zm_vo::function_8c1a12974bd11f01(#"hash_5d6e9f86c3812a93");
  wait var_260d27bd8f3f0772 - var_902111f313d946b2 - 0.1;
  player inventory_utility::takegunlessweapon(player.w_current);
  level utility::flag_set("ee_zone_enabled");
  zone_manager::function_b59ce32b3b1a7b17("zone_dempsey", 1);
  zm_quest::function_d7216beb89a22329();
  player.var_dd8181302015d608 = 1;
  player.var_d8b6478c60035b21 = 1;
  player function_bc0a305b4f9be91c();
  level thread function_3f9353521140519a(player);
}

function private function_2752e506ed65c7e2(player, var_a434aa2bbfdadfea) {
  self notify(#"hash_80da323e47baa656");
  self endon(#"hash_80da323e47baa656");

  if(var_a434aa2bbfdadfea == 2) {
    namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 1, 1);
  }

  function_d3497ff6949c6bea();

  if(!player || player.isdisconnecting) {
    level thread function_f665ad8b0558bc79();
    level notify(#"ee_quit_dempsey");
    return;
  }

  player endon(#"death_or_disconnect");
  player.var_dd8181302015d608 = 0;
  player.var_d8b6478c60035b21 = undefined;
  player.var_a327dbacf3205a5f = undefined;
  player clearclienttriggeraudiozone(5);
  player val::reset_all("dmps_ee");
  zm_quest::function_d04a18ed4295a8cd();
  player player::showminimap();
  level musicbank_utility::function_4f253fd35ec68cbc(player, #"dmps_ee");
  player thread namespace_543b7a436c37c5c8::function_6fa2b0b46d2abcf7(1);
  player playlocalsound(#"evt_ee_dmps_outro_oneshot_design");
  player val::set("dempsey_scene_end", "allow_battlechatter_vo", 0);
  player val::set("dempsey_scene_end", "ignore_playable_area_check", 1);

  switch (var_a434aa2bbfdadfea) {
    case 1:
      player function_88a419361b00442f(level.dempsey_ee.var_d28d9482cfeff43a, 1, 1, 1, 3);
      level utility::flag_set("ee_dempsey_success");
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_a7f8f3b406850dc7", 1);
      player function_37e122b643059d9();
      break;
    case 2:
      level notify(#"ee_dempsey_fail_time_out");
      player function_88a419361b00442f(level.dempsey_ee.var_d28d9482cfeff43a, 1, 1, 1, 3);
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_a7f8f3b406850dc7", 1);
      level thread function_5c150f0f70075281(getdvarint(@ "hash_fc0619bb07377c04", 3));
      break;
    case 3:
      level notify(#"ee_dempsey_fail_death");
      zm_quest::function_4eefe6de31f5ddab(#"hash_a6217f7c54f7fe9b", #"hash_a7f8f3b406850dc7", 1);
      level thread function_5c150f0f70075281(getdvarint(@ "hash_fc0619bb07377c04", 3));
      break;
    case 4:
    default:
      level notify(#"ee_quit_dempsey");
      break;
  }

  player setclientomnvar("ui_zm_is_bear_attack_quest", 0);
  player setclientomnvar("ui_zm_is_bear_attack_quest_show_loadout", 0);
  player function_41fdcd23019ab260(var_a434aa2bbfdadfea);
  player val::reset("dmps_ee_hud", "show_hud");
  player function_fb13b9f3784f1e69(var_a434aa2bbfdadfea);
  level thread function_f665ad8b0558bc79();
  player clearpredictedstreampos();
}

function private function_d3497ff6949c6bea() {
  level.var_5000c3c1cd028258 = undefined;
  level utility::flag_clear("progressing_dmps_ee");
  level utility::flag_clear("ee_dempsey_player_aproach_1st");
  level utility::flag_clear("ee_dempsey_player_aproach_2nd");
  level utility::flag_clear("ee_dempsey_player_aproach_3rd");
  level utility::flag_clear("stop_dempsey_anguished_thoughts");
  level utility::flag_clear("weaver_zombie");
  level utility::flag_clear("final_zombies");
  level utility::flag_clear("ee_zone_enabled");

  if(level.var_9422388247d2fdc3.fx) {
    level.var_9422388247d2fdc3.fx freescriptable();
    level.var_9422388247d2fdc3.fx = undefined;
  }

  if(level.var_9422388247d2fdc3) {
    level.var_9422388247d2fdc3 delete();
    level.var_9422388247d2fdc3 = undefined;
  }

  foreach(zombie in level.var_ff46eb8f8b48e51e) {
    if(zombie && isalive(zombie)) {
      zombie thread function_44f5bec4abb163f1();
    }
  }

  level.var_ff46eb8f8b48e51e = undefined;
  zone_manager::function_b59ce32b3b1a7b17("zone_dempsey", 0);
}

function private function_41fdcd23019ab260(var_a434aa2bbfdadfea) {
  self notify(#"hash_74997cbbfadec1f6");
  self endon(#"hash_74997cbbfadec1f6");
  player = self;

  if(!player || player.isdisconnecting) {
    return;
  }

  player endon(#"death_or_disconnect");

  if(var_a434aa2bbfdadfea == 2) {
    level thread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 0, 1);
  } else {
    level thread utility::fadetoblackforplayerkeepui(player, 0, 1);
  }

  switch (var_a434aa2bbfdadfea) {
    case 1:
    case 2:
      n_time = 3;
      var_d457fb6c4fe1838b = function_8aecabb31a4a9b1(player);

      if(var_d457fb6c4fe1838b) {
        wait var_d457fb6c4fe1838b - n_time;
      }

      if(var_a434aa2bbfdadfea == 2) {
        level thread zm_quest::function_d5ef98341fd6a057([#"dempsey_fail"], [player]);
      }

      wait n_time;
      player val::reset_all("dempsey_scene_end");
      player function_17a61640a7d3926f();
      break;
    case 3:
      player val::reset_all("dempsey_scene_end");
      player function_17a61640a7d3926f();
      break;
    case 4:
    default:
      break;
  }
}

function private function_fb13b9f3784f1e69(var_a434aa2bbfdadfea) {
  self notify(#"hash_811adc71dc62ec1f");
  self endon(#"hash_811adc71dc62ec1f");
  player = self;

  if(!player || player.isdisconnecting) {
    return;
  }

  player endon(#"death_or_disconnect");

  switch (var_a434aa2bbfdadfea) {
    case 1:
      player thread function_eb7ee44cc16f20f3("zm_round_reward_bundle_dmps_ee_rewards");
      player.var_22b2d8efdd28e8cb = 1;
      zm_quest::function_d5ef98341fd6a057([#"hash_af268a0605c0e692"], [player]);
      player zm_vo::function_8c1a12974bd11f01(#"hash_de957fa188ad8e22");
      player.var_22b2d8efdd28e8cb = undefined;
      break;
    case 2:
    case 3:
    case 4:
    default:
      break;
  }
}

function private function_37e122b643059d9() {
  params = spawnStruct();
  params.timestamp = gettime();
  params.questname = #"zm_sat_firefly_dmps_ee";
  params.var_be82617e5e8087bd = [self];
  params.event = #"zm_sq_quest_complete";
  level callback::callback(#"hash_6c71d319dc089c27", params);
  level callback::callback("zm_sq_quest_complete", params);
}

function private function_44f5bec4abb163f1() {
  self endon(#"death");
  wait 2.5;
  self kill();
}

function private function_f665ad8b0558bc79() {
  level endon(#"game_ended");
  level waittill(#"on_round_start");

  if(level.dempsey_ee.var_f49b6a5d2ee8687f) {
    level.dempsey_ee.var_f49b6a5d2ee8687f utility::function_7c10ea82c1e305b8("base", "init");
  }
}

function private function_5da12109f922c4a9(var_1ce816c5cbca849a) {
  level endon(#"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");
  var_e690706d325e4ea5 = utility::getStruct(var_1ce816c5cbca849a, "targetname");

  if(!isDefined(level.var_ecdf2ac1463b43f7)) {
    level.var_ecdf2ac1463b43f7 = [];
  }

  level.var_ecdf2ac1463b43f7[level.var_ecdf2ac1463b43f7.size] = var_e690706d325e4ea5;

  switch (var_1ce816c5cbca849a) {
    case #"hash_5e996d81c2d545a0":
      var_e690706d325e4ea5 scene::init();
      var_e690706d325e4ea5 thread scene::play(undefined, "action");
      a_zombies = var_e690706d325e4ea5 scene::get_entities();
      waitframe();

      foreach(agent in a_zombies) {
        agent.var_bfbdd882fff3fed0 = 1;
      }

      function_71f83b13143cc649(a_zombies);
      function_96db24296f6da7e8(a_zombies, 1);
      level waittill(#"ee_dempsey_player_aproach_1st");

      if(!isDefined(level.var_ff46eb8f8b48e51e)) {
        level.var_ff46eb8f8b48e51e = [];
      }

      level.var_ff46eb8f8b48e51e[level.var_ff46eb8f8b48e51e.size] = a_zombies;
      level.var_ff46eb8f8b48e51e = function_46f9072493651dc9(level.var_ff46eb8f8b48e51e);
      function_96db24296f6da7e8(a_zombies, 0);
      break;
    case #"hash_685bc681c89071a0":
      var_e690706d325e4ea5 scene::init();
      var_e690706d325e4ea5 thread scene::play(undefined, "looping_idle");
      a_zombies = var_e690706d325e4ea5 scene::get_entities();
      waitframe();

      foreach(zombie in a_zombies) {
        zombie val::set("ee_dempsey", "allow_dismember", 0);
        var_49f7091014d2c59 = zm_utility::get_round_number();
        zombie zombie_utils::function_b9f07a39b299f9d6(var_49f7091014d2c59 + 15);
        zombie zombie_utils::function_a8ce00e0448cb6f0("walk", "dempsey_ee", 6);
        level.var_e7624f154d32ca39 = utility::spawn_model("tag_origin", zombie gettagorigin("j_head"));
        level.var_e7624f154d32ca39 linkTo(zombie, "j_head");
      }

      function_71f83b13143cc649(a_zombies);
      function_96db24296f6da7e8(a_zombies, 1);
      level waittill(#"ee_dempsey_player_aproach_2nd");

      if(!isDefined(level.var_ff46eb8f8b48e51e)) {
        level.var_ff46eb8f8b48e51e = [];
      }

      level.var_ff46eb8f8b48e51e[level.var_ff46eb8f8b48e51e.size] = a_zombies;
      level.var_ff46eb8f8b48e51e = function_46f9072493651dc9(level.var_ff46eb8f8b48e51e);
      function_96db24296f6da7e8(a_zombies, 0);
      var_e690706d325e4ea5 thread scene::play(undefined, "action_forward");
      level utility::flag_set("weaver_zombie");
      break;
    case #"hash_6f7f3181cc3b4653":
      var_e690706d325e4ea5 scene::init();
      var_e690706d325e4ea5 thread scene::play(undefined, "looping_idle");
      a_zombies = var_e690706d325e4ea5 scene::get_entities();
      waitframe();
      function_71f83b13143cc649(a_zombies);
      function_96db24296f6da7e8(a_zombies, 1);
      var_3b6440d754c366c6 = var_e690706d325e4ea5 scene::get_entity("Actor 3");

      if(var_3b6440d754c366c6) {
        var_3b6440d754c366c6 endon(#"death");
      }

      level waittill(#"ee_dempsey_player_aproach_3rd");

      if(!isDefined(level.var_ff46eb8f8b48e51e)) {
        level.var_ff46eb8f8b48e51e = [];
      }

      level.var_ff46eb8f8b48e51e[level.var_ff46eb8f8b48e51e.size] = var_e690706d325e4ea5 scene::get_entity("Actor 1");

      if(!isDefined(level.var_ff46eb8f8b48e51e)) {
        level.var_ff46eb8f8b48e51e = [];
      }

      level.var_ff46eb8f8b48e51e[level.var_ff46eb8f8b48e51e.size] = var_e690706d325e4ea5 scene::get_entity("Actor 2");
      level.var_ff46eb8f8b48e51e = function_46f9072493651dc9(level.var_ff46eb8f8b48e51e);
      function_96db24296f6da7e8(a_zombies, 0);
      var_e690706d325e4ea5 thread scene::play(undefined, "action");
      var_bd05b4ceafd99494 = var_e690706d325e4ea5 scene::function_b3c7b792a7a154fa("action");
      wait var_bd05b4ceafd99494;

      if(var_3b6440d754c366c6) {
        var_3b6440d754c366c6 utility::ent_flag_set("anim_ended");
        var_3b6440d754c366c6 notify(#"anim_ended");
        var_3b6440d754c366c6.var_772c1d46c61305f8 = 1;
        var_3b6440d754c366c6.var_f654ebe2aeab29f7 = 1;
        var_3b6440d754c366c6.noragdoll = 1;
        var_3b6440d754c366c6.disabledeathorient = 1;
        var_3b6440d754c366c6.var_fd5c989cd241b6c4 = 1;
        var_3b6440d754c366c6 val::set("ee_dempsey", "allow_dismember", 0);
        var_3b6440d754c366c6 val::function_fe5fe7cd67808fa1(1);
        var_3b6440d754c366c6 setCanDamage(1);

        if(!isDefined(source_pos)) {
          source_pos = var_3b6440d754c366c6.origin;
        }

        var_3b6440d754c366c6 dodamage(var_3b6440d754c366c6.health, source_pos);
      }

      break;
  }

  while(true) {
    sphere(var_e690706d325e4ea5.origin, 10, (1, 0, 0));
    waitframe();
  }
}

function private function_71f83b13143cc649(var_14deab525290aaf4) {
  foreach(zombie in var_14deab525290aaf4) {
    if(isalive(zombie)) {
      zombie.var_a13bed1ac47e1b2c = 1;
      zombie.ignore_enemy_count = 1;
      zombie.var_eb92c31552620100 = 1;
      zombie val::set("ee_dempsey", "show_healthbar", 0);

      if(getdvarint(@ "hash_d7aaef916a6664a6", 0) == 1) {
        zombie val::set("<dev string:x49>", "<dev string:x54>", 1);
      }

      zombie zombie_utils::function_dfae6a5bd222c586(&function_e1d01fbd58de8041);
    }
  }
}

function private function_96db24296f6da7e8(var_14deab525290aaf4, var_94d1ab5da995e573) {
  foreach(zombie in var_14deab525290aaf4) {
    if(isalive(zombie)) {
      zombie.var_2fc3a5fb762afb6e = var_94d1ab5da995e573;
    }
  }
}

function private function_a6693d49e36abd0c() {
  level endon(#"game_ended");
  self endon(#"death");
  playFX(level._effect["ee_dempsey_confetti"], self gettagorigin("tag_eye") + anglesToForward(self gettagangles("tag_eye")) * 50);
}

function private function_ab905ade457d70c6(var_b22e3cac0af0c307) {
  if(var_b22e3cac0af0c307) {
    utility::function_32b24db3127bff40("dempsey_ee_fog", "on");
    pbgpostfxbundlestart(self, "cer_hallucination_fungal");
    return;
  }

  utility::function_32b24db3127bff40("dempsey_ee_fog", "off");
  pbgpostfxbundleend(self, "cer_hallucination_fungal");
}

function private function_eb7ee44cc16f20f3(var_b8179de1b304a395) {
  var_8b5270de14dff72e = namespace_cd6e66e0a099c35f::function_8cbad2bff5b7cc1(var_b8179de1b304a395, "Default");
  s_loc = utility::getStruct("ee_dempsey_reward", "script_noteworthy");
  var_21c3b67f1a74cd8e = getclosestpointonnavmesh(s_loc.origin);

  if(!isDefined(var_21c3b67f1a74cd8e)) {
    var_21c3b67f1a74cd8e = s_loc.origin;
  }

  spawnoptions = common_item::function_65c7b093a7001815(var_21c3b67f1a74cd8e);

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    var_c46478ea26ca5613 = var_8b5270de14dff72e[i];
    spawneditems = common_item::function_61c2c0251e742ffd(var_c46478ea26ca5613, undefined, spawnoptions);
    spawneditems.var_86918c8abfcc1332 = 1;
  }
}

function private function_60f1468014d292ae(var_9b3fd8d8b30d9e8) {
  level endon(#"stop_dempsey_anguished_thoughts", #"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");
  self endon(#"death_or_disconnect");
  var_e12b4c2a3e90d2f6 = function_969ac5856f00b60d(16);

  while(true) {
    n_index = utility::array_random(var_e12b4c2a3e90d2f6);
    var_8d10d03c81fb35fd = "sfx_zm_ffds_ffde_ambr_ds" + var_9b3fd8d8b30d9e8 + "dat_" + n_index;
    var_3dbacf98e3fa62e6 = "dx_zm_ffds_ffde_ambr_ds" + var_9b3fd8d8b30d9e8 + "dat_" + n_index;
    thread function_5fba8481290677a(var_8d10d03c81fb35fd);
    dialogue::say_dialogue(var_3dbacf98e3fa62e6, [self]);
    var_e12b4c2a3e90d2f6 = arrayremove(var_e12b4c2a3e90d2f6, n_index);

    if(!var_e12b4c2a3e90d2f6.size) {
      var_e12b4c2a3e90d2f6 = function_969ac5856f00b60d(16);
    }

    wait randomintrange(3, 7);
  }
}

function private function_e7758575f2df091d() {
  level endon(#"stop_dempsey_anguished_thoughts", #"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");
  self endon(#"death_or_disconnect");
  n_index = utility::array_random(level.var_dd91b52f035361f1);
  var_8d10d03c81fb35fd = "sfx_zm_ffds_ffde_ambr_dsatr_" + n_index;
  var_3dbacf98e3fa62e6 = "dx_zm_ffds_ffde_ambr_dsatr_" + n_index;
  thread function_5fba8481290677a(var_8d10d03c81fb35fd);
  dialogue::say_dialogue(var_3dbacf98e3fa62e6, [self]);
  level.var_dd91b52f035361f1 = arrayremove(level.var_dd91b52f035361f1, n_index);

  if(!level.var_dd91b52f035361f1.size) {
    level.var_dd91b52f035361f1 = function_969ac5856f00b60d(12);
  }
}

function private function_969ac5856f00b60d(var_326c2749985b05d0) {
  var_e12b4c2a3e90d2f6 = [];

  for(i = 0; i < var_326c2749985b05d0; i++) {
    var_e12b4c2a3e90d2f6[i] = i + 1;
  }

  return var_e12b4c2a3e90d2f6;
}

function private function_bc0a305b4f9be91c() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");
  var_cd334f10192877a1 = utility::getStruct("ee_transition_start_loc", "script_noteworthy");
  var_6ce72aa336b3bf10 = utility::getStruct("ee_transition_end_loc", "script_noteworthy");
  var_e938d15b6e225d02 = utility::getStruct(level.dempsey_ee.var_d28d9482cfeff43a.target, "targetname");
  var_686824aa53847c7d = utility::spawn_model("tag_origin", var_cd334f10192877a1.origin, var_cd334f10192877a1.angles);
  var_15598453bb30f76e = self getcamerathirdperson();

  if(var_15598453bb30f76e) {
    self.var_15598453bb30f76e = 1;
    self setcamerathirdperson(0);
    self setclientomnvar("ui_toggle_third_person", 0);
  }

  val::set("ee_dempsey_transition", "allow_toggle_third_person", 0);
  thread function_9cf333522f114129(0.5, 0.3);
  self predictstreamposuntilcleared(var_e938d15b6e225d02.origin);

  if(!isDefined(self)) {
    return;
  }

  val::set("ee_dempsey_transition", "freezecontrols", 1);
  val::set("ee_dempsey_transition", "ignoreme", 1);
  val::set("ee_dempsey_transition", "weapon", 0);
  self setOrigin(var_cd334f10192877a1.origin);
  self setplayerangles(var_cd334f10192877a1.angles);
  function_ab905ade457d70c6(1);
  self playerlinktodelta(var_686824aa53847c7d, "tag_origin", 1, 0, 0, 0, 0, 1, 1);
  n_time = 15;

  if(getdvarint(@ "hash_14f3536b13814af4", 0) == 1) {
    level childthread zm_quest::function_d5ef98341fd6a057([#"dempsey_teleport"], [self]);
  } else {
    var_686824aa53847c7d childthread function_896856e10720e616(var_6ce72aa336b3bf10, n_time);
    var_686824aa53847c7d childthread function_11d37aa3f7bb6a56();
    level childthread zm_quest::function_d5ef98341fd6a057([#"dempsey_teleport"], [self]);
    wait n_time - 3;
  }

  if(!isDefined(self)) {
    return;
  }

  self setclienttriggeraudiozone("zm_sat_firefly_dmps", 1);
  thread function_9cf333522f114129(0.5, 0.3);
  wait 0.6;

  if(!isDefined(self)) {
    return;
  }

  self unlink();
  var_686824aa53847c7d delete();
  self setOrigin(var_e938d15b6e225d02.origin);
  self setplayerangles(var_e938d15b6e225d02.angles);
  function_ab905ade457d70c6(0);
  val::reset_all("ee_dempsey_transition");

  if(self.var_15598453bb30f76e) {
    self setcamerathirdperson(1);
    self setclientomnvar("ui_toggle_third_person", 1);
  }

  self switchtoweapon(self.w_current);
  self setclientomnvar("ui_zm_is_bear_attack_quest", 1);
  self setclientomnvar("ui_zm_is_bear_attack_quest_show_loadout", 0);
  val::reset_all("dmps_ee_intro");
}

function private function_896856e10720e616(s_des, n_time) {
  level endon(#"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");
  self endon(#"death_or_disconnect");
  self moveTo(s_des.origin, n_time, 0, 0);
}

function private function_11d37aa3f7bb6a56() {
  level endon(#"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");
  self endon(#"death_or_disconnect");

  while(true) {
    self rotateby((0, 0, 360), 5, 0, 0);
    wait 5;
  }
}

function private function_9cf333522f114129(var_3cf0bb57376d8cb8, var_65c35852e7987c29) {
  self endon(#"death_or_disconnect");

  if(!isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 = newclienthudelem(self);
    self.var_893a22cc81088643.x = 0;
    self.var_893a22cc81088643.y = 0;
    self.var_893a22cc81088643 setshader("white", 640, 480);
    self.var_893a22cc81088643.alignx = "left";
    self.var_893a22cc81088643.aligny = "top";
    self.var_893a22cc81088643.sort = 1;
    self.var_893a22cc81088643.horzalign = "fullscreen";
    self.var_893a22cc81088643.vertalign = "fullscreen";
    self.var_893a22cc81088643.alpha = 0;
    self.var_893a22cc81088643.foreground = 1;
    self.var_893a22cc81088643.archived = 0;
  }

  var_24c3037417857a23 = var_3cf0bb57376d8cb8;
  n_target_alpha = 0.9;
  self.var_893a22cc81088643 fadeovertime(var_24c3037417857a23);
  self.var_893a22cc81088643.alpha = n_target_alpha;
  wait var_24c3037417857a23;
  wait var_65c35852e7987c29;
  var_24c3037417857a23 = var_3cf0bb57376d8cb8;
  self.var_893a22cc81088643 fadeovertime(var_24c3037417857a23);
  self.var_893a22cc81088643.alpha = 0;
  wait var_24c3037417857a23;

  if(isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 destroy();
  }
}

function private function_b1a70274e9508a18(params) {
  if(!function_7229621b069b3b88()) {
    return;
  }

  self.var_bf82e408b7a0e3c3 = 1;
}

function private on_player_disconnect(params) {
  if(!function_7229621b069b3b88()) {
    return;
  }

  thread function_2752e506ed65c7e2(self, 4);
}

function private on_player_death(params) {
  if(!function_7229621b069b3b88()) {
    return;
  }

  thread function_2752e506ed65c7e2(self, 3);
}

function private on_round_start(params) {
  if(utility::flag("ee_dempsey_in_cd") && level.dempsey_ee.var_587158e5201d2f03) {
    if(zm_utility::get_round_number() >= level.dempsey_ee.var_587158e5201d2f03) {
      level notify(#"hash_6c80ae5b7350fb87");
    }
  }
}

function private function_999d582d9b98257d(target) {
  var_5fa90f1a51250bbf = utility::getStructArray(target);

  foreach(struct in var_5fa90f1a51250bbf) {
    if(struct.script_noteworthy) {
      return struct;
    }
  }
}

function private function_caf545443688a4c2(seconds) {
  val::set("dempsey_ee_end", "ignoreme", 1);
  wait seconds;
  val::reset_all("dempsey_ee_end");
}

function private function_dd9ac7b8a6a8d8d8() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");
  owner = self;

  if(!isPlayer(owner)) {
    owner = level.players[0];
  }

  if(!isalive(owner)) {
    return;
  }

  while(true) {
    if(!owner isswitchingweapon()) {
      break;
    }

    waitframe();
  }

  owner setclientomnvar("ui_zm_is_bear_attack_quest", 0);
  owner setclientomnvar("ui_zm_is_bear_attack_quest_show_loadout", 0);
  owner.var_a327dbacf3205a5f = 1;
  owner val::reset("dmps_ee", "killstreaks");
  waitframe();
  owner.var_ba48bc54830dd78e = owner killstreaks::getkillstreakinslot(1);
  struct = killstreaks::createstreakitemstruct("zm_dinj");
  struct.var_5426f332543eceac = 1;
  result = owner killstreaks::triggerkillstreak(struct);
  owner thread function_6cbd2d134fabe092();
}

function private function_6cbd2d134fabe092() {
  self notify(#"hash_eb4ab417b1673d");
  self endon(#"hash_eb4ab417b1673d");
  player = self;
  player endon(#"death_or_disconnect", #"mutant_injection_time_out", #"mutantinjection_end", #"mutantinjection_exit");
  level endon(#"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");
  var_87d9a1d1e6e843d7 = 50;

  while(true) {
    player namespace_543b7a436c37c5c8::function_d56f1bba158cb4d6(var_87d9a1d1e6e843d7);
    waitframe();
  }
}

function private function_5fba8481290677a(alias) {
  offset = [(500, 0, 75), (250, 433, 75), (-250, 433, 75), (-500, 0, 75), (-250, -433, 75), (250, -433, 75)];

  for(i = 0; i < offset.size; i++) {
    pos = self.origin + offset[i];
    playsoundatpos(pos, alias);
  }
}

function private function_17a61640a7d3926f() {
  self endon(#"death_or_disconnect");

  if(!utility::ent_flag("dmp_loadout_saved")) {
    return;
  }

  utility::ent_flag_clear("dmp_loadout_saved");
  zm_utility::function_663d59490abc834f();
  laststand::function_39844c1e879cc048(self.var_d91bc3888438ec5d);
}

function private function_c4ee29c73ef1fcd4(v_org, var_a4e3ddb6df908e88) {
  self endon(#"death");
  var_d7c46baae2850093 = distance2dsquared(self.origin, v_org);
  var_c8ccda235b30ec79 = var_d7c46baae2850093 * var_a4e3ddb6df908e88;

  while(true) {
    if(distance2dsquared(self.origin, v_org) <= var_c8ccda235b30ec79) {
      break;
    }

    wait 0.1;
  }
}

function private function_c3a6af58f5d35581() {
  return zm_quest::function_d80df37d3fe931dc() == "dempsey" || getdvarint(@ "hash_415e548698e38b4d", 0) == 1;
}

function private function_7229621b069b3b88() {
  if(!level.var_5000c3c1cd028258) {
    return false;
  }

  return level.var_5000c3c1cd028258 == self;
}

function private function_49119fc6f5340249() {
  self notify(#"hash_f270e30ca87928b6");
  self endon(#"hash_f270e30ca87928b6");
  level endon(#"game_ended");

  if(!level.var_48adb603fa373e5a || !level.var_48adb603fa373e5a isconnected()) {
    return;
  }

  level.var_48adb603fa373e5a endon(#"death_or_disconnect");
  var_bbdfe3566471fc4f = scene::get_entity("Prop 1");

  foreach(player in level.players) {
    if(level.var_48adb603fa373e5a != player) {
      level.var_48adb603fa373e5a hidefromplayer(player);
      var_bbdfe3566471fc4f hidefromplayer(player);
    }
  }
}

function private function_987623e8b5f03a26() {
  self notify(#"hash_8ba6605c54c5b9c0");
  self endon(#"hash_8ba6605c54c5b9c0");
  level endon(#"game_ended");
  scene::cleanup(1);

  if(!level.var_48adb603fa373e5a || !level.var_48adb603fa373e5a isconnected()) {
    return;
  }

  var_92a34e002566b66f = level.var_48adb603fa373e5a;
  level.var_48adb603fa373e5a = undefined;
  var_92a34e002566b66f endon(#"death_or_disconnect");
  player_position = var_92a34e002566b66f getorigin();
  var_6fd2b5670aa472fb = var_92a34e002566b66f getplayerangles();
  player_forward = anglesToForward(var_6fd2b5670aa472fb);
  var_f969f0d8df1cfda5 = anglestoup(var_6fd2b5670aa472fb);

  foreach(player in level.players) {
    if(var_92a34e002566b66f == player) {
      continue;
    }

    var_92a34e002566b66f showtoplayer(player);
    playFX(level._effect["ee_dempsey_outro_teleport"], player_position, player_forward, var_f969f0d8df1cfda5, player);
  }
}

function private function_dc9575c570392624() {
  level utility::flag_wait("<dev string:x85>");
  waitframe();
  player = level.players[0];
  str_name = player.name;
  devgui::function_9082edeb5db93280("<dev string:x9a>");
  devgui::function_cd4e263c1f3018ae("<dev string:xac>", "<dev string:xb5>" + str_name, &function_ef61f308de040d4b);
  devgui::function_cd4e263c1f3018ae("<dev string:xbf>", "<dev string:xe7>" + "<dev string:xf7>", &function_7885afad3c985d03);
  devgui::function_cd4e263c1f3018ae("<dev string:x111>", "<dev string:xe7>" + "<dev string:x139>", &function_7885afad3c985d03);
  devgui::function_cd4e263c1f3018ae("<dev string:x153>", "<dev string:xe7>" + "<dev string:x17b>", &function_7885afad3c985d03);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x195>", "<dev string:x195>", &function_ec55e746e84f6b9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ad>", "<dev string:x1ad>", &function_5d7b4a30b0bb58e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1be>", "<dev string:x1be>", &function_29774a4e3489e07b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1cf>", "<dev string:x1cf>", &function_488026396797a4a4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1e4>", "<dev string:x1e4>", &function_2618b823bd0edf21);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1f9>", "<dev string:x1f9>", &function_dd9ac7b8a6a8d8d8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x20d>", "<dev string:x20d>", &function_d664f45397fa117f);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x220>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x236>", "<dev string:x236>", &function_e72515acb5b6c14b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x24a>", "<dev string:x24a>", &function_a21d0cc6f384a84);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x258>", "<dev string:x258>", &function_701ffe64dfe18a1f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x266>", "<dev string:x266>", &function_872f07e4543a850d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x275>", "<dev string:x275>", &function_8f7277d222a05a5c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x28f>", "<dev string:x298>", &function_e3c0be8356637264);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2a5>", "<dev string:x2ba>", &function_a508bd61d022b62d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2d3>", "<dev string:x2e5>", &function_582279dc74831998);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2fb>", "<dev string:x2fb>", &function_443f35e01a601f4f);
  devgui::function_77df7fe7dd273e10();
}

function private function_ec55e746e84f6b9() {
  if(!level.dempsey_ee.var_d28d9482cfeff43a) {
    return;
  }

  player = level.players[0];
  player function_f975de2b0c12d135();
  player function_4641de835d2d7cb(level.dempsey_ee.var_d28d9482cfeff43a, "<dev string:x312>");
}

function private function_f975de2b0c12d135() {
  player = self;
  player setOrigin((-3305, -5820, 843));
  player setplayerangles((55, 38, 0));
}

function private function_4641de835d2d7cb(target, var_487c7510603edfd9, color, sphere_radius) {
  if(!isDefined(var_487c7510603edfd9)) {
    var_487c7510603edfd9 = "<dev string:x31a>";
  }

  if(!isDefined(color)) {
    color = (1, 0, 0);
  }

  if(!isDefined(sphere_radius)) {
    sphere_radius = 4;
  }

  if(!target) {
    return;
  }

  level endon(#"game_ended");
  target endon(#"death_or_disconnect");
  level endon(#"hash_1855e527140b3173");
  level endon(#"hash_3d67d894f2ef19e7");

  while(true) {
    if(!target || !target.origin || !self) {
      return;
    }

    line(self.origin, target.origin, color);
    sphere(target.origin, sphere_radius, color);
    print3d(target.origin, var_487c7510603edfd9 + "<dev string:x31b>" + length(target.origin - self.origin) + "<dev string:x31e>", color);
    waitframe();
  }
}

function private function_7885afad3c985d03(params) {
  level endon(#"game_ended");
  scene_name = params[0];
  level utility::flag_set("<dev string:x320>");
  zone_manager::function_b59ce32b3b1a7b17("<dev string:x330>", 1);
  level thread function_5da12109f922c4a9(scene_name);
}

function private function_ef61f308de040d4b(params) {
  str_name = params[0];

  foreach(player in level.players) {
    if(player.name == str_name) {
      function_f9a11ebb2a692ae7(player);
      break;
    }
  }
}

function private function_5d7b4a30b0bb58e() {
  var_e690706d325e4ea5 = utility::getStruct("<dev string:x33d>", "<dev string:x362>");
  player = level.players[0];
  level thread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 1, 1);
  wait 1;
  level thread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 0, 1);
  var_e690706d325e4ea5 thread scene::play([player], "<dev string:x374>", "<dev string:x37a>");
}

function private function_29774a4e3489e07b() {
  player = level.players[0];
  function_8aecabb31a4a9b1(player);
}

function private function_488026396797a4a4() {
  if(!level.var_5c7d93526d10598e) {
    level.var_5c7d93526d10598e = function_bce7f564cc6f4af(1, 1, 1);
  }

  var_e690706d325e4ea5 = utility::getStruct("<dev string:x33d>", "<dev string:x362>");
  var_e690706d325e4ea5 thread scene::play([level.var_5c7d93526d10598e], "<dev string:x374>", "<dev string:x37a>");
}

function private function_2618b823bd0edf21() {
  if(!level.var_5c7d93526d10598e) {
    level.var_5c7d93526d10598e = function_bce7f564cc6f4af(1, 1, 1);
  }

  function_8aecabb31a4a9b1(level.var_5c7d93526d10598e);
}

function private function_d664f45397fa117f() {
  player = level.players[0];
  player.var_ead23cb79813e5c8 = 1;
  player thread zm_vo::function_8c1a12974bd11f01(#"hash_5d6e9f86c3812a93");
  function_f9a11ebb2a692ae7(player);
  wait 3;
  player thread function_dd9ac7b8a6a8d8d8();
  wait 3;
  player dialogue::say(#"hash_21fcd4b9f3c11bf5", undefined, undefined, undefined, 0.5);
  player dialogue::say(#"hash_e552bf093db631cb", undefined, undefined, undefined, 0.5);
  player dialogue::say(#"hash_e552be093db63018", undefined, undefined, undefined, 0.5);
  level thread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 1, 3);
  zm_quest::function_d5ef98341fd6a057([#"hash_cd18ff635690b728"], [player]);
  level thread function_2752e506ed65c7e2(player, 1);
}

function private function_c021d724e05ab662() {
  level endon(#"game_ended", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");

  while(true) {
    if(level.var_9422388247d2fdc3) {
      sphere(level.var_9422388247d2fdc3.origin, 10, (1, 1, 0));
    }

    waitframe();
  }
}

function private function_e72515acb5b6c14b() {
  self notify(#"hash_b9ae1b3fc03e4c8");
  self endon(#"hash_b9ae1b3fc03e4c8");
  level thread function_e61496783dc75be5(1);
}

function private function_e61496783dc75be5(var_7f60f4e4eaa3c582) {
  self notify(#"hash_f074aaef64c8704d");
  self endon(#"hash_f074aaef64c8704d");
  level endon(#"game_ended");

  if(!level.var_5c7d93526d10598e) {
    level.var_5c7d93526d10598e = function_bce7f564cc6f4af();
  } else {
    level.var_5c7d93526d10598e val::set("<dev string:x394>", "<dev string:x3a1>", 1);
    level.var_5c7d93526d10598e val::set("<dev string:x394>", "<dev string:x3a8>", 0);
  }

  bot = level.var_5c7d93526d10598e;
  bot endon(#"death_or_disconnect");
  bot thread function_5211fd23236d3eb8();
  bot function_f975de2b0c12d135();
  bot.var_65a8b55c5c68fc4 = "<dev string:x3b7>";
  wait 1;

  if(var_7f60f4e4eaa3c582) {
    level waittill(#"hash_6a5b42b023d99bc3");
  }

  bot.var_65a8b55c5c68fc4 = "<dev string:x3cd>";
  function_3f9de58378affab6(bot);

  while(level.var_5000c3c1cd028258 != bot) {
    waitframe();
  }

  wait 5;

  if(var_7f60f4e4eaa3c582) {
    level waittill(#"hash_6a5b42b023d99bc3");
  }

  var_4960ad8045848612 = utility::getStruct("<dev string:x3dc>", "<dev string:x362>");
  bot function_d5a0ad3a8983089f(10, var_4960ad8045848612.origin, "<dev string:x3f0>");
  bot.var_65a8b55c5c68fc4 = "<dev string:x40e>";

  if(var_7f60f4e4eaa3c582) {
    level waittill(#"hash_6a5b42b023d99bc3");
  }

  wait 2;
  level thread function_2f8d5e00dab787a();
  bot.var_65a8b55c5c68fc4 = "<dev string:x41c>";
  wait 10;

  if(var_7f60f4e4eaa3c582) {
    level waittill(#"hash_6a5b42b023d99bc3");
  }

  var_7525af8065b12a38 = utility::getStruct("<dev string:x42a>", "<dev string:x362>");
  bot function_d5a0ad3a8983089f(10, var_7525af8065b12a38.origin, "<dev string:x43e>");
  level notify(#"hash_d538281d3830bc68");
  bot.var_65a8b55c5c68fc4 = "<dev string:x45c>";

  if(var_7f60f4e4eaa3c582) {
    level waittill(#"hash_6a5b42b023d99bc3");
  }

  wait 2;
  level thread function_2f8d5e00dab787a();
  bot.var_65a8b55c5c68fc4 = "<dev string:x46a>";
  wait 10;

  if(var_7f60f4e4eaa3c582) {
    level waittill(#"hash_6a5b42b023d99bc3");
  }

  var_6863fe805cfbd5f5 = utility::getStruct("<dev string:x478>", "<dev string:x362>");
  bot function_d5a0ad3a8983089f(10, var_6863fe805cfbd5f5.origin, "<dev string:x48c>");
  level notify(#"hash_d538281d3830bc68");
  bot.var_65a8b55c5c68fc4 = "<dev string:x4aa>";

  if(var_7f60f4e4eaa3c582) {
    level waittill(#"hash_6a5b42b023d99bc3");
  }

  wait 2;
  level thread function_2f8d5e00dab787a();
  bot.var_65a8b55c5c68fc4 = "<dev string:x4b8>";
}

function private function_d5a0ad3a8983089f(delay_s, position, stop_flag) {
  self notify(#"hash_b985c9e0179456c3");
  self endon(#"hash_b985c9e0179456c3");
  bot = self;
  bot endon(#"death_or_disconnect");
  level endon(#"game_ended", stop_flag, #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");
  bot.var_65a8b55c5c68fc4 = "<dev string:x4c6>" + stop_flag;
  wait delay_s;
  bot setOrigin(position);

  while(true) {
    if(utility::flag(stop_flag)) {
      return;
    }

    wait 2;
    bot setOrigin(position);
  }
}

function private function_5211fd23236d3eb8() {
  self notify(#"hash_e15a964ee6faaecd");
  self endon(#"hash_e15a964ee6faaecd");
  level endon(#"game_ended");
  bot = self;
  bot endon(#"death_or_disconnect");
  color = (0, 1, 0);

  while(true) {
    if(bot.var_65a8b55c5c68fc4) {
      print3d(bot.origin, bot.var_65a8b55c5c68fc4, color);
    }

    waitframe();
  }
}

function private function_a21d0cc6f384a84() {
  level notify(#"hash_6a5b42b023d99bc3");
}

function private function_2f8d5e00dab787a() {
  self notify(#"hash_97cc2275cdd2d1a8");
  self endon(#"hash_97cc2275cdd2d1a8");
  level endon(#"game_ended", #"hash_d538281d3830bc68", #"ee_dempsey_success", #"ee_dempsey_fail_time_out", #"ee_dempsey_fail_death", #"ee_quit_dempsey");

  while(true) {
    foreach(zombie in level.var_ff46eb8f8b48e51e) {
      if(zombie && isalive(zombie)) {
        zombie kill();
        wait 2;
      }
    }

    wait 1;
  }
}

function private function_701ffe64dfe18a1f() {
  if(!level.var_5c7d93526d10598e) {
    return;
  }

  kick(level.var_5c7d93526d10598e);
  level.var_5c7d93526d10598e = undefined;
}

function private function_872f07e4543a850d() {
  is_god = getDvar(@ "hash_83964ef720fe04d5", 0);
  setDvar(@ "hash_83964ef720fe04d5", !is_god);
  is_god = getDvar(@ "hash_83964ef720fe04d5", 0);
  iprintlnbold("<dev string:x4cc>" + (!is_god ? "<dev string:x4d5>" : "<dev string:x4d9>"));
}

function private function_8f7277d222a05a5c() {
  var_cd334f10192877a1 = utility::getStruct("<dev string:x4dd>", "<dev string:x362>");
  level.players[0] setOrigin(var_cd334f10192877a1.origin);
}

function private function_e3c0be8356637264() {
  self notify(#"hash_3ce312a82031f140");
  self endon(#"hash_3ce312a82031f140");
  level endon(#"game_ended", #"hash_937635ce8d0e71e");
  level childthread function_dd0954f3fca7f0de();
  level childthread function_a2d4a2f71c215b28();

  while(true) {
    childthread function_e61496783dc75be5(0);
    level utility::waittill_any("<dev string:x4f5>", "<dev string:x508>", "<dev string:x521>", "<dev string:x537>");
    wait 2;
    function_a508bd61d022b62d();
    wait 5;
  }
}

function private function_a508bd61d022b62d() {
  utility::flag_clear("<dev string:x547>");
  utility::flag_clear("<dev string:x4f5>");
}

function private function_dd0954f3fca7f0de() {
  self notify(#"hash_29e883b45ed5fc9a");
  self endon(#"hash_29e883b45ed5fc9a");

  while(true) {
    if(randomint(10000) <= 1) {
      if(level.var_5c7d93526d10598e) {
        kick(level.var_5c7d93526d10598e);
      }
    }

    waitframe();
  }
}

function private function_a2d4a2f71c215b28() {
  self notify(#"hash_1df00b167ccbce79");
  self endon(#"hash_1df00b167ccbce79");

  while(true) {
    if(randomint(1000) <= 1) {
      level notify(#"hash_6a5b42b023d99bc3");
      wait 5;
    }

    waitframe();
  }
}

function private function_582279dc74831998() {
  self notify(#"hash_7fe7ba0865e6b6ef");
  self endon(#"hash_7fe7ba0865e6b6ef");
  level endon(#"game_ended");

  if(!level.var_f0bf520b12cc2686) {
    level.var_f0bf520b12cc2686 = function_bce7f564cc6f4af(0, 0);
  }

  bot = level.var_f0bf520b12cc2686;
  wait 1;
  setDvar(@ "scr_devgui_cmd", "<dev string:x558>");
  wait 2;
  var_9f11ed169a979f1f = undefined;

  while(true) {
    waitframe();

    foreach(exfil in level.var_d59cf14644e9665e.var_c7cfc464905e7bcd) {
      if(exfil.states == "<dev string:x573>") {
        var_9f11ed169a979f1f = exfil;
        break;
      }
    }

    if(var_9f11ed169a979f1f) {
      break;
    }
  }

  if(!var_9f11ed169a979f1f) {
    iprintlnbold("<dev string:x57d>");
    return;
  }

  bot function_fc5a0188bf562404();
  var_9f11ed169a979f1f.interact namespace_6538eb3d75c4239b::function_cc7cbc67cac45bf1(bot);

  while(!level.var_d59cf14644e9665e.var_d550813bd98b6d66) {
    waitframe();
  }

  wait 5;
  setDvar(@ "scr_devgui_cmd", "<dev string:x590>");
  wait 8;
  bot function_fc5a0188bf562404();
  var_9f11ed169a979f1f.interact namespace_6538eb3d75c4239b::function_cc7cbc67cac45bf1(bot);
}

function private function_443f35e01a601f4f() {
  player = level.players[0];
  player function_fc5a0188bf562404();
}

function private function_fc5a0188bf562404() {
  self setOrigin((24648, 1332, 375));
  self setplayerangles((11, 356, 0));
}

function private function_bce7f564cc6f4af(var_162f2ed9c2896dab, var_84d9d7245ee49867, var_6f9665bed72876b) {
  if(!isDefined(var_162f2ed9c2896dab)) {
    var_162f2ed9c2896dab = 1;
  }

  level endon(#"game_ended");
  var_e7a717b43846a16 = level.players.size;

  if(var_e7a717b43846a16 >= 4) {
    iprintlnbold("<dev string:x5a8>");
    return;
  }

  bots::spawn_bots(1, "<dev string:x5d3>");

  while(true) {
    waitframe();
    var_532abd2efdc2a46a = undefined;

    foreach(index, p in level.players) {
      if(index == 0) {
        continue;
      }

      if(p.var_385e40ff6703c565) {
        continue;
      }

      p.var_385e40ff6703c565 = 1;
      var_532abd2efdc2a46a = p;
      break;
    }

    if(var_532abd2efdc2a46a) {
      if(var_162f2ed9c2896dab) {
        var_532abd2efdc2a46a val::set("<dev string:x394>", "<dev string:x5da>", 1);
      }

      if(var_84d9d7245ee49867) {
        var_532abd2efdc2a46a val::set("<dev string:x394>", "<dev string:x3a8>", 1);
      }

      if(var_6f9665bed72876b) {
        var_532abd2efdc2a46a val::set("<dev string:x394>", "<dev string:x3a1>", 0);
      }

      return var_532abd2efdc2a46a;
    }
  }
}

# /