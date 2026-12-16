/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_d63697598f8e713.gsc
*********************************************/

#using script_1d517e4b72132535;
#using script_2373da272a381e70;
#using script_260830c4068c44eb;
#using script_614a6922f8440723;
#using script_66fb5e83a5a97883;
#using script_7540b06028fffa17;
#using script_7980b6b79a1821a0;
#using script_7b86b7ae0a3ab923;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\scene;
#using scripts\common\utility;

#namespace enemy;

function main() {
  init_settings();
  init_flags();
  group::addtogroup(self.script_stealthgroup, self);

  if(!self.var_31ab1ef29534375a) {
    self setpatrolstylebase();
  }

  event::event_init_entity();
  thread monitor_damage_thread();
  self function_2534a85eba6b0e0b("noncombat");
  bt_set_stealth_state("idle");
  stealth_init_goal_radius();

  thread debug::debug_enemy();

  if(isDefined(self.fnstealthflashlighton)) {
    self.stealth.funcs["flashlight_on"] = self.fnstealthflashlighton;
  }

  if(isDefined(self.fnstealthflashlightoff)) {
    self.stealth.funcs["flashlight_off"] = self.fnstealthflashlightoff;
  }

  if(isDefined(self.var_dbed7de5e9371f9e)) {
    self.stealth.funcs["flashlight_attach"] = self.var_dbed7de5e9371f9e;
  }

  if(isDefined(self.fnstealthflashlightdetach)) {
    self.stealth.funcs["flashlight_detach"] = self.fnstealthflashlightdetach;
  }

  self.stealth.funcs["on_state_change"] = &onstatechange;

  if(getdvarint(@ "ai_disablestealthgroups", 0) == 0) {
    self.stealth_groupname = self.script_stealthgroup;
  }

  if(isDefined(level.interactive_doors) && level.interactive_doors.var_361f561678f13dfb) {
    thread door::suspicious_door_thread();
  }

  if(isDefined(self.aisettings) && isDefined(self.aisettings.var_e8400426d366b67f) && self.aisettings.var_e8400426d366b67f != "zombie_default") {
    temp = 0;
  }

  if(isDefined(level.stealth) && isDefined(level.stealth.sightconfigtemplate) && !(isDefined(self.aisettings) && isDefined(self.aisettings.var_e8400426d366b67f))) {
    self setsightconfigtemplateoverride(level.stealth.sightconfigtemplate);
  }

  if(isDefined(level.var_d2acb1f87b1cb3ad)) {
    self[[level.var_d2acb1f87b1cb3ad]]();
  }

  if(isDefined(level.stealth.fninitenemygame)) {
    self thread[[level.stealth.fninitenemygame]]();
  }
}

function init_flags() {
  utility::ent_flag_init("stealth_enabled");
  utility::ent_flag_set("stealth_enabled");
  utility::group_flag_init("stealth_spotted");
}

function stealth_init_goal_radius() {
  if(isDefined(self.goalradius)) {
    return;
  }

  if(isDefined(self.script_radius)) {
    self.goalradius = self.script_radius;
    return;
  }

  if(isDefined(self.script_goalradius)) {
    self.goalradius = self.script_goalradius;
    return;
  }

  if(!isDefined(self getgoalvolume())) {
    self.goalradius = level.default_goalradius;
  }
}

function init_settings() {
  self.stealth = spawnStruct();
  self.stealth_enabled = 1;
  self.stealth_bsmstate = 4;
  self.stealth.funcs = [];
  self.stealth.max_warnings = 2;

  self.stealth.ai_event = "<dev string:x24>";
  self.stealth.ai_event_prev = "<dev string:x24>";

  self.newenemyreactiondistsq = squared(geteventdefaultdistance("footstep_sprint")) ?? 640;
  corpse::corpse_init_entity();
  self.event_escalation_scalar = 0;
  self.disablegrenaderesponse = 1;
  self.canacquirenearbytacvisenemies = 0;
}

function death_cleanup() {
  if(isDefined(self)) {
    self setthreatsightstate("death");
  }

  if(isDefined(self.stealth_vo_ent)) {
    self.stealth_vo_ent thread death_vo_cleanup();
  }
}

function death_vo_cleanup() {
  self stopsounds();
  waitframe();
  self delete();
}

function add_active_sense_function(function) {
  assert(isDefined(self.stealth), "<dev string:x25>" + self getentitynumber() + "<dev string:x45>" + self.origin);

  if(!isDefined(self.stealth.active_sense_funcs)) {
    self.stealth.active_sense_funcs = [];
  }

  self.stealth.active_sense_funcs[self.stealth.active_sense_funcs.size] = function;
}

