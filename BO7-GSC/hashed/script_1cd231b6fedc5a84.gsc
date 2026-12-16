/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1cd231b6fedc5a84.gsc
**********************************************/

#using scripts\anim\utility_common;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace cover;

function getcoverstate() {
  return self._blackboard.coverstate;
}

function shouldlookforinitialcover(taskid) {
  if(isDefined(self.fnshouldlookforcover)) {
    return self[[self.fnshouldlookforcover]](taskid);
  }

  return anim.failure;
}

function lookforinitialcover(taskid) {
  if(isDefined(self.fnlookforcover)) {
    return self[[self.fnlookforcover]](taskid);
  }

  return anim.failure;
}

function lookforbettercover_internal(var_1dd9f8a845b22289, var_68cc492d00578740, coverselector) {
  if(self.arriving) {
    return false;
  }

  if(!isDefined(var_68cc492d00578740)) {
    var_68cc492d00578740 = 0;
  }

  if(self.doingambush) {
    node = self ambushgetnextambushnode();
  } else {
    if(!isDefined(coverselector) && utility_common::usingmg()) {
      coverselector = % "cover_lmg";
    }

    node = self findbestcovernode(coverselector, var_68cc492d00578740);
  }

  if(isDefined(node)) {
    if(node != self.node || isDefined(var_1dd9f8a845b22289) && node != var_1dd9f8a845b22289) {
      if(self usecovernodeifpossible(node)) {
        if(self.doingambush) {
          if(self ambushcheckpath(node)) {
            return true;
          } else {
            self clearpath();
            self.keepclaimednodeifvalid = 0;
            self.keepclaimednode = 0;
            return false;
          }
        }

        return true;
      }
    }
  }

  return false;
}

function update(task) {
  covernode = self.covernode;
  assert(isDefined(covernode));
  return anim.success;
}

function isdoingambush(task) {
  return self.doingambush;
}

function updatehide(task) {
  self setcoverstate("hide");
  return anim.success;
}

function function_60f81d8f2d4bd28a() {
  var_b48b549f217464d5 = getdvarint(@ "hash_cc4c9095ab9f206f", 0);
  debugentindex = getdvarint(@ "ai_debugentindex");
  return var_b48b549f217464d5 == 1 && (debugentindex == -1 || debugentindex == self getentitynumber());
}

function function_6ce3a35eee868d7(reason) {
  if(function_60f81d8f2d4bd28a()) {
    self.var_6ce3a35eee868d7 = reason;
  }
}

function shouldreload(task, params) {
  assert(isDefined(params));

  if(self.bulletsinclip > weaponclipsize(self.weapon) * params) {
    return anim.failure;
  }

  return anim.success;
}

function terminatehide(task) {}

function shouldchangestanceforfun(task) {
  if(!isDefined(self.enemy)) {
    return anim.failure;
  }

  if(isDefined(self.rambochance) && self.currentpose == "stand") {
    return anim.failure;
  }

  if(self.node.type != "Cover Right" && self.node.type != "Cover Left") {
    return anim.failure;
  }

  if(utility::isnodecover3d(self.node)) {
    return anim.failure;
  }

  if(self.currentpose == "stand" && !self.node doesnodeallowstance("crouch")) {
    return anim.failure;
  }

  if(self.currentpose == "crouch" && !self.node doesnodeallowstance("stand")) {
    return anim.failure;
  }

  if(!isDefined(self.coverchangestanceforfuntime)) {
    setcoverchangestanceforfuntime();
  }

  if(gettime() < self.coverchangestanceforfuntime) {
    return anim.failure;
  }

  return anim.success;
}

function setcoverchangestanceforfuntime() {
  self.coverchangestanceforfuntime = gettime() + randomintrange(5000, 20000);
}

function hasroomtofullexposecorner(node) {
  var_11acc36b8220813d = 36;
  checkpos = node.origin;

  if(utility::isnodecoverright(node)) {
    checkpos += anglestoright(node.angles) * var_11acc36b8220813d;
  } else {
    checkpos += anglestoleft(node.angles) * var_11acc36b8220813d;
  }

  if(!self maymovecheckfriendlyfire(checkpos)) {
    return false;
  }

  if(!ispointonnavmesh(checkpos, self, 1)) {
    return false;
  }

  if(!trace::capsule_trace_passed(node.origin, checkpos, 15, 36, (0, 0, 0), self, trace::create_character_contents())) {
    return false;
  }

  return true;
}

function updatealwayscoverexposed(taskid) {
  if(self.balwayscoverexposed) {
    if(self.health < self.maxhealth * 0.75) {
      self.balwayscoverexposed = 0;
    } else if(self._blackboard.scriptableparts.size >= 2) {
      self.balwayscoverexposed = 0;
    }
  }

  return anim.success;
}

function updatecovercroucharrivaltype(taskid) {
  if(!isDefined(self.node) || self.node.type != "Cover Crouch") {
    self._blackboard.croucharrivaltype = undefined;
    self._blackboard.croucharrivalnode = undefined;
    return anim.success;
  }

  if(!isDefined(self._blackboard.croucharrivaltype) || self._blackboard.croucharrivalnode != self.node) {
    pathdisttogoal = self pathdisttogoal();

    if(pathdisttogoal > 0 && pathdisttogoal < 512) {
      covertype = getDvar(@ "hash_f72dde9792b94cc9");

      if(isDefined(self.node.covercrouchtype)) {
        covertype = self.node.covercrouchtype;

        if(covertype != "Cover Right Crouch" && covertype != "Cover Left Crouch" && covertype != "Cover Crouch") {
          covertype = undefined;
        }
      } else if(covertype == "") {
        covertype = undefined;
      }

      self._blackboard.croucharrivalnode = self.node;
      self._blackboard.croucharrivaltype = covertype;
    }
  }

  return anim.success;
}