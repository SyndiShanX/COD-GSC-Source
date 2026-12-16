/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_260830c4068c44eb.gsc
**********************************************/

#using script_29adfedafc8723b8;
#using script_3dd7bc356dbe2135;
#using script_51b5b9b62c387798;
#using script_cb233a7d6343014;
#using script_d63697598f8e713;
#using scripts\anim\utility_common;
#using scripts\asm\asm;
#using scripts\common\utility;

#namespace utility;

function get_group(name) {
  if(!isDefined(level.stealth.groupdata.groups[name])) {
    return;
  }

  return level.stealth.groupdata.groups[name].members;
}

function get_group_flagname(f, group) {
  if(!isDefined(group)) {
    assert(issentient(self), "<dev string:x24>");
    group = self.script_stealthgroup;
  }

  name = f + "-Group:" + group;
  return name;
}

function group_flag_wait(f) {
  name = get_group_flagname(f);
  flag_wait(name);
}

function group_flag_waitopen(f) {
  name = get_group_flagname(f);
  flag_waitopen(name);
}

function group_flag_init(f) {
  assert(issentient(self), "<dev string:x24>");

  if(isDefined(self.script_stealthgroup)) {
    self.script_stealthgroup = string(self.script_stealthgroup);
  } else {
    self.script_stealthgroup = "default";
  }

  if(!ismp() && self.team == "allies") {
    self.script_stealthgroup += "allies";
  }

  if(!flag_exist(f)) {
    flag_init(f);
  }

  name = get_group_flagname(f);

  if(!flag_exist(name)) {
    flag_init(name);

    if(!isDefined(level.stealth.group.flags[f])) {
      level.stealth.group.flags[f] = [];
    }

    level.stealth.group.flags[f][level.stealth.group.flags[f].size] = name;
  }
}

function group_setcombatgoalRadius(group, goalradius) {
  assert(isDefined(level.stealth));

  if(!isDefined(level.stealth.combat_goalradius)) {
    level.stealth.combat_goalradius = [];
  }

  level.stealth.combat_goalradius[group] = goalradius;
}

function group_add() {
  assert(issentient(self), "<dev string:x24>");

  if(!isDefined(level.stealth.group.groups[self.script_stealthgroup])) {
    level.stealth.group.groups[self.script_stealthgroup] = [];
    level.stealth.group notify(self.script_stealthgroup);
  }

  level.stealth.group.groups[self.script_stealthgroup][level.stealth.group.groups[self.script_stealthgroup].size] = self;
}

function group_spotted_flag() {
  if(!ismp()) {
    assert(self.team != "<dev string:x42>", "<dev string:x47>");
  }

  name = get_group_flagname("stealth_spotted");
  return flag(name);
}

function any_groups_in_combat() {
  if(!flag("stealth_enabled")) {
    return 0;
  }

  return stealthgetanyaiincombat();
}

function check_stealth() {
  assert(isDefined(self.stealth), "<dev string:x76>" + self.origin);
}

function set_detect_ranges(hidden, spotted) {
  if(!isDefined(hidden) && !isDefined(spotted)) {
    assertmsg("<dev string:xa6>");
  }

  stealth_manager::set_detect_ranges_internal(hidden, spotted);
}

function set_min_detect_range_darkness(hidden, spotted) {
  if(!isDefined(hidden) && !isDefined(spotted)) {
    assertmsg("<dev string:xc8>");
  }

  if(isDefined(hidden)) {
    setstealthminrangedarkness("hidden", "prone", hidden["prone"]);
    setstealthminrangedarkness("hidden", "crouch", hidden["crouch"]);
    setstealthminrangedarkness("hidden", "stand", hidden["stand"]);
  }

  if(isDefined(spotted)) {
    setstealthminrangedarkness("spotted", "prone", spotted["prone"]);
    setstealthminrangedarkness("spotted", "crouch", spotted["crouch"]);
    setstealthminrangedarkness("spotted", "stand", spotted["stand"]);
  }
}

function function_b8f117b8ee39614c(hidden, spotted) {
  if(!isDefined(hidden) && !isDefined(spotted)) {
    assertmsg("<dev string:xc8>");
  }

  if(isDefined(hidden)) {
    setstealthminrangeshadow("hidden", "prone", hidden["prone"]);
    setstealthminrangeshadow("hidden", "crouch", hidden["crouch"]);
    setstealthminrangeshadow("hidden", "stand", hidden["stand"]);
  }

  if(isDefined(spotted)) {
    setstealthminrangeshadow("spotted", "prone", spotted["prone"]);
    setstealthminrangeshadow("spotted", "crouch", spotted["crouch"]);
    setstealthminrangeshadow("spotted", "stand", spotted["stand"]);
  }
}

