/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14ba978e21849251.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_2a9058c1321cd25d;
#using script_2cd07641bf71242a;
#using script_4c1e16e1162d066f;
#using script_4f9ce8d249a99f4a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_cannonball.gsc;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using script_6549c4611bbb9960;
#using script_66878054d141dbc0;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\emp_debuff;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_b109f7cb70e0649d;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_955f04b475578133", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_TUNNELS_MINE";
  activity_common::registeractivitytype("OB_GEMINI_TUNNELS_MINE", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_MINE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_MINE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_TUNNELS_MINE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_TUNNELS_MINE");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_acaf3c74291c8a82();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_3d6005ab2d9e6213();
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
    activity_instance thread function_79cafcf6e069f91(player);
  }
}

function function_7b253d2a921e4cbd() {}

function function_acaf3c74291c8a82() {
  activity_instance = self;
  ob_story_mission_utils::function_6314f03dfe2adbc5(0);
  activity_instance thread ob_story_mission_utils::function_c74ebb143a777f9a();
  level thread namespace_3e6626bdf8d0fbba::function_85abe3355f8a3cce();
  namespace_3e6626bdf8d0fbba::function_34a3d0cff5de2d7d();
  level namespace_111eb8cee3707891::function_86ebf122bc776db5();
  activity_instance thread ob_story_mission_utils::function_e6799e9a19df2365("s_tunnels_mine_cache");
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_tunnels_mine_weapon", undefined, 1);
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_tunnels_mine_equipment", undefined, 1);
  activity_instance thread namespace_3e6626bdf8d0fbba::function_501b62568cd67932();
}

