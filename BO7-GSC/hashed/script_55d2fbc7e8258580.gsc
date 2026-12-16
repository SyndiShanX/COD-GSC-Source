/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_55d2fbc7e8258580.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_2200c30b7f7a871d;

function function_900d9a0c3d79020e(state_name) {
  assert(isstring(state_name));
  self.var_878a729dd9083870 = state_name;
}

function function_84c727598edf2b8a() {
  asm::function_7256f5ba459c840b(self.var_878a729dd9083870 ?? "melee_in");
}

function function_a150e2e9bc9eda19() {
  if(isalive(self) && isai(self) && asm::asm_getcurrentstatename(self.asmname) == "melee") {
    return true;
  }

  return false;
}

function function_de4c8768a775f004(asmname, statename, tostatename, params) {
  target = self._blackboard.meleerequestedtarget;

  if(!isDefined(target)) {
    return false;
  }

  var_e3f120a17ad1ce1f = utility::getyawtospot(target.origin);

  if(abs(var_e3f120a17ad1ce1f) > getdvarfloat(@ "hash_d7755c2c7d8a589f", 20)) {
    return false;
  }

  dist_to_target = distance(target.origin, self.origin);
  var_e235d79ada2a4b88 = vectornormalize2(target.origin - self.origin);
  var_82a89b4ee68b5b6c = getdvarfloat(@ "hash_daafdc2cc01168f1", 50);
  var_8b507eb7346d244f = navtrace(target.origin, target.origin + var_e235d79ada2a4b88 * var_82a89b4ee68b5b6c, undefined, 1);

  if(function_c5eda8323189175a()) {
    if(isDefined(var_8b507eb7346d244f["<dev string:x24>"])) {
      line(target.origin, var_8b507eb7346d244f["<dev string:x24>"], (1, 0, 0));
      print3d(var_8b507eb7346d244f["<dev string:x24>"], "<dev string:x2d>" + var_8b507eb7346d244f["<dev string:x39>"] + "<dev string:x42>" + dist_to_target, (1, 0.2, 0));
    }
  }

  if(gettime() - (self.var_5e54a22a92a6b4f ?? 0) < 10000) {
    return false;
  }

  if(var_8b507eb7346d244f["fraction"] >= 1) {
    return false;
  }

  centroid = self getcentroid();
  var_9da1424119493160 = 200;
  var_218c45f7e69d3dae = centroid;
  trace_end = var_218c45f7e69d3dae + anglesToForward(self.angles) * 500;
  trace = trace::ray_trace(var_218c45f7e69d3dae, trace_end, self);
  var_e3413ffc094b80d9 = trace["fraction"] < 1;

  if(function_c5eda8323189175a()) {
    col = var_e3413ffc094b80d9 ? (1, 0, 0) : (0, 1, 0);
    line(var_218c45f7e69d3dae, trace_end, col, 1, 1);
  }

  if(var_e3413ffc094b80d9) {
    return false;
  }

  self.var_5e54a22a92a6b4f = gettime();
  return true;
}

function private function_c5eda8323189175a() {
  return getdvarint(@ "hash_580d9102a16ab90a", 0) > 0;
}

# /