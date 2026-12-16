/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5b7daaca1fd43817.gsc
**********************************************/

#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;

#namespace namespace_3cb33073a34a0c5;

function function_49b87c87a7705336() {
  variant_asm::function_84cb8a08b7472273("barrage", &function_1feecf1f57daa832, &function_fd678c182309a0e0);
  variant_asm::function_6ffb0fbe59bdcb82("barrage", function_e16ccc14e2846a8b(0));
  variant_asm::function_6ffb0fbe59bdcb82("barrage", function_e16ccc14e2846a8b(1));
}

function function_29a289a7493e0b07() {
  callback::get_template(self.animsetname) callback::add("on_is_moving_barrage_changed", &on_is_moving_barrage_changed);
}

function function_a4690df0acaa849f() {
  variant_asm::function_1e9b4a2fe400d128("barrage");
}

function private on_is_moving_barrage_changed(params) {
  variant_asm::function_1e9b4a2fe400d128("barrage");
}

function private function_e16ccc14e2846a8b(is_moving) {
  struct = spawnStruct();
  struct.is_moving = is_moving;
  return struct;
}

function private function_1feecf1f57daa832(struct) {
  alias = "";

  if(isDefined(struct.is_moving)) {
    alias += self.var_5e03725da9ad3255 ? "walk" : "idle";

    if(istrue(self.is_moving) != struct.is_moving) {
      return;
    }
  }

  return alias;
}

function private function_fd678c182309a0e0(alias) {
  self function_695b8e1b655c2796("barrage", alias);
}