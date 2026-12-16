/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_757c5556b557b97d.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_2cd07641bf71242a;
#using script_359b0b3edb7487ee;
#using script_65058944addea649;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_7e9448c78316ed34;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_6c1da8b5ca4448b2;

function private function_b9893aed75d07b8e() {
  namespace_d598cc4fc9febb8e::function_c808d3dbda1b17ff();
  namespace_8af0ba1beb6dc587::function_db8e206ead09f245();
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["spawn_fast"] = "spawn_fast";
  level.scr_anim[self.animname]["disciple_injection_grabbed"] = "disciple_injection_grabbed";
  level.scr_anim[self.animname]["disciple_injection_grabbed_loop"] = "disciple_injection_grabbed_loop";
  level.scr_anim[self.animname]["disciple_injection_grabbed_alt"] = "disciple_injection_grabbed_alt";
  level.scr_anim[self.animname]["disciple_injection_grabbed_loop_alt"] = "disciple_injection_grabbed_loop_alt";
}

function function_ba9c77c3543843ef(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_b9893aed75d07b8e);
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  namespace_8af0ba1beb6dc587::function_d5ef8dc8452f4f41();
  namespace_d598cc4fc9febb8e::function_2c607e68bd32fcc7();
  namespace_f9f4f8315bc0e2b7::function_c33a4b1dad2799ef();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}