/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2105f331571342b9.gsc
**********************************************/

#using script_6276e85e5a96fa38;
#using scripts\common\game_utility;
#using scripts\common\utility;
#using scripts\mp\bots\bots_strategy;
#using scripts\mp\bots\bots_util;

#namespace namespace_14346d439f44a158;

function capture_point(point, radius, optional_params) {
  thread function_f1e30a8a1a62aff0(point, radius, "capture", optional_params);
}

function capture_zone(point, tacpoints, var_e8cb6afcd7d2546c, optional_params) {
  assert(tacpoints.size > 0);
  assert(isDefined(var_e8cb6afcd7d2546c));

  if(!isDefined(tacpoints) || tacpoints.size == 0 || !isDefined(var_e8cb6afcd7d2546c)) {
    return;
  }

  if(gettime() == self.var_da111b928f41119f) {
    assertmsg("<dev string:x24>");
    return;
  }

  self.var_da111b928f41119f = gettime();
  optional_params["capture_object"] = var_e8cb6afcd7d2546c;
  thread function_f1e30a8a1a62aff0(point, tacpoints, "capture_zone", optional_params);
}

function function_b5f1b34e3f9d1f00(point, radius, optional_params) {
  if(!isDefined(optional_params["min_goal_time"])) {
    optional_params["min_goal_time"] = 12;
  }

  if(!isDefined(optional_params["max_goal_time"])) {
    optional_params["max_goal_time"] = 18;
  }

  if(gettime() == self.var_cc8c0c03df773ccc) {
    assertmsg("<dev string:x73>");
    return;
  }

  self.var_cc8c0c03df773ccc = gettime();
  thread function_f1e30a8a1a62aff0(point, radius, "protect", optional_params);
}

function protect_zone(tacpoints, defend_point, uniqueid, optional_params) {
  if(!isDefined(optional_params["min_goal_time"])) {
    optional_params["min_goal_time"] = 12;
  }

  if(!isDefined(optional_params["max_goal_time"])) {
    optional_params["max_goal_time"] = 18;
  }

  if(!isDefined(optional_params["random_stance"])) {
    optional_params["random_stance"] = 1;
  }

  optional_params["uniqueID"] = uniqueid;
  thread function_f1e30a8a1a62aff0(defend_point, tacpoints, "protect_zone", optional_params);
}

function function_e344d6483dcddd0(point, radius, optional_params) {
  if(!isDefined(optional_params["min_goal_time"])) {
    optional_params["min_goal_time"] = 0;
  }

  if(!isDefined(optional_params["max_goal_time"])) {
    optional_params["max_goal_time"] = 0.01;
  }

  thread function_f1e30a8a1a62aff0(point, radius, "patrol", optional_params);
}

function guard_player(player, radius, optional_params) {
  if(!isDefined(optional_params["min_goal_time"])) {
    optional_params["min_goal_time"] = 15;
  }

  if(!isDefined(optional_params["max_goal_time"])) {
    optional_params["max_goal_time"] = 20;
  }

  if(gettime() == self.var_5406201abea46e0b) {
    assertmsg("<dev string:xc3>");
    return;
  }

  self.var_5406201abea46e0b = gettime();
  thread function_f1e30a8a1a62aff0(player, radius, "bodyguard", optional_params);
}

function function_88c3e85a65496ae0(defense_type) {
  if(arraycontains(["protect_zone", "patrol"], defense_type)) {
    return false;
  }

  return true;
}

