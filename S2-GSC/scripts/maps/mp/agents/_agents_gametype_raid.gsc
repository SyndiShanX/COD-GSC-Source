/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\maps\mp\agents\_agents_gametype_raid.gsc
************************************************************/

main() {
  setup_callbacks();
}

setup_callbacks() {
  level._id_0A41["squadmate"]["spawn"] = ::_id_90A6;
  level._id_0A41["squadmate"]["think"] = ::_id_0C6D;
  level._id_0A41["squadmate"]["onAIConnect"] = ::_id_6BAE;
  level._id_0A41["squadmate"]["on_damaged_finished"] = maps\mp\agents\_agents::_id_0A40;
  level._id_0A41["squadmate"]["on_damaged"] = maps\mp\agents\_agents::on_agent_player_damaged;
  level._id_0A41["squadmate"]["on_killed"] = maps\mp\agents\_agents::on_agent_player_killed;
  level._id_0A41["minion"]["spawn"] = ::_id_9079;
  level._id_0A41["minion"]["think"] = ::_id_621A;
  level._id_0A41["minion"]["on_damaged_finished"] = maps\mp\agents\_agents::_id_0A40;
  level._id_0A41["minion"]["on_damaged"] = maps\mp\agents\_agents::on_agent_player_damaged;
  level._id_0A41["minion"]["on_killed"] = maps\mp\agents\_agents::on_agent_player_killed;
  level._id_0A41["beach_ally"]["spawn"] = ::_id_9079;
  level._id_0A41["beach_ally"]["think"] = ::_id_621A;
  level._id_0A41["beach_ally"]["on_damaged_finished"] = maps\mp\agents\_agents::_id_0A40;
  level._id_0A41["beach_ally"]["on_damaged"] = maps\mp\agents\_agents::on_agent_player_damaged;
  level._id_0A41["beach_ally"]["on_killed"] = ::_id_6A79;
  level._id_0A41["player"]["think"] = ::agent_player_raid_think;
  level._id_17C8 = ::_id_17C8;
}

agent_player_raid_think() {
  thread maps\mp\bots\_bots_gametype_raid::_id_1AAD();
}

_id_9079(var_0, var_1, var_2, var_3, var_4, var_5, var_6) {
  if(isDefined(level._id_0A41[self.agent_type]["onAIConnect"])) {
    [[maps\mp\agents\_agent_utility::_id_0A59("onAIConnect")]]();
  }

  maps\mp\agents\_agents::spawn_agent_player(var_0, var_1, var_2, var_3, var_4, var_5, var_6);
  maps\mp\agents\_agent_utility::hudoutlineenable(self.team);
  self._id_0009 = &"RAIDS_SQUADMATE";
  self setagentcostumeindex(1, self.team);
  self.difficulty = "veteran";
  _id_8727();
  _id_04C2::disablebattlechatter(self);
  self.nopickups = 1;
  self.nonkillstreakagent = 1;
  thread onspawnfinished();
}

_id_621A() {}

_id_90A6(var_0, var_1, var_2, var_3, var_4, var_5, var_6) {
  if(isDefined(level._id_0A41[self.agent_type]["onAIConnect"])) {
    [[maps\mp\agents\_agent_utility::_id_0A59("onAIConnect")]]();
  }

  maps\mp\agents\_agents::spawn_agent_player(var_0, var_1, var_2, var_3, var_4, var_5, var_6);
  maps\mp\agents\_agent_utility::hudoutlineenable(self.team);
  self._id_0009 = &"RAIDS_SQUADMATE";
  self setagentcostumeindex(1, self.team);
  self.difficulty = "veteran";
  _id_8727();
  _id_04C2::disablebattlechatter(self);
  self.nopickups = 1;
  self.nonkillstreakagent = 1;
  thread onspawnfinished();
}

_id_6BAE() {}

_id_8727() {
  maps\mp\bots\_bots_util::bot_set_personality("run_and_gun");

  if(isDefined(self.difficulty)) {
    maps\mp\bots\_bots_util::bot_set_difficulty(self.difficulty);
  } else {
    maps\mp\bots\_bots_util::bot_set_difficulty("regular");
  }

  self.difficulty = self botgetdifficulty();
}

