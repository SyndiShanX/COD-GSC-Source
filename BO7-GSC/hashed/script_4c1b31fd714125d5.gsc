/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4c1b31fd714125d5.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_5fdf68c7957b0d13;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_9713bd8f2cc1f18;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"shattered_shield", &init);
}

function init() {
  utility::registersharedfunc(#"shattered_shield", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"shattered_shield", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"shattered_shield", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.shatteredshieldstunduration) {
    var_337abaf6a67108d0.var_5e243bf66254dc2e = {
      #var_c27a2418f1d8f32d: 1, #aistunduration: var_337abaf6a67108d0.shatteredshieldstunduration, #playersstunduration: var_337abaf6a67108d0.shatteredshieldstunduration, #var_e5ce0701eab1c69c: var_337abaf6a67108d0.shatteredshieldradius, #source: #"shattered_shield"};
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.shatteredshieldradius, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_d95c563e7234c7c9, "<dev string:x6a>");
  assert(var_337abaf6a67108d0.var_2541b904b890264d, "<dev string:xbb>");
  assert(var_337abaf6a67108d0.var_5f469a4e24335059, "<dev string:x109>");
  assert(var_337abaf6a67108d0.var_c06ab922a8b34828, "<dev string:x15c>");
  assert(var_337abaf6a67108d0.var_1a78d3f553c27fce, "<dev string:x1a8>");
  assert(var_337abaf6a67108d0.shatteredshieldstunduration, "<dev string:x1f5>");
  self.var_f05c6e0b73f67460 = {
    #var_b02d916a28bce41: undefined, #bundle: var_337abaf6a67108d0
  };

  if(var_337abaf6a67108d0.var_aaa42cd3750b696) {
    assert(var_337abaf6a67108d0.var_1d4ed455777ce37, "<dev string:x241>" + var_337abaf6a67108d0.asset + "<dev string:x257>");
    self.var_f05c6e0b73f67460.var_b02d916a28bce41 = 0;
  }

  callback::add("on_armor_break", &function_33f16e46909fa3e5);
  callback::add(#"hash_a359ccbee608ee6f", &function_e64d8a669ca050df);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_4d1d462036ca3caf");
  self.var_f05c6e0b73f67460 = undefined;

  if(callback::exists("on_armor_break", &function_33f16e46909fa3e5)) {
    callback::remove("on_armor_break", &function_33f16e46909fa3e5);
  }

  if(callback::exists(#"hash_a359ccbee608ee6f", &function_e64d8a669ca050df)) {
    callback::remove(#"hash_a359ccbee608ee6f", &function_e64d8a669ca050df);
  }
}

function private function_80af1b301cc54366(bundle) {
  dvar_state = getdvarint(@ "hash_3a672f7274b7c0af", -1);

  if(dvar_state != -1) {
    return dvar_state;
  }

  return bundle.var_d95c563e7234c7c9;
}

function private function_33f16e46909fa3e5(params) {
  var_da55798eb12048a0 = self.var_f05c6e0b73f67460;
  bundle = var_da55798eb12048a0.bundle;

  if(bundle.var_aaa42cd3750b696) {
    time = gettime();

    if(time > var_da55798eb12048a0.var_b02d916a28bce41) {
      var_217231e4e27f898a = {
        #duration: bundle.var_36ae3478f7cf87b2, #var_9ac1e827a58377e3: bundle.var_49f028de4999a2c7, #id: "shattered_shield_invulnerability"};
      thread utility::callsharedfunc(#"skills", #"hash_f097fe7d59e53293", var_217231e4e27f898a);
      var_da55798eb12048a0.var_b02d916a28bce41 = time + (var_217231e4e27f898a.duration + bundle.var_1d4ed455777ce37) * 1000;
    }
  }

  if(bundle.var_126ef96728fbd556) {
    thread function_242d14352c43a777(params.attacker, bundle);
  }
}

function private function_e64d8a669ca050df(params) {
  if(params.var_1ec32d0361c6bb35 == params.var_84abc69dc7f8968d) {
    return;
  }

  bundle = self.var_f05c6e0b73f67460.bundle;

  if(function_80af1b301cc54366(bundle)) {
    var_fa7661a13cc83230 = params.var_1ec32d0361c6bb35 <= 0;
    var_f88c475a941204cc = bundle.var_5f469a4e24335059;
    var_b3553ee4f2219970 = bundle.var_b8cad56fb8b9954e;
    scriptable_state = var_fa7661a13cc83230 && bundle.var_aaa42cd3750b696 ? var_b3553ee4f2219970 : var_f88c475a941204cc;
    function_632e884a7470fb29(scriptable_state, bundle);
    function_26396ae324269785(bundle);
    function_b7674fa3a53a67a2(params.attacker, params.smeansofdeath, bundle);
  }

  if(bundle.var_9237052c1068cfcd) {
    potential_targets = getaiarrayinradius(self.origin, bundle.shatteredshieldradius);
    function_182a75ebef6556ec(bundle, potential_targets);
  }
}

function private function_e2ec352106df1af6() {
  waitframe();
  self setclientomnvar("ui_skill_shatteredshield_activated", 0);
}

function private function_26396ae324269785(bundle) {
  self setclientomnvar("ui_skill_shatteredshield_activated", 1);
  thread namespace_1737a6b20b5b89c4::function_f3eb76017907e72f(bundle.var_5e243bf66254dc2e);
  thread function_e2ec352106df1af6();
}

function private function_b7674fa3a53a67a2(attacker, smeansofdeath, bundle) {
  if(!bundle.var_d83f59c6b85f557b) {
    return;
  }

  if(!attacker) {
    return;
  }

  if(utility::ismeleedamage(smeansofdeath)) {
    return;
  }

  thread namespace_1737a6b20b5b89c4::function_c4c4f539eb76482f(bundle.var_5e243bf66254dc2e, attacker);
}

function private function_632e884a7470fb29(scriptable_state, bundle) {
  scriptable_part = bundle.var_2541b904b890264d;

  if(scriptable_part && scriptable_state) {
    utility::function_32b24db3127bff40(scriptable_part, scriptable_state);
  }
}

function private function_182a75ebef6556ec(bundle, potential_targets) {
  foreach(target in potential_targets) {
    if(target.team == self.team || target._blackboard.invehicle) {
      continue;
    }

    if(target.type == "zombie") {
      target dodamage(bundle.var_c06ab922a8b34828, target.origin, self, self, "MOD_IMPACT", "<explicitweaponnone>", "torso_upper");
      continue;
    }

    if(target.type == "human") {
      target dodamage(bundle.var_1a78d3f553c27fce, target.origin, self, self, "MOD_IMPACT", "<explicitweaponnone>", "torso_upper");
    }
  }
}

function private function_242d14352c43a777(entity, bundle) {
  if(function_53cde647e319559a(entity)) {
    player_forward = vectorNormalize(anglesToForward(self getplayerangles(1)));
    var_70f83d0893b6973a = self getEye() + player_forward * bundle.var_2ed5df380e92e53e;
    var_7bf66648a3f62aa9 = {
      #var_30d1e904fc7d78db: #"shattered_shield", #cooldown: bundle.var_c5aeb1392a7edb29, #var_3b55b60765b98d29: [1, 2], #var_37be93f6c213c614: bundle.var_135e7f2a8ec34fa0, #shitloc: "none", #vpoint: var_70f83d0893b6973a, #idamage: 0, #inflictor: entity, #probability: bundle.var_126ef96728fbd556, #player: self
    };

    if(utility::issharedfuncdefined(#"skills", #"hash_79530ea7319d30d6")) {
      entity utility::callsharedfunc(#"skills", #"hash_79530ea7319d30d6", var_7bf66648a3f62aa9);
    }
  }
}

function private function_53cde647e319559a(ent) {
  if(!isalive(self) || !isalive(ent) || !isagent(ent)) {
    return false;
  }

  return true;
}