function function_f1e30a8a1a62aff0(defendcenter, defendradius, defense_type, optional_params) {
  self notify(#"hash_945ffa0940dbb39");
  self endon(#"hash_945ffa0940dbb39");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self endon(#"hash_ee341639d000412d");

  if(gettime() == self.var_a2c26a73eb80ce70) {
    assertmsg("<dev string:x112>");
    return;
  }

  if(!isDefined(self getnearesttacpoint())) {
    wait 0.5;
  }

  if(!namespace_e4660467b9c59405::isaigameparticipant(self)) {
    assertmsg("<dev string:x16c>" + self.classname + "<dev string:x17d>");
    return;
  }

  thread function_393801d08ec25cef();

  if(isDefined(self.bot_defending) || self botgetscriptgoaltype() == "camp") {
    self botclearscriptgoal();
  }

  self.bot_defending = 1;
  self.bot_defending_type = defense_type;
  self.var_903b8c7bc2d82641 = gettime();

  if(defense_type == "capture_zone") {
    self.bot_defending_radius = undefined;
    self.bot_defending_tacpoints = defendradius;
    self.var_e7ea3e075c41e5e7 = optional_params["capture_object"];
    assert(self.bot_defending_tacpoints.size > 0);

    if(!isDefined(self.bot_defending_tacpoints) || self.bot_defending_tacpoints.size == 0) {
      function_87e8deae08ce1a0();
    }
  } else if(defense_type == "protect_zone") {
    self.bot_defending_radius = undefined;
    self.bot_defending_tacpoints = defendradius;
    self.bot_defending_zone_id = optional_params["uniqueID"];
    assert(isDefined(self.bot_defending_zone_id));
    assert(self.bot_defending_tacpoints.size > 0);

    if(!isDefined(self.bot_defending_tacpoints) || self.bot_defending_tacpoints.size == 0) {
      function_87e8deae08ce1a0();
    }
  } else {
    if(isDefined(optional_params)) {
      assert(!isDefined(optional_params["<dev string:x1f1>"]), "<dev string:x200>");
    }

    self.bot_defending_radius = defendradius;
    self.bot_defending_tacpoints = undefined;
    self.var_e7ea3e075c41e5e7 = undefined;
  }

  if(function_88c3e85a65496ae0(defense_type) && !isDefined(defendcenter)) {
    assertmsg("<dev string:x24d>");
    function_87e8deae08ce1a0();
  }

  if(namespace_e4660467b9c59405::isgameparticipant(defendcenter)) {
    self.bot_defend_player_guarding = defendcenter;
    childthread monitor_defend_player();
  } else {
    self.bot_defend_player_guarding = undefined;
    self.bot_defending_center = defendcenter;
  }

  if(self.bot_defending_type == "<dev string:x28e>") {
    if(!isDefined(self.bot_defend_player_guarding) || !namespace_e4660467b9c59405::isgameparticipant(self.bot_defend_player_guarding)) {
      assertmsg("<dev string:x298>" + self.name + "<dev string:x29e>");
    }
  }

  self botsetstance("none");
  goal_type = undefined;
  min_goal_time = 6;
  max_goal_time = 10;
  self.defense_score_flags = [];

  if(isDefined(optional_params)) {
    self.defend_entrance_index = optional_params["entrance_points_index"];
    self.var_96938511c27004a7 = optional_params["override_origin_tacpoint"];

    if(isDefined(optional_params["score_flags"])) {
      if(isarray(optional_params["score_flags"])) {
        self.defense_score_flags = optional_params["score_flags"];
      } else {
        self.defense_score_flags[0] = optional_params["score_flags"];
      }
    }

    if(isDefined(optional_params["override_goal_type"])) {
      goal_type = optional_params["override_goal_type"];
    }

    if(isDefined(optional_params["min_goal_time"])) {
      min_goal_time = optional_params["min_goal_time"];
    }

    if(isDefined(optional_params["max_goal_time"])) {
      max_goal_time = optional_params["max_goal_time"];
    }

    if(optional_params["override_watch_tacpoints"].size > 0) {
      self.var_40836c767db02487 = optional_params["override_watch_tacpoints"];
    }

    self.defend_objective_radius = optional_params["objective_radius"];
  }

  if(!isDefined(self.bot_defend_player_guarding) && function_88c3e85a65496ae0(defense_type)) {
    nearest_tacpoint = undefined;

    if(isDefined(optional_params["nearest_tacpoint_to_center"])) {
      nearest_tacpoint = optional_params["nearest_tacpoint_to_center"];
    }

    if(!isDefined(nearest_tacpoint) && isDefined(self.var_96938511c27004a7)) {
      nearest_tacpoint = self.var_96938511c27004a7;
    }

    if(!isDefined(nearest_tacpoint) && isDefined(self.var_e7ea3e075c41e5e7) && isDefined(self.var_e7ea3e075c41e5e7.nearest_tacpoint)) {
      nearest_tacpoint = self.var_e7ea3e075c41e5e7.nearest_tacpoint;
    }

    if(!isDefined(nearest_tacpoint)) {
      nearest_tacpoint = findclosesttacpointinsight(function_fc868e0989c4f585());
    }

    if(!isDefined(nearest_tacpoint)) {
      defend_center = function_fc868e0989c4f585();
      tacpoints = function_7801d05a86b06144(defend_center, 256, 0);

      for(i = 0; i < tacpoints.size; i++) {
        var_cbf6f96d37641654 = vectorNormalize(tacpoints[i].groundpos - defend_center);
        trace_start = defend_center + var_cbf6f96d37641654 * 15;

        if(sighttracepassed(trace_start, tacpoints[i].groundpos, 0, undefined)) {
          nearest_tacpoint = tacpoints[i];
          break;
        }

        wait 0.05;

        if(sighttracepassed(trace_start + (0, 0, 55), tacpoints[i].groundpos + (0, 0, 55), 0, undefined)) {
          nearest_tacpoint = tacpoints[i];
          break;
        }

        wait 0.05;
      }
    }

    self.var_ed2c61ea014d90ab = nearest_tacpoint;
    assert(isDefined(self.var_ed2c61ea014d90ab), "<dev string:x2c4>" + function_fc868e0989c4f585());
  } else if(isDefined(optional_params["nearest_tacpoint_to_center"])) {
    self.var_ed2c61ea014d90ab = optional_params["nearest_tacpoint_to_center"];
  }

  assert(min_goal_time < max_goal_time, "<dev string:x319>");
  var_6c924a8f22acd54d = level.var_60b0dc5ab729292a[defense_type];

  if(!isDefined(goal_type)) {
    goal_type = "guard";

    if(defense_type == "capture" || defense_type == "capture_zone") {
      goal_type = "objective";
    }
  }

  var_b7a608b9ed51791e = 0;
  var_5ac4a3e3e2642965 = 0;

  if(function_a7b8af932c42ceec()) {
    var_b7a608b9ed51791e = 1;
    var_5ac4a3e3e2642965 = isDefined(optional_params) && isarray(optional_params["entrance_points_index"]);
  } else if(optional_params["random_stance"]) {
    var_b7a608b9ed51791e = 1;
    var_5ac4a3e3e2642965 = 1;
  }

  var_e5c4d1f4c2205a6b = 1;

  if(optional_params["dont_leave_goal_during_combat"]) {
    var_e5c4d1f4c2205a6b = 0;
  }

  if(defense_type == "protect") {
    childthread protect_watch_allies();
  }

  for(;;) {
    waittillframeend();
    self.var_d8ee7fefe5ec03b7 = self.var_24c79f4f1d7b19ec;
    self.var_24c79f4f1d7b19ec = undefined;
    self.cur_defend_angle_override = undefined;
    self.cur_defend_point_override = undefined;
    self.cur_defend_stance = calculate_defend_stance(var_b7a608b9ed51791e, var_5ac4a3e3e2642965);
    current_goal_type = self botgetscriptgoaltype();
    var_de18d77428b85d25 = namespace_c54aa8935cdfac9f::bot_goal_can_override(goal_type, current_goal_type);

    if(!var_de18d77428b85d25) {
      wait 0.25;
      continue;
    }

    if(!self function_ad6112195cf7b0ed()) {
      wait 0.25;
      continue;
    }

    var_7d623b4a0179e909 = min_goal_time;
    var_4bacc8f6c7cfe963 = max_goal_time;
    var_e06c32053ae22d74 = 1;

    if(isDefined(self.defense_investigate_specific_point)) {
      self.cur_defend_point_override = self.defense_investigate_specific_point;
      self.defense_investigate_specific_point = undefined;
      var_e06c32053ae22d74 = 0;
      var_7d623b4a0179e909 = 1;
      var_4bacc8f6c7cfe963 = 2;
    } else if(isDefined(self.var_55a603a48d297a2d)) {
      self.var_24c79f4f1d7b19ec = self.var_55a603a48d297a2d;
      self.var_55a603a48d297a2d = undefined;
    } else {
      if(isDefined(level.aerial_danger_exists_for) && level.aerial_danger_exists_for[self.team]) {
        if(!arraycontains(self.defense_score_flags, "avoid_aerial_enemies")) {
          self.defense_score_flags[self.defense_score_flags.size] = "avoid_aerial_enemies";
        }
      }

      if(gettime() == self.var_a2c26a73eb80ce70) {
        assertmsg("<dev string:x363>" + self.var_15a01b5c0ab344ff + "<dev string:x3be>" + defense_type + "<dev string:x3d0>" + "<dev string:x3d2>" + self.var_903b8c7bc2d82641 + "<dev string:x3e8>" + gettime());
      }

      self.var_a2c26a73eb80ce70 = gettime();
      self.var_15a01b5c0ab344ff = defense_type;
      self[[var_6c924a8f22acd54d]]();
    }

    self botclearscriptgoal();
    result = "";

    if(isDefined(self.var_24c79f4f1d7b19ec) || isDefined(self.cur_defend_point_override)) {
      if(var_e06c32053ae22d74 && function_d936edca0cf34396() && !isPlayer(defendcenter) && isDefined(self.defend_entrance_index)) {
        trap_item = bots_strategy::function_c6152abaead059f6(["trap_directional", "trap", "trap_activate"]);

        if(isDefined(trap_item)) {
          entrances = bots_util::bot_get_entrances_for_stance_and_index(undefined, self.defend_entrance_index);
          bots_strategy::bot_set_ambush_trap(trap_item, entrances, self.var_ed2c61ea014d90ab);
        }
      }

      if(isDefined(self.cur_defend_point_override)) {
        yaw = undefined;

        if(isDefined(self.cur_defend_angle_override)) {
          yaw = self.cur_defend_angle_override[1];
        }

        self botsetscriptgoal(self.cur_defend_point_override, 0, goal_type, yaw);

        if(isDefined(self.defend_objective_radius)) {
          self botsetobjectiveradius(self.defend_objective_radius);
        }
      } else if(!isDefined(self.cur_defend_angle_override)) {
        self botsetscriptgoal(self.var_24c79f4f1d7b19ec, 0, goal_type);

        if(isDefined(self.defend_objective_radius)) {
          self botsetobjectiveradius(self.defend_objective_radius);
        }
      } else {
        self botsetscriptgoal(self.var_24c79f4f1d7b19ec, 0, goal_type, self.cur_defend_angle_override[1]);

        if(isDefined(self.defend_objective_radius)) {
          self botsetobjectiveradius(self.defend_objective_radius);
        }
      }

      if(var_b7a608b9ed51791e) {
        if(!(isDefined(self.var_d8ee7fefe5ec03b7) && isDefined(self.var_24c79f4f1d7b19ec)) || self.var_d8ee7fefe5ec03b7 != self.var_24c79f4f1d7b19ec) {
          self botsetstance("none");
        }
      }

      previous_goal = self botgetscriptgoal();
      self notify(#"hash_87eabab865635f44");
      namespace_c54aa8935cdfac9f::watch_tacpoints_stop();

      if(goal_type == "objective") {
        bots_strategy::defense_cautious_approach();
        self botsetawareness(1);
        self botsetflag("cautious", 0);
      }

      if(self bothasscriptgoal()) {
        current_goal = self botgetscriptgoal();

        if(namespace_c54aa8935cdfac9f::bot_vectors_are_equal(current_goal, previous_goal)) {
          result = bots_util::bot_waittill_goal_or_fail(20, "defend_force_goal_recalculation");
        }
      }

      if(result == "goal") {
        if(var_b7a608b9ed51791e) {
          self botsetstance(self.cur_defend_stance);
        }

        childthread function_b6c00c88ffde797f();
      }
    }

    if(result != "goal") {
      wait 0.25;
      continue;
    }

    wait_time = randomfloatrange(var_7d623b4a0179e909, var_4bacc8f6c7cfe963);
    result = utility::waittill_any_timeout(wait_time, "goal_changed", "script_goal_changed", "defend_force_goal_recalculation", "bad_path");

    if((result == "bad_path" || result == "goal_changed" || result == "script_goal_changed") && (self.cur_defend_stance == "crouch" || self.cur_defend_stance == "prone")) {
      self botsetstance("none");
    }

    if(result == "timeout" && !var_e5c4d1f4c2205a6b) {
      bots_util::bot_waittill_out_of_combat_or_time();
    }

    waitframe();
  }
}

function calculate_defend_stance(var_b7a608b9ed51791e, var_6eb8e63a963bfc43) {
  stance = "stand";

  if(var_b7a608b9ed51791e) {
    var_2ee24a927a361821 = 0;
    var_38c52e73628abd03 = 0;
    strategy_level = self botgetdifficultysetting("strategyLevel");

    if(strategy_level == 1) {
      var_2ee24a927a361821 = 25;
      var_38c52e73628abd03 = 55;
    } else if(strategy_level >= 2) {
      var_2ee24a927a361821 = 20;
      var_38c52e73628abd03 = 70;
    }

    choice = randomint(100);

    if(choice < var_2ee24a927a361821) {
      stance = "crouch";
    } else if(choice < var_2ee24a927a361821 + var_38c52e73628abd03) {
      stance = "prone";
    }

    var_adc92b8ca9f4ba6f = !var_6eb8e63a963bfc43;

    if(var_adc92b8ca9f4ba6f && stance == "prone") {
      var_9cc68b0fcc97a6ea = function_de6817374946a471("prone");
      var_124b4fef52a9115f = function_ac5634dcf89ab86("prone");

      if(var_124b4fef52a9115f.size >= var_9cc68b0fcc97a6ea.size) {
        stance = "crouch";
      }
    }

    if(var_adc92b8ca9f4ba6f && stance == "crouch") {
      var_ad69669117a87b2 = function_de6817374946a471("crouch");
      var_1c6f22cbb319992e = function_ac5634dcf89ab86("crouch");

      if(var_1c6f22cbb319992e.size >= var_ad69669117a87b2.size) {
        stance = "stand";
      }
    }
  }

  return stance;
}

function protect_watch_allies() {
  self notify(#"protect_watch_allies");
  self endon(#"protect_watch_allies");
  var_6f4097c330ca1f06 = [];
  minimap_radius = 1050;
  minimap_radius_sq = minimap_radius * minimap_radius;
  radius_around_point = 900;

  if(isDefined(level.protect_radius)) {
    radius_around_point = level.protect_radius;
  }

  while(true) {
    cur_time = gettime();
    var_befa24427247ef2c = function_8b897a0d8ebb3f09(self.bot_defending_center, radius_around_point);

    foreach(teammate in var_befa24427247ef2c) {
      var_ed807725186addc3 = teammate.entity_number;

      if(!isDefined(var_ed807725186addc3)) {
        var_ed807725186addc3 = teammate getentitynumber();
      }

      if(!isDefined(var_6f4097c330ca1f06[var_ed807725186addc3])) {
        var_6f4097c330ca1f06[var_ed807725186addc3] = cur_time - 1;
      }

      if(!isDefined(teammate.last_investigation_time)) {
        teammate.last_investigation_time = cur_time - 10001;
      }

      if(teammate.health == 0 && isDefined(teammate.deathtime) && cur_time - teammate.deathtime < 5000) {
        if(cur_time - teammate.last_investigation_time > 10000 && cur_time > var_6f4097c330ca1f06[var_ed807725186addc3]) {
          if(isDefined(teammate.lastattacker) && teammate.lastattacker.team == utility::get_enemy_team(self.team)) {
            if(teammate.body && distancesquared(teammate.body.origin, self.origin) < minimap_radius_sq) {
              self getenemyinfo(teammate.lastattacker, teammate.body.origin);
              var_5f5dae15306aa432 = findclosesttacpointinsight(teammate.body.origin);

              if(isDefined(var_5f5dae15306aa432)) {
                self.defense_investigate_specific_point = var_5f5dae15306aa432.groundpos;
                self notify(#"defend_force_goal_recalculation");
              }

              teammate.last_investigation_time = cur_time;
            }

            var_6f4097c330ca1f06[var_ed807725186addc3] = cur_time + 10000;
          }
        }
      }
    }

    wait(randomint(5) + 1) * 0.05;
  }
}

function function_6a6ab358b42bffed() {
  if(isDefined(self.var_40836c767db02487)) {
    return self.var_40836c767db02487;
  }

  if(function_a7b8af932c42ceec()) {
    return function_de6817374946a471(self.cur_defend_stance, 1);
  }

  if(function_d936edca0cf34396() || function_737443eaedb33690()) {
    var_ee2b73b69a2b2e6f = self getnearesttacpoint();

    if(isDefined(var_ee2b73b69a2b2e6f)) {
      entrances = bots_util::function_f3e86dad4d2f79dc("get_initial_entrances -> tacpoint nearest bot", var_ee2b73b69a2b2e6f);
    } else {
      entrances = bots_util::function_f3e86dad4d2f79dc("get_initial_entrances -> self origin", self.origin);
    }

    return entrances;
  }
}

function function_b6c00c88ffde797f() {
  self notify(#"hash_7416ee0792117e5e");
  self endon(#"hash_7416ee0792117e5e");
  self endon(#"hash_87eabab865635f44");
  self endon(#"script_goal_changed");
  var_ee2b73b69a2b2e6f = self getnearesttacpoint();
  var_361c954512198cd3 = undefined;

  if(function_a7b8af932c42ceec()) {
    var_4083c354bc68ded3 = function_6a6ab358b42bffed();
    var_361c954512198cd3 = [];

    if(isDefined(var_ee2b73b69a2b2e6f)) {
      foreach(entrance in var_4083c354bc68ded3) {
        if(tacpointsvisible(var_ee2b73b69a2b2e6f, entrance)) {
          var_361c954512198cd3[var_361c954512198cd3.size] = entrance;
        }
      }
    }

    if(var_361c954512198cd3.size == 0) {
      if(isDefined(var_ee2b73b69a2b2e6f)) {
        var_361c954512198cd3 = bots_util::function_f3e86dad4d2f79dc("watch_entrances_at_goal -> tacpoint nearest bot", var_ee2b73b69a2b2e6f);
      } else {
        var_361c954512198cd3 = bots_util::function_f3e86dad4d2f79dc("watch_entrances_at_goal -> self origin", self.origin);
      }
    }
  } else if(function_d936edca0cf34396() || function_737443eaedb33690()) {
    var_361c954512198cd3 = function_6a6ab358b42bffed();
    currentweapon = self getcurrentweapon();

    if(isDefined(var_ee2b73b69a2b2e6f) && isDefined(self.var_ed2c61ea014d90ab) && !issubstr(currentweapon.basename, "riotshield")) {
      if(tacpointsvisible(var_ee2b73b69a2b2e6f, self.var_ed2c61ea014d90ab)) {
        var_361c954512198cd3[var_361c954512198cd3.size] = self.var_ed2c61ea014d90ab;
      }
    }
  }

  if(isDefined(var_361c954512198cd3) && var_361c954512198cd3.size > 0) {
    childthread namespace_c54aa8935cdfac9f::bot_watch_tacpoints(var_361c954512198cd3);

    if(function_737443eaedb33690()) {
      childthread function_e0bf9220104724a();
      return;
    }

    if(isDefined(level.bot_funcs["bot_entrance_update"])) {
      self childthread[[level.bot_funcs["bot_entrance_update"]]]();
      return;
    }

    childthread function_e4c55ccf53fb6fd2();
  }
}

function function_e4c55ccf53fb6fd2() {
  self notify(#"hash_11d3bc0fec6f39db");
  self endon(#"hash_11d3bc0fec6f39db");
  self notify(#"bot_monitor_watch_entrances");
  self endon(#"bot_monitor_watch_entrances");
  self endon(#"hash_1da2ca2a7d6d5487");

  while(!isDefined(self.watch_tacpoints)) {
    wait 0.05;
  }

  watch_tacpoint_chance_func = level.bot_funcs["get_watch_tacpoint_chance"];

  while(true) {
    assert(isDefined(self.watch_tacpoints));
    center_chance = 0.8;
    var_d6054f3eec135088 = 1;

    if(arraycontains(self.defense_score_flags, "strict_los")) {
      center_chance = 1;
      var_d6054f3eec135088 = 0.5;
    }

    if(isDefined(self.var_ed2c61ea014d90ab)) {
      foreach(tacpoint_testing in self.watch_tacpoints) {
        assert(isDefined(self.entity_number));
        assert(isDefined(tacpoint_testing.watch_tacpoint_chance));
        assert(isDefined(tacpoint_testing.var_40758809a01da5b5));
        base_chance = tacpoint_testing.var_40758809a01da5b5[self.entity_number];

        if(tacpoint_testing == self.var_ed2c61ea014d90ab) {
          tacpoint_testing.watch_tacpoint_chance[self.entity_number] = base_chance * center_chance;
          continue;
        }

        tacpoint_testing.watch_tacpoint_chance[self.entity_number] = base_chance * var_d6054f3eec135088;
      }
    }

    var_6d112a65f3f08cc9 = isDefined(watch_tacpoint_chance_func);

    if(!var_6d112a65f3f08cc9) {
      namespace_c54aa8935cdfac9f::function_d041b15a08f29830(0.5);
    }

    foreach(tacpoint_testing in self.watch_tacpoints) {
      if(var_6d112a65f3f08cc9) {
        gametype_scalar = self[[watch_tacpoint_chance_func]](tacpoint_testing);
        assert(isDefined(gametype_scalar));
        assert(isDefined(self.entity_number));
        assert(isDefined(tacpoint_testing.watch_tacpoint_chance));
        tacpoint_testing.watch_tacpoint_chance[self.entity_number] *= gametype_scalar;
      }

      if(entrance_watched_by_ally(tacpoint_testing)) {
        tacpoint_testing.watch_tacpoint_chance[self.entity_number] *= 0.5;
      }
    }

    wait randomfloatrange(0.5, 0.75);
  }
}

function function_e0bf9220104724a() {
  self notify(#"hash_40d5675c9171cc6f");
  self endon(#"hash_40d5675c9171cc6f");
  self notify(#"bot_monitor_watch_entrances");
  self endon(#"bot_monitor_watch_entrances");

  while(!isDefined(self.watch_tacpoints)) {
    wait 0.05;
  }

  while(true) {
    var_f9b81777a8346d29 = anglesToForward(self.bot_defend_player_guarding getplayerangles()) * (1, 1, 0);
    var_f9b81777a8346d29 = vectorNormalize(var_f9b81777a8346d29);

    foreach(tacpoint_testing in self.watch_tacpoints) {
      tacpoint_testing.watch_tacpoint_chance[self.entity_number] = tacpoint_testing.var_40758809a01da5b5[self.entity_number];
      var_ee79a0c8ca1ea98 = tacpoint_testing.groundpos - self.bot_defend_player_guarding.origin;
      var_ee79a0c8ca1ea98 = vectorNormalize(var_ee79a0c8ca1ea98);
      var_50c1c4d01a3749ed = vectordot(var_f9b81777a8346d29, var_ee79a0c8ca1ea98);

      if(var_50c1c4d01a3749ed > 0.6) {
        tacpoint_testing.watch_tacpoint_chance[self.entity_number] *= 0.33;
      } else if(var_50c1c4d01a3749ed > 0) {
        tacpoint_testing.watch_tacpoint_chance[self.entity_number] *= 0.66;
      }

      if(!function_75f3deddaafb2dfb(tacpoint_testing)) {
        tacpoint_testing.watch_tacpoint_chance[self.entity_number] *= 0.5;
      }
    }

    wait randomfloatrange(0.4, 0.6);
  }
}

function function_75f3deddaafb2dfb(entrance_tacpoint) {
  var_9958f6a9ed2e412c = entrance_tacpoint.navzoneindex;
  var_a10e7f78855262bc = vectorNormalize(entrance_tacpoint.groundpos - self.origin);

  if(entrance_tacpoint.navzoneindex == -1) {
    return false;
  }

  var_2308e42d2993ed13 = function_5a0bc874a4a08aa1(entrance_tacpoint.navzoneindex);

  foreach(zone in var_2308e42d2993ed13) {
    if(botzonegetcount(zone, self.team, "enemy_predict") > 0) {
      if(zone == var_9958f6a9ed2e412c) {
        return true;
      }

      var_7da73c34a3682b04 = vectorNormalize(getzoneorigin(zone) - self.origin);
      dot = vectordot(var_a10e7f78855262bc, var_7da73c34a3682b04);

      if(dot > 0.2) {
        return true;
      }
    }
  }

  return false;
}

function entrance_watched_by_ally(entrance) {
  if(self.bot_defending_type == "protect_zone") {
    var_befa24427247ef2c = function_8fb21d5393290c35(self.bot_defending_zone_id);
  } else {
    var_befa24427247ef2c = function_dcad6a57c2f36d2f(self.bot_defending_center);
  }

  foreach(teammate in var_befa24427247ef2c) {
    if(entrance_watched_by_player(teammate, entrance)) {
      return true;
    }
  }

  return false;
}

function entrance_watched_by_player(player, entrance) {
  player_forward = anglesToForward(player getplayerangles());
  var_3fbcfb7391de49e8 = vectorNormalize(entrance.groundpos - player.origin);
  var_f8d2af94f85f91f5 = vectordot(player_forward, var_3fbcfb7391de49e8);

  if(var_f8d2af94f85f91f5 > 0.6) {
    return true;
  }

  return false;
}

function function_ef6c1282198a0354() {
  var_8ca6f1645405fefc = function_de6817374946a471(self.cur_defend_stance);

  if(var_8ca6f1645405fefc.size > 0) {
    return utility::array_random(var_8ca6f1645405fefc).origin;
  }
}

function function_de6817374946a471(stance, var_d084f3ad45fa98e7) {
  if(isDefined(self.defend_entrance_index)) {
    entrances = bots_util::bot_get_entrances_for_stance_and_index(stance, self.defend_entrance_index, var_d084f3ad45fa98e7);

    if(isDefined(entrances)) {
      return entrances;
    }
  }

  return [];
}

function function_8fb21d5393290c35(zoneid) {
  var_1d061d8083d47211 = [];
  teammates_in_radius = function_8b897a0d8ebb3f09(self.origin, 1000);

  foreach(teammate in teammates_in_radius) {
    if(!isai(teammate) || teammate function_5abb3c7182ac7629() && teammate.bot_defending_zone_id == zoneid) {
      var_1d061d8083d47211[var_1d061d8083d47211.size] = teammate;
    }
  }

  return var_1d061d8083d47211;
}

function function_dcad6a57c2f36d2f(point, radius_around_point) {
  if(!isDefined(radius_around_point)) {
    if(isDefined(level.protect_radius)) {
      radius_around_point = level.protect_radius;
    } else {
      radius_around_point = 900;
    }
  }

  var_1d061d8083d47211 = [];
  teammates_in_radius = function_8b897a0d8ebb3f09(point, radius_around_point);

  foreach(teammate in teammates_in_radius) {
    if(!isai(teammate) || teammate function_4155ef0fb8be38d4(point)) {
      var_1d061d8083d47211[var_1d061d8083d47211.size] = teammate;
    }
  }

  return var_1d061d8083d47211;
}

function function_8b897a0d8ebb3f09(point, radius_around_point) {
  var_7043adc3e35310c2 = radius_around_point * radius_around_point;
  teammates_in_radius = [];

  for(i = 0; i < level.participants.size; i++) {
    other_player = level.participants[i];

    if(other_player != self && isDefined(other_player.team) && other_player.team == self.team && namespace_e4660467b9c59405::isteamparticipant(other_player)) {
      if(distancesquared(point, other_player.origin) < var_7043adc3e35310c2) {
        teammates_in_radius[teammates_in_radius.size] = other_player;
      }
    }
  }

  return teammates_in_radius;
}

function function_393801d08ec25cef() {
  level endon(#"game_ended");
  self endon(#"hash_945ffa0940dbb39");
  self endon(#"hash_ee341639d000412d");
  self endon(#"disconnect");
  utility::waittill_any("death", "exit_autopilot");

  if(isDefined(self)) {
    thread function_87e8deae08ce1a0();
  }
}

function function_87e8deae08ce1a0() {
  self notify(#"hash_ee341639d000412d");
  self.bot_defending = undefined;
  self.bot_defending_center = undefined;
  self.bot_defending_radius = undefined;
  self.bot_defending_tacpoints = undefined;
  self.bot_defending_type = undefined;
  self.var_903b8c7bc2d82641 = undefined;
  self.var_e7ea3e075c41e5e7 = undefined;
  self.var_96938511c27004a7 = undefined;
  self.bot_defend_player_guarding = undefined;
  self.bot_defending_zone_id = undefined;
  self.defense_score_flags = undefined;
  self.var_ed2c61ea014d90ab = undefined;
  self.defense_investigate_specific_point = undefined;
  self.var_55a603a48d297a2d = undefined;
  self.defend_objective_radius = undefined;
  self.var_d8ee7fefe5ec03b7 = undefined;
  self.var_24c79f4f1d7b19ec = undefined;
  self.cur_defend_angle_override = undefined;
  self.cur_defend_point_override = undefined;
  self.defend_entrance_index = undefined;
  self.var_40836c767db02487 = undefined;

  if(isbot(self) || isautopilot(self)) {
    self botclearscriptgoal();
    self botsetstance("none");
  }
}

function function_ac5634dcf89ab86(stance) {
  var_2e1ec128ce1b6aee = [];

  foreach(other_player in level.participants) {
    if(!isDefined(other_player.team)) {
      continue;
    }

    if(other_player.team == self.team && other_player != self && isai(other_player) && other_player function_5abb3c7182ac7629() && isDefined(other_player.cur_defend_stance) && other_player.cur_defend_stance == stance) {
      if(other_player.bot_defending_type == self.bot_defending_type && function_4155ef0fb8be38d4(other_player.bot_defending_center)) {
        var_2e1ec128ce1b6aee[var_2e1ec128ce1b6aee.size] = other_player;
      }
    }
  }

  return var_2e1ec128ce1b6aee;
}

function monitor_defend_player() {
  var_934a7c08b9333784 = 0;
  new_goal_radius = 175;
  var_2a0d6cc486c77f7b = self.bot_defend_player_guarding.origin;
  var_6b84b425d15b5569 = 0;
  var_b31df8c4980505a0 = 0;

  while(true) {
    if(!isDefined(self.bot_defend_player_guarding)) {
      thread function_87e8deae08ce1a0();
    }

    self.bot_defending_center = self.bot_defend_player_guarding.origin;
    self.var_ed2c61ea014d90ab = self.bot_defend_player_guarding getnearesttacpoint();

    if(!isDefined(self.var_ed2c61ea014d90ab)) {
      self.var_ed2c61ea014d90ab = self getnearesttacpoint();
    }

    assert(isDefined(self.var_ed2c61ea014d90ab));

    if(self botgetscriptgoaltype() != "none") {
      script_goal = self botgetscriptgoal();
      var_14732a10809dbf9f = self.bot_defend_player_guarding getvelocity();
      var_ecd107969f94d370 = lengthsquared(var_14732a10809dbf9f);

      if(var_ecd107969f94d370 > 100) {
        var_934a7c08b9333784 = 0;

        if(distancesquared(var_2a0d6cc486c77f7b, self.bot_defend_player_guarding.origin) > new_goal_radius * new_goal_radius) {
          var_2a0d6cc486c77f7b = self.bot_defend_player_guarding.origin;
          var_b31df8c4980505a0 = 1;
          var_317c1644c09de635 = vectorNormalize(script_goal - self.bot_defend_player_guarding.origin);
          normalized_velocity = vectorNormalize(var_14732a10809dbf9f);

          if(vectordot(var_317c1644c09de635, normalized_velocity) < 0.1) {
            self notify(#"defend_force_goal_recalculation");
            wait 0.25;
          }
        }
      } else {
        var_934a7c08b9333784 += 0.05;

        if(var_6b84b425d15b5569 > 100 && var_b31df8c4980505a0) {
          var_2a0d6cc486c77f7b = self.bot_defend_player_guarding.origin;
          var_b31df8c4980505a0 = 0;
        }

        if(var_934a7c08b9333784 > 0.5) {
          distsq = distancesquared(script_goal, self.bot_defending_center);

          if(distsq > self.bot_defending_radius * self.bot_defending_radius) {
            self notify(#"defend_force_goal_recalculation");
            wait 0.25;
          }
        }
      }

      var_6b84b425d15b5569 = var_ecd107969f94d370;

      if(abs(self.bot_defend_player_guarding.origin[2] - script_goal[2]) >= 50) {
        self notify(#"defend_force_goal_recalculation");
        wait 0.25;
      }
    }

    wait 0.05;
  }
}

function function_2baeb9cf54982212(var_84a67dd04f947d3e, radius, var_858a4e1aee5979d7) {
  result = undefined;
  var_14732a10809dbf9f = self.bot_defend_player_guarding getvelocity();

  if(lengthsquared(var_14732a10809dbf9f) > 100) {
    var_681fde4ba360e8c4 = function_a034a927128ada11(var_84a67dd04f947d3e, radius * 1.75, radius * 0.5, 500);
    all_tacpoints = [];
    normalized_velocity = vectorNormalize(var_14732a10809dbf9f);

    for(i = 0; i < var_681fde4ba360e8c4.size; i++) {
      var_ee79a0c8ca1ea98 = vectorNormalize(var_681fde4ba360e8c4[i].groundpos - self.bot_defend_player_guarding.origin);

      if(vectordot(var_ee79a0c8ca1ea98, normalized_velocity) > 0.1) {
        all_tacpoints[all_tacpoints.size] = var_681fde4ba360e8c4[i];
      }
    }
  } else {
    all_tacpoints = function_a034a927128ada11(var_84a67dd04f947d3e, radius, 0, 500);
  }

  if(var_858a4e1aee5979d7) {
    var_2b7127fe5032bc0f = vectorNormalize(self.bot_defend_player_guarding.origin - self.origin);
    all_tacpoints_old = all_tacpoints;
    all_tacpoints = [];

    foreach(tacpoint in all_tacpoints_old) {
      var_ee79a0c8ca1ea98 = vectorNormalize(tacpoint.groundpos - self.bot_defend_player_guarding.origin);

      if(vectordot(var_2b7127fe5032bc0f, var_ee79a0c8ca1ea98) > 0.2) {
        all_tacpoints[all_tacpoints.size] = tacpoint;
      }
    }
  }

  var_b661a2b190f26408 = [];
  var_f0b12cbcecbe7e2c = [];
  var_72b50563144fdac3 = [];

  for(i = 0; i < all_tacpoints.size; i++) {
    var_8dd7dd7a926ae5bc = distancesquared(all_tacpoints[i].groundpos, var_84a67dd04f947d3e) > 10000;
    var_3975987131b3403c = abs(all_tacpoints[i].groundpos[2] - self.bot_defend_player_guarding.origin[2]) < 50;

    if(var_8dd7dd7a926ae5bc) {
      var_b661a2b190f26408[var_b661a2b190f26408.size] = all_tacpoints[i];
    }

    if(var_3975987131b3403c) {
      var_f0b12cbcecbe7e2c[var_f0b12cbcecbe7e2c.size] = all_tacpoints[i];
    }

    if(var_8dd7dd7a926ae5bc && var_3975987131b3403c) {
      var_72b50563144fdac3[var_72b50563144fdac3.size] = all_tacpoints[i];
    }

    if(i % 100 == 99) {
      wait 0.05;
    }
  }

  if(var_72b50563144fdac3.size > 0) {
    result = bots_util::function_ec1247a9311f67a4("find_tacpoint_to_guard_player -> tacpoint pick capture1", var_72b50563144fdac3, var_72b50563144fdac3.size * 0.15, "capture", var_84a67dd04f947d3e, undefined, self.defense_score_flags);
  }

  if(!isDefined(result)) {
    wait 0.05;

    if(var_f0b12cbcecbe7e2c.size > 0) {
      result = bots_util::function_ec1247a9311f67a4("find_tacpoint_to_guard_player -> tacpoint pick capture2", var_f0b12cbcecbe7e2c, var_f0b12cbcecbe7e2c.size * 0.15, "capture", var_84a67dd04f947d3e, undefined, self.defense_score_flags);
    }

    if(!isDefined(result) && var_b661a2b190f26408.size > 0) {
      wait 0.05;
      result = bots_util::function_ec1247a9311f67a4("find_tacpoint_to_guard_player -> tacpoint pick capture3", var_b661a2b190f26408, var_b661a2b190f26408.size * 0.15, "capture", var_84a67dd04f947d3e, undefined, self.defense_score_flags);
    }
  }

  return result;
}

function function_2273024dae4a5f4c(var_84a67dd04f947d3e, radius, var_55d9f8ec46b87160) {
  result = undefined;
  height = min(radius, 500);
  all_tacpoints = function_a034a927128ada11(var_84a67dd04f947d3e, radius, 0, height, botgetmaxnumscoreitems());

  if(all_tacpoints.size > 0) {
    result = bots_util::function_ec1247a9311f67a4("find_tacpoint_to_capture_point -> tacpoint pick", all_tacpoints, all_tacpoints.size * 0.15, "capture", var_84a67dd04f947d3e, var_55d9f8ec46b87160, self.defense_score_flags);
  }

  return result;
}

function function_ed057146469e02a4(tacpoints, var_55d9f8ec46b87160) {
  result = undefined;

  if(tacpoints.size > 0) {
    result = bots_util::function_ec1247a9311f67a4("find_tacpoint_to_capture_zone -> tacpoint pick", tacpoints, tacpoints.size * 0.15, "capture", undefined, var_55d9f8ec46b87160, self.defense_score_flags);
  }

  return result;
}

function function_35f1f3621a8b0ce3(tacpoints, var_84a67dd04f947d3e) {
  result = undefined;

  if(tacpoints.size > 0) {
    result = bots_util::function_ec1247a9311f67a4("find_tacpoint_to_protect_zone -> tacpoint pick", tacpoints, tacpoints.size * 0.25, "capture", var_84a67dd04f947d3e, undefined, self.defense_score_flags);
  }

  return result;
}

function function_1d74f09aef781380(var_84a67dd04f947d3e, radius) {
  result = undefined;
  all_tacpoints = function_e46a5d842ba448ef(var_84a67dd04f947d3e, radius, 0);

  if(all_tacpoints.size > 0) {
    all_tacpoints = bots_util::function_4eb61a3985ad712c(all_tacpoints, 1);
    result = bots_util::function_ec1247a9311f67a4("find_tacpoint_that_protects_point -> tacpoint pick", all_tacpoints, all_tacpoints.size * 0.15, "protect", var_84a67dd04f947d3e, self.defense_score_flags);
  }

  return result;
}

function function_7cec708f5701acfc() {
  entrance_point = function_ef6c1282198a0354();
  tacpoint = function_2273024dae4a5f4c(function_fc868e0989c4f585(), self.bot_defending_radius, entrance_point);

  if(isDefined(tacpoint)) {
    if(isDefined(entrance_point)) {
      var_e00e2b9b644d20f3 = vectorNormalize(entrance_point - tacpoint.groundpos);
      self.cur_defend_angle_override = vectortoangles(var_e00e2b9b644d20f3);
    } else {
      var_cbf6f96d37641654 = vectorNormalize(tacpoint.groundpos - function_fc868e0989c4f585());
      self.cur_defend_angle_override = vectortoangles(var_cbf6f96d37641654);
    }

    self.var_24c79f4f1d7b19ec = tacpoint;
    return;
  }

  if(isDefined(entrance_point)) {
    function_c197e214089223bf(entrance_point, undefined);
    return;
  }

  function_c197e214089223bf(undefined, function_fc868e0989c4f585());
}

function function_c0a033de446b16d3() {
  entrance_point = function_ef6c1282198a0354();
  tacpoint = function_ed057146469e02a4(self.bot_defending_tacpoints, entrance_point);

  if(isDefined(tacpoint)) {
    if(isDefined(entrance_point)) {
      var_e00e2b9b644d20f3 = vectorNormalize(entrance_point - tacpoint.groundpos);
      self.cur_defend_angle_override = vectortoangles(var_e00e2b9b644d20f3);
    } else {
      var_cbf6f96d37641654 = vectorNormalize(tacpoint.groundpos - function_fc868e0989c4f585());
      self.cur_defend_angle_override = vectortoangles(var_cbf6f96d37641654);
    }

    self.var_24c79f4f1d7b19ec = tacpoint;
    return;
  }

  if(isDefined(entrance_point)) {
    function_c197e214089223bf(entrance_point, undefined);
    return;
  }

  function_c197e214089223bf(undefined, function_fc868e0989c4f585());
}

function function_1cd96bc453e3e9f5() {
  tacpoint = function_1d74f09aef781380(function_fc868e0989c4f585(), self.bot_defending_radius);

  if(isDefined(tacpoint)) {
    tacpoint_to_center = vectorNormalize(function_fc868e0989c4f585() - tacpoint.groundpos);
    self.cur_defend_angle_override = vectortoangles(tacpoint_to_center);
    self.var_24c79f4f1d7b19ec = tacpoint;
    return;
  }

  function_c197e214089223bf(function_fc868e0989c4f585(), undefined);
}

function function_23c77d885f361d30() {
  tacpoint = function_35f1f3621a8b0ce3(self.bot_defending_tacpoints, function_fc868e0989c4f585());

  if(isDefined(tacpoint)) {
    self.var_24c79f4f1d7b19ec = tacpoint;
    return;
  }

  function_c197e214089223bf(function_fc868e0989c4f585(), undefined);
}

function function_f4f6eb50019ab23b() {
  tacpoint = function_2baeb9cf54982212(function_fc868e0989c4f585(), self.bot_defending_radius);

  if(isDefined(tacpoint)) {
    self.var_24c79f4f1d7b19ec = tacpoint;
    return;
  }

  nearest_tacpoint_bot = self getnearesttacpoint();

  if(isDefined(nearest_tacpoint_bot)) {
    self.var_24c79f4f1d7b19ec = nearest_tacpoint_bot;
    return;
  }

  self.cur_defend_point_override = self.origin;
}

function function_e5230b5053455cc() {
  tacpoint = undefined;
  tacpoints = function_a034a927128ada11(function_fc868e0989c4f585(), self.bot_defending_radius, 0);

  if(tacpoints.size > 0) {
    tacpoints = bots_util::function_4eb61a3985ad712c(tacpoints);
    tacpoint = bots_util::function_ec1247a9311f67a4("find_defend_tacpoint_patrol -> tacpoint pick exposed", tacpoints, 1 + tacpoints.size * 0.5, "exposed");
  }

  if(isDefined(tacpoint)) {
    self.var_24c79f4f1d7b19ec = tacpoint;
    return;
  }

  function_c197e214089223bf(undefined, function_fc868e0989c4f585());
}

function function_c197e214089223bf(var_366394d70dcf8679, var_a78dfc3b70dc4086) {
  if(!self function_ad6112195cf7b0ed()) {
    self.cur_defend_point_override = undefined;
    return;
  }

  if(self.bot_defending_type == "protect_zone") {
    self.cur_defend_point_override = utility::array_random(self.bot_defending_tacpoints).origin;
    return;
  }

  assert(!isDefined(var_366394d70dcf8679) && isDefined(var_a78dfc3b70dc4086) || isDefined(var_366394d70dcf8679) && !isDefined(var_a78dfc3b70dc4086));

  if(self.bot_defending_type == "capture_zone") {
    self.cur_defend_point_override = bots_util::bot_pick_random_point_from_set(function_fc868e0989c4f585(), self.bot_defending_tacpoints, &function_fc2af4c4a906cea);
  } else {
    self.cur_defend_point_override = bots_util::bot_pick_random_point_in_radius(function_fc868e0989c4f585(), self.bot_defending_radius, &function_fc2af4c4a906cea, 0.15, 0.9);
  }

  if(isDefined(var_366394d70dcf8679)) {
    angle_dir = vectorNormalize(var_366394d70dcf8679 - self.cur_defend_point_override);
    self.cur_defend_angle_override = vectortoangles(angle_dir);
    return;
  }

  if(isDefined(var_a78dfc3b70dc4086)) {
    angle_dir = vectorNormalize(self.cur_defend_point_override - var_a78dfc3b70dc4086);
    self.cur_defend_angle_override = vectortoangles(angle_dir);
  }
}

function function_fc2af4c4a906cea(point) {
  if(function_d8436cfea4f7685a(point, 1, 1, 1)) {
    return false;
  }

  return true;
}

function function_d8436cfea4f7685a(position, var_50abbf8ca010bc47, var_298bfc5ea907076f, var_c0635811bbb707da) {
  for(i = 0; i < level.participants.size; i++) {
    other_player = level.participants[i];

    if(other_player.team == self.team && other_player != self) {
      if(isai(other_player)) {
        if(var_298bfc5ea907076f) {
          if(distancesquared(position, other_player.origin) < 441) {
            return true;
          }
        }

        if(var_c0635811bbb707da && other_player bothasscriptgoal()) {
          bot_goal = other_player botgetscriptgoal();

          if(distancesquared(position, bot_goal) < 441) {
            return true;
          }
        }

        continue;
      }

      if(var_50abbf8ca010bc47) {
        if(distancesquared(position, other_player.origin) < 441) {
          return true;
        }
      }
    }
  }

  return false;
}

function function_a45d057831c7f3cf() {
  furthest_dist = 0;

  if(isDefined(self.bot_defending_tacpoints)) {
    foreach(tacpoint in self.bot_defending_tacpoints) {
      var_a58a24990e3ffb3d = distance(self.bot_defending_center, tacpoint.groundpos);
      furthest_dist = max(var_a58a24990e3ffb3d, furthest_dist);
    }
  }

  return furthest_dist;
}

function function_fc868e0989c4f585() {
  if(isDefined(self.var_96938511c27004a7)) {
    return self.var_96938511c27004a7.groundpos;
  }

  var_7237854e3be197ca = self.bot_defending_center;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }
}

function function_a7b8af932c42ceec() {
  if(function_5abb3c7182ac7629()) {
    if(self.bot_defending_type == "capture" || self.bot_defending_type == "capture_zone") {
      return true;
    }
  }

  return false;
}

function function_f7b19a8e41102571() {
  if(function_5abb3c7182ac7629()) {
    if(self.bot_defending_type == "patrol") {
      return true;
    }
  }

  return false;
}

function function_d936edca0cf34396() {
  if(function_5abb3c7182ac7629()) {
    if(self.bot_defending_type == "protect" || self.bot_defending_type == "protect_zone") {
      return true;
    }
  }

  return false;
}

function function_737443eaedb33690() {
  if(function_5abb3c7182ac7629()) {
    if(self.bot_defending_type == "bodyguard") {
      return true;
    }
  }

  return false;
}

function function_5abb3c7182ac7629() {
  return isDefined(self.bot_defending);
}

function function_4155ef0fb8be38d4(point) {
  if(function_5abb3c7182ac7629()) {
    if(namespace_c54aa8935cdfac9f::bot_vectors_are_equal(self.bot_defending_center, point)) {
      return true;
    }
  }

  return false;
}

function function_3851e56512ccc390(player) {
  if(function_737443eaedb33690() && self.bot_defend_player_guarding == player) {
    return true;
  }

  return false;
}