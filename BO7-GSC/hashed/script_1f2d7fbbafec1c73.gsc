/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1f2d7fbbafec1c73.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_2cd07641bf71242a;
#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_9add55567111158;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_b1a81cf6bd6853df;

function private function_b80edc60f9e6ee6f() {
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["spawn_fast"] = "spawn_fast";
  level.scr_anim[self.animname]["spawn_ejection_up"] = "spawn_ejection_up";
  level.scr_anim[self.animname]["spawn_ejection_forward"] = "spawn_ejection_forward";
  level.scr_anim[self.animname]["spawn_ejection_stationary"] = "spawn_ejection_stationary";
  level.scr_anim[self.animname]["spawn_portal"] = "spawn_portal";
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &on_move_speed_changed);
  namespace_55d38ee0bc42059f::function_5e4e942574025b35();
}

function function_bc5712cc209b5631(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_b80edc60f9e6ee6f);
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  namespace_55d38ee0bc42059f::function_d59f28fc40422831();
  thread namespace_a50d654301397324::wander_listener();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function function_e6afd8e763326d76(asmname, statename, params) {
  return (self._blackboard.var_e6eb6b873938dee6 & 3) == 0;
}

function private on_ai_init(params) {
  callback::remove("on_ai_init", &on_ai_init);
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
}

function private on_move_speed_changed(params) {
  if(params.move_speed == "sprint") {
    self.var_cdf48282bb6d1237 = 100;
    return;
  }

  self.var_cdf48282bb6d1237 = 75;
}