function do_stealth() {
  if(!isDefined(level.player.stealth)) {
    init::set_stealth_mode(1);
  }

  switch (self.team) {
    case #"hash_5f54b9bf7583687f":
      thread friendly::main();
      break;
    case #"hash_a571cacc018623b8":
      thread neutral::main();
      break;
    default:
      thread enemy::main();
      break;
  }
}

function save_last_goal() {
  if(isDefined(self.stealth.last_goal)) {
    return;
  }

  self.saved_script_forcegoal = self.script_forcegoal;

  if(isDefined(self.patharray)) {
    if(self.patharrayindex == self.patharray.size - 1) {
      index = self.patharrayindex;
    } else {
      index = self.patharrayindex + 1;
    }

    self.stealth.last_goal = self.patharray[index];
    self.stealth.var_12a0e163c482d832 = self.patharraystartnode;
    return;
  }

  if(isDefined(self.last_set_goalnode)) {
    self.stealth.last_goal = self.last_set_goalnode;
    return;
  }

  if(isDefined(self.last_set_goalent)) {
    self.stealth.last_goal = self.last_set_goalent;
  }
}

function set_patrol_move_loop_anim(animoverride) {
  assertmsg("<dev string:xea>");
}

function set_patrol_style(style, allowreact, reactposition, magnitude) {
  switch (style) {
    case #"hash_186d745a92c317d9":
      self.var_7a84781005a5b751 = 1;
      break;
  }

  self setpatrolstyle(style, allowreact, reactposition, magnitude);
}

function get_patrol_style() {
  assert(isDefined(self.stealth));
  return asm::asm_getdemeanor();
}

function set_patrol_react(position, magnitude) {
  self setpatrolreact(position, magnitude);
}

function function_d0d7f079256093cf() {
  if(isDefined(self.fnstealthgotonode) && isDefined(self.stealth.last_goal)) {
    if(isDefined(self.saved_script_forcegoal)) {
      self.script_forcegoal = self.saved_script_forcegoal;
    }

    self thread[[self.fnstealthgotonode]](self.stealth.last_goal, undefined, undefined, self.stealth.var_12a0e163c482d832);
    self.saved_script_forcegoal = undefined;
    self.stealth.last_goal = undefined;
    self.stealth.var_12a0e163c482d832 = undefined;
    return true;
  }

  return false;
}

function is_visible(other) {
  if(isPlayer(self)) {
    if(within_fov(self.origin, self.angles, other.origin, 0.766)) {
      if(isDefined(other.tagging_visible) || tagging_shield()) {
        return 1;
      }

      if(utility_common::player_can_see_ai(self, other, 250)) {
        return 1;
      }
    }
  } else if(self.team == other.team) {
    return self cansee(other, 300);
  } else {
    return self cansee(other);
  }

  return 0;
}

function tagging_shield() {
  return isDefined(self.offhandshield) && self.offhandshield.active;
}

function setbattlechatter(state) {
  if(isDefined(level.stealth) && isDefined(level.stealth.fnsetbattlechatter)) {
    return [[level.stealth.fnsetbattlechatter]](state);
  }
}

function addeventplaybcs(eventaction, eventtype, modifier, delay, eventstruct, force) {
  if(isDefined(level.stealth) && isDefined(level.stealth.fnaddeventplaybcs)) {
    return [[level.stealth.fnaddeventplaybcs]](eventaction, eventtype, modifier, delay, eventstruct, force);
  }
}

function animgenericcustomanimmode(guy, custom_animmode, anime, tag, thread_func, var_286dcaa00c931ac3) {
  if(isDefined(level.stealth) && isDefined(level.stealth.fnanimgenericcustomanimmode)) {
    return [[level.stealth.fnanimgenericcustomanimmode]](guy, custom_animmode, anime, tag, thread_func, var_286dcaa00c931ac3);
  }
}

