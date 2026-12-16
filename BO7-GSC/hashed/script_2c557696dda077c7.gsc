/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2c557696dda077c7.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_201ae0c900017e43;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_701cc3161aeaf522;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_f86c607aacab521f;

function private function_cfbb84b3d7bc65b8() {
  namespace_9ae48368584e99f5::function_6c6968735350f500();
  level.scr_anim[self.animname]["awakening"] = "awakening";
  level.scr_anim[self.animname]["intro"] = "intro";
}

function function_2d7ed0e5caf24240(asmname, statename, params) {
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
  namespace_9ae48368584e99f5::function_38bc849cd433b2a6();
  namespace_817b17979ad9848a::function_b992691c4ad426f();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}