function set_blind(blind, force) {
  if(!isDefined(self.stealth)) {
    return;
  }

  if(!blind && !self.stealthblind) {
    return;
  }

  var_3fdb7f26e60d8449 = isDefined(self.fnisinstealthcombat) && self[[self.fnisinstealthcombat]]();
  var_67747a058e6e82ac = isDefined(self.fnisinstealthhunt) && self[[self.fnisinstealthhunt]]();
  iscombat = var_3fdb7f26e60d8449 || var_67747a058e6e82ac;

  if(blind && (!iscombat || force)) {
    self.stealthblind = 1;
    self setsightstate("blind");
    return;
  }

  self.stealthblind = 0;

  if(iscombat) {
    self setsightstate("spotted");
    return;
  }

  self setsightstate("hidden");
}

function alertlevel_normal(param) {
  thread utility::addeventplaybcs("stealth", "announce5", "alertreset");
  self function_2534a85eba6b0e0b("noncombat");
  bt_set_stealth_state("idle");
  utility::function_d0d7f079256093cf();
}

function set_default_stealth_funcs() {
  level utility::set_stealth_func("go_to_node_wait", &go_to_node_wait);
  level utility::set_stealth_func("go_to_node_arrive", &go_to_node_arrived);
  level utility::set_stealth_func("go_to_node_post_wait", &go_to_node_post_wait);
  level utility::set_stealth_func("reset", &alertlevel_normal);
  level utility::set_stealth_func("set_patrol_style", &utility::set_patrol_style);
  level utility::set_stealth_func("trigger_cover_blown", &trigger_cover_blown);
  level utility::set_stealth_func("finish", &bt_event_handler_severity_finish);
  level utility::set_stealth_func("override_should_ignore", &function_463fae6351fcecdb);
}

