/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_73b5bd3338b6bce4.gsc
**********************************************/

#using script_3c8ea7f78632414c;
#using scripts\asm\asm;
#using scripts\asm\asm_mp;
#using scripts\asm\shared\mp\utility;
#using scripts\common\values;

#namespace namespace_488984dcc21b0ec;

function function_9768d85234d3f859(taskid, var_40829265aee4392d) {
  target = function_714dea0ed72097c5();

  if(target) {
    self.revivetarget = target;
    return 5;
  }

  return 0;
}

function AllyGuildBot_Revive(taskid) {
  target = self.currenttarget;

  if(function_9d4c98c8e1cd476c(target)) {
    thread function_74c413f06734e0e8(target);
  }

  return anim.failure;
}

function setup() {
  animindex = asm::asm_lookupanimfromalias("animscripted", "revive_other");
  xanim = asm::asm_getxanim("animscripted", animindex);
  self.var_4cd26d897a2b876a = getanimlength(xanim) * 1000;
}

function private function_714dea0ed72097c5() {
  self.owner endon(#"death_or_disconnect");
  player = self.owner;
  playerteam = player.team;
  playersquadindex = player.sessionsquadid;
  squadmembers = level.squaddata[playerteam][playersquadindex].players;
  range_squared = squared(self.distances["revive_range"]);

  foreach(member in squadmembers) {
    if(distancesquared(self.origin, member.origin) > range_squared) {
      continue;
    }

    if(member.inlaststand && (!member.beingrevived || member.beingrevived && member.reviver == self)) {
      return member;
    }
  }
}

function private function_235f5c156692844f(target) {
  targetangles = vectortoangles(target getEye() - self getEye());
  targetangles = (function_63a2ef74ebcc6413(targetangles[0]), targetangles[1], targetangles[2]);
  anglediff = absangleclamp180(self.angles[1] - targetangles[1]);

  if(anglediff > 10) {
    self motionwarp(self.origin, targetangles, 500);
    wait 0.5;
  }
}

function private function_74c413f06734e0e8(target) {
  self notify(#"hash_82742c2482b9ae34");
  self endon(#"hash_82742c2482b9ae34");
  self endon(#"death");
  target endon(#"death");
  success = function_9b750085e58da8ec(target);

  if(success) {
    target waittill(#"hash_f5e26f43de27a937");
    score_event = target == self.owner ? self.var_62eb9a798fdb4b6c : self.var_1a5070ee6c87d726;
    self.owner points::doscoreevent(score_event);
  }

  function_c8dc19470b7e65b6();
}

function private function_9b750085e58da8ec(target) {
  self.var_a7101364b6021fc8 = 1;
  val::set("ally_guild_bot_revive", "script_pushable", 0);
  val::set("ally_guild_bot_revive", "script_pushable_by_ai", 0);
  val::set("ally_guild_bot_revive", "toggle_remote_revive", 1);
  function_235f5c156692844f(target);

  if(!target.laststandreviveent || target.beingrevived) {
    return false;
  }

  self.var_a79a3caca4ed8bd2 = 1;
  target.laststandreviveent notify(#"trigger", self);
  thread play_scripted_anim("revive_other");
  self setscriptablepartstate("revive", "on");
  return true;
}

function play_scripted_anim(aliasname) {
  self notify(#"hash_7e8ec55d4089bb1e");
  self endon(#"hash_7e8ec55d4089bb1e");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_bc3ca7f4d458ff42");
  self.var_530565df45250d79 = 1;
  asm_mp::asm_setanimScripted();
  animindex = asm::asm_lookupanimfromalias("animscripted", aliasname);
  xanim = asm::asm_getxanim("animscripted", animindex);
  animlength = getanimlength(xanim);
  self aisetanim("animscripted", animindex);
  wait animlength;
  self notify(#"hash_5397390458c46883");
  function_4d732b0c87bec23e();
}

function function_4d732b0c87bec23e() {
  utility::animscripted_clear();
  self.var_530565df45250d79 = 0;
  self notify(#"hash_bc3ca7f4d458ff42");
}

function private function_c8dc19470b7e65b6() {
  function_4d732b0c87bec23e();
  val::reset("ally_guild_bot_revive");
  self.var_a79a3caca4ed8bd2 = undefined;
  self.var_a7101364b6021fc8 = undefined;
  self.ignoreall = 0;
  self.currenttarget = undefined;
  self.var_37fde8ee38ad094a = undefined;
  self.revivetarget = undefined;
  self notify(#"hash_cdbab395271e83a6");
}

function function_9d4c98c8e1cd476c(target) {
  if(!self.var_a664be1845232ab1) {
    return false;
  }

  if(self.var_a7101364b6021fc8) {
    return false;
  }

  if(!target.laststandreviveent) {
    return false;
  }

  if(target.beingrevived) {
    return false;
  }

  return true;
}