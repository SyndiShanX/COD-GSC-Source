/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7de19de2e1aaef02.gsc
**********************************************/

#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_55cc783e00cbf8a;

function autoexec function_6916a86f421e055a() {
  utility::registersharedfunc(#"zombie", #"hash_97c7552f5ba94f2c", &function_85d2042a11bbf65b);
}

function function_85d2042a11bbf65b(var_449ba344aff6c119) {
  if(level.var_9c7fce064a6bec19) {
    return;
  }

  assert(isDefined(var_449ba344aff6c119), "<dev string:x24>");

  if(!isDefined(var_449ba344aff6c119)) {
    return;
  }

  if(isDefined(var_449ba344aff6c119)) {
    roundnumber = var_449ba344aff6c119;
  }

  if(!isDefined(self.var_d6894f01a36b4ff3.vehicleattackscalingscriptbundle)) {
    return;
  }

  scriptbundle_name = self.var_d6894f01a36b4ff3.vehicleattackscalingscriptbundle;

  if(!isDefined(level.var_21cf44cf05be53d6)) {
    level.var_21cf44cf05be53d6 = [];
  }

  if(!isDefined(level.var_21cf44cf05be53d6[scriptbundle_name])) {
    var_f2c3d4741ca37252 = getscriptbundle("vehicleattackscalinground:" + scriptbundle_name);

    if(!isDefined(var_f2c3d4741ca37252)) {
      assert("<dev string:x69>" + (self.subclass ?? "<dev string:xa6>"));
      return;
    }

    level.var_21cf44cf05be53d6[scriptbundle_name] = var_f2c3d4741ca37252;
  } else {
    var_f2c3d4741ca37252 = level.var_21cf44cf05be53d6[scriptbundle_name];
  }

  assert(isDefined(var_f2c3d4741ca37252));

  if(self.var_d6894f01a36b4ff3.var_e1709a8e0b14d29b) {
    var_663647898de5233c = function_719baf979078f7e8(var_f2c3d4741ca37252.var_98427a43ccf00bf9, roundnumber);
    var_31799afc0a87be98 = var_663647898de5233c[0];

    if(var_31799afc0a87be98 != -1) {
      self._blackboard.var_53d396aac913b6e9 = getdvarfloat(@ "hash_75a329274004f324", var_31799afc0a87be98);

      if(var_f2c3d4741ca37252.var_fd57582dedd37a22) {
        self._blackboard.var_53d396aac913b6e9 = min(self._blackboard.var_53d396aac913b6e9, var_f2c3d4741ca37252.var_53b021557f66c08b);
      }
    }

    var_58550b0ea4b68d1e = var_663647898de5233c[1];

    if(var_58550b0ea4b68d1e != -1) {
      self._blackboard.var_996dd37c98c814bd = getdvarfloat(@ "hash_ff8f074e50a3790e", var_58550b0ea4b68d1e);

      if(var_f2c3d4741ca37252.var_d1b99e6c9eac551e) {
        self._blackboard.var_996dd37c98c814bd = min(self._blackboard.var_996dd37c98c814bd, var_f2c3d4741ca37252.var_ef5ca70554cbc757);
      }
    }

    var_d6feca6319fb17c4 = var_663647898de5233c[2];

    if(var_d6feca6319fb17c4 != -1) {
      self._blackboard.var_61735da3a2cbdc4b = getdvarfloat(@ "hash_72e92df9cf5e7e10", var_d6feca6319fb17c4);

      if(var_f2c3d4741ca37252.var_d1b99e6c9eac551e) {
        self._blackboard.var_61735da3a2cbdc4b = min(self._blackboard.var_61735da3a2cbdc4b, var_f2c3d4741ca37252.var_ef5ca70554cbc757);
      }
    }

    var_484733ddae479748 = var_663647898de5233c[3];

    if(var_484733ddae479748 != -1) {
      self._blackboard.var_6a353391014208b2 = math::degrees_to_radians(getdvarfloat(@ "hash_509d0272ce77ef8a", var_484733ddae479748));
    }

    var_14b332f26735ca29 = var_663647898de5233c[4];

    if(var_14b332f26735ca29 != -1) {
      self._blackboard.var_a6c4c8d6043787b3 = math::degrees_to_radians(getdvarfloat(@ "hash_744f864d7ef5f01", var_14b332f26735ca29));
    }
  }
}

function private function_719baf979078f7e8(var_cf1fb427d9a1e87b, round_num) {
  if(isDefined(var_cf1fb427d9a1e87b) && var_cf1fb427d9a1e87b.size > 0) {
    var_78a63f139cf07707 = undefined;

    for(i = var_cf1fb427d9a1e87b.size - 1; i >= 0; i--) {
      if(var_cf1fb427d9a1e87b[i].startround >= var_78a63f139cf07707) {
        assert("<dev string:xa7>" + (self.subclass ?? "<dev string:xa6>"));
        return [-1, -1];
      }

      if(round_num >= var_cf1fb427d9a1e87b[i].startround) {
        return [var_cf1fb427d9a1e87b[i].var_53d396aac913b6e9, var_cf1fb427d9a1e87b[i].var_da1cfe4dbb82e3db, var_cf1fb427d9a1e87b[i].var_3b9fe3e06e46f8a9, var_cf1fb427d9a1e87b[i].var_e9191c57b47e894c, var_cf1fb427d9a1e87b[i].var_21679fd5a203d387];
      }

      var_78a63f139cf07707 = var_cf1fb427d9a1e87b[i].startround;
    }
  }

  assert("<dev string:x12a>" + round_num + "<dev string:x18d>" + (self.subclass ?? "<dev string:xa6>"));
  return [-1, -1];
}