/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ad899c689ee68a8.gsc
**********************************************/

#using script_14ba978e21849251;
#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16d8789bae43669e;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_2399696a9d953451;
#using scripts\mp\interaction.gsc;
#using script_2cd07641bf71242a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_4c1e16e1162d066f;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\lighting;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_gemini\mp_sat_ob_gemini_audio;
#using scripts\mp\objidpoolmanager;

#namespace namespace_51f35399a137ca44;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_8d04ec3f17e6cf7a", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_TUNNELS_ELEVATOR";
  activity_common::registeractivitytype("OB_GEMINI_TUNNELS_ELEVATOR", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_ELEVATOR", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_ELEVATOR", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_ELEVATOR", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_TUNNELS_ELEVATOR");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_8748eca316ccb4e7();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_2e1e317f9d122450();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  foreach(player in player_list) {
    activity_instance thread function_72c02cf008ff4636(player);
  }
}

function function_7b253d2a921e4cbd() {}

function function_8748eca316ccb4e7() {
  activity_instance = self;
  ob_story_mission_utils::function_6314f03dfe2adbc5();
  activity_instance thread ob_story_mission_utils::function_c74ebb143a777f9a();
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_tunnels_elevator_weapon", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_tunnels_elevator_equipment", undefined, 1);
  level thread namespace_3e6626bdf8d0fbba::function_85abe3355f8a3cce();
  level namespace_111eb8cee3707891::function_86ebf122bc776db5();
  namespace_3e6626bdf8d0fbba::function_34a3d0cff5de2d7d();
  namespace_3e6626bdf8d0fbba::function_dfcbf5f9b3b2e6a0();
  level thread function_944d4c5bc75e91b2();
  activity_instance thread namespace_3e6626bdf8d0fbba::function_e9681bbfa6c91f07();
}

function function_72c02cf008ff4636(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {}

  activity_instance thread function_de7840b0396c3b46(player);
}

function function_2e1e317f9d122450() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  waitframe();

  activity_instance thread namespace_3e6626bdf8d0fbba::function_d6c199899ef5b468("<dev string:x24>", "<dev string:x3f>", "<dev string:x5e>");

  waitframe();
  level.var_d53163b0ef2a4488 = 1;
  activity_instance thread namespace_3e6626bdf8d0fbba::function_501b62568cd67932();
  activity_instance childthread namespace_e4f4a2557fbf8285::function_13b9746340f97f39();
  activity_instance childthread function_6bed4bbe5356b63e();
  activity_instance thread function_7545be498c6ddfff();
  level thread function_816d8aa43719bb15();
  level thread function_9f0b77c65bbda685();
  level thread function_8b0402e1f1633648();
  level thread function_1ee6a6f459caeeca();
  activity_instance thread function_5ca44e817f31f6c8();
  activity_instance thread namespace_3e6626bdf8d0fbba::function_a9376b156b863dd4("trig_tunnels_elevator_vermin_vent", "flag_tunnels_elevator_complete");
  activity_instance thread function_44594a959fd8647c();
  utility::flag_wait("flag_trig_tunnels_elevator_exit");
  ob_story_mission_utils::function_951c981f223e8243();
  utility::flag_set("flag_tunnels_elevator_complete");
  activity_instance namespace_3e6626bdf8d0fbba::function_97b700689f1e4cbd();
}

function function_904e7b132defb308() {}