function function_3d6005ab2d9e6213() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  waitframe();

  activity_instance thread namespace_3e6626bdf8d0fbba::function_d6c199899ef5b468("<dev string:x24>", "<dev string:x3b>", "<dev string:x5b>");

  waitframe();

  if(!isDefined(level.var_3ce1f8d9700aaa07)) {
    level.var_3ce1f8d9700aaa07 = undefined;
  }

  if(!level callback::exists(#"player_spawned", &function_20d579339e91eb4)) {
    level callback::add(#"player_spawned", &function_20d579339e91eb4);
  }

  level.var_d53163b0ef2a4488 = 1;
  activity_instance childthread namespace_e4f4a2557fbf8285::function_11bda69327fdcf2();
  activity_instance thread function_b448f178b089d2ef();
  activity_instance thread function_f82925b9a769dc1b();
  activity_instance thread function_91989dee447ee6cc();
  thread namespace_3e6626bdf8d0fbba::function_6ba38d8e858007a9();
  thread namespace_3e6626bdf8d0fbba::function_bad374b9f21345b("e_tunnels_mine_gate_01", "flag_tunnels_mine_gate_01_open", "flag_tunnels_mine_gate_01_interact", "flag_tunnels_pit_complete");
  thread namespace_3e6626bdf8d0fbba::function_bad374b9f21345b("e_tunnels_mine_gate_02", "flag_tunnels_mine_gate_02_open", "flag_tunnels_mine_gate_02_interact", "flag_tunnels_pit_complete");
  activity_instance thread function_cd5b4ae4bcba9728();

  if(getdvarint(@ "hash_977d6e69d9305776", 0)) {
    thread function_d283aee3d1244e6c("<dev string:x76>");
  }

  level utility::flag_wait("flag_trig_tunnels_mine_gate_02_complete");

  if(level callback::exists(#"player_spawned", &function_20d579339e91eb4)) {
    level callback::remove(#"player_spawned", &function_20d579339e91eb4);
  }

  level utility::flag_set("flag_tunnels_mine_complete");
}

function function_79cafcf6e069f91(player) {
  activity_instance = self;

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    player thread namespace_3e6626bdf8d0fbba::function_96a0e2a80ed29132("flag_tunnels_pit_complete");
  }

  player thread function_77dfef6d795b0b87();
  activity_instance thread function_5868e9f25176a726(player);
}

function function_77dfef6d795b0b87(var_227d31dc9ac4ce27 = 0) {
  self notify(#"hash_6da7a26a5aa47075");
  self endon(#"hash_6da7a26a5aa47075");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(isDefined(self.var_c7b6c9bfdbf8d9fc)) {
    return;
  }

  function_e78958fab12ed692();
  waitframe();
  thread namespace_3e6626bdf8d0fbba::function_b89408bec75f5c14("flag_tunnels_pit_complete", 0, 0.5, 1);

  if(var_227d31dc9ac4ce27) {
    wait 1;
    namespace_3e6626bdf8d0fbba::function_e81a960fc2c1cfe0(2);
    thread function_3b197893d0fa89de();
  } else {
    utility::waittill_any_ents(level, "flag_tunnels_pit_complete", self, "flag_trig_tunnels_mine_progress_02");

    if(!level utility::flag("flag_tunnels_pit_complete")) {
      namespace_3e6626bdf8d0fbba::function_e81a960fc2c1cfe0(1);
      utility::waittill_any_ents(level, "flag_tunnels_pit_complete", self, "flag_trig_tunnels_mine_gate_02_begin");

      if(!level utility::flag("flag_tunnels_pit_complete")) {
        namespace_3e6626bdf8d0fbba::function_e81a960fc2c1cfe0(1.5);
        utility::waittill_any_ents(level, "flag_tunnels_pit_complete", self, "flag_trig_tunnels_mine_progress_09");

        if(!level utility::flag("flag_tunnels_pit_complete")) {
          namespace_3e6626bdf8d0fbba::function_e81a960fc2c1cfe0(2);
          thread function_3b197893d0fa89de();
        }
      }
    }
  }

  level utility::flag_wait("flag_tunnels_pit_complete");
  thread namespace_3e6626bdf8d0fbba::function_16357e04a0cbe73d();
}

function function_e78958fab12ed692() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_550963bbb003c756 = (0, 0, 0);

  if(getdvarint(@ "hash_ccecb2781660d0fc") == 1) {
    var_550963bbb003c756 = (-1, 0, 2);
  } else {
    var_550963bbb003c756 = (-3, 0, 6);
  }

  self.var_550963bbb003c756 = var_550963bbb003c756;
}

function function_3b197893d0fa89de() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_674ee0abdfa99fed = 240;
  var_62630218e3eda3a5 = 480;
  far_dist = 720;
  var_3516259d8b318a4a = squared(var_674ee0abdfa99fed);
  var_67cbe655be36d1a2 = squared(var_62630218e3eda3a5);
  var_68683cd0fec692e1 = squared(far_dist);
  struct = utility::getStruct("s_tunnels_mine_obj_interrogation", "targetname");
  trig = getEnt("trig_tunnels_mine_final_hallway", #targetname);
  var_b1ef1167713205fa = 0;
  var_ab069ab507950848 = 0;
  var_f42fe54287ff7b8e = 0;
  var_42b9921fc183978d = 0;
  shockfile = undefined;
  var_384ff86d209efa6a = 0;
  var_a56bd6da3fede971 = 0;

  while(!level utility::flag("flag_tunnels_pit_complete")) {
    if(isDefined(trig) && !self istouching(trig)) {
      var_f42fe54287ff7b8e = 0;
      var_ab069ab507950848 = 0;
      shockfile = undefined;
      var_384ff86d209efa6a = 0;
    } else {
      var_ff045c557257e969 = distancesquared(self.origin, struct.origin);

      if(var_ff045c557257e969 < var_3516259d8b318a4a) {
        var_f42fe54287ff7b8e = 1;
        var_ab069ab507950848 = 60;
        shockfile = % "sound_veil_mp";
        var_384ff86d209efa6a = 1;
      } else if(var_ff045c557257e969 < var_67cbe655be36d1a2) {
        var_f42fe54287ff7b8e = 1;
        var_ab069ab507950848 = 40;
        shockfile = % "sound_veil_reduced_mp";
        var_384ff86d209efa6a = 0;
      } else if(var_ff045c557257e969 < var_68683cd0fec692e1) {
        var_f42fe54287ff7b8e = 0;
        var_ab069ab507950848 = 20;
        shockfile = % "sound_veil_reduced_mp";
        var_384ff86d209efa6a = 0;
      } else {
        var_f42fe54287ff7b8e = 0;
        var_ab069ab507950848 = 0;
        shockfile = undefined;
        var_384ff86d209efa6a = 0;
      }
    }

    if(var_ab069ab507950848 != var_b1ef1167713205fa) {
      if(var_ab069ab507950848 == 0) {
        namespace_3e6626bdf8d0fbba::function_5b4fdb83fe3bc736(1);
        var_b1ef1167713205fa = 0;
      } else if(var_b1ef1167713205fa > var_ab069ab507950848) {
        namespace_3e6626bdf8d0fbba::function_1cdd28af12b71f9c(-5, 1);
        var_b1ef1167713205fa -= 5;
      } else if(var_b1ef1167713205fa < var_ab069ab507950848) {
        namespace_3e6626bdf8d0fbba::function_1cdd28af12b71f9c(5, 1);
        var_b1ef1167713205fa += 5;
      }
    }

    if(var_f42fe54287ff7b8e) {
      if(!var_42b9921fc183978d) {
        emp_debuff::play_emp_scramble(1);
        var_42b9921fc183978d = 1;
      }
    } else if(var_42b9921fc183978d) {
      emp_debuff::stop_emp_scramble(1);
    }

    if(isDefined(shockfile)) {
      shellshock_utility_cpmp::_shellshock(shockfile, #"stun", 1, 0);
    }

    if(var_384ff86d209efa6a) {
      if(!var_a56bd6da3fede971) {
        level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("light", -1, "flag_tunnels_pit_complete", [self]);
        var_a56bd6da3fede971 = 1;
      }
    } else if(var_a56bd6da3fede971) {
      level thread namespace_a350a26c6d662a6a::function_10887bb6792fea1c(self, %"sat_mp_sat_lm_avalon_ob_cradle_md_01", undefined, "cradle_influence_vfx_light");
    }

    wait 1;
  }

  waitframe();
  namespace_3e6626bdf8d0fbba::function_5b4fdb83fe3bc736();
  emp_debuff::clear_emp_scramble();

  if(var_a56bd6da3fede971) {
    level thread namespace_a350a26c6d662a6a::function_10887bb6792fea1c(self, %"sat_mp_sat_lm_avalon_ob_cradle_md_01", undefined, "cradle_influence_vfx_light");
  }
}

function function_91989dee447ee6cc() {
  level endon(#"game_ended");
  activity_instance = self;
  level namespace_3e6626bdf8d0fbba::function_401a0ddccdf00715("tunnels_mine_screen_03");
  waitframe();
  activity_instance thread namespace_3e6626bdf8d0fbba::function_1a2dee7491815110("flag_tunnels_mine_screen_03_start", "sat_gemini_monitor_alex_1", "bink3", 1, "tunnels_mine_screen_03", "flag_tunnels_mine_screen_03_end", "flag_tunnels_mine_screen_03_stop", "OB_GEMINI_TUNNELS_MINE_ESCAPE", "OB_GEMINI_TUNNELS_MINE_TWISTED_FORFEIT");
  level utility::flag_set("flag_tunnels_mine_screen_03_init");
}

function function_b448f178b089d2ef() {
  var_a27c6bc07da1df3f = 0;
  level utility::flag_wait("flag_trig_tunnels_mine_begin");
  thread function_6d5c7a5d0e69d7d4("flag_tunnels_mine_gate_01_open", "s_enc_tunnels_mine_ambush_01", "flag_trig_tunnels_mine_progress_04", 0, 10);
  level utility::flag_wait("flag_trig_tunnels_mine_gate_01_begin");
  thread function_fd2ba38b24748a6d("s_enc_vol_mine_zombie_01", "flag_trig_tunnels_mine_progress_05", "flag_tunnels_mine_complete", 10);
  waitframe();
  thread function_c36fe1117e7f2fcf("scene_tunnels_mine_horde_fall_01", ["flag_tunnels_mine_gate_01_interact", "flag_trig_tunnels_mine_gate_01_horde_fall"], "flag_trig_tunnels_mine_gate_02_begin");
  level utility::flag_wait("flag_tunnels_mine_gate_01_open");
  wait randomfloatrange(1, 3);
  thread function_fd2ba38b24748a6d("s_enc_vol_mine_zombie_gate_01", "flag_trig_tunnels_mine_progress_06", "flag_tunnels_mine_complete", 10);
  level utility::flag_wait("flag_trig_tunnels_mine_gate_01_complete");
  thread function_ea6053ae19da11d1("trig_tunnels_mine_ambush_02", "flag_tunnels_mine_ambush_02", "flag_trig_tunnels_mine_gate_02_detour", 1, 50);
  level utility::flag_wait("flag_trig_tunnels_mine_progress_03");
  thread function_fd2ba38b24748a6d("s_enc_vol_mine_vermin_02a", "flag_trig_tunnels_mine_progress_07");
  wait randomfloatrange(0.5, 1.5);
  thread function_fd2ba38b24748a6d("s_enc_vol_mine_vermin_02b", "flag_trig_tunnels_mine_progress_08");
  level utility::flag_wait("flag_trig_tunnels_mine_progress_05");
  thread function_fd2ba38b24748a6d("s_enc_vol_mine_zombie_02a", "flag_trig_tunnels_mine_gate_02_complete");
  level utility::flag_wait("flag_trig_tunnels_mine_progress_06");
  thread function_fd2ba38b24748a6d("s_enc_vol_mine_zombie_02b", "flag_trig_tunnels_mine_progress_09");
  level utility::flag_wait("flag_trig_tunnels_mine_progress_07");
  thread function_fd2ba38b24748a6d("s_enc_vol_mine_zombie_02c", "flag_trig_tunnels_mine_gate_03_begin");
  waitframe();
  thread function_ea6053ae19da11d1("trig_tunnels_mine_ambush_03", "flag_tunnels_mine_ambush_03", "flag_trig_tunnels_mine_gate_03_progress_02", 1, 50);
}

function function_f82925b9a769dc1b(var_3dc72bbdc80ead05 = 0) {
  level endon(#"game_ended", #"flag_tunnels_pit_complete");
  level utility::flag_wait("flag_area_denial_zone_init_complete");
  activity_instance = self;
  var_6658cb7944010e0 = 90;
  var_daf32af282c0f807 = 135;
  var_3a41143260317ca6 = 125;

  if(var_3dc72bbdc80ead05) {
    level.var_15c4a9d287f0b17f = function_d62d31d1d17f98d8("s_tunnels_mine_adz_01", 1, 6400);
    wait 1;
    level.var_15c4a9d287f0b17f = function_d62d31d1d17f98d8("s_tunnels_mine_adz_02", var_daf32af282c0f807 * 0.5, 4500, 6000);
    wait 1;
  } else {
    level.var_15c4a9d287f0b17f = function_2d011945565c1d94("s_tunnels_mine_adz_01", "flag_trig_tunnels_mine_begin", "flag_trig_tunnels_mine_gate_01_complete", var_6658cb7944010e0, 3000, 6400);
    activity_instance thread function_35b776a88d52405d("flag_trig_tunnels_mine_adz_02_begin", 1);
    waitframe();
    level utility::flag_wait("flag_trig_tunnels_mine_adz_02_begin");
    wait 1;
    level.var_15c4a9d287f0b17f = function_2d011945565c1d94("s_tunnels_mine_adz_02", "flag_trig_tunnels_mine_gate_01_complete", "flag_trig_tunnels_mine_progress_09", var_daf32af282c0f807, 512, 6000);
    activity_instance thread function_35b776a88d52405d("flag_trig_tunnels_mine_progress_08");
  }

  level utility::flag_wait("flag_trig_tunnels_mine_progress_08");
  wait 1;
  level.var_15c4a9d287f0b17f = function_2d011945565c1d94("s_tunnels_mine_adz_03", "flag_trig_tunnels_mine_gate_03_begin", "flag_tunnels_pit_complete", var_3a41143260317ca6, 512, 6000);
  activity_instance utility::delaythread(10, &function_35b776a88d52405d, "flag_tunnels_pit_complete");
  activity_instance thread function_f9aebb84f0566280(level.var_15c4a9d287f0b17f, 2400, "flag_tunnels_mine_gate_03_stuck", "flag_tunnels_mine_gate_03_unstick");
}

function function_2d011945565c1d94(var_e57a27720b8d6564, var_7906b3f5d906896e, var_71ab6cd898c270d, var_2f7911575563d539 = 120, var_1d351f6e94e85ec7 = 512, var_9aec13b64a01b71 = 6400) {
  ADZ = namespace_111eb8cee3707891::function_a1b5ffd498b3f262(var_e57a27720b8d6564);

  if(!isDefined(ADZ)) {
    ADZ = namespace_111eb8cee3707891::function_47e86714392d46b4(var_e57a27720b8d6564, var_1d351f6e94e85ec7);
    ADZ thread namespace_111eb8cee3707891::function_f0f0de6800121e38("flag_tunnels_pit_complete", ADZ.var_e57a27720b8d6564);
  }

  if(isDefined(var_7906b3f5d906896e)) {
    level utility::flag_wait(var_7906b3f5d906896e);
  }

  ADZ thread function_f61f8e744cd7de63(var_e57a27720b8d6564, var_71ab6cd898c270d);
  ADZ thread namespace_111eb8cee3707891::function_f94c18166de9f51d(var_e57a27720b8d6564, undefined, var_9aec13b64a01b71, var_2f7911575563d539);
  return ADZ;
}

function function_d62d31d1d17f98d8(var_e57a27720b8d6564, var_2f7911575563d539 = 1, var_1d351f6e94e85ec7 = 512, var_9aec13b64a01b71) {
  ADZ = namespace_111eb8cee3707891::function_a1b5ffd498b3f262(var_e57a27720b8d6564);

  if(!isDefined(ADZ)) {
    ADZ = namespace_111eb8cee3707891::function_47e86714392d46b4(var_e57a27720b8d6564, var_1d351f6e94e85ec7);
    ADZ thread namespace_111eb8cee3707891::function_f0f0de6800121e38("flag_tunnels_pit_complete", ADZ.var_e57a27720b8d6564);
  }

  if(isDefined(var_9aec13b64a01b71)) {
    ADZ thread namespace_111eb8cee3707891::function_f94c18166de9f51d(var_e57a27720b8d6564, undefined, var_9aec13b64a01b71, var_2f7911575563d539);
  }

  return ADZ;
}

function function_f61f8e744cd7de63(var_e57a27720b8d6564, var_71ab6cd898c270d) {
  level endon(#"game_ended");

  if(!isDefined(var_71ab6cd898c270d)) {
    var_71ab6cd898c270d = "flag_tunnels_pit_complete";
  }

  if(level utility::flag(var_71ab6cd898c270d)) {
    return;
  }

  s_start = utility::getStruct(var_e57a27720b8d6564, "targetname");

  while(!level utility::flag(var_71ab6cd898c270d)) {
    if(!arraycontains(level.var_117f58399f256fb6.var_a7391b703cb9fd3, self)) {
      return;
    }

    var_ed7622985474277d = s_start utility::get_linked_structs();

    if(var_ed7622985474277d.size == 0) {
      return;
    }

    var_7b97f011bb3a6659 = var_ed7622985474277d[0];
    function_9130fdb167689bb2(var_7b97f011bb3a6659, var_71ab6cd898c270d);
    s_start = var_7b97f011bb3a6659;
    wait 1;
  }
}

function private function_9130fdb167689bb2(var_7b97f011bb3a6659, var_71ab6cd898c270d) {
  level endon(#"game_ended");

  if(level utility::flag(var_71ab6cd898c270d)) {
    return;
  }

  while(!level utility::flag(var_71ab6cd898c270d)) {
    if(!arraycontains(level.var_117f58399f256fb6.var_a7391b703cb9fd3, self)) {
      return;
    }

    if(distance2d(self.origin, var_7b97f011bb3a6659.origin) < self.radius) {
      if(isDefined(var_7b97f011bb3a6659.script_flag_wait)) {
        if(level utility::flag(var_7b97f011bb3a6659.script_flag_wait)) {
          break;
        }
      } else {
        break;
      }
    }

    wait 1;
  }

  var_2e22f0664bca9070 = utility::getStructArray(var_7b97f011bb3a6659.target, "targetname");

  if(var_2e22f0664bca9070.size > 0) {
    level.var_3ce1f8d9700aaa07 = var_7b97f011bb3a6659.targetname;
    ob_story_mission_utils::function_951c981f223e8243(var_2e22f0664bca9070);
  }
}

function function_f9aebb84f0566280(var_16728df27a59954d, var_bf6eed7dd3cd2714, var_c84f10aa4009199f, var_1c571c27539b1ed) {
  level endon(#"game_ended", #"flag_tunnels_pit_complete");
  activity_instance = self;
  level utility::flag_wait(var_c84f10aa4009199f);
  n_timeout = gettime() + utility::function_4b74c15943231980(10);

  while(gettime() < n_timeout) {
    if(var_16728df27a59954d.radius >= var_bf6eed7dd3cd2714) {
      break;
    }

    players = ob_story_mission_utils::function_5d03384bb6625b2e();

    foreach(player in players) {
      if(player player::isinlaststand()) {
        wait 1;
        break;
      }
    }

    wait 1;
  }

  level utility::flag_set(var_1c571c27539b1ed);
}

function function_35b776a88d52405d(flag_end, var_85c0bc491434b853 = 0) {
  self notify(#"hash_d26f831deaed051d");
  self endon(#"hash_d26f831deaed051d");
  level endon(#"game_ended", flag_end);
  activity_instance = self;

  if(isDefined(flag_end)) {
    if(level utility::flag(flag_end)) {
      return;
    }

    level endon(flag_end);
  }

  if(var_85c0bc491434b853) {
    level utility::flag_wait("flag_trig_tunnels_mine_progress_01");
  }

  while(isDefined(level.var_15c4a9d287f0b17f)) {
    a_players = ob_story_mission_utils::function_5d03384bb6625b2e();
    var_3669f8453d4fcb00 = sortbydistancecullbyradius(a_players, level.var_15c4a9d287f0b17f.origin, level.var_15c4a9d287f0b17f.radius + 500);

    if(var_3669f8453d4fcb00.size > 0) {
      foreach(player in var_3669f8453d4fcb00) {
        player notify(#"hash_ac163aec924cd93b");
      }
    }

    wait 1;
  }
}

function function_c36fe1117e7f2fcf(struct_targetname, var_3204f01199ac697f, var_b60496d5b429ae0f) {
  level endon(#"game_ended");
  activity_instance = self;
  s_scene = utility::getStruct(struct_targetname, "targetname");
  s_scene endon(#"hash_dd2833e68cb66f88");
  s_scene.activity_instance = activity_instance;
  s_scene.var_b60496d5b429ae0f = var_b60496d5b429ae0f;
  s_scene namespace_3e6626bdf8d0fbba::function_7240d161be9ac7b4(activity_instance, var_b60496d5b429ae0f);
  s_scene scene::add_spawn_function(&function_bcd53f98928f5c51, "_object_all_");

  if(isDefined(var_b60496d5b429ae0f)) {
    if(level utility::flag(var_b60496d5b429ae0f)) {
      return;
    }

    level endon(var_b60496d5b429ae0f);
    s_scene thread namespace_3e6626bdf8d0fbba::function_d4c8d9645e7b9d92(var_b60496d5b429ae0f);
  }

  if(isarray(var_3204f01199ac697f)) {
    level utility::flag_wait_any_array(var_3204f01199ac697f);
  } else {
    level utility::flag_wait(var_3204f01199ac697f);
  }

  level thread function_55b6201062a883e4(s_scene.target);
  waitframe();
  s_scene thread scene::play();
}

function function_6d5c7a5d0e69d7d4(wait_for_flag, var_9c1a5bf92e81ce5b, var_b60496d5b429ae0f, var_4a60e8ccbdcd038 = 0, var_754738d599890714 = 25) {
  level endon(#"game_ended", var_b60496d5b429ae0f);
  var_5fa90f1a51250bbf = utility::getStructArray(var_9c1a5bf92e81ce5b, "script_noteworthy");
  var_5fa90f1a51250bbf = arrayrandomize(var_5fa90f1a51250bbf);

  if(isDefined(wait_for_flag)) {
    level utility::flag_wait(wait_for_flag);
  }

  players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(players.size < 3 || level.is_squad_size_small) {
    var_50c38e212b7faa01 = minint(1 + var_4a60e8ccbdcd038, var_5fa90f1a51250bbf.size);
  } else {
    var_50c38e212b7faa01 = minint(3 + var_4a60e8ccbdcd038, var_5fa90f1a51250bbf.size);
  }

  for(i = 0; i < var_50c38e212b7faa01; i++) {
    wait randomfloatrange(0.5, 1.5);
    thread function_fd2ba38b24748a6d(var_5fa90f1a51250bbf[i].targetname, var_b60496d5b429ae0f, "flag_tunnels_mine_complete", var_754738d599890714);
  }
}

function function_ea6053ae19da11d1(trig_targetname, flag_set, var_b60496d5b429ae0f, var_4a60e8ccbdcd038 = 0, var_754738d599890714 = 25, var_66983e9b7f1e4f98 = 1) {
  level endon(#"game_ended", var_b60496d5b429ae0f);
  var_5cba3aa7cba1a93c = getEntArray(trig_targetname, #targetname);

  if(var_5cba3aa7cba1a93c.size == 0) {
    var_5cba3aa7cba1a93c = getnoentvolumearray(trig_targetname, #targetname);

    if(!isDefined(var_5cba3aa7cba1a93c[0])) {
      iprintlnbold("<dev string:x8b>" + trig_targetname);

      return;
    }
  }

  var_5cba3aa7cba1a93c = arrayrandomize(var_5cba3aa7cba1a93c);
  players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(players.size < 3 || level.is_squad_size_small) {
    var_50c38e212b7faa01 = minint(1 + var_4a60e8ccbdcd038, var_5cba3aa7cba1a93c.size);
  } else {
    var_50c38e212b7faa01 = minint(3 + var_4a60e8ccbdcd038, var_5cba3aa7cba1a93c.size);
  }

  for(i = 0; i < var_50c38e212b7faa01; i++) {
    thread function_15bd1908b9123bda(var_5cba3aa7cba1a93c[i], flag_set, var_b60496d5b429ae0f, var_754738d599890714, var_66983e9b7f1e4f98);
  }
}

function function_15bd1908b9123bda(trig, flag_set, var_b60496d5b429ae0f, var_754738d599890714, var_66983e9b7f1e4f98 = 1) {
  level endon(#"game_ended", var_b60496d5b429ae0f);
  activity_instance = self;

  if(level utility::flag(var_b60496d5b429ae0f)) {
    return;
  }

  while(true) {
    trig waittill(#"trigger", data);

    if(var_66983e9b7f1e4f98) {
      if(isPlayer(data) && !isbot(data)) {
        break;
      }
    } else if(isPlayer(data)) {
      break;
    }

    waitframe();
  }

  iprintlnbold("<dev string:xae>" + trig.targetname);

  level utility::flag_set(flag_set);
  struct_targetname = trig.target;
  thread function_fd2ba38b24748a6d(struct_targetname, var_b60496d5b429ae0f, "flag_tunnels_mine_complete", var_754738d599890714);
}

function function_fd2ba38b24748a6d(struct_targetname, var_b60496d5b429ae0f, var_36c70b124108dfa3 = "flag_tunnels_mine_complete", var_754738d599890714 = 25, n_delay) {
  level endon(#"game_ended");
  activity_instance = self;
  var_4b4e64999024bfa8 = utility::getStruct(struct_targetname, "targetname");

  if(isDefined(n_delay)) {
    wait n_delay;
  }

  var_1380c399680ea71b = utility::getStruct(struct_targetname + "_add", "targetname");

  if(isDefined(var_1380c399680ea71b)) {
    n_delay = randomfloatrange(1, 3);
    activity_instance thread function_fd2ba38b24748a6d(struct_targetname + "_add", var_b60496d5b429ae0f, var_36c70b124108dfa3, var_754738d599890714, n_delay);
  }

  var_4b4e64999024bfa8.var_b60496d5b429ae0f = var_b60496d5b429ae0f;
  var_4b4e64999024bfa8.var_754738d599890714 = var_754738d599890714;
  var_557bc1830d7ef7dd = var_4b4e64999024bfa8.target;
  request_id = activity_instance namespace_3e6626bdf8d0fbba::function_51e3aaef58423855(var_557bc1830d7ef7dd, &function_edbdc57799e15062, var_4b4e64999024bfa8, var_36c70b124108dfa3);
  waitframe();
  var_ac1e26723d000037 = utility::getStruct(struct_targetname + "_dmg", "targetname");

  if(isDefined(var_ac1e26723d000037)) {
    activity_instance thread function_d80f9c5a7d0e9f09(var_ac1e26723d000037);
  }

  trig_targetname = "trig_" + var_557bc1830d7ef7dd;
  var_e8a7038c985f5b9b = getnoentvolumearray(trig_targetname, #targetname);
  var_3d8b856d22dec3af = var_4b4e64999024bfa8 utility::get_linked_structs();

  if(var_3d8b856d22dec3af.size > 0) {
    var_c771649217bdeb43 = utility::array_random(var_3d8b856d22dec3af);
    var_c771649217bdeb43.activity_instance = activity_instance;
    var_c771649217bdeb43.var_b60496d5b429ae0f = var_b60496d5b429ae0f;
    var_c771649217bdeb43 namespace_3e6626bdf8d0fbba::function_7240d161be9ac7b4(activity_instance, var_b60496d5b429ae0f);
    var_c771649217bdeb43 scene::add_spawn_function(&function_bcd53f98928f5c51, "_object_all_");
    var_c771649217bdeb43 thread namespace_3e6626bdf8d0fbba::function_d4c8d9645e7b9d92(var_b60496d5b429ae0f);
    level thread function_55b6201062a883e4(var_e8a7038c985f5b9b[0].target);
    waitframe();
    var_c771649217bdeb43 thread scene::play(undefined, "enter");
    return;
  }

  if(var_e8a7038c985f5b9b.size > 0) {
    activity_instance thread function_ffdc89ec22ce7b7f(var_e8a7038c985f5b9b[0], var_b60496d5b429ae0f);
  }
}

function function_d80f9c5a7d0e9f09(var_ac1e26723d000037) {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance thread function_d83e736fd9000000(var_ac1e26723d000037);

  if(!isDefined(var_ac1e26723d000037.angles)) {
    var_ac1e26723d000037.angles = (0, 0, 0);
  }

  vfx = "vfx_cradle_vol_md";

  if(var_ac1e26723d000037.var_9c45b57050a48288 < 256) {
    vfx = "vfx_cradle_vol_sm";
  } else if(var_ac1e26723d000037.radius > 320) {
    vfx = "vfx_cradle_vol_lg";
  }

  var_64250342fb4fe6a6 = utility::spawn_tag_origin();
  var_64250342fb4fe6a6.origin = var_ac1e26723d000037.origin;
  var_64250342fb4fe6a6.angles = var_ac1e26723d000037.angles;
  var_64250342fb4fe6a6 show();
  waitframe();
  playFXOnTag(utility::getfx(vfx), var_64250342fb4fe6a6, "tag_origin");
  level utility::flag_wait("flag_tunnels_pit_complete");
  stopFXOnTag(utility::getfx(vfx), var_64250342fb4fe6a6, "tag_origin");
  waitframe();
  var_64250342fb4fe6a6 delete();
}

function function_d83e736fd9000000(var_ac1e26723d000037) {
  level endon(#"game_ended", #"flag_tunnels_pit_complete");
  var_a0d798425a205af = spawn("noent_volume_trigger_radius", var_ac1e26723d000037.origin, 0, var_ac1e26723d000037.radius, 128);
  var_ac1e26723d000037.a_players = [];

  while(true) {
    var_a0d798425a205af waittill(#"trigger", player);

    if(!isPlayer(player)) {
      waitframe();
      continue;
    }

    if(arraycontains(var_ac1e26723d000037.a_players, player)) {
      waitframe();
      continue;
    }

    player thread function_c9c8d027fa1092f9(var_a0d798425a205af, var_ac1e26723d000037);
    var_ac1e26723d000037.a_players = arraycombineunique(var_ac1e26723d000037.a_players, [player]);
    waitframe();
  }
}

function function_c9c8d027fa1092f9(var_a0d798425a205af, var_ac1e26723d000037) {
  self notify(#"hash_f50618494abe989c");
  self endon(#"hash_f50618494abe989c");
  level endon(#"game_ended");
  self endon(#"death");
  var_1f810dee808f553 = squared(var_ac1e26723d000037.radius);
  var_76d965febd9fecca = 0;

  while(!level utility::flag("flag_tunnels_pit_complete")) {
    if(!var_76d965febd9fecca) {
      namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("light", 6, undefined, [self]);
      var_76d965febd9fecca = 1;
    }

    var_92b21ca8efb6aef2 = distance2dsquared(self.origin, var_a0d798425a205af.origin);

    if(var_92b21ca8efb6aef2 > var_1f810dee808f553) {
      break;
    }

    self dodamage(5, var_ac1e26723d000037.origin, undefined, undefined, "MOD_TRIGGER_HURT");
    wait 1;
  }

  namespace_a350a26c6d662a6a::function_10887bb6792fea1c(self, %"sat_mp_sat_lm_avalon_ob_cradle_md_02", undefined, "cradle_influence_vfx_medium");
  var_ac1e26723d000037.a_players = arrayremove(var_ac1e26723d000037.a_players, self);
}

function function_ffdc89ec22ce7b7f(trig, var_b60496d5b429ae0f) {
  level endon(#"game_ended", var_b60496d5b429ae0f);
  activity_instance = self;

  while(true) {
    trig waittill(#"trigger", data);

    if(isalive(data) && isagent(data) && data.type == "zombie") {
      break;
    }

    waitframe();
  }

  var_a759d1c9d0c68414 = trig.target;
  level thread function_55b6201062a883e4(var_a759d1c9d0c68414);
}

function function_582deb273a84340e(trig) {
  self endon(#"death");

  if(self.aicategory == "normal") {
    if(utility::cointoss()) {
      v_ground = utility::drop_to_ground(trig.origin, 0, 1024);
      var_7e6d443535186e52 = self.origin;
      v_angles = vectortoangles(var_7e6d443535186e52 - v_ground);
      var_7fb813c2ac295924 = v_ground + anglesToForward(v_angles) * 100;
      zombie_knockdown::function_a113e6ee43535d37(var_7fb813c2ac295924, int(self.health * 0.5));
      return;
    }

    var_cc7b7d76b29afc76 = utility::drop_to_ground(trig.origin, 0, 1024) + (0, 0, 32);
    var_7e93f8085351246f = self.origin;
    var_a5391daf4e9dbdf9 = 400 + randomintrange(-100, 100);
    var_2501b9aef17e35f9 = var_cc7b7d76b29afc76 - var_7e93f8085351246f;
    var_4dd9c210b998e030 = "default";

    if(utility::cointoss()) {
      var_4dd9c210b998e030 = "roll_forward";
    }

    namespace_5ab1d264026f6371::function_24f16fda82b04529(var_2501b9aef17e35f9, var_a5391daf4e9dbdf9, namespace_5ab1d264026f6371::function_7675d8c512712a21(0.8, 10, 0), var_4dd9c210b998e030);
  }
}

function function_55b6201062a883e4(var_a759d1c9d0c68414, min_delay = 0.5, max_delay = 1.5) {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  var_3c30167c7ac59727 = getscriptablearray(var_a759d1c9d0c68414, #targetname);
  var_a5b17af9042bf0e = getentitylessscriptablearray(var_a759d1c9d0c68414, #targetname);
  var_1fd67100cd234fb1 = arraycombine(var_3c30167c7ac59727, var_a5b17af9042bf0e);

  if(var_1fd67100cd234fb1.size == 0) {
    return;
  }

  if(isDefined(var_1fd67100cd234fb1[0].script_index)) {
    var_1fd67100cd234fb1 = utility::array_sort_by_script_index(var_1fd67100cd234fb1);
  } else {
    var_1fd67100cd234fb1 = arrayrandomize(var_1fd67100cd234fb1);
  }

  for(i = 0; i < var_1fd67100cd234fb1.size; i++) {
    if(arraycontains(var_1fd67100cd234fb1[i] function_7c320131bd49bb18(), "main")) {
      if(var_1fd67100cd234fb1[i] getscriptablepartstate("main") != "dead") {
        var_1fd67100cd234fb1[i] setscriptablepartstate("main", "dead");
      }
    } else if(var_1fd67100cd234fb1[i] getscriptablepartstate("tag_gemini_mines_breakwall_removed") != "dead") {
      var_1fd67100cd234fb1[i] setscriptablepartstate("tag_gemini_mines_breakwall_removed", "dead");
    }

    earthquake(0.2, 0.2, var_1fd67100cd234fb1[i].origin, 768);
    playrumbleonposition("grenade_rumble", var_1fd67100cd234fb1[i].origin);
    a_players = getplayersinradius(var_1fd67100cd234fb1[i].origin, 512);

    if(a_players.size > 0) {
      foreach(player in a_players) {
        player shellshock_utility_cpmp::_shellshock(%"frag_grenade_mp", #"explosion", 2);
      }
    }

    wait randomfloatrange(min_delay, max_delay);
  }
}

function function_d283aee3d1244e6c(var_9628c805bbe75a49) {
  level endon(#"game_ended");
  level utility::flag_wait("scriptables_ready");
  var_3c30167c7ac59727 = getscriptablearray(var_9628c805bbe75a49, #script_noteworthy);
  var_a5b17af9042bf0e = getentitylessscriptablearray(var_9628c805bbe75a49, #script_noteworthy);
  var_1fd67100cd234fb1 = arraycombine(var_3c30167c7ac59727, var_a5b17af9042bf0e);

  if(var_1fd67100cd234fb1.size == 0) {
    return;
  }

  for(i = 0; i < var_1fd67100cd234fb1.size; i++) {
    if(arraycontains(var_1fd67100cd234fb1[i] function_7c320131bd49bb18(), "main")) {
      if(var_1fd67100cd234fb1[i] getscriptablepartstate("main") != "dead") {
        var_1fd67100cd234fb1[i] setscriptablepartstate("main", "dead");
      }
    } else if(var_1fd67100cd234fb1[i] getscriptablepartstate("tag_gemini_mines_breakwall_removed") != "dead") {
      var_1fd67100cd234fb1[i] setscriptablepartstate("tag_gemini_mines_breakwall_removed", "dead");
    }

    wait 1;
  }
}

function function_edbdc57799e15062(request_id, data, agent, ai_data) {
  agent endon(#"death");
  agent.team = "team_two_hundred";
  agent namespace_3e6626bdf8d0fbba::function_54a189c04c75a149(1, 2048);
  agent zombie_utils::function_dfae6a5bd222c586(&namespace_3e6626bdf8d0fbba::function_6fd9eb6c8ad80bbc);
  var_4b4e64999024bfa8 = data;
  b_slow = 0;
  var_ac504a0940937d79 = squared(256);

  if(isDefined(var_4b4e64999024bfa8) && var_4b4e64999024bfa8.script_noteworthy == "zombie_slow") {
    b_slow = 1;
  }

  if(isDefined(agent.subclass) && issubstr(agent.subclass, "zombie_vermin")) {
    agent namespace_1a55dd543f5bbf43::function_85b354b1fada24eb();
    agent function_786bb6aa1b76c7ee("wallCrawlRangedAttackRange", 1);
    agent.var_720018aa0a425283 = 0;

    if(b_slow) {
      move_speed = "run";
    } else {
      move_speed = "sprint";
    }
  } else if(b_slow) {
    if(utility::percent_chance(75)) {
      move_speed = "walk";
    } else {
      move_speed = "run";
    }
  } else if(utility::percent_chance(75)) {
    move_speed = "run";
  } else {
    move_speed = "sprint";
  }

  if(agent.subclass == "zombie_base") {
    agent thread namespace_3e6626bdf8d0fbba::function_c8cbee5fb3b870c3();
  }

  agent zombie_utils::function_a8ce00e0448cb6f0(move_speed, "mine_zombie", 25);

  if(isDefined(var_4b4e64999024bfa8) && isDefined(var_4b4e64999024bfa8.var_b60496d5b429ae0f)) {
    level utility::flag_wait(var_4b4e64999024bfa8.var_b60496d5b429ae0f);

    if(utility::flag("flag_tunnels_mine_complete")) {
      agent thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(1024, 2048);
    } else {
      agent thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(2048, 4096);
    }

    if(move_speed == "run") {
      agent zombie_utils::function_a8ce00e0448cb6f0("walk", "mine_zombie", 25);
      return;
    }

    if(move_speed == "sprint") {
      agent zombie_utils::function_a8ce00e0448cb6f0("run", "mine_zombie", 25);
    }
  }
}

function function_26a5bbc990f02536() {}

function function_cd5b4ae4bcba9728(struct_targetname) {
  level endon(#"game_ended", #"flag_tunnels_pit_complete");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(!isDefined(struct_targetname)) {
    struct_targetname = "s_obj_tunnels_mine_01";
  }

  var_9f459f28678c13e0 = utility::getStruct(struct_targetname, "targetname");
  requestid = activity_instance namespace_76de21d55cf80789::function_306a1676777f93e2("enc_vol_mine_zombie_player_flood");

  if(!isDefined(requestid)) {
    return;
  }

  var_9f459f28678c13e0.requestid = activity_instance namespace_76de21d55cf80789::function_92b671064b0b1ce2("enc_vol_mine_zombie_player_flood", 0, 1, 1, 1);
  namespace_76de21d55cf80789::function_52d1342183200a8f(var_9f459f28678c13e0.requestid, &function_abca723e2719e60);
  namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(var_9f459f28678c13e0.requestid, &function_ec1428e869bfc8a5, var_9f459f28678c13e0);
  namespace_76de21d55cf80789::function_d33de057e760c97b(var_9f459f28678c13e0.requestid, &function_b30b746834333af7, var_9f459f28678c13e0);
  level utility::flag_wait("flag_trig_tunnels_mine_progress_01");
  wait 3;
  namespace_76de21d55cf80789::function_48582991402cac50(var_9f459f28678c13e0.requestid, 1);
  var_6438008bec7ba375 = utility::getStruct("s_obj_tunnels_mine_02", "targetname");
  activity_instance thread namespace_3e6626bdf8d0fbba::function_a8d4d78033f6456d(var_9f459f28678c13e0.requestid, var_6438008bec7ba375.origin, "flag_trig_tunnels_mine_progress_02");
  var_9f459f28678c13e0.a_players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(var_9f459f28678c13e0.a_players.size < 3 || level.is_squad_size_small) {
    var_8980ae42c62b7a7 = 2;
  } else {
    var_8980ae42c62b7a7 = 3;
  }

  function_bbd192652d1a9e18(var_9f459f28678c13e0.requestid, var_8980ae42c62b7a7);
  function_a748fd0f51127844(var_9f459f28678c13e0.requestid, 5);
  level utility::flag_wait("flag_trig_tunnels_mine_progress_02");
  waitframe();
  var_6438008bec7ba375 = utility::getStruct("s_obj_tunnels_mine_02_jumpdown", "targetname");
  activity_instance thread namespace_3e6626bdf8d0fbba::function_a8d4d78033f6456d(var_9f459f28678c13e0.requestid, var_6438008bec7ba375.origin, "flag_trig_tunnels_mine_gate_02_complete");
  var_9f459f28678c13e0.a_players = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(var_9f459f28678c13e0.a_players.size < 3 || level.is_squad_size_small) {
    var_8980ae42c62b7a7 = 3;
  } else {
    var_8980ae42c62b7a7 = 5;
  }

  function_bbd192652d1a9e18(var_9f459f28678c13e0.requestid, var_8980ae42c62b7a7);
  function_a748fd0f51127844(var_9f459f28678c13e0.requestid, 4);
  level utility::flag_wait("flag_trig_tunnels_mine_gate_02_complete");

  if(isDefined(var_9f459f28678c13e0.requestid)) {
    ai_spawn_director::function_c0dbeea93ba5e2fe(var_9f459f28678c13e0.requestid, 0, 1);
  }
}

function function_ec1428e869bfc8a5(requestid, userdata) {
  if(level utility::flag("flag_trig_tunnels_mine_gate_02_complete")) {
    return false;
  }

  return true;
}

function function_bcd53f98928f5c51() {
  self endon(#"death");

  if(!isalive(self) || !isai(self)) {
    return;
  }

  scene_struct = self.sceneobjectdata.sceneroot;
  scene_struct namespace_3e6626bdf8d0fbba::function_d65cdd8f6bd452b(self);
  self.team = "team_two_hundred";
  namespace_3e6626bdf8d0fbba::function_54a189c04c75a149(1, 2048);
  zombie_utils::function_dfae6a5bd222c586(&namespace_3e6626bdf8d0fbba::function_6fd9eb6c8ad80bbc);

  if(utility::percent_chance(75)) {
    move_speed = "run";
  } else {
    move_speed = "sprint";
  }

  zombie_utils::function_a8ce00e0448cb6f0(move_speed, "mine_zombie", 25);

  if(isDefined(scene_struct) && isDefined(scene_struct.var_b60496d5b429ae0f)) {
    utility::flag_wait(scene_struct.var_b60496d5b429ae0f);
  }

  thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(1024, 2048);
  level utility::flag_wait("flag_tunnels_pit_complete");
  self notify(#"hash_fc42fb143ecc3617");
  waitframe();
  thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
}

function function_abca723e2719e60(requestid, userdata, agent, data) {
  agent callback::callback("on_mine_ai_spawned");
  agent.team = "team_two_hundred";
  agent namespace_3e6626bdf8d0fbba::function_54a189c04c75a149(1, 2048);
  agent zombie_utils::function_dfae6a5bd222c586(&namespace_3e6626bdf8d0fbba::function_6fd9eb6c8ad80bbc);

  if(utility::percent_chance(75)) {
    move_speed = "run";
  } else {
    move_speed = "sprint";
  }

  agent zombie_utils::function_a8ce00e0448cb6f0(move_speed, "mine_zombie", 25);
  agent thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(768, 1536);
  level utility::flag_wait("flag_tunnels_pit_complete");
  agent notify(#"hash_fc42fb143ecc3617");
  waitframe();
  agent thread namespace_3e6626bdf8d0fbba::ai_delete_when_out_of_sight(512, 1024);
}

function function_b30b746834333af7(requestid, userdata) {
  if(level utility::flag("flag_trig_tunnels_mine_gate_02_complete")) {
    iprintlnbold("<dev string:xc0>");

    return true;
  }

  return false;
}

function function_d17e65506d4163c9() {}

function private function_5868e9f25176a726(player) {
  player endon(#"disconnect");
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  player childthread namespace_3e6626bdf8d0fbba::function_57180a47f178d6d6("trig_tunnels_mine_progress_03", "flag_trig_tunnels_mine_progress_03");
  player childthread namespace_3e6626bdf8d0fbba::function_57180a47f178d6d6("trig_tunnels_mine_gate_02_begin", "flag_trig_tunnels_mine_gate_02_begin");

  foreach(obj_id in activity_instance.var_b8a81212f5cac515) {
    objective_removeclientfrommask(obj_id, player);
  }

  if(!player.var_b562cf166ddfb76b) {
    player.var_b562cf166ddfb76b = spawnStruct();
  }

  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_TUNNELS_MINE_ESCAPE");
  player.var_b562cf166ddfb76b.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_tunnels_mine_01", player, 16, undefined, undefined, "active");
  player utility::ent_flag_wait("flag_ent_tunnels_mine_gate_01_reached");
  ob_story_mission_utils::function_356faab252b1720a(player.var_b562cf166ddfb76b.obj_id);
  waitframe();
  level utility::flag_wait_or_timeout("flag_tunnels_mine_gate_01_interact", 10);

  if(!utility::flag("flag_tunnels_mine_gate_01_interact")) {
    e_tunnels_mine_gate_01_interact = namespace_3e6626bdf8d0fbba::get_scriptable("e_tunnels_mine_gate_01_interact", #targetname);
    player.var_b562cf166ddfb76b.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a(e_tunnels_mine_gate_01_interact.origin, player, 72, undefined, "sat_ob_objectivemarker_storymissionmain");
    level utility::flag_wait("flag_tunnels_mine_gate_01_interact");
    ob_story_mission_utils::function_356faab252b1720a(player.var_b562cf166ddfb76b.obj_id);
    waitframe();
  }

  player.var_b562cf166ddfb76b.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_tunnels_mine_02", player, 16, undefined, undefined, "active");
  player utility::ent_flag_wait("flag_trig_tunnels_mine_progress_03");
  ob_story_mission_utils::function_356faab252b1720a(player.var_b562cf166ddfb76b.obj_id);
  waitframe();
  player.var_b562cf166ddfb76b.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_tunnels_mine_03", player, 16, undefined, undefined, "active");
  player utility::ent_flag_wait("flag_trig_tunnels_mine_gate_02_begin");
  ob_story_mission_utils::function_356faab252b1720a(player.var_b562cf166ddfb76b.obj_id);
  waitframe();
  level utility::flag_wait("flag_tunnels_mine_gate_02_walkway_vo_callout");

  if(!player utility::ent_flag("flag_ent_tunnels_mine_gate_02_walkway")) {
    player.var_b562cf166ddfb76b.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_tunnels_mine_04", player, 52, undefined, undefined, "active");
    player utility::ent_flag_wait_any("flag_ent_tunnels_mine_gate_02_walkway", "flag_ent_tunnels_mine_gate_02_complete");
    ob_story_mission_utils::function_356faab252b1720a(player.var_b562cf166ddfb76b.obj_id);
    waitframe();
  }

  if(player utility::ent_flag("flag_ent_tunnels_mine_gate_02_walkway") && !utility::flag("flag_tunnels_mine_gate_02_interact")) {
    e_tunnels_mine_gate_02_interact = namespace_3e6626bdf8d0fbba::get_scriptable("e_tunnels_mine_gate_02_interact", #targetname);
    player.var_b562cf166ddfb76b.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a(e_tunnels_mine_gate_02_interact.origin, player, 68, undefined, "sat_ob_objectivemarker_storymissionmain");

    while(!utility::flag("flag_tunnels_mine_gate_02_interact") && !player utility::ent_flag("flag_ent_tunnels_mine_gate_02_complete")) {
      waitframe();
    }

    if(player.var_b562cf166ddfb76b.obj_id) {
      ob_story_mission_utils::function_356faab252b1720a(player.var_b562cf166ddfb76b.obj_id);
      waitframe();
    }
  }

  player.var_b562cf166ddfb76b.obj_id = namespace_3e6626bdf8d0fbba::function_70fecc661764c00a("s_obj_tunnels_mine_05", player, 16, undefined, undefined, "active");
  level utility::flag_wait("flag_tunnels_mine_complete");
  ob_story_mission_utils::function_df17069800bcd43();
  ob_story_mission_utils::function_356faab252b1720a(player.var_b562cf166ddfb76b.obj_id);
}

function private function_20d579339e91eb4(params) {
  player = self;

  if(level.var_3ce1f8d9700aaa07) {
    switch (level.var_3ce1f8d9700aaa07) {
      case #"hash_998da8664b8a5a0e":
        player utility::ent_flag_set("flag_ent_tunnels_mine_gate_02_walkway");
      case #"hash_998dab664b8a5ec7":
        player utility::ent_flag_set("flag_trig_tunnels_mine_gate_02_begin");
      case #"hash_998a8a664b87ec3d":
      case #"hash_998daa664b8a5d34":
      case #"hash_998dad664b8a61ed":
        player utility::ent_flag_set("flag_trig_tunnels_mine_progress_03");
      case #"hash_998a83664b87e138":
        player utility::ent_flag_set("flag_ent_tunnels_mine_gate_01_reached");
      default:
        break;
    }
  }
}