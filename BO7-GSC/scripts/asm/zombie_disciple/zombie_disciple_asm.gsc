/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\zombie_disciple\zombie_disciple_asm.gsc
***************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_2cd07641bf71242a;
#using script_3e4f26df9dc4b465;
#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using script_4d5690421d14cda9;
#using script_4fa22bc28608e9bd;
#using script_63647a1499c0ba49;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_7729cb692e91498a;
#using scripts\asm\asm;
#using scripts\asm\shared\utility;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zombie_disciple_asm;

function private function_cfbb84b3d7bc65b8() {
  namespace_5b988172ec655354::function_9461e7d5fe219c8f();
  namespace_d4e7a14ee55bd048::function_475849a0c68c6e47();
  namespace_6825c954c0756ce0::function_63f5a985c0b6a5bb();
  namespace_f2cf5f122ca519c4::function_b1296c984f82ea69();
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["spawn_fast"] = "spawn_fast";
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &on_move_speed_changed);
}

function function_93a92cb56526c031(asmname, statename, params) {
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
  thread namespace_a50d654301397324::wander_listener();
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  namespace_5b988172ec655354::function_8259331ba61c24d7();
  namespace_d4e7a14ee55bd048::function_f145b0eee0b6a1df();
  namespace_6825c954c0756ce0::function_2e8054c3da5c4603();
  namespace_f2cf5f122ca519c4::function_bbf58926498fae95();
  namespace_a081b0c1b6e9c2c7::function_a838a889f5a2fe3e();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}

function on_move_speed_changed(params) {
  self.var_cdf48282bb6d1237 = self aigetdesiredspeed();
}

function function_57d62453caad7632(asmname, statename, params) {
  alias = "death";

  if(issubstr(self.subclass, "skoll")) {
    alias += "_skoll";
  }

  deathanim = asm::asm_lookupanimfromalias(statename, alias);
  return deathanim;
}

function playdeathanim(asmname, statename, params) {
  self animmode("gravity");
  self animmode("angle deltas");
  utility::playanim(asmname, statename);
}

function function_3c87a8704927a1eb(asmname, statename, params) {
  thread namespace_f2cf5f122ca519c4::function_b2b1a6b340f26e77();
  asm::asm_playanimstate(asmname, statename, params);
}