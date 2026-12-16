/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_strategy.gsc
*********************************************/

#using script_2105f331571342b9;
#using script_34d8cc089bba023e;
#using script_5b21ba28a2525703;
#using script_6276e85e5a96fa38;
#using scripts\common\utility;
#using scripts\mp\bots\bots_util;

#namespace bots_strategy;

function function_c6152abaead059f6(var_4f1d38d46e8c3a00) {
  if(getdvarint(@ "bot_disableattack", 0) == 1 || self function_aaad5ae04c1e5224("<dev string:x24>") == 1) {
    return;
  }

  if(getdvarint(@ "hash_4e74c5e727aefee4", 0) == 1) {
    return;
  }

  if(self botgetdifficultysetting("allowGrenades") == 0) {
    return;
  }

  items = self getweaponslistall();
  useableitems = [];

  foreach(item in items) {
    if(item.inventorytype != "offhand") {
      continue;
    }

    if(self getweaponammoclip(item) == 0 && self getweaponammostock(item) == 0) {
      continue;
    }

    useableitems[useableitems.size] = item;
  }

  if(useableitems.size <= 0) {
    return;
  }

  if(!isarray(var_4f1d38d46e8c3a00)) {
    var_4f1d38d46e8c3a00 = [var_4f1d38d46e8c3a00];
  }

  foreach(purpose in var_4f1d38d46e8c3a00) {
    foreach(item in useableitems) {
      if(bots_util::bot_item_matches_purpose(purpose, item)) {
        result = spawnStruct();
        result.purpose = purpose;
        bot_lethal = self botfirstavailablegrenade("lethal");
        bot_tactical = self botfirstavailablegrenade("tactical");

        if(!bot_lethal && !bot_tactical) {
          continue;
        }

        if(item == bot_lethal) {
          result.var_2b7e36070b0c0018 = "lethal";
        } else if(item == bot_tactical) {
          result.var_2b7e36070b0c0018 = "tactical";
        }

        if(!isDefined(result.var_2b7e36070b0c0018)) {
          assertmsg("<dev string:x33>" + self.name + "<dev string:x39>" + item.basename + "<dev string:x5e>");
          continue;
        }

        switch (item.var_5e3a1c87edc1edd5) {
          case #"c4":
          case #"at_mine":
          case #"hash_c1a8453adc64d11d":
            result.placementtype = "throw";
            break;
          case #"hash_22d2079b97c4a1a4":
            result.placementtype = "throw_forward";
            break;
        }

        if(!isDefined(result.placementtype)) {
          rootstring = getweaponrootstring(item);

          switch (rootstring) {
            case #"hash_1cd346c1ee356308":
            case #"hash_333525cef39d0c66":
            case #"hash_4714926c2f3e2d15":
            case #"hash_67182e3e0048056f":
            case #"hash_f7d2b3d20ecdcc2c":
              result.placementtype = "throw";
              break;
            case #"hash_36b7174a04de8799":
              result.placementtype = "place";
              break;
          }
        }

        result.weap_ref = item;
        return result;
      }
    }
  }
}

