/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6276e85e5a96fa38.gsc
**********************************************/

#using scripts\common\game_utility;
#using scripts\common\utility;

#namespace bots_util;

function function_785b7ca2538863b0(min_dist, max_dist, vector_dot, var_1996f34d05032341) {
  var_3f4b399be4a15181 = function_a034a927128ada11(self.origin, max_dist, min_dist);
  var_713659199552a321 = [];
  var_c0b99a92fbc47fb7 = self getnearesttacpoint();
  bot_dir = anglesToForward(self getplayerangles());
  var_5fc701c255401a72 = vectorNormalize(bot_dir * (1, 1, 0));

  foreach(tacpoint in var_3f4b399be4a15181) {
    var_4c41dd523f5ba203 = vectorNormalize((tacpoint.groundpos - self.origin) * (1, 1, 0));
    dot = vectordot(var_4c41dd523f5ba203, var_5fc701c255401a72);

    if(dot > vector_dot) {
      if(!var_1996f34d05032341 || isDefined(var_c0b99a92fbc47fb7) && tacpointsvisible(tacpoint, var_c0b99a92fbc47fb7)) {
        var_713659199552a321[var_713659199552a321.size] = tacpoint;
      }
    }
  }

  return var_713659199552a321;
}

function function_4eb61a3985ad712c(var_21367cea8554dd61, onlycull) {
  if(var_21367cea8554dd61.size > 500 && !onlycull) {
    var_21367cea8554dd61 = function_7a2f256e52489a6(var_21367cea8554dd61);
  }

  maxnumscoreitems = botgetmaxnumscoreitems();

  while(var_21367cea8554dd61.size > maxnumscoreitems) {
    var_ec07d515ce03f5f = randomint(var_21367cea8554dd61.size);
    var_21367cea8554dd61[var_ec07d515ce03f5f] = var_21367cea8554dd61[var_21367cea8554dd61.size - 1];
    var_21367cea8554dd61[var_21367cea8554dd61.size - 1] = undefined;
  }

  return var_21367cea8554dd61;
}

function bot_waittill_bots_enabled(var_2ec2e2b005cef623) {
  while(!bot_bots_enabled_or_added(var_2ec2e2b005cef623)) {
    wait 0.5;
  }
}

function bot_bots_enabled_or_added(var_2ec2e2b005cef623) {
  if(bots_exist(var_2ec2e2b005cef623)) {
    return true;
  }

  return false;
}

function bot_waittill_out_of_combat_or_time(time) {
  start_time = gettime();

  while(true) {
    if(isDefined(time)) {
      if(gettime() > start_time + time) {
        return;
      }
    }

    if(!isDefined(self.enemy)) {
      return;
    } else if(!bot_in_combat()) {
      return;
    }

    wait 0.05;
  }
}

function bot_in_combat(optional_time) {
  if(self.last_enemy_sight_time == 0) {
    return false;
  }

  var_801537ab76f5e0e2 = gettime() - self.last_enemy_sight_time;
  check_time = level.bot_out_of_combat_time;

  if(isDefined(optional_time)) {
    check_time = optional_time;
  }

  return var_801537ab76f5e0e2 < check_time;
}

function bot_waittill_goal_or_fail(optional_time, var_b10abb137f685474, var_b10abe137f685b0d, var_b10abd137f6858da) {
  if(!isDefined(var_b10abb137f685474) && isDefined(var_b10abe137f685b0d)) {
    assert(0, "<dev string:x24>");
  }

  if(!(isDefined(var_b10abb137f685474) && isDefined(var_b10abe137f685b0d)) && isDefined(var_b10abd137f6858da)) {
    assert(0, "<dev string:x76>");
  }

  wait_array = ["goal", "bad_path", "script_goal_changed"];

  if(isDefined(var_b10abb137f685474)) {
    wait_array[wait_array.size] = var_b10abb137f685474;
  }

  if(isDefined(var_b10abe137f685b0d)) {
    wait_array[wait_array.size] = var_b10abe137f685b0d;
  }

  if(isDefined(var_b10abd137f6858da)) {
    wait_array[wait_array.size] = var_b10abd137f6858da;
  }

  if(isDefined(optional_time)) {
    result = utility::waittill_any_in_array_or_timeout(wait_array, optional_time);
  } else {
    result = utility::waittill_any_in_array_return(wait_array);
  }

  return result;
}

