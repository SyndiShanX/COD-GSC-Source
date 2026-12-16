/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_exfil.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\vote_system_shared.gsc;
#using scripts\mp\zm\systems\zm_laststand.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_44cd18225e55c2ac;
#using script_499d04fa6ff12c91;
#using script_4bf223434bdc0646;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\common\activity_nexus\activity_progress_tracking.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\scene;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_code;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_tracking;
#using scripts\mp\common\powerups\nuke;
#using scripts\mp\hud_message;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\playerlogic;

#namespace zm_exfil;

function function_e53ab160f63ffdff(var_ae6ec3d5ec830a1) {
  setdvarifuninitialized(@ "hash_ccef2121830537e5", 1);
  level.var_cdacce741094543b = &"shared_hintstrings/exfil_start_use_zm";

  if(!isDefined(level.var_a347479bbc614700)) {
    level.var_a347479bbc614700 = "EXFIL_ZM";
  }

  level.var_5d57c0ef0a0a2e4f = "exfil_activity_zm_definition";
  level.var_df4e6fb4f853185b = &function_c7b3865ed73e8c10;
  level.var_cfe1d326c601b127 = 150;
  level.var_fc592a2a0271da96 = 250;

  if(getdvarint(@ "hash_ccef2121830537e5", 0)) {
    utility::registersharedfunc(#"exfil", #"hash_f31fd3cb1a652981", &function_f90cc615caca8f3a);
    utility::registersharedfunc(#"exfil", #"hash_879c50917e34912", &function_5eb9262e817a92ed);
    utility::registersharedfunc(#"exfil", #"hash_727362151127a027", &function_d1ef9820ea3bd7bc);
    utility::registersharedfunc(#"exfil", #"hash_c5693f391aa3429c", &function_884e764920227583);
  }

  exfil::function_c9d4f32197ee2e57();
  level.zm_exfil_throttle = throttle::throttle_initialize("zm_exfil_throttle", 1, level.framedurationseconds);
  var_7b6bd2b9ec2e6495 = exfil::function_3e68f7962cd82ad3();
  level.var_d52bb6769ac8f826 = var_7b6bd2b9ec2e6495.var_c0eca7db618f362e ?? 90;
  level.var_3ab1eb83383f8760 = 10;
  level.var_d3b3ca406bfc1284 = &function_df67c49bcf9fe9f1;
  level.var_2fa29f760fb6ace5 = &function_bae816434d254884;
  level.var_86a37deb48edc350 = &function_32783d07e46966a1;
  level.var_9f0a7ee32653dd0a = &function_d09e3552ba50b071;
  level.var_332b3043c5d5ba49 = &function_3f55c48ec6821148;
  level.var_890cd8c298d2e74f = &function_fd4199cc323b861c;
  level.var_c81b9848be2307f4 = &function_8014e7c4d13ca9ab;
  level.var_c345d20c7156a1d4 = &function_62d21bd08104aa3d;
  level.var_a0d7720b6da9b277 = &function_a3306dd33f3aa8c2;
  level.var_7862f3f9948a7589 = &function_e15c4993674b1288;
  level.var_eb6c6cf97fb75559 = 1;
  level.var_c4d360df2f5424a6 = 1;
  callback::add("on_round_start", &on_round_start);
  callback::add("on_round_end", &on_round_end);
  callback::add("on_exfil_complete_timeout", &on_exfil_complete_timeout);
  callback::add("on_exfil_complete_kill_count", &on_exfil_complete_kill_count);
  callback::add(#"hash_8a9c77a2d77b7469", &function_130830da49814d1e);
  callback::add("on_exfil_vehicle_spawned", &on_exfil_vehicle_spawned);
  callback::add(#"player_spawned", &function_aeabb33c7aba04e7);
  callback::add("zm_chopper_gunner_start", &function_39158b6c85b1c0f);
  callback::add("zm_chopper_gunner_end", &function_103f0e52b3ecb776);
  callback::add("on_brainrot_end", &function_6012d439021d7047);
  callback::add("on_zombie_viper_eject", &function_fd0163c8bbedff53);
  zm_quest::function_3c363613c60958f5("exfil_start");
  level utility::flag_set("rbz_allow_exfil");
  level.var_ee4ca19d4f6062f2 = namespace_e12fcbb77696544e::function_d0b5beb373cec66();
  level thread function_f2f311b86d00aeff();

  level thread function_b197376287746f8b();

  if(var_ae6ec3d5ec830a1) {
    level utility::flag_clear("rbz_allow_exfil");
    level.var_ae6ec3d5ec830a1 = 1;
    level thread function_308d6096485c73dd();
  }
}

function function_fd0163c8bbedff53(params) {
  if(params.var_d3b87382618c1f10 == "exfil_spawned") {
    foreach(player in level.players) {
      exfil::function_7ab1f22f29a03979(undefined, params.var_2b369b25435c6dbe, player, 1);
    }
  }
}

function private function_308d6096485c73dd() {
  self notify(#"hash_8bf1611d45becee0");
  self endon(#"hash_8bf1611d45becee0");
  level endon(#"game_ended");
  var_4a574b62db0dd61e = 21600;
  utility::flag_wait("begin_round_logic");
  var_989a85c171fa19b7 = gettime();

  while(true) {
    var_4aecf4a42bd3345b = gettime() - var_989a85c171fa19b7;
    var_e178ed096c704725 = getdvarint(@ "hash_1b68e1153add8a89", var_4a574b62db0dd61e) * 1000;

    if(var_4aecf4a42bd3345b >= var_e178ed096c704725) {
      msg = level utility::waittill_any_return("bgb_time_out_on_round_end", "on_round_end");

      if(msg == "bgb_time_out_on_round_end") {
        level utility::waittill_any_timeout(15, "on_round_end");
        continue;
      }

      foreach(player in level.players) {
        player.var_62c769ea7a03f7b8 = 1;
      }

      foreach(s_exfil in level.var_e584ab91aed38e8c) {
        if(!(isDefined(s_exfil.var_4e22658e2bd48b82) && isDefined(s_exfil.var_4e22658e2bd48b82.interact))) {
          continue;
        }

        level.var_d1c505330bef7d45 = undefined;
        a_alive_players = utility::get_alive_players();
        utility::flag_clear("zm_vote_active");
        game["telemetry"].var_ade14de06a57e010 = 1;
        s_exfil.var_4e22658e2bd48b82.interact exfil::function_272013836b153a27(a_alive_players[0]);
        return;
      }
    }

    wait 1;
  }
}

function function_39158b6c85b1c0f(params) {
  var_f60267684046f0fd = params.activator;

  foreach(s_exfil in level.var_e584ab91aed38e8c) {
    if(isDefined(s_exfil.var_4e22658e2bd48b82.var_c6883f07ae9a466)) {
      objective_removeclientfrommask(s_exfil.var_4e22658e2bd48b82.var_c6883f07ae9a466, var_f60267684046f0fd);
    }
  }

  if(!utility::flag("exfil_start")) {
    return;
  }

  if(isDefined(level.var_c7e360f994ad771b.var_42ada65a735fd2f3.var_d7e282248e190b32.var_c6883f07ae9a466)) {
    objective_removeclientfrommask(level.var_c7e360f994ad771b.var_42ada65a735fd2f3.var_d7e282248e190b32.var_c6883f07ae9a466, var_f60267684046f0fd);
  }
}

function function_103f0e52b3ecb776(params) {
  var_f60267684046f0fd = params.activator;

  foreach(s_exfil in level.var_e584ab91aed38e8c) {
    if(isDefined(s_exfil.var_4e22658e2bd48b82.var_c6883f07ae9a466) && isDefined(var_f60267684046f0fd)) {
      objective_addclienttomask(s_exfil.var_4e22658e2bd48b82.var_c6883f07ae9a466, var_f60267684046f0fd);
    }
  }

  if(!utility::flag("exfil_start")) {
    return;
  }

  if(isDefined(level.var_c7e360f994ad771b.var_42ada65a735fd2f3.var_d7e282248e190b32.var_c6883f07ae9a466) && isDefined(var_f60267684046f0fd)) {
    objective_addclienttomask(level.var_c7e360f994ad771b.var_42ada65a735fd2f3.var_d7e282248e190b32.var_c6883f07ae9a466, var_f60267684046f0fd);
  }
}

function function_aeabb33c7aba04e7(params) {
  if(utility::flag("exfil_start")) {
    thread exfil::function_e20be95da96bff4f(level.var_c7e360f994ad771b);
  }
}

function function_c7b3865ed73e8c10(interact, player) {
  if(utility::flag("zm_vote_active")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  return {
    #icon: "ui_icon_zm_ping_radio", #buttoncallout: &"shared_hintstrings/zm_exfil_button", #description: &"shared_hintstrings/zm_exfil_des", #title: &"shared_hintstrings/zm_exfil_title", #string: level.var_cdacce741094543b ?? &"shared_hintstrings/exfil_start_use_generic", #type: "HINT_BUTTON"};
}

function function_6012d439021d7047(params) {
  if(!self.s_exfil) {
    return;
  }

  if(self.var_2e1ddf0c7b8e7c95) {
    if(!isDefined(s_exfil)) {
      s_exfil = self.s_exfil;
    }

    if(!isDefined(s_exfil.var_79507aedd281f84d)) {
      return;
    }

    if(!arraycontains(s_exfil.var_79507aedd281f84d, self)) {
      s_exfil.var_79507aedd281f84d[s_exfil.var_79507aedd281f84d.size] = self;
    }

    s_exfil.var_79507aedd281f84d = utility::array_removedead_or_dying(s_exfil.var_79507aedd281f84d);

    if(s_exfil.var_7e65fa96ffdb7243) {
      return;
    }

    s_exfil.var_ce318cb2d931ad92--;
  }
}

function function_a3306dd33f3aa8c2(params) {
  player_attacker = self.var_bd22ba6c600a23a3;

  if(!isDefined(player_attacker)) {
    return;
  }

  var_2854080ef988f697 = isPlayer(player_attacker) && player_attacker.var_3560f6b1ef954e6f && player_attacker.s_exfil == self.s_exfil;
  var_95ac3c08b4b8af25 = !var_2854080ef988f697 && player_attacker exfil::function_220801213cd3f346(self.s_exfil);
  self.s_exfil.var_79507aedd281f84d = arrayremove(self.s_exfil.var_79507aedd281f84d, self);

  if(var_2854080ef988f697 || var_95ac3c08b4b8af25) {
    println("<dev string:x24>");
    exfil::function_359d50476a775d10(self.s_exfil);

    if(self.aicategory == "special" || self.aicategory == "elite") {
      self.var_2e1ddf0c7b8e7c95 = 1;
    }
  }
}

function function_62d21bd08104aa3d(params) {
  if(!isDefined(self.var_bd22ba6c600a23a3)) {
    attacker = params.eattacker;
    player_attacker = isPlayer(attacker) ? attacker : undefined;
    var_7aad6d75262d979 = 0;

    if(!isDefined(attacker)) {
      return;
    }

    if(self.var_48960fedb514aedd) {
      return;
    }

    if(self.var_71ad3441c363e3a9) {
      return;
    }

    if(isDefined(attacker.var_bd22ba6c600a23a3)) {
      var_7aad6d75262d979 = 1;
      player_attacker = attacker.var_bd22ba6c600a23a3;
    }

    if(attacker vehicle::is_vehicle() && !var_7aad6d75262d979) {
      player_attacker = params.eattacker.owner;
    }

    var_2854080ef988f697 = isPlayer(player_attacker) && player_attacker.var_3560f6b1ef954e6f && player_attacker.s_exfil == self.s_exfil;
    var_95ac3c08b4b8af25 = !var_2854080ef988f697 && attacker exfil::function_220801213cd3f346(self.s_exfil);

    if(var_2854080ef988f697 || self.nuked || var_95ac3c08b4b8af25) {
      println("<dev string:x24>");
      exfil::function_359d50476a775d10(self.s_exfil);

      if(getdvarint(@ "hash_ccef2121830537e5", 0)) {
        foreach(player in level.players) {
          if(player.var_3560f6b1ef954e6f) {
            player zm_quest::function_9f49b2a045ece8ae(exfil::function_664072bb6ca45820(self.s_exfil), 0, #"exfil", #"kill_hostiles");
            continue;
          }

          player zm_quest::function_9f49b2a045ece8ae(exfil::function_664072bb6ca45820(self.s_exfil), 0, #"exfil", #"reach_site");
        }
      }
    }
  }
}

function function_53a9db2208a1e678(msg) {
  if(msg == "exfil_vote_accept") {
    self playlocalsound(#"uin_cer_zm_squadvote_accept");
    return;
  }

  if(msg == "exfil_vote_decline") {
    self playlocalsound(#"uin_cer_zm_squadvote_decline");
  }
}

function function_e15c4993674b1288(s_exfil) {
  zones = [];

  if(isDefined(level.var_41b52e54c6e6ac2c)) {
    zones = [[level.var_41b52e54c6e6ac2c]](s_exfil);
  }

  var_6b119af937180fb7 = zone_manager::get_current_zone();

  if(isDefined(var_6b119af937180fb7)) {
    var_6b119af937180fb7 = var_6b119af937180fb7.zone_name;

    if(arraycontains(zones, var_6b119af937180fb7)) {
      return true;
    }
  }

  return false;
}

function on_exfil_vehicle_spawned(params) {
  if(isDefined(level.var_c7e360f994ad771b)) {
    level.var_c7e360f994ad771b.var_4cd5258d174c1e23 = self;
  }

  thread function_d8311f5592bc69cd();
}

function function_d8311f5592bc69cd() {
  var_31682af0231fbb0d = ["t10_ai_infil_blima_pilot_idle", "t10_ai_infil_blima_copilot_idle"];
  var_ab5487b73a5defbc = ["TAG_SEAT_0", "TAG_SEAT_1"];

  if(issubstr(level.mapname, "garnet")) {
    var_24be2d849dc4e375 = "c_t10_zmb_npc_exfil_pilot_fb";
  } else {
    var_24be2d849dc4e375 = "body_c_t10_zmb_npc_raptor1";
    var_388d590de2f7df63 = "head_c_t10_zmb_npc_raptor1";
  }

  self.pilots = [];

  for(i = 0; i < 1; i++) {
    var_90d8386c4be2a54c = exfil::function_1ed3863eb7edf534(i, var_ab5487b73a5defbc[i], var_31682af0231fbb0d[i], var_24be2d849dc4e375, var_388d590de2f7df63);

    if(isDefined(var_90d8386c4be2a54c)) {
      self.pilots[self.pilots.size] = var_90d8386c4be2a54c;
    }
  }
}

function function_8014e7c4d13ca9ab(s_exfil) {
  if(!isDefined(s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32)) {
    s_exfil.var_42ada65a735fd2f3.var_d7e282248e190b32 = spawnscriptable("cp_mp_exfil_site_entityless_zm", s_exfil.var_42ada65a735fd2f3.origin);
  }
}

function function_c4067ee622c74198(params) {
  if(!params.var_3dc3592654238f63) {
    return;
  }

  function_f26901c860968ae9(1);
}

function function_c3079faf88ad90cc(params) {
  function_f26901c860968ae9(0);
}

function function_f26901c860968ae9(var_94d1ab5da995e573) {
  if(var_94d1ab5da995e573) {
    level utility::flag_clear("rbz_allow_exfil");
    return;
  }

  level utility::flag_set("rbz_allow_exfil");
}

function function_f2f311b86d00aeff() {
  level endon(#"game_ended");
  level utility::flag_wait("begin_round_logic");
  var_78599363b34eb4b8 = level.var_fc409d14e3e469b8 ?? "zm_t10_exfil_dialogue_overlord";
  level thread overlord::function_b606cb1cebb2a4f5(var_78599363b34eb4b8);
}

function function_32783d07e46966a1() {
  self setusableenabled(0);
}

function private on_round_start(params) {
  if(utility::callsharedfunc(#"zombie", #"hash_8b52dcc4e869e5e5")) {
    on_round_end(params, 1);
  }
}

function on_round_end(params, var_e388a39e979aa425) {
  if(!isarray(level.var_e584ab91aed38e8c) || level.var_e584ab91aed38e8c.size == 0 || isDefined(level.var_c7e360f994ad771b)) {
    return;
  }

  if(level.var_ae6ec3d5ec830a1) {
    return;
  }

  var_ce3ed9b3b5f106bc = zm_utility::get_round_number();

  if(var_e388a39e979aa425) {
    var_ce3ed9b3b5f106bc--;
  }

  foreach(s_exfil in level.var_e584ab91aed38e8c) {
    if(!(isDefined(s_exfil.var_4e22658e2bd48b82) && isDefined(s_exfil.var_4e22658e2bd48b82.interact))) {
      continue;
    }

    if(var_ce3ed9b3b5f106bc >= 10 && var_ce3ed9b3b5f106bc % 5 == 0) {
      level thread function_3b2df1e6755a8537(var_ce3ed9b3b5f106bc);
      s_exfil.var_4e22658e2bd48b82 thread function_21a86762c018a414(s_exfil, 120);
    }
  }
}

function function_3b2df1e6755a8537(var_ce3ed9b3b5f106bc) {
  level endon(#"game_ended");

  if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[var_ce3ed9b3b5f106bc + 1])) {
    var_a46f56b01cf3788d = level.var_a009ab14ee0d3223.specialroundspawns[var_ce3ed9b3b5f106bc + 1];
    level.var_a009ab14ee0d3223.specialroundspawns[var_ce3ed9b3b5f106bc + 1] = undefined;
    zm_round_spawning::function_9ed45d9ed2f7c248(var_ce3ed9b3b5f106bc + 2, var_a46f56b01cf3788d);
  }
}

function function_21a86762c018a414(s_exfil, var_f9073b9a68fe2fe) {
  s_exfil notify(#"hash_38aa0d5d2049ee62");
  s_exfil endon(#"hash_38aa0d5d2049ee62");
  level utility::flag_wait("rbz_allow_exfil");
  s_exfil.var_4e22658e2bd48b82 function_ca4b478da8448624(s_exfil, 1);
  level thread function_b9442c6dc3111664();
  level val::set("trial_exfil", "trial_logic_activate", 0);
  wait var_f9073b9a68fe2fe;
  level val::reset("trial_exfil", "trial_logic_activate");
  level thread function_d45d392f11da2027();

  if(!s_exfil.var_b699cd3a775ac6e1) {
    s_exfil.var_4e22658e2bd48b82 function_ca4b478da8448624(s_exfil, 0);
  }
}

function private function_b9442c6dc3111664() {
  if(!utility::flag("rbz_allow_exfil")) {
    return;
  }

  overlord::function_29d8b7aaf2aa133a();
  utility::flag_waitopen("player_banter_playing");
  level thread function_80f850545bc9c408(#"hash_e39f887afe7d8aba");
}

function private function_d45d392f11da2027() {
  if(!utility::flag("rbz_allow_exfil")) {
    return;
  }

  overlord::function_29d8b7aaf2aa133a();
  utility::flag_waitopen("player_banter_playing");
  level thread function_80f850545bc9c408(#"hash_7bf441545d4c34f3");
}

function function_ca4b478da8448624(s_exfil, b_show, var_1bc308edf1a51162 = 1) {
  self.interact setusableenabled(b_show);

  if(!isDefined(self.var_c6883f07ae9a466)) {
    var_c6883f07ae9a466 = objidpoolmanager::requestobjectiveid(1);
    self.var_c6883f07ae9a466 = var_c6883f07ae9a466;
    objidpoolmanager::objective_add_objective(self.var_c6883f07ae9a466, "invisible", self.origin, "ui_icon_zm_ping_radio", "icon_regular");
    objidpoolmanager::update_objective_setbackground(self.var_c6883f07ae9a466, 1);
    objidpoolmanager::update_objective_onentity(self.var_c6883f07ae9a466, self);
    objective_setlabel(self.var_c6883f07ae9a466, &"shared_hintstrings/exfil");
    objective_setplayintro(self.var_c6883f07ae9a466, 0);

    foreach(player in level.players) {
      objective_addclienttomask(self.var_c6883f07ae9a466, player);
      objective_showtoplayersinmask(self.var_c6883f07ae9a466);
    }
  }

  if(!isDefined(self.var_954ab25ca7274839)) {
    self.var_954ab25ca7274839 = spawnscriptable("t10_zm_exfil_minimap", self.origin, self.angles);
  }

  if(b_show) {
    s_exfil utility::ent_flag_set("exfil_radio_active");
    self.var_954ab25ca7274839 setscriptablepartstate("content_interact", "visible");

    if(var_1bc308edf1a51162) {
      wait 0.5;
      utility::array_thread(level.players, &hud_message::showsplash, "cp_mp_exfil_ready");
    }
  } else {
    s_exfil utility::ent_flag_clear("exfil_radio_active");
    self.var_954ab25ca7274839 setscriptablepartstate("content_interact", "hidden");
    objidpoolmanager::returnobjectiveid(self.var_c6883f07ae9a466);
    self.var_c6883f07ae9a466 = undefined;
  }

  setomnvar("ui_is_exfil_available", b_show);
}

function function_fd4199cc323b861c(s_exfil) {
  var_9b29e4cdc52af3a = 20;
  n_round = zm_utility::get_round_number();
  var_688a1dc8b637411a = [];

  foreach(var_42ada65a735fd2f3 in s_exfil.var_9af374cfc2dd171c) {
    if(n_round < var_9b29e4cdc52af3a && (!isDefined(var_42ada65a735fd2f3.script_noteworthy) || var_42ada65a735fd2f3.script_noteworthy == "exfil_primary")) {
      var_688a1dc8b637411a = arraycombineunique(var_688a1dc8b637411a, [var_42ada65a735fd2f3]);
      continue;
    }

    if(n_round >= var_9b29e4cdc52af3a && isDefined(var_42ada65a735fd2f3.script_noteworthy) && var_42ada65a735fd2f3.script_noteworthy == "exfil_secondary") {
      var_688a1dc8b637411a = arraycombineunique(var_688a1dc8b637411a, [var_42ada65a735fd2f3]);
    }
  }

  var_42ada65a735fd2f3 = utility::array_random(var_688a1dc8b637411a);

  if(!isDefined(var_42ada65a735fd2f3)) {
    var_42ada65a735fd2f3 = utility::array_random(s_exfil.var_9af374cfc2dd171c);
  }

  var_255fa9c415d2f7c2 = getentitylessscriptablearray(var_42ada65a735fd2f3.target, #targetname);

  foreach(Border in var_255fa9c415d2f7c2) {
    Border setscriptablepartstate("chevron_0", "contested");
  }

  s_exfil.var_dd154fe527c5609 = function_924ee6ffeab6f487(var_42ada65a735fd2f3, "scene_exfil_success");
  s_exfil.var_8cb3ff5a98b1bc8 = function_924ee6ffeab6f487(var_42ada65a735fd2f3, "scene_exfil_fail");

  if(s_exfil.var_dd154fe527c5609.size) {
    s_exfil.var_9ee6eba1bf8d756b = 1;
  }

  return var_42ada65a735fd2f3;
}

function function_bae816434d254884(s_exfil, var_5a5626a7d4b2feb) {
  s_exfil endon(#"exfil_complete_kill_count");
  s_exfil endon(#"exfil_complete_timeout");
  var_c8a48176196124e5 = var_5a5626a7d4b2feb.team ?? getDvar(@ "scr_force_team", "allies");
  var_ac07512145efb190 = getteamplayersalive(var_c8a48176196124e5);

  if(!isDefined(var_ac07512145efb190) || var_ac07512145efb190 <= 0 || var_ac07512145efb190 > 4) {
    var_ac07512145efb190 = level.players.size;
  }

  s_exfil.var_c6b94905410de128 = 0;
  s_exfil.var_601991eb599f7049 = 1;
  function_5a89ca0aa6a34c2b(s_exfil);
  var_41c3f8ee31b3f396 = function_df5fde5401cbf767(s_exfil);
  exfil::function_73335ef7f523fb05(function_49bd8db2b945a462(var_41c3f8ee31b3f396, var_ac07512145efb190));
  var_47d3b1e37aa70fc = 60;
  var_e8874d05e088458f = int(min(var_47d3b1e37aa70fc / (level.players.size + 1), var_47d3b1e37aa70fc / 3));

  if(!getdvarint(@ "hash_ccef2121830537e5", 0)) {
    s_exfil.var_ef4bbec27b8c2609 namespace_45ef22ffd1bf8e55::function_c3f4671492898d76("exfil_kills_remaining", exfil::function_7759b15fe5ee89e9(s_exfil), 0);
  }

  callback::add("on_exfil_ai_spawned", &on_exfil_ai_spawned);
  var_6ac06bc3285f7d0b = level.var_c7e360f994ad771b.var_42ada65a735fd2f3.origin;
  var_d9ae8d38fd3d24d2 = zm_utility::function_bd2c15d9f0354e97();
  zm_round_spawning::function_b1aacaee86092345(1, "exfil_pause_spawning");
  utility::flag_set("exfil_active");
  setomnvar("ui_is_exfil_active", 1);
  level thread zm_utility::function_d65026d5f7ec85db();
  wait 5;
  level utility::flag_clear("drop_powerups");
  level thread exfil::function_91dd8cb89f4e9f18(s_exfil, undefined, 0, 0);
  agent_spawner::function_da6c989ec2c8c5fa("exfil");
  level.var_e89fe60e34cb36f1 = 1;
  level val::set("exfil_cleanup", "cleanup_dist_override", 500);
  round_number = zm_utility::get_round_number();
  delay = zm_round_spawning::function_5f35aa2e209190da(round_number);

  while(true) {
    var_840c6b3dcfb0830c = 0;
    var_f9b542d11423289b = exfil::function_376be1634c46bac2(s_exfil);
    var_41d55ee3bcfcead5 = 20;

    if(var_f9b542d11423289b.size < var_41d55ee3bcfcead5 && function_f144f2b9d126c5f8(s_exfil)) {
      var_840c6b3dcfb0830c = 1;
    }

    var_f4cdfc6c93b3b473 = function_5fa09ff7fadf3ff0(s_exfil, s_exfil.var_79507aedd281f84d);

    if(!var_f4cdfc6c93b3b473 && var_840c6b3dcfb0830c) {
      var_f4cdfc6c93b3b473 = zm_utility::function_71d7c0e7375ef487(1, ["normal"], var_f9b542d11423289b);
    }

    if(var_f4cdfc6c93b3b473) {
      var_ada8de57155fdffd = function_45de00ea10e781d0(s_exfil, s_exfil.var_79507aedd281f84d);

      if(isDefined(var_ada8de57155fdffd)) {
        zombie = agent_spawner::function_a55a10f85b2c3acf(var_ada8de57155fdffd, "exfil", {
          #var_774c0b07496cfb12: var_840c6b3dcfb0830c
        });

        if(isDefined(zombie)) {
          if(zombie.aicategory == "elite") {
            s_exfil.var_c6b94905410de128++;
          }

          if(zombie.subclass != "zombie_viper") {
            exfil::function_7ab1f22f29a03979(s_exfil, zombie, self, var_840c6b3dcfb0830c);
          } else {
            zombie.var_71ad3441c363e3a9 = 1;
            zombie.var_d3b87382618c1f10 = "exfil_spawned";
          }

          zombie callback::callback("on_exfil_ai_spawned");
        }
      }

      var_1ff39db33bbedf84 = spawnStruct();
      throttle::throttle_wait_in_queue(level.zm_exfil_throttle, var_1ff39db33bbedf84);
    }

    wait delay;
  }
}

function private function_130830da49814d1e(params) {
  if(!isalive(params.player)) {
    return;
  }

  var_d0a9f6f34cfc87d1 = 4000;

  if(params.var_3560f6b1ef954e6f) {
    params.player ai::function_30edc8bae00fca30(#"zm_exfil", var_d0a9f6f34cfc87d1);
    return;
  }

  params.player ai::function_30edc8bae00fca30(#"zm_exfil", undefined);
}

function private function_f144f2b9d126c5f8(s_exfil) {
  if(!isDefined(s_exfil.var_957e9d25e3f9e03)) {
    return false;
  }

  if(s_exfil utility::ent_flag("player_reached_exfil")) {
    return true;
  }

  return false;
}

function private function_5fa09ff7fadf3ff0(s_exfil, var_79507aedd281f84d) {
  var_3b3bf8228907eb37 = var_79507aedd281f84d.size;

  if(var_3b3bf8228907eb37 >= 60) {
    return false;
  }

  var_6b65a417bf68bb31 = exfil::function_664072bb6ca45820(s_exfil);

  if(var_3b3bf8228907eb37 >= var_6b65a417bf68bb31 + 0) {
    return false;
  }

  return true;
}

function private function_45de00ea10e781d0(s_exfil, var_79507aedd281f84d) {
  var_761537921ac10985 = function_df5fde5401cbf767(s_exfil);
  var_e0cbe19de521e663 = 0;

  if(!isDefined(s_exfil.var_42d2e5b0b78ea859)) {
    s_exfil.var_42d2e5b0b78ea859 = 50;
  }

  if(zm_round_logic::function_c00961f92fc28240() >= 16) {
    foreach(ai in var_79507aedd281f84d) {
      if(isalive(ai) && isDefined(ai.aicategory) && ai.aicategory == "elite") {
        var_e0cbe19de521e663++;
      }
    }

    if(var_e0cbe19de521e663 < 1 && s_exfil.var_c6b94905410de128 < s_exfil.var_601991eb599f7049 && function_f144f2b9d126c5f8(s_exfil)) {
      if(utility::percent_chance(s_exfil.var_42d2e5b0b78ea859)) {
        var_f9429974aeea6b33 = namespace_c7157c2cd884c5d5::function_e05919b47b9a0cda("elite");
        var_cc67c75835a98ae8 = utility::array_random(var_f9429974aeea6b33);

        if(isDefined(var_cc67c75835a98ae8)) {
          s_exfil.var_42d2e5b0b78ea859 = 50;
          return var_cc67c75835a98ae8;
        }
      } else {
        s_exfil.var_42d2e5b0b78ea859 += 5;
      }
    }
  }

  var_6663d37cb38de21e = namespace_c7157c2cd884c5d5::function_d34f63bc9c24e432(var_761537921ac10985);
  aitype = function_b3988325430ce242(var_6663d37cb38de21e);

  if(!isDefined(aitype)) {
    aitype = var_6663d37cb38de21e;
  }

  assert(isDefined(aitype), "<dev string:x34>" + var_6663d37cb38de21e);
  return aitype;
}

function function_5a89ca0aa6a34c2b(s_exfil) {
  if(!isDefined(s_exfil.var_dc0b81cbaaf0150a)) {
    s_exfil.var_dc0b81cbaaf0150a = "green";
  }

  n_round = zm_utility::get_round_number();

  if(n_round >= 31) {
    s_exfil.var_dc0b81cbaaf0150a = "red";
    return;
  }

  if(n_round >= 21) {
    s_exfil.var_dc0b81cbaaf0150a = "orange";
    return;
  }

  if(n_round >= 16) {
    s_exfil.var_dc0b81cbaaf0150a = "yellow";
    return;
  }

  s_exfil.var_dc0b81cbaaf0150a = "green";
}

function function_df5fde5401cbf767(s_exfil) {
  var_7b6bd2b9ec2e6495 = exfil::function_3e68f7962cd82ad3();

  if(isDefined(level.var_3d3494d5ae0b3e32)) {
    return [[level.var_3d3494d5ae0b3e32]]();
  }

  switch (s_exfil.var_dc0b81cbaaf0150a) {
    case #"hash_883ff07272b4f9c":
      return var_7b6bd2b9ec2e6495.var_388a7349102a4a12;
    case #"hash_2ac407c1cd5943a9":
      return var_7b6bd2b9ec2e6495.var_ef39e81d4e5da867;
    case #"hash_35bb3bd014c77f4b":
      return var_7b6bd2b9ec2e6495.var_db562296b5d1b879;
    case #"hash_97430f6c58e61cbc":
      return var_7b6bd2b9ec2e6495.var_1d1e956ec8c79112;
  }
}

function on_exfil_ai_spawned(params) {
  if(issubstr(self.subclass, "zombie_base")) {
    zombie_utils::function_a8ce00e0448cb6f0("sprint", "exfil", 24);
  }
}

function function_d09e3552ba50b071(player) {
  level thread function_3d2d5c948faed88();
  player notify(#"hash_cc7c23af0fb7caa2");

  foreach(other_player in level.players) {
    if(player == other_player) {
      continue;
    }

    other_player notify(#"hash_cc7c23af0fb7caa2");
    other_player exfil::function_aafd590d53fc6ba4(self.s_exfil);
  }

  self makeunusable();
  self.s_exfil notify(#"hash_d6879b0126d1e3b3");
  level.var_41e82ca9c2b4c55a = 1;
  function_c252ace0456096a7();
  callback::callback("zm_exfil_success");
  function_9ff5bd8f8a5ac994(self.s_exfil);
  level.var_1a7d5de49b6970b1 = 1;
  function_8f261015e4f861ae(1);
  level thread namespace_2c0a06b7d96890b6::endgame(getDvar(@ "scr_force_team", "allies"), game["end_reason"]["objective_completed"]);
  iprintlnbold("Entered Exfil Vehicle!");
}

function private function_3d2d5c948faed88() {
  function_80f850545bc9c408(#"hash_3fcc2458faa42692");
  function_80f850545bc9c408(#"hash_f1ec685f0b8b7f5e");
}

function function_941a824360e352a6() {
  level thread function_3d2d5c948faed88();

  foreach(player in level.players) {
    player notify(#"hash_cc7c23af0fb7caa2");
    player exfil::function_aafd590d53fc6ba4(self.s_exfil);
  }

  self makeunusable();
  self.s_exfil notify(#"hash_d6879b0126d1e3b3");
  function_49e1ca7d532b0fdd();
  function_c252ace0456096a7();
  level.var_41e82ca9c2b4c55a = 1;
  function_9ff5bd8f8a5ac994(self.s_exfil);
  callback::callback("zm_exfil_success");
  level.var_1a7d5de49b6970b1 = 1;
  function_8f261015e4f861ae(1);
  level thread namespace_2c0a06b7d96890b6::endgame(getDvar(@ "scr_force_team", "allies"), game["end_reason"]["objective_completed"]);
  iprintlnbold("Entered Exfil Vehicle!");
}

function on_exfil_complete_timeout(s_exfil) {
  if(level.var_41e82ca9c2b4c55a) {
    return;
  }

  level thread function_80f850545bc9c408(#"hash_1d427b779bd3714");
  function_49e1ca7d532b0fdd();
  callback::callback("zm_exfil_failure");
  level.var_41e82ca9c2b4c55a = 1;
  function_bc6e8d7fad337c27(s_exfil);
  level.var_1a7d5de49b6970b1 = 1;
  function_8f261015e4f861ae();
  level thread namespace_2c0a06b7d96890b6::endgame("none", game["end_reason"]["objective_failed"], game["end_reason"]["objective_failed"]);
  level.var_41e82ca9c2b4c55a = 1;
}

function function_924ee6ffeab6f487(s_exfil, var_cf52dd16e90fd957) {
  var_1fb0e131c89db725 = [];

  if(isDefined(s_exfil.target2)) {
    a_s_structs = utility::getStructArray(s_exfil.target2, "targetname");

    foreach(var_16af6624858ffa21 in a_s_structs) {
      if(var_16af6624858ffa21.script_noteworthy == var_cf52dd16e90fd957) {
        var_1fb0e131c89db725 = arraycombineunique(var_1fb0e131c89db725, [var_16af6624858ffa21]);
      }

      if(var_cf52dd16e90fd957 == "scene_exfil_success") {
        if(isDefined(var_16af6624858ffa21.script_scenescriptbundle) && issubstr(var_16af6624858ffa21.script_scenescriptbundle, "success")) {
          var_1fb0e131c89db725 = arraycombineunique(var_1fb0e131c89db725, [var_16af6624858ffa21]);
        }

        continue;
      }

      if(var_cf52dd16e90fd957 == "scene_exfil_fail") {
        if(isDefined(var_16af6624858ffa21.script_scenescriptbundle) && issubstr(var_16af6624858ffa21.script_scenescriptbundle, "fail")) {
          var_1fb0e131c89db725 = arraycombineunique(var_1fb0e131c89db725, [var_16af6624858ffa21]);
        }
      }
    }
  }

  if(isDefined(s_exfil.var_42ada65a735fd2f3.target2)) {
    a_s_structs = utility::getStructArray(s_exfil.var_42ada65a735fd2f3.target2, "targetname");

    foreach(var_16af6624858ffa21 in a_s_structs) {
      if(var_16af6624858ffa21.script_noteworthy == var_cf52dd16e90fd957) {
        var_1fb0e131c89db725 = arraycombineunique(var_1fb0e131c89db725, [var_16af6624858ffa21]);
      }
    }
  }

  return var_1fb0e131c89db725;
}

function function_1e1b3fb9acae7061() {
  a_ai = getaiarray();

  foreach(ai in a_ai) {
    if(isalive(ai)) {
      throttle::throttle_wait_in_queue(level.zm_exfil_throttle, ai);

      if(ai utility::ent_flag("scene_active")) {
        continue;
      }

      if(ai.magic_bullet_shield) {
        continue;
      }

      ai.nocorpse = 1;
      ai kill();
    }
  }
}

function on_exfil_complete_kill_count(params) {
  params thread function_593df7f219523463();
}

function function_5eb9262e817a92ed(s_exfil) {
  if(!isPlayer(self)) {
    return;
  }

  zm_quest::function_fba942a1cfd85f5d(0, 0, #"exfil", #"reach_site");
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"exfil", #"reach_site_no_splash");
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"exfil", #"kill_hostiles");
  zm_quest::function_fba942a1cfd85f5d(1, 0, #"exfil", #"escape");
  zm_quest::function_fb3af5600f6a9441(4, 0, #"exfil", #"reach_site_no_splash");
  zm_quest::function_fb3af5600f6a9441(4, 0, #"exfil", #"reach_site");
  zm_quest::function_fb3af5600f6a9441(4, 0, #"exfil", #"kill_hostiles");
  zm_quest::function_fb3af5600f6a9441(1, 0, #"exfil", #"escape");
}

function function_d1ef9820ea3bd7bc(s_exfil) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(self.var_b6c51a605daf0942)) {
    if(self.var_3560f6b1ef954e6f) {
      utility::ent_flag_set("played_reach_site_splash");
      utility::ent_flag_set("closed_reach_site_has_splash");
    }

    self.var_b6c51a605daf0942 = 1;
  }

  if(self.var_3560f6b1ef954e6f) {
    if(utility::ent_flag("played_reach_site_splash") && !utility::ent_flag("closed_reach_site_has_splash")) {
      utility::ent_flag_set("closed_reach_site_has_splash");
      zm_quest::function_fba942a1cfd85f5d(0, 0, #"exfil", #"reach_site");
      zm_quest::function_fb3af5600f6a9441(4, 0, #"exfil", #"reach_site");
    } else {
      zm_quest::function_fba942a1cfd85f5d(0, 0, #"exfil", #"reach_site_no_splash");
      zm_quest::function_fb3af5600f6a9441(4, 0, #"exfil", #"reach_site_no_splash");
    }

    zm_quest::function_fba942a1cfd85f5d(1, 0, #"exfil", #"kill_hostiles");
    zm_quest::function_fba942a1cfd85f5d(0, 0, #"exfil", #"escape");
    zm_quest::function_fb3af5600f6a9441(1, 0, #"exfil", #"kill_hostiles");
    zm_quest::function_fb3af5600f6a9441(0, 0, #"exfil", #"escape");
    zm_quest::function_9f49b2a045ece8ae(exfil::function_664072bb6ca45820(s_exfil), 0, #"exfil", #"kill_hostiles");
    zm_quest::function_c2af37f835cd840b(exfil::function_7759b15fe5ee89e9(s_exfil), 0, #"exfil", #"kill_hostiles");
    return;
  }

  if(!utility::ent_flag("closed_reach_site_has_splash")) {
    utility::ent_flag_set("played_reach_site_splash");
    zm_quest::function_fba942a1cfd85f5d(1, 0, #"exfil", #"reach_site");
    zm_quest::function_fb3af5600f6a9441(1, 0, #"exfil", #"reach_site");
  } else {
    zm_quest::function_fba942a1cfd85f5d(1, 0, #"exfil", #"reach_site_no_splash");
    zm_quest::function_fb3af5600f6a9441(1, 0, #"exfil", #"reach_site_no_splash");
  }

  zm_quest::function_fba942a1cfd85f5d(0, 0, #"exfil", #"kill_hostiles");
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"exfil", #"escape");
  zm_quest::function_fb3af5600f6a9441(0, 0, #"exfil", #"kill_hostiles");
  zm_quest::function_fb3af5600f6a9441(0, 0, #"exfil", #"escape");
}

function function_884e764920227583(s_exfil) {
  if(!isPlayer(self)) {
    return;
  }

  if(!utility::ent_flag("closed_reach_site_has_splash")) {
    zm_quest::function_fba942a1cfd85f5d(1, 0, #"exfil", #"reach_site");
  } else {
    zm_quest::function_fba942a1cfd85f5d(1, 0, #"exfil", #"reach_site_no_splash");
  }

  zm_quest::function_fba942a1cfd85f5d(0, 0, #"exfil", #"kill_hostiles");
  zm_quest::function_fba942a1cfd85f5d(0, 0, #"exfil", #"escape");
  zm_quest::function_fb3af5600f6a9441(1, 0, #"exfil", #"reach_site");
  zm_quest::function_fb3af5600f6a9441(0, 0, #"exfil", #"kill_hostiles");
  zm_quest::function_fb3af5600f6a9441(0, 0, #"exfil", #"escape");
}

function function_49e1ca7d532b0fdd() {
  foreach(player in level.players) {
    player zm_quest::function_fba942a1cfd85f5d(0, 0, #"exfil", #"reach_site");
    player zm_quest::function_fba942a1cfd85f5d(0, 0, #"exfil", #"reach_site_no_splash");
    player zm_quest::function_fba942a1cfd85f5d(0, 0, #"exfil", #"kill_hostiles");
    player zm_quest::function_fba942a1cfd85f5d(0, 0, #"exfil", #"escape");
    player zm_quest::function_e66ab24194b8627e();
  }
}

function function_f90cc615caca8f3a(s_exfil, var_a20c5ebdd5cc04bd) {
  level endon(#"game_ended");
  s_exfil endon(#"hash_d6879b0126d1e3b3");
  var_d19ffa05935919ac = gettime();
  var_3867b250a8978e46 = var_a20c5ebdd5cc04bd * 1000;
  var_f8afdc304bbf3ec = level.framedurationseconds;

  while(true) {
    var_3718e9a05221fcc1 = gettime() - var_d19ffa05935919ac;
    var_f03e7b02ed1df859 = var_3867b250a8978e46 - var_3718e9a05221fcc1;
    var_f03e7b02ed1df859 = max(var_f03e7b02ed1df859, 0);
    n_time_left = var_f03e7b02ed1df859 / 1000;
    s_exfil.var_77be3669189a4fe3 = int(n_time_left);
    level notify(#"hash_5a809c9aa58073b2", s_exfil.var_77be3669189a4fe3, s_exfil);

    foreach(player in level.players) {
      if(player.var_3560f6b1ef954e6f) {
        player zm_quest::function_612a9ad0db22c29c(var_f03e7b02ed1df859, 0, #"exfil", #"kill_hostiles");
        continue;
      }

      player zm_quest::function_612a9ad0db22c29c(var_f03e7b02ed1df859, 0, #"exfil", #"reach_site");
      player zm_quest::function_612a9ad0db22c29c(var_f03e7b02ed1df859, 0, #"exfil", #"reach_site_no_splash");
    }

    if(s_exfil.var_77be3669189a4fe3 < 25) {
      if(utility::issharedfuncdefined(#"status_effects", #"hash_5a9731327b5c2a13")) {
        utility::callsharedfunc(#"status_effects", #"hash_5a9731327b5c2a13", "toxic");
      }
    }

    if(var_f03e7b02ed1df859 <= 0) {
      function_49e1ca7d532b0fdd();
      return;
    }

    wait var_f8afdc304bbf3ec;
  }
}

function function_593df7f219523463() {
  level endon(#"game_ended");
  self endon(#"hash_d6879b0126d1e3b3");

  while(true) {
    level waittill(#"hash_5a809c9aa58073b2", var_77be3669189a4fe3, s_exfil);

    if(var_77be3669189a4fe3 <= 0) {
      if(isDefined(s_exfil.var_4cd5258d174c1e23.interact)) {
        s_exfil.var_4cd5258d174c1e23.interact thread function_941a824360e352a6();
        break;
      }
    }
  }
}

function function_9ff5bd8f8a5ac994(s_exfil) {
  setomnvarforallclients("post_game_state", 20);
  musicbank_utility::function_4f253fd35ec68cbc(level.players, "exfil");

  foreach(player in level.players) {
    player notify(#"hash_cc7c23af0fb7caa2");
    player.var_b9a43612c09a3d01 = 1;
    player thread zm_laststand::function_5d6a634bb68613e6(0, "exfil_fade_in");
  }

  var_1fb0e131c89db725 = s_exfil.var_dd154fe527c5609;

  if(s_exfil.var_4cd5258d174c1e23) {
    s_exfil.var_4cd5258d174c1e23.animname = "helicopter";
  }

  if(var_1fb0e131c89db725.size > 0) {
    s_exfil.var_4cd5258d174c1e23 exfil::function_1fa2bbb515a1f68d();
    level.var_13a27bc8430578c3["helicopter"] = level.var_efa59ce269f371c8;
    level.var_13a27bc8430578c3["Helicopter"] = level.var_efa59ce269f371c8;
    s_scene = utility::array_random(var_1fb0e131c89db725);
    function_1e1b3fb9acae7061();
    s_scene scene::add_scene_func(s_scene, &function_653cf7ed60f97d74, "callback_play");
    s_scene scene::add_spawn_function(&function_c73d97d408379a6c);
    s_scene scene::pre_stream_play(2, s_exfil.var_4cd5258d174c1e23);
    level.var_13a27bc8430578c3["helicopter"] = undefined;
    level.var_13a27bc8430578c3["Helicopter"] = undefined;
  } else {
    foreach(player in level.players) {
      player notify(#"exfil_fade_in");
    }

    s_exfil.var_4cd5258d174c1e23 thread exfil::function_82f71643e34041a8(s_exfil);
    wait 4;
  }

  foreach(player in level.players) {
    player thread zm_laststand::function_7b86ac5fadba1063();
    player thread function_a1414156912985c8();
    player.var_b9a43612c09a3d01 = undefined;
    player val::reset_all("play_exfil_scene");
  }

  utility::flag_set("zm_exfil_scene_done");
}

function function_653cf7ed60f97d74() {
  foreach(player in level.players) {
    player notify(#"exfil_fade_in");
  }

  removeallcorpses();
}

function function_a1414156912985c8() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  spawnpoint = spawnStruct();
  spawnpoint.origin = self.origin;
  spawnpoint.angles = self.angles;
  playerlogic::spawnintermission(spawnpoint, undefined, 0);
}

function function_bc6e8d7fad337c27(s_exfil) {
  function_c252ace0456096a7();
  setomnvarforallclients("post_game_state", 20);
  musicbank_utility::function_4f253fd35ec68cbc(level.players, "exfil");

  foreach(player in level.players) {
    player notify(#"hash_cc7c23af0fb7caa2");
    player.var_b9a43612c09a3d01 = 1;
    player thread zm_laststand::function_5d6a634bb68613e6(0, "exfil_fade_in");
  }

  var_1fb0e131c89db725 = s_exfil.var_8cb3ff5a98b1bc8;

  if(isDefined(s_exfil.var_4cd5258d174c1e23)) {
    s_exfil.var_4cd5258d174c1e23.animname = "helicopter";
  }

  if(var_1fb0e131c89db725.size > 0) {
    s_exfil.var_4cd5258d174c1e23 exfil::function_1fa2bbb515a1f68d();
    level.var_13a27bc8430578c3["helicopter"] = level.var_efa59ce269f371c8;
    level.var_13a27bc8430578c3["Helicopter"] = level.var_efa59ce269f371c8;
    s_scene = utility::array_random(var_1fb0e131c89db725);
    function_1e1b3fb9acae7061();
    s_scene scene::add_scene_func(s_scene, &function_653cf7ed60f97d74, "callback_play");
    s_scene scene::add_spawn_function(&function_c73d97d408379a6c);
    s_scene scene::pre_stream_play(2, s_exfil.var_4cd5258d174c1e23);
    level.var_13a27bc8430578c3["helicopter"] = undefined;
    level.var_13a27bc8430578c3["Helicopter"] = undefined;
  } else {
    foreach(player in level.players) {
      player notify(#"exfil_fade_in");
    }

    s_exfil.var_4cd5258d174c1e23 thread exfil::function_82f71643e34041a8(s_exfil);
  }

  foreach(player in level.players) {
    player setclientomnvar("ui_hide_hud", 1);
  }

  foreach(player in level.players) {
    player thread zm_laststand::function_7b86ac5fadba1063();
    player.var_b9a43612c09a3d01 = undefined;
    player val::reset_all("play_exfil_scene");

    if(isalive(player) && player.sessionstate != "spectator") {
      player utility::delaycall(0.05, &suicide);
    }
  }

  utility::flag_set("zm_exfil_scene_done");
}

function function_c252ace0456096a7() {
  function_5b29de63de55b226();
  level.var_3327cc6ea7faa2ba = 1;
  common_item::cleanup_all_items();
  var_255fa9c415d2f7c2 = getentitylessscriptablearray(level.var_c7e360f994ad771b.var_42ada65a735fd2f3.target, #targetname);

  foreach(Border in var_255fa9c415d2f7c2) {
    Border setscriptablepartstate("chevron_0", "off");
  }

  utility::callsharedfunc(#"mutant_injection", #"hash_fb0506fe08879737", 0);
  var_760914318db10553 = powerups::function_8ee77fc699f9d8c3();

  if(isarray(var_760914318db10553.active_powerups)) {
    foreach(powerup in var_760914318db10553.active_powerups) {
      throttle::throttle_wait_in_queue(level.zm_exfil_throttle, powerup);

      if(powerup.mesh_mdl) {
        powerup.mesh_mdl delete();
      }

      if(powerup) {
        powerup delete();
      }
    }
  }

  utility::delaythread(3, &zm_laststand::function_3b2825685e8bfee8);

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(player isparachuting()) {
      player skydive_interrupt();
    }

    player val::set("play_exfil_scene", "killstreaks", 0);
    player val::set("play_exfil_scene", "equipment_primary", 0);
    player val::set("play_exfil_scene", "equipment_secondary", 0);

    if(player::isinlaststand(player)) {
      player laststand::function_868e31a5bb6baef();
      continue;
    }

    if(!isalive(player) || player.sessionstate == "spectator") {
      player.var_14955bc056bab547 = 1;
      player.var_1e503ec3975df6f0 = 0;
      player thread playerlogic::spawnclient();
      player utility::waittill_any_timeout(3, "spawned_player");
    }
  }
}

function function_5b29de63de55b226() {
  var_294f90bddc79e02d = getEntArray("misc_turret", "classname");

  foreach(turret in var_294f90bddc79e02d) {
    turret notify(#"kill_turret", 1, 0);
  }
}

function function_c73d97d408379a6c() {
  if(isai(self)) {
    val::set("exfil_scene", "damage", 0);
    self.var_2902ca09e32bd7d8 = 1;
    self.var_dfe404a5b854dd0c = 1;
    val::set("exfil_scene", "ignore_cleanup", 1);
    self.var_bfbdd882fff3fed0 = 1;
    self function_e8726d980fa12944();
  }
}

function function_49bd8db2b945a462(var_95605c64b48c5041, var_ac07512145efb190) {
  var_7b6bd2b9ec2e6495 = exfil::function_3e68f7962cd82ad3();

  if(!isDefined(level.var_560d13ea37920b75)) {
    level.var_560d13ea37920b75 = 1;
  }

  switch (var_ac07512145efb190) {
    case 1:
      n_spawn_count = var_7b6bd2b9ec2e6495.var_ed1df59cd2a373d ?? 35;
      break;
    case 2:
      n_spawn_count = var_7b6bd2b9ec2e6495.var_ed5c559cd2df3e6 ?? 47;
      break;
    case 3:
      n_spawn_count = var_7b6bd2b9ec2e6495.var_edacb59cd3429ef ?? 60;
      break;
    case 4:
    default:
      n_spawn_count = var_7b6bd2b9ec2e6495.var_ebbc159cd11c210 ?? 71;
      break;
  }

  return int(level.var_560d13ea37920b75 * n_spawn_count);
}

function function_3f55c48ec6821148(s_exfil, var_5a5626a7d4b2feb) {
  if(utility::flag("zm_vote_active")) {
    return 0;
  }

  utility::flag_set("zm_vote_active");
  s_exfil.var_7db480c215b37745 = [];

  foreach(player in level.players) {
    if(isalive(player)) {
      s_exfil.var_7db480c215b37745[s_exfil.var_7db480c215b37745.size] = player;
      player thread hud_message::showsplash("zm_exfil_initiated", undefined, var_5a5626a7d4b2feb);
    }
  }

  var_301e0e7d082ecfd8 = s_exfil.var_7db480c215b37745.size;

  foreach(player in s_exfil.var_7db480c215b37745) {
    if(isPlayer(player) && soundexists("uin_ob_splash_exfil_available")) {
      player playlocalsound("uin_ob_splash_exfil_available");
    }
  }

  var_adaf055e5d71bfbc = namespace_e12fcbb77696544e::function_47e42a6b3e1c8e82(s_exfil.var_7db480c215b37745);
  utility::array_thread(s_exfil.var_7db480c215b37745, &function_f2e1afb2334c1bef, s_exfil, 10, var_5a5626a7d4b2feb, var_adaf055e5d71bfbc);
  var_3faf858e79cd17bb = {
    #description: &"hash_49ba07c686ce3ed7", #var_13b821efe9485acc: &"hash_566f3c48dd706eaf"};
  var_eeccc79870c8f6cc = namespace_e12fcbb77696544e::function_d2da42a6b09b2c9(var_5a5626a7d4b2feb, var_3faf858e79cd17bb, level.var_ee4ca19d4f6062f2, s_exfil.var_957e9d25e3f9e03, var_adaf055e5d71bfbc);
  var_96264aea74e8fffa = namespace_e12fcbb77696544e::function_5b06e345046c1f58();
  namespace_e12fcbb77696544e::function_ffdd1bfcb0dbe696(var_eeccc79870c8f6cc, var_3faf858e79cd17bb, var_96264aea74e8fffa, 1, 0);
  level thread function_f4745089edc837f7(s_exfil, var_adaf055e5d71bfbc);

  if(s_exfil.var_957e9d25e3f9e03.size < s_exfil.var_7db480c215b37745.size) {
    s_exfil utility::waittill_any_timeout(10, "exfil_opt_in_done");
  }

  s_exfil notify(#"exfil_opt_in_done");
  s_exfil.var_957e9d25e3f9e03 = function_5713d46873b29625(s_exfil.var_957e9d25e3f9e03);
  var_a05a4a9cbb4a3ab9 = s_exfil.var_957e9d25e3f9e03.size >= var_adaf055e5d71bfbc;
  var_eeccc79870c8f6cc = namespace_e12fcbb77696544e::function_2ffcb16b23fc1761(level.var_ee4ca19d4f6062f2, s_exfil.var_957e9d25e3f9e03, [], var_adaf055e5d71bfbc);
  var_96264aea74e8fffa = namespace_e12fcbb77696544e::function_5b06e345046c1f58();
  namespace_e12fcbb77696544e::function_2740338293f3a3ea(var_eeccc79870c8f6cc, var_a05a4a9cbb4a3ab9, var_96264aea74e8fffa);
  namespace_e12fcbb77696544e::function_d65c80eaf108da5d(var_eeccc79870c8f6cc, 4, var_96264aea74e8fffa);

  if(!var_a05a4a9cbb4a3ab9) {
    foreach(player in s_exfil.var_957e9d25e3f9e03) {
      player.s_exfil = undefined;
    }

    s_exfil.var_957e9d25e3f9e03 = [];
    level.var_c7e360f994ad771b = undefined;
    wait 1;
    s_exfil.var_4e22658e2bd48b82 function_ca4b478da8448624(s_exfil, 1, 0);
    utility::flag_clear("zm_vote_active");
    return 0;
  }

  zombies = getaiarray("team_two_hundred");

  foreach(zombie in zombies) {
    zombie.var_71ad3441c363e3a9 = 1;
  }

  s_exfil.var_4e22658e2bd48b82 function_ca4b478da8448624(s_exfil, 0);
  s_exfil notify(#"hash_38aa0d5d2049ee62");
  s_exfil.var_957e9d25e3f9e03[0] nuke::function_abd449c71a89e094("nuke", s_exfil.var_4e22658e2bd48b82, 1, 1);

  foreach(player in s_exfil.var_957e9d25e3f9e03) {
    activity_participation::function_bc67362dace4370c(s_exfil.var_ef4bbec27b8c2609, player);
  }

  if(!getdvarint(@ "hash_ccef2121830537e5", 0)) {
    utility::array_thread(s_exfil.var_957e9d25e3f9e03, &hud_message::showsplash, "cp_mp_exfil_inbound");
  }

  level thread function_6f6e9fe951af2e4e(s_exfil);
  level callback::callback("zm_exfil_started", {
    #var_5a5626a7d4b2feb: var_5a5626a7d4b2feb, #var_957e9d25e3f9e03: s_exfil.var_957e9d25e3f9e03, #s_exfil: s_exfil
  });
  wait 2;
  utility::flag_clear("zm_vote_active");
  return 1;
}

function function_6f6e9fe951af2e4e(s_exfil) {
  utility::flag_wait("exfil_start_operator_vo_played");
  function_80f850545bc9c408(#"hash_6159b197d58be4cf");
  s_exfil thread function_a3af0029e5c24280();
  s_exfil thread function_c86144878da68f3c();
  s_exfil thread function_450bdd2c24b4cc7e();
  s_exfil thread function_193bb98f8fe013bb(30);
  s_exfil thread function_193bb98f8fe013bb(15);
}

function function_f2e1afb2334c1bef(s_exfil, n_time, var_5a5626a7d4b2feb, var_adaf055e5d71bfbc) {
  var_f9073b9a68fe2fe = n_time ?? 10;
  self.var_28eba4283d3b4190 = 1;
  thread exfil::function_8f558ac84185c259(var_f9073b9a68fe2fe);
  utility::ent_flag_set("waiting_for_vote");

  while(isalive(self) && var_f9073b9a68fe2fe >= 0) {
    if(self.var_62c769ea7a03f7b8 || var_5a5626a7d4b2feb == self || s_exfil.var_957e9d25e3f9e03.size >= var_adaf055e5d71bfbc) {
      self.s_exfil = s_exfil;
      s_exfil.var_957e9d25e3f9e03 = arraycombineunique(s_exfil.var_957e9d25e3f9e03, [self]);

      if(s_exfil.var_957e9d25e3f9e03.size >= s_exfil.var_7db480c215b37745.size) {
        s_exfil notify(#"exfil_opt_in_done");
      }

      callback::callback("on_exfil_player_joined", s_exfil);
      self notify(#"exfil_opt_in_done");
      break;
    } else if(self.var_5918064de972f502) {
      s_exfil.var_7db480c215b37745 = arrayremove(s_exfil.var_7db480c215b37745, self);

      if(s_exfil.var_957e9d25e3f9e03.size >= s_exfil.var_7db480c215b37745.size) {
        s_exfil notify(#"exfil_opt_in_done");
      }

      self notify(#"exfil_opt_in_done");
      break;
    }

    waitframe();
    var_f9073b9a68fe2fe -= level.framedurationseconds;
  }

  if(isDefined(self)) {
    self.var_28eba4283d3b4190 = undefined;
    self.var_62c769ea7a03f7b8 = undefined;
    self.var_5918064de972f502 = undefined;
    thread namespace_e12fcbb77696544e::function_64400cb8ec45efe6();
  }
}

function function_c0ce2e85341e0b7c(s_exfil, var_adaf055e5d71bfbc) {
  var_eeccc79870c8f6cc = namespace_e12fcbb77696544e::function_2ffcb16b23fc1761(level.var_ee4ca19d4f6062f2, s_exfil.var_957e9d25e3f9e03, [], var_adaf055e5d71bfbc);
  var_96264aea74e8fffa = namespace_e12fcbb77696544e::function_5b06e345046c1f58();
  namespace_e12fcbb77696544e::function_5957b1eb0fdb5b1e(var_eeccc79870c8f6cc, var_96264aea74e8fffa);
}

function function_f4745089edc837f7(s_exfil, var_adaf055e5d71bfbc) {
  level endon(#"game_ended");
  s_exfil endon(#"exfil_opt_in_done");

  while(true) {
    function_c0ce2e85341e0b7c(s_exfil, var_adaf055e5d71bfbc);
    wait 0.5;
  }
}

function function_e6ec4f11056ffdc7() {
  namespace_e12fcbb77696544e::function_8d3121fa204f0320(level.var_ee4ca19d4f6062f2);
}

function function_df67c49bcf9fe9f1(s_exfil) {
  if(isDefined(s_exfil.var_42ada65a735fd2f3.script_int)) {
    return s_exfil.var_42ada65a735fd2f3.script_int;
  }
}

function function_a3af0029e5c24280() {
  level endon(#"game_ended");
  utility::ent_flag_wait("player_reached_exfil");
  level thread function_80f850545bc9c408(#"hash_ceb82bebd79eac26");
}

function function_193bb98f8fe013bb(time) {
  level endon(#"game_ended");
  self endon(#"hash_d6879b0126d1e3b3");
  str_vo = [];

  if(time == 30) {
    str_vo = #"hash_b61989bea2abd1a4";
  } else if(time == 15) {
    str_vo = #"hash_f5e42cde4ddde9a5";
  }

  while(true) {
    if(isDefined(self.var_77be3669189a4fe3)) {
      if(self.var_77be3669189a4fe3 == time) {
        level thread function_80f850545bc9c408(str_vo);
        return;
      }
    }

    waitframe();
  }
}

function function_c86144878da68f3c() {
  level endon(#"game_ended");
  self waittill(#"hash_a282e71b6caba2");
  level thread function_80f850545bc9c408(#"hash_65eae433d73bff4c");
}

function function_450bdd2c24b4cc7e() {
  level endon(#"game_ended");
  self waittill(#"hash_ea62694722f4a74c");
  level thread function_80f850545bc9c408(#"hash_5f00d22d2a5206a");
}

function function_8f261015e4f861ae(var_9d6a772a7881a455) {
  setomnvarforallclients("post_game_state", 1);
  wait 2.05;

  if(var_9d6a772a7881a455) {
    setomnvarforallclients("ui_dmz_extract_successful", 1);
  }

  setomnvarforallclients("ui_br_squad_eliminated_active", 1);

  foreach(player in level.players) {
    if(var_9d6a772a7881a455) {
      player playlocalsound(#"cin_t10_zm_vig_squad_success");
      continue;
    }

    player playlocalsound(#"cin_t10_zm_vig_squad_eliminated");
  }

  wait 1.75;
}

function function_78b65ade21a8180b(pos) {
  spawndata = spawnStruct();
  spawndata.origin = function_be4318402c9c1594(pos);
  spawndata.angles = (0, 0, 0);
  spawndata.spawntype = "GAME_MODE";
  spawndata.var_499a16b493ff31ed = 1;
  spawndata.triggerrecycle = 1;
  spawndata.script_modelname = level.var_efa59ce269f371c8;
  var_b495c301a2d29735 = namespace_9085ae059032a84f::getactivitydefinition(level.var_a347479bbc614700);
  var_7b6bd2b9ec2e6495 = namespace_9085ae059032a84f::function_9129cd8075c85c09(var_b495c301a2d29735);
  var_944b42c82cee9a53 = var_7b6bd2b9ec2e6495.var_48ea3f48f1624ab3 ?? "veh9_palfa";
  var_ace202d0c6b9306a = 0;

  while(true) {
    var_4cd5258d174c1e23 = vehicle::spawn(var_944b42c82cee9a53, spawndata);

    if(isDefined(var_4cd5258d174c1e23)) {
      break;
    }

    var_ace202d0c6b9306a++;
    wait 1;

    if(var_ace202d0c6b9306a > 15) {
      spawndata.origin = pos + (0, 0, 1000);
    }
  }

  var_4cd5258d174c1e23 forcenetfieldhighlod(1);
  var_4cd5258d174c1e23 vehicle_setspeed(1, 1);
  var_4cd5258d174c1e23 setvehgoalpos(spawndata.origin, 1);
  vehicle_interact::allow_use(var_4cd5258d174c1e23, 0);
  var_4cd5258d174c1e23.godmode = 1;
  var_4cd5258d174c1e23 val::set("exfil", "vehicle_disallow_lockon", 1);
  var_4cd5258d174c1e23 vehicle_code::vehicle_disable_navobstacles();
  return var_4cd5258d174c1e23;
}

function function_541a398884d6dcab(var_4b4e6b999024cf0d) {
  if(!isDefined(var_f8a26e870f502d22)) {
    var_f8a26e870f502d22 = "air";
  }

  if(!isDefined(n_speed)) {
    n_speed = 25;
  }

  if(!isDefined(var_c3b47bc557abe0e9)) {
    var_c3b47bc557abe0e9 = 15;
  }

  v_end = var_4b4e6b999024cf0d.origin;
  v_ang = var_4b4e6b999024cf0d.angles;
  self vehicle_setspeed(n_speed * 3, var_c3b47bc557abe0e9);
  exfil::function_1e41fd9b66088249(v_end, 0, v_ang);
  thread exfil::function_4f2b50cdb23bab82();
  self waittill(#"goal");
}

function function_1da755bc90faa2d1(var_4b4e6b999024cf0d) {
  if(!isDefined(var_f8a26e870f502d22)) {
    var_f8a26e870f502d22 = "air";
  }

  if(!isDefined(n_speed)) {
    n_speed = 25;
  }

  if(!isDefined(var_c3b47bc557abe0e9)) {
    var_c3b47bc557abe0e9 = 15;
  }

  v_end = var_4b4e6b999024cf0d.origin;
  v_ang = var_4b4e6b999024cf0d.angles;

  if(!isDefined(v_end)) {
    pathrandomness = 150;
    halfdistance = 25000;
    yaw = self.angles[1];
    direction = (0, yaw, 0);
    v_end = self.origin + anglesToForward(direction) * halfdistance;

    if(var_f8a26e870f502d22 == "air") {
      var_c3c5c097a0c01ceb = max(v_end[2], getdvarfloat(@ "hash_7f6b2729e5a85bb5", 6000));
      v_end = (v_end[0], v_end[1], var_c3c5c097a0c01ceb);
    }
  }

  self vehicle_setspeed(n_speed * 3, var_c3b47bc557abe0e9);
  exfil::function_1e41fd9b66088249(v_end, 0, v_ang);
  thread exfil::function_4f2b50cdb23bab82();
  self waittill(#"goal");
  vehicle_tracking::delete_vehicle(self);
  vehicle_tracking::reserve_vehicle();
}

function function_80f850545bc9c408(event_name) {
  level endon(#"game_ended");
  utility::flag_set("exfil_vo_event_playing");
  var_60a878ab40d6d697 = zm_quest::function_9394bf2845454024(event_name);
  zm_quest::function_841ccde84941aafa(var_60a878ab40d6d697);
  utility::delaythread(3, &utility::flag_clear, "exfil_vo_event_playing");
}

function function_b7b6327aa8e97928() {
  foreach(s_exfil in level.var_e584ab91aed38e8c) {
    s_exfil notify(#"hash_38aa0d5d2049ee62");
    s_exfil.var_4e22658e2bd48b82 function_ca4b478da8448624(s_exfil, 0);
  }
}

function function_b197376287746f8b() {
  utility::flag_wait("<dev string:x54>");
  devgui::function_9082edeb5db93280("<dev string:x67>");

  foreach(s_exfil in level.var_e584ab91aed38e8c) {
    devgui::function_cd4e263c1f3018ae(s_exfil.name, "<dev string:x8a>" + s_exfil.name, &function_af7242616e8d77e7);
  }

  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:xa0>");
  var_e9c94da364ae6ad7 = utility::getStructArray("<dev string:xb3>", "<dev string:xc7>");
  var_3422c12555565aa9 = utility::getStructArray("<dev string:xd9>", "<dev string:xc7>");
  level.var_6a940559167bf897 = arraycombine(var_e9c94da364ae6ad7, var_3422c12555565aa9);
  var_ff3d04d0a67871f9 = [];

  foreach(scene_node in level.var_6a940559167bf897) {
    if(isDefined(scene_node.var_d69404e803a096ca)) {
      var_851274f1ae86af93 = scene_node.script_scenescriptbundle + "<dev string:xea>" + scene_node.var_d69404e803a096ca;
    } else {
      var_851274f1ae86af93 = scene_node.script_scenescriptbundle;
    }

    devgui::function_cd4e263c1f3018ae("<dev string:xec>" + var_851274f1ae86af93, "<dev string:xff>" + var_851274f1ae86af93, &function_d9ba96fd110d168b);
  }

  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x111>");
  devgui::function_cd4e263c1f3018ae("<dev string:x121>", "<dev string:x136>", &function_57b7e9ae1bfe342d);
  devgui::function_cd4e263c1f3018ae("<dev string:x13d>", "<dev string:x14c>", &function_8008bc5fdc73ed0f);
  devgui::function_cd4e263c1f3018ae("<dev string:x15b>", "<dev string:x171>", &function_6dbcf1d10635fb1e);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x182>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x18f>", "<dev string:x19d>", &cut_parachute);
  devgui::function_77df7fe7dd273e10();
}

function cut_parachute(params) {
  if(level.players[0] isparachuting()) {
    level.players[0] skydive_interrupt();

    iprintlnbold("<dev string:x1ab>");
  }
}

function function_6dbcf1d10635fb1e(params) {
  var_760914318db10553 = powerups::function_8ee77fc699f9d8c3();

  if(isarray(var_760914318db10553.active_powerups)) {
    foreach(powerup in var_760914318db10553.active_powerups) {
      throttle::throttle_wait_in_queue(level.zm_exfil_throttle, powerup);
      powerup.mesh_mdl delete();
      powerup delete();
    }
  }
}

function function_8008bc5fdc73ed0f(params) {
  level.players[0] setclientomnvar("<dev string:x1b9>", 1);
  setomnvarforallclients("<dev string:x1d3>", 1);
  level thread namespace_2c0a06b7d96890b6::endgame(getDvar(@ "scr_force_team", "<dev string:x1f1>"), game["<dev string:x1f8>"]["<dev string:x203>"]);
}

function function_d9ba96fd110d168b(params) {
  self notify(#"hash_4842f45a58213862");
  self endon(#"hash_4842f45a58213862");
  var_64af815746cd2fd0 = strtok(params[0], "<dev string:xea>");
  str_scene_selected = var_64af815746cd2fd0[0];
  var_d69404e803a096ca = var_64af815746cd2fd0[1];

  if(isDefined(var_d69404e803a096ca)) {
    var_d69404e803a096ca = int(var_d69404e803a096ca);
  }

  foreach(root in level.var_6a940559167bf897) {
    if(str_scene_selected == root.script_scenescriptbundle && (!isDefined(var_d69404e803a096ca) || var_d69404e803a096ca == root.var_d69404e803a096ca)) {
      scene_node = root;
      break;
    }
  }

  zm_round_spawning::function_b1aacaee86092345(1, "<dev string:x217>");
  zm_utility::function_d65026d5f7ec85db();
  utility::delaythread(3, &zm_laststand::function_3b2825685e8bfee8);
  scene::add_scene_func(scene_node, &function_653cf7ed60f97d74, "<dev string:x22c>");
  scene_node scene::add_spawn_function(&function_c73d97d408379a6c);
  function_c252ace0456096a7();

  foreach(player in level.players) {
    player notify(#"hash_cc7c23af0fb7caa2");
    player.var_b9a43612c09a3d01 = 1;
    player thread zm_laststand::function_5d6a634bb68613e6(0, "<dev string:x23a>");
  }

  level.var_13a27bc8430578c3["<dev string:x248>"] = level.var_efa59ce269f371c8;
  level.var_13a27bc8430578c3["<dev string:x253>"] = level.var_efa59ce269f371c8;
  scene_node scene::pre_stream_play(2);
  zm_round_spawning::function_b1aacaee86092345(0, "<dev string:x217>");
  level.var_13a27bc8430578c3["<dev string:x248>"] = undefined;
  level.var_13a27bc8430578c3["<dev string:x253>"] = undefined;

  foreach(player in level.players) {
    player.var_b9a43612c09a3d01 = undefined;
    player val::reset_all("<dev string:x25e>");
  }
}

function function_57b7e9ae1bfe342d(params) {
  var_cb86104ee52b9fe6 = 0;

  foreach(player in level.players) {
    if(namespace_e12fcbb77696544e::function_48e94cd3f360f966(level.var_ee4ca19d4f6062f2, player)) {
      var_cb86104ee52b9fe6 = 1;
      break;
    }
  }

  if(var_cb86104ee52b9fe6) {
    namespace_e12fcbb77696544e::function_8d3121fa204f0320(level.var_ee4ca19d4f6062f2);
    return;
  }

  foreach(player in level.players) {
    var_eeccc79870c8f6cc = namespace_e12fcbb77696544e::function_2ffcb16b23fc1761(level.var_ee4ca19d4f6062f2, [], [], level.players.size - 1, player);
    var_e3654cb1d4a135f5 = namespace_e12fcbb77696544e::function_958e8663104a59ed([player]);
    namespace_e12fcbb77696544e::function_ffdd1bfcb0dbe696(var_eeccc79870c8f6cc, undefined, var_e3654cb1d4a135f5, 1, 0);
  }
}

function function_af7242616e8d77e7(params) {
  s_exfil = exfil::function_4c8ac0dbd10c57(params[0]);
  s_exfil.var_b699cd3a775ac6e1 = !s_exfil.var_b699cd3a775ac6e1;

  if(s_exfil.var_b699cd3a775ac6e1) {
    iprintlnbold("<dev string:x26f>");
    s_exfil notify(#"hash_38aa0d5d2049ee62");
    s_exfil.var_4e22658e2bd48b82 function_ca4b478da8448624(s_exfil, 1);
    return;
  }

  iprintlnbold("<dev string:x287>");
  s_exfil notify(#"hash_38aa0d5d2049ee62");
  s_exfil.var_4e22658e2bd48b82 function_ca4b478da8448624(s_exfil, 0);
}

# /