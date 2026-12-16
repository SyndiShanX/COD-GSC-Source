/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_ee229ad7da44d53.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using script_60cc31ea91d0ad55;
#using scripts\asm\asm;
#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;

#namespace namespace_4154dd0f3deedad4;

function function_cba7159554197958() {
  variant_asm::function_84cb8a08b7472273("move", &function_83979130715e100f, &function_bf404fd24aab4c49);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("walk"));
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("run"));
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("sprint"));
}

function function_d517b4a2bc50095b() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &on_move_speed_changed);
}

function function_5cb401f61ccd0963() {
  namespace_56081b33e0a40eac::function_d9c6262c2bdb331c();
  thread namespace_a50d654301397324::wander_listener();
}

function on_move_speed_changed(params) {
  var_4dd9c210b998e030 = variant_asm::function_1e9b4a2fe400d128("move");
  move_speed = self aigetdesiredspeed();
  self function_786bb6aa1b76c7ee("float_move_speed", move_speed * level.framedurationseconds);

  record3dtext("<dev string:x24>" + var_4dd9c210b998e030, self.origin + (0, 0, 48), (1, 0, 0), "<dev string:x39>", self);
}

function private function_39ca1a41b0038b36(var_a0ba2bd8aec21d38) {
  struct = spawnStruct();
  struct.var_a0ba2bd8aec21d38 = var_a0ba2bd8aec21d38;
  return struct;
}

function private function_83979130715e100f(struct) {
  alias = "";

  if(isDefined(struct.var_a0ba2bd8aec21d38)) {
    alias += struct.var_a0ba2bd8aec21d38;

    if(self._blackboard.movetype != struct.var_a0ba2bd8aec21d38) {
      return;
    }
  }

  return alias;
}

function private function_bf404fd24aab4c49(alias) {
  self function_695b8e1b655c2796("move", alias);

  if(asm::asm_currentstatehasflag(self.asmname, "move")) {
    asm::asm_fireevent_internal(self.asmname, "loop_reroll_anim");
  }
}