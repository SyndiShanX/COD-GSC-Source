/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_159e69834267c720.gsc
**********************************************/

#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;

#namespace namespace_e60d35adb067df4c;

function function_1a271bc94d1bf3be() {
  variant_asm::function_84cb8a08b7472273("melee", &function_a51510d63b8a632, &function_3301a5711e996c8);
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(0, undefined));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "run"));
}

function function_40dbc87214673ab() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &function_9a3d098ed2ca3931);
  callback::get_template(self.animsetname) callback::add("on_is_moving_melee_changed", &function_e0d499c13803af86);
}

function function_a887d53ac5484b73() {
  variant_asm::function_1e9b4a2fe400d128("melee");
}

function private function_9a3d098ed2ca3931(params) {
  variant_asm::function_1e9b4a2fe400d128("melee");
}

function private function_e0d499c13803af86(params) {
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

  return alias;
}

function private function_3301a5711e996c8(alias) {
  self function_695b8e1b655c2796("melee", alias);
}