/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7e9448c78316ed34.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace namespace_8af0ba1beb6dc587;

function function_db8e206ead09f245() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &function_9a3d098ed2ca3931);
  callback::get_template(self.animsetname) callback::add("on_is_moving_melee_changed", &function_e0d499c13803af86);
}

function function_d5ef8dc8452f4f41() {
  function_1a57e936d77691d2();
}

function private function_9a3d098ed2ca3931(params) {
  function_1a57e936d77691d2();
}

function private function_e0d499c13803af86(params) {
  function_1a57e936d77691d2();
}

function private function_decef0af3f99983e(params) {
  function_1a57e936d77691d2();
}

function private function_1a57e936d77691d2() {
  animset = self.animsetname;

  if(!(isDefined(level.var_f03703868f9e8a4d[self.animsetname]) && isDefined(level.var_f03703868f9e8a4d[self.animsetname]))) {
    animset = self findoverridearchetype("default");
  }

  featurearray = [];
  alias = self function_805ca5e408d630c0(animset, "swipe", featurearray, 0);
  assert(isDefined(alias), "<dev string:x24>" + self._blackboard.movetype);

  if(isDefined(alias)) {
    self function_695b8e1b655c2796("swipe", alias);
  }

  return alias;
}