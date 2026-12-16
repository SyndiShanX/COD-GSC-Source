/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\zombie_base\zombie_base_asm.gsc
*******************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_26bf705f44166c60;
#using script_2cd07641bf71242a;
#using script_359b0b3edb7487ee;
#using script_386dce0c73a2fdd4;
#using script_55418e45f89bc1e0;
#using script_608f661d4a9f5279;
#using script_66f322ebddc9485b;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_78ded6cdfff8b056;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zombie_base_asm;

function private function_cfbb84b3d7bc65b8() {
  namespace_cea28acaed2cadc3::function_fe0238d0c9188fdb();
  namespace_9d5bb15c1f6db1c5::function_e1e16075b196fce1();
  namespace_4de6ef4948d8552c::function_8bc82ab7848e6db();
  namespace_e0174a7eeed30023::function_40dbc87214673ab();
  namespace_9f5c84ee2daca21b::function_fce13731a47753e3();
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &on_move_speed_changed);
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["spawn_hop"] = "spawn_hop";
  level.scr_anim[self.animname]["spawn_portal"] = "spawn_portal";
  level.scr_anim[self.animname]["spawn_pop"] = "spawn_pop";
  level.scr_anim[self.animname]["spawn_barrel_44"] = "spawn_barrel_44";
  level.scr_anim[self.animname]["spawn_barrel_48"] = "spawn_barrel_48";
  level.scr_anim[self.animname]["spawn_ceiling_112"] = "spawn_ceiling_112";
  level.scr_anim[self.animname]["spawn_ceiling_144"] = "spawn_ceiling_144";
  level.scr_anim[self.animname]["spawn_container_36"] = "spawn_container_36";
  level.scr_anim[self.animname]["spawn_container_4"] = "spawn_container_44";
  level.scr_anim[self.animname]["spawn_fireplace"] = "spawn_fireplace";
  level.scr_anim[self.animname]["spawn_fast"] = "spawn_fast";
  level.scr_anim[self.animname]["spawn_wall"] = "spawn_wall";
  level.scr_anim[self.animname]["spawn_trashbin"] = "spawn_trashbin";
  level.scr_anim[self.animname]["spawn_under_bed"] = "spawn_under_bed";
  level.scr_anim[self.animname]["spawn_under_bed_lower"] = "spawn_under_bed_lower";
  level.scr_anim[self.animname]["spawn_abom_crawler"] = "spawn_abom_crawler";
  level.scr_anim[self.animname]["spawn_bank_window_up_92_1"] = "spawn_bank_window_up_92_1";
  level.scr_anim[self.animname]["spawn_bank_window_up_92_2"] = "spawn_bank_window_up_92_2";
  level.scr_anim[self.animname]["spawn_bank_window_up_94_1"] = "spawn_bank_window_up_94_1";
  level.scr_anim[self.animname]["spawn_bank_window_up_94_2"] = "spawn_bank_window_up_94_2";
  level.scr_anim[self.animname]["nest_crawler_idle"] = "nest_crawler_idle";
  level.scr_anim[self.animname]["nest_crawler_idle_two_drop_01"] = "nest_crawler_idle_two_drop_01";
  level.scr_anim[self.animname]["nest_crawler_idle_two_drop_02"] = "nest_crawler_idle_two_drop_02";
  level.scr_anim[self.animname]["spawn_nest_crawler_single"] = "spawn_nest_crawler_single";
  level.scr_anim[self.animname]["spawn_nest_crawler_double_01"] = "spawn_nest_crawler_double_01";
  level.scr_anim[self.animname]["spawn_nest_crawler_double_02"] = "spawn_nest_crawler_double_02";
  level.scr_anim[self.animname]["humangun_turn_from"] = "humangun_turn_from";
  level.scr_anim[self.animname]["humangun_turn_into"] = "humangun_turn_into";
  level.scr_anim[self.animname]["humangun_turned_death_outro"] = "humangun_turned_death_outro";
  level.scr_anim[self.animname]["falling"] = "falling";
  level.scr_anim[self.animname]["jump_across_128"] = "jump_across_128";
  level.scr_anim[self.animname]["brainrot_bloat"] = "brainrot_bloat";
  level.scr_anim[self.animname]["spawn_crawlout"] = "spawn_crawlout";
  level.scr_anim[self.animname]["spawn_crawlout_slide"] = "spawn_crawlout_slide";
  level.scr_anim[self.animname]["spawn_crawlout_fast_and_slow"] = "spawn_crawlout_fast_and_slow";
  level.scr_anim[self.animname]["spawn_crawlout_slow"] = "spawn_crawlout_slow";
  level.scr_anim[self.animname]["spawn_crawlout_fast"] = "spawn_crawlout_fast";
  level.scr_anim[self.animname]["spawn_crawlout_fast_belly_down"] = "spawn_crawlout_fast_belly_down";
  level.scr_anim[self.animname]["spawn_shipwreck_hole_01"] = "spawn_shipwreck_hole_01";
  level.scr_anim[self.animname]["spawn_shipwreck_hole_02"] = "spawn_shipwreck_hole_02";
  level.scr_anim[self.animname]["dance"] = "dance";
  level.scr_anim[self.animname]["disciple_injection_grabbed"] = "disciple_injection_grabbed";
  level.scr_anim[self.animname]["disciple_injection_grabbed_loop"] = "disciple_injection_grabbed_loop";
  level.scr_anim[self.animname]["firestorm_tornado_spin"] = "firestorm_tornado_spin";
  level.scr_anim[self.animname]["scarab_cyclone_spin"] = "scarab_cyclone_spin";
}

function function_5e925bf657d963a(asmname, statename, params) {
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
  namespace_e0174a7eeed30023::function_a887d53ac5484b73();
  namespace_4de6ef4948d8552c::function_b2e725b07a9f19e3();
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  namespace_9d5bb15c1f6db1c5::init_pain();
  namespace_cea28acaed2cadc3::function_4e89ce88f65464e3();
  namespace_f9f4f8315bc0e2b7::function_c33a4b1dad2799ef();
  namespace_7b1c2d73686554c8::function_7a6a165095e8e0e7();
  function_e5a386dd46c294e5();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("walk", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}

function private on_move_speed_changed(params) {
  self._blackboard.var_a8b455f4d28765d = utility::array_random([1, 0]);
}

function private function_e5a386dd46c294e5() {
  if(self tagexists("j_brow_le_2")) {
    self setfacialvariantindex(2);
    return;
  }

  self setfacialvariantindex(1);
}