/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1f827eec11f3e4ef.gsc
**********************************************/

#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;

#namespace namespace_3d3dd05aed5a95f5;

function function_9271c5f8bee5dfe5() {
  variant_asm::function_84cb8a08b7472273("shoot", &function_df4450ed1d513d49, &function_ba54aead6a9b2fc3);
  variant_asm::function_6ffb0fbe59bdcb82("shoot", function_3cb9785ade78985a(0));
  variant_asm::function_6ffb0fbe59bdcb82("shoot", function_3cb9785ade78985a(1));
}

function function_721fd881a662eeaa() {
  callback::get_template(self.animsetname) callback::add("on_is_moving_shoot_changed", &on_is_moving_shoot_changed);
}

function function_36d57df640523f04() {
  variant_asm::function_1e9b4a2fe400d128("shoot");
}

function private on_is_moving_shoot_changed(params) {
  variant_asm::function_1e9b4a2fe400d128("shoot");
}

function private function_3cb9785ade78985a(is_moving) {
  struct = spawnStruct();
  struct.is_moving = is_moving;
  return struct;
}

function private function_df4450ed1d513d49(struct) {
  alias = "";

  if(isDefined(struct.is_moving)) {
    alias += self.var_5e03725da9ad3255 ? "walk" : "idle";

    if(istrue(self.is_moving) != struct.is_moving) {
      return;
    }
  }

  return alias;
}

function private function_ba54aead6a9b2fc3(alias) {
  self function_695b8e1b655c2796("shoot", alias);
}