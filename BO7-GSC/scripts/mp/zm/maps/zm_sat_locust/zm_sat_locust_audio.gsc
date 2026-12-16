/********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_audio.gsc
********************************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\magicbox.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_4bfabf086cfd943e;

function main() {
  level.var_f47ecf60e4790ad6 = &function_78073dd15738fe39;
  level thread function_4dceaa84131d1d9d();
  level callback::add(#"on_ai_killed", &on_ai_killed);
  level callback::add(#"player_damaged", &on_player_damaged);
  zm_vo::function_55319be40b828f47(#"game_over", #"hash_ff1d9ee6bd314e8f");
  zm_vo::function_55319be40b828f47(#"full_ammo", #"hash_5d2e8b3394a36de8");
  zm_vo::function_55319be40b828f47(#"double_points", #"hash_5d1d7a339494ddd2");
  zm_vo::function_55319be40b828f47(#"insta_kill", #"hash_5d49713394ba0972");
  zm_vo::function_55319be40b828f47(#"fire_sale", #"hash_5d167133948eafd9");
  zm_vo::function_55319be40b828f47(#"full_armor", #"hash_5d2e7a3394a35105");
  zm_vo::function_55319be40b828f47(#"nuke", #"hash_5d31693394a569f9");
  zm_vo::function_55319be40b828f47(#"bonus_points_team", #"hash_5d23863394995de4");
  zm_vo::function_55319be40b828f47(#"full_power", #"hash_5d166e33948eaac0");
  zm_vo::function_55319be40b828f47(#"free_perk", #"hash_5ced8633946bce74");
  zm_vo::function_55319be40b828f47(#"hash_82dd371e8c64b3f7", #"hash_45fae7a6aa9bed68");
  magicbox::function_193ed9e2a7303c24(#"bunny_sound_locust");
  function_ad286c6e4fc832c1();

  debug_init();
}

function private function_ad286c6e4fc832c1() {
  level.var_c1da950cb7f84cd4 = {};
  var_82a9e1b3da572654 = {
    #var_7648c664bcdd7aaf: 0
  };
  level callback::add("zone_changed", &function_2b55d8a6555e76c8, var_82a9e1b3da572654);
  function_2aa3f04a5e8e4577(#"hash_27a67e0e4087f7f4", #"hash_52fb98f8a800e347");
  function_2aa3f04a5e8e4577(#"Downtown", #"hash_5e41c852912eec96");
  function_2aa3f04a5e8e4577(#"hash_7ee81de58dfc1ad", #"hash_30d87a2534966b9e");
  function_2aa3f04a5e8e4577(#"church", #"hash_6b2ba4665dc2b9cd");
  function_2aa3f04a5e8e4577(#"fishery", #"hash_717ad67066ea421a");
  function_2aa3f04a5e8e4577(#"robot", #"hash_52918b3ac3e7f536");
  function_2aa3f04a5e8e4577(#"foundry", #"hash_b5f7071d90df036b");
  function_2aa3f04a5e8e4577(#"lighthouse", #"hash_407c6e0aa8c069b6");
  function_2aa3f04a5e8e4577(#"shop", #"hash_f4e7a1e37ede2f5a");
  function_2aa3f04a5e8e4577(#"crypt", #"hash_aa73ba2c4b7699ba");
}

function private function_2aa3f04a5e8e4577(key, var_6f671cb667a2818c, var_6c43076207412790 = 2) {
  data = {
    #played: 0, #var_6c43076207412790: var_6c43076207412790, #var_6f671cb667a2818c: var_6f671cb667a2818c, #key: key
  };

  if(!isDefined(level.var_c1da950cb7f84cd4.var_fedd688ef0bf69fb)) {
    level.var_c1da950cb7f84cd4.var_fedd688ef0bf69fb = [];
  }

  assert(!level.var_c1da950cb7f84cd4.var_1b34103d9deb179c[key], "<dev string:x24>" + key);
  level.var_c1da950cb7f84cd4.var_fedd688ef0bf69fb[key] = data;
}

function private function_680879645d4d425c(key, player) {
  level endon(#"zm_game_over");
  player endon(#"death_or_disconnect");

  if(!isxhash(key)) {
    key = getxhash(key);
  }

  data = level.var_c1da950cb7f84cd4.var_fedd688ef0bf69fb[key];
  assert(data, "<dev string:x41>" + key);

  if(data.played) {
    return;
  }

  data.played = 1;

  if(!function_5030695d200d6d10(player)) {
    return;
  }

  player_name = player zm_vo::function_470ff6ad4f437db1();
  var_58537f517cdf289e = hashcat(data.var_6f671cb667a2818c, "_" + player_name + "_", "response");
  var_241547bac609e196 = level.var_c97699fb53d374ee.var_2b7610a66e79ac05[var_58537f517cdf289e];
  assert(var_241547bac609e196, "<dev string:x5f>" + var_58537f517cdf289e);
  played = player zm_vo::function_8c1a12974bd11f01(data.var_6f671cb667a2818c, undefined, data.var_6c43076207412790);

  if(!player || !isalive(player)) {
    return;
  }

  players = utility::get_alive_players(0);
  var_dc4fa75655c6106d = sortbydistancecullbyradius(players, player.origin, 1000);
  player_banter::function_3b5ae9db63bad39(var_58537f517cdf289e, var_dc4fa75655c6106d);
}

function private function_2b55d8a6555e76c8(params, var_d88e8ddacb18bd2e) {
  if(!isPlayer(self)) {
    return;
  }

  var_6a5a1ec697fb838f = params.zone_struct.script_zone_name;

  if(var_6a5a1ec697fb838f == "zone_shipyard_shore" || var_6a5a1ec697fb838f == "zone_shipyard_warehouse") {
    if(zm_vo::function_d3785c098ea1f74b() || zm_vo::function_7ed0a81efeb7904c() || zm_vo::function_c95e49b138c4dbe6()) {
      level thread function_680879645d4d425c(#"hash_27a67e0e4087f7f4", self);
    }

    return;
  }

  if(var_6a5a1ec697fb838f == "zone_downtown") {
    if(zm_vo::function_630da3147425980f() || zm_vo::function_d3785c098ea1f74b() || zm_vo::function_eecd287e5dbc7e44()) {
      level thread function_680879645d4d425c(#"Downtown", self);
    }

    return;
  }

  if(var_6a5a1ec697fb838f == "zone_downtown_meadhall") {
    if(zm_vo::function_91b0f0914eff4e9d() || zm_vo::function_630da3147425980f() || zm_vo::function_8d8f944f384d6c84()) {
      level thread function_680879645d4d425c(#"hash_7ee81de58dfc1ad", self);
    }

    return;
  }

  if(var_6a5a1ec697fb838f == "zone_village_church") {
    if(zm_vo::function_8d8f944f384d6c84() || zm_vo::function_91b0f0914eff4e9d() || zm_vo::function_7ed0a81efeb7904c()) {
      level thread function_680879645d4d425c(#"church", self);
    }

    return;
  }

  if(var_6a5a1ec697fb838f == "zone_fishery") {
    if(zm_vo::function_ffbc5f3a740d86ad() || zm_vo::function_91b0f0914eff4e9d() || zm_vo::function_7ed0a81efeb7904c()) {
      level thread function_680879645d4d425c(#"fishery", self);
    }

    return;
  }

  if(var_6a5a1ec697fb838f == "zone_robot_foot" || var_6a5a1ec697fb838f == "zone_robot_shoulder") {
    if(zm_vo::function_ffbc5f3a740d86ad() || zm_vo::function_8d8f944f384d6c84() || zm_vo::function_d3785c098ea1f74b()) {
      level thread function_680879645d4d425c(#"robot", self);
    }

    return;
  }

  if(var_6a5a1ec697fb838f == "zone_foundry" || var_6a5a1ec697fb838f == "zone_foundry_south") {
    if(zm_vo::function_ffbc5f3a740d86ad() || zm_vo::function_eecd287e5dbc7e44() || zm_vo::function_c95e49b138c4dbe6()) {
      level thread function_680879645d4d425c(#"foundry", self);
    }

    return;
  }

  if(var_6a5a1ec697fb838f == "zone_lighthouse") {
    if(zm_vo::function_8d8f944f384d6c84() || zm_vo::function_eecd287e5dbc7e44() || zm_vo::function_c95e49b138c4dbe6()) {
      level thread function_680879645d4d425c(#"lighthouse", self);
    }

    return;
  }

  if(var_6a5a1ec697fb838f == "zone_downtown_shop") {
    if(zm_vo::function_d3785c098ea1f74b() || zm_vo::function_ffbc5f3a740d86ad() || zm_vo::function_c95e49b138c4dbe6()) {
      if(!var_d88e8ddacb18bd2e.var_7648c664bcdd7aaf) {
        if(zm_vo::function_ffbc5f3a740d86ad() && !level.var_c1da950cb7f84cd4.var_fedd688ef0bf69fb[#"shop"].played && function_5030695d200d6d10(self)) {
          var_d88e8ddacb18bd2e.var_7648c664bcdd7aaf = 1;
          players = utility::get_alive_players(0);
          var_dc4fa75655c6106d = sortbydistancecullbyradius(players, self.origin, 1000);
          dialogue::say_dialogue(#"hash_d1077e9dc7ef56e2", var_dc4fa75655c6106d);
        }

        level thread function_680879645d4d425c(#"shop", self);
      }
    }

    return;
  }

  if(var_6a5a1ec697fb838f == "zone_village_crypt") {
    if(zm_vo::function_ffbc5f3a740d86ad() || zm_vo::function_91b0f0914eff4e9d() || zm_vo::function_eecd287e5dbc7e44()) {
      level thread function_680879645d4d425c(#"crypt", self);
    }
  }
}

function private function_78073dd15738fe39(attacker, battlechatter) {
  if((self.subclass == "zombie_karkinos" || self.subclass == "zombie_karkinos_hvt" || self.subclass == "zombie_base_luna" || self.subclass == "zombie_callisto_hvt") && attacker zm_vo::function_c8eac744bb525580()) {
    return false;
  }

  return true;
}

function private on_player_damaged(params) {
  if((params.eattacker.subclass == "zombie_karkinos" || params.eattacker.subclass == "zombie_karkinos_hvt") && !self.var_ad8055826fa308e1) {
    self endon(#"disconnect");
    self.var_ad8055826fa308e1 = 1;
    self.var_ad8055826fa308e1 = zm_vo::function_8c1a12974bd11f01(#"hash_94557d095f1b1f74");
  }
}

function private on_ai_killed(params) {
  player = params.eattacker;

  if(!isPlayer(player) || !player zm_vo::function_c8eac744bb525580()) {
    return;
  }

  player endon(#"disconnect");

  if((self.subclass == "zombie_karkinos" || self.subclass == "zombie_karkinos_hvt") && !player.var_56aabcece65c1394["zombie_karkinos"]) {
    var_284dd4a2d8657560 = "zombie_karkinos";
    var_d8b217b16b6d6afe = #"hash_677b4b742e50a27d";
    var_68749b0b487970a0 = #"hash_f9f92988a678a829";
  } else if(self.subclass == "zombie_base_luna" && !player.var_56aabcece65c1394["zombie_base_luna"]) {
    var_284dd4a2d8657560 = "zombie_base_luna";
    var_d8b217b16b6d6afe = #"hash_91a4121e28018f48";
    var_68749b0b487970a0 = #"hash_65dc226747180cee";
  } else if(self.subclass == "zombie_callisto_hvt" && !player.var_56aabcece65c1394["zombie_callisto_hvt"]) {
    var_284dd4a2d8657560 = "zombie_callisto_hvt";
    var_d8b217b16b6d6afe = #"hash_8643780d624b9c84";
    var_68749b0b487970a0 = #"hash_5bb40f83924a49aa";
  }

  if(isDefined(var_284dd4a2d8657560) && isDefined(var_d8b217b16b6d6afe) && isDefined(var_68749b0b487970a0)) {
    player.var_56aabcece65c1394[var_284dd4a2d8657560] = 1;
    wait 1;
    var_db75d3de862ce072 = player_banter::function_3b5ae9db63bad39(var_d8b217b16b6d6afe, [player]);

    if(var_db75d3de862ce072) {
      var_6e65d36d160ec212 = getplayersinradius(player.origin, 1000, undefined, 1, [player]);
      wait 1;
      player_banter::function_3b5ae9db63bad39(var_68749b0b487970a0, var_6e65d36d160ec212);
      return;
    }

    player.var_56aabcece65c1394[var_284dd4a2d8657560] = undefined;
  }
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
  overlord::function_b606cb1cebb2a4f5("zm_sat_locust_dialogue_overlord");
  wait 7;
  level thread function_14059fcc5cc36409();
  var_8d885b4aed0bef01 = zm_utility::get_round_number();
  var_43b5b87b6808b146 = var_8d885b4aed0bef01;

  if(zm_save::function_1dda3554974a999e()) {
    var_43b5b87b6808b146 = var_8d885b4aed0bef01 - 1;
    var_43b5b87b6808b146 = int(clamp(var_43b5b87b6808b146, 1, var_8d885b4aed0bef01));
  }

  var_5771ab8d3e43fce2 = 1;
  var_1f21a9995de8764e = 2;
  var_1ac278717413299b = 3;
  var_65e988690474ed1 = 6;

  if(var_43b5b87b6808b146 == var_5771ab8d3e43fce2 && !level zm_save::function_1dda3554974a999e()) {
    zm_quest::function_d5ef98341fd6a057([#"hash_a16f193a78262070", #"hash_a16f1c3a78262589", #"hash_a16f1b3a782623d6", #"hash_a16f1e3a782628ef"]);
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
    zm_quest::function_d5ef98341fd6a057([#"hash_8686c59aa5a7d204", #"hash_8686c89aa5a7d71d", #"hash_8686c79aa5a7d56a", #"hash_8686c29aa5a7cceb"]);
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
    zm_quest::function_d5ef98341fd6a057([#"hash_71771a749b594023", #"hash_71771b749b5941d6", #"hash_71771c749b594389", #"hash_71771d749b59453c"]);
    player_banter::function_3b5ae9db63bad39(#"hash_241f6e5868eba594");
    level utility::flag_clear("end_of_round_vo_playing");
  }

  var_27649968ee62b8a3 = 6;
  var_9b1200395baea90e = var_43b5b87b6808b146;

  while(true) {
    level utility::function_3be250f0ba0da4f6("on_round_end", var_65e988690474ed1);
    waitframe();

    if(utility::flag("locust_skip_round_vo") || utility::flag("special_round_vo_active") || level.var_a009ab14ee0d3223.var_3dc3592654238f63 || utility::flag("twins_dialogue_playing")) {
      continue;
    }

    if(zm_vo::function_5600317993be908b() == 1) {
      if(var_9b1200395baea90e > var_27649968ee62b8a3) {
        level utility::flag_set("solo_locust_round_vo_done");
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

function private function_14059fcc5cc36409() {
  var_31b31b24d4fa19ff = 1;
  var_63fe7dd9cff50165 = 1;
  var_46cedaf8b1ad8dd7 = 1;
  var_a9b4c3e24723a338 = 1;
  var_9086a151f20e027a = 16;

  if(zm_save::function_1dda3554974a999e()) {
    var_6470a43150d6d06a = zm_utility::get_round_number() + 2;
    var_31b31b24d4fa19ff = max(1, var_6470a43150d6d06a - var_9086a151f20e027a);
    var_63fe7dd9cff50165 = max(1, var_6470a43150d6d06a - var_9086a151f20e027a);
    var_46cedaf8b1ad8dd7 = max(1, var_6470a43150d6d06a - var_9086a151f20e027a);
    var_a9b4c3e24723a338 = max(1, var_6470a43150d6d06a - var_9086a151f20e027a);
  }

  var_824135a6ee782fd = 4;
  var_fcb1e2f9972c3ad3 = 4;

  while(true) {
    if(var_31b31b24d4fa19ff > var_824135a6ee782fd && var_63fe7dd9cff50165 > var_824135a6ee782fd && var_46cedaf8b1ad8dd7 > var_fcb1e2f9972c3ad3 && var_a9b4c3e24723a338 > var_fcb1e2f9972c3ad3) {
      return;
    }

    level utility::function_3be250f0ba0da4f6("on_round_end", 5);
    var_8d885b4aed0bef01 = zm_utility::get_round_number();

    if(var_8d885b4aed0bef01 < var_9086a151f20e027a) {
      continue;
    }

    var_f43eb6e734c44585 = [];

    foreach(player in level.players) {
      if(isalive(player) && !player::isinlaststand(player) && (player zm_vo::function_c95e49b138c4dbe6() || player zm_vo::function_7ed0a81efeb7904c() || player zm_vo::function_eecd287e5dbc7e44() || player zm_vo::function_d3785c098ea1f74b())) {
        if(player zm_vo::function_c95e49b138c4dbe6() && var_31b31b24d4fa19ff <= var_824135a6ee782fd) {
          var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
        }

        if(player zm_vo::function_7ed0a81efeb7904c() && var_63fe7dd9cff50165 <= var_824135a6ee782fd) {
          var_f43eb6e734c44585[var_f43eb6e734c44585.size] = player;
        }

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
    utility::flag_set("locust_skip_round_vo");
    var_db75d3de862ce072 = 0;

    if(player zm_vo::function_c95e49b138c4dbe6()) {
      var_8984c1f1eeea88ec = hashcat(#"hash_2981a139e677870a", var_31b31b24d4fa19ff);

      if(player_banter::function_59ab3c2fe1424d34(var_8984c1f1eeea88ec)) {
        var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(var_8984c1f1eeea88ec);

        if(var_db75d3de862ce072) {
          var_31b31b24d4fa19ff++;
        }
      }
    } else if(player zm_vo::function_7ed0a81efeb7904c()) {
      var_8984c1f1eeea88ec = hashcat(#"hash_2981a139e677870a", var_63fe7dd9cff50165);

      if(player_banter::function_59ab3c2fe1424d34(var_8984c1f1eeea88ec)) {
        var_db75d3de862ce072 = player zm_vo::function_8c1a12974bd11f01(var_8984c1f1eeea88ec);

        if(var_db75d3de862ce072) {
          var_63fe7dd9cff50165++;
        }
      }
    } else if(player zm_vo::function_eecd287e5dbc7e44()) {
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

    utility::flag_clear("locust_skip_round_vo");
  }
}

function private function_9e4dcbd2ff52b5ce(var_55f7b3d19fbd8c26) {
  if(!isDefined(var_55f7b3d19fbd8c26)) {
    return;
  }

  if(!isDefined(level.var_d8b89f987d691954["weaver_and_grey"])) {
    level.var_d8b89f987d691954["weaver_and_grey"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["weaver_and_carver"])) {
    level.var_d8b89f987d691954["weaver_and_carver"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["weaver_and_maya"])) {
    level.var_d8b89f987d691954["weaver_and_maya"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["grey_and_carver"])) {
    level.var_d8b89f987d691954["grey_and_carver"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["grey_and_maya"])) {
    level.var_d8b89f987d691954["grey_and_maya"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["carver_and_maya"])) {
    level.var_d8b89f987d691954["carver_and_maya"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["richtofen_and_dempsey"])) {
    level.var_d8b89f987d691954["richtofen_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["richtofen_and_takeo"])) {
    level.var_d8b89f987d691954["richtofen_and_takeo"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["richtofen_and_nikolai"])) {
    level.var_d8b89f987d691954["richtofen_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["dempsey_and_takeo"])) {
    level.var_d8b89f987d691954["dempsey_and_takeo"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["dempsey_and_nikolai"])) {
    level.var_d8b89f987d691954["dempsey_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["takeo_and_nikolai"])) {
    level.var_d8b89f987d691954["takeo_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["weaver_and_richtofen"])) {
    level.var_d8b89f987d691954["weaver_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["weaver_and_dempsey"])) {
    level.var_d8b89f987d691954["weaver_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["weaver_and_takeo"])) {
    level.var_d8b89f987d691954["weaver_and_takeo"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["weaver_and_nikolai"])) {
    level.var_d8b89f987d691954["weaver_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["grey_and_richtofen"])) {
    level.var_d8b89f987d691954["grey_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["grey_and_dempsey"])) {
    level.var_d8b89f987d691954["grey_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["grey_and_takeo"])) {
    level.var_d8b89f987d691954["grey_and_takeo"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["grey_and_nikolai"])) {
    level.var_d8b89f987d691954["grey_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["carver_and_richtofen"])) {
    level.var_d8b89f987d691954["carver_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["carver_and_dempsey"])) {
    level.var_d8b89f987d691954["carver_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["carver_and_takeo"])) {
    level.var_d8b89f987d691954["carver_and_takeo"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["carver_and_nikolai"])) {
    level.var_d8b89f987d691954["carver_and_nikolai"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["maya_and_richtofen"])) {
    level.var_d8b89f987d691954["maya_and_richtofen"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["maya_and_dempsey"])) {
    level.var_d8b89f987d691954["maya_and_dempsey"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["maya_and_takeo"])) {
    level.var_d8b89f987d691954["maya_and_takeo"] = 1;
  }

  if(!isDefined(level.var_d8b89f987d691954["maya_and_nikolai"])) {
    level.var_d8b89f987d691954["maya_and_nikolai"] = 1;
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
    var_fd1b7ff5802cd4e = hashcat(#"hash_878ce778d8cfb22e", var_52d7c3a2b6f412a0, "_", level.var_d8b89f987d691954[var_52d7c3a2b6f412a0]);

    if(player_banter::function_59ab3c2fe1424d34(var_fd1b7ff5802cd4e)) {
      b_success = player_banter::function_3b5ae9db63bad39(var_fd1b7ff5802cd4e, var_55f7b3d19fbd8c26.a_players);

      if(b_success) {
        level.var_d8b89f987d691954[var_52d7c3a2b6f412a0]++;
      }
    }
  }
}

function private function_ef88afc852229531(var_f1fbc291f2430b1e) {
  foreach(player in level.players) {
    if(var_f1fbc291f2430b1e) {
      player val::reset("locust_round_vo", "allow_battlechatter_vo");
      continue;
    }

    player val::set("locust_round_vo", "allow_battlechatter_vo", 0);
  }
}

function private function_509cccd57cd28382() {
  if(!isDefined(level.var_d8b89f987d691954)) {
    return false;
  }

  foreach(var_9e593b99df05ebf5 in level.var_d8b89f987d691954) {
    if(var_9e593b99df05ebf5 <= 4) {
      return false;
    }
  }

  if(!level utility::flag("solo_locust_round_vo_done")) {
    return false;
  }

  return true;
}

function function_5030695d200d6d10(player) {
  if(zm_quest::function_94cf3a4f8da2b1b7()) {
    return false;
  }

  if(utility::flag("locust_skip_round_vo")) {
    return false;
  }

  foreach(flag in level.var_bbe2ae9963c25f75) {
    if(utility::flag(flag)) {
      return false;
    }
  }

  if(player && (!player val::get("allow_battlechatter_vo") || player player_banter::function_4e1aff6241ebea8())) {
    return false;
  }

  return true;
}

function private debug_init() {
  devgui_init();
}

function private devgui_init() {
  dialogues = [];
  dialogues["<dev string:x7e>"] = ["<dev string:x81>", "<dev string:x9e>"];
  dialogues["<dev string:xbd>"] = ["<dev string:xc5>", "<dev string:xe4>", "<dev string:x103>", "<dev string:x124>", "<dev string:x143>", "<dev string:x164>", "<dev string:x185>"];
  dialogues["<dev string:x1a8>"] = ["<dev string:x1ac>", "<dev string:x1cc>", "<dev string:x1ec>", "<dev string:x20c>", "<dev string:x22e>", "<dev string:x24e>"];
  dialogues["<dev string:x26e>"] = ["<dev string:x274>", "<dev string:x294>", "<dev string:x2b4>"];
  devgui::function_9082edeb5db93280("<dev string:x2d6>");

  foreach(key, lines in dialogues) {
    foreach(line in lines) {
      devgui::function_cd4e263c1f3018ae(key + "<dev string:x2fb>" + line, "<dev string:x2fd>" + line, &function_f79c19f259858807);
    }
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_f79c19f259858807(params) {
  namespace_e495dd30b8e3f508::function_a8b578b47e763d0f(params[0]);
}

# /