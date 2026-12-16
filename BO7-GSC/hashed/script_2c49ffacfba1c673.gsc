/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2c49ffacfba1c673.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_2cd07641bf71242a;
#using script_311d9b04cdffeb58;
#using script_33781ab60ef13663;
#using script_5fbb037f63a7a8a1;
#using script_66a7f9a9ef6a225f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_d86e3408067bbcab;

function private function_cfbb84b3d7bc65b8() {
  namespace_5d23f6b6f9512991::function_b3d11f85f69caa0b();
  namespace_7e2991bc3f84c62a::function_b53ccf032ed6922f();
}

function function_578ab4484fe483c(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_cfbb84b3d7bc65b8);
  namespace_b82486f9cd0a65e8::function_3d8cd69a5c5394a0();
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  namespace_1dae79e17ca61fd8::function_3b3d31d75ef84a1d();
  namespace_5d23f6b6f9512991::function_df88713401cff0a2();
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("walk", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}