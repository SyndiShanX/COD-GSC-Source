/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_e92a9717969a5cd.gsc
*********************************************/

#using script_ac28d65e8605696;
#using scripts\asm\asm;
#using scripts\asm\asm_mp;
#using scripts\asm\shared\mp\utility;
#using scripts\asm\shared\utility;
#using scripts\asm\soldier\traverse;
#using scripts\asm\traverse;
#using scripts\common\callbacks;
#using scripts\common\cap;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_a68527531b15d998;

function private autoexec __init__system__() {
  system::register(#"hash_bea2496c6d248d33", undefined, undefined, &post_main);
}

function post_main() {
  callback::get_template("europa") callback::add("on_ai_init", &function_6e5a39315ec6971d);
}

function function_6e5a39315ec6971d(params) {
  europa = self;

  if(!isDefined(europa.var_a68527531b15d998)) {
    europa.var_a68527531b15d998 = spawnStruct();
  }

  if(!isDefined(europa.var_5e505729e7585103)) {
    europa.var_5e505729e7585103 = &traverse::function_b1f841aaaec3f50b;
  }

  europa traverse::function_a6072a7a16075b70("PlayTraverseAnim_External", &function_7b77a3826bb34763);
  europa traverse::function_a6072a7a16075b70("ChooseTraverseAnim_External", &function_9123d4c7a5dddf4);
}

function function_b96a740c364e59bb(asmname, statename, params) {
  europa::function_3f8e1b20262dddee();

  if(!isDefined(self.var_a68527531b15d998)) {
    self.var_a68527531b15d998 = spawnStruct();
  }

  if(!isDefined(self getaiblackboarddynamic("europa_activated"))) {
    self function_786bb6aa1b76c7ee("europa_activated", 0);
  }
}

function function_8ef7f26d30441b7d(asmname, statename, params) {
  europa::function_3f8e1b20262dddee();
  function_8139c689ec307f5d();
}

function function_707267bb6f15af3d(asmname, statename, params) {
  if(isDefined(params)) {
    alias = params;
  } else {
    archetype = self.animsetname;
    aliases = archetypegetaliases(archetype, statename);

    if(isDefined(aliases)) {
      alias = aliases[randomint(aliases.size)];
    }
  }

  if(isDefined(alias)) {
    animation = function_19684e1d61f7748d(statename, alias);
  }

  if(!isDefined(animation)) {
    if(statename == "loop") {
      function_6bcab73c78e9c7f9("exit_loop", asmname);
    } else {
      function_6bcab73c78e9c7f9("end", asmname);
    }
  }

  return animation;
}

function function_11f9ed2df87bde1e(asmname, statename, params) {
  targetname = function_fad102aba3397812(params);
  angle = 0;

  if(isDefined(targetname)) {
    target = europa::function_b8c0ff578e3412(targetname);

    if(isDefined(target.angles)) {
      angle = angleclamp180(target.angles[1] - self.angles[1]);
    }
  }

  alias = asm::yawdiffto2468(angle);
  turnanim = function_19684e1d61f7748d(statename, alias);

  if(!isDefined(turnanim)) {
    function_6bcab73c78e9c7f9("end", asmname);
  }

  return turnanim;
}

function function_bf37b5ac7e21ab0e(asmname, statename, params) {
  targetname = function_fad102aba3397812(params);

  if(isDefined(targetname)) {
    target = europa::function_b8c0ff578e3412(targetname);
  }

  thread function_c9ff50806339cd21(asmname, statename, target, 1, 0.2);
}

function function_7b77a3826bb34763(asmname, statename, params) {
  if(self.var_9d40c8bd8f7a879.var_213a703686d12d7a && self.var_9d40c8bd8f7a879.traversetype != statename) {
    asm::asm_setstate(self.var_9d40c8bd8f7a879.traversetype);
    return;
  }

  traverse::playtraverseanim_scaled(asmname, statename, params);
}

function function_9123d4c7a5dddf4(asmname, statename, params) {
  if(self.var_15c6e27c1acff47e == "nodeless" || self.var_15c6e27c1acff47e == "linkless") {
    assert(isDefined(self.var_9d40c8bd8f7a879), "<dev string:x24>");
    endpos = self.var_9d40c8bd8f7a879.endpos;
    thread function_1488a5eed89265d5(endpos, 0.5);
  }

  return function_19684e1d61f7748d(statename, "default");
}

function function_1488a5eed89265d5(pos, time) {
  mover = spawn("script_model", self.origin);
  mover.angles = self.angles;
  self linkTo(mover);
  mover moveTo(pos, time);

  if(time > 0) {
    utility::waittill_notify_or_timeout_return("death", time);
  }

  if(isDefined(self)) {
    self unlink();
  }

  mover delete();
}

function function_20a9b458c7b23fbd(asmname, params) {
  targetname = function_fad102aba3397812(params);

  if(isDefined(targetname)) {
    target = europa::function_b8c0ff578e3412(targetname);
    movetype = self getaiblackboarddynamic("move_to_type");

    if(isDefined(target) && movetype == "none") {
      distancesq = distancesquared(target.origin, self.origin);
      var_5c5eb730d5ff1a7e = self.aisettings.var_b76e214e68c0b349.var_5c5eb730d5ff1a7e ?? 0;

      if(var_5c5eb730d5ff1a7e > 0 && distancesq > squared(var_5c5eb730d5ff1a7e)) {
        thread europa::function_1799fcdfd63d83a9(target);
        self function_786bb6aa1b76c7ee("move_to_type", "fly");
        return;
      }

      self function_786bb6aa1b76c7ee("move_to_type", "walk");
    }
  }
}

function function_3e296dcc79559c8b(asmname, params) {
  thread function_69dabbedb72b15af(asmname, params);
}

function function_69dabbedb72b15af(asmname, targetname) {
  level endon(#"game_ended");
  self endon(#"death");
  var_7324567888aaad3a = (-20.926, 0.758, 3945.67);
  var_35c8e34b73029c15 = (0, 0, 2723.44);
  var_e75333e66cc7f5f9 = 3;

  while(true) {
    waitframe();
    target = europa::function_b8c0ff578e3412(targetname);

    if(isDefined(target)) {
      var_4b02c2cb06ba4a9 = self getaiblackboarddynamic("return_to_chair");
      offset = var_4b02c2cb06ba4a9 ? var_7324567888aaad3a : var_35c8e34b73029c15;
      targetpos = target.origin + offset;
      mover = spawn("script_model", self.origin);
      self linkTo(mover);
      mover moveTo(targetpos, var_e75333e66cc7f5f9);
      wait var_e75333e66cc7f5f9;
      self unlink();
      mover delete();
      self forceteleport(targetpos, target.angles, 9999999, 0);
      function_6bcab73c78e9c7f9("exit_loop", asmname);
      break;
    }
  }
}

function function_4d5821788faf3e7b(asmname, params) {
  self function_786bb6aa1b76c7ee("return_to_chair", 0);
  europa::function_6b94112594b72bf4(1);
  self notify(#"hash_46be2957b8bf5782");
}

function private function_fad102aba3397812(param, index) {
  if(isstring(param)) {
    return param;
  }

  if(isarray(param) && param.size > 0) {
    return param[index];
  }
}

function function_19684e1d61f7748d(statename, alias) {
  arcname = utility::function_18bf04f16702b9b2();
  assert(isDefined(arcname), "<dev string:x74>");
  animresult = archetypegetrandomalias(arcname, statename, alias);

  if(!isDefined(animresult)) {
    return;
  }

  return animresult;
}

function function_c9ff50806339cd21(asmname, statename, targetnode, animrate = 1, blendtime) {
  animid = self asmgetanim(asmname, statename);
  xanim = asm::asm_getxanim(statename, animid);

  if(isDefined(xanim)) {
    if(isDefined(targetnode.origin) && isDefined(targetnode.angles)) {
      animstartpos = getstartorigin(targetnode.origin, targetnode.angles, xanim);
      animstartangles = getstartangles(targetnode.origin, targetnode.angles, xanim);
      self forceteleport(animstartpos, animstartangles, 9999999, 0);
    }

    self aisetanim(statename, animid, animrate);
    self aisetanimrate(statename, animid, animrate);
    animlength = getanimlength(xanim);

    if(animlength > 0) {
      wait animlength;
    }
  }

  function_6bcab73c78e9c7f9("end", asmname);
}

function is_playing(asmname) {
  if(!self.var_a68527531b15d998.playing) {
    return false;
  }

  if(asmname) {
    return (function_972cfe27021b9096() == asmname);
  }

  return true;
}

function function_972cfe27021b9096() {
  return self.asmname;
}

function function_61ef70c09bb251e6() {
  asm = function_972cfe27021b9096();

  if(!isDefined(asm) || asm == "") {
    return "";
  }

  return asm::asm_getcurrentstate(function_972cfe27021b9096());
}

function function_2bc66fee84f67ab3(var_241f30e1c32634e1, var_427b2d8d9c418ebc) {
  europa::function_3f8e1b20262dddee();
  ret = cap::cap_start(var_241f30e1c32634e1, var_427b2d8d9c418ebc);

  if(ret) {
    self.var_a68527531b15d998.playing = 1;
    thread function_4618a3489fdaf18b();
  }

  if(getdvarint(@ "hash_79b53dd725bbd5dd")) {
    logstring("<dev string:x98>" + var_427b2d8d9c418ebc);
  }

  return ret;
}

function function_8139c689ec307f5d() {
  cap::cap_exit();
  self animmode("normal");

  if(getdvarint(@ "hash_79b53dd725bbd5dd")) {
    logstring("<dev string:xab>");
  }
}

function function_8f949c842782e6ff(timeout) {
  level endon(#"game_ended");
  self endon(#"death");
  var_7165e51a584232d6 = gettime() + timeout * 1000;

  while(is_playing()) {
    wait 0.1;

    if(gettime() > var_7165e51a584232d6) {
      function_8139c689ec307f5d();
      waitframe();
    }
  }
}

function function_6bcab73c78e9c7f9(event, asmname) {
  if(is_playing()) {
    if(!isDefined(asmname)) {
      asmname = function_972cfe27021b9096();
    }

    asm::asm_fireevent(asmname, event);

    if(getdvarint(@ "hash_79b53dd725bbd5dd")) {
      logstring("<dev string:xbd>" + asmname + "<dev string:xd2>" + event);
    }

    return;
  }

  if(getdvarint(@ "hash_79b53dd725bbd5dd")) {
    assert(0, "<dev string:xd5>");
  }
}

function private function_4618a3489fdaf18b() {
  self endon(#"death");
  self waittill(#"cap_exit_completed");

  if(self function_51631ea7d587647d()) {
    assertmsg("<dev string:x103>" + function_972cfe27021b9096());
    function_8139c689ec307f5d();
  }

  self.var_a68527531b15d998.playing = 0;
}

function function_530565df45250d79() {
  return self.var_a68527531b15d998.var_530565df45250d79;
}

function play_scripted_anim(aliasname) {
  self notify(#"hash_c855ae4922bc1ba9");
  self endon(#"hash_c855ae4922bc1ba9");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_bc3ca7f4d458ff42");
  self.var_a68527531b15d998.var_530565df45250d79 = 1;
  asm_mp::asm_setanimScripted();
  animindex = asm::asm_lookupanimfromalias("animscripted", aliasname);
  xanim = asm::asm_getxanim("animscripted", animindex);
  animlength = getanimlength(xanim);
  self aisetanim("animscripted", animindex);
  wait animlength;
  function_4d732b0c87bec23e();
}

function function_4d732b0c87bec23e() {
  utility::animscripted_clear();
  self.var_a68527531b15d998.var_530565df45250d79 = 0;
  self notify(#"hash_bc3ca7f4d458ff42");
}

function function_13ffc855fe31679f(target, seconds) {
  self notify(#"hash_97820d2df60c9ec1");
  self endon(#"hash_97820d2df60c9ec1");
  level endon(#"game_ended");
  self endon(#"death");
  endtime = gettime() + seconds * 1000;

  while(target && gettime() <= endtime) {
    self orientmode("face point", target.origin);
    waitframe();
  }
}