onspawnfinished(var_0) {
  self endon("death");
  self endon("disconnect");
  level endon("game_ended");
  self waittill("applyLoadout");
  self set_origin_and_angles(1);
  self botsetflag("no_enemy_search", 1);
}

_id_0C6D() {
  self endon("death");
  level endon("game_ended");
  self endon("owner_disconnect");
  self botsetflag("force_sprint", 1);
  var_0 = 0;
  var_1 = 0;

  for(;;) {
    if(!isDefined(self._id_0117)) {
      maps\mp\_utility::_suicide();
      return;
    }

    if(_float(self._id_0117.health) / self._id_0117.maxhealth < 0.5 && gettime() > var_1) {
      var_2 = _getnodesinradiussorted(self._id_0117.origin, 256, 0);

      if(var_2.size >= 2) {
        self.defense_force_next_node_goal = var_2[1];
        self notify("defend_force_node_recalculation");
        var_1 = gettime() + 1000;
      }
    } else if(_float(self.health) / self.maxhealth >= 0.6)
      var_0 = 0;
    else if(!var_0) {
      var_3 = maps\mp\bots\_bots_util::bot_find_node_to_guard_player(self._id_0117.origin, 350, 1);

      if(isDefined(var_3)) {
        self.defense_force_next_node_goal = var_3;
        self notify("defend_force_node_recalculation");
        var_0 = 1;
      }
    }

    if(!maps\mp\bots\_bots_util::bot_is_guarding_player(self._id_0117)) {
      var_4["override_goal_type"] = "critical";
      var_4["min_goal_time"] = 20;
      var_4["max_goal_time"] = 30;
      maps\mp\bots\_bots_strategy::bot_guard_player(self._id_0117, 350, var_4);
    }

    waitframe();
  }
}

_id_17C8(var_0, var_1, var_2, var_3, var_4) {
  if(!isDefined(level._id_791B)) {
    level._id_791B = [];
  }

  if(level._id_791B.size > 6) {
    level._id_791B[0] dodamage(level._id_791B[0].health + 100, level._id_791B[0].origin);
  }

  var_5 = [[level._id_0A4D]]("minion", var_3, undefined, var_0, var_1, undefined, 0, 0, "recruit");
  level._id_791B[level._id_791B.size] = var_5;
  var_5 botsetstance(var_2);
  var_5 thread _id_0A5F();
}

_id_0A5F() {
  level endon("game_ended");
  self endon("death");
  _id_0A5E();
  thread _id_0A60();
  maps\mp\bots\_bots_strategy::bot_patrol_area(self.origin, 512, []);
  wait 15;
  self dodamage(self.health + 100, self.origin);
}

_id_0A5E() {
  var_0 = self getweaponlistprimaries();
  var_1 = self getlethalweapon();
  var_2 = self getoffhandsecondaryclass();
  var_0[var_0.size] = var_1;
  var_0[var_0.size] = var_2;

  foreach(var_4 in var_0) {
    if(var_4 == "none") {
      continue;
    }
    self givestartammo(var_4);

    if(var_4 == var_1) {
      var_5 = 0;
    } else if(var_4 == var_2) {
      var_5 = 0;
    } else if(var_4 == "panzerschreck_mp") {
      var_5 = 0;
    } else if(var_4 == "bazooka_mp") {
      var_5 = 0;
    } else {
      var_5 = _weaponclipsize(var_4, self);
    }

    self setweaponammoclip(var_4, var_5);
  }

  self clearperks();
}

_id_0A60() {
  level endon("game_ended");
  self waittill("death");
  level._id_791B = common_scripts\utility::_id_0F93(level._id_791B, self);
}

_id_6A79(var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8) {
  self[[level._id_0A5D]](var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, 0);
  level thread maps\mp\gametypes\_rank::awardgameevent("raids_npc_kill", var_1, var_4, self, var_3);

  if(isDefined(level.on_agent_player_killed)) {
    [[level.on_agent_player_killed]](var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8);
  }

  if(self.isactive) {
    self.hasdied = 1;

    if(maps\mp\_utility::getgametypenumlives() != 1 && (isDefined(self.respawn_on_death) && self.respawn_on_death)) {
      self thread[[maps\mp\agents\_agent_utility::_id_0A59("spawn")]]();
    } else {
      maps\mp\agents\_agent_utility::deactivateagent();
    }
  }
}