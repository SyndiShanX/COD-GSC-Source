/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_rb.gsc
*************************************************************/

#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_telescope_cs.gsc;
#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_telescope.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_quest_pap_cs.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_quest_pap.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_laser_trap_create_script.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\traps\rocket_trap.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\systems\zm_music.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_quest_wwq_cs.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_quest_mq_cs.gsc;
#using scripts\mp\zm\systems\zm_round_accelerant.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_quest_wwq.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_boss_fight.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_rocket_trap_create_script.gsc;
#using scripts\mp\zm\maps\zm_sat_ruby\zm_sat_ruby_quest_boss_cs.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\mp\zm\traps\laser_trap.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_78a6b916b648f6d6;

function init() {
  level._effect["mars_cam_vfx"] = loadfxasset("vfx_sat_levels_zm_ruby_sand_dust_blowing_mars_cam");
  level thread namespace_9f30f5390242b251::function_84fea488c9cd2064();
  level.var_7315ae0dd159a3d6 = 1;
  level thread namespace_9d4f19770614a08d::init();
  level thread namespace_973ae59d4a5d5a8::init();
  level thread namespace_1e6fcc9c26ae586d::main();
  level thread zm_sat_ruby_laser_trap_create_script::main();
  level thread namespace_d5b50a63442b1dde::init();
  level thread namespace_504b64369a764399::main();
  level thread namespace_704560e808b959da::init();
  level thread zm_sat_ruby_quest_pap_cs::main();
  level thread namespace_b89d1ee83dae80f2::init();
  level thread zm_sat_ruby_quest_wwq_cs::main();
  level thread zm_sat_ruby_quest_mq_cs::main();
  level thread zm_sat_ruby_quest_boss_cs::main();
  level thread zm_round_spawning::function_c134fd55f45903e6(%"hash_436b547f80a21bea");
  level.var_cc5333971c918a27 = ["zone_temple", "zone_temple_center", "zone_temple_left", "zone_temple_right", "zone_temple_tech", "zone_temple_displays"];
  level callback::add("zone_changed", &function_50102e6d6b9832c9);
  level thread namespace_3a4065374e79757b::function_e2da5400b2dd2d1c("temple", ["zone_temple"], #"enter_mars");
  level thread namespace_3a4065374e79757b::function_e2da5400b2dd2d1c("orrery", ["zone_orrery", "zone_orrery_lower"], #"enter_orrery");
  level.var_f47ecf60e4790ad6 = &function_78073dd15738fe39;
  level thread function_4dceaa84131d1d9d();
  level thread function_dde06d1030571c6f();
  level thread function_7ad9fdd575a56d68();
}

function function_7ad9fdd575a56d68() {
  if(!game_utility::function_21211f3255f8ea58()) {
    return;
  }

  level waittill(#"loading_screen_over");
  namespace_8e068254785149ca::function_16340aacd29be271(1);
}

function private function_78073dd15738fe39(attacker, battlechatter) {
  if(attacker zm_vo::function_c8eac744bb525580() && battlechatter == #"bc_zm_firstkill_galileo") {
    return false;
  }

  return true;
}

function private function_4dceaa84131d1d9d() {
  if(level.gametypebundle.var_3a3d08ee9ea8932a) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  level.var_bbe2ae9963c25f75[level.var_bbe2ae9963c25f75.size] = "end_of_round_vo_playing";
  level.var_bbe2ae9963c25f75[level.var_bbe2ae9963c25f75.size] = "special_round_vo_active";
  level endon(#"game_ended");

  if(level.var_1966f5a02567559c) {
    utility::flag_wait("alt_mode_start_vo_done");
  }

  level utility::flag_wait("begin_round_logic");
  overlord::function_b606cb1cebb2a4f5("zm_sat_ruby_dialogue_overlord");
  wait 7;
  level thread function_15f0ebdcdf27755();
  var_8d885b4aed0bef01 = zm_utility::get_round_number();
  var_43b5b87b6808b146 = var_8d885b4aed0bef01;

  if(zm_save::function_1dda3554974a999e()) {
    var_43b5b87b6808b146 = var_8d885b4aed0bef01 - 1;
    var_43b5b87b6808b146 = int(clamp(var_43b5b87b6808b146, 1, var_8d885b4aed0bef01));
  }

  var_5771ab8d3e43fce2 = 1;
  var_1f21a9995de8764e = 2;
  var_1ac278717413299b = 3;
  var_ef31a32ebb74f948 = 4;
  var_65e988690474ed1 = 6;

  if(var_43b5b87b6808b146 == var_5771ab8d3e43fce2 && !level zm_save::function_1dda3554974a999e()) {
    zm_quest::function_d5ef98341fd6a057([#"match_start"]);
    player_banter::function_3b5ae9db63bad39(#"match_start");
  }

  utility::flag_set("match_start_vo_done");

  if(var_43b5b87b6808b146 < var_1f21a9995de8764e) {
    level utility::function_3be250f0ba0da4f6("on_round_end", var_65e988690474ed1);
  }

  var_8d885b4aed0bef01 = zm_utility::get_round_number();
  var_43b5b87b6808b146 = var_8d885b4aed0bef01;

  if(var_43b5b87b6808b146 == var_1f21a9995de8764e) {
    level utility::flag_set("end_of_round_vo_playing");
    zm_quest::function_d5ef98341fd6a057([#"hash_241f715868ebaaad"]);
    player_banter::function_3b5ae9db63bad39(#"hash_241f715868ebaaad");
    level utility::flag_clear("end_of_round_vo_playing");
  }

  if(var_43b5b87b6808b146 < var_1ac278717413299b) {
    level utility::function_3be250f0ba0da4f6("on_round_end", var_65e988690474ed1);
  }

  var_8d885b4aed0bef01 = zm_utility::get_round_number();
  var_43b5b87b6808b146 = var_8d885b4aed0bef01;

  if(var_43b5b87b6808b146 == var_1ac278717413299b) {
    level utility::flag_set("end_of_round_vo_playing");
    zm_quest::function_d5ef98341fd6a057([#"hash_241f6e5868eba594"]);
    player_banter::function_3b5ae9db63bad39(#"hash_241f6e5868eba594");
    level utility::flag_clear("end_of_round_vo_playing");
  }

  var_f490fa6dad266b61 = 6;
  var_9b1200395baea90e = var_43b5b87b6808b146;

  while(true) {
    level utility::function_3be250f0ba0da4f6("on_round_end", var_65e988690474ed1);
    waitframe();

    if(utility::flag("ruby_skip_round_vo") || utility::flag("special_round_vo_active")) {
      continue;
    }

    if(zm_vo::function_5600317993be908b() == 1) {
      if(var_9b1200395baea90e > var_f490fa6dad266b61) {
        level utility::flag_set("solo_ruby_round_vo_done");
        continue;
      }

      function_ef88afc852229531(0);
      zm_quest::function_8934bb2a9028bdc5();
      var_8984c1f1eeea88ec = hashcat(#"hash_878ce778d8cfb22e", var_9b1200395baea90e, "_solo");
      level utility::flag_set("end_of_round_vo_playing");
      var_db75d3de862ce072 = player_banter::function_59ab3c2fe1424d34(var_8984c1f1eeea88ec) && player_banter::function_3b5ae9db63bad39(var_8984c1f1eeea88ec);
      level utility::flag_clear("end_of_round_vo_playing");

      if(var_db75d3de862ce072) {
        var_9b1200395baea90e++;
      }

      function_ef88afc852229531(1);
    } else if(zm_vo::function_5600317993be908b() >= 2) {
      level utility::flag_set("end_of_round_vo_playing");
      function_ef88afc852229531(0);
      zm_quest::function_8934bb2a9028bdc5();
      var_55f7b3d19fbd8c26 = zm_vo::function_45cca440418fb22b();
      function_9e4dcbd2ff52b5ce(var_55f7b3d19fbd8c26);
      function_ef88afc852229531(1);
      level utility::flag_clear("end_of_round_vo_playing");
    }

    if(function_509cccd57cd28382()) {
      return;
    }
  }
}

function private function_15f0ebdcdf27755() {
  var_46cedaf8b1ad8dd7 = 1;
  var_a9b4c3e24723a338 = 1;
  var_fcb1e2f9972c3ad3 = 4;

  while(true) {
    if(var_46cedaf8b1ad8dd7 > var_fcb1e2f9972c3ad3 && var_a9b4c3e24723a338 > var_fcb1e2f9972c3ad3) {
      return;
    }

    level utility::function_3be250f0ba0da4f6("on_round_end", 5);
    var_8d885b4aed0bef01 = zm_utility::get_round_number();

    if(var_8d885b4aed0bef01 < 16) {
      continue;
    }

    var_f43eb6e734c44585 = [];

    foreach(player in level.players) {
      if(isalive(player) && (player zm_vo::function_eecd287e5dbc7e44() || player zm_vo::function_d3785c098ea1f74b())) {
        if(player zm_vo::function_eecd287e5dbc7e44() && var_46cedaf8b1ad8dd7 <= var_fcb1e2f9972c3ad3) {
          var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
        }

        if(player zm_vo::function_d3785c098ea1f74b() && var_a9b4c3e24723a338 <= var_fcb1e2f9972c3ad3) {
          var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
        }
      }
    }

    if(var_f43eb6e734c44585.size == 0) {
      continue;
    }

    player = utility::array_random(var_f43eb6e734c44585);
    utility::flag_set("ruby_skip_round_vo");
    var_db75d3de862ce072 = 0;

    if(player zm_vo::function_eecd287e5dbc7e44()) {
      var_8984c1f1eeea88ec = hashcat(#"hash_58f5caf4f85a6c96", var_46cedaf8b1ad8dd7);

      if(player_banter::function_59ab3c2fe1424d34(var_8984c1f1eeea88ec)) {
        var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(var_8984c1f1eeea88ec);

        if(var_db75d3de862ce072) {
          var_46cedaf8b1ad8dd7++;
        }
      }
    } else if(player zm_vo::function_d3785c098ea1f74b()) {
      var_8984c1f1eeea88ec = hashcat(#"hash_58f5caf4f85a6c96", var_a9b4c3e24723a338);

      if(player_banter::function_59ab3c2fe1424d34(var_8984c1f1eeea88ec)) {
        var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(var_8984c1f1eeea88ec);

        if(var_db75d3de862ce072) {
          var_a9b4c3e24723a338++;
        }
      }
    }

    wait 1;

    if(var_db75d3de862ce072) {
      a_players = getplayersinradius(player.origin, 1000, undefined, 1, var_f43eb6e734c44585);
      player_banter::function_3b5ae9db63bad39(#"hash_28e4cbdadade24f9", a_players);
    }

    utility::flag_clear("ruby_skip_round_vo");
  }
}

function function_f1a57d3cd8b53a23() {
  var_95b6d59473871cdb = getnodearray("ruby_dynamic_traversal", #script_noteworthy);

  if(var_95b6d59473871cdb.size < 0) {
    return;
  }

  foreach(var_85b597ea50b4bcc7 in var_95b6d59473871cdb) {
    num_disabled = function_30dc1efdafe7681e(var_85b597ea50b4bcc7, 0);
    assert(num_disabled > 0, "<dev string:x24>" + var_85b597ea50b4bcc7.origin);
    var_85b597ea50b4bcc7 thread function_f1115d0c53240e07();
  }
}

function function_f1115d0c53240e07() {
  level endon(#"game_ended");

  if(isDefined(self.script_flag_wait)) {
    utility::flag_wait(self.script_flag_wait);
  }

  num_enabled = function_30dc1efdafe7681e(self, 1);
  assert(num_enabled > 0);
}

function private function_9e4dcbd2ff52b5ce(var_55f7b3d19fbd8c26) {
  if(!isDefined(var_55f7b3d19fbd8c26)) {
    return;
  }

  if(!isDefined(level.var_d8ff120588da9852["weaver_and_grey"])) {
    level.var_d8ff120588da9852["weaver_and_grey"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["weaver_and_carver"])) {
    level.var_d8ff120588da9852["weaver_and_carver"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["weaver_and_maya"])) {
    level.var_d8ff120588da9852["weaver_and_maya"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["grey_and_carver"])) {
    level.var_d8ff120588da9852["grey_and_carver"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["grey_and_maya"])) {
    level.var_d8ff120588da9852["grey_and_maya"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["carver_and_maya"])) {
    level.var_d8ff120588da9852["carver_and_maya"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["richtofen_and_dempsey"])) {
    level.var_d8ff120588da9852["richtofen_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["richtofen_and_takeo"])) {
    level.var_d8ff120588da9852["richtofen_and_takeo"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["richtofen_and_nikolai"])) {
    level.var_d8ff120588da9852["richtofen_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["dempsey_and_takeo"])) {
    level.var_d8ff120588da9852["dempsey_and_takeo"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["dempsey_and_nikolai"])) {
    level.var_d8ff120588da9852["dempsey_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["takeo_and_nikolai"])) {
    level.var_d8ff120588da9852["takeo_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["weaver_and_richtofen"])) {
    level.var_d8ff120588da9852["weaver_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["weaver_and_dempsey"])) {
    level.var_d8ff120588da9852["weaver_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["weaver_and_takeo"])) {
    level.var_d8ff120588da9852["weaver_and_takeo"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["weaver_and_nikolai"])) {
    level.var_d8ff120588da9852["weaver_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["grey_and_richtofen"])) {
    level.var_d8ff120588da9852["grey_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["grey_and_dempsey"])) {
    level.var_d8ff120588da9852["grey_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["grey_and_takeo"])) {
    level.var_d8ff120588da9852["grey_and_takeo"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["grey_and_nikolai"])) {
    level.var_d8ff120588da9852["grey_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["carver_and_richtofen"])) {
    level.var_d8ff120588da9852["carver_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["carver_and_dempsey"])) {
    level.var_d8ff120588da9852["carver_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["carver_and_takeo"])) {
    level.var_d8ff120588da9852["carver_and_takeo"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["carver_and_nikolai"])) {
    level.var_d8ff120588da9852["carver_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["maya_and_richtofen"])) {
    level.var_d8ff120588da9852["maya_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["maya_and_dempsey"])) {
    level.var_d8ff120588da9852["maya_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["maya_and_takeo"])) {
    level.var_d8ff120588da9852["maya_and_takeo"] = 1;
  }

  if(!isDefined(level.var_d8ff120588da9852["maya_and_nikolai"])) {
    level.var_d8ff120588da9852["maya_and_nikolai"] = 1;
  }

  if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "weaver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "grey")) {
    var_52d7c3a2b6f412a0 = "weaver_and_grey";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "weaver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "carver")) {
    var_52d7c3a2b6f412a0 = "weaver_and_carver";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "weaver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "maya")) {
    var_52d7c3a2b6f412a0 = "weaver_and_maya";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "grey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "carver")) {
    var_52d7c3a2b6f412a0 = "grey_and_carver";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "grey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "maya")) {
    var_52d7c3a2b6f412a0 = "grey_and_maya";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "carver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "maya")) {
    var_52d7c3a2b6f412a0 = "carver_and_maya";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "richtofen") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "dempsey")) {
    var_52d7c3a2b6f412a0 = "richtofen_and_dempsey";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "richtofen") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "takeo")) {
    var_52d7c3a2b6f412a0 = "richtofen_and_takeo";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "richtofen") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "nikolai")) {
    var_52d7c3a2b6f412a0 = "richtofen_and_nikolai";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "dempsey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "takeo")) {
    var_52d7c3a2b6f412a0 = "dempsey_and_takeo";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "dempsey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "nikolai")) {
    var_52d7c3a2b6f412a0 = "dempsey_and_nikolai";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "takeo") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "nikolai")) {
    var_52d7c3a2b6f412a0 = "takeo_and_nikolai";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "weaver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "richtofen")) {
    var_52d7c3a2b6f412a0 = "weaver_and_richtofen";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "weaver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "dempsey")) {
    var_52d7c3a2b6f412a0 = "weaver_and_dempsey";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "weaver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "takeo")) {
    var_52d7c3a2b6f412a0 = "weaver_and_takeo";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "weaver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "nikolai")) {
    var_52d7c3a2b6f412a0 = "weaver_and_nikolai";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "grey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "richtofen")) {
    var_52d7c3a2b6f412a0 = "grey_and_richtofen";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "grey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "dempsey")) {
    var_52d7c3a2b6f412a0 = "grey_and_dempsey";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "grey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "takeo")) {
    var_52d7c3a2b6f412a0 = "grey_and_takeo";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "grey") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "nikolai")) {
    var_52d7c3a2b6f412a0 = "grey_and_nikolai";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "carver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "richtofen")) {
    var_52d7c3a2b6f412a0 = "carver_and_richtofen";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "carver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "dempsey")) {
    var_52d7c3a2b6f412a0 = "carver_and_dempsey";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "carver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "takeo")) {
    var_52d7c3a2b6f412a0 = "carver_and_takeo";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "carver") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "nikolai")) {
    var_52d7c3a2b6f412a0 = "carver_and_nikolai";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "maya") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "richtofen")) {
    var_52d7c3a2b6f412a0 = "maya_and_richtofen";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "maya") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "dempsey")) {
    var_52d7c3a2b6f412a0 = "maya_and_dempsey";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "maya") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "takeo")) {
    var_52d7c3a2b6f412a0 = "maya_and_takeo";
  } else if(arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "maya") && arraycontains(var_55f7b3d19fbd8c26.var_80712b7c194bb5a4, "nikolai")) {
    var_52d7c3a2b6f412a0 = "maya_and_nikolai";
  }

  if(isDefined(var_52d7c3a2b6f412a0)) {
    var_fd1b7ff5802cd4e = hashcat(#"hash_878ce778d8cfb22e", var_52d7c3a2b6f412a0, "_", level.var_d8ff120588da9852[var_52d7c3a2b6f412a0]);

    if(player_banter::function_59ab3c2fe1424d34(var_fd1b7ff5802cd4e)) {
      b_success = player_banter::function_3b5ae9db63bad39(var_fd1b7ff5802cd4e, var_55f7b3d19fbd8c26.a_players);

      if(b_success) {
        level.var_d8ff120588da9852[var_52d7c3a2b6f412a0]++;
      }
    }
  }
}

function private function_ef88afc852229531(var_f1fbc291f2430b1e) {
  foreach(player in level.players) {
    if(var_f1fbc291f2430b1e) {
      player val::reset("ruby_round_vo", "allow_battlechatter_vo");
      continue;
    }

    player val::set("ruby_round_vo", "allow_battlechatter_vo", 0);
  }
}

function private function_509cccd57cd28382() {
  if(!isDefined(level.var_d8ff120588da9852)) {
    return false;
  }

  foreach(var_94e8380c0471ddf3 in level.var_d8ff120588da9852) {
    if(var_94e8380c0471ddf3 <= 4) {
      return false;
    }
  }

  if(!level utility::flag("solo_ruby_round_vo_done")) {
    return false;
  }

  return true;
}

function function_c3ef4730eba19bb5(zone_struct, player) {
  if(issubstr(zone_struct.script_zone_name, "zone_temple")) {
    if(!player utility::ent_flag("mars_cam_vfx_played")) {
      player utility::ent_flag_set("mars_cam_vfx_played");
      playfxontagforclients(level._effect["mars_cam_vfx"], player, "j_head", player);
    }

    return;
  }

  if(player utility::ent_flag("mars_cam_vfx_played")) {
    player utility::ent_flag_clear("mars_cam_vfx_played");
    stopfxontagforclients(level._effect["mars_cam_vfx"], player, "j_head", player);
  }
}

function function_50102e6d6b9832c9(params) {
  self endon(#"disconnect");

  if(isDefined(params.zone_struct)) {
    var_5753a820a76436b0 = arraycontains(level.var_cc5333971c918a27, params.zone_struct.script_zone_name);

    if(var_5753a820a76436b0 != self.var_9fb6f9710ba1c1cb) {
      self.var_9fb6f9710ba1c1cb = var_5753a820a76436b0;
    }

    function_c3ef4730eba19bb5(params.zone_struct, self);
    waitframe();
    function_12aba09b27cd60bd();
  }
}

function function_12aba09b27cd60bd() {
  squadmates = level.teamdata[self.team]["players"];

  if(isDefined(level.squaddata[self.team][self.sessionsquadid])) {
    squadmates = level.squaddata[self.team][self.sessionsquadid].players;
  }

  foreach(player in squadmates) {
    function_8a44a3202ba804c3(player);
    player function_8a44a3202ba804c3(self);
  }
}

function function_8a44a3202ba804c3(otherplayer) {
  var_af27779c813a1fab = self.var_9fb6f9710ba1c1cb != otherplayer.var_9fb6f9710ba1c1cb;
  var_342b76d798194cae = level.calloutglobals.areaidmap[otherplayer.calloutarea] ?? -1;
  value = 2147483647 &var_342b76d798194cae + 1;
  value = value & 2147483647 | var_af27779c813a1fab << 31;
  self setclientomnvar("ui_zm_breadcrumb_squad_index_" + otherplayer.sessionuimemberindex, value);
}

function function_dde06d1030571c6f() {
  level endon(#"game_ended");
  level utility::flag_wait("power_on");
  var_74f92884ae41408b = getentitylessscriptablearray("power_door_light", #targetname);

  foreach(power_door_light in var_74f92884ae41408b) {
    power_door_light thread utility::function_32b24db3127bff40("fx", "on");
  }

  activateworldevent("we_vfx_power_door");
}