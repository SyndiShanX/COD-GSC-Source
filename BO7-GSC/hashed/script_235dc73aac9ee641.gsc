/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_235dc73aac9ee641.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_9f87f343d85af4ba;

function private function_7198bda0f5479fd6() {
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["spawn_fast"] = "spawn_fast";
}

function function_a4ec5bc6cd9af548(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_7198bda0f5479fd6);
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  thread namespace_a50d654301397324::wander_listener();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}