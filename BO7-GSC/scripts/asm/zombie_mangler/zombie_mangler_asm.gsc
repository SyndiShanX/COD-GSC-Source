/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\zombie_mangler\zombie_mangler_asm.gsc
*************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_1f827eec11f3e4ef;
#using script_2b848668600efa30;
#using script_2cd07641bf71242a;
#using script_33781ab60ef13663;
#using script_5b7daaca1fd43817;
#using script_620eb610e5593d47;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zombie_mangler_asm;

function private function_cfbb84b3d7bc65b8() {
  namespace_5aa19eac128c0939::function_b3d11f85f69caa0b();
  namespace_5327d50d93090f10::function_1a271bc94d1bf3be();
  namespace_7e2991bc3f84c62a::function_b53ccf032ed6922f();
  namespace_3d3dd05aed5a95f5::function_9271c5f8bee5dfe5();
  namespace_3cb33073a34a0c5::function_49b87c87a7705336();
}

function function_db80dea3cf0c80de(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_cfbb84b3d7bc65b8);
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  namespace_5aa19eac128c0939::function_e9589ffdd4f450e8();
  namespace_5327d50d93090f10::function_7d7ad2c29bd9547f();
  namespace_3d3dd05aed5a95f5::function_36d57df640523f04();
  namespace_3cb33073a34a0c5::function_a4690df0acaa849f();
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("walk", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}