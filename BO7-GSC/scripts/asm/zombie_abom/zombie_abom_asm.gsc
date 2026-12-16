/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\zombie_abom\zombie_abom_asm.gsc
*******************************************************/

#using script_13d927d1fbe8598c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_25a541cdebf5c6ce;
#using script_2cd07641bf71242a;
#using script_3b7ffa11ee92fc3;
#using script_4e131720d70aa378;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zombie_abom_asm;

function precache(classname, aitypescriptbundle) {
  namespace_ce58d65bf2615c99::function_c3efc774d7b1d266(aitypescriptbundle);
}

function private function_cfbb84b3d7bc65b8() {
  namespace_727d0e47a23f487a::function_b3d11f85f69caa0b();
  namespace_727d0e47a23f487a::function_fabff9bb707db7b5();
}

function function_9bcfe8897caa468d(asmname, statename, params) {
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
  namespace_727d0e47a23f487a::function_fa5b64614ddde5b1();
  namespace_de55c573adee23bd::function_e74110e76c179c50();
  namespace_a572abe18fc0aa97::function_c29e20c97d3c400e();
  namespace_ce58d65bf2615c99::function_6fa5f0b47cc14ae0();
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}