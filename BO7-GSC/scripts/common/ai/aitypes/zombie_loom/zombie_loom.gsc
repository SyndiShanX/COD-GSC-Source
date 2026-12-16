/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_loom\zombie_loom.gsc
*****************************************************************/

#using script_1005a9f8fa0fdb60;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_56fb7c2044a9e31c;
#using scripts\common\ai\aitypes\zombie_loom\zombie_loom_ride.gsc;
#using script_6a9a620aff3ca20c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_ranged_attack.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\common\ai\aitypes\zombie_loom\zombie_loom_cocoon.gsc;
#using script_a6bb89f435fae48;
#using scripts\common\ai\aitypes\zombie_loom\zombie_loom_web.gsc;
#using script_caf88c4d4d9c8c3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_loom;

function precache(classname, aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);
  namespace_1d45a74674d60ef2::precache(aitypescriptbundle);
  namespace_d8b2e96388216f48::precache(aitypescriptbundle);
}

function private function_4133657288716b4a(params) {
  zombie_melee::function_7919d25c0559f49a();
  namespace_c6084db90b8ef4fd::function_a1e961123aed1e16();
  namespace_1d45a74674d60ef2::function_dac9152f7581d586();
  namespace_6ef28793ae1f2382::function_dac9152f7581d586();
  namespace_d8b2e96388216f48::function_dac9152f7581d586();
  namespace_cf0d4e89fe9acb1a::function_dac9152f7581d586();
  namespace_7ea4bba356fe0a27::function_dac9152f7581d586();
  namespace_364f9c151dd9d9e8::function_b19f39e07ee0d40d();
  callback::get_template(self.animsetname) callback::add("zombie_melee", &function_e605ecdb27e1ea3c);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_corpse_annihilated", &on_corpse_annihilated);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_c43ae7844f78ed94);
  callback::get_template(self.animsetname) callback::add("poisoned", &function_91e753b101229a2);
  callback::get_template(self.animsetname) callback::add("poisoned_end", &function_8c2a60ae74d8ce34);
  callback::get_template(self.animsetname) callback::add("wraith_burned", &function_9a92f215ba32b261);
  callback::get_template(self.animsetname) callback::add("wraith_burned_end", &function_c9afe0de75edf987);
  callback::get_template(self.animsetname) callback::add("burned", &function_2080c9a8a657bc17);
  callback::get_template(self.animsetname) callback::add("burned_end", &function_ef6cb4c9a207699d);
  callback::get_template(self.animsetname) callback::add("napalm_burned", &function_2b8879e19ccaeef3);
  callback::get_template(self.animsetname) callback::add("napalm_burned_thermite", &function_aa4be0297708a8fa);
  callback::get_template(self.animsetname) callback::add("napalm_burned_end", &function_8b959aabb4069e99);
  callback::get_template(self.animsetname) callback::add("shocked", &function_ce4fe5b7b95b73f6);
  callback::get_template(self.animsetname) callback::add("shocked_end", &function_f8cbef2738adcd18);
  callback::get_template(self.animsetname) callback::add("on_zombie_gutthrow", &function_f1d841513494a362);
  callback::get_template(self.animsetname) callback::add(#"hash_87f46f8c460bcb41", &function_fc3061f284ef097a);
  callback::get_template(self.animsetname) callback::add(#"traverse_teleport_anim_start", &function_a9fcd058fbc2fe5b);
  callback::get_template(self.animsetname) callback::add(#"hash_8c60cf7ff3361ec3", &function_c5607a00bfd97ebe);
  callback::get_template(self.animsetname) callback::add(#"hash_36e302e7fb41a8ea", &function_43cf23ab021b25b1);
  callback::get_template(self.animsetname) callback::add(#"hash_b267275f0fdee1e9", &function_7f7a815d3e454aea);
}

function function_b1c0bc59875b871b(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_4133657288716b4a);
  self.fnshouldplaypainanim = &function_9436f0886f568df9;
  zombie_melee::function_81d434ad7966b6f4();
  namespace_96f746e657c877bf::function_db81cd93849689a8();
  namespace_1d45a74674d60ef2::init();
  namespace_c6084db90b8ef4fd::function_af4a916af25428d0();
  namespace_6ef28793ae1f2382::init();
  namespace_d8b2e96388216f48::init();
  namespace_cf0d4e89fe9acb1a::init();
  namespace_7ea4bba356fe0a27::init();
  namespace_8d8cc5ae549765e3::init();
  thread initscriptable();
  return anim.success;
}

function function_a3dd2b45bc71cd28(weapon) {
  if(isDefined(weapon) && function_ec5e321fe43d2fc(weapon)) {
    return true;
  }

  if(self.var_65522105f3bdca37 || isDefined(self.var_bd22ba6c600a23a3) || self.forceannihilate || self.var_48960fedb514aedd) {
    return true;
  }

  return false;
}

function private initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");

  if(self isscriptable()) {
    utility::function_32b24db3127bff40("base", "base_on");
    utility::function_32b24db3127bff40("eye_glow", "default");
  }
}

function private function_e605ecdb27e1ea3c(params) {
  if(isDefined(params.var_2d2aab21299551f8)) {
    thread function_c97277d9dc4a067d();
  }
}

function private function_c97277d9dc4a067d() {
  self endon(#"death");
  utility::function_32b24db3127bff40("bite", "bite");
  wait 0.5;

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("bite", "off");
  }
}

function private function_7967b606bd03ebf0(params) {
  body = zombie_utils::function_4e99fb1239980783(params);
  utility::function_32b24db3127bff40("base", "base_off");

  if(isDefined(body)) {
    if(self.forceannihilate) {
      body endon(#"hash_11f59b57b3cf7b4f");
      body callback::callback("on_annihilated");
      body utility::function_32b24db3127bff40("death", "death_annihilate");
      wait 0.08;
      body delete();
      return;
    } else {
      body utility::function_32b24db3127bff40("death", "death");
    }

    if(isDefined(self)) {
      if(utility::ent_flag("burned")) {
        body utility::function_32b24db3127bff40("burned", "burned_on");
        body thread function_fc12a24729ef4e67();
      } else if(utility::ent_flag("napalm_burned")) {
        body utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
        body thread function_a67c6606a684a2dd();
      } else if(utility::ent_flag("dissolve_purple")) {
        body utility::function_32b24db3127bff40("reveal_death_purple", "reveal_death_purple");
      }

      body endon(#"hash_11f59b57b3cf7b4f");
      body waittill(#"death_explode");
      body utility::function_32b24db3127bff40("death", "death_annihilate");
      waitframe();
      body delete();
    }
  }
}

function private on_corpse_annihilated(params) {
  level endon(#"game_ended");
  corpse = params.corpse;

  if(isDefined(corpse)) {
    if(isDefined(params.annihilate_time)) {
      wait_time = params.annihilate_time - level.framedurationseconds;

      if(wait_time >= level.framedurationseconds) {
        wait wait_time;
      } else {
        waittillframeend();
      }
    }

    if(isDefined(corpse)) {
      corpse callback::callback("on_annihilated");
      corpse utility::function_32b24db3127bff40("death", "death_annihilate");
    }
  }
}

function private function_c43ae7844f78ed94(attacker) {
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");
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
  utility::function_7c10ea82c1e305b8("burned" + var_7dddc60e0205506b, "burned_off");
}

function private function_fc12a24729ef4e67() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 3;
  utility::function_7c10ea82c1e305b8("burned", "burned_off");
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

function private function_ce4fe5b7b95b73f6(var_e413418973ad5ea2) {
  utility::function_32b24db3127bff40("shocked", "shocked_on");
}

function private function_f8cbef2738adcd18(var_e413418973ad5ea2) {
  utility::function_7c10ea82c1e305b8("shocked", "shocked_off");
}

function private function_a67c6606a684a2dd() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 3.7;
  var_80f3576404b5eba0 = utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_dead");

  if(var_80f3576404b5eba0) {
    return;
  }

  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_end");
  wait 3;
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function private function_fc3061f284ef097a(params) {
  mover = params.mover;

  if(isDefined(self.var_41a3841fc2dd4012)) {
    self.var_41a3841fc2dd4012 utility::scriptable_setparententity(mover);
  }
}

function private function_a9fcd058fbc2fe5b(params) {
  if(self.traversestartnode) {
    utility::callsharedfunc(#"zombie", #"hash_f6e4eb2937988fb2", self.traversestartnode.origin);
  }

  self notify(#"traverse_teleport_anim_start");
  val::set("traverse_teleport", "damage", 0);
  utility::delaythreadendon(3, "traverse_teleport_anim_start", &function_c5607a00bfd97ebe, params);
}

function private function_c5607a00bfd97ebe(params) {
  val::reset_all("traverse_teleport");
}

function private function_43cf23ab021b25b1(params) {
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;

  if(settings.var_742f0fd8db8d6cc9 && settings.var_2f6f606546b00d83) {
    if(self.var_41a3841fc2dd4012) {
      self.var_41a3841fc2dd4012 utility::scriptable_clearparententity();
      self.var_41a3841fc2dd4012 freescriptable();
    }

    self.var_41a3841fc2dd4012 = spawnscriptable(settings.var_742f0fd8db8d6cc9, self.origin + (0, 0, 20));
    self.var_41a3841fc2dd4012 setscriptablepartstate(settings.var_2f6f606546b00d83, "on");
  }
}

function private function_7f7a815d3e454aea(params) {
  level endon(#"game_ended");

  if(self.var_41a3841fc2dd4012) {
    var_41a3841fc2dd4012 = self.var_41a3841fc2dd4012;
    settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
    part_name = settings.var_2f6f606546b00d83;
    var_41a3841fc2dd4012 utility::scriptable_clearparententity();
    self.var_41a3841fc2dd4012 = undefined;
    wait 0.2;

    if(var_41a3841fc2dd4012) {
      var_41a3841fc2dd4012 setscriptablepartstate(part_name, "off");
      var_41a3841fc2dd4012 freescriptable();
    }
  }
}

function private function_f1d841513494a362(params) {
  if(params.projectile) {
    params.projectile utility::function_32b24db3127bff40("spit", "aerial");
  }
}

function private function_9436f0886f568df9() {
  if(!self.allowpain) {
    return false;
  }

  if(!self.last_dmg_struct.biscritical) {
    return false;
  }

  if(self function_1b4c437a6367712b()) {
    return false;
  }

  return true;
}