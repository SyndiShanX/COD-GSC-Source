/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2080ac10818deebc.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_bf10efdf70eca790;

function private autoexec __init__system__() {
  system::register(#"locust_ee_robot_head_powerups", #"zm_quest", &pre_main, &post_main);
}

function private pre_main() {
  if(!getdvarint(@ "hash_427ebffc772911dd", 0) || isusingmatchrulesdata() && !getmatchrulesdata("zmData", "sideContentEnabled") || !getdvarint(@ "hash_deea6cf86e812719", 1)) {
    return;
  }

  level.var_852fbcfb34ffb03f = {
    #var_c0ec3c66c17f12d8: getdvarint(@ "hash_22d5d1faf881ba70", 30), #var_71c8c53d841a172e: getdvarint(@ "hash_de812270babba8be", 10), #var_941a9af8f5b5611d: 0, #var_c8266a374e72eb0f: 0
  };
  zm_quest::register_quest_step(#"locust_ee_robot_head_powerups", #"hash_c63f65e2f8d50757", &function_7d6d613ab952c071, &function_60062348e78b78d6);
  zm_quest::register_quest_step(#"locust_ee_robot_head_powerups", #"collect_powerup", &function_7d6d5e3ab952b9d8, &function_60062248e78b76a3);

  debug_init();
}

function private post_main() {
  level thread function_6c24464d39b69dd7();

  if(!getdvarint(@ "hash_427ebffc772911dd", 0) || isusingmatchrulesdata() && !getmatchrulesdata("zmData", "sideContentEnabled") || !getdvarint(@ "hash_deea6cf86e812719", 1)) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return;
  }

  level thread function_52656a106e9b00aa();
  level callback::add(#"hash_f2c79b44bf002ece", &function_8fee08bed0cdbd0a);
  zm_save::function_1f44a48caae2acbf();
  utility::flag_wait("onStartGameTypeFinished");
  level thread zm_quest::start_quest(#"locust_ee_robot_head_powerups");
}

function private function_8fee08bed0cdbd0a(params) {
  if(!level.var_852fbcfb34ffb03f.var_c8266a374e72eb0f) {
    return;
  }

  zm_quest::function_4eefe6de31f5ddab(#"locust_ee_robot_head_powerups", #"hash_ff80dd1878592328", level.var_852fbcfb34ffb03f.var_c8266a374e72eb0f);
}

function private function_7d6d613ab952c071(skipped, var_e4988207ae5366a6) {
  utility::flag_wait("pap_step_04");
  level.var_852fbcfb34ffb03f.var_c8266a374e72eb0f = (zm_save::function_1dda3554974a999e() ? zm_quest::function_73720cdf21c3cfd7(#"locust_ee_robot_head_powerups", #"hash_ff80dd1878592328") : 0) ?? 0;

  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  if(!level callback::exists(#"on_ai_killed", &function_7613e9a62797dbc8)) {
    level callback::add(#"on_ai_killed", &function_7613e9a62797dbc8);
  }

  if(!level callback::exists(#"hash_ced83715576a5279", &function_3368577f2a8a1ffc)) {
    level callback::add(#"hash_ced83715576a5279", &function_3368577f2a8a1ffc);
  }

  if(!level callback::exists("on_round_start", &on_round_start)) {
    level callback::add("on_round_start", &on_round_start);
  }

  thread function_2d44a19abf1f7824();
  utility::flag_wait(#"hash_e81a80f74f6a14e9");
}

function private function_60062348e78b78d6(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    if(!level callback::exists(#"on_ai_killed", &function_7613e9a62797dbc8)) {
      level callback::add(#"on_ai_killed", &function_7613e9a62797dbc8);
    }

    if(!level callback::exists(#"hash_ced83715576a5279", &function_3368577f2a8a1ffc)) {
      level callback::add(#"hash_ced83715576a5279", &function_3368577f2a8a1ffc);
    }

    if(!level callback::exists("on_round_start", &on_round_start)) {
      level callback::add("on_round_start", &on_round_start);
    }

    thread function_2d44a19abf1f7824();
    utility::flag_set(#"hash_e81a80f74f6a14e9");
  }
}

function private function_6c24464d39b69dd7() {
  if(!isDefined(level.var_852fbcfb34ffb03f)) {
    level.var_852fbcfb34ffb03f = {};
  }

  level.var_852fbcfb34ffb03f.var_5b765292d01d55a2 = [];
  var_47ecdfefe42d85a5 = {
    #tag_right: 2, #var_50c206c78ceeafba: 4, #zone_name: "bridge"};
  level.var_852fbcfb34ffb03f.var_5b765292d01d55a2[level.var_852fbcfb34ffb03f.var_5b765292d01d55a2.size] = var_47ecdfefe42d85a5;
  var_47ecdfefe42d85a5 = {
    #tag_right: 4, #var_50c206c78ceeafba: 2, #zone_name: "foundry"};
  level.var_852fbcfb34ffb03f.var_5b765292d01d55a2[level.var_852fbcfb34ffb03f.var_5b765292d01d55a2.size] = var_47ecdfefe42d85a5;
  var_47ecdfefe42d85a5 = {
    #tag_right: 6, #var_50c206c78ceeafba: 3, #zone_name: "dock"};
  level.var_852fbcfb34ffb03f.var_5b765292d01d55a2[level.var_852fbcfb34ffb03f.var_5b765292d01d55a2.size] = var_47ecdfefe42d85a5;
  var_47ecdfefe42d85a5 = {
    #tag_right: 4, #var_50c206c78ceeafba: 4, #zone_name: "fishery"};
  level.var_852fbcfb34ffb03f.var_5b765292d01d55a2[level.var_852fbcfb34ffb03f.var_5b765292d01d55a2.size] = var_47ecdfefe42d85a5;
  var_47ecdfefe42d85a5 = {
    #tag_right: 4, #var_50c206c78ceeafba: 6, #zone_name: "market"};
  level.var_852fbcfb34ffb03f.var_5b765292d01d55a2[level.var_852fbcfb34ffb03f.var_5b765292d01d55a2.size] = var_47ecdfefe42d85a5;
  var_47ecdfefe42d85a5 = {
    #tag_right: 5, #var_50c206c78ceeafba: 5, #zone_name: "downtown"};
  level.var_852fbcfb34ffb03f.var_5b765292d01d55a2[level.var_852fbcfb34ffb03f.var_5b765292d01d55a2.size] = var_47ecdfefe42d85a5;
  var_47ecdfefe42d85a5 = {
    #tag_right: 8, #var_50c206c78ceeafba: 5, #zone_name: "spawn"};
  level.var_852fbcfb34ffb03f.var_5b765292d01d55a2[level.var_852fbcfb34ffb03f.var_5b765292d01d55a2.size] = var_47ecdfefe42d85a5;
  var_47ecdfefe42d85a5 = {
    #tag_right: 7, #var_50c206c78ceeafba: 7, #zone_name: "lighthouse"};
  level.var_852fbcfb34ffb03f.var_5b765292d01d55a2[level.var_852fbcfb34ffb03f.var_5b765292d01d55a2.size] = var_47ecdfefe42d85a5;
  var_a0de18512017e226 = utility::getStruct("howard_fx");
  var_1241372702415c6f = spawnscriptable(%"sat_zm_prop_howard", var_a0de18512017e226.origin, var_a0de18512017e226.angles);
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_f5113db8de4e585d", var_1241372702415c6f);
  display = getEnt("rh_tube_display", #targetname);

  if(display) {
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_87e9aabcb227f6f6", display);
    utility::flag_wait("scriptables_ready");
    function_109ffc6cebe9005e();
    var_1241372702415c6f setscriptablepartstate(#"hash_9b0343d4cbaddccf", #"off");
  }

  level.var_852fbcfb34ffb03f.var_3e10181059fa258c = utility::getStructArray("<dev string:x24>");
}

function private function_2d44a19abf1f7824(var_8c49db174e2b2ee) {
  utility::flag_wait("begin_round_logic");

  if(var_8c49db174e2b2ee) {
    foreach(struct in level.var_852fbcfb34ffb03f.var_5b765292d01d55a2) {
      if(struct.zone_name == var_8c49db174e2b2ee) {
        level.var_852fbcfb34ffb03f.var_da17ef373ce44497 = struct;
        break;
      }
    }
  } else {
    level.var_852fbcfb34ffb03f.var_da17ef373ce44497 = utility::array_random(level.var_852fbcfb34ffb03f.var_5b765292d01d55a2);
  }

  function_a6d9b9981f6ffdf6();
  level thread function_91bb904503aaafd8();

  if(level.var_852fbcfb34ffb03f.var_4f4d1954fb08ab) {
    level thread function_49e04f77f9ea6d8a();
  }
}

function private function_a6d9b9981f6ffdf6() {
  squad_size = level.players.size;
  var_31ca24dc6a1c7a99 = math::lerp_fraction(1, 4, squad_size);
  var_244432712f6f896e = int(clamp(math::lerp(75, 99, var_31ca24dc6a1c7a99), 75, 99));

  switch (squad_size) {
    case 1:
      var_fb312b2f1f888ab7 = getdvarint(@ "hash_efcf6e8e07b66165", var_244432712f6f896e);
      break;
    case 2:
      var_fb312b2f1f888ab7 = getdvarint(@ "hash_6089f63680e8111a", var_244432712f6f896e);
      break;
    case 3:
      var_fb312b2f1f888ab7 = getdvarint(@ "hash_e9e343dc1ea04366", var_244432712f6f896e);
      break;
    case 4:
      var_fb312b2f1f888ab7 = getdvarint(@ "hash_1b1f952ab8adb3d5", var_244432712f6f896e);
      break;
  }

  level.var_852fbcfb34ffb03f.var_941a9af8f5b5611d = getdvarint(@ "hash_a5f7f7f96095c063", var_fb312b2f1f888ab7 ?? var_244432712f6f896e);
}

function private function_109ffc6cebe9005e() {
  level notify(#"hash_bc795fac59aa2da1");

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_87e9aabcb227f6f6")) {
    return;
  }

  display = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_87e9aabcb227f6f6");
  display hideallparts();
  display showpart("tag_origin", "sat_zm_locust_tube_clock");
  display showpart("tag_animated", "sat_zm_locust_tube_clock");
  display showpart("tag_dial", "sat_zm_locust_tube_clock");
}

function private function_91bb904503aaafd8() {
  self notify(#"hash_b15c814476f29e1d");
  self endon(#"hash_b15c814476f29e1d");
  level endon(#"game_ended");
  level.var_852fbcfb34ffb03f endon(#"hash_1ba6a13c3d7398b9");

  level endon(#"hash_51c573bc73962be4");

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_87e9aabcb227f6f6")) {
    return;
  }

  display = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_87e9aabcb227f6f6");
  var_47ecdfefe42d85a5 = level.var_852fbcfb34ffb03f.var_da17ef373ce44497;

  while(true) {
    function_109ffc6cebe9005e();
    function_77b5d50dc3c1c57d(var_47ecdfefe42d85a5.var_50c206c78ceeafba, undefined, var_47ecdfefe42d85a5.tag_right);
    wait 3;
    function_109ffc6cebe9005e();
    display function_a3c32d01af35f90e();
    var_cdf611bdd53aba36 = string(level.var_852fbcfb34ffb03f.var_941a9af8f5b5611d);
    var_1bd2cda7abace86c = var_cdf611bdd53aba36[1] ? int(var_cdf611bdd53aba36[0]) : undefined;
    var_738d52145c3e07df = var_cdf611bdd53aba36[1] ? int(var_cdf611bdd53aba36[1]) : int(var_cdf611bdd53aba36[0]);
    function_109ffc6cebe9005e();
    function_77b5d50dc3c1c57d(undefined, var_1bd2cda7abace86c, var_738d52145c3e07df);
    wait 3;
    function_109ffc6cebe9005e();
    display function_a3c32d01af35f90e();
  }
}

function private function_77b5d50dc3c1c57d(var_6d94c9c36fc04640, var_1bd2cda7abace86c, var_738d52145c3e07df, zone_name) {
  if(level.var_852fbcfb34ffb03f.var_4f4d1954fb08ab) {
    function_205909f13d613a82(var_6d94c9c36fc04640, var_1bd2cda7abace86c, var_738d52145c3e07df, zone_name);
  }

  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_87e9aabcb227f6f6")) {
    return;
  }

  display = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_87e9aabcb227f6f6");

  if(isDefined(display.var_8ccb84252d20cad6)) {
    display hidepart("tag_light_two_on_" + display.var_8ccb84252d20cad6);
  }

  if(isDefined(display.var_36618f1ca20b9aa)) {
    display hidepart("tag_light_three_on_" + display.var_36618f1ca20b9aa);
  }

  if(isDefined(display.var_13c4414693eaab59)) {
    display hidepart("tag_light_one_on_" + display.var_13c4414693eaab59);
  }

  display.var_8ccb84252d20cad6 = var_6d94c9c36fc04640;

  if(var_6d94c9c36fc04640 > -1) {
    display showpart("tag_light_two_on_" + display.var_8ccb84252d20cad6);
  }

  display.var_36618f1ca20b9aa = var_1bd2cda7abace86c;

  if(var_1bd2cda7abace86c > -1) {
    display showpart("tag_light_three_on_" + display.var_36618f1ca20b9aa);
  }

  display.var_13c4414693eaab59 = var_738d52145c3e07df;

  if(var_738d52145c3e07df > -1) {
    display showpart("tag_light_one_on_" + display.var_13c4414693eaab59);
  }

  var_1241372702415c6f = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f5113db8de4e585d");
  var_1241372702415c6f setscriptablepartstate(#"hash_9b0343d4cbaddccf", #"on");
}

function private function_a3c32d01af35f90e() {
  self notify(#"hash_57175043061bcff9");
  self endon(#"hash_57175043061bcff9");
  level endon(#"game_ended");
  level.var_852fbcfb34ffb03f endon(#"hash_1ba6a13c3d7398b9");
  end_time = gettime() + 3000;
  var_1241372702415c6f = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_f5113db8de4e585d");
  var_1241372702415c6f setscriptablepartstate(#"hash_9b0343d4cbaddccf", #"scrambling");

  while(gettime() < end_time) {
    for(i = 0; i < 3; i++) {
      switch (i) {
        case 0:
          var_71d7e91395144c95 = "one";

          if(isDefined(self.var_13c4414693eaab59)) {
            self hidepart("tag_light_one_on_" + self.var_13c4414693eaab59);
          }

          break;
        case 1:
          var_71d7e91395144c95 = "two";

          if(isDefined(self.var_8ccb84252d20cad6)) {
            self hidepart("tag_light_two_on_" + self.var_8ccb84252d20cad6);
          }

          break;
        case 2:
          var_71d7e91395144c95 = "three";

          if(isDefined(self.var_36618f1ca20b9aa)) {
            self hidepart("tag_light_one_on_" + self.var_36618f1ca20b9aa);
          }

          break;
      }

      result = randomint(10);

      for(idx = 0; idx < 10; idx++) {
        if(idx == result) {
          self showpart("tag_light_" + var_71d7e91395144c95 + "_on_" + result, "sat_zm_locust_tube_clock");

          switch (i) {
            case 0:
              self.var_13c4414693eaab59 = result;
              break;
            case 1:
              self.var_8ccb84252d20cad6 = result;
              break;
            case 2:
              self.var_36618f1ca20b9aa = result;
              break;
          }
        }
      }
    }

    wait 0.1;
    function_109ffc6cebe9005e();
  }
}

function private function_7613e9a62797dbc8(params) {
  if(function_d987d18c2dfa9582(level.var_852fbcfb34ffb03f.var_da17ef373ce44497.zone_name, params.eattacker) && function_d987d18c2dfa9582(level.var_852fbcfb34ffb03f.var_da17ef373ce44497.zone_name, self)) {
    level.var_852fbcfb34ffb03f.var_941a9af8f5b5611d--;

    if(level.var_852fbcfb34ffb03f.var_941a9af8f5b5611d == 0) {
      thread function_9b6ed19256363a41();
    }
  }
}

function private function_d987d18c2dfa9582(zone, target) {
  name = "rh_" + zone;
  triggers = getnoentvolumearray(name, #targetname);

  foreach(trigger in triggers) {
    if(isDefined(trigger) && isDefined(target) && target istouching(trigger)) {
      return true;
    }
  }

  return false;
}

function private function_9b6ed19256363a41() {
  utility::flag_set(#"hash_e81a80f74f6a14e9");
  function_109ffc6cebe9005e();
  function_fe4bde8d840009b(1);
  level.var_852fbcfb34ffb03f.var_bb102070fd93569e = 1;
  alive_players = utility::get_alive_players(0);

  foreach(player in alive_players) {
    zone = player zone_manager::get_current_zone();

    if(player.var_420915a121e1cc41 || zone.zone_name == "zone_robot_head") {
      function_d6dfdb44d41b0dc5();
      level.var_852fbcfb34ffb03f.var_bb102070fd93569e = 0;
      break;
    }
  }

  level.var_852fbcfb34ffb03f.on_cooldown = 1;
  level.var_852fbcfb34ffb03f notify(#"hash_1ba6a13c3d7398b9");
}

function private on_round_start(params) {
  if(!level.var_852fbcfb34ffb03f.on_cooldown) {
    return;
  }

  level.var_852fbcfb34ffb03f.on_cooldown = 0;
  thread function_2d44a19abf1f7824();
}

function private function_7d6d5e3ab952b9d8(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    return;
  }

  if(!level callback::exists(#"player_powerup", &function_33cd6c7139e961b4)) {
    level callback::add(#"player_powerup", &function_33cd6c7139e961b4);
  }

  utility::flag_wait(#"hash_e81a7df74f6a0fd0");
}

function private function_60062248e78b76a3(skipped, var_e4988207ae5366a6) {
  if(skipped || var_e4988207ae5366a6) {
    if(!level callback::exists(#"player_powerup", &function_33cd6c7139e961b4)) {
      level callback::add(#"player_powerup", &function_33cd6c7139e961b4);
    }

    utility::flag_set(#"hash_e81a7df74f6a0fd0");
  }
}

function private function_52656a106e9b00aa() {
  var_780999056e00e677 = [];
  var_4b2565a0a0eca0a4 = utility::getStructArray("rh_exterior_light");

  foreach(loc in var_4b2565a0a0eca0a4) {
    scriptable = spawnscriptable(%"sat_zm_prop_herman_01", loc.origin, loc.angles);
    var_780999056e00e677[var_780999056e00e677.size] = scriptable;
  }

  var_af2c5d3868f559f1 = utility::getStruct("rh_interior_ring");
  scriptable = spawnscriptable(%"sat_zm_prop_herman_02", var_af2c5d3868f559f1.origin, var_af2c5d3868f559f1.angles);
  var_780999056e00e677[var_780999056e00e677.size] = scriptable;
  namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_8f863ac9524d8ddd", var_780999056e00e677);
}

function private function_3368577f2a8a1ffc(params) {
  if(!level.var_852fbcfb34ffb03f.var_bb102070fd93569e) {
    return;
  }

  level.var_852fbcfb34ffb03f.var_bb102070fd93569e = 0;
  params.player utility::waittill_any_timeout(10, "fasttravel_finished");
  wait 1;
  function_d6dfdb44d41b0dc5();
}

function private function_d6dfdb44d41b0dc5() {
  if(namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_d3ee726726edf944")) {
    powerup = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d3ee726726edf944");
    powerup powerups::powerup_delete();
    namespace_e495dd30b8e3f508::function_7bf944a5a2b76f39(#"hash_d3ee726726edf944");
  }

  spawn_pos = utility::getStruct("rh_interior_ring");
  var_45b5c11d0702ebb8 = level callback::response(0, #"hash_4fcf8b30a92d6571", {
    #spawn_pos: spawn_pos
  });

  if(!var_45b5c11d0702ebb8) {
    var_dcef9be67174ef20 = randomint(100);

    if(var_dcef9be67174ef20 < level.var_852fbcfb34ffb03f.var_71c8c53d841a172e) {
      powerup_type = utility::array_random(["fire_sale", "free_perk"]);
    } else if(var_dcef9be67174ef20 < level.var_852fbcfb34ffb03f.var_c0ec3c66c17f12d8 + level.var_852fbcfb34ffb03f.var_71c8c53d841a172e) {
      powerup_type = utility::array_random(["double_points", "full_ammo"]);
    } else {
      powerup_type = utility::array_random(["full_power", "bonus_points_team", "full_armor"]);
    }

    var_db81c2ba733e3d87 = powerups::powerup_drop(powerup_type, spawn_pos.origin + (0, 0, 40), -1, undefined, undefined, 1);
    namespace_e495dd30b8e3f508::function_295a36ef38f5acae(#"hash_d3ee726726edf944", var_db81c2ba733e3d87);
  }

  if(level.var_852fbcfb34ffb03f.var_4f4d1954fb08ab) {
    function_953fb579fa2de5cc();
  }
}

function private function_33cd6c7139e961b4(params) {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_d3ee726726edf944")) {
    return;
  }

  powerup = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d3ee726726edf944");

  if(params.powerup != powerup) {
    return;
  }

  utility::flag_set(#"hash_e81a7df74f6a0fd0");

  if(!isDefined(level.var_852fbcfb34ffb03f.var_c8266a374e72eb0f)) {
    level.var_852fbcfb34ffb03f.var_c8266a374e72eb0f = 0;
  }

  level.var_852fbcfb34ffb03f.var_c8266a374e72eb0f++;
  level callback::callback(#"hash_97272c456c65bf4a", {
    #var_12aa272de5631c9a: level.var_852fbcfb34ffb03f.var_c8266a374e72eb0f
  });
  function_fe4bde8d840009b(0);

  level notify(#"hash_eab5031f8dc1edc7");
}

function private function_fe4bde8d840009b(var_c290e019071bf2a7 = 1) {
  state = var_c290e019071bf2a7 ? #"on" : #"off";
  var_780999056e00e677 = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_8f863ac9524d8ddd");

  foreach(light in var_780999056e00e677) {
    light setscriptablepartstate(light function_84ad2f70189ee7c3(), state);
  }
}

function private debug_init() {
  setdvarifuninitialized(@ "hash_f81424f3586934d6", 0, -1, 9);
  setdvarifuninitialized(@ "hash_ede8df46e955b3aa", 0, -1, 9);
  setdvarifuninitialized(@ "hash_4ce7e6afc42bc959", 0, -1, 9);
  setdvarifuninitialized(@ "hash_a5f7f7f96095c063", 75, 1, 99);
  zm_quest::function_bc99f123a684344f(#"locust_ee_robot_head_powerups");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2d>", "<dev string:x3a>", &function_bf212d454a923bea);
  devgui::function_581b7f2e243b8ae4("<dev string:x5e>", "<dev string:x71>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9f>", "<dev string:xc0>", &function_e5f00195e791f46c);
  devgui::function_cd4e263c1f3018ae("<dev string:xe5>", "<dev string:x109>", &function_238d655937af9d02);
  devgui::function_cd4e263c1f3018ae("<dev string:x12d>", "<dev string:x147>", &function_238d655937af9d02);
  devgui::function_cd4e263c1f3018ae("<dev string:x16a>", "<dev string:x183>", &function_238d655937af9d02);
  devgui::function_cd4e263c1f3018ae("<dev string:x1a5>", "<dev string:x1c2>", &function_238d655937af9d02);
  devgui::function_cd4e263c1f3018ae("<dev string:x1e8>", "<dev string:x207>", &function_238d655937af9d02);
  devgui::function_cd4e263c1f3018ae("<dev string:x22f>", "<dev string:x24a>", &function_238d655937af9d02);
  devgui::function_cd4e263c1f3018ae("<dev string:x26e>", "<dev string:x28a>", &function_238d655937af9d02);
  devgui::function_cd4e263c1f3018ae("<dev string:x2af>", "<dev string:x2cb>", &function_238d655937af9d02);
  devgui::function_cd4e263c1f3018ae("<dev string:x2f0>", "<dev string:x30b>", &function_238d655937af9d02);
  devgui::function_581b7f2e243b8ae4("<dev string:x32f>", "<dev string:x34c>");
  devgui::function_581b7f2e243b8ae4("<dev string:x376>", "<dev string:x395>");
  devgui::function_581b7f2e243b8ae4("<dev string:x3c1>", "<dev string:x3df>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x40a>", "<dev string:x427>", &function_cec4e1a1ee961fdc);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x455>", "<dev string:x477>", &function_5881d43b2bde718f);
  devgui::function_cd4e263c1f3018ae("<dev string:x49a>", "<dev string:x4c2>", &function_81cebcfae05e8e8c);
  devgui::function_cd4e263c1f3018ae("<dev string:x4eb>", "<dev string:x516>", &function_81cebcfae05e8e8c);
  devgui::function_cd4e263c1f3018ae("<dev string:x542>", "<dev string:x56f>", &function_81cebcfae05e8e8c);
  devgui::function_cd4e263c1f3018ae("<dev string:x59d>", "<dev string:x5c6>", &function_81cebcfae05e8e8c);
  devgui::function_cd4e263c1f3018ae("<dev string:x5f0>", "<dev string:x619>", &function_81cebcfae05e8e8c);
  devgui::function_cd4e263c1f3018ae("<dev string:x643>", "<dev string:x66d>", &function_81cebcfae05e8e8c);
  devgui::function_cd4e263c1f3018ae("<dev string:x698>", "<dev string:x6c2>", &function_81cebcfae05e8e8c);
  devgui::function_cd4e263c1f3018ae("<dev string:x6ed>", "<dev string:x714>", &function_81cebcfae05e8e8c);
  zm_quest::function_c1400a2f4670c23f();
}

function private function_205909f13d613a82(var_6d94c9c36fc04640, var_1bd2cda7abace86c, var_738d52145c3e07df, zone_name) {
  letters = [9: "<dev string:x74e>", 8: "<dev string:x74c>", 7: "<dev string:x74a>", 6: "<dev string:x748>", 5: "<dev string:x746>", 4: "<dev string:x744>", 3: "<dev string:x742>", 2: "<dev string:x740>", 1: "<dev string:x73e>", 0: "<dev string:x73c>"];

  if(var_6d94c9c36fc04640 > -1) {
    var_3e0f5d64403e68e5 = letters[var_6d94c9c36fc04640];
  }

  var_1b240df0ce147f53 = var_3e0f5d64403e68e5 ?? "<dev string:x750>";
  var_d640060fab7631ff = var_1bd2cda7abace86c ?? (isDefined(var_6d94c9c36fc04640) ? "<dev string:x751>" : "<dev string:x750>");
  text = var_1b240df0ce147f53 + var_d640060fab7631ff + var_738d52145c3e07df;

  if(!isDefined(zone_name)) {
    zone_name = level.var_852fbcfb34ffb03f.var_da17ef373ce44497.zone_name;
  }

  level notify(#"hash_bc795fac59aa2da1");
  debug::print3d((3036, 9539, 1681), text, (0, 1, 0), undefined, "<dev string:x753>", undefined, 1, 1, -10);
  debug::print3d((3036, 9539, 1681), zone_name, (0, 1, 0), undefined, "<dev string:x753>", undefined, 1, 0.5, -15);
}

function private function_953fb579fa2de5cc() {
  if(!namespace_e495dd30b8e3f508::function_3112dc4740eb8499(#"hash_d3ee726726edf944")) {
    return;
  }

  level notify(#"hash_eab5031f8dc1edc7");
  powerup = namespace_e495dd30b8e3f508::function_57c0bf693b4063cd(#"hash_d3ee726726edf944");
  debug::print3d(powerup.origin, "<dev string:x76c>", (0, 1, 0), undefined, "<dev string:x77a>", undefined, 1, 3, 50);
}

function private function_e5f00195e791f46c() {
  thread function_9b6ed19256363a41();
}

function private function_238d655937af9d02(params) {
  zone = params[0] == "<dev string:x793>" ? undefined : params[0];
  thread function_2d44a19abf1f7824(zone);
}

function private function_bf212d454a923bea() {
  if(level.var_852fbcfb34ffb03f.var_4f4d1954fb08ab) {
    level.var_852fbcfb34ffb03f.var_4f4d1954fb08ab = 0;
    level notify(#"hash_88dff8580fdd4a8d");
    level notify(#"hash_bc795fac59aa2da1");
    level notify(#"hash_eab5031f8dc1edc7");
    iprintlnbold("<dev string:x79a>");
    return;
  }

  level.var_852fbcfb34ffb03f.var_4f4d1954fb08ab = 1;
  function_953fb579fa2de5cc();
  level thread function_49e04f77f9ea6d8a();
  iprintlnbold("<dev string:x7bb>");
}

function private function_49e04f77f9ea6d8a() {
  self notify(#"hash_429c63ecddfea7d3");
  self endon(#"hash_429c63ecddfea7d3");
  level endon(#"game_ended", #"hash_88dff8580fdd4a8d");

  foreach(struct in level.var_852fbcfb34ffb03f.var_3e10181059fa258c) {
    if(struct.script_noteworthy == level.var_852fbcfb34ffb03f.var_da17ef373ce44497.zone_name) {
      var_7a573f2050303037 = struct;
      break;
    }
  }

  while(true) {
    debug::line(var_7a573f2050303037, var_7a573f2050303037.origin + (0, 0, 1000), (0, 1, 0), level.framedurationseconds, "<dev string:x7db>");
    debug::print3d(var_7a573f2050303037, "<dev string:x7f3>" + level.var_852fbcfb34ffb03f.var_941a9af8f5b5611d, (0, 1, 0), level.framedurationseconds, "<dev string:x7db>", undefined, 1, 3, 100);
    waitframe();
  }
}

function private function_cec4e1a1ee961fdc() {
  if(level.var_852fbcfb34ffb03f.var_a1571362c9a44915) {
    level.var_852fbcfb34ffb03f.var_a1571362c9a44915 = 0;
    level thread function_91bb904503aaafd8();
    iprintlnbold("<dev string:x79a>");
    return;
  }

  level.var_852fbcfb34ffb03f.var_a1571362c9a44915 = 1;
  level notify(#"hash_51c573bc73962be4");
  iprintlnbold("<dev string:x7bb>");
}

function private function_5881d43b2bde718f() {
  function_109ffc6cebe9005e();
  function_77b5d50dc3c1c57d(getdvarint(@ "hash_a9af20a4e19b6db9"), getdvarint(@ "hash_90fcab94c6a35e1d"), getdvarint(@ "hash_d4fe2875cde2493c"));
}

function private function_81cebcfae05e8e8c(params) {
  var_304291308e7c09a1 = undefined;

  foreach(zone in level.var_852fbcfb34ffb03f.var_5b765292d01d55a2) {
    if(zone.zone_name == params[0]) {
      var_304291308e7c09a1 = zone;
    }
  }

  if(var_304291308e7c09a1) {
    function_109ffc6cebe9005e();
    function_77b5d50dc3c1c57d(var_304291308e7c09a1.var_50c206c78ceeafba, undefined, var_304291308e7c09a1.tag_right);
  }
}

# /