function stealth_music(musichidden, musicspotted) {
  self notify(#"stealth_music");
  self endon(#"stealth_music");
  thread stealth_music_pause_monitor();

  while(true) {
    flag_wait("stealth_enabled");
    flag_waitopen("stealth_spotted");
    flag_waitopen("stealth_music_pause");
    function_d5f9ab800a1a548d();

    foreach(player in level.players) {
      player thread stealth_music_transition(musichidden);
    }

    flag_wait("stealth_spotted");
    flag_waitopen("stealth_music_pause");
    function_7edd90d21374b690();

    foreach(player in level.players) {
      player thread stealth_music_transition(musicspotted);
    }
  }
}

function function_7edd90d21374b690() {
  if(isDefined(level.var_e2995d76ab488bc7)) {
    wait level.var_e2995d76ab488bc7;
  }

  if(getdvarint(@ "hash_5cf56ca298c06c21", 0) != 0) {
    wait getdvarint(@ "hash_5cf56ca298c06c21", 0);
  }
}

function function_d5f9ab800a1a548d() {
  if(isDefined(level.var_32c18ad622cb0062)) {
    wait level.var_32c18ad622cb0062;
  }

  if(getdvarint(@ "hash_9a92f5b582657d72", 0) != 0) {
    wait getdvarint(@ "hash_9a92f5b582657d72", 0);
  }
}

function stealth_music_stop() {
  self notify(#"stealth_music");
  self notify(#"stealth_music_pause_monitor");

  foreach(player in level.players) {
    player thread stealth_music_transition(undefined);
  }
}

function stealth_music_pause_monitor(musichidden, musicspotted) {
  self notify(#"stealth_music_pause_monitor");
  self endon(#"stealth_music_pause_monitor");

  while(true) {
    flag_wait("stealth_music_pause");

    foreach(player in level.players) {
      player thread stealth_music_transition(undefined);
    }

    flag_waitopen("stealth_music_pause");

    if(flag("stealth_spotted")) {
      foreach(player in level.players) {
        player thread stealth_music_transition(musicspotted);
      }

      continue;
    }

    foreach(player in level.players) {
      player thread stealth_music_transition(musichidden);
    }
  }
}

function stealth_music_transition(aliasto) {
  if(isDefined(self.fnstealthmusictransition)) {
    return [[self.fnstealthmusictransition]](aliasto);
  }
}

function update_light_meter() {
  if(isDefined(self.fnupdatelightmeter)) {
    return [[self.fnupdatelightmeter]]();
  }
}

function enable_stealth_for_ai(enabled) {
  if(!enabled) {
    self.maxvisibledist = 8192;

    if(ent_flag_exist("stealth_enabled") && ent_flag("stealth_enabled") && self.team == "axis") {
      dummyevent = spawnStruct();
      dummyevent.origin = level.player.origin;
      dummyevent.investigate_point = level.player.origin;
      dummyevent.investigate_pos = level.player.origin;
      dummyevent.type = "combat";
      dummyevent.typeorig = "attack";
      self.dontevershoot = 0;
      self.dontattackme = 0;
      enemy::bt_event_combat(dummyevent);
    }
  }

  if(ent_flag_exist("stealth_enabled")) {
    if(enabled) {
      ent_flag_set("stealth_enabled");
      return;
    }

    ent_flag_clear("stealth_enabled");
  }
}

function custom_state_functions(array) {
  assert(!isDefined(self.stealth), "<dev string:x10c>");

  if(isDefined(array["spotted"])) {
    self.stealth_state_func["spotted"] = array["spotted"];
  }

  if(isDefined(array["hidden"])) {
    self.stealth_state_func["hidden"] = array["hidden"];
  }
}

function set_stealth_func(type, func) {
  self.stealth.funcs[type] = func;

  if(isai(self)) {
    self setstealthfunction(type, func);
  }
}

function function_64b04fdefb6e65b5(eventtype, funcoverride) {
  if(isDefined(eventtype) && isDefined(self.stealth) && isDefined(self.stealth.funcs)) {
    self.stealth.funcs["should_ignore_" + eventtype] = funcoverride;

    if(isai(self)) {
      function_9acf7a20a30174b9(eventtype, self);
      return;
    }

    function_9acf7a20a30174b9(eventtype);
  }
}

function function_687d8d65c40a5f86(eventtype, funcfinish) {
  if(isDefined(eventtype) && isDefined(self.stealth) && isDefined(self.stealth.funcs)) {
    self.stealth.funcs["finish_" + eventtype] = funcfinish;
  }
}

function bcisincombat() {
  self endon(#"death");

  if(isDefined(self.fnisinstealthcombat) && self[[self.fnisinstealthcombat]]()) {
    return true;
  }

  if(!isDefined(self.stealth)) {
    return true;
  }

  return false;
}

function _autosave_stealthcheck() {
  return true;
}

function get_player_drone() {
  if(isDefined(level.stealth.fngetplayerdrone)) {
    return [[level.stealth.fngetplayerdrone]](self);
  }
}

function function_fd44d9723f2344f9(ai_array, state) {
  foreach(ai in ai_array) {
    if(!isDefined(ai)) {
      continue;
    }

    switch (state) {
      case 0:
        if(ai is_idling()) {
          return true;
        }

        break;
      case 1:
        if(ai is_investigating()) {
          return true;
        }

        break;
      case 2:
        if(ai is_hunting()) {
          return true;
        }

        break;
      case 3:
        if(ai function_4d40994d0dcca395()) {
          return true;
        }

        break;
    }
  }

  return false;
}

function is_idling() {
  if(!isDefined(self.stealth)) {
    return 0;
  }

  return self[[self.fnisinstealthidle]]();
}

function is_investigating() {
  if(!isDefined(self.stealth)) {
    return 0;
  }

  return self[[self.fnisinstealthinvestigate]]();
}

function is_hunting() {
  if(!isDefined(self.stealth)) {
    return 0;
  }

  return self[[self.fnisinstealthhunt]]();
}

function function_4d40994d0dcca395() {
  if(!isDefined(self.stealth)) {
    return 1;
  }

  return self[[self.fnisinstealthcombat]]();
}

function function_227c1c2c6c7ebd6a(state, event) {
  if(!isDefined(self.stealth)) {
    return;
  }

  self[[self.fnsetstealthstate]](state, event);
}

function function_a5691d86c41d07b6(filter_func, severity) {
  all_states = 0;

  if(!isDefined(severity)) {
    severity = ["all"];
    all_states = 1;
  }

  if(!isarray(severity)) {
    severity = [severity];
  }

  if(!all_states) {
    all_states = arraycontains(severity, "all");
  }

  if(all_states || arraycontains(severity, "investigate")) {
    function_64b04fdefb6e65b5("investigate", filter_func);
  }

  if(all_states || arraycontains(severity, "cover_blown")) {
    function_64b04fdefb6e65b5("cover_blown", filter_func);
  }

  if(all_states || arraycontains(severity, "combat")) {
    function_64b04fdefb6e65b5("combat", filter_func);
  }

  if(all_states || arraycontains(severity, "curious")) {
    function_64b04fdefb6e65b5("curious", filter_func);
  }
}

function function_5b80d6349b44d21e() {
  range = level.stealth.damage_auto_range;

  if(isDefined(self.stealth.override_damage_auto_range)) {
    range = self.stealth.override_damage_auto_range;
  } else if(isDefined(level.stealth.override_damage_auto_range)) {
    range = level.stealth.override_damage_auto_range;
  }

  if(!isDefined(range)) {
    range = 240;
  }

  return range;
}

function function_9b26df59f53984e6() {
  range = level.stealth.damage_sight_range;

  if(isDefined(self.stealth.override_damage_sight_range)) {
    range = self.stealth.override_damage_sight_range;
  } else if(isDefined(level.stealth.override_damage_sight_range)) {
    range = level.stealth.override_damage_sight_range;
  }

  if(!isDefined(range)) {
    range = 750;
  }

  return range;
}

function function_ac3486ad5117f239() {
  range = level.stealth.var_4819c1af33f93f1e;

  if(isDefined(self.stealth.var_cb5942db012d8899)) {
    range = self.stealth.var_cb5942db012d8899;
  } else if(isDefined(level.stealth.var_cb5942db012d8899)) {
    range = level.stealth.var_cb5942db012d8899;
  }

  if(!isDefined(range)) {
    range = 1200;
  }

  return range;
}

function function_29f489d90abd76e4(eventtype, other, type, isperipheral) {
  if(!(isDefined(self) && isDefined(self.stealth))) {
    return;
  }

  rangeauto = function_5b80d6349b44d21e();
  rangesight = function_9b26df59f53984e6();

  if(isperipheral) {
    rangesight = function_ac3486ad5117f239();
  }

  stealtheventbroadcast(eventtype, self, other, rangeauto, rangesight, type);
}