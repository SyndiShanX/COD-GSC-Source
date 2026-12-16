/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\supers\super_deadsilence.gsc
***************************************************/

#using scripts\mp\talking_gun.gsc;
#using scripts\mp\supers\supers.gsc;
#using scripts\mp\scripted_weapons.gsc;
#using script_74b851b7aa1ef32d;
#using scripts\common\ae_utility;
#using scripts\common\utility;
#using scripts\mp\analyticslog;
#using scripts\mp\challenges;
#using scripts\mp\supers;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\weapon_utility;

#namespace super_deadsilence;

function autoexec main() {
  function_c3b6171be9271435();
}

function function_c3b6171be9271435() {
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_deadsilence", undefined, undefined, &superdeadsilence_beginsuper, &superdeadsilence_endsuper, undefined, undefined, undefined, undefined, undefined);
  utility::registersharedfunc(#"super_deadsilence", #"onkill", &superdeadsilence_onkill);
  utility::registersharedfunc(#"super_deadsilence", #"hash_60bfd404a240812e", &superdeadsilence_endhudsequence);
}

function superdeadsilence_beginsuper() {
  result = function_e04c030602184d94();
  return result;
}

function private function_e04c030602184d94() {
  if(getdvarint(@ "hash_88050a1ca3a6c70f", 0) == 1) {
    return 1;
  }

  objweapon = scripted_weapons::function_caecacdee1ff27f4(#"deadsilence_device");
  deploysuccess = weapon_utility::giveandfireoffhandreliable(objweapon);

  if(deploysuccess) {
    return function_8f254f8cb8d45047();
  }

  supers_mp::refundsuper();
}

function private function_8f254f8cb8d45047() {
  perk::giveperk("specialty_quieter");
  perk::giveperk("specialty_no_battle_chatter");
  superbundle = supers::function_5ffd3dfa9cc1e8de("super_deadsilence");

  if(superbundle.deadsilenceghost) {
    self setplayerghost(1);
  }

  self.deadsilencekills = 0;
  self.super.isactive = 1;

  if(isDefined(self.pers["deadSilenceTime"])) {
    self.deadsilencestarttime = gettime();
  }

  self playlocalsound("deadsilence_start");
  namespace_5f4bb62dbf67ff87::doonactionscoreevent(1, "deadSilenceUsed");
  superdeadsilence_updateuistate(0);
  talking_gun::talkinggun_event(self, #"equipment_deployed");
  thread applyfovpresentation();
  thread superdeadsilence_watchforgameended();
  agents = getaiarrayinradius(self.origin, 2048);

  foreach(agent in agents) {
    if(agent getthreatsight(self) >= 1) {
      agent setthreatsight(self, 0);
    }
  }

  challenges::function_a0936b0e5b4550f3("super_deadsilence", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
  thread function_644f99eec49e37ed();
  return true;
}

function superdeadsilence_endsuper(fromdeath, attacker) {
  if(getdvarint(@ "hash_88050a1ca3a6c70f", 0) == 1) {
    return false;
  }

  self setscriptablepartstate("deadSilenceFX", "end", 0);
  perk::removeperk("specialty_quieter");
  perk::removeperk("specialty_no_battle_chatter");
  superbundle = supers::function_5ffd3dfa9cc1e8de("super_deadsilence");

  if(superbundle.deadsilenceghost && !self.canghost) {
    self setplayerghost(0);
  }

  self.super.isactive = 0;

  if(isDefined(self.pers["deadSilenceTime"])) {
    currenttime = gettime();
    timeindeadsilence = currenttime - self.deadsilencestarttime;

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
      if(isDefined(self.leaderboarddata["deadSilenceTime"])) {
        self.leaderboarddata["deadSilenceTime"] = self.leaderboarddata["deadSilenceTime"] + timeindeadsilence;
      }

      if(isDefined(level.leaderboardfunc["deadSilenceTime"])) {
        [[level.leaderboardfunc["deadSilenceTime"]]](self, timeindeadsilence);
      }

      assert(isint(timeindeadsilence) || isfloat(timeindeadsilence), "<dev string:x24>");

      if(isDefined(self.pers["deadSilenceTime"])) {
        self.pers["deadSilenceTime"] = self.pers["deadSilenceTime"] + timeindeadsilence;
      }
    }
  }

  if(game_utility::getgametype() != "infect") {
    analyticslog::logevent_fieldupgradeexpired(self, level.superglobals.staticsuperdata["super_deadsilence"].id, self.deadsilencekills, istrue(fromdeath));
  }

  thread superdeadsilence_endhudsequence();

  if(utility::issharedfuncdefined(#"br", #"superslotcleanup")) {
    self[[utility::getsharedfunc(#"br", #"superslotcleanup")]]();
  }

  if(isDefined(self.var_dbd961dd562aa638)) {
    challenges::function_a0936b0e5b4550f3("super_deadsilence", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), self.var_5f3387e7bb19aea3);
  }

  return false;
}

function superdeadsilence_onkill() {
  if(getdvarint(@ "hash_88050a1ca3a6c70f", 0) == 1) {
    return;
  }

  if(game_utility::getgametype() != "infect") {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
      if(isDefined(self.leaderboarddata["deadSilenceKills"])) {
        self.leaderboarddata["deadSilenceKills"] = self.leaderboarddata["deadSilenceKills"] + 1;
      }

      if(isDefined(level.leaderboardfunc["deadSilenceKills"])) {
        [[level.leaderboardfunc["deadSilenceKills"]]](self, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x24>");

      if(isDefined(self.pers["deadSilenceKills"])) {
        self.pers["deadSilenceKills"] = self.pers["deadSilenceKills"] + 1;
      }
    }

    supers_mp::combatrecordsuperkill("super_deadsilence");
    self.deadsilencekills++;
    var_9d0c27bce60244ef = supers_mp::getcombatrecordsupermisc("super_deadsilence");

    if(self.deadsilencekills > var_9d0c27bce60244ef) {
      increment = self.deadsilencekills - var_9d0c27bce60244ef;
      supers_mp::combatrecordsupermisc("super_deadsilence", increment);
    }
  }

  self playlocalsound("deadsilence_start");
  superdeadsilence_updateuistate(1);
  supers_mp::resetsuperusepercent();
  thread applyfovpresentation();
}

function superdeadsilence_endhudsequence() {
  self endon(#"disconnect");
  superdeadsilence_updateuistate(2);
  wait 1;
  superdeadsilence_updateuistate(-1);
}

function superdeadsilence_updateuistate(newstate) {
  self.deadsilenceuistate = newstate;
  self setclientomnvar("ui_deadsilence_overlay", newstate);
}

function applyfovpresentation() {
  self endon(#"death_or_disconnect");
  self notify(#"applyfovpresentation");
  self endon(#"applyfovpresentation");
  self setscriptablepartstate("deadSilenceFX", "neutral", 0);
  waitframe();
  self lerpfovbypreset("zombiedefault");
  self playlocalsound("deadsilence_end");
  self setscriptablepartstate("deadSilenceFX", "start", 0);
  duration = self.super.staticdata.usetime;
  var_6fa5c4782dab1b97 = duration - 2;
  utility::waittill_any_timeout_no_endon_death(var_6fa5c4782dab1b97, "super_use_finished");
  self lerpfovbypreset("default_2seconds");
}

function superdeadsilence_watchforgameended() {
  self endon(#"death_or_disconnect");
  self endon(#"super_use_finished");
  self notify(#"superdeadsilence_watchforgameended");
  self endon(#"superdeadsilence_watchforgameended");
  level utility::waittill_any("game_ended", "prematch_cleanup");
  thread supers_mp::superusefinished();
}

function function_644f99eec49e37ed() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"super_use_finished");
  self.var_5f3387e7bb19aea3 = 0;
  var_a6484291e5d2ef2e = 39.3701;
  playerprevpos = self.origin;
  distanceinches = 0;

  while(isDefined(self.super) && self.super.isactive) {
    if(true) {
      var_d22f255f318cfc7b = self.origin;
      distanceinches += distance(var_d22f255f318cfc7b, playerprevpos);
      playerprevpos = var_d22f255f318cfc7b;
      self.var_5f3387e7bb19aea3 = int(round(distanceinches / var_a6484291e5d2ef2e));
    }

    wait 0.1;
  }
}