function function_44594a959fd8647c() {
  level endon(#"game_ended");
  activity_instance = self;
  level.var_171cf08a88a2d70 = function_b5fce9a7cab4ccfa("e_tunnels_elevator_moving", "flag_tunnels_pit_complete");

  if(!isDefined(level.var_171cf08a88a2d70)) {
    return;
  }

  level.var_171cf08a88a2d70 endon(#"death");
  var_49a2c380119ba5e = utility::getStruct("s_tunnels_elevator_moving_top", "targetname");
  var_ca2f59b877fa6720 = utility::getStruct("s_tunnels_elevator_moving_bottom", "targetname");
  var_8e9e63e454dfb44d = function_177236bdf48d2aa1("e_elevator_gate_top");
  utility::flag_wait("flag_tunnels_elevator_interact");
  earthquake(0.2, 0.2, var_49a2c380119ba5e.origin, 3072);
  playrumbleonposition("damage_light", var_49a2c380119ba5e.origin);
  level.var_171cf08a88a2d70 thread function_53da1d9630573878("ascent");
  var_37abe93f965fa96e = 60;
  var_cc8bd0455387cd81 = var_37abe93f965fa96e * 0.25;
  var_d8bd85457ff6592c = var_37abe93f965fa96e * 0.25;
  level.var_171cf08a88a2d70 moveTo(var_49a2c380119ba5e.origin, var_37abe93f965fa96e, var_cc8bd0455387cd81, var_cc8bd0455387cd81);
  level thread utility::flag_set_delayed("flag_tunnels_elevator_ascend_progress_01", var_37abe93f965fa96e * 0.25);
  level thread utility::flag_set_delayed("flag_tunnels_elevator_ascend_progress_02", var_37abe93f965fa96e * 0.5);
  level thread utility::flag_set_delayed("flag_tunnels_elevator_ascend_progress_03", var_37abe93f965fa96e * 0.75);
  level thread utility::flag_set_delayed("flag_tunnels_elevator_ascend_progress_04", var_37abe93f965fa96e * 0.9);
  level thread utility::flag_set_delayed("flag_tunnels_elevator_ascend_progress_05", var_37abe93f965fa96e);
  level.var_171cf08a88a2d70 thread function_ceccb3b611a81b6f("flag_tunnels_elevator_ascend_progress_04");
  level.var_171cf08a88a2d70 thread namespace_9ab9a6b7a34223f8::function_9adf1cb798d0abfa();
  wait var_37abe93f965fa96e;
  utility::flag_set("flag_audio_tunnels_elevator_buzzer");
  level.var_171cf08a88a2d70 thread function_53da1d9630573878("ascent_end");
  earthquake(0.5, 0.5, level.var_171cf08a88a2d70.origin, 2048);
  playrumbleonposition("grenade_rumble", level.var_171cf08a88a2d70.origin);
  wait 1;
  utility::flag_set("flag_tunnels_elevator_ascend_end");
  var_8e9e63e454dfb44d elevator_gate_open("flag_tunnels_elevator_gate_top_open");
  level.var_171cf08a88a2d70 function_319a23379572a316("enter", 1, 1);
  utility::flag_wait("flag_trig_tunnels_elevator_enter");
  activity_instance thread namespace_1f3f9eb1e9681da5::function_9dbeaf9ca833864(activity_instance, "player_catchup_tunnels_elevator", "flag_elevator_player_catchup_complete", 5, "flag_tunnels_elevator_pre_teleport");
  utility::flag_wait("flag_tunnels_elevator_pre_teleport");
  utility::flag_set("flag_tunnels_elevator_descend_start");
  activity_instance thread function_1f165afea0ebacd7("trig_tunnels_elevator_vermin_delete", "flag_tunnels_elevator_complete");
  level.var_171cf08a88a2d70 function_319a23379572a316("enter", 0, 1);
  var_7e7dc3f64e33360a = utility::getStructArray("tunnels_elevator_override_respawn", "targetname");

  if(isDefined(var_7e7dc3f64e33360a)) {
    ob_story_mission_utils::function_951c981f223e8243(var_7e7dc3f64e33360a);
  }

  utility::flag_wait("flag_elevator_player_catchup_complete");
  earthquake(0.5, 0.5, level.var_171cf08a88a2d70.origin, 2048);
  playrumbleonposition("grenade_rumble", level.var_171cf08a88a2d70.origin);
  level.var_171cf08a88a2d70 thread function_53da1d9630573878("descent");
  level.var_171cf08a88a2d70 thread function_c3ecbc8b0ffc210c();
  var_db61c5c35a8acd2e = 30;
  var_145ceea952a9eb41 = var_db61c5c35a8acd2e * 0.25;
  var_a30aa3b42216d4ec = var_db61c5c35a8acd2e * 0.25;
  level.var_171cf08a88a2d70 moveTo(var_ca2f59b877fa6720.origin, var_db61c5c35a8acd2e, var_145ceea952a9eb41, var_a30aa3b42216d4ec);
  level thread utility::flag_set_delayed("flag_tunnels_elevator_descend_progress_01", var_db61c5c35a8acd2e * 0.2);
  level thread utility::flag_set_delayed("flag_tunnels_elevator_descend_progress_02", var_db61c5c35a8acd2e * 0.35);
  level thread utility::flag_set_delayed("flag_tunnels_elevator_descend_progress_03", var_db61c5c35a8acd2e * 0.5);
  level thread utility::flag_set_delayed("flag_tunnels_elevator_descend_progress_04", var_db61c5c35a8acd2e * 0.65);
  level thread utility::flag_set_delayed("flag_tunnels_elevator_descend_progress_05", var_db61c5c35a8acd2e * 0.8);
  level thread utility::flag_set_delayed("flag_tunnels_elevator_descend_progress_06", var_db61c5c35a8acd2e * 0.95);
  level.var_171cf08a88a2d70 thread function_ceccb3b611a81b6f("flag_tunnels_elevator_descend_progress_06");
  activity_instance thread function_ee0e6351ffb93f97();
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("s_tunnels_mine_cache");
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_tunnels_mine_weapon", "flag_tunnels_pit_complete", 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_tunnels_mine_equipment", "flag_tunnels_pit_complete", 1);
  wait var_db61c5c35a8acd2e;
  utility::flag_set("flag_tunnels_elevator_descend_end");
  level.var_171cf08a88a2d70 thread function_53da1d9630573878("descent_end");
  earthquake(0.5, 0.5, level.var_171cf08a88a2d70.origin, 2048);
  playrumbleonposition("grenade_rumble", level.var_171cf08a88a2d70.origin);
  wait 1;
  level.var_171cf08a88a2d70 function_319a23379572a316("exit", 1, 1);
  level utility::flag_set("flag_tunnels_elevator_gate_bottom_open");
}

function function_c3ecbc8b0ffc210c() {
  level endon(#"game_ended", #"flag_tunnels_elevator_descend_end");

  while(!utility::flag("flag_tunnels_elevator_descend_end")) {
    var_35a76b9286aef10b = getaiarrayinradius(self.origin, 160);

    if(var_35a76b9286aef10b.size > 0) {
      foreach(var_7654d704b9415bab in var_35a76b9286aef10b) {
        if(!isalive(var_7654d704b9415bab)) {
          continue;
        }

        if(var_7654d704b9415bab.type != "zombie") {
          continue;
        }

        var_7654d704b9415bab.var_a13bed1ac47e1b2c = 1;
        var_7654d704b9415bab.allowdeath = 1;

        if(var_7654d704b9415bab.subclass != "zombie_base") {
          var_7654d704b9415bab namespace_b76ff2659823e89d::annihilate();
        } else {
          var_7654d704b9415bab namespace_b76ff2659823e89d::function_61b75f09c6601780();
        }

        var_7654d704b9415bab kill();
        waitframe();
      }
    }

    wait 0.1;
  }
}

function function_8b0402e1f1633648() {
  level utility::flag_wait("flag_tunnels_elevator_defend_start");
  level thread namespace_3e6626bdf8d0fbba::function_6ba38d8e858007a9();
  playsoundatpos((3917, -3209, -38), "evt_gem_cradle_stinger");
}

function function_944d4c5bc75e91b2() {
  level utility::flag_wait("scriptables_ready");
  var_12dad7deb9f58051 = namespace_3e6626bdf8d0fbba::function_3cec8e6066ff5519("e_tunnels_anteroom_gate");
  waitframe();
  var_12dad7deb9f58051 namespace_3e6626bdf8d0fbba::function_be4df5d84a6fb723("e_tunnels_anteroom_gate");
}

function function_7545be498c6ddfff() {
  level endon(#"game_ended");
  activity_instance = self;
  var_9498424596754b4f = level namespace_3e6626bdf8d0fbba::function_401a0ddccdf00715("tunnels_elevator_screen_02");
  waitframe();
  activity_instance thread namespace_3e6626bdf8d0fbba::function_1a2dee7491815110("flag_tunnels_elevator_screen_02_start", "sat_gemini_monitor_alex_1", "bink2", 1, "tunnels_elevator_screen_02", "flag_tunnels_elevator_screen_02_end", "flag_tunnels_elevator_screen_02_stop", "OB_GEMINI_TUNNELS_ELEVATOR_DEFEND", "OB_GEMINI_TUNNELS_ELEVATOR_TWISTED_SUCCUMB");
  utility::array_thread(var_9498424596754b4f, &function_939fd07a8de101e3, "flag_tunnels_elevator_defend_start", "flag_tunnels_elevator_complete");
}

function function_939fd07a8de101e3(wait_for_flag, var_68b32a8bafee7061, var_8ca41b55798ec649 = 256) {
  level endon(#"game_ended");

  if(isDefined(var_68b32a8bafee7061)) {
    if(level utility::flag(var_68b32a8bafee7061)) {
      return;
    }

    level endon(var_68b32a8bafee7061);
  }

  if(isDefined(wait_for_flag)) {
    level utility::flag_wait(wait_for_flag);
  }

  while(true) {
    var_b6081b1b6ba5e8b5 = distance2d(self.origin, level.var_15c4a9d287f0b17f.origin);

    if(var_b6081b1b6ba5e8b5 < level.var_15c4a9d287f0b17f.radius + var_8ca41b55798ec649) {
      break;
    }

    wait randomfloatrange(1, 3);
  }

  self scriptabledodamage(100000);
}

function function_816d8aa43719bb15() {
  level endon(#"game_ended");
  var_576b719878bde16f = namespace_3e6626bdf8d0fbba::get_scriptable("e_tunnels_elevator_interact");
  interaction::function_2558ae94964fd952(var_576b719878bde16f, &function_6adf398d9be1a9bc);
  var_576b719878bde16f thread namespace_3e6626bdf8d0fbba::function_48742f1029c7bf98();
  var_576b719878bde16f waittill(#"hash_4c716b77ce298990");
  level utility::flag_set("flag_tunnels_elevator_interact");
  level thread utility::flag_set_delayed("flag_tunnels_elevator_screen_02_start", 3);
  waitframe();
  level utility::flag_wait("flag_tunnels_elevator_gate_top_open");
  var_576b719878bde16f utility::function_7c10ea82c1e305b8("base", "console_on");
  var_576b719878bde16f thread namespace_3e6626bdf8d0fbba::function_5e8819aede1d0d5();
}

function private function_6adf398d9be1a9bc(player) {
  thread function_632df3d73561a0ed(player);
}

function function_632df3d73561a0ed(player) {
  player namespace_3e6626bdf8d0fbba::function_bee9a4fd918f536d(self);
  utility::function_7c10ea82c1e305b8("base", "console_waiting");
  wait 0.5;
  self notify(#"hash_4c716b77ce298990");
  thread namespace_3e6626bdf8d0fbba::function_bfd9527bf6fdca81(1);
}

function function_ceccb3b611a81b6f(flag_endon) {
  level endon(#"game_ended", flag_endon);
  scalemax = 0.12;
  scalemid = 0.085;
  scalemin = 0.015;
  duration = 0.05;
  var_580574f0db8788d7 = 600;
  var_a11371b365e79f0b = 1200;
  var_7ce6f6496ccb5f95 = 2400;
  count = 0;
  interval = 30;

  while(!level utility::flag(flag_endon)) {
    earthquakeadvanced(scalemax, scalemid, scalemin, duration, self.origin, var_580574f0db8788d7, var_a11371b365e79f0b, var_7ce6f6496ccb5f95);
    count++;

    if(count >= interval) {
      playrumbleonposition("damage_light", self.origin);
      count = 0;
    }

    wait 0.05;
  }
}

function function_1ee6a6f459caeeca() {
  level endon(#"game_ended");
  var_b2f8e5c576d3e25f = getnodearray("nd_tunnels_elevator_enter_traversal", #script_noteworthy);

  if(var_b2f8e5c576d3e25f.size == 0) {
    return;
  }

  foreach(node in var_b2f8e5c576d3e25f) {
    node disconnectnode();
  }

  level utility::flag_wait("flag_tunnels_elevator_descend_progress_02");

  foreach(node in var_b2f8e5c576d3e25f) {
    node connectnode();
  }
}

function function_9f0b77c65bbda685() {
  level endon(#"game_ended");
  level namespace_111eb8cee3707891::function_86ebf122bc776db5();
  level utility::flag_wait("flag_tunnels_elevator_screen_02_stop");

  if(!isDefined(level.var_15c4a9d287f0b17f)) {
    level.var_15c4a9d287f0b17f = namespace_111eb8cee3707891::function_47e86714392d46b4("s_tunnels_mine_adz_01", 320);
    level.var_15c4a9d287f0b17f thread namespace_111eb8cee3707891::function_f0f0de6800121e38("flag_tunnels_pit_complete", level.var_15c4a9d287f0b17f.var_e57a27720b8d6564);
  }

  level utility::flag_wait("flag_tunnels_elevator_defend_start");
  level thread function_36baeb39b0246b09();
  level.var_15c4a9d287f0b17f thread namespace_111eb8cee3707891::function_f94c18166de9f51d("s_tunnels_mine_adz_01", undefined, 1400, 105);
  level utility::flag_wait("flag_tunnels_elevator_descend_start");
  var_1c41314a8b74e188 = 1400 - level.var_15c4a9d287f0b17f.radius;
  var_9e83f25934a9183f = 60 - var_1c41314a8b74e188 * 0.01;
  level.var_15c4a9d287f0b17f thread namespace_111eb8cee3707891::function_f94c18166de9f51d("s_tunnels_mine_adz_01", undefined, 3000, var_9e83f25934a9183f);
}

function function_36baeb39b0246b09() {
  var_c771649217bdeb43 = utility::getStruct("scene_tunnels_elevator_zombie_01", "targetname");
  wait 1;
  var_64250342fb4fe6a6 = utility::spawn_tag_origin();
  var_64250342fb4fe6a6.origin = var_c771649217bdeb43.origin;
  var_64250342fb4fe6a6.angles = var_c771649217bdeb43.angles;
  var_64250342fb4fe6a6 show();
  waitframe();
  playFXOnTag(utility::getfx("vfx_cradle_burst"), var_64250342fb4fe6a6, "tag_origin");
  earthquake(0.25, 1, var_c771649217bdeb43.origin, 1000);
  playrumbleonposition("artillery_rumble_light", var_c771649217bdeb43.origin);
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("medium", 3, undefined, level.players);
  level utility::flag_wait("flag_tunnels_elevator_complete");
  var_64250342fb4fe6a6 delete();
}

function function_5ca44e817f31f6c8() {
  activity_instance = self;
  level utility::flag_wait("flag_tunnels_elevator_interact");
  n_start_time = gettime();
  level utility::flag_wait("flag_tunnels_elevator_defend_start");
  wait 10;
  level utility::flag_set("flag_tunnels_elevator_ambush_start");
  var_e8c172d5738dfbb9 = 60 - utility::function_6f5d2e1f1ff70482(gettime() - n_start_time);
  var_c771649217bdeb43 = utility::getStruct("scene_tunnels_elevator_zombie_01", "targetname");
  var_c771649217bdeb43 namespace_3e6626bdf8d0fbba::function_7240d161be9ac7b4(activity_instance, "flag_tunnels_elevator_descend_start");
  var_c771649217bdeb43 scene::add_spawn_function(&function_49dac5068aeec5c9, "_object_all_");
  var_c771649217bdeb43 thread namespace_3e6626bdf8d0fbba::function_d4c8d9645e7b9d92("flag_tunnels_elevator_descend_start");
  level thread namespace_b109f7cb70e0649d::function_55b6201062a883e4("scriptable_tunnels_hub_gate_01");
  waitframe();
  var_c771649217bdeb43 thread scene::play(undefined, "enter");
  var_45f484b460853312 = activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("enc_vol_tunnels_elevator_zombie_flood_01", &function_4699858bc9b24c71, 1, "flag_tunnels_elevator_complete");
  ai_spawn_director::function_c99d360d62c49a9c(var_45f484b460853312, &function_26331ee33c0f933c);
  ai_spawn_director::function_53289c032f506bb1(var_45f484b460853312, &function_f8004ca7e67c4daa);
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(a_players.size < 3 || level.is_squad_size_small) {
    var_703793b2d3af7fed = 5;
    var_4bb30e8455c5f638 = 2;
  } else {
    var_703793b2d3af7fed = 8;
    var_4bb30e8455c5f638 = 1;
  }

  function_bbd192652d1a9e18(var_45f484b460853312, var_703793b2d3af7fed);
  function_a748fd0f51127844(var_45f484b460853312, var_4bb30e8455c5f638);
  wait clamp(var_e8c172d5738dfbb9 * 0.3, 8, 12);
  level thread namespace_b109f7cb70e0649d::function_55b6201062a883e4("scriptable_tunnels_hub_gate_02");
  waitframe();
  var_45f483b4608530df = activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("enc_vol_tunnels_elevator_zombie_flood_02", &function_4699858bc9b24c71, 0, "flag_tunnels_elevator_complete");
  ai_spawn_director::function_c99d360d62c49a9c(var_45f483b4608530df, &function_26331ee33c0f933c);
  ai_spawn_director::function_53289c032f506bb1(var_45f483b4608530df, &function_f8004ca7e67c4daa);
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(a_players.size < 3 || level.is_squad_size_small) {
    var_703793b2d3af7fed = 3;
    var_750c21171a7d778e = 1;
    var_4bb30e8455c5f638 = 2;
  } else {
    var_703793b2d3af7fed = 5;
    var_750c21171a7d778e = 2;
    var_4bb30e8455c5f638 = 1;
  }

  function_bbd192652d1a9e18(var_45f483b4608530df, var_703793b2d3af7fed);
  function_a748fd0f51127844(var_45f483b4608530df, var_4bb30e8455c5f638);
  waitframe();
  var_b5331f7c92e475f9 = activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("enc_vol_tunnels_elevator_vermin_flood_01", &function_4699858bc9b24c71, 0, "flag_tunnels_elevator_complete");
  ai_spawn_director::function_c99d360d62c49a9c(var_b5331f7c92e475f9, &function_26331ee33c0f933c);
  ai_spawn_director::function_53289c032f506bb1(var_b5331f7c92e475f9, &function_f8004ca7e67c4daa);
  function_bbd192652d1a9e18(var_b5331f7c92e475f9, var_750c21171a7d778e);
  function_a748fd0f51127844(var_b5331f7c92e475f9, var_4bb30e8455c5f638 * 2);
  waitframe();
  var_b5331c7c92e46f60 = activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("enc_vol_tunnels_elevator_vermin_flood_02", &function_4699858bc9b24c71, 0, "flag_tunnels_elevator_complete");
  ai_spawn_director::function_c99d360d62c49a9c(var_b5331c7c92e46f60, &function_26331ee33c0f933c);
  ai_spawn_director::function_53289c032f506bb1(var_b5331c7c92e46f60, &function_f8004ca7e67c4daa);
  function_bbd192652d1a9e18(var_b5331c7c92e46f60, var_750c21171a7d778e);
  function_a748fd0f51127844(var_b5331c7c92e46f60, var_4bb30e8455c5f638 * 2);
  wait clamp(var_e8c172d5738dfbb9 * 0.4, 10, 15);
  var_45f482b460852eac = activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("enc_vol_tunnels_elevator_zombie_flood_03", &function_4699858bc9b24c71, 1, "flag_tunnels_elevator_complete");
  ai_spawn_director::function_c99d360d62c49a9c(var_45f482b460852eac, &function_26331ee33c0f933c);
  ai_spawn_director::function_53289c032f506bb1(var_45f482b460852eac, &function_f8004ca7e67c4daa);
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(a_players.size < 3 || level.is_squad_size_small) {
    var_703793b2d3af7fed = 3;
    var_750c21171a7d778e = 1;
    var_4bb30e8455c5f638 = 2;
  } else {
    var_703793b2d3af7fed = 5;
    var_750c21171a7d778e = 2;
    var_4bb30e8455c5f638 = 1;
  }

  function_bbd192652d1a9e18(var_45f482b460852eac, var_703793b2d3af7fed);
  function_a748fd0f51127844(var_45f482b460852eac, var_4bb30e8455c5f638);
  waitframe();
  var_b5331d7c92e47193 = activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("enc_vol_tunnels_elevator_vermin_flood_03", &function_4699858bc9b24c71, 0, "flag_tunnels_elevator_complete");
  ai_spawn_director::function_c99d360d62c49a9c(var_b5331d7c92e47193, &function_26331ee33c0f933c);
  ai_spawn_director::function_53289c032f506bb1(var_b5331d7c92e47193, &function_f8004ca7e67c4daa);
  function_bbd192652d1a9e18(var_b5331d7c92e47193, var_750c21171a7d778e);
  function_a748fd0f51127844(var_b5331d7c92e47193, var_4bb30e8455c5f638 * 2);
  utility::flag_wait("flag_tunnels_elevator_ascend_end");
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(a_players.size < 3 || level.is_squad_size_small) {
    var_703793b2d3af7fed = 3;
    var_6e873e1a5c46fc8f = 1;
  } else {
    var_703793b2d3af7fed = 5;
    var_6e873e1a5c46fc8f = 2;
  }

  function_bbd192652d1a9e18(var_b5331f7c92e475f9, var_6e873e1a5c46fc8f);
  function_bbd192652d1a9e18(var_45f484b460853312, var_703793b2d3af7fed);
  function_bbd192652d1a9e18(var_45f482b460852eac, var_703793b2d3af7fed);
  utility::flag_wait("flag_trig_tunnels_elevator_enter");
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(a_players.size < 3 || level.is_squad_size_small) {
    var_703793b2d3af7fed = 2;
  } else {
    var_703793b2d3af7fed = 3;
  }

  function_bbd192652d1a9e18(var_b5331c7c92e46f60, var_703793b2d3af7fed);
  function_bbd192652d1a9e18(var_45f483b4608530df, var_703793b2d3af7fed);
  function_bbd192652d1a9e18(var_b5331d7c92e47193, var_703793b2d3af7fed);
}

function function_49dac5068aeec5c9() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  scene_struct = self.sceneobjectdata.sceneroot;
  scene_struct namespace_3e6626bdf8d0fbba::function_d65cdd8f6bd452b(self);
  self.team = "team_two_hundred";

  if(utility::percent_chance(75)) {
    move_speed = "run";
  } else {
    move_speed = "walk";
  }

  val::set("zombie_elevator", "allow_unreachable_attack", 0);
  zombie_utils::function_a8ce00e0448cb6f0(move_speed, "elevator_defend", 25);
  level utility::flag_wait("flag_tunnels_elevator_descend_end");
  trig = getnoentvolumearray("trig_tunnels_elevator_ai_check", #targetname)[0];

  if(utility::ent_flag("adz_active") || isDefined(trig) && self istouching(trig)) {
    namespace_b76ff2659823e89d::function_61b75f09c6601780();
    namespace_3e6626bdf8d0fbba::function_6db88e9571f4e393();
    return;
  }

  namespace_3e6626bdf8d0fbba::ai_nerf();
  thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
}

function function_4699858bc9b24c71(request_id, data, agent, ai_data) {
  agent endon(#"death");

  if(!isDefined(data)) {
    data = 0;
  }

  agent zombie_utils::function_dfae6a5bd222c586(&namespace_3e6626bdf8d0fbba::function_6fd9eb6c8ad80bbc);
  agent namespace_3e6626bdf8d0fbba::function_54a189c04c75a149(1, 2048);
  player_target = namespace_3e6626bdf8d0fbba::function_1ff93f2b1149dd76(agent.origin, 1024, 0);

  if(isDefined(player_target)) {
    agent zombie_utils::function_943c4490a2b966c8(player_target);
  }

  if(agent.subclass == "zombie_vermin") {
    agent namespace_1a55dd543f5bbf43::function_85b354b1fada24eb();
    agent function_786bb6aa1b76c7ee("can_ranged_attack", 0);
    agent function_786bb6aa1b76c7ee("wallCrawlRangedAttackRange", 1);
    agent.var_720018aa0a425283 = 0;
    agent.var_61f7cb9d1effbf0a = 0;
    agent zombie_utils::function_a8ce00e0448cb6f0("walk", "elevator_defend", 25);
    level utility::flag_wait("flag_tunnels_elevator_descend_progress_02");
    s_attractor = utility::getStruct("s_tunnels_elevator_exit_attractor", "targetname");

    if(!isDefined(s_attractor)) {
      s_attractor = utility::getStruct("s_obj_tunnels_elevator_exit", "targetname");
    }

    agent zombie_attractor_manager::function_7eb1aaa8bc7cc15(s_attractor, 3);
    level utility::flag_wait("flag_tunnels_elevator_descend_end");
    agent zombie_attractor_manager::function_dcfb4c31f1d97cd2(s_attractor);
  } else if(agent.subclass == "zombie_base_armored_heavy") {
    agent val::set("zombie_elevator", "allow_unreachable_attack", 0);
    move_speed = "walk";
  } else {
    agent val::set("zombie_elevator", "allow_unreachable_attack", 0);

    if(data && utility::percent_chance(25)) {
      move_speed = "run";
    } else {
      move_speed = "walk";
    }
  }

  agent zombie_utils::function_a8ce00e0448cb6f0(move_speed, "elevator_defend", 25);
  level utility::flag_wait("flag_tunnels_elevator_descend_end");
  trig = getnoentvolumearray("trig_tunnels_elevator_ai_check", #targetname)[0];

  if(agent utility::ent_flag("adz_active") || isDefined(trig) && agent istouching(trig)) {
    wait randomfloatrange(1, 3);
    agent namespace_b76ff2659823e89d::function_61b75f09c6601780();
    agent namespace_3e6626bdf8d0fbba::function_6db88e9571f4e393();
    return;
  }

  agent namespace_3e6626bdf8d0fbba::ai_nerf();
  agent thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
}

function function_26331ee33c0f933c(requestid, userdata) {
  return true;
}

function function_f8004ca7e67c4daa(requestid, userdata) {
  if(level utility::flag("flag_tunnels_elevator_descend_start")) {
    return true;
  }

  return false;
}

function function_ee0e6351ffb93f97() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level utility::flag_wait("flag_tunnels_elevator_descend_progress_01");
  var_53131558421e7435 = namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("enc_vol_tunnels_elevator_zombie_01", &function_1f9300f2599dcd75, undefined, "flag_tunnels_elevator_complete");
  level utility::flag_wait("flag_tunnels_elevator_descend_progress_02");
  utility::flag_set("flag_tunnels_elevator_vermin_chase_begin");
  var_53131258421e6d9c = namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("enc_vol_tunnels_elevator_zombie_02", &function_1f9300f2599dcd75, undefined, "flag_tunnels_elevator_complete");
  level utility::flag_wait("flag_tunnels_elevator_descend_progress_03");
  var_53131358421e6fcf = namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("enc_vol_tunnels_elevator_zombie_03", &function_1f9300f2599dcd75, undefined, "flag_tunnels_elevator_complete");
  level utility::flag_wait("flag_tunnels_elevator_descend_progress_04");
  var_53131058421e6936 = namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("enc_vol_tunnels_elevator_zombie_04", &function_1f9300f2599dcd75, undefined, "flag_tunnels_elevator_complete");
  level utility::flag_wait("flag_tunnels_elevator_descend_progress_05");
  var_53131158421e6b69 = namespace_3e6626bdf8d0fbba::function_51e3aaef58423855("enc_vol_tunnels_elevator_zombie_05", &function_1f9300f2599dcd75, undefined, "flag_tunnels_elevator_complete");
}

function function_1f9300f2599dcd75(request_id, data, agent, ai_data) {
  agent endon(#"death");
  agent thread function_1e0b38f5bf52a244();
  agent thread function_34758aa46cd808ec();
  agent zombie_utils::function_dfae6a5bd222c586(&namespace_3e6626bdf8d0fbba::function_6fd9eb6c8ad80bbc);
  agent namespace_3e6626bdf8d0fbba::function_54a189c04c75a149(1, 2048);
  agent zombie_utils::function_a8ce00e0448cb6f0("walk", "elevator_chase", 25);
  level utility::flag_wait("flag_tunnels_elevator_descend_end");
  trig = getnoentvolumearray("trig_tunnels_elevator_ai_check", #targetname)[0];

  if(agent utility::ent_flag("adz_active") || isDefined(trig) && agent istouching(trig) && utility::cointoss()) {
    wait randomfloatrange(1, 3);
    agent namespace_b76ff2659823e89d::function_61b75f09c6601780();
    agent namespace_3e6626bdf8d0fbba::function_6db88e9571f4e393();
    return;
  }

  agent namespace_3e6626bdf8d0fbba::ai_nerf();
  agent thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(768, 2048);
}

function function_1e0b38f5bf52a244() {
  self endon(#"death");
  self.var_7f8ab9bb9f4957fc = &namespace_3e6626bdf8d0fbba::function_938edcc75e2bb90f;
  namespace_1a55dd543f5bbf43::function_f767340ef0691f12(randomintrange(600, 800));
  var_ca762e8e1af4044f = 6;
  a_players = ob_story_mission_utils::function_5d03384bb6625b2e();

  if(a_players.size > 2) {
    var_ca762e8e1af4044f = 9;
  }

  namespace_1a55dd543f5bbf43::function_fba2da16d6f649b9(var_ca762e8e1af4044f);
  self._blackboard.var_d751dec818290f98 = 1;
  namespace_1a55dd543f5bbf43::function_85b354b1fada24eb();
  wait randomfloatrange(1, 9);

  if(!level utility::flag("flag_tunnels_elevator_descend_progress_05")) {
    namespace_1a55dd543f5bbf43::function_cb2386722e58be36();
    utility::waittill_any_ents(level, "flag_tunnels_elevator_descend_progress_05", self, "launch_grenade_start");
    namespace_1a55dd543f5bbf43::function_85b354b1fada24eb();
  }
}

function function_34758aa46cd808ec() {
  self endon(#"death");

  if(isDefined(self.directorspawndata.target)) {
    s_attractor = utility::getStruct(self.directorspawndata.target, "targetname");
  } else {
    s_attractor = utility::getStruct("s_tunnels_elevator_exit_attractor", "targetname");

    if(!isDefined(s_attractor)) {
      s_attractor = utility::getStruct("s_obj_tunnels_elevator_exit", "targetname");
    }
  }

  zombie_attractor_manager::function_7eb1aaa8bc7cc15(s_attractor, 3);
  zombie_utils::function_a8ce00e0448cb6f0("walk", "elevator_chase", 25);
  var_a94f4e0bb0688cba = 0;
  var_1a9df1839526f3d8 = squared(160);
  var_b1ecfd964eadc9a3 = squared(480);

  while(!level utility::flag("flag_tunnels_elevator_descend_end")) {
    if(!isDefined(level.var_171cf08a88a2d70)) {
      wait 1;
      continue;
    }

    if(isDefined(level.var_171cf08a88a2d70)) {
      dist_sq = distancesquared(self.origin, level.var_171cf08a88a2d70.origin);
    } else {
      dist_sq = 0;
    }

    if(dist_sq < var_1a9df1839526f3d8) {
      zombie_stun::stun_ai(1);
    } else if(var_a94f4e0bb0688cba && dist_sq <= var_b1ecfd964eadc9a3) {
      zombie_utils::function_a8ce00e0448cb6f0("walk", "elevator_chase", 25);
      var_a94f4e0bb0688cba = 0;
    } else if(!var_a94f4e0bb0688cba && dist_sq > var_b1ecfd964eadc9a3) {
      zombie_utils::function_a8ce00e0448cb6f0("run", "elevator_chase", 25);
      var_a94f4e0bb0688cba = 1;
    }

    wait 1;
  }

  zombie_attractor_manager::function_dcfb4c31f1d97cd2(s_attractor);
  zombie_utils::function_a8ce00e0448cb6f0("run", "elevator_chase", 25);
}

function function_1f165afea0ebacd7(trig_targetname, flag_endon) {
  activity_instance = self;

  if(isDefined(flag_endon)) {
    if(level utility::flag(flag_endon)) {
      return;
    }
  }

  var_e8a7038c985f5b9b = getnoentvolumearray(trig_targetname, #targetname);

  if(var_e8a7038c985f5b9b.size == 0) {
    return;
  }

  foreach(trig in var_e8a7038c985f5b9b) {
    activity_instance thread function_1e198acbc5d29f21(trig, flag_endon);
  }
}

function private function_1e198acbc5d29f21(trig, flag_endon) {
  level endon(#"game_ended", flag_endon);

  if(isDefined(flag_endon)) {
    level endon(flag_endon);
  }

  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  while(true) {
    trig waittill(#"trigger", data);

    if(isagent(data) && data.type == "zombie") {
      break;
    }
  }

  if(isDefined(data)) {
    data namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(64, 512, 0.766, 0);
  }
}

function function_f396bb96c222c46a() {}

function function_177236bdf48d2aa1(var_428e318c1cb6d290) {
  var_12dad7deb9f58051 = getEnt(var_428e318c1cb6d290, #targetname);
  var_f971c088b21579e9[0] = var_12dad7deb9f58051;
  var_caa7aa2029afcc8b = var_12dad7deb9f58051 utility::get_linked_ents();
  var_12dad7deb9f58051.var_caa7aa2029afcc8b = var_caa7aa2029afcc8b;

  if(var_12dad7deb9f58051.var_caa7aa2029afcc8b.size > 0) {
    foreach(var_2b5727cebe7681b7 in var_12dad7deb9f58051.var_caa7aa2029afcc8b) {
      if(var_2b5727cebe7681b7.targetname == "e_elevator_gate_top_clip_left") {
        var_12dad7deb9f58051.var_c1c77c12d5d8b432 = var_2b5727cebe7681b7;
      } else {
        var_12dad7deb9f58051.var_c9213a1047e603ff = var_2b5727cebe7681b7;
      }

      if(var_2b5727cebe7681b7.spawnflags == 1) {
        var_2b5727cebe7681b7 disconnectPaths();
      }
    }
  }

  return var_12dad7deb9f58051;
}

function elevator_gate_open(var_93dadeaaaa387a45) {
  thread namespace_9ab9a6b7a34223f8::function_e00d321a9acc907e();
  self setscriptablepartstate("main", "open_fast");
  thread function_701de1d1c6839fa0();
  wait 3;
  self notify(#"hash_b5a0a553e82a4f9b");

  foreach(var_2b5727cebe7681b7 in self.var_caa7aa2029afcc8b) {
    if(var_2b5727cebe7681b7.spawnflags == 1) {
      var_2b5727cebe7681b7 connectpaths();
    }
  }

  if(isDefined(var_93dadeaaaa387a45)) {
    level utility::flag_set(var_93dadeaaaa387a45);
  }
}

function function_701de1d1c6839fa0() {
  level endon(#"game_ended");
  self endon(#"hash_b5a0a553e82a4f9b");

  while(true) {
    var_83de125d2322df58 = self gettagorigin("tag_doorL");
    var_2e57909878d40ef6 = self gettagorigin("tag_doorR");
    self.var_c1c77c12d5d8b432 moveTo(var_83de125d2322df58, 0.05, 0, 0);
    self.var_c9213a1047e603ff moveTo(var_2e57909878d40ef6, 0.05, 0, 0);
    wait 0.05;
  }
}

function function_7bd8d0008eb849e8() {}

function function_b5fce9a7cab4ccfa(var_9803446b9eb33bcb, var_b60496d5b429ae0f, var_7fcba6e223add0a4, var_7f8ec9e7b2336144 = 1) {
  var_710ca6e88772b224 = getEnt(var_9803446b9eb33bcb, #targetname);
  var_710ca6e88772b224 markkeyframedmover();
  var_710ca6e88772b224 forcenetfieldhighlod(1);
  var_710ca6e88772b224 setmoveroptimized(1);
  var_710ca6e88772b224 setmoverantilagged(1);
  var_710ca6e88772b224.var_42d38493cbcda983 = var_710ca6e88772b224 utility::get_linked_ents();
  var_710ca6e88772b224.var_cef075f2eb2cbbb3 = [];
  var_710ca6e88772b224.var_cef076f2eb2cbde6 = [];
  var_710ca6e88772b224.var_184e95abe8402705 = [];
  var_710ca6e88772b224.var_184e92abe840206c = [];
  var_710ca6e88772b224.var_184e93abe840229f = [];

  foreach(ent in var_710ca6e88772b224.var_42d38493cbcda983) {
    ent markkeyframedmover();
    ent forcenetfieldhighlod(1);
    ent setmoveroptimized(1);
    ent setmoverantilagged(1);
    ent linkTo(var_710ca6e88772b224);

    if(isDefined(ent.script_noteworthy)) {
      switch (ent.script_noteworthy) {
        case #"hash_76acbbbc96561b2c":
          var_710ca6e88772b224.var_c801284678444046 = ent;
          break;
        case #"hash_80a1d711fe28f26a":
          var_710ca6e88772b224.var_912540f23303b4c8 = ent;
          break;
        case #"hash_7ffc4525bd08707b":
          var_710ca6e88772b224.var_25250e7bf49de491 = ent;
          break;
        case #"hash_5e33df341577cafd":
          var_710ca6e88772b224.var_76cb31b16cd3f33d = ent;
          break;
        case #"hash_f60c21bc76c76f69":
          var_710ca6e88772b224.var_e4d03e47e0211e6b = ent;
          break;
        case #"hash_2278cbb46541d635":
          var_710ca6e88772b224.var_cef075f2eb2cbbb3 = arraycombineunique(var_710ca6e88772b224.var_cef075f2eb2cbbb3, [ent]);
          ent setModel(%"lighting_fixtures_security_lamp_withcage_01_small_emissive_off");
          break;
        case #"hash_2278c8b46541d17c":
          var_710ca6e88772b224.var_cef076f2eb2cbde6 = arraycombineunique(var_710ca6e88772b224.var_cef076f2eb2cbde6, [ent]);
          ent setModel(%"lighting_fixtures_security_lamp_withcage_01_small_emissive_off");
          break;
        case #"hash_f4a148d3fff493db":
          var_710ca6e88772b224.var_184e95abe8402705 = arraycombineunique(var_710ca6e88772b224.var_184e95abe8402705, [ent]);
          ent setModel(%"lighting_fixtures_security_lamp_withcage_01_small_emissive_off");
          break;
        case #"hash_f4a149d3fff4956e":
          var_710ca6e88772b224.var_184e92abe840206c = arraycombineunique(var_710ca6e88772b224.var_184e92abe840206c, [ent]);
          ent setModel(%"lighting_fixtures_security_lamp_withcage_01_small_emissive_off");
          break;
        case #"hash_f4a14ad3fff49701":
          var_710ca6e88772b224.var_184e93abe840229f = arraycombineunique(var_710ca6e88772b224.var_184e93abe840229f, [ent]);
          ent setModel(%"lighting_fixtures_security_lamp_withcage_01_small_emissive_off");
          break;
        case #"hash_1cbdfe6b218268c8":
          var_710ca6e88772b224.var_944282d27fd4c35d = ent;
          break;
        case #"hash_6aae058f0504f57d":
          var_710ca6e88772b224.var_12fa45541db4f8e6 = ent;
          var_710ca6e88772b224.var_12fa45541db4f8e6.moverdoesnotkill = 1;
          var_710ca6e88772b224.var_12fa45541db4f8e6.carriabletype = 1;
          break;
        default:
          break;
      }
    }
  }

  waitframe();
  var_710ca6e88772b224.var_ef5669bc916c8697 = undefined;

  if(var_7f8ec9e7b2336144) {
    var_2480afd9e56f4ac = getEntArray("light_spot_elevator", #script_noteworthy);

    if(var_2480afd9e56f4ac.size > 0) {
      foreach(light in var_2480afd9e56f4ac) {
        light linkTo(var_710ca6e88772b224);
        light.og_intensity = light getlightintensity();
        light setlightintensity(0);
      }

      var_710ca6e88772b224.var_ef5669bc916c8697 = var_2480afd9e56f4ac;
    }
  }

  waitframe();
  level thread ob_story_mission_utils::function_fe3c20270b6e910a(var_9803446b9eb33bcb);

  if(isDefined(var_b60496d5b429ae0f)) {
    var_710ca6e88772b224 thread function_2e75882ee0b5bad4(var_b60496d5b429ae0f);
  }

  return var_710ca6e88772b224;
}

function function_2e75882ee0b5bad4(var_b60496d5b429ae0f) {
  var_710ca6e88772b224 = self;
  var_710ca6e88772b224 endon(#"death");
  level endon(#"game_ended");
  level utility::flag_wait(var_b60496d5b429ae0f);

  if(var_710ca6e88772b224.var_42d38493cbcda983.size > 0) {
    foreach(ent in var_710ca6e88772b224.var_42d38493cbcda983) {
      if(ent islinked()) {
        ent unlink();
      }

      waitframe();
      ent delete();
      waitframe();
    }
  }

  waitframe();

  if(var_710ca6e88772b224.var_ef5669bc916c8697.size > 0) {
    foreach(light in var_710ca6e88772b224.var_ef5669bc916c8697) {
      if(light islinked()) {
        light unlink();
      }

      waitframe();
      light delete();
      waitframe();
    }
  }

  waitframe();
  var_710ca6e88772b224 delete();
}

function function_9d55074c7658e494(var_19f3679eca6c36ca = 1) {
  if(var_19f3679eca6c36ca) {
    self.var_12fa45541db4f8e6 dockmovingplatform(undefined);
    return;
  }

  self.var_12fa45541db4f8e6 undockmovingplatform(1);
}

function function_53da1d9630573878(var_cc15b6ee7aab5324) {
  if(isDefined(self.var_ef5669bc916c8697)) {
    var_927c8d27ffb4d641 = [];
    var_b6b14831cc18d2d = [];
    var_4db10c0519a9fdfa = [];
    var_cdcc8eee9d6c61ce = [];

    switch (var_cc15b6ee7aab5324) {
      case #"hash_da20441dfec451e7":
        var_927c8d27ffb4d641 = ["light_elevator_ascent", "light_elevator_always_on"];
        var_b6b14831cc18d2d = ["light_elevator_ascent_end", "light_elevator_descent", "light_elevator_descent_end", "light_elevator_descent_fill"];
        var_4db10c0519a9fdfa = arraycombine(self.var_cef075f2eb2cbbb3, self.var_184e92abe840206c);
        var_cdcc8eee9d6c61ce = arraycombine(self.var_cef076f2eb2cbde6, self.var_184e95abe8402705);
        break;
      case #"hash_445fce3cb7727e6d":
        var_927c8d27ffb4d641 = ["light_elevator_ascent_end", "light_elevator_descent_end"];
        var_b6b14831cc18d2d = ["light_elevator_ascent", "light_elevator_descent", "light_elevator_descent_fill"];
        var_4db10c0519a9fdfa = arraycombine(self.var_cef076f2eb2cbde6, self.var_184e93abe840229f);
        var_cdcc8eee9d6c61ce = arraycombine(self.var_184e95abe8402705, self.var_cef075f2eb2cbbb3);
        break;
      case #"hash_93f4f75f735ba015":
        var_927c8d27ffb4d641 = ["light_elevator_descent", "light_elevator_ascent_end", "light_elevator_descent_fill"];
        var_b6b14831cc18d2d = ["light_elevator_ascent", "light_elevator_descent_end"];
        var_4db10c0519a9fdfa = arraycombine(self.var_cef076f2eb2cbde6, self.var_184e93abe840229f);
        var_cdcc8eee9d6c61ce = arraycombine(self.var_184e95abe8402705, self.var_cef075f2eb2cbbb3);
        break;
      case #"hash_8110b9bea9194a1b":
        var_927c8d27ffb4d641 = ["light_elevator_descent", "light_elevator_descent_end", "light_elevator_descent_fill"];
        var_b6b14831cc18d2d = ["light_elevator_ascent", "light_elevator_ascent_end"];
        var_4db10c0519a9fdfa = self.var_cef076f2eb2cbde6;
        var_cdcc8eee9d6c61ce = arraycombine(self.var_184e95abe8402705, self.var_cef075f2eb2cbbb3, self.var_184e93abe840229f);
        break;
      default:
        break;
    }

    foreach(model in var_cdcc8eee9d6c61ce) {
      model setModel(%"lighting_fixtures_security_lamp_withcage_01_small_emissive_off");
    }

    foreach(light in self.var_ef5669bc916c8697) {
      if(arraycontains(var_b6b14831cc18d2d, light.targetname)) {
        if(!isDefined(light.og_intensity) && light getlightintensity() > 0) {
          light.og_intensity = light getlightintensity();
        }

        light setlightintensity(0);
      }
    }

    wait 1;

    foreach(model in var_4db10c0519a9fdfa) {
      model setModel(%"on_gemini::lighting_fixtures_security_lamp_withcage_01_small_emissive_warm");
    }

    foreach(light in self.var_ef5669bc916c8697) {
      if(arraycontains(var_927c8d27ffb4d641, light.targetname)) {
        if(var_cc15b6ee7aab5324 == "descent" && light.targetname == "light_elevator_descent_fill") {
          thread function_b9ecb83dd5589ee2(light);
          continue;
        }

        if(isDefined(light.og_intensity)) {
          light setlightintensity(light.og_intensity);
          continue;
        }

        light setlightintensity(1);
      }
    }
  }
}

function function_b9ecb83dd5589ee2(light) {
  wait 5;

  if(isDefined(light.og_intensity)) {
    end_intensity = light.og_intensity;
  } else {
    end_intensity = 1;
  }

  light lighting::function_a6b7ccf4c5f2d94a(5, end_intensity);
}

function function_319a23379572a316(var_9daa75ceedb0b411, var_ae740a76f0c8ef99 = 1, var_7fcba6e223add0a4 = 1) {
  if(var_9daa75ceedb0b411 == "enter") {
    var_12dad7deb9f58051 = self.var_c801284678444046;
    var_b8b2422fc17decc0 = self.var_25250e7bf49de491;
    var_b92c333e1cbede3c = self.var_76cb31b16cd3f33d;
  } else {
    var_12dad7deb9f58051 = self.var_912540f23303b4c8;
    var_b92c333e1cbede3c = self.var_e4d03e47e0211e6b;
  }

  var_b6081b1b6ba5e8b5 = 52;

  if(var_7fcba6e223add0a4) {
    var_b6081b1b6ba5e8b5 = 80;
  }

  if(!isDefined(var_12dad7deb9f58051.trig)) {
    var_12dad7deb9f58051.trig = getnoentvolumearray("trig_tunnels_elevator_entrance_gate", #targetname)[0];
  }

  if(isDefined(var_b92c333e1cbede3c) && isDefined(var_12dad7deb9f58051)) {
    if(var_ae740a76f0c8ef99) {
      if(!var_12dad7deb9f58051 utility::ent_flag("elevator_gate_open")) {
        var_12dad7deb9f58051.var_e1adedc4a4a5146d = createnavbadplacebybounds(var_12dad7deb9f58051.trig.origin, (88, 36, 80), (0, 0, 0));
        var_12dad7deb9f58051 unlink();
        waitframe();
        var_1d016b4edfbc212a = var_12dad7deb9f58051.origin + utility::flat_origin(anglesToForward(var_12dad7deb9f58051.angles) * var_b6081b1b6ba5e8b5);
        var_12dad7deb9f58051 moveTo(var_1d016b4edfbc212a, 0.8, 0.2, 0.2);
        var_12dad7deb9f58051 thread namespace_9ab9a6b7a34223f8::function_3699c6ca13116af3();
        wait 1;
        var_12dad7deb9f58051 linkTo(self);

        if(var_b92c333e1cbede3c.spawnflags == 1) {
          var_b92c333e1cbede3c connectpaths();
        }

        var_b92c333e1cbede3c notsolid();

        if(isDefined(var_b8b2422fc17decc0)) {
          var_b8b2422fc17decc0 notsolid();
        }

        var_12dad7deb9f58051 utility::ent_flag_set("elevator_gate_open");
      }

      return;
    }

    if(var_12dad7deb9f58051 utility::ent_flag("elevator_gate_open")) {
      var_12dad7deb9f58051 unlink();
      var_12dad7deb9f58051 thread function_da6298fbb0c78a01();
      waitframe();
      var_1d016b4edfbc212a = var_12dad7deb9f58051.origin - utility::flat_origin(anglesToForward(var_12dad7deb9f58051.angles) * var_b6081b1b6ba5e8b5);
      var_12dad7deb9f58051 moveTo(var_1d016b4edfbc212a, 0.8, 0.2, 0.2);
      wait 1;
      var_12dad7deb9f58051 linkTo(self);
      var_b92c333e1cbede3c solid();

      if(isDefined(var_b8b2422fc17decc0)) {
        var_b8b2422fc17decc0 solid();
      }

      var_12dad7deb9f58051 notify(#"hash_804645592de53216");

      if(isDefined(var_12dad7deb9f58051.var_e1adedc4a4a5146d)) {
        destroynavobstacle(var_12dad7deb9f58051.var_e1adedc4a4a5146d);
      }

      var_12dad7deb9f58051 utility::ent_flag_clear("elevator_gate_open");
    }
  }
}

function function_da6298fbb0c78a01() {
  level endon(#"game_ended");
  self endon(#"hash_804645592de53216");

  while(true) {
    if(isDefined(self.trig)) {
      var_6f5c0bece5deb66e = getaiarray("team_two_hundred", "team_hundred_ninety");

      if(var_6f5c0bece5deb66e.size > 0) {
        var_6f5c0bece5deb66e = sortbydistancecullbyradius(var_6f5c0bece5deb66e, self.trig.origin, 96);
      }

      if(var_6f5c0bece5deb66e.size > 0) {
        foreach(enemy in var_6f5c0bece5deb66e) {
          if(!isalive(enemy)) {
            continue;
          }

          enemy.var_a13bed1ac47e1b2c = 1;
          enemy.allowdeath = 1;

          if(enemy.subclass != "zombie_base") {
            enemy namespace_b76ff2659823e89d::annihilate();
          } else {
            enemy namespace_b76ff2659823e89d::function_61b75f09c6601780();
          }

          enemy kill();
          waitframe();
        }
      }
    } else {
      var_770a2b17e4b43833 = getentarrayinradius(undefined, undefined, self.origin, 512);
      var_645280b05f08ebc = self getistouchingentities(var_770a2b17e4b43833);

      if(var_645280b05f08ebc.size > 0) {
        foreach(ent in var_645280b05f08ebc) {
          if(isPlayer(ent)) {
            continue;
          }

          if(!isagent(ent)) {
            continue;
          }

          if(!isalive(ent)) {
            continue;
          }

          if(ent.type != "zombie") {
            continue;
          }

          ent.var_a13bed1ac47e1b2c = 1;
          ent.allowdeath = 1;

          if(ent.subclass != "zombie_base") {
            ent namespace_b76ff2659823e89d::annihilate();
          } else {
            ent namespace_b76ff2659823e89d::function_61b75f09c6601780();
          }

          ent kill();
        }
      }
    }

    waitframe();
  }
}

function function_fa5c65e046ce02e2() {}

function private function_6bed4bbe5356b63e() {
  activity_instance = self;
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_TUNNELS_ELEVATOR_CALL");
  namespace_261e6593c1f614bf::function_759924b87215156b(0, 0, level.players);
  e_tunnels_elevator_interact = namespace_3e6626bdf8d0fbba::get_scriptable("e_tunnels_elevator_interact");
  activity_instance.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a(e_tunnels_elevator_interact.origin, undefined, 68, undefined, "sat_ob_objectivemarker_storymissionmain");
  function_2b8e3d3ae2a6414a(activity_instance.obj_id, 0);
  level utility::flag_wait("flag_tunnels_elevator_interact");
  waitframe();
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_TUNNELS_ELEVATOR_DEFEND");
  var_f5594f9951890a3d = utility::getStruct("s_obj_tunnels_elevator_doors", "targetname");
  objidpoolmanager::update_objective_position(activity_instance.obj_id, var_f5594f9951890a3d.origin + (0, 0, 48));
  level utility::flag_wait("flag_tunnels_elevator_gate_top_open");
  ob_story_mission_utils::function_df17069800bcd43();
  waitframe();
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_TUNNELS_ELEVATOR_RIDE");
  var_f5594f9951890a3d = utility::getStruct("s_obj_tunnels_elevator_enter", "targetname");
  objidpoolmanager::update_objective_position(activity_instance.obj_id, var_f5594f9951890a3d.origin + (0, 0, 48));
  level utility::flag_wait("flag_tunnels_elevator_descend_start");
  level thread function_17dd3201e33c1a76("flag_tunnels_elevator_gate_bottom_open");
  ob_story_mission_utils::function_356faab252b1720a(activity_instance.obj_id);
  level utility::flag_wait("flag_tunnels_elevator_gate_bottom_open");
  activity_instance.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_tunnels_elevator_exit", undefined, undefined, "targetname", undefined, "active");
  level utility::flag_wait("flag_tunnels_elevator_complete");
  ob_story_mission_utils::function_356faab252b1720a(activity_instance.obj_id);
}

function private function_de7840b0396c3b46(player) {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  utility::flag_wait("flag_tunnels_elevator_defend_start");
  wait 5;
  player utility::callsharedfunc(#"hint", #"add_simple", "hint_cradle_wall", &"sat_ob/hint_cradle_wall", 10);
}

function private function_17dd3201e33c1a76(flag) {
  var_991da2a9dc6f2c54 = [];

  while(!utility::flag(flag)) {
    foreach(player in level.players) {
      guid = player.guid;

      if(!isDefined(var_991da2a9dc6f2c54[guid])) {
        var_991da2a9dc6f2c54[guid] = player getcamerathirdperson();
        player setcamerathirdperson(0);
        player val::set("disable_third_person", "allow_toggle_third_person");
      }
    }

    waitframe();
  }

  foreach(player in level.players) {
    guid = player.guid;

    if(isDefined(var_991da2a9dc6f2c54[guid])) {
      player setcamerathirdperson(var_991da2a9dc6f2c54[guid]);
      player val::reset_all("disable_third_person");
    }
  }
}