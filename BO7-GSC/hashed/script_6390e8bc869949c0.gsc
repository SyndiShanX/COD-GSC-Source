/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6390e8bc869949c0.gsc
**********************************************/

#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;

#namespace namespace_cc86c045f1a79d83;

function function_1a271bc94d1bf3be() {
  variant_asm::function_84cb8a08b7472273("melee", &function_a51510d63b8a632, &function_3301a5711e996c8);
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(0, undefined));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "walk"));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "run"));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "sprint"));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "super_sprint"));
}

function function_c43078902ff61814() {
  callback::get_template(self.animsetname) callback::add("on_is_moving_melee_changed", &function_e0d499c13803af86);
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &function_9a3d098ed2ca3931);
}

function function_62e97a613ad1618a() {
  variant_asm::function_1e9b4a2fe400d128("melee");
}

function private function_e0d499c13803af86(params) {
  variant_asm::function_1e9b4a2fe400d128("melee");
}

function private function_9a3d098ed2ca3931(params) {
  variant_asm::function_1e9b4a2fe400d128("melee");
}

function private function_774051f9d32fd993(is_moving_melee, var_a0ba2bd8aec21d38) {
  struct = spawnStruct();
  struct.is_moving_melee = is_moving_melee;
  struct.var_a0ba2bd8aec21d38 = var_a0ba2bd8aec21d38;
  return struct;
}

function private function_a51510d63b8a632(struct) {
  alias = "";

  if(isDefined(struct.is_moving_melee)) {
    alias += self.is_moving_melee ? "move" : "static";

    if(istrue(self.is_moving_melee) != struct.is_moving_melee) {
      return;
    }
  }

  if(isDefined(struct.var_a0ba2bd8aec21d38)) {
    alias += "_" + struct.var_a0ba2bd8aec21d38;

    if(self._blackboard.movetype != struct.var_a0ba2bd8aec21d38) {
      return;
    }
  }

  return alias;
}

function private function_3301a5711e996c8(alias) {
  self function_695b8e1b655c2796("melee", alias);
}