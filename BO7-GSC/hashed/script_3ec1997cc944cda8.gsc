/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3ec1997cc944cda8.gsc
**********************************************/

#using script_260830c4068c44eb;
#using script_27f25067f25f18e3;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_4cd4ef577b89a116;
#using scripts\common\ai\aitypes\stealth.gsc;
#using script_d63697598f8e713;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_fa5f8e222758b3bb;

function function_96a76672850ef7f8() {
  utility::flag_init("stealth_enabled");
  utility::flag_init("level_stealth_initialized");
  utility::flag_init("stealth_spotted");
  stealth_manager_cpmp::main();
  utility::flag_set("level_stealth_initialized");
  callback::add(#"player_connect", &function_2afa1dd5dccf526c);
  stealthsetcombatpingradius(300);
  stealthsetdefaulttimetodropthreatsight(1000);
  stealthsettocombatbyenemyaiproxpingradius(600);
  function_9a095954ba5e6db6(500);
  function_17333cf2186e7f61(1);
  utility::flag_wait("sentientpoolmanager_initialized");
  setthreatbiasignoreall("Lethal_Static");
  setthreatbiasagainstall("Killstreak_Static", -10000);
  setthreatbiasignoreall("Tactical_Static");
  callback::add("on_zombie_ai_spawned", &function_9af35ef03e1ca34d);
  level utility::function_64b04fdefb6e65b5("bulletwhizby", &function_aa26977ede76840b);
  level utility::function_64b04fdefb6e65b5("footstep_walk", &function_fbc19a231426cd28);
  level utility::function_64b04fdefb6e65b5("footstep_sprint", &function_fbc19a231426cd28);
  level.var_d42c6a76441fa1aa = &function_dc9cbab3bcdaf01;
}

function private function_aa26977ede76840b(event) {
  if(event.receiver.unittype == "soldier") {
    return false;
  }

  return true;
}

function private function_fbc19a231426cd28(event) {
  if(event.receiver.unittype == "soldier") {
    return false;
  } else {
    dist = distancesquared(event.receiver.origin, event.origin);

    if(event.typeorig == "footstep_walk") {
      var_56cdfc1ef73b9258 = 375;

      if(event.receiver.footstepdetectdistwalk > 0) {
        var_56cdfc1ef73b9258 = event.receiver.footstepdetectdistwalk;
      }

      if(dist > squared(var_56cdfc1ef73b9258)) {
        return true;
      }
    }

    if(event.typeorig == "footstep_sprint") {
      var_589ccb885d70735 = 375;

      if(event.receiver.footstepdetectdistsprint > 0) {
        var_589ccb885d70735 = event.receiver.footstepdetectdistsprint;
      }

      if(dist > squared(var_589ccb885d70735)) {
        return true;
      }
    }
  }

  return false;
}

function private function_9af35ef03e1ca34d(params) {
  if(level.var_d53163b0ef2a4488 || self.var_397efe49c831b963) {
    return;
  }

  self.var_31ab1ef29534375a = 1;
  self.var_63f4aa2a79cf03f9 = 1;
  function_60715dc92f848233();
  utility::set_stealth_func("should_hunt", &function_1e38b8edba0366ba);
}

function private function_dc9cbab3bcdaf01() {
  agent = self;
  agent.var_e25e087f275efeb5 = 0;
  var_2aa84201bf032dfd = 1;

  if(!level.var_bb86f77304f193c4.var_316ff482e90c3f4d) {
    var_2aa84201bf032dfd = 0;
  } else if(agent.unittype == "zombie" || agent.unittype == "dog" || agent.agent_type == "sat_ob_ally_guild_bot") {
    var_2aa84201bf032dfd = 0;
  } else if(agent.script_stealthgroup || agent.directorspawndata.script_stealthgroup) {
    var_2aa84201bf032dfd = 0;
  } else if(agent.directorspawndata.script_parameters == "disable_stealth") {
    var_2aa84201bf032dfd = 0;
  }

  if(var_2aa84201bf032dfd) {
    agent function_60715dc92f848233();
  }
}

function function_60715dc92f848233() {
  if(!self.script_stealthgroup) {
    self.script_stealthgroup = function_ab78eca670dfe877();
  }

  if(!self.stealth) {
    stealth::initstealthfunctions();
    thread enemy::main();
  }
}

function private function_1e38b8edba0366ba() {
  return false;
}

function private function_ab78eca670dfe877() {
  region = region_difficulty_manager::function_f9fbb630598afdc7(self.origin);

  if(!isstring(region)) {
    region = "default_stealth_group_";
  }

  for(i = 0; i < 10; i++) {
    stealthgroup = region + i;
    var_77484c12333d538d = function_ff2498f19618e5fa(stealthgroup);

    if(!isDefined(var_77484c12333d538d) || var_77484c12333d538d.members.size < 40) {
      return stealthgroup;
    }
  }
}

function private function_2afa1dd5dccf526c(params) {
  player::main();
}