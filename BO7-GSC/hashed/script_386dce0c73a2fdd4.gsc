/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_386dce0c73a2fdd4.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace namespace_e0174a7eeed30023;

function function_40dbc87214673ab() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &function_9a3d098ed2ca3931);
  callback::get_template(self.animsetname) callback::add("on_is_moving_melee_changed", &function_e0d499c13803af86);
  callback::get_template(self.animsetname) callback::add("on_is_crawling_changed", &function_decef0af3f99983e);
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

function private function_decef0af3f99983e(params) {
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