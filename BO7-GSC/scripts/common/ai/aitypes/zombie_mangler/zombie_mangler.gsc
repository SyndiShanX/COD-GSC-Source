/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_mangler\zombie_mangler.gsc
***********************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_1f827eec11f3e4ef;
#using script_2b848668600efa30;
#using script_5b7daaca1fd43817;
#using scripts\common\ai\aitypes\zombie_mangler\zombie_mangler_berserk.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_mangler\zombie_mangler_ranged_attack.gsc;
#using script_7b4d605886e29339;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace zombie_mangler;

function precache(classname, aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("mangler_weakpoint_impact_fx", settings.weakpointvfxpath);
  }
}

function private function_cfbb84b3d7bc65b8(params) {
  namespace_77941ede83766656::function_2f4c36b7552ab5e1();
  level.scr_anim[self.animname]["spawn"] = "spawn";
  zombie_melee::function_7919d25c0559f49a();
  namespace_5327d50d93090f10::function_34a612cca324de27();
  namespace_aef48b18f1c4d84c::function_20fe09ffbe284aa();
  namespace_3d3dd05aed5a95f5::function_721fd881a662eeaa();
  namespace_3cb33073a34a0c5::function_29a289a7493e0b07();
  callback::get_template(self.animsetname) callback::add("on_turned", &function_fd7643c56d126ffd);
  callback::get_template(self.animsetname) callback::add("shocked", &function_ce4fe5b7b95b73f6);
  callback::get_template(self.animsetname) callback::add("shocked_end", &function_f8cbef2738adcd18);
  callback::get_template(self.animsetname) callback::add("poisoned", &function_91e753b101229a2);
  callback::get_template(self.animsetname) callback::add("poisoned_end", &function_8c2a60ae74d8ce34);
  callback::get_template(self.animsetname) callback::add("wraith_burned", &function_9a92f215ba32b261);
  callback::get_template(self.animsetname) callback::add("wraith_burned_end", &function_c9afe0de75edf987);
  callback::get_template(self.animsetname) callback::add("burned", &function_2080c9a8a657bc17);
  callback::get_template(self.animsetname) callback::add("burned_end", &function_ef6cb4c9a207699d);
  callback::get_template(self.animsetname) callback::add("napalm_burned", &function_2b8879e19ccaeef3);
  callback::get_template(self.animsetname) callback::add("napalm_burned_thermite", &function_aa4be0297708a8fa);
  callback::get_template(self.animsetname) callback::add("napalm_burned_end", &function_8b959aabb4069e99);
  callback::get_template(self.animsetname) callback::add("pre_killed_body_cloned", &function_680728c211524b7a);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_78c9170d323acc08);
  callback::get_template(self.animsetname) callback::add("spawn_animscripted", &function_d0ea562ef9cbc373);
  callback::callback("on_zombie_mangler_first_init");
}

function function_db80dea3cf0c80de(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_cfbb84b3d7bc65b8);
  callback::add("on_zombie_ai_killed", &function_38785cc99319d6a4);
  zombie_melee::function_81d434ad7966b6f4();

  if(!self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.isdeathmangler || !self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4addb01d4538b29a) {
    namespace_aef48b18f1c4d84c::function_d52e82ec8be8e104();
  }

  self.var_d54138bfd4334f7d = 0;
  namespace_ac69c03f7b7eefc2::function_1ecd5bbc0727f63a();
  zombie_melee::function_2cc3729a3cdeadbf("walk", 85);
  zombie_melee::function_2cc3729a3cdeadbf("sprint", 175);
  namespace_77941ede83766656::function_e2c7d181400a305d();
  thread initscriptable();
  self.spawn_vfx = undefined;
  self function_786bb6aa1b76c7ee("unreachable_roar_cooldown", 10000);
  self enabletraversals(1, "zombie", "climb");
  return anim.success;
}

function initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();

  if(self isscriptable()) {
    if(self getscriptablepartstate("base") != "base_on_noeyes") {
      utility::function_32b24db3127bff40("base", "base_on");
    }
  }
}

function function_78c9170d323acc08(params) {
  if(isDefined(params.metabonename) && !metabone::is_metabone_destroyed(params.metabonename)) {
    playFX(utility::getfx("mangler_weakpoint_impact_fx"), params.vpoint);
  }
}

function private function_680728c211524b7a(params) {
  self.var_ee4496185273b139 = [];
  utility::function_32b24db3127bff40("base", "base_off");

  if(self.var_d54138bfd4334f7d && self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4d9464af93daa25c) {
    if(utility::function_32b24db3127bff40("j_weapon_spin", "destroyed_loot")) {
      self.var_ee4496185273b139["j_weapon_spin"] = "destroyed_loot";
    }
  } else if(utility::function_32b24db3127bff40("j_weapon_spin", "destroyed")) {
    self.var_ee4496185273b139["j_weapon_spin"] = "destroyed";
  }

  if(utility::function_32b24db3127bff40("armored_head", "destroyed")) {
    self.var_ee4496185273b139["armored_head"] = "destroyed";
  }

  if(utility::function_32b24db3127bff40("armored_torso", "destroyed")) {
    self.var_ee4496185273b139["armored_torso"] = "destroyed";
  }

  if(utility::function_32b24db3127bff40("armored_shoulder_left", "destroyed")) {
    self.var_ee4496185273b139["armored_shoulder_left"] = "destroyed";
  }

  if(utility::function_32b24db3127bff40("armored_leg_right", "destroyed")) {
    self.var_ee4496185273b139["armored_leg_right"] = "destroyed";
  }

  if(utility::function_32b24db3127bff40("armored_leg_left", "destroyed")) {
    self.var_ee4496185273b139["armored_leg_left"] = "destroyed";
  }
}

