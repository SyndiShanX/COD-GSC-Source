/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_769dd81873f99e4f.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using script_60cc31ea91d0ad55;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;

#namespace namespace_14bc21a938ce7ab8;

function function_59a7855b0081fa78() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &on_move_speed_changed);
  function_92324f04c88491bc();
}

function function_ec0eb07284e7852e() {
  namespace_56081b33e0a40eac::function_d9c6262c2bdb331c();
  thread namespace_a50d654301397324::wander_listener();
}

function function_a5316e87722b6ac4() {
  thread function_8d70515506fdb6e0();
}

function private function_8d70515506fdb6e0() {
  self endon(#"death");
  waitframe();

  if(!isDefined(self.var_6744fd67baf501f) || self.var_6744fd67baf501f < 2) {
    zombie_utils::function_a8ce00e0448cb6f0("run", "legs_destroyed", 15);
    return;
  }

  zombie_utils::function_a8ce00e0448cb6f0(undefined, "legs_destroyed");
}

function private function_92324f04c88491bc() {
  variant_asm::function_84cb8a08b7472273("move", &function_83979130715e100f, &function_bf404fd24aab4c49);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("walk"), 1);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("run"), 1);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("sprint"), 1);
}

function private on_move_speed_changed(params) {
  var_87290c98c46f51ea = variant_asm::function_1e9b4a2fe400d128("move");

  record3dtext("<dev string:x24>" + var_87290c98c46f51ea, self.origin + (0, 0, 48), (1, 0, 0), "<dev string:x39>", self);
}

function private function_39ca1a41b0038b36(var_a0ba2bd8aec21d38) {
  struct = spawnStruct();
  struct.var_a0ba2bd8aec21d38 = var_a0ba2bd8aec21d38;
  return struct;
}

function private function_83979130715e100f(struct) {
  alias = "";

  if(isDefined(struct.var_a0ba2bd8aec21d38)) {
    if(self._blackboard.movetype != struct.var_a0ba2bd8aec21d38) {
      return;
    }

    alias += struct.var_a0ba2bd8aec21d38;
  }

  assert(alias != "<dev string:x40>", "<dev string:x41>" + self._blackboard.movetype + "<dev string:x65>");
  return alias;
}

function private function_bf404fd24aab4c49(alias) {
  self function_695b8e1b655c2796("move", alias);

  if(asm::asm_currentstatehasflag(self.asmname, "move")) {
    asm::asm_fireevent_internal(self.asmname, "loop_reroll_anim");
  }
}