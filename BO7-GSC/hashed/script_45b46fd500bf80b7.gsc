/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_45b46fd500bf80b7.gsc
**********************************************/

#using script_2105f331571342b9;
#using script_6276e85e5a96fa38;
#using scripts\common\utility;
#using scripts\mp\autopilot;
#using scripts\mp\bots\bots_personality;

#namespace bots_gametype_sabattack;

function main() {
  level.var_ae4d3fde002fedb4 = 1;
  setup_callbacks();
  function_93f97688e0b316a0();
}

function setup_callbacks() {
  level.bot_funcs["gametype_think"] = &bot_sabattack_think;
  autopilot::initialize(undefined, undefined, ["bot_sabattack_think", "clear_script_goal_on"]);
}

function function_93f97688e0b316a0() {
  level.var_3960077147cbbf4["take_flag"] = &function_d7a2108ffb72207c;
  level.var_3960077147cbbf4["capture_flag"] = &function_54c0225212d64d25;
  level.var_3960077147cbbf4["defend_flag_carrier"] = &function_728da0217aebafbe;
  level.var_3960077147cbbf4["kill_flag_carrier"] = &function_4db3d9dd89735946;
  level.var_3960077147cbbf4["defend_zone"] = &function_2dd3facb4e7c844f;
}

function bot_sabattack_think() {
  self notify(#"bot_sabattack_think");
  self endon(#"bot_sabattack_think");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self botsetflag("disable_separation", 1);
  self botsetflag("use_obj_path_style", 1);
  level.allow_random_killers = randomint(3) <= 1;

  while(true) {
    if(self function_bece775663e54d92()) {
      wait 1;
      continue;
    }

    wait 0.5;

    if(self.health <= 0) {
      continue;
    }

    if(!isDefined(self.role)) {
      function_f49997a97d5ca32a();
    } else if(level.flagcarrier == self) {
      thread bot_set_role("capture_flag");
    }

    assert(isDefined(self.role));

    if(isDefined(self.role)) {
      var_b0ebc6c268e1531d = level.var_3960077147cbbf4[self.role];
      assert(isDefined(var_b0ebc6c268e1531d), self.role);

      if(isDefined(var_b0ebc6c268e1531d)) {
        self[[var_b0ebc6c268e1531d]]();
      }
    }
  }
}

function function_f49997a97d5ca32a() {
  personality_type = level.bot_personality_type[self.personality];

  if(!isDefined(self.role) || !isDefined(level.flagcarrier)) {
    if(personality_type == "active") {
      thread bot_set_role("take_flag");
      return;
    }

    if(personality_type == "stationary") {
      thread bot_set_role("defend_zone");
    }
  }
}

function bot_set_role(new_role) {
  self endon(#"death_or_disconnect");
  self endon(#"new_role");

  if(!isai(self)) {
    return;
  }

  self.var_43ab6619225f32f = undefined;
  self botsetflag("force_sprint", 0);
  namespace_14346d439f44a158::function_87e8deae08ce1a0();
  self botsetpathingstyle(undefined);
  self.prev_role = self.role;
  self.role = new_role;
  self notify(#"new_role");
}

function function_d7a2108ffb72207c() {
  self notify(#"hash_c519d1245b5cab69");
  self endon(#"hash_c519d1245b5cab69");
  self endon(#"new_role");
  self endon(#"death_or_disconnect");

  if(isDefined(level.flagcarrier)) {
    self botclearscriptgoal();

    if(level.flagcarrier == self) {
      thread bot_set_role("capture_flag");
    } else if(level.flagcarrier.team == self.team) {
      thread bot_set_role("defend_flag_carrier");
    } else {
      thread bot_set_role("kill_flag_carrier");
    }

    return;
  }

  if(level.flagcarrier != self && isDefined(level.var_e4d7f49e8039a388.origin)) {
    if(!self bothasscriptgoal()) {
      self botsetscriptgoal(level.var_e4d7f49e8039a388.origin, 0, "critical");
      bots_util::bot_waittill_goal_or_fail();
    }

    return;
  }

  current_goal_type = self botgetscriptgoaltype();

  if(current_goal_type == "objective" || current_goal_type == "critical") {
    self botclearscriptgoal();
  }

  bots_personality::update_personality_default();
}

function function_54c0225212d64d25() {
  self notify(#"hash_d435367ff9665c43");
  self endon(#"hash_d435367ff9665c43");
  self endon(#"new_role");
  self endon(#"death_or_disconnect");
  self botsetflag("force_sprint", 1);

  if(!self bothasscriptgoal() && level.flagcarrier == self) {
    zonearray = self.team == game["attackers"] ? level.axiszone : level.allieszone;
    zone_origin = utility::array_random(zonearray).origin;
    self botsetscriptgoal(zone_origin, 0, "critical");
    bots_util::bot_waittill_goal_or_fail();
    return;
  }

  thread bot_set_role("take_flag");
}

function function_728da0217aebafbe() {
  self notify(#"hash_401ba89ed2a85b49");
  self endon(#"hash_401ba89ed2a85b49");
  self endon(#"new_role");
  self endon(#"death_or_disconnect");

  if(isDefined(level.flagcarrier)) {
    self botsetflag("force_sprint", 1);
    self botclearscriptgoal();
    namespace_14346d439f44a158::guard_player(level.flagcarrier, 400);
  }
}

function function_4db3d9dd89735946() {
  self notify(#"hash_f55f6678995a7b5d");
  self endon(#"hash_f55f6678995a7b5d");
  self endon(#"new_role");
  self endon(#"death_or_disconnect");

  if(isDefined(level.flagcarrier) && isDefined(level.flagcarrier.botorigin)) {
    self botsetflag("force_sprint", 1);
    self botsetscriptgoal(level.flagcarrier.botorigin, 16, "objective");
    self botsetobjectiveradius(10);
  }
}

function function_2dd3facb4e7c844f() {
  self notify(#"hash_c465c3048e3a6b56");
  self endon(#"hash_c465c3048e3a6b56");
  self endon(#"new_role");
  self endon(#"death_or_disconnect");

  if(!isDefined(self.var_43ab6619225f32f) || !namespace_14346d439f44a158::function_4155ef0fb8be38d4(self.var_43ab6619225f32f.origin)) {
    zonearray = self.team == game["defenders"] ? level.axiszone : level.allieszone;
    self.var_43ab6619225f32f = utility::array_random(zonearray);
    optional_params["score_flags"] = "strict_los";
    namespace_14346d439f44a158::function_87e8deae08ce1a0();
    namespace_14346d439f44a158::function_b5f1b34e3f9d1f00(self.var_43ab6619225f32f.origin, 200, optional_params);
  }
}