function bot_usebutton_wait(time, var_d466293d33138f08, var_d4662c3d331395a1) {
  level endon(#"game_ended");
  childthread use_button_stopped_notify();
  result = utility::waittill_any_timeout(time, var_d466293d33138f08, var_d4662c3d331395a1, "use_button_no_longer_pressed", "finished_use");
  self notify(#"stop_usebutton_watcher");
  return result;
}

function use_button_stopped_notify(var_d466293d33138f08, var_d4662c3d331395a1) {
  self endon(#"stop_usebutton_watcher");
  wait 0.05;

  while(self useButtonPressed()) {
    wait 0.05;
  }

  self notify(#"use_button_no_longer_pressed");
}

function bots_exist(var_2ec2e2b005cef623) {
  foreach(player in level.participants) {
    if(isai(player) || isautopilot(player)) {
      if(var_2ec2e2b005cef623) {
        if(!namespace_e4660467b9c59405::isteamparticipant(player)) {
          continue;
        }
      }

      return true;
    }
  }

  return false;
}

function bot_get_entrances_for_stance_and_index(stance, index, var_d084f3ad45fa98e7) {
  assert(!isDefined(stance) || stance == "<dev string:xd4>" || stance == "<dev string:xda>" || stance == "<dev string:xe1>");

  if(!isDefined(level.entrance_points_finished_caching)) {
    return;
  }

  assert(isDefined(index));

  if(isarray(index)) {
    if(var_d084f3ad45fa98e7) {
      closest_label = undefined;
      var_9eab19dab9ce05c7 = 999999999;

      foreach(label in index) {
        var_7eff8c5da08014a = function_f02c63b99c9614c9(level.entrance_indices, label);
        var_fed6dca9787f8b65 = level.entrance_origin_points[var_7eff8c5da08014a];
        var_fbf11e4918953888 = distancesquared(self.origin, var_fed6dca9787f8b65);

        if(var_fbf11e4918953888 < var_9eab19dab9ce05c7) {
          closest_label = label;
          var_9eab19dab9ce05c7 = var_fbf11e4918953888;
        }
      }

      index = closest_label;
      assert(isDefined(index));
    } else {
      index = utility::array_random(index);
    }
  }

  assert(isDefined(level.entrance_points));
  assert(isDefined(level.entrance_points[index]), index);
  entrances = level.entrance_points[index];

  if(!isDefined(stance) || stance == "stand") {
    return entrances;
  }

  if(stance == "crouch") {
    var_1918f74a86f236de = [];

    foreach(tacpoint in entrances) {
      if(tacpoint.crouch_visible_from[index]) {
        var_1918f74a86f236de[var_1918f74a86f236de.size] = tacpoint;
      }
    }

    return var_1918f74a86f236de;
  }

  if(stance == "prone") {
    var_1918f74a86f236de = [];

    foreach(tacpoint in entrances) {
      if(tacpoint.prone_visible_from[index]) {
        var_1918f74a86f236de[var_1918f74a86f236de.size] = tacpoint;
      }
    }

    return var_1918f74a86f236de;
  }
}

function bot_pick_random_point_in_radius(center_point, tacpoint_radius, var_5377866164f370c0, close_dist, far_dist) {
  point_picked = undefined;
  tacpoints = function_a034a927128ada11(center_point, tacpoint_radius, 0, 500, 2048);

  if(tacpoints.size >= 2) {
    point_picked = bot_find_random_midpoint(tacpoints, var_5377866164f370c0);
  }

  if(!isDefined(point_picked)) {
    if(!isDefined(close_dist)) {
      close_dist = 0;
    }

    if(!isDefined(far_dist)) {
      far_dist = 1;
    }

    rand_dist = randomfloatrange(self.bot_defending_radius * close_dist, self.bot_defending_radius * far_dist);
    rand_dir = anglesToForward((0, randomint(360), 0));
    point_picked = center_point + rand_dir * rand_dist;
  }

  return point_picked;
}

function bot_pick_random_point_from_set(center_point, tacpoint_set, var_5377866164f370c0) {
  point_picked = undefined;

  if(tacpoint_set.size >= 2) {
    var_c336ceaab633c157 = arraycopy(tacpoint_set);
    point_picked = bot_find_random_midpoint(var_c336ceaab633c157, var_5377866164f370c0);
  }

  if(!isDefined(point_picked)) {
    var_700eeaec4c91ab59 = utility::array_random(tacpoint_set);
    var_eb64955e05cec39d = var_700eeaec4c91ab59.origin - center_point;
    point_picked = center_point + vectorNormalize(var_eb64955e05cec39d) * length(var_eb64955e05cec39d) * randomfloat(1);
  }

  return point_picked;
}

function bot_find_random_midpoint(tacpoints, var_5377866164f370c0) {
  while(tacpoints.size >= 2) {
    var_fcfee4cd1b513b68 = randomint(tacpoints.size);
    tacpoint1 = tacpoints[var_fcfee4cd1b513b68];
    tacpoints[var_fcfee4cd1b513b68] = tacpoints[tacpoints.size - 1];
    tacpoints[tacpoints.size - 1] = undefined;
    var_fcfee7cd1b514201 = randomint(tacpoints.size);
    tacpoint2 = tacpoints[var_fcfee7cd1b514201];
    tacpoints[var_fcfee7cd1b514201] = tacpoints[tacpoints.size - 1];
    tacpoints[tacpoints.size - 1] = undefined;

    if(tacpointsvisible(tacpoint1, tacpoint2)) {
      midpoint = (tacpoint1.groundpos + tacpoint2.groundpos) * 0.5;

      if(!isDefined(var_5377866164f370c0) || self[[var_5377866164f370c0]](midpoint)) {
        return midpoint;
      }
    }
  }
}

function function_3ff7f45558bc6443() {
  level.bot_queued_process_queue = [];

  while(true) {
    waittillframeend();

    if(level.bot_queued_process_queue.size > 0) {
      process = level.bot_queued_process_queue[0];

      if(isDefined(process) && isDefined(process.owner)) {
        assert(isDefined(process.func));
        process.owner.var_9f3be5974f56c1b = 1;

        if(!isalive(process.owner)) {
          var_e05191752fd8108c = self.var_e05191752fd8108c ?? -1;
          var_daf57745f9274b82 = self.var_daf57745f9274b82 ?? -1;
          assertmsg("<dev string:xe7>" + process.owner.name + "<dev string:xf0>" + process.name + "<dev string:x11a>" + "<dev string:x130>" + gettime() + "<dev string:x13a>" + var_daf57745f9274b82 + "<dev string:x147>" + var_e05191752fd8108c);
        } else {
          assert(isbot(process.owner) || isautopilot(process.owner), "<dev string:xe7>" + process.owner.name + "<dev string:xf0>" + process.name + "<dev string:x15a>");
        }

        result = process.owner[[process.func]](flat_args(process.vararg, process.varargcount));
        process.owner.var_9f3be5974f56c1b = undefined;
        process.owner notify(process.name_complete, result);
      }

      for(i = 0; i < level.bot_queued_process_queue.size - 1; i++) {
        level.bot_queued_process_queue[i] = level.bot_queued_process_queue[i + 1];
      }

      level.bot_queued_process_queue[level.bot_queued_process_queue.size - 1] = undefined;
    }

    waitframe();
  }
}

function function_b5df752f95e3ba() {
  assert(isarray(level.bot_queued_process_queue));
  assert(isbot(self) || isautopilot(self), "<dev string:xe7>" + self.name + "<dev string:x179>");
  self.var_e05191752fd8108c = gettime();

  for(i = 0; i < level.bot_queued_process_queue.size; i++) {
    process = level.bot_queued_process_queue[i];

    if(process.owner == self) {
      for(j = i; j < level.bot_queued_process_queue.size - 1; j++) {
        level.bot_queued_process_queue[j] = level.bot_queued_process_queue[j + 1];
      }

      level.bot_queued_process_queue[level.bot_queued_process_queue.size - 1] = undefined;
      i--;
    }
  }
}

function bot_queued_process(source, process_name, process_func, ...) {
  assert(isarray(level.bot_queued_process_queue));
  assert(isbot(self) || isautopilot(self), "<dev string:xe7>" + self.name + "<dev string:x1c3>" + process_name + "<dev string:x15a>");

  if(!isalive(self)) {
    var_e05191752fd8108c = self.var_e05191752fd8108c ?? -1;
    var_daf57745f9274b82 = self.var_daf57745f9274b82 ?? -1;
    assertmsg("<dev string:xe7>" + self.name + "<dev string:x1c3>" + process_name + "<dev string:x11a>" + "<dev string:x130>" + gettime() + "<dev string:x13a>" + var_daf57745f9274b82 + "<dev string:x147>" + var_e05191752fd8108c);
  }

  assert(!self.var_9f3be5974f56c1b);
  process = spawnStruct();
  process.owner = self;
  process.source = source;
  process.name = process_name;
  process.name_complete = process.name + "|" + source + "|" + self getentitynumber() + "|" + gettime() + "|done";
  process.func = process_func;
  process.vararg = vararg;
  process.varargcount = varargcount;

  foreach(var_1cc5386d7a703319 in level.bot_queued_process_queue) {
    if(var_1cc5386d7a703319.owner == process.owner && var_1cc5386d7a703319.name_complete == process.name_complete) {
      assertmsg("<dev string:x1f2>" + self getentitynumber() + "<dev string:x1f8>" + "<dev string:x232>" + var_1cc5386d7a703319.name_complete + "<dev string:x245>" + process.name_complete);
      return;
    }
  }

  level.bot_queued_process_queue[level.bot_queued_process_queue.size] = process;
  self waittill(process.name_complete, result);
  return result;
}

function function_aa09e61c1e39cf69(...) {
  assert(isarray(vararg[0]) && vararg[0].size > 0);
  return self bottacpointpick(flat_args(vararg, varargcount));
}

function function_ec1247a9311f67a4(source, tacpoints, var_c49e1dc9451ce763, scoringtype, ...) {
  assert(isDefined(tacpoints));
  assert(isarray(tacpoints));
  assert(tacpoints.size > 0);
  return bot_queued_process(source, "BotTacPointPick", &function_aa09e61c1e39cf69, tacpoints, var_c49e1dc9451ce763, scoringtype, flat_args(vararg, varargcount));
}

function function_ece5c5e66210e78e(...) {
  assert(isarray(vararg[0]) && vararg[0].size > 0);
  return self bottacpointpickmultiple(flat_args(vararg, varargcount));
}

function function_75c1dc4534eb4f5d(source, tacpoints, var_c49e1dc9451ce763, var_f7551e333b6feae2, scoringtype, ...) {
  assert(isDefined(tacpoints));
  assert(isarray(tacpoints));
  assert(tacpoints.size > 0);
  return bot_queued_process(source, "BotTacPointPickMultiple", &function_ece5c5e66210e78e, tacpoints, var_c49e1dc9451ce763, var_f7551e333b6feae2, scoringtype, flat_args(vararg, varargcount));
}

function function_49a03bdfb6323905(var_acef6b0fde2dfabf) {
  return findentrances(var_acef6b0fde2dfabf);
}

function function_f3e86dad4d2f79dc(source, var_acef6b0fde2dfabf) {
  return bot_queued_process(source, "FindEntrances", &function_49a03bdfb6323905, var_acef6b0fde2dfabf);
}

function function_d8afa30324288771(source, process_name, process_func, ...) {
  return bot_queued_process(source, process_name, process_func, flat_args(vararg, varargcount));
}

function function_37a3a6193a454294() {
  var_f7016fbc6a3d3300 = getDvar(@ "hash_60a0d5bfe9495df6");

  if(var_f7016fbc6a3d3300) {
    return;
  }

  var_77ff22fce9e81fd0 = getDvar(@ "hash_7a6544615037bf02");

  if(var_77ff22fce9e81fd0) {
    return getxhashasset(var_77ff22fce9e81fd0);
  }

  if(level.gametypebundle.var_fd3a1a6b45be175c) {
    var_22b1f128d031cc4f = level.gametypebundle.var_fd3a1a6b45be175c[#"hash_cf5eb6a6c8fdc3a8"];

    if(var_22b1f128d031cc4f && var_22b1f128d031cc4f.behaviortreeasset) {
      return var_22b1f128d031cc4f.behaviortreeasset;
    }
  }
}

function function_8a733bde8a63352d() {
  var_bfbe643343ed59f9 = getDvar(@ "hash_a0c22b1c6174a80a", "");

  if(var_bfbe643343ed59f9 != "") {
    return getxhashasset(var_bfbe643343ed59f9);
  }

  if(level.gametypebundle.var_fd3a1a6b45be175c) {
    var_42f07e466884ca9 = level.gametypebundle.var_fd3a1a6b45be175c[#"hash_fc3e08496426bcba"];

    if(var_42f07e466884ca9 && var_42f07e466884ca9.botbtconstants) {
      return var_42f07e466884ca9.botbtconstants;
    }
  }

  return getxhashasset(%"hash_11eb7b386fce50f7");
}

function function_deef484b5b3a3977() {
  return isDefined(function_37a3a6193a454294());
}

function bot_is_remote_or_linked() {
  return utility::isusingremote() || self islinked() || self isusingremoteturret();
}

function function_443e66298844a5a(point, radius = 256, height = 72) {
  closestpoint = getclosestpointonnavmesh(point);
  var_b16376d34a3f4eb0 = closestpoint - point;

  if(length2dsquared(var_b16376d34a3f4eb0) > radius * radius) {
    return false;
  }

  if(abs(var_b16376d34a3f4eb0[2]) > height) {
    return false;
  }

  return true;
}

function function_50f097cf2d8512b1() {
  weapon_list = undefined;

  if(self.weaponlist.size > 0) {
    weapon_list = self.weaponlist;
  } else {
    weapon_list = self getweaponslistprimaries();
  }

  var_ae4bfc128b07dd9f = [];

  foreach(weapon in weapon_list) {
    if(!weapon.ismelee && (weapon.type == "bullet" || weapon.type == "projectile")) {
      var_ae4bfc128b07dd9f[var_ae4bfc128b07dd9f.size] = weapon;
    }
  }

  return var_ae4bfc128b07dd9f;
}

function bot_get_total_gun_ammo() {
  total_ammo = 0;
  weapon_list = function_50f097cf2d8512b1();

  foreach(weapon in weapon_list) {
    total_ammo += self getweaponammoclip(weapon);
    total_ammo += self getweaponammostock(weapon);
  }

  return total_ammo;
}

function bot_out_of_ammo() {
  return bot_get_total_gun_ammo() <= 0;
}

function bot_get_low_on_ammo(minfrac) {
  weapon_list = function_50f097cf2d8512b1();

  foreach(weapon in weapon_list) {
    max_clip_ammo = weaponclipsize(weapon);
    stock_ammo = self getweaponammostock(weapon);

    if(stock_ammo <= max_clip_ammo) {
      return true;
    }

    if(self getfractionmaxammo(weapon) <= minfrac) {
      return true;
    }
  }

  return false;
}

function bot_get_low_on_all_ammo(minfrac) {
  weapon_list = function_50f097cf2d8512b1();
  low_on_all_ammo = 0;
  lowammo = 0;

  foreach(weapon in weapon_list) {
    max_clip_ammo = weaponclipsize(weapon);
    stock_ammo = self getweaponammostock(weapon);

    if(stock_ammo <= max_clip_ammo || self getfractionmaxammo(weapon) <= minfrac) {
      lowammo++;
    }
  }

  if(lowammo == weapon_list.size) {
    low_on_all_ammo = 1;
  }

  return low_on_all_ammo;
}

function bot_get_grenade_ammo() {
  total_grenades = 0;
  offhand_list = self getweaponslistoffhands();

  foreach(weapon in offhand_list) {
    total_grenades += self getweaponammostock(weapon);
  }

  return total_grenades;
}

function bot_force_stance_for_time(stance, seconds) {
  self notify(#"bot_force_stance_for_time");
  self endon(#"bot_force_stance_for_time");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self botsetstance(stance);
  wait seconds;
  self botsetstance("none");
}

function bot_disable_movement_for_time(time) {
  self notify(#"hash_5bb290ffd5e7723c");
  self endon(#"hash_5bb290ffd5e7723c");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self botsetflag("disable_movement", 1);
  wait time;
  self botsetflag("disable_movement", 0);
}

function function_d84fd08da3207687(time) {
  self notify(#"hash_7e2dd3888c9e1ea2");
  self endon(#"hash_7e2dd3888c9e1ea2");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self botsetflag("disable_attack", 1);
  wait time;
  self botsetflag("disable_attack", 0);
}

function function_647587f8e2d828a7(position, radius) {
  navpoint = self getclosestreachablepointonnavmesh(position);
  return distance(navpoint, position) <= (radius ?? 100);
}

function bot_item_matches_purpose(purpose, weaponitem) {
  assert(isDefined(weaponitem));

  switch (purpose) {
    case #"hash_c668866445f6783d":
      rootstring = getweaponrootstring(weaponitem);

      switch (rootstring) {
        case #"hash_36b7174a04de8799":
          return true;
      }

      break;
    case #"hash_82ea0e6e4f123b62":
      rootstring = getweaponrootstring(weaponitem);

      switch (rootstring) {
        case #"hash_1cd346c1ee356308":
        case #"hash_333525cef39d0c66":
        case #"hash_4714926c2f3e2d15":
        case #"hash_67182e3e0048056f":
        case #"hash_f7d2b3d20ecdcc2c":
          return true;
      }

      switch (weaponitem.var_5e3a1c87edc1edd5) {
        case #"hash_22d2079b97c4a1a4":
        case #"at_mine":
        case #"hash_c1a8453adc64d11d":
          return true;
      }

      break;
    case #"hash_b88634b3edd5e12":
      switch (weaponitem.var_5e3a1c87edc1edd5) {
        case #"c4":
          return true;
      }

      break;
    case #"hash_ef605d4a0c81fb31":
      switch (weaponitem.basename) {
        case #"hash_af8ceb5f2fc2f9cd":
          return true;
      }

      break;
  }

  return false;
}