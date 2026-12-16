/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_576dc9b4c3534713.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\common\callbacks;

#namespace namespace_bf6c5ffbd6938c67;

function private function_cfbb84b3d7bc65b8() {}

function function_ae085e23156d66c9(asmname, statename, params) {
  if(self.var_1657e34f712bae48) {
    return;
  }

  self.var_1657e34f712bae48 = 1;
  self.animname = self.animsetname;
  asm::function_d82cb83c9c260d49(1);
  asm::asm_setmoveplaybackrate(1);
}

function private on_ai_init(params) {
  callback::remove("on_ai_init", &on_ai_init);
}

function on_move_speed_changed(params) {
  self.var_cdf48282bb6d1237 = self aigetdesiredspeed();
}

function function_3a928a0628d1b1d6(asmname, statename, params) {}

function function_74cd212b6ae44c3c(asmname, statename, params) {
  turnanim = self asmgetanim(asmname, statename);
  assert(isDefined(turnanim));
  turnxanim = asm::asm_getxanim(statename, turnanim);

  if(!self.var_c8ab48979505e037) {
    self.var_c8ab48979505e037 = spawnStruct();
  }

  self.var_c8ab48979505e037.var_71fbe1f84c6831ec = turnanim;
  self.var_c8ab48979505e037.var_703b2e2a7c407d75 = statename;
  self aisetanim(statename, turnanim, 1);
  asm::asm_donotetrackswithinterceptor(asmname, statename, &function_989769823feb54cc, undefined, params);
}

function function_dd6a4ec02ebd1ef6(note, statename) {
  note = getsubstr(note, 10);

  if(isstartstr(note, "face_goal")) {
    function_989769823feb54cc(statename, note, undefined);
  }
}

function function_b44dc7a862e03d53(turnanim, desiredyaw, beyondyaw, endtime) {
  currentanimtime = self aigetanimtime(turnanim);
  assert(currentanimtime < endtime);
  animyaw = getangledelta(turnanim, currentanimtime, endtime) + beyondyaw;
  totalyaw = self.angles[1] + animyaw;
  turnyaw = angleclamp180(desiredyaw - angleclamp(totalyaw));
  return turnyaw;
}

function function_989769823feb54cc(statename, note, params) {
  if(note == "face_goal" && self.asmname) {
    if(!self.var_c8ab48979505e037 || !self.var_c8ab48979505e037.var_71fbe1f84c6831ec) {
      return false;
    }

    turnxanim = asm::asm_getxanim(statename, self.var_c8ab48979505e037.var_71fbe1f84c6831ec);

    if(!self.enemy) {
      return false;
    }

    self.var_c8ab48979505e037.targetpos = self.enemy.origin;

    if(!turnxanim) {
      return false;
    }

    finishtime = getnotetracktimes(turnxanim, "finish");

    if(finishtime.size == 0) {
      finishtime[0] = 1;
    }

    endtime = getnotetracktimes(turnxanim, "face_goal_end");

    if(endtime.size == 0) {
      endtime[0] = finishtime[0];
    }

    [animtime] = getnotetracktimes(turnxanim, "face_goal");
    animrate = self getanimrate(turnxanim);
    assert(animrate != 0);

    if(animrate == 0) {
      animrate = 1;
    }

    anim_length = getanimlength(turnxanim) / animrate;
    turntime = endtime[0] - animtime;
    turntime *= anim_length;
    beyondyaw = 0;

    if(endtime[0] < finishtime[0]) {
      beyondyaw = getangledelta(turnxanim, endtime[0], finishtime[0]);
    }

    metopos = self.var_c8ab48979505e037.targetpos - self.origin;
    reactworldyaw = vectortoyaw(metopos);
    turnyaw = function_b44dc7a862e03d53(turnxanim, reactworldyaw, beyondyaw, endtime[0]);
    thread facegoalthread(statename, turnyaw, beyondyaw, self.var_dd6868ae78a8de98, reactworldyaw, turntime, turnxanim, endtime[0]);
    return true;
  }

  return false;
}

function facegoalthread(statename, turnyaw, beyondyaw, reactpos, reactworldyaw, turntime, turnanim, endtime) {
  self notify(#"facegoalthread");
  self endon(#"facegoalthread");
  self endon(#"death");
  self endon(statename + "_finished");
  frames = ceil(turntime * 1000 / level.frameduration);
  var_330512304e2a26a9 = turnyaw / frames;
  var_86f175f3ca84692 = undefined;
  stopyaw = 0;

  while(frames > 0) {
    if(!self.enemy) {
      break;
    }

    overrideent = self.enemy;

    if(!self.var_c8ab48979505e037 || !self.var_c8ab48979505e037.targetpos) {
      self.var_c8ab48979505e037.targetpos = overrideent.origin;
    }

    bcansee = 0;

    if(issentient(overrideent)) {
      lkp = self lastknownpos(overrideent);
      lktime = self lastknowntime(overrideent);

      if(!bcansee) {
        bcansee = self cansee(overrideent);
      }

      var_f1b07fc0947fb3f4 = 0;

      if(bcansee) {
        if(distancesquared(self.var_c8ab48979505e037.targetpos, overrideent.origin) >= 225) {
          self.var_c8ab48979505e037.targetpos = overrideent.origin;
          var_f1b07fc0947fb3f4 = 1;
        }
      } else if(!bcansee) {
        if(isDefined(lkp) && lktime > 0) {
          self.var_c8ab48979505e037.targetpos = lkp;
          var_f1b07fc0947fb3f4 = 1;
        }
      }

      if(var_f1b07fc0947fb3f4) {
        metopos = self.var_c8ab48979505e037.targetpos - self.origin;
        newreactworldyaw = vectortoyaw(metopos);
        turnyaw = angleclamp180(newreactworldyaw - reactworldyaw - beyondyaw);
        reactworldyaw = newreactworldyaw;
        var_330512304e2a26a9 += turnyaw / frames;
      }
    }

    self orientmode("face angle", angleclamp(self.angles[1] + var_330512304e2a26a9));
    frames -= 1;

    if(frames < 1) {
      if(isDefined(overrideent)) {
        if(absangleclamp180(self.angles[1] - reactworldyaw) <= 10) {
          if(!self[[self.fnisinstealthcombat]]() && isPlayer(overrideent) && bcansee) {
            self aieventlistenerevent("sight", overrideent, overrideent.origin);
          }
        } else {
          self glanceatpos(self.var_dd6868ae78a8de98);
        }
      }
    }

    waitframe();
  }
}

function function_d5341994819428dd(asmname, statename, params) {
  self.var_c8ab48979505e037 = undefined;
}