/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\zombie_loom\zombie_loom_asm.gsc
*******************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_2cd07641bf71242a;
#using script_359b0b3edb7487ee;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_8569d8b820026a34;

function precache(classname, aitypescriptbundle) {}

function private function_cfbb84b3d7bc65b8() {
  level.scr_anim[self.animname]["spawn"] = "spawn";
}

function function_b1c0bc59875b871b(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_cfbb84b3d7bc65b8);
  namespace_f9f4f8315bc0e2b7::function_c33a4b1dad2799ef();
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  self.var_8f42fb436afef718 = &namespace_1a55dd543f5bbf43::function_f91a43bc37888ed3;
  self.var_b8a25dd1082321c8 = 1;
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}