/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_76eb0a59e8926fd5.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_35ea2ad71d73089b;
#using script_50689c1d9e3ef00a;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_e0c663d44ea6eaba;

function private autoexec __init__system__() {
  system::register(#"hash_af8d860dac74b9b1", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_69104b5b680acb19();
}

function function_69104b5b680acb19() {
  utility::flag_wait("toma_strike_initialized");
  utility::registersharedfunc(#"killstreak", #"hash_8c6567a01fb8c81a", &function_64dc683ec422a7aa);
  utility::registersharedfunc(#"killstreak", #"hash_764fee55301f33f3", &toma_strike_begin);
  utility::registersharedfunc(#"killstreak", #"tomastrikeendfunc", &function_d56b56f2ea7ff492);
  utility::registersharedfunc(#"toma_strike", #"damageoverride", &function_4aa7cf051c06280e);
  utility::registersharedfunc(#"killstreak", #"hash_3687f10503075830", &function_5b265793f7ece22a);
  utility::registersharedfunc(#"killstreak", #"hash_7af048d104650b20", &function_411efd2c17d58fe3);
  level thread register_on_kill_medal();
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    bundle = level.streakglobals.streakbundles["toma_strike"];

    if(isDefined(bundle.toma_weapon_name)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", bundle.toma_weapon_name, &on_killed_medal);
    }
  }
}

function function_64dc683ec422a7aa(streak_info) {
  val::set("toma_strike", "interactions", 0);
  thread function_22f4a1b7c90a257c(streak_info);
  thread function_51736a19e7bc9b39(streak_info);
  thread function_b2d4111410993d4f(streak_info);
}

function function_411efd2c17d58fe3(streak_info) {
  self setclientomnvar("ui_turret_placement", 0);
}

function function_22f4a1b7c90a257c(streak_info) {
  self endon(#"disconnect");
  streak_info utility::waittill_any("killstreak_finished_with_deploy_weapon", "killstreak_failed_use", "toma_strike_canceled");
  val::reset_all("toma_strike");
}

function function_51736a19e7bc9b39(streak_info) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"cancel_all_killstreak_deployments");
  streak_info endon(#"killstreak_finished_with_deploy_weapon");
  streak_info endon(#"toma_strike_canceled");
  streak_info endon(#"killstreak_failed_use");
  streak_info endon(#"hash_36a4f8d5d2faffad");

  while(true) {
    if(isDefined(level.var_7a5a3a48204781da) && isDefined(streak_info.mpstreaksysteminfo) && isDefined(streak_info.var_9384480e6997afd7)) {
      if(!self[[level.var_7a5a3a48204781da]](streak_info.mpstreaksysteminfo, streak_info.var_9384480e6997afd7)) {
        self setclientomnvar("ui_turret_placement", 0);
        killstreakdeploy::streakdeploy_cancelalldeployments();
        return;
      }
    }

    wait 0.5;
  }
}

function function_b2d4111410993d4f(streakinfo) {
  self notify(#"hash_a08f34602583045d");
  self endon(#"hash_a08f34602583045d");
  level endon(#"game_ended");
  self endon(#"disconnect");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  streakinfo endon(#"toma_strike_canceled");
  streakinfo endon(#"killstreak_failed_use");
  streakinfo endon(#"hash_36a4f8d5d2faffad");

  while(isalive(self)) {
    self.var_5aef88060ea2e2c1 = toma_strike::tomastrike_getownerlookat(self, streakinfo);
    var_ef727c3ceab7d1d6 = function_5b265793f7ece22a(self.var_5aef88060ea2e2c1);

    if(var_ef727c3ceab7d1d6) {
      self function_43c87f41d02d3870();
    } else {
      self function_f7cc2bc7474de74e();
    }

    self setclientomnvar("ui_turret_placement", !var_ef727c3ceab7d1d6);
    wait 0.25;
  }

  if(self) {
    self function_43c87f41d02d3870();
    self setclientomnvar("ui_turret_placement", 0);
  }
}

function toma_strike_begin() {
  val::set("toma_strike", "interactions", 1);
  utility::flag_set("toma_strike_begin");
}

function function_d56b56f2ea7ff492() {
  if(isDefined(self)) {
    val::reset_all("toma_strike");
    utility::flag_clear("toma_strike_begin");
  }
}

function function_4aa7cf051c06280e(origin, range, maxdamage, mindamage, attacker, meansofdeath, weapon) {
  attacker radiusdamage(origin, range, maxdamage, mindamage, attacker, meansofdeath, weapon, 1);
  var_317a1fff030a6aa1 = attacker function_e641b1ead55d1b6b(range, origin);

  foreach(ai in var_317a1fff030a6aa1) {
    ai dodamage(maxdamage, ai.origin, attacker, attacker, meansofdeath, weapon, "none", undefined, 536936448);
    waitframe();
  }
}

function function_e641b1ead55d1b6b(n_radius, v_origin) {
  var_fffd3e32866e5bca = physics_querypoint(v_origin, n_radius, physics_createcontents(["physicscontents_characterproxy"]), [self], "physicsquery_all");
  var_317a1fff030a6aa1 = [];

  if(!isDefined(var_fffd3e32866e5bca)) {
    return var_317a1fff030a6aa1;
  }

  foreach(var_13f66f16b11ea0ea in var_fffd3e32866e5bca) {
    ai = var_13f66f16b11ea0ea["entity"];

    if(!isalive(ai)) {
      continue;
    }

    if(ai.team == self.team) {
      continue;
    }

    var_317a1fff030a6aa1[var_317a1fff030a6aa1.size] = ai;
  }

  return var_317a1fff030a6aa1;
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "toma_strike", sweapon);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["toma_strike"]) && self.rapidkill_data["toma_strike"].rapidkill_count === 10) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_strikedelivered");
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "toma_strike", victim);
  }
}

function function_5b265793f7ece22a(pos) {
  if(!pos) {
    return false;
  }

  if(isDefined(level.var_82608d37301e46de)) {
    zone_struct = zone_manager::function_90e5c3e2272b0130(pos);

    if(zone_struct.zone_name && arraycontains(level.var_82608d37301e46de, zone_struct.zone_name) || !zone_struct) {
      return false;
    }
  }

  return true;
}