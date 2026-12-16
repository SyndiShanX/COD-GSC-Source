/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_32afdce0bcb863d1.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_2cd07641bf71242a;
#using script_359b0b3edb7487ee;
#using script_4f7d7bc345ea15d2;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_96f7305c40cc74d;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_3b569b704e750bd2;

function private function_7db8204263687cfe() {
  namespace_c1b8689546c46bf1::function_6dd40c049ad344c0();
  namespace_1ce9f4c8d67c396e::function_d0eff41dd77b3b53();
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["deploy_drones"] = "deploy_drones";
  level.scr_anim[self.animname]["combat_engaged"] = "combat_engaged";
  level.scr_anim[self.animname]["combat_exit"] = "combat_exit";
  level.scr_anim[self.animname]["teleport"] = "teleport";
  level.scr_anim[self.animname]["shield_broken"] = "shield_broken";
  level.scr_anim[self.animname]["power_up"] = "power_up";
  level.scr_anim[self.animname]["power_down"] = "power_down";
}

function function_beddf72430c0f9c3(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_7db8204263687cfe);
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  namespace_1ce9f4c8d67c396e::function_829b97c27861c06b();
  namespace_c1b8689546c46bf1::function_a9a5253687bb1366();
  namespace_f9f4f8315bc0e2b7::function_c33a4b1dad2799ef();
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("walk", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}