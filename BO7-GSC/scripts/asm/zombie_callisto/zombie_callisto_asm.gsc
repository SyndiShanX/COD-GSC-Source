/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\zombie_callisto\zombie_callisto_asm.gsc
***************************************************************/

#using script_14b386d73d058eb8;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_2cd07641bf71242a;
#using script_359b0b3edb7487ee;
#using script_4d3dfef7b417e476;
#using script_6390e8bc869949c0;
#using script_65b679adf331f917;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zombie_callisto_asm;

function precache(classname, aitypescriptbundle) {}

function private function_cfbb84b3d7bc65b8() {
  namespace_86e54fbc3f05670c::function_b3d11f85f69caa0b();
  namespace_cc86c045f1a79d83::function_1a271bc94d1bf3be();
  namespace_86e54fbc3f05670c::function_8036d421ebeee5c7();
  namespace_cc86c045f1a79d83::function_c43078902ff61814();
  namespace_c03bf35905186301::function_f3e294e7b0c8a1b4();
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["spawn_walk"] = "spawn_walk";
}

function function_b7a9383cfa4294b7(asmname, statename, params) {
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
  namespace_86e54fbc3f05670c::function_6be25feea714a05f();
  namespace_cc86c045f1a79d83::function_62e97a613ad1618a();
  namespace_c03bf35905186301::function_a68d8a3fe9797ed2();
  namespace_5a283ea68822d457::function_3cd74bdaae85e38e();
  namespace_f9f4f8315bc0e2b7::function_c33a4b1dad2799ef();
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}