function monitor_damage_thread() {
  team = self.team;

  while(isalive(self)) {
    other = undefined;

    while(true) {
      if(!isalive(self)) {
        return;
      }

      self waittill(#"damage", dmg, attacker, null, point, type);
      check_kill_damage(dmg, attacker, point);
      event_spot = self.origin;

      if(isalive(self) && !utility::ent_flag("stealth_enabled")) {
        continue;
      }

      if(isalive(attacker)) {
        other = attacker;
      }

      if(!isDefined(other)) {
        continue;
      }

      if(callbacks::stealth_call("damage", dmg, attacker, type)) {
        continue;
      }

      if(isalive(self)) {
        self aieventlistenerevent("damage", other, other.origin);
      }

      if(isPlayer(other) || isDefined(other.team) && other.team != team) {
        break;
      }

      if(other.classname == "script_model") {
        if(other.isbarrel) {
          break;
        }
      }
    }

    if(isalive(self)) {
      utility::function_29f489d90abd76e4("ally_hurt_peripheral", other, type, 1);
      utility::function_29f489d90abd76e4("ally_damaged", other, type);
      continue;
    }

    utility::function_29f489d90abd76e4("ally_hurt_peripheral", other, type, 1);
    utility::function_29f489d90abd76e4("ally_killed", other, type);
  }
}

function check_kill_damage(damage, attacker, origin) {
  if(isDefined(self.disableeasystealthheadshot) || !level.gamemodebundle.var_c95917081eda4b61) {
    return;
  }

  if(isalive(self) && damage > 0 && self.damagemod != "MOD_MELEE" && self.damagemod != "MOD_IMPACT" && self.alertlevel != "combat") {
    eyepos = self getEye();

    if(distancesquared(origin, eyepos) < squared(level.stealth.head_shot_dist)) {
      self dodamage(self.health, origin, attacker, attacker, "MOD_HEAD_SHOT");

      if(isDefined(self.stealth)) {
        self.stealth.override_damage_auto_range = 128;
      }
    }
  }
}

function shotisreasonablysafe(target) {
  guys = getaiunittypearray("bad_guys", "all");
  potentialguys = [];
  autorangesq = squared(level.stealth.damage_auto_range);
  sightrangesq = squared(level.stealth.damage_sight_range);

  foreach(guy in guys) {
    if(guy == target) {
      continue;
    }

    var_254b78e5870406b9 = distancesquared(target.origin, guy.origin);

    if(var_254b78e5870406b9 < autorangesq) {
      return false;
    }

    if(var_254b78e5870406b9 < sightrangesq) {
      if(guy getthreatsight(self) > 0) {
        return false;
      }

      if(guy math::point_in_fov(target.origin, 0) && guy hastacvis(target)) {
        return false;
      }

      potentialguys[potentialguys.size] = guy;
    }
  }

  foreach(guy in potentialguys) {
    if(guy cansee(target)) {
      return false;
    }
  }

  return true;
}

function shotisbadidea(target) {
  guys = getaiunittypearray("bad_guys", "all");
  potentialguys = [];
  autorangesq = squared(level.stealth.damage_auto_range);
  sightrangesq = squared(level.stealth.damage_sight_range);

  foreach(guy in guys) {
    if(guy == target) {
      continue;
    }

    var_254b78e5870406b9 = distancesquared(target.origin, guy.origin);

    if(var_254b78e5870406b9 < autorangesq) {
      return true;
    }

    if(var_254b78e5870406b9 < sightrangesq) {
      if(guy getthreatsight(self) > 0) {
        return true;
      }

      if(guy math::point_in_fov(target.origin, 0)) {
        if(guy hastacvis(target)) {
          return true;
        }

        potentialguys[potentialguys.size] = guy;
      }
    }
  }

  foreach(guy in potentialguys) {
    if(guy cansee(target)) {
      return true;
    }
  }

  return false;
}

function headtrack_player_toggle(bool) {
  if(bool) {
    if(!isDefined(self.stealth.allowplayerheadtracking)) {
      self.stealth.allowplayerheadtracking = 1;
    } else if(!self.stealth.allowplayerheadtracking) {
      return;
    }

    if(!isDefined(self.stealth.looking_at_entity)) {
      self.stealth.looking_at_entity = level.player;
    }

    utility::lookatentity(level.player);
    return;
  }

  if(isDefined(self.stealth.looking_at_entity)) {
    self.stealth.looking_at_entity = undefined;
    utility::lookatentity();
  }
}

function lock_player_headtracking_off(duration) {
  self endon(#"death");
  self notify(#"lock_headtracking_off");
  self endon(#"lock_headtracking_off");
  disable_player_headtracking();
  wait duration;
  enable_player_headtracking();
}

function disable_player_headtracking() {
  self.stealth.allowplayerheadtracking = 0;
  headtrack_player_toggle(0);
}

function enable_player_headtracking() {
  self.stealth.allowplayerheadtracking = 1;
}

function function_463fae6351fcecdb(event) {
  originaleventtype = event.type;
  originaleventname = event.typeorig;
  bignore = callbacks::stealth_call("should_ignore_" + event.typeorig, event);

  if(!isDefined(bignore)) {
    bignore = callbacks::stealth_call("should_ignore_" + event.type, event);

    if(!isDefined(bignore)) {
      assertmsg("<dev string:x4e>" + event.type + "<dev string:xed>" + event.typeorig);
      return 0;
    }
  }

  if(isDefined(event.typeorig)) {
    function_e7f164cd46a07420(event.typeorig, event.entity, self, event.type, event.origin, event.investigate_pos);
  } else {
    assertmsg("<dev string:xfb>" + originaleventtype + "<dev string:xed>" + originaleventname);
  }

  return bignore;
}

function function_438a5b2f909cbf67(event) {
  if(!isPlayer(event.entity)) {
    return true;
  }

  if(event.entity getstance() != "stand") {
    return true;
  }

  return false;
}

function should_ignore_sprint_footstep(event) {
  if(isPlayer(event.entity)) {
    dist_sq = distancesquared(self.origin, event.origin);
    traceoffset = (0, 0, 18);
    ignoreents = arraycombine(getstealthcantracetoaiignoreents(), self function_284c569723782234());
    var_4e66fa081bd2a2ca = self function_15a0fb69a0c74776(event.entity, "footstep");

    if(dist_sq < var_4e66fa081bd2a2ca * var_4e66fa081bd2a2ca) {
      return false;
    } else if(utility::can_trace_to_ai(event.origin + traceoffset, self, ignoreents)) {
      if(isDefined(self.sprintfootstepradius)) {
        sprintfootstepradius = self.sprintfootstepradius;

        if(dist_sq < sprintfootstepradius * sprintfootstepradius) {
          return false;
        }
      }

      playervisible = self cansee(event.entity);

      if(!playervisible && self function_7d1a50702c523b66(event.entity)) {
        return false;
      }
    }
  }

  return true;
}

function event_override_disguise(event) {
  if(issentient(event.entity)) {
    switch (event.typeorig) {
      case #"hash_161d2d6c65d1cc82":
      case #"hash_37d1562da9bab005":
      case #"hash_52ad2c78c47fbfc8":
      case #"hash_9715afcc5dd0e063":
        thread threat_sight::threat_sight_force_visible(event.entity, 1);
        return true;
    }
  }

  return false;
}

function event_override_controlling_robot(event) {
  if(issentient(event.entity)) {
    switch (event.typeorig) {
      case #"hash_161d2d6c65d1cc82":
        return true;
      case #"hash_1d0022d9b49074c0":
      case #"hash_1de3ab20a61203e4":
      case #"hash_412938e72fd9ab35":
      case #"hash_46bae15508b25675":
      case #"hash_937c75a05af24ea4":
      case #"hash_c910677ee9c31085":
      case #"hash_de811d1d5fa7e6b4":
      case #"hash_ea10345acf995244":
        event.type = "combat";
        return false;
    }
  }

  if(event.type != "combat") {
    return true;
  }

  return false;
}

function event_anyone_within_radius(eventorigin, dist) {
  distsq = dist * dist;
  ais = getaiunittypearray("bad_guys", "all");

  foreach(ai in ais) {
    if(distancesquared(eventorigin, ai.origin) <= distsq) {
      return true;
    }
  }

  return false;
}

function event_handler_translate_severity(event) {
  if(!(isDefined(event) && isDefined(event.typeorig))) {
    return;
  }

  if(self[[self.fnisinstealthhunt]]()) {
    if(event.type == "investigate") {
      event.type = "cover_blown";
    }
  }

  switch (event.typeorig) {
    case #"hash_641050446d8ad59e":
      if(self.unittype == "dog") {
        event.type = "investigate";
      } else {
        evententid = undefined;

        if(isDefined(event.entity) && issentient(event.entity)) {
          evententid = event.entity getentitynumber();
        }

        if(isDefined(evententid) && self getthreatsightflag(event.entity, 2)) {
          var_9c34fd71a31eea4b = event.entity;

          if(isPlayer(event.entity)) {
            drone = event.entity utility::get_player_drone();

            if(isDefined(drone) && !self cansee(event.entity)) {
              var_9c34fd71a31eea4b = drone;
            }
          }

          self getenemyinfo(var_9c34fd71a31eea4b);
          event.type = "combat";
        }
      }

      break;
    case #"hash_ea10345acf995244":
      if(isDefined(event.entity) && event.entity.model == "offhand_1h_wm_bottle_v0") {
        event.type = "cover_blown";
      } else if(event_anyone_within_radius(event.origin, 128)) {
        event.type = "combat";
      }

      break;
    case #"hash_1d0022d9b49074c0":
      if(event_anyone_within_radius(event.origin, 192)) {
        event.type = "combat";
      } else if(distancesquared(event.origin, self.origin) <= 1048576) {
        event.type = "combat";
      }

      break;
    case #"hash_412938e72fd9ab35":
      if(distancesquared(event.origin, self.origin) < 640000) {
        event.type = "combat";
      }

      break;
    case #"hash_eaa4394d31c175bf":
      if(self hastacvis(event.origin, 0) && distance2dsquared(event.origin, self.origin) < 36864) {
        event.type = "combat";
      }

      break;
  }
}

function trigger_cover_blown(event) {
  if(!isDefined(self.stealth)) {
    return;
  }

  self.var_7a84781005a5b751 = 1;
}

function react_announce(event) {
  self endon(#"death");
  delaytime = randomfloatrange(0.5, 1.1);

  switch (event.type) {
    case #"hash_e21b072df2b47f94":
      thread utility::addeventplaybcs("stealth", "announce5", "investigate", delaytime, event);
      println("<dev string:x16d>" + self getentitynumber() + "<dev string:x185>" + event.typeorig + "<dev string:x1b6>");

      debug::function_99160db0ba80d27b(self, "<dev string:x1d6>");

      return true;
    case #"hash_f796130a9b9cec5":
      thread utility::addeventplaybcs("stealth", "announce5", "coverblown", delaytime, event);
      println("<dev string:x16d>" + self getentitynumber() + "<dev string:x1db>" + event.typeorig + "<dev string:x1b6>");

      debug::function_99160db0ba80d27b(self, "<dev string:x20c>");

      return true;
    case #"hash_9e02cd4a0f3ca981":
      thread utility::addeventplaybcs("stealth", "announce2", "combat", 1, event);
      println("<dev string:x16d>" + self getentitynumber() + "<dev string:x21a>" + event.typeorig + "<dev string:x1b6>");

      debug::function_99160db0ba80d27b(self, "<dev string:x246>");

      return true;
  }

  return false;
}

function react_announce_specific(event) {
  self endon(#"death");

  if(isDefined(event.typeorig)) {
    delaytime = randomfloatrange(0.5, 1);
    thread utility::addeventplaybcs("stealth", "announce4", event.typeorig, delaytime, event);
    return true;
  }

  return false;
}

function go_to_node_wait_investigate(goto_func, node, var_ac865e624ff3475d) {
  self endon(#"death");

  if(!isDefined(var_ac865e624ff3475d)) {
    var_ac865e624ff3475d = 1;
  }

  alreadysetgoal = !var_ac865e624ff3475d;

  while(!alreadysetgoal) {
    self[[goto_func]](node);
    alreadysetgoal = 1;
    self waittill(#"goal");
  }
}

function go_to_node_wait(goto_func, node) {
  self endon(#"death");
  self function_49d3154c50a04d58();

  if(isDefined(node.script_scenescriptbundle)) {
    function_9443c209e9f37f63(goto_func, node);
    return;
  }

  self[[goto_func]](node);
  self waittill(#"goal");
}

function function_9443c209e9f37f63(goto_func, node) {
  self endon(#"death");
  self[[goto_func]](node);
  self waittill(#"goal");

  if(isDefined(node.script_scenescriptbundle)) {
    node scene::play(self, 0);
  }
}

function go_to_node_post_wait(goto_func, node) {
  self endon(#"death");
  self notify(#"hash_dff9a4211be3cfe7");

  if(isDefined(self.stealth.idle) && isDefined(node.target)) {}

  id = self getinteractionid();

  if(isDefined(id)) {
    self leaveinteraction();
  }

  if(isDefined(node.target)) {
    self function_49d3154c50a04d58();
  }
}

function go_to_node_arrived(goto_func, node) {
  go_to_node_wait_investigate(goto_func, node, 0);

  if(isDefined(node.script_moveplaybackrate)) {
    self.moveplaybackrate = node.script_moveplaybackrate;
  }

  if((node.script_delay || node.script_delay_min || node.script_wait || isDefined(node.script_idle) || node.patrol_stop || !isDefined(node.target)) && isDefined(node.angles)) {
    packagename = undefined;

    if(isDefined(node.script_idle)) {
      packagename = node.script_idle;
    }

    self function_28cd6f7304ae5fc7(node.origin, node.angles, packagename);
    self._blackboard.idlenode = node;
    self.repeatinteraction = istrue(node.repeat_interaction);

    if(!node.script_delay && !node.script_wait) {
      waitframe();
    }
  }

  if(isDefined(node.script_animation)) {
    anime = node.script_animation;
    utility::animgenericcustomanimmode(self, "gravity", anime);
  } else if(isDefined(node.script_scenescriptbundle)) {
    node scene::play(self, 0);
  } else if(isDefined(node.script_idle)) {
    packagename = undefined;

    if(isDefined(node.script_idle)) {
      packagename = node.script_idle;
    }

    self function_28cd6f7304ae5fc7(node.origin, node.angles, packagename);
    self._blackboard.idlenode = node;
    self.repeatinteraction = istrue(node.repeat_interaction);
  }

  if(isDefined(node.script_animation_exit)) {
    utility::animgenericcustomanimmode(self, "gravity", node.script_animation_exit);
  }
}

function bt_set_stealth_state(statename, event) {
  assert(isDefined(self.fnsetstealthstate), "<dev string:x24f>" + isDefined(self) + "<dev string:x288>" + isalive(self));
  self[[self.fnsetstealthstate]](statename, event);
}

function bt_event_handler_severity_finish(event) {
  if(!utility::bcisincombat()) {
    if(!react_announce_specific(event)) {
      react_announce(event);
    }
  }

  switch (event.type) {
    case #"hash_e21b072df2b47f94":
      thread bt_event_investigate(event);
      break;
    case #"hash_f796130a9b9cec5":
      thread bt_event_cover_blown(event);
      break;
    case #"hash_9e02cd4a0f3ca981":
      thread bt_event_combat(event);
      break;
  }

  level notify(#"stealth_event", event, self);
  func = callbacks::stealth_get_func("finish_" + event.typeorig);

  if(isDefined(func) && func != &bt_event_handler_severity_finish) {
    self thread[[func]](event);
  } else {
    func = callbacks::stealth_get_func("finish_" + event.type);

    if(isDefined(func) && func != &bt_event_handler_severity_finish) {
      self thread[[func]](event);
    }
  }

  return true;
}

function bt_event_investigate(event) {
  if(self[[self.fnisinstealthcombat]]()) {
    return;
  }

  self function_2534a85eba6b0e0b("alert");
  bt_set_stealth_state("investigate", event);
}

function bt_event_cover_blown(event) {
  if(!isDefined(self.fnisinstealthcombat) || self[[self.fnisinstealthcombat]]()) {
    return;
  }

  if(isDefined(event.entity) && event.entity.classname == "script_vehicle_blackhornet") {
    return;
  }

  if(event.typeorig == "light_killed") {
    event.look_pos = event.investigate_pos;
    event.investigate_pos = utility::drop_to_ground(event.investigate_pos, 24, -256);
  }

  if(event.typeorig == "grenade danger") {
    self.grenadereturnthrowchance = 0;

    if(self.stealth_bsmstate == 2) {
      return;
    }
  }

  self function_2534a85eba6b0e0b("alert");

  if(!self[[self.fnisinstealthhunt]]()) {
    bt_set_stealth_state("investigate", event);
  }
}

function bt_event_combat(event) {
  self notify(#"stop_going_to_node");
  bt_set_stealth_state("combat", event);

  if(isDefined(event) && issentient(event.entity)) {
    if(!isDefined(self.enemy)) {
      self resetthreatupdate();
    }
  }
}

function set_provide_cover_fire() {
  self.providecoveringfire = 1;
  self endon(#"death");
  self endon(#"stealth_investigate");
  self endon(#"stealth_hunt");
  self endon(#"stealth_combat");
  wait 5;
  self.providecoveringfire = 0;
}

function onstatechange(fromstate, tostate, bnewpod) {
  self notify(#"stealth_state_change", tostate, fromstate);
  combattype = undefined;

  switch (tostate) {
    case 0:
      thread utility::addeventplaybcs("stealth", "state_change", "idle", undefined, undefined);
      break;
    case 1:
      if(fromstate == 1) {
        thread utility::addeventplaybcs("stealth", "state_change", "update_investigate", undefined, undefined);
      } else {
        self.script_forcegoal = 0;

        if(bnewpod) {}
      }

      break;
    case 2:
      self.last_set_goalnode = undefined;
      self.last_set_goalent = undefined;
      level thread group::pod_hunt_vo();

      if(bnewpod) {
        squadid = function_8398629a6c526ce3(self);
        thread group::pod_hunt_update(squadid);
      }

      thread utility::addeventplaybcs("stealth", "state_change", "hunt", undefined, undefined);
      break;
    case 3:
      event::event_escalation_clear();

      if(isDefined(self.script_stealthgroup)) {
        goalvolume = level.stealth.combat_volumes[self.script_stealthgroup];

        if(isDefined(goalvolume)) {
          self setgoalvolumeauto(goalvolume);
          self forceupdategoalpos();
        } else if(isDefined(level.stealth.combat_goalradius) && isDefined(level.stealth.combat_goalradius[self.script_stealthgroup])) {
          self setgoalpos(self.scriptgoalpos, level.stealth.combat_goalradius[self.script_stealthgroup]);
          self forceupdategoalpos();
        }
      }

      self.disablegrenaderesponse = 0;

      if(bnewpod) {
        combattype = fromstate < 2 ? "first_combat" : "combat";
      } else {
        combattype = "join_combat";
      }

      if(isDefined(level.battlechatter) && combattype == "first_combat") {
        addbattlechatternotify(self, undefined, "initial_combat", undefined, 2);
      }

      if(combattype == "first_combat" && getdvarint(@ "ai_shoulddohesherecallout") == 1) {
        break;
      } else if(isDefined(level.battlechatter)) {
        addbattlechatternotify(self, undefined, combattype, undefined, 2);
      }

      break;
    default:
      assertmsg("<dev string:x29c>" + tostate);
      break;
  }

  callback::callback(#"hash_10831fc4ff641282", {
    #combattype: combattype, #fromstate: fromstate, #tostate: tostate
  });
}

function private function_956e9e759d3ca0ec() {
  assert(isDefined(level));
  var_e5bb9791b7128205 = 1;
}