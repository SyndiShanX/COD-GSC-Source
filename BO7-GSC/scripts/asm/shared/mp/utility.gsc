/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\shared\mp\utility.gsc
*********************************************/

#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\asm\asm_mp;
#using scripts\asm\shared\utility;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace utility;

function dotraversal() {
  self endon(#"killanimscript");
  startnode = self getnegotiationstartnode();
  animscript = startnode.animscript;
  self notify(#"traverse_begin", animscript, startnode);
  self waittill(#"traverse_end");
}

function chooseanimwithoverride(asmname, statename, params) {
  return false;
}

function loopanimfortime(asmname, statename, params) {
  self endon(statename + "_finished");
  self endon(#"terminate_ai_threads");
  endevent = "loop_end";
  t = 2;

  if(isarray(params)) {
    if(params.size > 0) {
      t = params[0];
    }

    if(params.size > 1) {
      endevent = params[1];
    }
  } else {
    t = params;
  }

  thread asm::function_b7619cbe4e9abaf4(asmname, statename, 1);
  wait t;
  asm::asm_fireevent(asmname, endevent);
}

function waitforpathchange(asmname, statename) {
  self endon(statename + "_finished");
  self waittill(#"path_set");
  var_34b0780305cea66e = self.lookaheaddir * self.lookaheaddist;
  turnparams = [0, var_34b0780305cea66e, 0, self.origin, self.lookaheaddist];
  asm::asm_fireevent(asmname, "sharp_turn", turnparams);
  thread waitforpathchange(asmname, statename);
}

function playmoveloop_mp(asmname, statename, params) {
  thread waitforpathchange(asmname, statename);
  rate = 1;

  if(isDefined(self.asm.moveplaybackrate)) {
    rate = self.asm.moveplaybackrate;
  } else if(isDefined(self.moveplaybackrate)) {
    rate = self.moveplaybackrate;
  }

  asm::function_b7619cbe4e9abaf4(asmname, statename, rate);
}

function isfacingenemy(mindot = 0.5) {
  forward = anglesToForward(self.angles);
  dirtoenemy = vectorNormalize(self.enemy.origin - self.origin);
  dot = vectordot(forward, dirtoenemy);

  if(dot < mindot) {
    return false;
  }

  return true;
}

function isweaponfacingenemy() {
  if(isaimedataimtarget()) {
    return true;
  }

  return false;
}

function wantstocrouch() {
  if(asm_bb::bb_getrequestedstance() == "crouch") {
    return true;
  }

  return false;
}

function function_660c1030425af7e0(shootfrompos) {
  if(!self._blackboard.shootparams_valid) {
    return;
  }

  if(isDefined(self._blackboard.shootparams_ent)) {
    return self._blackboard.shootparams_ent getshootatpos();
  }

  if(isDefined(self._blackboard.shootparams_pos)) {
    return self._blackboard.shootparams_pos;
  }

  if(isDefined(self.enemy)) {
    return self.enemy getshootatpos();
  }
}

function isaimedataimtarget() {
  if(!isDefined(self._blackboard.shootparams_pos) && !isDefined(self._blackboard.shootparams_ent)) {
    return true;
  }

  weaponangles = self getmuzzleangle();
  shootfrompos = self getshootfrompos();
  shootpos = function_660c1030425af7e0(shootfrompos);

  if(!isDefined(shootpos)) {
    return false;
  }

  var_6f812cb8547abe64 = vectortoangles(shootpos - shootfrompos);
  absyawdiff = absangleclamp180(weaponangles[1] - var_6f812cb8547abe64[1]);

  if(absyawdiff > anim.aimyawdifffartolerance) {
    if(distancesquared(self getEye(), shootpos) > anim.aimyawdiffclosedistsq || absyawdiff > anim.aimyawdiffclosetolerance) {}
  }

  aimpitchdifftolerance = getaimpitchdifftolerance();
  return absangleclamp180(weaponangles[0] - var_6f812cb8547abe64[0]) <= aimpitchdifftolerance;
}

function getaimpitchdifftolerance() {
  var_7237854e3be197ca = self.aimpitchdifftolerance;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return anim.aimpitchdifftolerance;
}

function delayslowmotion(delay, start, end, time) {}

function delaymodifybasefov(delay, fov, time) {}

function animscriptmp(archetype, statename, aliasname, loop, playbackrate, customendon, scriptednode, tag) {
  if(isDefined(customendon)) {
    thread animscriptmp_watchcancel(customendon);
  }

  if(loop) {
    thread animscriptmp_loop_internal(archetype, statename, aliasname, playbackrate, scriptednode, tag);
    return;
  }

  thread animscriptmp_single_internal(archetype, statename, aliasname, playbackrate, scriptednode, tag);
}

function cancelanimscriptmp() {
  if(!asm_bb::bb_isanimScripted()) {
    return 0;
  }

  cancelanimscriptmp_internal();
  self notify(#"cancelanimscriptmp");
}

function animscriptmp_watchcancel(customendon) {
  self endon(#"animscriptmp_complete");
  self endon(#"death");
  self endon(#"cancelanimscriptmp");
  self waittill(customendon);
  cancelanimscriptmp();
}

function animscriptmp_single_internal(archetype, statename, aliasname, playbackrate, scriptnode, tag) {
  animscriptmp_internal(archetype, statename, aliasname, playbackrate, scriptnode, tag);
  var_7c1c6605ddd0f7dd = playbackrate == 0;

  if(!var_7c1c6605ddd0f7dd && isalive(self)) {
    cancelanimscriptmp_internal();
    self notify(#"animscriptmp_complete");
    self notify(#"single anim", "end");
    self notify(#"looping anim", "end");
  }
}

function animscriptmp_loop_internal(archetype, statename, aliasname, playbackrate, scriptnode, tag) {
  self endon(#"cancelanimscriptmp");
  self endon(#"death");

  while(true) {
    animscriptmp_internal(archetype, statename, aliasname, playbackrate, scriptnode, tag);
  }
}

function private function_60823a6b47e24e37(xanim, scriptnode, tag, animindex) {
  if(isDefined(tag)) {
    assert(isent(scriptnode));
    startpos = scriptnode gettagorigin(tag);
    startangles = scriptnode gettagangles(tag);
  } else {
    startpos = scriptnode.origin;
    startangles = scriptnode.angles;
  }

  animstartpos = getstartorigin(startpos, startangles, xanim);
  animstartangles = getstartangles(startpos, startangles, xanim);
  self dontinterpolate();
  self forceteleport(animstartpos, animstartangles, 9999999, 0);
}

function animscriptmp_internal(archetype, statename, aliasname, playbackrate, scriptnode, tag) {
  self endon(#"cancelanimscriptmp");
  self endon(#"death");

  if(!isDefined(playbackrate)) {
    playbackrate = 1;
  }

  self setoverridearchetype("animscript", archetype, 1);
  asm_mp::asm_setanimScripted();
  animindex = archetypegetrandomalias(archetype, statename, aliasname);
  xanim = animsetgetanimfromindex(archetype, statename, animindex);

  if(isDefined(scriptnode)) {
    function_60823a6b47e24e37(xanim, scriptnode, tag, animindex);
  }

  self aisetanim(statename, animindex, playbackrate);
  self aisetanimrate(statename, animindex, playbackrate);
  animlength = getanimlength(xanim);
  self.scripted_mode = 1;
  self.ignoreall = 1;

  if(playbackrate > 0) {
    wait animlength / playbackrate;
  }
}

function cancelanimscriptmp_internal() {
  asm_bb::bb_clearanimScripted();
  self scriptedanimfinished();
  self clearoverridearchetype("animscript", 0, 0);
  self.scripted_mode = 0;
  self.ignoreall = 0;
}

function animscripted_single(aliasname, var_9de4895ec11417b8, statename) {
  assert(isalive(self), "<dev string:x24>");

  if(!isalive(self)) {
    return;
  }

  asm_mp::asm_setanimScripted();

  if(!isDefined(statename)) {
    statename = "animscripted";
  }

  animindex = asm::asm_lookupanimfromalias(statename, aliasname);
  self aisetanim(statename, animindex);

  if(!isDefined(var_9de4895ec11417b8)) {
    var_9de4895ec11417b8 = 0;
  }

  if(!var_9de4895ec11417b8) {
    xanim = asm::asm_getxanim(statename, animindex);

    if(isDefined(xanim)) {
      animlength = getanimlength(xanim);
      wait animlength;
    }
  }
}

function function_23897f21c825d2aa(aliasname, statename) {
  assert(isalive(self), "<dev string:x54>");

  if(!isalive(self)) {
    return;
  }

  asm_mp::asm_setanimScripted();

  if(!isDefined(statename)) {
    statename = "animscripted";
  }

  animindex = asm::asm_lookupanimfromalias(statename, aliasname);
  self aisetanim(statename, animindex, 0);
}

function animscripted_single_earlyend(aliasname, time) {
  assert(isalive(self), "<dev string:x89>");

  if(!isalive(self)) {
    return;
  }

  assert(time > 0);
  asm_mp::asm_setanimScripted();
  animindex = asm::asm_lookupanimfromalias("animscripted", aliasname);
  self aisetanim("animscripted", animindex);
  xanim = asm::asm_getxanim("animscripted", animindex);
  animlength = getanimlength(xanim);

  if(time < animlength) {
    wait animlength - time;
  }
}

function animscripted_loop(aliasname) {
  self endon(#"death");
  assert(isalive(self), "<dev string:xc2>");

  if(!isalive(self)) {
    return;
  }

  asm_mp::asm_setanimScripted();
  animindex = asm::asm_lookupanimfromalias("animscripted", aliasname);
  xanim = asm::asm_getxanim("animscripted", animindex);
  animlength = getanimlength(xanim);

  if(animlength < 0.05) {
    animlength = 0.05;
  }

  while(true) {
    self aisetanim("animscripted", animindex);
    wait animlength;
  }
}

function animscripted_loop_earlyend(aliasname, time) {
  assert(isalive(self), "<dev string:xf0>");

  if(!isalive(self)) {
    return;
  }

  asm_mp::asm_setanimScripted();
  animindex = asm::asm_lookupanimfromalias("animscripted", aliasname);
  xanim = asm::asm_getxanim("animscripted", animindex);
  animlength = getanimlength(xanim);

  if(time < animlength) {
    animlength -= time;
  }

  if(animlength < 0.05) {
    animlength = 0.05;
  }

  while(true) {
    self aisetanim("animscripted", animindex);
    wait animlength;
  }
}

function animscripted_loop_for_time(aliasname, time) {
  assert(time > 0);
  assert(isalive(self), "<dev string:x127>");

  if(!isalive(self)) {
    return;
  }

  asm_mp::asm_setanimScripted();
  animindex = asm::asm_lookupanimfromalias("animscripted", aliasname);
  xanim = asm::asm_getxanim("animscripted", animindex);
  animlength = getanimlength(xanim);

  if(animlength < 0.05) {
    animlength = 0.05;
  }

  timeremaining = time;

  while(timeremaining >= 0) {
    self aisetanim("animscripted", animindex);
    wait animlength;
    timeremaining -= animlength;
  }
}

function animscripted_loop_n_times(aliasname, numloops) {
  assert(numloops);
  assert(isalive(self), "<dev string:x15e>");

  if(!isalive(self)) {
    return;
  }

  asm_mp::asm_setanimScripted();
  animindex = asm::asm_lookupanimfromalias("animscripted", aliasname);
  xanim = asm::asm_getxanim("animscripted", animindex);
  animlength = getanimlength(xanim);

  if(animlength < 0.05) {
    animlength = 0.05;
  }

  while(numloops > 0) {
    self aisetanim("animscripted", animindex);
    wait animlength;
    numloops--;
  }
}

function animscripted_loop_relative(aliasname, ent, tag) {
  self endon(#"death");
  assert(isDefined(ent));
  assert(isalive(self), "<dev string:x15e>");

  if(!isalive(self)) {
    return;
  }

  asm_mp::asm_setanimScripted();
  animindex = asm::asm_lookupanimfromalias("animscripted", aliasname);
  xanim = asm::asm_getxanim("animscripted", animindex);
  function_60823a6b47e24e37(xanim, ent, tag, animindex);

  while(true) {
    if(!self._blackboard.animscriptedactive) {
      return;
    }

    self aisetanim("animscripted", animindex);
    animlength = getanimlength(xanim);
    wait animlength;
  }
}

function animscripted_single_relative(aliasname, ent, tag, var_9de4895ec11417b8, statename) {
  assert(isDefined(ent));
  assert(isalive(self), "<dev string:x194>");

  if(!isalive(self)) {
    return;
  }

  if(!isDefined(statename)) {
    statename = "animscripted";
  }

  asm_mp::asm_setanimScripted();
  animindex = asm::asm_lookupanimfromalias(statename, aliasname);
  xanim = asm::asm_getxanim(statename, animindex);
  function_60823a6b47e24e37(xanim, ent, tag, animindex);
  self aisetanim(statename, animindex);

  if(!isDefined(var_9de4895ec11417b8)) {
    var_9de4895ec11417b8 = 0;
  }

  if(!var_9de4895ec11417b8) {
    animlength = getanimlength(xanim);
    wait animlength;
  }
}

function animscripted_single_arrive_at(aliasname, pos, angles, var_9de4895ec11417b8) {
  assert(isalive(self), "<dev string:x1cd>");

  if(!isalive(self)) {
    return;
  }

  asm_mp::asm_setanimScripted();
  animindex = asm::asm_lookupanimfromalias("animscripted", aliasname);
  xanim = asm::asm_getxanim("animscripted", animindex);
  animdelta = getmovedelta(xanim);
  animangles = getangledelta3d(xanim);
  startangles = combineangles(angles, invertangles(animangles));
  startpos = pos - rotatevector(animdelta, startangles);
  self dontinterpolate();
  self forceteleport(startpos, startangles, 9999999, 0);
  self aisetanim("animscripted", animindex);

  if(!isDefined(var_9de4895ec11417b8)) {
    var_9de4895ec11417b8 = 0;
  }

  if(!var_9de4895ec11417b8) {
    animlength = getanimlength(xanim);
    wait animlength;
  }
}

function animscripted_clear() {
  asm_bb::bb_clearanimScripted();
  self scriptedanimfinished();
}

function function_4c656524ecb504d6(anime) {
  if(!(isDefined(self.animname) && isDefined(level.scr_anim[self.animname][anime]))) {
    return false;
  }

  return true;
}

function animscriptedagent(anime, anim_string, org, animangles, anim_flag, dont_clear) {
  self endon(#"death");

  if(isstring(anim_flag)) {
    ent_flag_set(anim_flag);
  }

  aliasname = level.scr_anim[self.animname][anime];
  assert(isDefined(aliasname), "<dev string:x207>" + (anime ?? "<dev string:x21e>") + "<dev string:x228>" + (self.animname ?? "<dev string:x21e>") + "<dev string:x23a>");

  if(isanimation(aliasname)) {
    aliasname = getanimname(aliasname);
  }

  callback_name = anime + "_animscripted";
  callback::callback(callback_name, {
    #aliasname: aliasname
  });

  if(isDefined(org)) {
    anim_node = spawnStruct();
    anim_node.origin = org;
    anim_node.angles = animangles;
    animscripted_single_relative(aliasname, anim_node);
  } else {
    animscripted_single(aliasname);
  }

  self notify(anim_string, "end");

  if(dont_clear) {
    return;
  }

  if(!ent_flag("scene_active")) {
    animscripted_clear();
  }

  if(isstring(anim_flag)) {
    ent_flag_clear(anim_flag);
  }
}

function function_80505911b6822d3(anime) {
  spawn_anim = asm::asm_lookupanimfromalias("animscripted", level.scr_anim[self.animname][anime]);
  spawn_xanim = animsetgetanimfromindex(function_18bf04f16702b9b2(), "animscripted", spawn_anim);
  spawn_anim_delta = getmovedelta(spawn_xanim, 0, 1);
  return spawn_anim_delta;
}

function function_f59c00aad3d87ab9(anime) {
  spawn_anim = asm::asm_lookupanimfromalias("animscripted", level.scr_anim[self.animname][anime]);
  spawn_xanim = animsetgetanimfromindex(function_18bf04f16702b9b2(), "animscripted", spawn_anim);
  spawn_anim_delta = getangledelta(spawn_xanim, 0, 1);
  return spawn_anim_delta;
}

function ai_anim_first_frame(animation, animname) {
  level_archetype = "agent_scripted_" + getDvar(@ "g_mapname");
  aliasname = getanimname(animation);

  if(archetypeassetloaded(level_archetype)) {
    thread animscriptmp(level_archetype, "animscripted", aliasname, undefined, 0);
    return;
  }

  statename = "animscripted";
  thread function_23897f21c825d2aa(aliasname, statename);
}