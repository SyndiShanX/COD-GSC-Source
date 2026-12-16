/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_9260d00c5d7c9bd.gsc
*********************************************/

#using script_14d76aa023628152;
#using script_2105f331571342b9;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using script_3d2770dc09c1243;
#using script_6276e85e5a96fa38;
#using scripts\mp\squads.gsc;
#using script_66a15b717418650a;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_strategy;
#using scripts\mp\flags;

#namespace bots_gametype_sat_ob;

function main() {
  if(mit::function_d154accecda01f06()) {
    mit::initialize();
    return;
  }

  setup_callbacks();
  function_e61edb9f26412762();
  level.var_cb0ad460a4d0ba7b = 1;
  level.var_d661a9efc2ea9245 = 1;
  autopilot::initialize(undefined, undefined, ["bot_sat_ob_think", "clear_script_goal_on"]);
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_sat_ob_think;
}

function function_e61edb9f26412762() {}

function bot_sat_ob_think() {
  self notify(#"hash_4439178447bcec26");
  self endon(#"hash_4439178447bcec26");
  self endon(#"bot_sat_ob_think", #"death_or_disconnect");
  level endon(#"game_ended");

  if(getdvarint(@ "hash_5ee0426b6999b5d6", 1)) {
    val::set("bot_sat_ob_think", "deathShieldThreshold", 3);
  }

  if(isautopilot(self)) {
    thread function_bf6c35ea6c8d361b();
    thread function_6e19e94cdf78ef8f();
    thread function_19fbe89f737e500e();
  }

  wait 10;
  flags::function_2f3408423ccc9b2e("prematch_done");
  self.var_b99f063c8a554b46 = spawnStruct();
  self.var_b99f063c8a554b46.var_6da8916558fe3971 = 0;
  self.var_b99f063c8a554b46.var_6291758dccfe077a = 0;
  self.var_b99f063c8a554b46.var_b5179217e8be4c43 = 0;
  self.var_b99f063c8a554b46.var_66f1bb0c34839d4d = [];

  while(true) {
    if(self function_bece775663e54d92() || self.sessionstate == "spectator") {
      wait 1;
      continue;
    }

    if(!isnavmeshloaded() || namespace_e66958b802aa4fc3::function_e2d58af2fcf2c5c8() || bots_util::bot_is_remote_or_linked() || self.var_1dfed8204e3c58c9) {
      waitframe();
      continue;
    }

    squadleader = squad_utility::getsquadleader(self.team, self.sessionsquadid);

    if(!squads::isvalidplayer(squadleader)) {
      squads::choosesquadleader(self.team, self.sessionsquadid);
    }

    if(self == squadleader) {
      function_3eea446852589a68();
      waitframe();
      continue;
    }

    if(!namespace_14346d439f44a158::function_737443eaedb33690() && ispointonnavmesh(squadleader.origin)) {
      namespace_14346d439f44a158::guard_player(squadleader, 256);
    }

    waitframe();
  }
}

function private function_bf6c35ea6c8d361b() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self waittill(#"exit_autopilot");
  val::reset_all("bot_sat_ob_think");
}

function private function_6e19e94cdf78ef8f() {
  self notify(#"hash_ec5be5c6fcda7d20");
  self endon(#"hash_ec5be5c6fcda7d20");
  self endon(#"death_or_disconnect", #"exit_autopilot");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"hash_ecda19d4dee34737");
    wait 2;
    self notify(randomint(self.var_37fab1707f1681e8.size) == 0 ? "SkillSelectLeft" : "SkillSelectRight");
  }
}

function private function_19fbe89f737e500e() {
  self notify(#"hash_9edfb5781635f1ee");
  self endon(#"hash_9edfb5781635f1ee");
  self endon(#"death_or_disconnect", #"exit_autopilot");
  level endon(#"game_ended");

  while(true) {
    currentweapon = self getcurrentweapon();

    if(!currentweapon || currentweapon.basename == "none") {
      if(isarray(self.primaryweapons) && self.primaryweapons.size > 0) {
        self switchtoweaponimmediate(self.primaryweapons[0]);
      } else if(isarray(self.meleeweapons) && self.meleeweapons.size > 0) {
        self switchtoweaponimmediate(self.meleeweapons[0]);
      }
    } else if(!currentweapon.ismelee && !self getammocount(currentweapon)) {
      self givemaxammo(currentweapon);
    }

    wait 20;
  }
}

function private function_3eea446852589a68() {
  activity = namespace_e55955ff7520be97::function_227ea43efd2cfb5c(self, ["REV_OB_CONTRACT_HVT", "REV_OB_MERC_STRONGHOLD", "REV_OB_MERC_CAMP"]);

  if(bots_util::bot_in_combat() && activity && activity.type != "REV_OB_CRADLE_VENTS") {
    return;
  }

  goal = function_2f786551f6fe8039();

  if(!goal) {
    function_62a286a59c15a151();
    return;
  }

  function_120c92a730197189(goal);
  result = bots_util::bot_waittill_goal_or_fail(30);
  goalindex = self.var_b99f063c8a554b46.goalindex;

  switch (self.var_b99f063c8a554b46.goaltype) {
    case #"hash_2103aa2d1f280263":
      if(result == "goal") {
        bots_strategy::function_a8b5d148db092e3a(goal, 0.5, 1);
      }

      break;
    case #"hash_7b2e5c0423bf0ea0":
      if(result == "goal") {
        bots_strategy::function_da9dba34334aaba(goal.var_4f88fbc35f60d907[0].origin, 2000, ["team_hundred_ninety", "axis"], 120);
        self.var_b99f063c8a554b46.var_6da8916558fe3971++;
      }

      break;
    case #"hash_87fc920520ec2075":
      if(result == "goal" || result == "bad_path" && distance(self.origin, goal.var_7cf06c4932e531f3[0].origin) <= 100) {
        bots_strategy::function_a8b5d148db092e3a(goal.var_7cf06c4932e531f3[0], 7, 1);
        bots_strategy::function_da9dba34334aaba(goal.var_441d26d05f86b224, 1000, ["team_hundred_ninety", "axis"], 120);
        self.var_b99f063c8a554b46.var_6da8916558fe3971++;
      }

      break;
    case #"hash_18347fa7b15eb832":
      bots_strategy::function_da9dba34334aaba(goal.var_441d26d05f86b224, 1000, ["team_hundred_ninety", "axis"], 120);
      self.var_b99f063c8a554b46.var_6da8916558fe3971++;
      break;
    case #"hash_77403ff8dd65777":
      if(result == "goal") {
        legs = goal.var_d452f2b39e3a7d71.legs;
        Leg = legs[getarraykey(legs, goalindex)];
        thread bots_util::bot_disable_movement_for_time(10);
        thread bots_util::function_d84fd08da3207687(10);
        self botlookatpoint(Leg.origin + (0, 0, 30), 10, "script_forced");
        self botpressbutton("use", 10);
        wait 10;

        if(Leg.curprogress < Leg.usetime) {
          Leg.curprogress = Leg.usetime;
          utility::callsharedfunc(#"hash_852092ab66793460", #"hash_a0e1817df2e33c21", goal.var_d452f2b39e3a7d71, getarraykey(legs, goalindex), "usable", self);
        }

        self.var_b99f063c8a554b46.goalindex++;

        if(goalindex >= legs.size) {
          self.var_b99f063c8a554b46.var_6da8916558fe3971++;
        }
      }

      break;
    case #"hash_9a3def342a73ca1a":
      if(result == "goal" || result == "bad_path") {
        damageent = goal.var_cb5d5d4281b46515[goalindex];
        thread bots_util::bot_disable_movement_for_time(7);
        self botlookatpoint(damageent.origin, 7, "script_forced");
        firetime = weaponfiretime(self getcurrentweapon());
        starttime = gettime();

        while(gettime() - starttime < 7000) {
          self botpressbutton("attack");
          wait firetime > 0 ? firetime : 0.1;
        }

        if(damageent.health > 0) {
          damageent scriptabledodamage(300);
        }

        self.var_b99f063c8a554b46.goalindex++;

        if(goalindex >= goal.var_cb5d5d4281b46515.size) {
          bots_strategy::function_da9dba34334aaba(self.origin, 1000, ["team_hundred_ninety", "axis"]);
          self.var_b99f063c8a554b46.var_6da8916558fe3971++;
        }
      }

      break;
    case #"hash_7c31479cf04292f":
      if(result == "goal" || result == "bad_path" && distance(self.origin, goal.origin) <= 300) {
        bots_strategy::function_a8b5d148db092e3a(goal, 2, 1);

        if(goal.var_ac36fadb480eab6f) {
          namespace_14346d439f44a158::function_87e8deae08ce1a0();
          namespace_14346d439f44a158::function_e344d6483dcddd0(goal.origin, 300);
          goal.var_ac36fadb480eab6f waittill(#"hash_19f697232ebf42c9");
          wait 3;

          foreach(squadmember in squad_utility::getsquadmembers(self.team, 1)) {
            squadmember setOrigin(goal.var_ac36fadb480eab6f.origin + (0, 0, -50), 1);
            squadmember thread bots_util::bot_disable_movement_for_time(30);
          }

          wait 30;
        }
      }

      break;
  }

  waitframe();
}

function private function_2f786551f6fe8039() {
  if(level.exfildoors.var_ae6c2f1d694981e5.size > 0 && self.var_b99f063c8a554b46.var_6da8916558fe3971 >= 2 || gettime() > 1800000) {
    self.var_b99f063c8a554b46.goaltype = "exfil";
    var_3463a72d117743f4 = sortbydistance(level.exfildoors.var_ae6c2f1d694981e5, self.origin)[0];

    if(var_3463a72d117743f4 isscriptableinstance()) {
      return var_3463a72d117743f4;
    } else {
      return var_3463a72d117743f4 getlinkedscriptableinstance();
    }
  }

  if(!activity_participation::function_75a087aafc3f50a4(self, ["REV_OB_CONTRACT_HVT", "REV_OB_MERC_STRONGHOLD", "REV_OB_MERC_CAMP"])) {
    var_91b0e28d0759cb8e = [];

    foreach(activity in activity_common::function_394486cf35d84dc8()) {
      if(activity.state == "Idle" && activity.type == "REV_OB_CONTRACT_HVT" && activity.activity_starter_scriptable) {
        if(bots_util::function_647587f8e2d828a7(activity.activity_starter_scriptable.origin)) {
          var_91b0e28d0759cb8e[var_91b0e28d0759cb8e.size] = activity.activity_starter_scriptable;
        }
      }
    }

    if(var_91b0e28d0759cb8e.size > 0) {
      self.var_b99f063c8a554b46.goaltype = "contract";
      self.var_b99f063c8a554b46.goalindex = 0;
      var_91b0e28d0759cb8e = sortbydistance(var_91b0e28d0759cb8e, self.origin);
      return var_91b0e28d0759cb8e[0];
    }
  }

  activity = namespace_e55955ff7520be97::function_227ea43efd2cfb5c(self, ["REV_OB_CONTRACT_HVT", "REV_OB_MERC_STRONGHOLD", "REV_OB_MERC_CAMP"]);

  if(self.var_b99f063c8a554b46.goaltype != activity.type) {
    self.var_b99f063c8a554b46.goaltype = activity.type;
    self.var_b99f063c8a554b46.goalindex = 0;
  }

  return activity;
}

function private function_120c92a730197189(goal) {
  navpoint = undefined;
  goalindex = self.var_b99f063c8a554b46.goalindex;
  goalradius = 100;
  var_b0f5b4819032462e = "guard";

  switch (self.var_b99f063c8a554b46.goaltype) {
    case #"hash_7b2e5c0423bf0ea0":
      goalradius = 200;
      navpoint = self getclosestreachablepointonnavmesh(goal.var_4f88fbc35f60d907[goalindex].origin);
      break;
    case #"hash_87fc920520ec2075":
      goalradius = 50;
      navpoint = self getclosestreachablepointonnavmesh(goal.var_7cf06c4932e531f3[goalindex].origin);
      break;
    case #"hash_18347fa7b15eb832":
      navpoint = self getclosestreachablepointonnavmesh(goal.var_441d26d05f86b224);
      break;
    case #"hash_77403ff8dd65777":
      goalradius = 30;
      var_b0f5b4819032462e = "tactical";
      legs = goal.var_d452f2b39e3a7d71.legs;
      var_b1e8e9146211ab9a = legs[getarraykey(legs, goalindex)].origin;
      var_cb088fc350625e80 = vectorlerp(var_b1e8e9146211ab9a, goal.var_d452f2b39e3a7d71.origin, 0.05);
      navpoint = self getclosestreachablepointonnavmesh(var_cb088fc350625e80);
      break;
    case #"hash_9a3def342a73ca1a":
      groundpos = utility::groundpos(goal.var_cb5d5d4281b46515[goalindex].origin);
      navpoint = self getclosestreachablepointonnavmesh(groundpos);
      break;
    case #"hash_7c31479cf04292f":
      var_b0f5b4819032462e = "tactical";
    default:
      navpoint = self getclosestreachablepointonnavmesh(goal.origin);
      break;
  }

  namespace_14346d439f44a158::function_87e8deae08ce1a0();
  self botsetscriptgoal(navpoint, goalradius, var_b0f5b4819032462e);
}

function private function_62a286a59c15a151() {
  namespace_14346d439f44a158::function_87e8deae08ce1a0();
  position = self.var_b99f063c8a554b46.var_a281e7e33033e976 ?? self.origin;
  namespace_14346d439f44a158::function_e344d6483dcddd0(position, 1500);
  wait 20;
}