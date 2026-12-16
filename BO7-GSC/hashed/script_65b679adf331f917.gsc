/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_65b679adf331f917.gsc
**********************************************/

#using script_60cc31ea91d0ad55;
#using scripts\asm\asm;
#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;

#namespace namespace_86e54fbc3f05670c;

function function_b3d11f85f69caa0b() {
  variant_asm::function_84cb8a08b7472273("move", &function_83979130715e100f, &function_bf404fd24aab4c49);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("walk"));
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("run"));
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("sprint"));
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("super_sprint"));
}

function function_8036d421ebeee5c7() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &function_826d4d7d3ddd05a3);
}

function function_6be25feea714a05f() {
  namespace_56081b33e0a40eac::function_d9c6262c2bdb331c();
}

function private function_826d4d7d3ddd05a3(params) {
  var_4dd9c210b998e030 = variant_asm::function_1e9b4a2fe400d128("move");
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