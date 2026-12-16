/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_55418e45f89bc1e0.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\common\callbacks;

#namespace namespace_9f5c84ee2daca21b;

function function_fce13731a47753e3() {
  callback::get_template(self.animsetname) callback::add("on_is_crawling_changed", &function_d30c67c7ce7c5438);
}

function private function_d30c67c7ce7c5438(params) {
  asm::asm_fireevent_internal(self.asmname, "loop_reroll_anim");
}