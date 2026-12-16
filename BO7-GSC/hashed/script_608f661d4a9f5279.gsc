/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_608f661d4a9f5279.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\common\callbacks;

#namespace namespace_7b1c2d73686554c8;

function function_7a6a165095e8e0e7() {
  callback::add(#"hash_ac987ecfe2199639", &function_4e4edebd2f80b333);
  callback::add(#"hash_1422ba4cf377766c", &function_cf427cb84375ca2);
}

function private function_4e4edebd2f80b333(params) {
  function_c4b6e3db0d23afd1();
  asm::asm_setstate("grab_chunk");
}

function private function_cf427cb84375ca2(params) {
  asm::asm_fireevent(self.asmname, "exit_loop");
}

function function_c4b6e3db0d23afd1() {
  self._blackboard.var_71e4226249c26ebf = self.var_dcb2774b443b5096.var_83b2651228d887a3;
  self._blackboard.var_b05be297c2f48b10 = self.var_dcb2774b443b5096.chunk.index;
}