/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4139c625b446185b.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_3f2e46ca21f2f697;

function private function_498159e8be1ea685() {
  level.scr_anim[self.animname]["spawn"] = "spawn";
}

function function_3cf2f7937a6dab9b(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_498159e8be1ea685);
  thread namespace_a50d654301397324::wander_listener();
  self.noragdoll = 1;
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}

function function_b3112ac8cd71014b(asmname, statename, params) {
  if(self.var_30b5e6fc9ca7628e) {
    alias = "charge_retract";
  } else {
    alias = 0;
  }

  return asm::asm_chooseanim(asmname, statename, alias);
}