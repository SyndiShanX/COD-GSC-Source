/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_f945c530220cb83.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_2cd07641bf71242a;
#using script_359b0b3edb7487ee;
#using script_612247297c9694c8;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_769dd81873f99e4f;
#using scripts\asm\asm;
#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_7ed411ace9805b9;

function private function_cfbb84b3d7bc65b8() {
  namespace_a60ccad3ba8b2b4f::function_8bf5e3edf86ea58d();
  namespace_14bc21a938ce7ab8::function_59a7855b0081fa78();
}

function function_81aa6d5dd7d092d8(asmname, statename, params) {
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
  variant_asm::function_1e9b4a2fe400d128("melee");
  namespace_14bc21a938ce7ab8::function_ec0eb07284e7852e();
  namespace_a60ccad3ba8b2b4f::function_fd93cdc54b527779();
  namespace_f9f4f8315bc0e2b7::function_c33a4b1dad2799ef();
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("sprint", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}