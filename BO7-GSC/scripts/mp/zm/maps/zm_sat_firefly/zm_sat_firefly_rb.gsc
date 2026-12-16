/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_rb.gsc
*******************************************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_pap_quest.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_b9691a2744ac19af;

function init() {
  setdvarifuninitialized(@ "hash_e0341a7c41406166", 0);
  level thread namespace_9d47e1ec96f27741::init();
  level.var_f47ecf60e4790ad6 = &function_78073dd15738fe39;
  level callback::add(#"on_ai_killed", &function_64ba753a3f85d3de);
  level callback::add(#"on_ai_killed", &function_b2878afa92fd2d60);
  level callback::add("vo_callisto_zombeee_attack", &function_528e057914fed5a5);
  level thread function_4dceaa84131d1d9d();
  zm_vo::function_8464c50734af5965();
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

  level utility::flag_wait("loading_screen_over");
  wait 3;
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

  if(var_43b5b87b6808b146 == var_5771ab8d3e43fce2 && !level zm_save::function_1dda3554974a999e()) {
    zm_quest::function_d5ef98341fd6a057([#"match_start"]);
    player_banter::function_3b5ae9db63bad39(#"match_start");
  }

  utility::flag_set("match_start_vo_done");

  if(var_43b5b87b6808b146 < var_1f21a9995de8764e) {
    level utility::function_3be250f0ba0da4f6("on_round_end", 5);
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
    level utility::function_3be250f0ba0da4f6("on_round_end", 5);
  }

  var_8d885b4aed0bef01 = zm_utility::get_round_number();
  var_43b5b87b6808b146 = var_8d885b4aed0bef01;

  if(var_43b5b87b6808b146 == var_1ac278717413299b) {
    level utility::flag_set("end_of_round_vo_playing");
    zm_quest::function_d5ef98341fd6a057([#"hash_241f6e5868eba594"]);
    level utility::flag_clear("end_of_round_vo_playing");
  }

  if(var_43b5b87b6808b146 < var_ef31a32ebb74f948) {
    level utility::function_3be250f0ba0da4f6("on_round_end", 5);
  }

  var_8d885b4aed0bef01 = zm_utility::get_round_number();
  var_43b5b87b6808b146 = var_8d885b4aed0bef01;

  if(var_43b5b87b6808b146 == var_ef31a32ebb74f948) {
    level utility::flag_set("end_of_round_vo_playing");
    zm_quest::function_d5ef98341fd6a057([#"hash_241f6f5868eba747"]);
    player_banter::function_3b5ae9db63bad39(#"hash_241f6f5868eba747");
    level utility::flag_clear("end_of_round_vo_playing");
  }

  var_b2bd285c13e33852 = 7;
  var_9b1200395baea90e = var_43b5b87b6808b146;

  while(true) {
    level utility::function_3be250f0ba0da4f6("on_round_end", 5);

    if(utility::flag("firefly_skip_round_vo") || utility::flag("special_round_vo_active")) {
      continue;
    }

    if(zm_vo::function_5600317993be908b() == 1) {
      if(var_9b1200395baea90e > var_b2bd285c13e33852) {
        level utility::flag_set("solo_firefly_round_vo_done");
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

function private function_9e4dcbd2ff52b5ce(var_55f7b3d19fbd8c26) {
  if(!isDefined(var_55f7b3d19fbd8c26)) {
    return;
  }

  if(!isDefined(level.var_1b323becf32147a1["weaver_and_grey"])) {
    level.var_1b323becf32147a1["weaver_and_grey"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["weaver_and_carver"])) {
    level.var_1b323becf32147a1["weaver_and_carver"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["weaver_and_maya"])) {
    level.var_1b323becf32147a1["weaver_and_maya"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["grey_and_carver"])) {
    level.var_1b323becf32147a1["grey_and_carver"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["grey_and_maya"])) {
    level.var_1b323becf32147a1["grey_and_maya"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["carver_and_maya"])) {
    level.var_1b323becf32147a1["carver_and_maya"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["richtofen_and_dempsey"])) {
    level.var_1b323becf32147a1["richtofen_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["richtofen_and_takeo"])) {
    level.var_1b323becf32147a1["richtofen_and_takeo"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["richtofen_and_nikolai"])) {
    level.var_1b323becf32147a1["richtofen_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["dempsey_and_takeo"])) {
    level.var_1b323becf32147a1["dempsey_and_takeo"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["dempsey_and_nikolai"])) {
    level.var_1b323becf32147a1["dempsey_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["takeo_and_nikolai"])) {
    level.var_1b323becf32147a1["takeo_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["weaver_and_richtofen"])) {
    level.var_1b323becf32147a1["weaver_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["weaver_and_dempsey"])) {
    level.var_1b323becf32147a1["weaver_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["weaver_and_takeo"])) {
    level.var_1b323becf32147a1["weaver_and_takeo"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["weaver_and_nikolai"])) {
    level.var_1b323becf32147a1["weaver_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["grey_and_richtofen"])) {
    level.var_1b323becf32147a1["grey_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["grey_and_dempsey"])) {
    level.var_1b323becf32147a1["grey_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["grey_and_takeo"])) {
    level.var_1b323becf32147a1["grey_and_takeo"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["grey_and_nikolai"])) {
    level.var_1b323becf32147a1["grey_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["carver_and_richtofen"])) {
    level.var_1b323becf32147a1["carver_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["carver_and_dempsey"])) {
    level.var_1b323becf32147a1["carver_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["carver_and_takeo"])) {
    level.var_1b323becf32147a1["carver_and_takeo"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["carver_and_nikolai"])) {
    level.var_1b323becf32147a1["carver_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["maya_and_richtofen"])) {
    level.var_1b323becf32147a1["maya_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["maya_and_dempsey"])) {
    level.var_1b323becf32147a1["maya_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["maya_and_takeo"])) {
    level.var_1b323becf32147a1["maya_and_takeo"] = 1;
  }

  if(!isDefined(level.var_1b323becf32147a1["maya_and_nikolai"])) {
    level.var_1b323becf32147a1["maya_and_nikolai"] = 1;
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
    var_fd1b7ff5802cd4e = hashcat(#"hash_878ce778d8cfb22e", var_52d7c3a2b6f412a0, "_", level.var_1b323becf32147a1[var_52d7c3a2b6f412a0]);

    if(player_banter::function_59ab3c2fe1424d34(var_fd1b7ff5802cd4e)) {
      b_success = player_banter::function_3b5ae9db63bad39(var_fd1b7ff5802cd4e, var_55f7b3d19fbd8c26.a_players);

      if(b_success) {
        level.var_1b323becf32147a1[var_52d7c3a2b6f412a0]++;
      }
    }
  }
}

function private function_ef88afc852229531(var_f1fbc291f2430b1e) {
  foreach(player in level.players) {
    if(var_f1fbc291f2430b1e) {
      player val::reset("firefly_round_vo", "allow_battlechatter_vo");
      continue;
    }

    player val::set("firefly_round_vo", "allow_battlechatter_vo", 0);
  }
}

function private function_509cccd57cd28382() {
  if(!isDefined(level.var_1b323becf32147a1)) {
    return false;
  }

  foreach(var_8ed3de8e9e45dcb8 in level.var_1b323becf32147a1) {
    if(var_8ed3de8e9e45dcb8 <= 4) {
      return false;
    }
  }

  if(!level utility::flag("solo_firefly_round_vo_done")) {
    return false;
  }

  return true;
}

function function_64ba753a3f85d3de(params) {
  if(self.subclass == "zombie_callisto") {
    player = params.eattacker;

    if(isPlayer(player) && player.var_dd8181302015d608 === 1) {
      return;
    }

    if(isPlayer(player) && !utility::flag("first_time_kill_callisto_vo")) {
      utility::flag_set("first_time_kill_callisto_vo");
      utility::flag_set("playing_first_time_kill_callisto_vo");
      var_db75d3de862ce072 = player_banter::function_3b5ae9db63bad39(#"hash_435d561ecb2b65e2", [player]);

      if(var_db75d3de862ce072) {
        if(isPlayer(player)) {
          var_6e65d36d160ec212 = getplayersinradius(player.origin, 1000, undefined, 1, [player]);

          foreach(i, other_player in var_6e65d36d160ec212) {
            if(zm_vo::function_5cf61b74062b7a8b(other_player, player)) {
              var_6e65d36d160ec212[i] = -1;
            }
          }

          var_6e65d36d160ec212 = arrayremove(var_6e65d36d160ec212, -1);
          nearby_player = utility::array_random(var_6e65d36d160ec212);

          if(isPlayer(nearby_player)) {
            var_13373272690692d0 = player_banter::function_3b5ae9db63bad39(#"hash_435d561ecb2b65e2", [nearby_player]);
          }
        }

        level callback::remove(#"on_ai_killed", &function_64ba753a3f85d3de);
        utility::flag_clear("playing_first_time_kill_callisto_vo");
        return;
      }

      utility::flag_clear("first_time_kill_callisto_vo");
      utility::flag_clear("playing_first_time_kill_callisto_vo");
    }
  }
}

function function_b2878afa92fd2d60(params) {
  if(self.subclass == "zombie_shade") {
    player = params.eattacker;

    if(isPlayer(player) && player.var_dd8181302015d608 === 1) {
      return;
    }

    if(isPlayer(player) && !utility::flag("first_time_kill_shade_vo")) {
      utility::flag_set("first_time_kill_shade_vo");
      utility::flag_set("playing_first_time_kill_shade_vo");
      var_db75d3de862ce072 = player_banter::function_3b5ae9db63bad39(#"hash_c4ddcadcb896013c", [player]);

      if(var_db75d3de862ce072) {
        if(isPlayer(player)) {
          var_6e65d36d160ec212 = getplayersinradius(player.origin, 1000, undefined, 1, [player]);

          foreach(i, other_player in var_6e65d36d160ec212) {
            if(zm_vo::function_5cf61b74062b7a8b(other_player, player)) {
              var_6e65d36d160ec212[i] = -1;
            }
          }

          var_6e65d36d160ec212 = arrayremove(var_6e65d36d160ec212, -1);
          nearby_player = utility::array_random(var_6e65d36d160ec212);

          if(isPlayer(nearby_player)) {
            var_13373272690692d0 = player_banter::function_3b5ae9db63bad39(#"hash_c4ddcadcb896013c", [nearby_player]);
          }
        }

        level callback::remove(#"on_ai_killed", &function_b2878afa92fd2d60);
        utility::flag_clear("playing_first_time_kill_shade_vo");
        return;
      }

      utility::flag_clear("first_time_kill_shade_vo");
      utility::flag_clear("playing_first_time_kill_shade_vo");
    }
  }
}

function function_528e057914fed5a5(sparams) {
  if(!isPlayer(sparams.var_d5448911a0c81f60) || utility::flag("callisto_first_time_zombeee_attacked")) {
    return;
  }

  if(!sparams.var_d5448911a0c81f60 zm_vo::function_c8eac744bb525580()) {
    return;
  }

  utility::flag_set("callisto_first_time_zombeee_attacked");
  sparams.var_d5448911a0c81f60 player_banter::function_3b5ae9db63bad39(#"hash_83cce9249bf09db1");
  level callback::remove("vo_callisto_zombeee_attack", &function_528e057914fed5a5);
}

function private function_78073dd15738fe39(attacker, battlechatter) {
  if(attacker zm_vo::function_c8eac744bb525580() && (battlechatter == #"bc_zm_firstkill_callisto" || battlechatter == #"bc_zm_firstkill_shade")) {
    return false;
  }

  return true;
}