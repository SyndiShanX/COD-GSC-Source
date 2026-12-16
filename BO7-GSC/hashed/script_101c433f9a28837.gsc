/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_101c433f9a28837.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_2cd07641bf71242a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_ee229ad7da44d53;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_3966d6c8cf42d238;

function private function_41179d6d1fe7fefa() {
  namespace_4154dd0f3deedad4::function_cba7159554197958();
  namespace_4154dd0f3deedad4::function_d517b4a2bc50095b();
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["spawn_wall"] = "spawn_wall";
  level.scr_anim[self.animname]["spawn_air"] = "spawn_air";
  level.scr_anim[self.animname]["spawn_emergence"] = "spawn_emergence";
}

function ZombieParasiteInit(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_41179d6d1fe7fefa);
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  namespace_4154dd0f3deedad4::function_5cb401f61ccd0963();
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}