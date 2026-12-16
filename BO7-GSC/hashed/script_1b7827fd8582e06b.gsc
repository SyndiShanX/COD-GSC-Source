/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b7827fd8582e06b.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_2cd07641bf71242a;
#using script_4046370003980477;
#using script_5fbb037f63a7a8a1;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_4f3c66d228bf358f;

function private function_f8cdf8e79ef07eb1() {
  namespace_456e43ba4bdef145::function_7c1f29ee2fca907e();
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["spawn_fast"] = "spawn_fast";
  level.scr_anim[self.animname]["disciple_injection_grabbed"] = "disciple_injection_grabbed";
  level.scr_anim[self.animname]["disciple_injection_grabbed_loop"] = "disciple_injection_grabbed_loop";
}

function function_8c30141cd5f1d75(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_f8cdf8e79ef07eb1);
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  namespace_456e43ba4bdef145::function_31eb7bc29d95f488();
  namespace_b82486f9cd0a65e8::function_3d8cd69a5c5394a0(64);
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}