/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4a5a8586d7503689.gsc
**********************************************/

#using script_1336e8b6e220bbfa;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_23b580b08abe064f;
#using script_2cd07641bf71242a;
#using script_359b0b3edb7487ee;
#using script_3fe2c7524c8d3505;
#using script_56e851046f535a9a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_c3910d8a18f974f4;

function private function_cfbb84b3d7bc65b8() {
  namespace_ed4c2a26601f5317::function_1a271bc94d1bf3be();
  namespace_6d185782b9282850::function_b3d11f85f69caa0b();
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &on_move_speed_changed);
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["dig"] = "dig";
  level.scr_anim[self.animname]["drop"] = "drop";
  level.scr_anim[self.animname]["spawn_ground"] = "spawn_ground";
  level.scr_anim[self.animname]["howl"] = "howl";
  level.scr_anim[self.animname]["spawn_fast"] = "spawn";
  level.scr_anim[self.animname]["disciple_injection_grabbed"] = "disciple_injection_grabbed";
  level.scr_anim[self.animname]["disciple_injection_grabbed_loop"] = "disciple_injection_grabbed_loop";
}

function function_cc6153da512d645(asmname, statename, params) {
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
  namespace_ed4c2a26601f5317::function_a887d53ac5484b73();
  namespace_6d185782b9282850::function_cdd2fa3f31a30359();
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  namespace_5e5380f1b9942207::function_4e89ce88f65464e3();
  namespace_73f2f17a4719eb02::function_40f9f4a88d18fa15();
  namespace_f9f4f8315bc0e2b7::function_c33a4b1dad2799ef();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  if(self._blackboard.var_e9288b4c21f355a9 >= (self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6baf80f51bf165e3 ?? 1)) {
    zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  } else {
    zombie_utils::function_a8ce00e0448cb6f0("run_slow", "aitype_default", 0);
  }

  callback::remove("on_ai_init", &on_ai_init);
}

function private on_move_speed_changed(params) {}