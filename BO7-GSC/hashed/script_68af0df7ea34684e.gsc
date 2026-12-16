/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_68af0df7ea34684e.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace namespace_45591fb25244d549;

function function_a38858e4f5328064() {
  template = callback::get_template(self.animsetname);
  template callback::add("on_move_speed_changed", &function_9a3d098ed2ca3931);
  template callback::add("on_is_moving_melee_changed", &function_e0d499c13803af86);
}

function function_a887d53ac5484b73() {
  function_1a57e936d77691d2();
}

function private function_9a3d098ed2ca3931(params) {
  function_1a57e936d77691d2();
}

function private function_e0d499c13803af86(params) {
  function_1a57e936d77691d2();
}

function private function_1a57e936d77691d2() {
  animset = self.animsetname;

  if(!(isDefined(level.var_f03703868f9e8a4d[self.animsetname]) && isDefined(level.var_f03703868f9e8a4d[self.animsetname]))) {
    animset = self findoverridearchetype("default");
  }

  featurearray = [];
  alias = self function_805ca5e408d630c0(animset, "melee", featurearray, 0);
  assert(isDefined(alias), "<dev string:x24>" + self._blackboard.movetype);

  if(isDefined(alias)) {
    self function_695b8e1b655c2796("melee", alias);
  }

  return alias;
}

function function_cede8b4d4a5ae444(target_ent) {
  is_moving_melee = function_829e4133fa8fe7cd(target_ent);
  self._blackboard.zombieMeleeIsMoving = is_moving_melee;

  if(self.is_moving_melee != is_moving_melee) {
    self.is_moving_melee = is_moving_melee;
    callback::callback("on_is_moving_melee_changed");
  }
}

function function_829e4133fa8fe7cd(target_ent) {
  var_33af6e2ef7566eef = getdvarint(@ "hash_b17a9432a377356d", 32);
  is_moving_melee = lengthsquared(self.velocity) > squared(var_33af6e2ef7566eef);

  if(is_moving_melee && isalive(target_ent)) {
    target_pos = target_ent.origin;
    var_ee6433c31961982d = target_pos - self.origin;
    var_ac663d277d426e46 = lengthsquared(var_ee6433c31961982d);

    if(var_ac663d277d426e46 < squared(self.var_abf0b408c96a796)) {
      var_f69827bbfb33eb2b = target_ent getentityvelocity();
      is_moving_melee = vectordot2(var_f69827bbfb33eb2b, var_ee6433c31961982d) > 0 && length2dsquared(var_f69827bbfb33eb2b) > squared(30);
    }
  }

  return is_moving_melee;
}