function private function_7967b606bd03ebf0(params) {
  body = zombie_utils::function_4e99fb1239980783(params);

  if(isDefined(body) && self.forceannihilate) {
    body endon(#"corpse_deleted");
    body callback::callback("on_annihilated");
    body utility::function_32b24db3127bff40("death", "death_annihilate");
    waitframe();
    body delete();
    return;
  }

  if(isDefined(body)) {
    if(!self.var_af3927c5d7ace5c0) {
      foreach(part, state in self.var_ee4496185273b139) {
        body setscriptablepartstate(part, state, 1);
      }

      body thread function_58af8eb4056b25c3();
    }

    if(utility::ent_flag("dark_aether_bubble")) {
      body utility::function_32b24db3127bff40("dark_aether_field_bubble", "dissolve");
      body thread function_e5af2c7270ada1f();
    }

    if(utility::ent_flag("dissolve_purple")) {
      body utility::function_32b24db3127bff40("reveal_death_purple", "reveal_death_purple");
      body thread function_190a8f11ccb740ee();
    }

    if(utility::ent_flag("burned")) {
      body utility::function_32b24db3127bff40("burned", "burned_on");
      body thread function_fc12a24729ef4e67();
    } else if(utility::ent_flag("napalm_burned")) {
      body utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
      body thread function_a67c6606a684a2dd();
    }

    body utility::function_32b24db3127bff40("base", "base_off");
  }
}

function private function_58af8eb4056b25c3() {
  self endon(#"corpse_deleted");
  wait 3;
  utility::function_7c10ea82c1e305b8("j_weapon_spin", "dead");
}

function private function_fc12a24729ef4e67() {
  self endon(#"corpse_deleted");
  wait 3;
  utility::function_7c10ea82c1e305b8("burned", "burned_off");
}

function private function_a67c6606a684a2dd() {
  self endon(#"corpse_deleted");
  wait 3;
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function private function_e5af2c7270ada1f() {
  self endon(#"corpse_deleted");
  wait 3;
  utility::function_32b24db3127bff40("dark_aether_field_bubble", "dark_aether_field_bubble_off");
}

function private function_190a8f11ccb740ee() {
  self endon(#"corpse_deleted");
  wait 3;
  self delete();
}

function private function_ce4fe5b7b95b73f6(var_e413418973ad5ea2) {
  utility::function_32b24db3127bff40("shocked", "shocked_on");
}

function private function_f8cbef2738adcd18(var_e413418973ad5ea2) {
  utility::function_7c10ea82c1e305b8("shocked", "shocked_off");
}

function private function_91e753b101229a2(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("poisoned", "poisoned_on");
}

function private function_8c2a60ae74d8ce34(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("poisoned");
  utility::function_7c10ea82c1e305b8("poisoned", "poisoned_off");
}

function private function_9a92f215ba32b261(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("wraith_burned", "wraith_burned_on");
}

function private function_c9afe0de75edf987(var_33fdfc6a4e62e0b3) {
  utility::ent_flag_clear("wraith_burned");
  utility::function_7c10ea82c1e305b8("wraith_burned", "wraith_burned_off");
}

function private function_2080c9a8a657bc17(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_32b24db3127bff40("burned" + var_7dddc60e0205506b, "burned_on");
}

function private function_ef6cb4c9a207699d(var_33fdfc6a4e62e0b3) {
  var_7dddc60e0205506b = var_33fdfc6a4e62e0b3.var_7dddc60e0205506b ?? "";
  utility::function_32b24db3127bff40("burned" + var_7dddc60e0205506b, "burned_off");
}

function private function_2b8879e19ccaeef3(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
}

function private function_aa4be0297708a8fa(var_33fdfc6a4e62e0b3) {
  utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on_thermite");
}

function private function_8b959aabb4069e99(var_33fdfc6a4e62e0b3) {
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function private function_fd7643c56d126ffd(var_75e7c1be4fd022be) {
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_12443844aa67f9b4) {
    namespace_ac69c03f7b7eefc2::function_dd6d54fa5b6feae8(0, 1);
  }
}

function private function_d0ea562ef9cbc373(params) {
  callback::callback("mangler_spawned");
  self endon(#"death");
  var_64d690f37c925a83 = 0.75;
  var_5b4eb9d63ae97db = 0.5;
  var_7a91a06fb8802f47 = 2;
  self hide();
  asm::freeze_ai();
  waitframe();
  self.spawn_vfx = spawnscriptable("scriptable_zombie_mangler_spawn", self.origin);
  self.spawn_vfx setscriptablepartstate("mangler_spawn_vfx", "spawn_loop");
  wait var_5b4eb9d63ae97db;
  self show();
  asm::unfreeze_ai();
  wait var_64d690f37c925a83;

  if(isDefined(self.spawn_vfx)) {
    self.spawn_vfx setscriptablepartstate("mangler_spawn_vfx", "deactivate");
  }

  wait var_7a91a06fb8802f47;

  if(isDefined(self.spawn_vfx)) {
    self.spawn_vfx freescriptable();
  }
}

function private function_38785cc99319d6a4(params) {
  if(isDefined(self.spawn_vfx)) {
    self.spawn_vfx freescriptable();
  }
}