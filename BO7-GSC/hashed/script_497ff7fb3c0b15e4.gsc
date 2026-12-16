/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_497ff7fb3c0b15e4.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace juggerbot;

function private function_df044c5a3657555(params) {
  if(!level callback::exists("on_agent_spawned", &function_29187d83fc8b1650)) {
    level callback::add("on_agent_spawned", &function_29187d83fc8b1650);
  }

  callback::callback("on_juggerbot_first_init");
}

function function_b074359d876fd1c2(agent) {
  return issubstr(agent.subclass, "juggerbot");
}

function private function_29187d83fc8b1650(params) {
  agent = params.agent;

  if(!function_b074359d876fd1c2(agent)) {
    return;
  }

  agent setcanusecover(0);
  self.goalradius = 4096;
  self.noragdoll = 1;
  self.var_c21cefdb0d231840 = 3000;
  self.var_1db1f2ef9c7f9036 = randomintrange(400, 600);
  self.var_aaf12cbad4692c1b = randomintrange(250, 500);
  self.var_47627bac27bc94ff = self.var_aaf12cbad4692c1b + 100;
  self.var_e5d5b423587e876 = 50;
  self.var_bd7dc728ded0f3d = self.var_aaf12cbad4692c1b - 200;
  self.var_de04c2fb38eec74a = 1;
  self.var_1f8b3b00067dec6c = 40;
  self.var_d4b1e70a1931ada9 = 128;
  utility::set_movement_speed(40);
  self aisettargetspeed(40);
  self.var_3914bff7867d9adc = 1;
  self.var_2a0169739aae22f4 = 1;
  self.turnthreshold = 60;
  self.disablereload = 1;
  self.runngun = 1;
  self.var_376245277a92fde3 = -1;
  self.var_4fb7740c7ac5d31d = 0.35;
  self.disabledropfromcombat = 1;
  self allowvehiclepredictiveragdoll(0);
  self enabletraversals(0);
  self.dontmeleeme = 1;
  self.dontsyncmelee = 1;
  self.meleechargedistvsplayer = 200;
  self.meleechargedist = 200;
  self.meleebashmaxdistsq = squared(110);
  self.minpaindamage = 1;
  self.var_2ffc71aa3aa17005 = 500;
  self.var_cf5b234b05d52123 = 30;

  if(self.var_e404556cbd0d36fd) {
    self.var_5ee871ef271a9323 = self.var_e404556cbd0d36fd;
  }

  self.var_e404556cbd0d36fd = &function_8f6d340ee3e19bb4;
  self.var_2e7cd1e5b6deabc7 = 0;
  self function_74b305f055e8341d("metal_thick");
  utility::registersharedfunc(#"ai_juggerbot", #"hack", &hack);
  namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(self, &function_6370ac38d5ee2ad8);
  callback::add(#"stun", &function_ccaf44938e18a6c0);
  utility::ent_flag_wait("stealth_enabled");
  self setstealthstate("combat");
}

function private function_8f6d340ee3e19bb4(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  var_bbc233d318bfc401 = idamage;

  if(self.var_5ee871ef271a9323) {
    var_bbc233d318bfc401 = [[self.var_5ee871ef271a9323]](einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon);
  }

  var_d0d96cbefa22f420 = self.health - var_bbc233d318bfc401;
  healthpercent = var_d0d96cbefa22f420 / self.maxhealth;

  if(healthpercent <= 0.6) {
    utility::function_32b24db3127bff40("body_damage", "medium");
  } else if(healthpercent <= 0.9) {
    utility::function_32b24db3127bff40("body_damage", "light");
  } else {
    utility::function_32b24db3127bff40("body_damage", "off");
  }

  return var_bbc233d318bfc401;
}

function private on_ai_init(params) {
  utility::ent_flag_wait("stealth_enabled");
  self setstealthstate("combat");
}

function private function_805562c8447d2538(params) {
  function_2a2327927ea865f6();
  thread function_3de664989ca7e955(self.body);
}

function private function_3de664989ca7e955(corpseent) {
  wait 3;

  if(corpseent) {
    corpseent delete();
  }
}

function function_ae085e23156d66c9(taskid) {
  callback::add("on_first_ai_init", &function_df044c5a3657555);
  callback::add(#"on_ai_killed", &function_805562c8447d2538);
  return anim.success;
}

function function_f203f03bbc0ad3b5(taskid) {
  return anim.success;
}

function JuggerbotCombatSelector(taskid) {
  if(self.var_b65c21b6930b6109) {
    return "";
  }

  if(self.enemy && self seerecently(self.enemy, 5000)) {
    closestpoint = self getclosestreachablepointonnavmesh(self.enemy.origin);

    if(distance2dsquared(closestpoint, self.enemy.origin) > 4096) {
      return "JuggerbotCombatCantReach";
    }

    utility::set_movement_speed(40);
    return "JuggerbotCombatPursue";
  }

  return "JuggerbotCombatWander";
}

function JuggerbotCombatWander(taskid) {
  if(!self.var_c9f5d65422b3b451 || self.var_c9f5d65422b3b451 < gettime()) {
    goal_pos = getrandomnavpoint(self.origin, 500);

    if(goal_pos) {
      utility::set_movement_speed(40);
      self setbtgoalpos(1, goal_pos);
      self setbtgoalRadius(1, 32);
    }

    self.var_c9f5d65422b3b451 = gettime() + 10000;
  }

  return anim.success;
}

function JuggerbotCombatCantReach(taskid) {
  var_1352276d948d52ca = 0;

  if(self.lastenemypos) {
    var_1352276d948d52ca = distance2dsquared(self.enemy.origin, self.lastenemypos);
  }

  if(!self.var_c9f5d65422b3b451 || self.var_c9f5d65422b3b451 < gettime() || var_1352276d948d52ca > 10000) {
    tacpoint = function_5a577f4e6e89a130(self.enemy.origin, self.origin, 200, 2000, 1000);

    if(tacpoint) {
      utility::set_movement_speed(40);
      var_fbb0440a8bb765ad = self function_c0c45783d07df34c(tacpoint.groundpos);
      goalpos = getclosestpointonnavmesh(var_fbb0440a8bb765ad);
      self setbtgoalpos(1, goalpos);
      self setbtgoalRadius(1, 32);
      self.lastenemypos = self.enemy.origin;
      self.var_c9f5d65422b3b451 = gettime() + 10000;
    }
  }

  return anim.success;
}

function private function_2a2327927ea865f6() {
  var_46063ece3767f60b = self.origin;
  var_3b1f1c5413269a8d = function_709a16da4823c25d();
  var_b5cfbcc86057839e = var_3b1f1c5413269a8d.basesettings;

  if(!var_b5cfbcc86057839e || !var_b5cfbcc86057839e.var_f26740d0b3bcb0f) {
    return;
  }

  shellshockradius = var_b5cfbcc86057839e.shellshockradius ?? 600;
  var_4c7589c6d41d81db = var_b5cfbcc86057839e.var_4c7589c6d41d81db ?? 50;
  var_c99c994756510ead = var_b5cfbcc86057839e.var_c99c994756510ead ?? 50;
  self radiusdamage(var_46063ece3767f60b, shellshockradius, var_c99c994756510ead, var_4c7589c6d41d81db);
}

function private function_709a16da4823c25d() {
  aitypescriptbundle = getaitypescriptbundle(self.classname);
  aisettingsbundle = getscriptbundle("aisettingsbundle:" + aitypescriptbundle.aisettingsbundle);

  if(!aisettingsbundle.var_c72b569453167cda) {
    return;
  }

  var_a7504a3b26becde1 = getscriptbundle(aisettingsbundle.var_c72b569453167cda);
  return var_a7504a3b26becde1;
}

function private hack(hackeffect, attacker) {
  hackduration = 5000;

  if(isnumber(hackeffect.hackduration)) {
    hackduration = int(hackeffect.hackduration);
  }

  thread stun(hackduration, 1);
}

function private stun(var_772501ce9a0c24da, var_59eff6329b71da12) {
  self endon(#"death_or_disconnect");
  self.var_b98e9791f01fb72d = 1;
  self.stunduration = int(var_772501ce9a0c24da);
  self dodamage(var_59eff6329b71da12, self.origin);
  utility::function_32b24db3127bff40(#"emp", #"on");
  self.stunduration = 0;
  utility::waittill_notify_or_timeout("cancel_stun", var_772501ce9a0c24da * 0.001);
  utility::function_32b24db3127bff40(#"emp", #"off");
}

function private function_6370ac38d5ee2ad8(data) {
  var_772501ce9a0c24da = randomintrange(3000, 5000);
  thread stun(var_772501ce9a0c24da, data.damage);
}

function private function_ccaf44938e18a6c0(params) {
  var_772501ce9a0c24da = params.duration;

  if(params.var_c27a2418f1d8f32d) {
    var_772501ce9a0c24da *= 1000;
  }

  thread stun(var_772501ce9a0c24da, 1);
}