function bot_set_ambush_trap(trap_item, ambush_entrances, ambush_tacpoint, ambush_yaw, trap_tacpoint) {
  self notify(#"bot_set_ambush_trap");
  self endon(#"bot_set_ambush_trap");
  assert(isDefined(trap_item));
  chosen_entrance = undefined;

  if(!isDefined(trap_tacpoint) && isDefined(ambush_entrances) && ambush_entrances.size > 0) {
    if(!isDefined(ambush_tacpoint)) {
      return false;
    }

    choose_set = [];
    fwd = undefined;

    if(isDefined(ambush_yaw)) {
      fwd = anglesToForward((0, ambush_yaw, 0));
    }

    foreach(entrance in ambush_entrances) {
      if(!isDefined(fwd)) {
        choose_set[choose_set.size] = entrance;
        continue;
      }

      if(distancesquared(entrance.groundpos, ambush_tacpoint.groundpos) > 90000) {
        var_a0a8a7294620c8da = self function_4a416cbec96dbbcf() || self function_40704e1fc9df1a06();

        if(var_a0a8a7294620c8da || vectordot(fwd, vectorNormalize(entrance.groundpos - ambush_tacpoint.groundpos)) < 0.4) {
          choose_set[choose_set.size] = entrance;
        }
      }
    }

    if(choose_set.size > 0) {
      chosen_entrance = utility::array_random(choose_set);
      var_f0f4c99bedbfb182 = function_a034a927128ada11(chosen_entrance.groundpos, 300, 50, 300);
      tempchoices = [];

      foreach(choice in var_f0f4c99bedbfb182) {
        if(!isDefined(choice.bot_ambush_end)) {
          tempchoices[tempchoices.size] = choice;
        }
      }

      var_f0f4c99bedbfb182 = tempchoices;
      trap_tacpoint = bots_util::function_ec1247a9311f67a4("bot_set_ambush_trap -> tacpoint pick trap", var_f0f4c99bedbfb182, min(var_f0f4c99bedbfb182.size, 5), "trap", ambush_tacpoint, chosen_entrance);
    }
  }

  if(isDefined(trap_tacpoint)) {
    if(self bothasscriptgoal() && self botgetscriptgoaltype() != "critical" && self botgetscriptgoaltype() != "tactical") {
      self botclearscriptgoal();
    }

    assert(isDefined(trap_item.placementtype));
    assert(trap_item.placementtype == "<dev string:x60>" || trap_item.placementtype == "<dev string:x66>" || trap_item.placementtype == "<dev string:x74>");

    if(trap_item.placementtype == "throw" || trap_item.placementtype == "throw_forward") {
      placeangles = vectortoangles(trap_tacpoint.origin - chosen_entrance.groundpos);
      goal_succeeded = self botsetscriptgoal(chosen_entrance, 0, "guard", placeangles[1]);
    } else if(trap_item.placementtype == "place") {
      goal_succeeded = self botsetscriptgoal(trap_tacpoint, 0, "guard");
    }

    if(goal_succeeded) {
      if(getDvar(@ "hash_2113a3b9387cd9f0") == "<dev string:x7a>") {
        time = 1000;
        box(ambush_tacpoint.groundpos, 0, (0, 1, 0), 1, time);
        box(trap_tacpoint.groundpos, 0, (1, 0, 0), 1, time);
        box(chosen_entrance.groundpos, 0, (0, 0, 1), 1, time);
      }

      self botsetshorttermgoal(1);
      result = bots_util::bot_waittill_goal_or_fail();

      if(result == "goal") {
        thread bots_util::bot_force_stance_for_time("stand", 4);
        var_ee2eabd1fc8e9ed8 = self function_4a416cbec96dbbcf() || self function_40704e1fc9df1a06();

        if(!isDefined(self.enemy) || var_ee2eabd1fc8e9ed8 || !self botcanseeentity(self.enemy)) {
          thread bots_util::bot_disable_movement_for_time(4);

          if(trap_item.placementtype == "place") {
            self botlookatpoint(chosen_entrance.groundpos, 3, "script_forced");
          } else if(trap_item.placementtype == "throw") {
            self botlookatpoint(trap_tacpoint.groundpos, 3, "script_forced");
          } else if(trap_item.placementtype == "throw_forward") {
            self botlookatpoint(trap_tacpoint.groundpos + (0, 0, 58), 3, "script_forced");
          }

          wait 0.75;
          assert(isDefined(trap_item));
          assert(isDefined(trap_item.var_2b7e36070b0c0018));
          bot_try_use_ambush_item(trap_item.var_2b7e36070b0c0018);
          self.ambush_trap_ent = undefined;
          thread bot_set_ambush_trap_wait_fire("grenade_fire");
          thread bot_set_ambush_trap_wait_fire("missile_fire");
          timetowait = trap_item.purpose == "tacticalinsertion" ? 6 : 3;
          utility::waittill_any_timeout(timetowait, "missile_fire", "grenade_fire");
          wait 0.05;
          self notify(#"ambush_trap_ent");

          if(isDefined(self.ambush_trap_ent) && trap_item.purpose == "trap_activate") {
            thread bot_watch_manual_detonate(self.ambush_trap_ent, 300);
          }

          self.ambush_trap_ent = undefined;
          wait 0.5;
          self notify(#"bot_force_stance_for_time");
          self botsetstance("none");
          self switchtoweapon("none");
          self notify(#"bot_disable_movement_for_time");
          self botsetflag("disable_movement", 0);
          self botlookatpoint(undefined);
        }
      }

      return true;
    }
  }

  return false;
}

function bot_try_use_ambush_item(button) {
  assert(isDefined(button));
  assert(isstring(button));
  self endon(#"grenade_pullback");

  while(true) {
    self botpressbutton(button);
    wait 0.5;
  }
}

function bot_set_ambush_trap_wait_fire(waitingfor) {
  self endon(#"death_or_disconnect");
  self endon(#"bot_set_ambush_trap");
  self endon(#"ambush_trap_ent");
  level endon(#"game_ended");
  self waittill(waitingfor, ent);
  self.ambush_trap_ent = ent;
}

function bot_watch_manual_detonate(grenade, range) {
  self endon(#"death_or_disconnect");
  grenade endon(#"death");
  level endon(#"game_ended");
  rangesq = range * range;

  while(true) {
    if(distancesquared(self.origin, grenade.origin) > rangesq) {
      closestenemysq = self getclosestenemysqdist(grenade.origin, 1);

      if(closestenemysq < rangesq) {
        if(equipment::function_c080e0b0ab2d9784(grenade.bundle)) {
          self botpressbutton("use", 0.25);
          wait 0.35;
          self botpressbutton("use", 0.25);
        } else {
          self botpressbutton("detonate_offhand");
          wait 1;
        }
      }
    }

    wait randomfloatrange(0.25, 1);
  }
}

function should_start_cautious_approach_default(firstcheck) {
  var_c0f6db6802cec4f1 = 1500;
  var_f097ac34555c3be = var_c0f6db6802cec4f1 * var_c0f6db6802cec4f1;

  if(firstcheck) {
    if(self botgetdifficultysetting("strategyLevel") == 0) {
      return 0;
    }

    var_1564d76584d1c8f7 = 0;

    if(self.bot_defending_type == "capture_zone" && isDefined(self.var_e7ea3e075c41e5e7)) {
      if(isent(self.var_e7ea3e075c41e5e7)) {
        var_1564d76584d1c8f7 = self istouching(self.var_e7ea3e075c41e5e7);
      } else {
        var_1564d76584d1c8f7 = gameobjects_common::function_8a27a916a385b65c(self.var_e7ea3e075c41e5e7, self);
      }
    }

    if(var_1564d76584d1c8f7) {
      return 0;
    }

    return (distancesquared(self.origin, self.bot_defending_center) > var_f097ac34555c3be * 0.75 * 0.75);
  }

  if(self botpursuingscriptgoal()) {
    var_8bf13b3f974233fc = distancesquared(self.origin, self.bot_defending_center);

    if(var_8bf13b3f974233fc < var_f097ac34555c3be) {
      return 1;
    }

    var_22ac62a0c977b624 = self botgetpathdist();

    if(var_22ac62a0c977b624 >= 0 && var_22ac62a0c977b624 <= var_c0f6db6802cec4f1) {
      return 1;
    }

    var_e2f065d9449f8f03 = self botgetpath();

    if(var_e2f065d9449f8f03 && var_e2f065d9449f8f03.size > 0) {
      var_4028f5f6b729dfea = 0;

      foreach(path_point in var_e2f065d9449f8f03) {
        if(path_point.type == "zoneNodePos") {
          var_4028f5f6b729dfea++;
        }
      }

      if(var_4028f5f6b729dfea > 0 && var_4028f5f6b729dfea <= 3) {
        return 1;
      }
    }
  }

  return 0;
}

function setup_investigate_location(tacpoint, var_cc8b60e70c2b424d) {
  new_location = spawnStruct();
  assert(isDefined(tacpoint), "<dev string:x88>" + new_location.origin + "<dev string:xa4>");
  new_location.tacpoint = tacpoint;

  if(isDefined(var_cc8b60e70c2b424d)) {
    new_location.origin = var_cc8b60e70c2b424d;
  } else {
    new_location.origin = tacpoint.groundpos;
  }

  new_location.frames_visible = 0;
  return new_location;
}

function defense_cautious_approach() {
  self notify(#"defense_cautious_approach");
  self endon(#"defense_cautious_approach");
  level endon(#"game_ended");
  self endon(#"defend_force_goal_recalculation");
  self endon(#"death_or_disconnect");
  self endon(#"exit_autopilot");
  self endon(#"hash_ee341639d000412d");
  self endon(#"hash_6ee5ffa3cbacdfe");

  if(![[level.bot_funcs["should_start_cautious_approach"]]](1)) {
    return;
  }

  var_6afd6089b94323e9 = self botgetscriptgoal();
  var_d7626e3f6520bf60 = self function_2ce9558d679a85ff();

  if(isDefined(var_d7626e3f6520bf60)) {
    assert(self.var_24c79f4f1d7b19ec == var_d7626e3f6520bf60);
  } else {
    assert(isDefined(self.cur_defend_point_override));
    assert(namespace_c54aa8935cdfac9f::bot_vectors_are_equal(var_6afd6089b94323e9, self.cur_defend_point_override));
  }

  var_84b91c00ca1bea2b = 1;
  var_17eec3d3f2392767 = 0.2;
  total_time_waited = 0;

  while(var_84b91c00ca1bea2b) {
    wait 0.25;
    total_time_waited += 0.25;

    if(!self bothasscriptgoal()) {
      return;
    }

    var_fadc9af6dc8da977 = self botgetscriptgoal();

    if(!namespace_c54aa8935cdfac9f::bot_vectors_are_equal(var_6afd6089b94323e9, var_fadc9af6dc8da977)) {
      return;
    }

    if(total_time_waited >= 1) {
      current_path = self botgetpath();

      if(!current_path || current_path.size == 0) {
        self botclearscriptgoal();
        return;
      }
    }

    var_17eec3d3f2392767 += 0.25;

    if(var_17eec3d3f2392767 >= 0.5) {
      var_17eec3d3f2392767 = 0;

      if([[level.bot_funcs["should_start_cautious_approach"]]](0)) {
        var_84b91c00ca1bea2b = 0;
      }
    }
  }

  self botsetawareness(1.8);
  self botsetflag("cautious", 1);
  self.locations_to_investigate = [];
  radius_around_point = level.protect_radius ?? 1000;
  var_7043adc3e35310c2 = radius_around_point * radius_around_point;
  var_dc553676511e28cc = function_a034a927128ada11(self.bot_defending_center, radius_around_point, 0, 500);

  if(var_dc553676511e28cc.size <= 0) {
    return;
  }

  var_dc553676511e28cc = bots_util::function_4eb61a3985ad712c(var_dc553676511e28cc);
  var_46147cde2ee09499 = 5 + self botgetdifficultysetting("strategyLevel") * 2;
  var_8feba9104b0c7bc2 = int(min(var_46147cde2ee09499, var_dc553676511e28cc.size));
  var_cac9bd2ea70d91e1 = bots_util::function_75c1dc4534eb4f5d("defense_cautious_approach -> tacpoint pick multiple protect", var_dc553676511e28cc, 15, var_8feba9104b0c7bc2, "protect", namespace_14346d439f44a158::function_fc868e0989c4f585(), "ignore_occupancy");

  foreach(tacpoint in var_cac9bd2ea70d91e1) {
    new_location = setup_investigate_location(tacpoint);
    self.locations_to_investigate[self.locations_to_investigate.size] = new_location;
  }

  killer_locations = botgetmemoryevents(0, gettime() - 60000, 1, "death", 0, self);

  foreach(location in killer_locations) {
    if(distancesquared(location, self.bot_defending_center) < var_7043adc3e35310c2) {
      var_7c42a71c2ebeac55 = findclosesttacpointinsight(location);

      if(isDefined(var_7c42a71c2ebeac55)) {
        new_location = setup_investigate_location(var_7c42a71c2ebeac55, location);
        self.locations_to_investigate[self.locations_to_investigate.size] = new_location;
      }
    }
  }

  if(isDefined(self.defend_entrance_index)) {
    var_361c954512198cd3 = bots_util::bot_get_entrances_for_stance_and_index("stand", self.defend_entrance_index);

    foreach(entrance in var_361c954512198cd3) {
      new_location = setup_investigate_location(entrance);
      self.locations_to_investigate[self.locations_to_investigate.size] = new_location;
    }
  }

  if(self.locations_to_investigate.size == 0) {
    return;
  }

  childthread monitor_cautious_approach_dangerous_locations();
  goal_type = self botgetscriptgoaltype();
  var_502ad42b8202dc67 = self botgetscriptgoalRadius();
  var_b7f61ad8d44c3ecc = self botgetscriptgoalyaw();
  waitframe();
  var_3c32d66808125c5d = self botgetpath();

  if(!isDefined(var_3c32d66808125c5d) || var_3c32d66808125c5d.size <= 1) {
    return;
  }

  for(var_ea43fc36897ea11c = 0; var_ea43fc36897ea11c < var_3c32d66808125c5d.size; var_ea43fc36897ea11c++) {
    path_point = var_3c32d66808125c5d[var_ea43fc36897ea11c];

    if(path_point.type != "zoneNodePos") {
      continue;
    }

    bots_util::bot_waittill_out_of_combat_or_time();
    potential_hide_tacpoints_with_visibility = bots_util::function_d8afa30324288771("defense_cautious_approach -> find_potential_hide_tacpoints_with_visibility", "find_potential_hide_tacpoints_with_visibility", &find_potential_hide_tacpoints_with_visibility, path_point.zoneindex);

    if(potential_hide_tacpoints_with_visibility.size == 0) {
      continue;
    }

    hide_tacpoint = bots_util::function_ec1247a9311f67a4("defense_cautious_approach -> tacpoint pick hide", potential_hide_tacpoints_with_visibility, 1 + potential_hide_tacpoints_with_visibility.size * 0.15, "hide");

    if(!isDefined(hide_tacpoint)) {
      continue;
    }

    self botclearscriptgoal();
    self botsetscriptgoal(hide_tacpoint, 0, "critical");
    childthread monitor_cautious_approach_early_out();
    result = bots_util::bot_waittill_goal_or_fail(undefined, "cautious_approach_early_out");
    self notify(#"hash_d9047154d108abfa");

    if(result == "cautious_approach_early_out") {
      break;
    }

    if(result == "goal") {
      var_7c25b0c915974679 = function_3ed7185c353b62d9(hide_tacpoint);

      foreach(var_35f0a0f23f4c7e7a in var_7c25b0c915974679) {
        if(distance2dsquared(self.origin, var_35f0a0f23f4c7e7a.origin) < 1600) {
          continue;
        }

        total_time_waited = 0;

        while(var_35f0a0f23f4c7e7a.frames_visible < 18 && total_time_waited < 3.6) {
          self botlookatpoint(var_35f0a0f23f4c7e7a.origin + (0, 0, self getplayerviewheight()), 0.25, "script_search");
          wait 0.25;
          total_time_waited += 0.25;
        }
      }
    }

    if(!isDefined(path_point.var_a4ecaa77502af1a7)) {
      path_point.var_a4ecaa77502af1a7 = 0;
    }

    path_point.var_a4ecaa77502af1a7++;

    if(path_point.var_a4ecaa77502af1a7 <= 1) {
      var_ea43fc36897ea11c--;
    }

    waitframe();
  }

  self notify(#"hash_f6289a110465ae78");
  self botclearscriptgoal();

  if(isDefined(var_d7626e3f6520bf60)) {
    radius = var_502ad42b8202dc67 == 16 ? 0 : var_502ad42b8202dc67;
    self botsetscriptgoal(var_d7626e3f6520bf60, radius, goal_type, var_b7f61ad8d44c3ecc);
    return;
  }

  self botsetscriptgoal(self.cur_defend_point_override, var_502ad42b8202dc67, goal_type, var_b7f61ad8d44c3ecc);
}

function find_potential_hide_tacpoints_with_visibility(zoneindex) {
  potential_hide_tacpoints_with_visibility = [];
  var_1cb480a202330fb5 = getzonetacpoints(zoneindex);

  if(var_1cb480a202330fb5.size > 0) {
    var_1cb480a202330fb5 = function_7a2f256e52489a6(var_1cb480a202330fb5);

    if(var_1cb480a202330fb5.size > 0) {
      origin = self.origin;
      player_angles = self getplayerangles();

      foreach(var_fa326d2592dfce04 in var_1cb480a202330fb5) {
        if(withinfov(origin, player_angles, var_fa326d2592dfce04.groundpos, 0)) {
          foreach(var_ac99c9bcc881c54f in self.locations_to_investigate) {
            if(tacpointsvisible(var_ac99c9bcc881c54f.tacpoint, var_fa326d2592dfce04)) {
              potential_hide_tacpoints_with_visibility[potential_hide_tacpoints_with_visibility.size] = var_fa326d2592dfce04;
              break;
            }
          }
        }
      }
    }
  }

  return potential_hide_tacpoints_with_visibility;
}

function function_3ed7185c353b62d9(hide_tacpoint) {
  var_7c25b0c915974679 = [];

  foreach(var_ac99c9bcc881c54f in self.locations_to_investigate) {
    if(tacpointsvisible(var_ac99c9bcc881c54f.tacpoint, hide_tacpoint)) {
      if(distance2dsquared(var_ac99c9bcc881c54f.origin, hide_tacpoint.groundpos) > 3600) {
        var_7c25b0c915974679[var_7c25b0c915974679.size] = var_ac99c9bcc881c54f;
      }
    }
  }

  return var_7c25b0c915974679;
}

function monitor_cautious_approach_early_out() {
  self endon(#"cautious_approach_early_out");
  self endon(#"hash_d9047154d108abfa");
  capture_radius_sq = undefined;

  if(isDefined(self.bot_defending_radius)) {
    capture_radius_sq = self.bot_defending_radius * self.bot_defending_radius;
  } else if(isDefined(self.bot_defending_tacpoints)) {
    var_3d361c4c75080258 = namespace_14346d439f44a158::function_a45d057831c7f3cf();
    capture_radius_sq = var_3d361c4c75080258 * var_3d361c4c75080258;
  }

  wait 0.05;

  while(true) {
    if(distancesquared(self.origin, self.bot_defending_center) < capture_radius_sq) {
      self notify(#"cautious_approach_early_out");
    }

    wait 0.05;
  }
}

function monitor_cautious_approach_dangerous_locations() {
  self endon(#"hash_f6289a110465ae78");
  var_9d04c47cb9bb461 = 10000;

  while(true) {
    var_76127c52ea78e3a6 = self getnearesttacpoint();

    if(isDefined(var_76127c52ea78e3a6)) {
      for(i = 0; i < self.locations_to_investigate.size; i++) {
        draw_debug = 0;

        if(draw_debug) {
          frame_duration = getframeduration();
          var_22440e94e47cb00f = int(50 / frame_duration);
          line(self.origin + (0, 0, 20), self.locations_to_investigate[i].origin, (1, 0, 0), 1, 1, var_22440e94e47cb00f);
          namespace_c54aa8935cdfac9f::bot_draw_cylinder(self.locations_to_investigate[i].origin, 10, 40, 0.05, undefined, (1, 0, 0), 1, 4);
        }

        if(tacpointsvisible(var_76127c52ea78e3a6, self.locations_to_investigate[i].tacpoint)) {
          var_4b1781c288176dda = self function_6c6e0a8bb89a022e(self.locations_to_investigate[i].origin);

          if(distancesquared(self.origin, self.locations_to_investigate[i].origin) < var_9d04c47cb9bb461) {
            var_4b1781c288176dda = 1;
            self.locations_to_investigate[i].frames_visible = 18;
          }

          if(var_4b1781c288176dda) {
            self.locations_to_investigate[i].frames_visible++;

            if(self.locations_to_investigate[i].frames_visible >= 18) {
              self.locations_to_investigate[i] = self.locations_to_investigate[self.locations_to_investigate.size - 1];
              self.locations_to_investigate[self.locations_to_investigate.size - 1] = undefined;
              i--;
            }
          }
        }
      }
    }

    wait 0.05;
  }
}

function bot_melee_tactical_insertion_check() {
  now = gettime();

  if(!isDefined(self.last_melee_ti_check) || now - self.last_melee_ti_check > 1000) {
    self.last_melee_ti_check = now;
    trap_item = function_c6152abaead059f6("tacticalinsertion");

    if(!isDefined(trap_item)) {
      return false;
    }

    if(isDefined(self.enemy) && self botcanseeentity(self.enemy)) {
      return false;
    }

    mytacpoint = self getnearesttacpoint();

    if(!isDefined(mytacpoint)) {
      return false;
    }

    myzone = mytacpoint.navzoneindex;

    if(!isDefined(myzone)) {
      return false;
    }

    var_5bd4ceb6e5f55285 = botzonenearestcount(myzone, self.team, 1, "enemy_predict", ">", 0);

    if(!isDefined(var_5bd4ceb6e5f55285)) {
      return false;
    }

    var_d8d6d0142e017dda = function_a034a927128ada11(self.origin, 500, 0);

    if(var_d8d6d0142e017dda.size <= 0) {
      return false;
    }

    place_tac = bots_util::function_ec1247a9311f67a4("bot_melee_tactical_insertion_check -> tacpoint pick hide", var_d8d6d0142e017dda, var_d8d6d0142e017dda.size * 0.15, "hide");

    if(!isDefined(place_tac)) {
      return false;
    }

    return bot_set_ambush_trap(trap_item, undefined, undefined, undefined, place_tac);
  }

  return false;
}

function function_4b94dfba45ebf54c(position, radius, interactdist, interactoffset, interacttime, reachgoaltime, hacktrigger) {
  self notify(#"hash_d44c34075497f6a8");
  self endon(#"hash_d44c34075497f6a8");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!isDefined(radius)) {
    radius = 100;
  }

  if(!isDefined(interactdist)) {
    interactdist = 20;
  }

  if(!isDefined(interactoffset)) {
    interactoffset = (0, 0, 0);
  }

  if(!isDefined(interacttime)) {
    interacttime = 1;
  }

  if(!isDefined(reachgoaltime)) {
    reachgoaltime = 10;
  }

  var_2dfffdfa2fc572be = namespace_c54aa8935cdfac9f::function_b835a2f4a5581b50(position, radius, 1);

  if(var_2dfffdfa2fc572be.size == 0) {
    return;
  }

  targetent = var_2dfffdfa2fc572be[0];
  interactpos = namespace_c54aa8935cdfac9f::function_a55bf32f8c8ac4bb(targetent, interactdist, interactoffset);
  var_ebd8baaa0f282c1f = getclosestpointonnavmesh(interactpos);
  namespace_14346d439f44a158::function_87e8deae08ce1a0();
  self botsetscriptgoal(var_ebd8baaa0f282c1f, interactdist - 10, "critical");
  function_5bcd553ff10c08c3(targetent, interacttime, reachgoaltime, hacktrigger);
  return targetent;
}

function private function_5bcd553ff10c08c3(targetent, interacttime, reachgoaltime, hacktrigger) {
  result = bots_util::bot_waittill_goal_or_fail(reachgoaltime);

  if(result == "goal") {
    function_a8b5d148db092e3a(targetent, interacttime, hacktrigger);
    return;
  }

  if(arraycontains(["bad_path", "timeout"], result) && targetent && hacktrigger) {
    if(targetent isscriptable() || targetent isscriptableinstance()) {
      targetent function_e3fcde595da2ca5f(self);
      return;
    }

    targetent notify(#"trigger", self);
  }
}

function function_a8b5d148db092e3a(targetent, interacttime, hacktrigger) {
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_5fa14b0984d67c48 = self function_aaad5ae04c1e5224("disable_movement");
  self botsetflag("disable_movement", 1);
  self botlookatpoint(targetent.origin, interacttime + 1, "script_forced");
  wait 1;
  self botpressbutton("use", interacttime);
  result = targetent utility::waittill_notify_or_timeout_return("trigger", interacttime);

  if(result == "timeout" && targetent && hacktrigger) {
    if(targetent isscriptable() || targetent isscriptableinstance()) {
      targetent function_e3fcde595da2ca5f(self);
    } else {
      targetent notify(#"trigger", self);
    }
  }

  self botsetflag("disable_movement", var_5fa14b0984d67c48);
}

function function_da9dba34334aaba(origin, radius, teams, timelimit) {
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  starttime = gettime();

  while(getaiarrayinradius(origin, radius, teams).size > 0) {
    waittime = 20;

    if(timelimit > 0) {
      patroltime = (gettime() - starttime) / 1000;

      if(patroltime >= timelimit) {
        break;
      }

      waittime = min(waittime, timelimit - patroltime);
    }

    namespace_14346d439f44a158::function_e344d6483dcddd0(origin, radius);
    wait waittime;
  }

  if(timelimit > 0) {
    aiarray = getaiarrayinradius(origin, radius, teams);

    foreach(ai in aiarray) {
      if(isalive(ai)) {
        ai kill();
      }
    }
  }
}