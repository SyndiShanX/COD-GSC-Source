/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_266a29f99f6b0133.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_5cf687c0317fe818;
#using script_a968e45d71a4e1f;
#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_ec873ea782057a2f;

function private function_cfbb84b3d7bc65b8() {
  namespace_31c251633dac8f25::function_b3d11f85f69caa0b();
  namespace_245308063ee5298c::function_1a271bc94d1bf3be();
}

function function_c94fe648ad5b0806(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_cfbb84b3d7bc65b8);
  asm::asm_setmoveplaybackrate(1);
  namespace_31c251633dac8f25::function_95a8051f883fcad0();
  namespace_245308063ee5298c::function_5481f26e49e699f7();
  utility::ent_flag_set("zombie_asm_init_finished");
}