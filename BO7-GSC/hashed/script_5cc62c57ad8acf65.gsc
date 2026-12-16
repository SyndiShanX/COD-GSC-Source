/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5cc62c57ad8acf65.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_1bfe8e965532ee8a;
#using script_2cd07641bf71242a;
#using script_33781ab60ef13663;
#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_32c5e23a555c0496;

function private function_cfbb84b3d7bc65b8() {
  function_a0e3f6f7797bd838();
  function_41d92e3a00d4cc79();
  namespace_7e2991bc3f84c62a::function_b53ccf032ed6922f(1);
  callback::get_template(self.animsetname) callback::add("on_is_moving_melee_changed", &on_is_moving_melee_changed);
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &on_move_speed_changed);
  level.scr_anim[self.animname]["spawn"] = "spawn";
  level.scr_anim[self.animname]["spawn_fast"] = "spawn_fast";
  level.scr_anim[self.animname]["emerge"] = "emerge";
  level.scr_anim[self.animname]["emerge_sprint"] = "emerge_sprint";
  level.scr_anim[self.animname]["emerge_attack"] = "emerge_attack";
  level.scr_anim[self.animname]["emerge_attack_hit"] = "emerge_attack_hit";
  level.scr_anim[self.animname]["emerge_attack_miss"] = "emerge_attack_miss";
  level.scr_anim[self.animname]["portal_jump_up"] = "portal_jump_up";
}

function function_8b0cbc74310f3dab(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;

  if(utility::ent_flag("zombie_asm_init_finished")) {
    return;
  }

  zombie_init::function_e6190305d0b4066a(&function_cfbb84b3d7bc65b8);
  self.asm.footsteps = spawnStruct();
  self.asm.footsteps.foot = "invalid";
  self.asm.footsteps.time = 0;
  self.asm.customdata = spawnStruct();
  asm::asm_setmoveplaybackrate(1);
  thread namespace_a50d654301397324::wander_listener();
  thread function_8496c725cdf8859e();
  variant_asm::function_1e9b4a2fe400d128("melee");
  namespace_1a55dd543f5bbf43::function_8a0f4b7fa246b2ae();
  namespace_ad26fae8b8e8dfb9::function_c33a4b1dad2799ef();
  callback::add("on_ai_init", &on_ai_init);
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("run", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}

function private function_8496c725cdf8859e() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_65b20bec77a97f2a");
    variant_asm::function_1e9b4a2fe400d128("move");
  }
}

function on_move_speed_changed(params) {
  variant_asm::function_1e9b4a2fe400d128("melee");
  variant_asm::function_1e9b4a2fe400d128("move");
}

function on_is_moving_melee_changed(params) {
  variant_asm::function_1e9b4a2fe400d128("melee");
  variant_asm::function_1e9b4a2fe400d128("move");
}

function function_41d92e3a00d4cc79() {
  variant_asm::function_84cb8a08b7472273("move", &function_83979130715e100f, &function_bf404fd24aab4c49);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("walk"), 2);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("run"), 2);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("walk", 1), 2);
  variant_asm::function_6ffb0fbe59bdcb82("move", function_39ca1a41b0038b36("run", 1), 2);
}

function private function_39ca1a41b0038b36(var_a0ba2bd8aec21d38, low_gravity) {
  struct = spawnStruct();
  struct.var_a0ba2bd8aec21d38 = var_a0ba2bd8aec21d38;
  struct.low_gravity = low_gravity;
  return struct;
}

function private function_83979130715e100f(struct) {
  alias = "";

  if(isDefined(struct.var_a0ba2bd8aec21d38)) {
    alias += struct.var_a0ba2bd8aec21d38;

    if(self._blackboard.movetype != struct.var_a0ba2bd8aec21d38) {
      return;
    }
  }

  var_b72bd3384fc872f5 = self function_86ed482450424a47();

  if(struct.low_gravity) {
    alias += "_lowg";

    if(var_b72bd3384fc872f5 >= 1) {
      return;
    }
  } else if(var_b72bd3384fc872f5 < 1) {
    return;
  }

  return alias;
}

function private function_bf404fd24aab4c49(alias) {
  self function_695b8e1b655c2796("move", alias);

  if(asm::asm_currentstatehasflag(self.asmname, "move")) {
    asm::asm_fireevent_internal(self.asmname, "loop_reroll_anim");
  }
}

function function_a0e3f6f7797bd838() {
  variant_asm::function_84cb8a08b7472273("melee", &function_a51510d63b8a632, &function_3301a5711e996c8);
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "walk"));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(1, "run"));
  variant_asm::function_6ffb0fbe59bdcb82("melee", function_774051f9d32fd993(0, undefined));
}

function private function_774051f9d32fd993(is_moving_melee, var_a0ba2bd8aec21d38) {
  struct = spawnStruct();
  struct.is_moving_melee = is_moving_melee;
  struct.var_a0ba2bd8aec21d38 = var_a0ba2bd8aec21d38;
  return struct;
}

function private function_a51510d63b8a632(struct) {
  alias = "";

  if(isDefined(struct.is_moving_melee)) {
    alias += self.is_moving_melee ? "move" : "static";

    if(istrue(self.is_moving_melee) != struct.is_moving_melee) {
      return;
    }
  }

  if(isDefined(struct.var_a0ba2bd8aec21d38)) {
    alias += "_" + struct.var_a0ba2bd8aec21d38;

    if(self._blackboard.movetype != struct.var_a0ba2bd8aec21d38) {
      return;
    }
  }

  return alias;
}

function private function_3301a5711e996c8(alias) {
  self function_695b8e1b655c2796("melee", alias);
}

function private function_115bcc58ebc20fb3(asmname, statename, params) {
  playFXOnTag(utility::getfx("mimic_hide_fx"), self, "j_spine4");
}