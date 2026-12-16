/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_67afe04d68f7c69b.gsc
**********************************************/

#using script_177dfc9a7acea84c;
#using script_28903b44edf078c7;
#using script_3865eabfc59f0765;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_db3d7298451d05e3;

function private function_3816177cd7f1739() {
  namespace_98d7cf583afd0f05::function_21ae62668d5518e();
  namespace_aafbaa6bf95d91a9::function_b3d11f85f69caa0b();
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &on_move_speed_changed);
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["dig"] = "dig";
  level.scr_anim[self.animname]["drop"] = "drop";
  level.scr_anim[self.animname]["spawn_ground"] = "spawn_ground";
  level.scr_anim[self.animname]["howl"] = "howl";
  level.scr_anim[self.animname]["spawn_fast"] = "spawn";
}

function private function_cfcb72655ea3568a(var_fd93314a0fb374d7) {
  archetype = self.animsetname;
  flag_name = archetype + "_init_asm";

  if(utility::flag(flag_name)) {
    return;
  }

  utility::flag_set(flag_name);

  if(isDefined(var_fd93314a0fb374d7)) {
    self[[var_fd93314a0fb374d7]]();
  }
}

function function_f4e1780409d9f6f5(asmname, statename, params) {
  if(self.var_ebd4d0e07a669e54) {
    return;
  }

  self.var_ebd4d0e07a669e54 = 1;
  self.animname = self.animsetname;
  function_cfcb72655ea3568a(&function_3816177cd7f1739);
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::function_d82cb83c9c260d49(1);
  namespace_aafbaa6bf95d91a9::function_e874c8d5c91e020();
  namespace_f39cfc607cb105c2::function_4e89ce88f65464e3();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("dawg_asm_init_finished");
}

function private on_ai_init(params) {
  callback::remove("on_ai_init", &on_ai_init);
}

function private on_move_speed_changed(params) {
  movetype = asm::asm_getdemeanor();
  animrate = 1;

  if(movetype == "sprint") {
    animrate = self.var_128d0f326e6e2418.sprintanimrate;
  } else if(movetype == "run") {
    animrate = self.var_128d0f326e6e2418.runanimrate;
  } else if(movetype == "walk") {
    animrate = self.var_128d0f326e6e2418.walkanimrate;
  }

  asm::function_d82cb83c9c260d49(animrate);
}