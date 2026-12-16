/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4f2307e3f198b4e3.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_19d9258f50dfa590;

function function_971f23596e8911da(asmname, statename, params) {
  var_ca8dbb65e64d0c70 = self getaiblackboarddynamic("evolve_low") ? "evolve_low" : "evolve";
  var_702c3eedecca1379 = asm::asm_chooseanim(asmname, statename, var_ca8dbb65e64d0c70);
  return var_702c3eedecca1379;
}

function private function_7d44bbb1aaea234d(host, var_4a12e33cf5ced339, duration) {
  self endon(#"death");
  self endon(#"evolution_end");
  host endon(#"death");
  assert(!isDefined(self.evolution.anchor));
  self.evolution.anchor = utility::spawn_script_origin();

  if(!isDefined(self.evolution.anchor)) {
    return;
  }

  self linkTo(self.evolution.anchor);
  var_4e2e1359976ff2a3 = host gettagorigin(var_4a12e33cf5ced339, 1) ?? host.origin;
  var_31fb6563b6ab40b = self.origin - var_4e2e1359976ff2a3;
  var_5914e8942c14666a = anglesToForward(host.angles);
  var_fcb8bf01f8907bdf = undefined;

  if(vectordot2(var_5914e8942c14666a, var_31fb6563b6ab40b) > 0) {
    var_65dfbc242c74d4aa = anglesToForward(self.angles);
    var_fcb8bf01f8907bdf = vectorcross(var_31fb6563b6ab40b, var_65dfbc242c74d4aa)[2] < 0;
  } else {
    var_fcb8bf01f8907bdf = vectorcross(var_5914e8942c14666a, var_31fb6563b6ab40b)[2] < 0;
  }

  var_d323f09b5d246baf = getdvarint(@ "hash_1c281b5f88bdb9cc", 0);

  time_left = duration;
  var_b4b58b3e65c33019 = 0.1 / duration;

  while(time_left > 0.1) {
    current_frac = 1 - time_left / duration;
    var_93c2be7978332a90 = current_frac + var_b4b58b3e65c33019;
    var_6b16a7df8ffb8a53 = 0.1 / time_left;
    var_c01544e03fff5430 = (1 - var_93c2be7978332a90 * var_93c2be7978332a90) / (1 - current_frac * current_frac);
    var_c94c2e3783f8c98 = function_63a2ef74ebcc6413(host.angles[1] - 180 - vectortoyaw(var_31fb6563b6ab40b)) - var_fcb8bf01f8907bdf * 360;
    var_e31d27e80f0719c2 = var_4e2e1359976ff2a3 + rotatevector(var_31fb6563b6ab40b * var_c01544e03fff5430, (0, var_c94c2e3783f8c98 * var_6b16a7df8ffb8a53, 0));
    var_c401916bc7153740 = (0, vectortoyaw(var_e31d27e80f0719c2 - self.origin), 0);
    self.evolution.anchor moveTo(var_e31d27e80f0719c2, 0.1);
    self.evolution.anchor rotateTo(var_c401916bc7153740, 0.1);
    self orientmode("face point", var_e31d27e80f0719c2);

    if(var_d323f09b5d246baf) {
      utility::draw_arrow(self.origin, var_e31d27e80f0719c2, (1 - current_frac, current_frac, 0), 1, 1, int((time_left + 5) / level.framedurationseconds));
    }

    wait 0.1;
    time_left -= 0.1;
    var_4e2e1359976ff2a3 = host gettagorigin(var_4a12e33cf5ced339, 1) ?? host.origin;
    var_31fb6563b6ab40b = self.origin - var_4e2e1359976ff2a3;
  }

  self.evolution.anchor moveTo(var_4e2e1359976ff2a3, time_left);
  self.evolution.anchor rotateTo(host.angles, time_left);
  self orientmode("face point", var_4e2e1359976ff2a3);

  if(var_d323f09b5d246baf) {
    utility::draw_arrow(self.origin, var_4e2e1359976ff2a3, (0, 1, 0), 1, 1, int((time_left + 5) / level.framedurationseconds));
  }

  if(time_left > 0) {
    wait time_left;
  }

  self.evolution.anchor linkTo(host, var_4a12e33cf5ced339, (0, 0, 0), (0, 0, 0));
  self orientmode("face angle", host.angles[1]);
}

function function_eb1a135b5950dda8(asmname, params) {
  if(isDefined(self.evolution.host)) {
    current_state = self asmgetcurrentstate(asmname);
    var_702c3eedecca1379 = asm::asm_getxanim(current_state, self asmgetanim(asmname, current_state));
    var_3ed0c7103cf1f5a2 = 1;

    if(animhasnotetrack(var_702c3eedecca1379, "link_to_host")) {
      anim_length = getanimlength(var_702c3eedecca1379);
      var_3ed0c7103cf1f5a2 = getnotetracktimes(var_702c3eedecca1379, "link_to_host")[0] * anim_length;
    }

    thread function_7d44bbb1aaea234d(self.evolution.host, "tag_sync", var_3ed0c7103cf1f5a2);
  }
}

function function_e652bb918e62b642(asmname, params) {
  if(isDefined(self.evolution.anchor)) {
    if(self islinked()) {
      self unlink(1);
    }

    self.evolution.anchor delete();
    self.evolution.anchor = undefined;
  }

  self notify(#"evolution_end");
}