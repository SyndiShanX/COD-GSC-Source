/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14679e7a43e3b3df.gsc
**********************************************/

#using script_1301524c1c5465db;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_2cd07641bf71242a;
#using script_6b518f9d5a2dd127;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_6059935e64a2f11e;

function private function_b6861f92da3ebf0c() {
  namespace_f8183ce4e15db3da::function_b1c1009e68f9b112();
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["spawn_fast"] = "spawn_fast";
  level.scr_anim[self.animname]["spawn_wall"] = "spawn_wall";
  level.scr_anim[self.animname]["spawn_standing_emergence"] = "spawn_standing_emergence";
  level.scr_anim[self.animname]["spawn_collapsing_emergence"] = "spawn_collapsing_emergence";
  level.scr_anim[self.animname]["scare_jump_01"] = "scare_jump_01";
  level.scr_anim[self.animname]["scare_jump_02"] = "scare_jump_02";
}

function function_c27b70c619647d79(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_b6861f92da3ebf0c);
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  namespace_f8183ce4e15db3da::function_c4bf1580944a5f2d();
  namespace_c05812b5323b8226::function_1f500bb4115a98bf();
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}