/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54757690e0a6562e.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_2105f331571342b9;
#using script_33603468db56cdce;
#using script_3d2770dc09c1243;
#using script_49e4a4c208f44b76;
#using script_6276e85e5a96fa38;
#using script_6578cb0a011753f1;
#using script_66a15b717418650a;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_strategy;
#using scripts\mp\bots\bots_util;
#using scripts\mp\playerlogic;

#namespace bots_gametype_ob_gametype_story_mission;

function main() {
  if(mit::function_d154accecda01f06()) {
    mit::initialize();
    return;
  }

  setup_callbacks();
  function_400dcdafb433ef48();
  callback::add(#"on_ping", &function_93f1181233a6f501);
  level.var_cb0ad460a4d0ba7b = 1;
  level.var_d661a9efc2ea9245 = 1;
  autopilot::initialize(undefined, undefined, ["bot_ob_story_mission_think", "clear_script_goal_on"]);

  level thread function_86c1cf40cd57ba97();
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_ob_story_mission_think;
}

function function_400dcdafb433ef48() {}

function bot_ob_story_mission_think() {
  self notify(#"hash_4e7ea9588a0b8cf7");
  self endon(#"hash_4e7ea9588a0b8cf7");
  self endon(#"bot_ob_story_mission_think");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  botinfo = " player(autopilot/bot) " + self getentitynumber() + ":" + (self.name ?? "<unknown>");
  playerlogic::function_d768bf3c1401c6f3(undefined, "LUI_EVENT " + "bink_complete" + botinfo);
  utility::ent_flag_set("bink_complete");
  self setclientomnvar("ui_coop_bink_overlay_state", 0);

  if(getdvarint(@ "hash_5ee0426b6999b5d6", 1)) {
    val::set("bot_ob_story_mission_think", "deathShieldThreshold", 3);
  }

  if(isautopilot(self)) {
    thread function_bf6c35ea6c8d361b();
  }

  thread bots_util::bot_disable_movement_for_time(10);
  wait 10;
  self.var_b99f063c8a554b46 = spawnStruct();
  self.var_b99f063c8a554b46.var_6291758dccfe077a = 0;
  self.var_b99f063c8a554b46.var_b5179217e8be4c43 = 0;
  self.var_b99f063c8a554b46.var_54e3c25d57de9c0b = [];
  self botsetdifficultysetting("seeHardwareChance", 1);
  self botsetdifficultysetting("targetHardwareChance", 1);
  self botsetdifficultysetting("visionBlinded", 0.35);

  while(true) {
    if(self function_bece775663e54d92() || self.sessionstate == "spectator") {
      wait 1;
      continue;
    }

    squadleader = squad_utility::getsquadleader(self.team, self.sessionsquadid);
    updatecurrentweapon();

    if(!squads::isvalidplayer(squadleader)) {
      squads::choosesquadleader(self.team, self.sessionsquadid);
    }

    if(!isnavmeshloaded() || namespace_e66958b802aa4fc3::function_e2d58af2fcf2c5c8() || bots_util::bot_is_remote_or_linked() || self.var_1dfed8204e3c58c9) {
      if(self isusingremoteturret() && self == squadleader) {
        function_f15b2cac54f7aa58();
      }

      waitframe();
      continue;
    }

    if(self == squadleader) {
      function_3eea446852589a68();
      waitframe();
      continue;
    }

    players = function_1fb9eb93cee48f70(1);

    if(players.size > 0) {
      if(level.var_cb0ad460a4d0ba7b && !squadleader isufo() && !squadleader isnoclip()) {
        navpoint = self getclosestreachablepointonnavmesh(squadleader.origin);
        var_79909f7d35905c5 = 2000;

        var_79909f7d35905c5 = getdvarint(@ "hash_4c7517e5dff9c89c");

        if(distance(navpoint, squadleader.origin) > 500 || distance(self.origin, squadleader.origin) > var_79909f7d35905c5) {
          teleportpos = getclosestpointonnavmesh(squadleader.origin);

          if(distance(teleportpos, squadleader.origin) < 100) {
            teleportheight = 200;

            teleportheight = getdvarint(@ "hash_a89d541d904e123f");

            teleportpos = utility::drop_to_ground(teleportpos, teleportheight, 0);
            insolid = trace::player_trace(teleportpos + (0, 0, 70), teleportpos + (0, 0, 5), undefined, squadleader);

            if(insolid["fraction"] > 0.9) {
              self setOrigin(teleportpos, 1);
            }
          }
        }
      }

      if(!namespace_14346d439f44a158::function_737443eaedb33690() && ispointonnavmesh(squadleader.origin)) {
        namespace_14346d439f44a158::guard_player(squadleader, 256);
      }
    }

    waitframe();
  }
}

function function_93f1181233a6f501(params) {
  pingowner = params.player;
  pingindex = params.pingindex;

  if(!isPlayer(pingowner)) {
    return;
  }

  if(isDefined(pingowner) && isDefined(pingindex)) {
    var_6675b0888e2dbc2 = pingowner function_689a4266a29aac13(pingindex);
    var_7fadae37a08b62d9 = function_5e10f6331e151be3(var_6675b0888e2dbc2);

    if(var_7fadae37a08b62d9 == getxhashasset("ob_wheel_defend")) {
      pingowner function_885ad2eb93fdf192(pingindex);
      return;
    }

    if(var_7fadae37a08b62d9 == getxhashasset("ob_wheel_regroup")) {
      pingowner function_278fa0d8aa31afd2(pingindex);
      return;
    }

    if(var_7fadae37a08b62d9 == getxhashasset("ob_wheel_loot")) {
      pingowner thread function_789a070373f53368(pingindex);
    }
  }
}

function private updatecurrentweapon() {
  currentweapon = self getcurrentweapon();

  if(!currentweapon || currentweapon.basename == "none") {
    if(isarray(self.primaryweapons) && self.primaryweapons.size > 0) {
      self switchtoweaponimmediate(self.primaryweapons[0]);
    } else if(isarray(self.meleeweapons) && self.meleeweapons.size > 0) {
      self switchtoweaponimmediate(self.meleeweapons[0]);
    }

    return;
  }

  if(!currentweapon.ismelee && !self getammocount(currentweapon)) {
    self givemaxammo(currentweapon);
  }
}

function private function_bf6c35ea6c8d361b() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self waittill(#"exit_autopilot");
  val::reset_all("bot_ob_story_mission_think");
}

function private function_1fb9eb93cee48f70(var_c4fbedd8264dd4fb) {
  teammates = level.teamdata[self.team]["players"];

  if(!isDefined(var_c4fbedd8264dd4fb)) {
    return teammates;
  }

  bots = [];
  players = [];

  foreach(teammate in teammates) {
    if(isbot(teammate)) {
      bots[bots.size] = teammate;
      continue;
    }

    if(isPlayer(teammate)) {
      players[players.size] = teammate;
    }
  }

  return var_c4fbedd8264dd4fb ? players : bots;
}

function private function_343ffb4adc137c7b() {
  bots = function_1fb9eb93cee48f70(0);

  if(isarray(level.var_28934618b9bf2324)) {
    var_a0594b95be060ccb = [];

    foreach(index in level.var_28934618b9bf2324) {
      var_a0594b95be060ccb[var_a0594b95be060ccb.size] = bots[index];
    }

    return var_a0594b95be060ccb;
  }

  return bots;
}

function private function_885ad2eb93fdf192(pingindex) {
  self notify(#"hash_ba0dc2d5de745171");
  bots = function_343ffb4adc137c7b();

  foreach(bot in bots) {
    bot.var_1dfed8204e3c58c9 = 1;
    bot namespace_14346d439f44a158::function_87e8deae08ce1a0();
    bot botclearscriptgoal();
    goalposition = getclosestpointonnavmesh(self calloutmarkerping_getorigin(pingindex));
    bot namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(goalposition, 200);
  }
}

function private function_278fa0d8aa31afd2(pingindex) {
  self notify(#"hash_7f71b5f76ee5366c");
  bots = function_343ffb4adc137c7b();

  foreach(bot in bots) {
    bot botclearscriptgoal();
    bot.var_1dfed8204e3c58c9 = 0;
  }
}

function private function_789a070373f53368(pingindex) {
  self notify(#"hash_a0a332e5f74da691");
  self endon(#"hash_a0a332e5f74da691");
  self endon(#"hash_7f71b5f76ee5366c");
  self endon(#"hash_ba0dc2d5de745171");
  position = self calloutmarkerping_getorigin(pingindex);
  bots = function_343ffb4adc137c7b();

  foreach(bot in bots) {
    bot.var_1dfed8204e3c58c9 = isDefined(bot childthread bots_strategy::function_4b94dfba45ebf54c(position, undefined, undefined, getdvarvector(@ "hash_5d05f96cd297e198"), undefined, undefined, 1));
  }
}

function function_86c1cf40cd57ba97() {
  setDvar(@ "hash_4c7517e5dff9c89c", 2000);
  setDvar(@ "hash_a89d541d904e123f", 200);
  setDvar(@ "hash_5d05f96cd297e198", (0, 0, 0));
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x3e>", "<dev string:x4c>", &function_c920f2e35bdb9989);
  devgui::function_cd4e263c1f3018ae("<dev string:x5a>", "<dev string:x68>", &function_c920f2e35bdb9989);
  devgui::function_cd4e263c1f3018ae("<dev string:x76>", "<dev string:x84>", &function_c920f2e35bdb9989);
  devgui::function_cd4e263c1f3018ae("<dev string:x92>", "<dev string:xa3>", &function_c920f2e35bdb9989);
  devgui::function_cd4e263c1f3018ae("<dev string:xb1>", "<dev string:xca>", &function_87ae1809a06f5ee8);
  devgui::function_581b7f2e243b8ae4("<dev string:xda>", "<dev string:xf5>");
  devgui::function_581b7f2e243b8ae4("<dev string:x107>", "<dev string:x124>");
  devgui::function_581b7f2e243b8ae4("<dev string:x138>", "<dev string:x155>");
  devgui::function_77df7fe7dd273e10();
}

function function_c920f2e35bdb9989(params) {
  index = params[0];

  switch (index) {
    case #"hash_31100fbc01bd387c":
      level.var_28934618b9bf2324 = [0];
      break;
    case #"hash_311012bc01bd3d35":
      level.var_28934618b9bf2324 = [1];
      break;
    case #"hash_311011bc01bd3ba2":
      level.var_28934618b9bf2324 = [2];
      break;
    default:
      level.var_28934618b9bf2324 = [0, 1, 2];
      break;
  }
}

function function_87ae1809a06f5ee8(params) {
  level.var_cb0ad460a4d0ba7b = !level.var_cb0ad460a4d0ba7b;
  iprintlnbold("<dev string:x16f>" + level.var_cb0ad460a4d0ba7b);
}

function private function_3eea446852589a68() {
  function_eca1a2e595b17992();

  if(function_473d34f85d2b7769()) {
    return;
  }

  if(bots_util::bot_in_combat() && !function_c11a34de2d9ac526()) {
    return;
  }

  if(!ispointonnavmesh(self.origin)) {
    self setOrigin(getclosestpointonnavmesh(self.origin), 1);
    return;
  }

  goal = function_2f786551f6fe8039();

  if(function_83e94545afc78a05(goal)) {
    self.var_b99f063c8a554b46.var_6291758dccfe077a++;
  } else {
    self.var_b99f063c8a554b46.var_6291758dccfe077a = 0;
  }

  self.var_b99f063c8a554b46.var_c777e48424dd9d4d = goal;

  if(self.var_b99f063c8a554b46.var_6291758dccfe077a > 3 && self.var_b99f063c8a554b46.var_54e3c25d57de9c0b.size > 0) {
    targetent = self.var_b99f063c8a554b46.var_54e3c25d57de9c0b[0];

    if(targetent) {
      curpos = self.origin;
      interactpos = namespace_c54aa8935cdfac9f::function_a55bf32f8c8ac4bb(targetent, function_a882f137c66a16d5(targetent), (0, 0, 0));

      iprintlnbold("<dev string:x185>" + targetent.origin + "<dev string:x191>");

      childthread function_57a50033a34c354e();
      self setOrigin(interactpos, 1);
      bots_strategy::function_a8b5d148db092e3a(targetent, function_fdd673581c06db1d(targetent), 1);

      if(targetent) {
        targetent.var_8a379f4c7a926971 = 1;
      }

      self setOrigin(curpos, 1);
    }

    targetent.var_1dd541446acf4d4e = undefined;
    self.var_b99f063c8a554b46.var_54e3c25d57de9c0b[0] = undefined;
    function_cdc669dbc8ea2101(self.var_b99f063c8a554b46.var_54e3c25d57de9c0b);
    wait 1;
    return;
  } else if(self.var_b99f063c8a554b46.var_6291758dccfe077a > 6) {
    foreach(obj in namespace_c54aa8935cdfac9f::function_b835a2f4a5581b50(self.origin, 2000, 0, ["scriptable_jup_electronics_card_reader_01", "scriptable_military_ascendertop_heavy"], ["zmloot", "obloot", "brloot"], ["streak_sat_vm_care_package_physics_ob_story_mission", "sat_storage_lift_bot_01_crate_scriptable_anim", "sat_storage_lift_bot_crate_loot_silver_anim", "sat_ava_storage_lootbox_ability_case_01_anim"])) {
      obj.var_8a379f4c7a926971 = undefined;
      obj.var_1dd541446acf4d4e = undefined;
    }
  }

  if(self.var_b99f063c8a554b46.var_6291758dccfe077a > 5 && isvector(self.var_b99f063c8a554b46.var_bca7afa669c093f0)) {
    if(arraycontains(["objective", "waypoint", "none"], self.var_b99f063c8a554b46.goaltype)) {
      iprintlnbold("<dev string:x1d0>" + self.var_b99f063c8a554b46.var_bca7afa669c093f0 + "<dev string:x1f0>");

      childthread function_57a50033a34c354e();
      self setOrigin(self.var_b99f063c8a554b46.var_bca7afa669c093f0, 1);
      self.var_b99f063c8a554b46.var_bca7afa669c093f0 = undefined;
      wait 1;
      return;
    }
  }

  if(!goal) {
    function_62a286a59c15a151();
    return;
  }

  function_120c92a730197189(goal);
  result = bots_util::bot_waittill_goal_or_fail(30);

  switch (self.var_b99f063c8a554b46.goaltype) {
    case #"hash_2d1406e602f0875d":
      if(goal && isalive(goal)) {
        namespace_14346d439f44a158::function_87e8deae08ce1a0();
        goal utility::waittill_any_timeout(20, "death");
      }

      break;
    case #"hash_877191a74ee8012f":
      if(result == "goal" || arraycontains(["bad_path", "timeout"], result) && goal && distance(self.origin, function_36308d6303a2bd47(goal)) < 100) {
        bots_strategy::function_a8b5d148db092e3a(goal, function_fdd673581c06db1d(goal), 1);

        if(goal) {
          goal.var_8a379f4c7a926971 = 1;
          goal.var_1dd541446acf4d4e = undefined;
        }

        wait 1;
      } else if(goal && (result == "bad_path" || result == "timeout" && self.var_b99f063c8a554b46.var_6291758dccfe077a > 3)) {
        if(!isDefined(goal.var_1dd541446acf4d4e)) {
          goal.var_1dd541446acf4d4e = 0;
        }

        goal.var_1dd541446acf4d4e++;
        self.var_b99f063c8a554b46.var_54e3c25d57de9c0b = arraycombineunique(self.var_b99f063c8a554b46.var_54e3c25d57de9c0b, [goal]);
      }

      namespace_14346d439f44a158::function_87e8deae08ce1a0();
      break;
    case #"hash_a8c3703786dfb3da":
      if(result == "goal") {
        self.var_b99f063c8a554b46.var_7fbddd9fd4dc1c07++;
        wait 1;
      }

      break;
    case #"hash_15b9dadf23855b18":
    case #"hash_ab9808870a4ba1a8":
      wait 2;
      break;
  }
}

function private function_120c92a730197189(goal) {
  goalpos = goal;
  goalradius = 100;
  var_b0f5b4819032462e = "guard";

  switch (self.var_b99f063c8a554b46.goaltype) {
    case #"hash_2d1406e602f0875d":
      goalpos = goal.origin;
      break;
    case #"hash_877191a74ee8012f":
      goalpos = function_36308d6303a2bd47(goal);
      goalradius = function_a882f137c66a16d5(goal);
      var_b0f5b4819032462e = "tactical";
      break;
    case #"hash_ab9808870a4ba1a8":
      var_b0f5b4819032462e = "tactical";
      break;
  }

  navpoint = self getclosestreachablepointonnavmesh(goalpos);
  namespace_14346d439f44a158::function_87e8deae08ce1a0();
  self botsetscriptgoal(navpoint, goalradius, var_b0f5b4819032462e);
}

function private function_2f786551f6fe8039() {
  self.var_b99f063c8a554b46.var_461a0c5af388cbc5 = self.var_b99f063c8a554b46.goaltype;
  self.var_b99f063c8a554b46.goaltype = undefined;

  foreach(obj in namespace_c54aa8935cdfac9f::function_fe389706fe156403(self.origin, 1000, 1)) {
    if(obj physics_getnumbodies() && !obj.var_e2505b728a186c0b && (isalive(obj) || function_c3e9f0f0c4273ce0(obj)) && !function_2df9a0ac94507862(obj)) {
      obj.health = maxint(obj.health, 100);
      obj makeentitysentient("team_hundred_ninety", 1);
      self function_529c3c83df97116d(obj.origin, 100);
      obj thread damagewatcher(self, 1);
    }
  }

  foreach(obj in namespace_c54aa8935cdfac9f::function_fe389706fe156403(self.origin, 5000, 1, 1)) {
    var_ff19f38d28680274 = function_2480849734eac3f7(obj);

    if(var_ff19f38d28680274) {
      thread function_875dfe42e3f0b150(obj, var_ff19f38d28680274);
    }
  }

  foreach(obj in self.var_b99f063c8a554b46.var_54e3c25d57de9c0b) {
    if(bots_util::function_647587f8e2d828a7(obj.origin) && !function_ece778217ee516b2(obj)) {
      self.var_b99f063c8a554b46.var_54e3c25d57de9c0b = arrayremove(self.var_b99f063c8a554b46.var_54e3c25d57de9c0b, obj);
    }
  }

  if(self.var_b99f063c8a554b46.var_37674ce881b8b923) {
    goal = self.var_b99f063c8a554b46.var_37674ce881b8b923;
    self.var_b99f063c8a554b46.goaltype = "objective_force_tactical";
    self.var_b99f063c8a554b46.var_37674ce881b8b923 = undefined;
    return goal;
  }

  var_5f5b6c8a3877f039 = function_5905ff4d368c9627(self.origin);

  if(var_5f5b6c8a3877f039) {
    return var_5f5b6c8a3877f039;
  }

  if(self.enemy) {
    self.var_b99f063c8a554b46.goaltype = "attack";
    self.enemy thread damagewatcher(self);
    return self.enemy;
  }

  var_ffa7e4ce3b90d3ca = undefined;
  var_ccc91d79bfa22c3a = activity_participation::function_e8eabd79cc49540e(self);

  foreach(var_109d60f71f42acad in var_ccc91d79bfa22c3a) {
    activityinstanceid = var_109d60f71f42acad.instanceid;
    activityinstance = activity_common::getactivityinstance(activityinstanceid);
    objectivemarkers = activityinstance.objectivemarkers ?? [];

    foreach(markers in getarraykeys(objectivemarkers)) {
      goalpos = function_fe0373ac02a0fc59(objective_getlocation(markers, 0));

      if(isvector(goalpos)) {
        if(bots_util::function_647587f8e2d828a7(goalpos)) {
          self.var_b99f063c8a554b46.var_a281e7e33033e976 = goalpos;
          var_ffa7e4ce3b90d3ca = goalpos;
          continue;
        }

        var_5f5b6c8a3877f039 = function_5905ff4d368c9627(goalpos);

        if(var_5f5b6c8a3877f039) {
          return var_5f5b6c8a3877f039;
        }

        if(ispointonnavmesh(goalpos)) {
          self.var_b99f063c8a554b46.var_bca7afa669c093f0 = goalpos;
        }
      }
    }
  }

  if(var_ffa7e4ce3b90d3ca) {
    self.var_b99f063c8a554b46.goaltype = "objective";
    return var_ffa7e4ce3b90d3ca;
  }

  var_e0f9287d64003350 = namespace_5e1dd1f448586556::function_22c79c4675aa5cd9();

  if(var_e0f9287d64003350 && var_e0f9287d64003350.size > 0) {
    foreach(var_1f0635b01042295d in getarraykeys(var_e0f9287d64003350)) {
      waypoints = var_e0f9287d64003350[var_1f0635b01042295d];

      if(!self.var_b99f063c8a554b46.var_bcd63819b673932d || !arraycompare(self.var_b99f063c8a554b46.var_bcd63819b673932d, waypoints)) {
        self.var_b99f063c8a554b46.var_7fbddd9fd4dc1c07 = 0;
      }

      self.var_b99f063c8a554b46.var_bcd63819b673932d = waypoints;
      var_7fbddd9fd4dc1c07 = minint(self.var_b99f063c8a554b46.var_7fbddd9fd4dc1c07, waypoints.size - 1);
      goalpos = waypoints[var_7fbddd9fd4dc1c07].origin;

      if(bots_util::function_647587f8e2d828a7(goalpos)) {
        self.var_b99f063c8a554b46.goaltype = "waypoint";
        self.var_b99f063c8a554b46.var_a281e7e33033e976 = goalpos;
        return goalpos;
      }

      var_5f5b6c8a3877f039 = function_5905ff4d368c9627(goalpos);

      if(var_5f5b6c8a3877f039) {
        return var_5f5b6c8a3877f039;
      }

      if(ispointonnavmesh(goalpos)) {
        self.var_b99f063c8a554b46.var_bca7afa669c093f0 = goalpos;
      }
    }
  }

  self.var_b99f063c8a554b46.goaltype = "none";
}

function private function_62a286a59c15a151() {
  namespace_14346d439f44a158::function_87e8deae08ce1a0();
  position = self.var_b99f063c8a554b46.var_a281e7e33033e976 && bots_util::function_647587f8e2d828a7(self.var_b99f063c8a554b46.var_a281e7e33033e976) ? self.var_b99f063c8a554b46.var_a281e7e33033e976 : self.origin;
  namespace_14346d439f44a158::function_e344d6483dcddd0(position, 1500);
  wait 20;
}

function private function_5905ff4d368c9627(position) {
  foreach(obj in namespace_c54aa8935cdfac9f::function_b835a2f4a5581b50(position, 2000, 0, ["scriptable_jup_electronics_card_reader_01", "scriptable_military_ascendertop_heavy"], ["zmloot", "obloot", "brloot"], ["streak_sat_vm_care_package_physics_ob_story_mission", "sat_storage_lift_bot_01_crate_scriptable_anim", "sat_storage_lift_bot_crate_loot_silver_anim", "sat_ava_storage_lootbox_ability_case_01_anim"])) {
    if(!obj.var_8a379f4c7a926971 && !arraycontains(self.var_b99f063c8a554b46.var_54e3c25d57de9c0b, obj)) {
      if(bots_util::function_647587f8e2d828a7(obj.origin)) {
        self.var_b99f063c8a554b46.goaltype = "interact";
        return obj;
      }

      self.var_b99f063c8a554b46.var_54e3c25d57de9c0b = arraycombineunique(self.var_b99f063c8a554b46.var_54e3c25d57de9c0b, [obj]);
    }
  }
}

function private function_83e94545afc78a05(newgoal) {
  if(!newgoal && !self.var_b99f063c8a554b46.var_c777e48424dd9d4d) {
    return true;
  }

  if(self.var_b99f063c8a554b46.var_461a0c5af388cbc5 != self.var_b99f063c8a554b46.goaltype) {
    return false;
  }

  if(isvector(newgoal) && isvector(self.var_b99f063c8a554b46.var_c777e48424dd9d4d) && distance(newgoal, self.var_b99f063c8a554b46.var_c777e48424dd9d4d) <= 5) {
    return true;
  }

  return newgoal == self.var_b99f063c8a554b46.var_c777e48424dd9d4d;
}

function private function_36308d6303a2bd47(goal) {
  var_b2c0aec6fa6ee90f = function_1f39484e7d49c502(function_aff48acd07f171be());
  return goal.origin + (var_b2c0aec6fa6ee90f[goal.targetname] ?? (0, 0, 0));
}

function private function_a882f137c66a16d5(obj) {
  if(obj.classname == "scriptable_mcz_interact_obj") {
    return 10;
  }

  return 30;
}

function private function_fdd673581c06db1d(obj) {
  var_ccc91d79bfa22c3a = activity_participation::function_e8eabd79cc49540e(self);

  foreach(var_109d60f71f42acad in var_ccc91d79bfa22c3a) {
    activityinstanceid = var_109d60f71f42acad.instanceid;
    activityinstance = activity_common::getactivityinstance(activityinstanceid);

    if(function_4f8ff3488043056f()[activityinstance.type] && function_4f8ff3488043056f()[activityinstance.type][obj.targetname]) {
      return function_4f8ff3488043056f()[activityinstance.type][obj.targetname];
    }
  }

  return 1.5;
}

function private damagewatcher(squadleader, var_69ff5177e4f241b4) {
  self notify(#"hash_a6bc44f40d31aad1");
  self endon(#"hash_a6bc44f40d31aad1");

  if(!isDefined(self.var_65d66eb6084cc20d)) {
    self.var_65d66eb6084cc20d = 0;
  }

  while(self && isalive(self) && self.var_65d66eb6084cc20d < 20000) {
    if(!isalive(self)) {
      break;
    }

    if(squadleader.enemy == self || var_69ff5177e4f241b4 && function_c3e9f0f0c4273ce0(self)) {
      self.var_65d66eb6084cc20d += getframeduration();
    }

    waitframe();
  }

  if(!squadleader) {
    return;
  }

  if(self) {
    self dodamage(max(self.health, 9000), squadleader.origin, squadleader, undefined);
    waitframe();
  }

  if(self) {
    self.var_e2505b728a186c0b = 1;
  }
}

function private function_c3e9f0f0c4273ce0(obj) {
  if(obj.classname == "scriptable_force_field_power_supply") {
    foreach(var_9745fc3e306f5dbe in obj.var_9745fc3e306f5dbe) {
      return true;
    }
  }

  return false;
}

function private function_2df9a0ac94507862(obj) {
  if(obj.targetname == "veh_libra_mech_turret") {
    return true;
  }

  return false;
}

function private function_57a50033a34c354e() {
  self notify(#"hash_caa287786726af5f");
  self endon(#"hash_caa287786726af5f");
  self.var_26bcb229e9c1fb8c = 1;
  wait 1;
  self.var_26bcb229e9c1fb8c = 0;
}

function private function_2480849734eac3f7(obj) {
  if(isagent(obj) && obj.agent_type == "actor_sat_libra_mech" && obj.aicategory == "boss") {
    return [9000, "MOD_EXPLOSIVE"];
  }

  if(obj.model == "c_sat_nic_npc_menendez_2035_body_combat") {
    return [100, "MOD_EXPLOSIVE"];
  }

  if(obj.model == "c_sat_aries_mars_stalk_rig") {
    level.var_1ca811e79d967712.var_1e0c729a105495d0 += 100;
    return [100, "MOD_EXPLOSIVE"];
  }

  if(obj.model == "c_sat_aries_mars_flower_rig" && obj.var_cce7c67ea2da8902) {
    obj.var_cce7c67ea2da8902 -= 1;
    return [1, "MOD_EXPLOSIVE"];
  }

  if(obj.targetname == "scene_prop_forge_turret_intro") {
    if(!obj.var_8f73db17ee23f3e2) {
      obj.var_8f73db17ee23f3e2 = 1;
      self launchgrenade("sat_emp_grenade_ob", obj.origin, (0, 0, 0));
    }

    return [0, "MOD_EXPLOSIVE"];
  }

  if(isDefined(obj.targetname) && arraycontains(["harper_clip_head", "harper_clip_chest", "harper_clip_hand_l", "harper_clip_hand_r", "sat_ob_gemini_vtol", "veh_sat_mil_vtol_ob_transport_guild"], obj.targetname)) {
    return [50000, "MOD_EXPLOSIVE"];
  }

  if(isDefined(obj.classname) && arraycontains(["scriptable_sat_machinery_cradle_loader_01_libra_server", "scriptable_sat_machinery_cradle_loader_01_libra_server_02"], obj.classname) && obj getscriptablepartstate("main") != "loader_dead") {
    return [1000, undefined];
  }
}

function private function_875dfe42e3f0b150(obj, var_ff19f38d28680274) {
  self notify(#"hash_8f4ebab244aeb7fe");
  self endon(#"hash_8f4ebab244aeb7fe");

  while(obj && function_2480849734eac3f7(obj) && isvector(self.origin)) {
    obj dodamage(max(obj.health, var_ff19f38d28680274[0]), self.origin, self, undefined, var_ff19f38d28680274[1]);
    wait 1;
  }
}

function private function_aff48acd07f171be() {
  return ["mp_sat_ob_gemini": ["mcz_cliffs_interact": (-20, -30, 0), "mcz_basement_interact": (-10, -30, 0), "mcz_woods_interact": (0, 30, 0), "mcz_initial_interact": (-10, 45, 0)]];
}

function private function_4f8ff3488043056f() {
  return ["OB_GEMINI_CABIN_MEMORYCAPTURE": ["mcz_basement_interact": 100, "mcz_woods_interact": 100, "mcz_cliffs_interact": 100], "OB_GEMINI_CABIN_INITIALMEMORY": ["mcz_initial_interact": 50]];
}

function private function_9c17fa7a2ae0712a() {
  return ["OB_GEMINI_TUNNELS_ELEVATOR"];
}

function private function_91d3c54e8102e03a() {
  return ["mp_sat_ob_aries": [[(-203.861, -1328.31, 2627.42), (-1291.35, -2019.79, 2331.19)]]];
}

function private function_d664866ab3189739() {
  return ["mp_sat_ob_libra": [[(6954.51, -4071.95, 1208.9), (7304.65, -4185.13, 1309.46)], [(7019.54, -4071.96, 1208.9), (7092.05, -4000.83, 1272.46)]]];
}

function private function_8d26e3f9393025cf() {
  return ["mp_sat_ob_libra": [[(-2139.46, 7058.2, 7666.88), level, "flag_escape_done", 300]], "mp_sat_ob_gemini": [[(-48764.9, 5283.07, -138.07), level, "flag_minecarts_armory_entrance", 1000], [(3815, -1983.01, -96.0003), level, "flag_elevator_player_catchup_complete", 500]], "mp_sat_ob_capricorn": [[(3658.87, -6034.4, 833), level, "flag_vo_hijacked_below_deck_callout", 500], [(3658.87, -6034.4, 833), level, "flag_computer_throttle_begin", 1000], [(3260.54, -5992.89, 969), level, "flag_computer_throttle_complete", 500]], "mp_sat_ob_aries": [[(-12268.2, -9792.47, 1274.5), level, "flag_grapple_hook_vo", 1000], [(-12268.2, -9792.47, 1274.5), level, "flag_look_for_woods_jungle_01", 1000], [(-995.811, -1806.69, 2388.73), level, "flag_cargo_inspect_intro", 1000], [(-34120.1, 13326.4, 637.878), level, "flag_aries_nightmare_tower_catchup_complete", 500], [(-34120.1, 13326.4, 637.878), level, "flag_nm_tower_weakpoints_set_a_complete", 500], [(-35204.6, 12986.7, 4609.85), level, "flag_aries_nightmare_crashsite_catchup_complete", 500]]];
}

function private function_15553dfe4c0539ac() {
  return ["mp_sat_ob_libra": [[(5154.74, -4605.34, 996), (5577.37, -4730.61, 800), 300, 5], [(-2125.03, 20880.3, 1536.25), (-1970.29, 14458.1, 3392.64), 300, 1], [(-1970.29, 14458.1, 3392.64), (-1979.96, 13990.2, 3426.12), 300, 1], [(-1997.1, 13813.6, 3402.67), (-1988.72, 12734, 3536.63), 200, 1], [(-1944.51, 9658.48, 2341.22), (-1352.4, 8947.47, 2874.74), 200, 3], [(-1352.4, 8947.47, 2874.74), (-1136.56, 8045.53, 3410.4), 200, 3], [(-1136.56, 8045.53, 3410.4), (-2311.96, 7330.15, 7224.95), 300, 15], [(-2311.96, 7330.15, 7424.95), (-2139.46, 7058.2, 7666.88), 300, 30]], "mp_sat_ob_gemini": [[(4972.74, -2386.98, -88.3715), (5088.27, -2338.26, 64), 150, 5]], "mp_sat_ob_virgo": [[(-16968.8, -13340.4, 454.342), (-18080, -12850.6, 558.013), 300, 5], [(-18080, -12850.6, 558.013), (-18003.6, -12606.7, 562.288), 100, 5], [(-18003.6, -12606.7, 562.288), (-19573.8, -12501.1, 599.441), 100, 5], [(-19573.8, -12501.1, 599.441), (-21969.3, -13997.4, 512.784), 200, 5], [(-21969.3, -13997.4, 512.784), (-22624, -13832, 485.414), 200, 5], [(-22624, -13832, 485.414), (-23292.7, -13807.4, 1136.88), 200, 5], [(-23292.7, -13807.4, 1136.88), (-22617.9, -14349.3, 1233.44), 200, 5], [(-22617.9, -14349.3, 1233.44), (-22299.2, -15280.5, 1877.31), 200, 5], [(-22299.2, -15280.5, 1877.31), (-25210.2, -16680.1, 3083.44), 200, 5]], "mp_sat_ob_capricorn": [[(-5933.06, -22919, 696), (-8393.84, -23421, 920.188), 500, 5, undefined, "OB_CAPRICORN_FORGE"], [(-7290.42, -25165.9, 1107), (-7096.67, -25542.6, 632), 500, 5, undefined, "OB_CAPRICORN_FORGE"], [(-12032.7, -61445.4, -438.25), (-9879.47, -59436.5, -139.393), 500, 5, undefined, "OB_CAPRICORN_FORGE_RESTRICTED_AREA_GARAGE_COMPLETED"], [(-9879.47, -59436.5, -139.393), (-11296.1, -59170.8, -92.9915), 300, 5], [(-11296.1, -59170.8, -92.9915), (-12964.1, -59119.2, 129.015), 300, 5], [(-11436.7, -51915.8, 828), (-11722.8, -50759.7, 1332.68), 600, 5], [(-11722.8, -50759.7, 1332.68), (-12458.6, -51440.1, 1144.5), 300, 5], [(-12458.6, -51440.1, 1144.5), (-14529.6, -51691.3, 1558.18), 300, 5], [(-14529.6, -51691.3, 1558.18), (-14014.4, -48396.3, 2924.14), 300, 5], [(-14014.4, -48396.3, 2924.14), (-12640.7, -48474.5, 2815.82), 300, 5]], "mp_sat_ob_aries": [[(-7486.82, -4518.02, 1367.78), (-5737.68, -3456.5, 1959.24), 500, 5], [(-5737.68, -3456.5, 1959.24), (-4933.95, -1723.78, 2191.42), 500, 5], [(-1291.35, -2019.79, 2331.19), (-992.597, -1805.89, 2409.57), 200, 5], [(-995.811, -1806.69, 2388.73), (1797.17, -4282.11, 2269.25), 500, 20, (1825.45, -4215.72, 2324.19)], [(1797.17, -4282.11, 2269.25), (5081.73, -3791.16, 2910.78), 500, 20, (5069.3, -3726.99, 2953.61)], [(5081.73, -3791.16, 2910.78), (4240.37, 901.986, 3123.02), 500, 20, (4156.84, 974.312, 3218.42)], [(4240.37, 901.986, 3123.02), (936.7, -949.677, 2303.65), 500, 5], [(-26443, 14896.4, 10), (-26412.7, 13612.1, 47.321), 500, 5], [(-27359.1, 12377.1, 151.948), (-30313.8, 11953.9, -124.098), 500, 5], [(-30313.8, 11953.9, -124.098), (-31574.3, 12725.9, 1.07045), 500, 5], [(-31574.3, 12725.9, 1.07045), (-32493.4, 12684.2, 512.771), 500, 5], [(-32493.4, 12684.2, 512.771), (-33050.8, 12720.1, 428.503), 300, 5], [(-33050.8, 12720.1, 428.503), (-34120.1, 13326.4, 637.878), 300, 5], [(-35204.6, 12986.7, 4609.85), (-36524.1, 14118.3, 4451.51), 300, 10], [(-36524.1, 14118.3, 4451.51), (-38284.7, 15481.7, 4770.07), 300, 10], [(-34238.6, 13015.4, 2097.16), (-35204.6, 12986.7, 4609.85), 1000, 120]], "mp_sat_ob_leo": [[(-7053.14, 7953.95, -2336.69), (-4088.77, 5165.44, -554.927), 500, 5]]];
}

function private function_c11a34de2d9ac526() {
  var_ccc91d79bfa22c3a = activity_participation::function_e8eabd79cc49540e(self);

  foreach(var_109d60f71f42acad in var_ccc91d79bfa22c3a) {
    activityinstanceid = var_109d60f71f42acad.instanceid;
    activityinstance = activity_common::getactivityinstance(activityinstanceid);

    if(arraycontains(function_9c17fa7a2ae0712a(), activityinstance.type)) {
      objectivemarkers = activityinstance.objectivemarkers ?? [];

      foreach(markers in getarraykeys(objectivemarkers)) {
        goalpos = objective_getlocation(markers, 0);

        if(isvector(goalpos)) {
          if(bots_util::function_647587f8e2d828a7(goalpos)) {
            self.var_b99f063c8a554b46.var_a281e7e33033e976 = goalpos;
            self.var_b99f063c8a554b46.var_37674ce881b8b923 = goalpos;
            return true;
          }

          if(ispointonnavmesh(goalpos)) {
            childthread bots_util::bot_disable_movement_for_time(1);
            self setOrigin(goalpos, 1);
            wait 1;
            return true;
          }
        }
      }
    }
  }

  return false;
}

function private function_ece778217ee516b2(obj) {
  var_ccc91d79bfa22c3a = activity_participation::function_e8eabd79cc49540e(self);

  foreach(var_109d60f71f42acad in var_ccc91d79bfa22c3a) {
    activityinstanceid = var_109d60f71f42acad.instanceid;
    activityinstance = activity_common::getactivityinstance(activityinstanceid);

    if(function_4f8ff3488043056f()[activityinstance.type] && function_4f8ff3488043056f()[activityinstance.type][obj.targetname]) {
      return true;
    }
  }

  if(obj.var_1dd541446acf4d4e >= 6) {
    return true;
  }

  return false;
}

function private function_fe0373ac02a0fc59(goalpos) {
  var_b2c0aec6fa6ee90f = function_1f39484e7d49c502(function_91d3c54e8102e03a());

  foreach(var_b42c86b159ff93d1 in var_b2c0aec6fa6ee90f) {
    if(distance(goalpos, var_b42c86b159ff93d1[0]) < 100) {
      return var_b42c86b159ff93d1[1];
    }
  }

  return goalpos;
}

function private function_f15b2cac54f7aa58() {
  var_b2c0aec6fa6ee90f = function_1f39484e7d49c502(function_d664866ab3189739());

  foreach(var_d63f4c97c4ac50c1 in var_b2c0aec6fa6ee90f) {
    if(distance(self.origin, var_d63f4c97c4ac50c1[0]) < function_a882f137c66a16d5()) {
      starttime = gettime();
      self botlookatpoint(var_d63f4c97c4ac50c1[1], 10, "script_forced");

      while(gettime() - starttime < 10000) {
        self botpressbutton("attack");
        wait 0.1;
      }

      wait 1;
      self notify(#"exit");
      return;
    }
  }
}

function private function_eca1a2e595b17992() {
  var_b2c0aec6fa6ee90f = function_1f39484e7d49c502(function_8d26e3f9393025cf());

  foreach(var_bf77d01021466aff in var_b2c0aec6fa6ee90f) {
    if(distance(self.origin, var_bf77d01021466aff[0]) < (var_bf77d01021466aff.size > 3 ? var_bf77d01021466aff[3] : 100)) {
      var_bf77d01021466aff[1] utility::flag_set(var_bf77d01021466aff[2]);
    }
  }
}

function private function_473d34f85d2b7769() {
  var_b2c0aec6fa6ee90f = function_1f39484e7d49c502(function_15553dfe4c0539ac());

  foreach(var_6f98003ba1878609 in var_b2c0aec6fa6ee90f) {
    if(var_6f98003ba1878609[5]) {
      shouldteleport = undefined;
      var_ccc91d79bfa22c3a = activity_participation::function_e8eabd79cc49540e(self);

      foreach(var_109d60f71f42acad in var_ccc91d79bfa22c3a) {
        activityinstanceid = var_109d60f71f42acad.instanceid;
        activityinstance = activity_common::getactivityinstance(activityinstanceid);

        if(activityinstance.type == var_6f98003ba1878609[5]) {
          shouldteleport = 1;
          break;
        }
      }

      if(!shouldteleport) {
        continue;
      }
    }

    if(distance(self.origin, var_6f98003ba1878609[0]) < var_6f98003ba1878609[2]) {
      delaytime = var_6f98003ba1878609.size > 3 ? var_6f98003ba1878609[3] : 1;
      childthread function_57a50033a34c354e();
      childthread bots_util::bot_disable_movement_for_time(delaytime);
      self setOrigin(var_6f98003ba1878609[1], 1);

      if(isvector(var_6f98003ba1878609[4])) {
        self botlookatpoint(var_6f98003ba1878609[4], delaytime, "script_forced");
        firetime = weaponfiretime(self getcurrentweapon());
        starttime = gettime();

        while(gettime() - starttime < delaytime * 1000) {
          self botpressbutton("attack");
          wait firetime > 0 ? firetime : 0.1;
        }
      } else {
        wait delaytime;
      }

      return 1;
    }
  }
}

function private function_1f39484e7d49c502(data) {
  mapname = game_utility::getmapname();
  var_b2c0aec6fa6ee90f = data[mapname];

  if(!isarray(var_b2c0aec6fa6ee90f)) {
    return [];
  }

  return var_b2c0aec6fa6ee90f;
}