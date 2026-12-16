/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_15dcfcf56850a061.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_projectile_attack.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_8dea5789722e5a9a;

function private function_caae7d151750f60e() {
  level.scr_anim[self.animname]["spawn"] = "spawn";
}

function function_4692ae2e620caedb(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_caae7d151750f60e);
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  thread namespace_a50d654301397324::wander_listener();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}

function function_78cd6de62f87cb3a() {
  if(!zombie_stun::is_stunned() && !self isintraverse() && isalive(self) && val::get("special_pain")) {
    asm::function_7256f5ba459c840b("special_pain_in");
    thread enraged();
  }
}

function private enraged() {
  self endon(#"death");
  zombie_utils::function_a8ce00e0448cb6f0("sprint", "enraged", 32);
  namespace_9de97735f5f4d7e7::function_156d3dd545c921f6(0);
  val::set("enraged", "pain", 0);
  val::set("enraged", "special_pain", 0);
  val::set("enraged", "collide_with_ai_allies_smaller", 0);
  self.is_enraged = 1;

  if(self.var_d6894f01a36b4ff3.knockdowndata_list.size > 0 && !self.var_d6894f01a36b4ff3.var_cf239a32f7448dd1) {
    thread zombie_knockdown::function_a0c03faf3694150c(&function_41bc93ab79676430);
  }

  wait 30;
  zombie_utils::function_a8ce00e0448cb6f0(undefined, "enraged", 30);
  namespace_9de97735f5f4d7e7::function_156d3dd545c921f6(1);
  val::reset_all("enraged");
  self.is_enraged = 0;
}

function private function_41bc93ab79676430() {
  return self.is_enraged;
}