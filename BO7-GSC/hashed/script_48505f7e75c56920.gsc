/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_48505f7e75c56920.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\common\ai\aitypes\zombie_abom\zombie_abom_audio.gsc;
#using scripts\common\ai\aitypes\zombie_abom\zombie_abom_heads.gsc;
#using scripts\common\ai\aitypes\zombie_abom\zombie_abom_medal.gsc;
#using scripts\common\ai\aitypes\zombie_abom\zombie_abom_crawler_deploy.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_abom\zombie_abom_swallow.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\common\ai\aitypes\zombie_abom\zombie_abom_metabones;
#using scripts\common\callbacks;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_abom;

function private function_cfbb84b3d7bc65b8(params) {
  namespace_e9fbd333adcdcbb7::function_55915a3b2efceec8();
  zombie_melee::function_7919d25c0559f49a();
  namespace_4534ec50a27d4156::function_149e7962d78b5ea7();
  namespace_2c5c73b3013cc64a::function_b228961ab5415573();
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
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
  callback::get_template(self.animsetname) callback::add("on_turned", &function_fd7643c56d126ffd);
  callback::get_template(self.animsetname) callback::add(#"long_teleport", &function_aa62e405eca3c0f5);
  namespace_117dd5f91d46b96e::function_69609f334e1c25a7();
}

function function_9bcfe8897caa468d(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_cfbb84b3d7bc65b8);
  callback::add("on_zombie_init_restore_metabones", &restore_metabones);
  self.var_885001fb6c6706f8 = [];
  self.var_885001fb6c6706f8[0] = "head_le";
  self.var_885001fb6c6706f8[1] = "head_mid";
  self.var_885001fb6c6706f8[2] = "head_ri";
  namespace_4534ec50a27d4156::function_6881aad7c0f7bdff();
  zombie_melee::function_81d434ad7966b6f4();
  namespace_e9fbd333adcdcbb7::function_c1d2491007ce653e();
  namespace_2550b633082f1bd9::function_3da2363383bb66b2();
  namespace_2c5c73b3013cc64a::function_c2a5c0d0a695ccb();
  thread initscriptable();
  val::set("abom_pain", "pain", 0);
  thread function_aa471cb14aea02d2();
  metabone::set_metabone_state("head_mid", "open");
  metabone::set_metabone_state("head_ri", "open");
  metabone::set_metabone_state("head_le", "open");

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.candeploycrawler) {
    self function_786bb6aa1b76c7ee("can_deploy_crawler", 1);
  }

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_21f0139390ec205f) {
    thread function_f2976906a5c4f8c5();
  }

  self pushplayer(0);
  self function_ff32ea59b2119107();
  self.var_34257b16d1050bab = 0;
  self.allowfriendlyfire = 1;
  self enabletraversals(1, "zombie", "climb");
  var_228efc0bacfb0ff6 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_8f09538d57244ed1;
  self function_786bb6aa1b76c7ee("charge_attack_dist", var_228efc0bacfb0ff6);
  var_b9957765cd7c65a2 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_bc69ee620a959005;
  self function_786bb6aa1b76c7ee("charge_attack_min_dist", var_b9957765cd7c65a2);
  var_5c3dc222c1f188df = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5c3dc222c1f188df;
  self function_786bb6aa1b76c7ee("beam_attack_dist", var_228efc0bacfb0ff6);
  self.var_89cc06fcebe201a1 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_89cc06fcebe201a1;
  self.swallowdamagemultiplier = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.swallowdamagemultiplier;
  self.var_81239cbfa6fb7d8b = &function_a943c725a8657266;
  return anim.success;
}

function initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");

  if(self isscriptable()) {
    utility::function_32b24db3127bff40("base", "base_on");
    function_f057cead49acde33();
    thread spawn_reveal();
  }
}

function private restore_metabones(params) {
  metabone::restore_metabones(params.saved_metabones);
  zombie_abom_metabones::function_d1031e3042e173a5();
}

function ZombieAbomShouldRepositionAway(taskid, params) {
  var_784375078a3590b1 = 40000;
  var_c4355f8f73366b2c = 10000;

  if(isDefined(self.enemy)) {
    var_19da92795a74e7be = distance2dsquared(self.enemy.origin, self.origin);

    if(var_19da92795a74e7be < var_784375078a3590b1 && self.var_7635bb4a20511dc2) {
      return anim.success;
    }

    var_b0a681d77fccb76d = abs(self.enemy.origin[2] - self.origin[2]);

    if(var_19da92795a74e7be < var_c4355f8f73366b2c && var_b0a681d77fccb76d > sqrt(var_19da92795a74e7be)) {
      return anim.success;
    }
  }

  return anim.failure;
}

function private function_7967b606bd03ebf0(params) {
  body = zombie_utils::function_4e99fb1239980783(params);

  if(isDefined(body)) {
    body utility::function_32b24db3127bff40("death_reveal", "death_reveal");

    if(utility::ent_flag("dark_aether_bubble")) {
      body utility::function_32b24db3127bff40("dark_aether_field_bubble", "dissolve");
      body thread function_e5af2c7270ada1f();
    }

    if(utility::ent_flag("burned")) {
      body utility::function_32b24db3127bff40("burned", "burned_on");
    } else if(utility::ent_flag("napalm_burned")) {
      body utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
    }

    body endon(#"corpse_deleted");
    wait 2;
    body delete();
  }
}

function private is_explosive_damage(smeansofdeath) {
  if(smeansofdeath == "MOD_EXPLOSIVE" || smeansofdeath == "MOD_EXPLOSIVE_BULLET" || smeansofdeath == "MOD_GRENADE" || smeansofdeath == "MOD_GRENADE_SPLASH" || smeansofdeath == "MOD_PROJECTILE_SPLASH") {
    return true;
  }

  return false;
}

function private function_a943c725a8657266(var_e31c53eb403a02dd) {
  if(!self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_17f5b802bbd0062c && is_explosive_damage(var_e31c53eb403a02dd.smeansofdeath)) {
    return false;
  }

  return true;
}

function private function_aa471cb14aea02d2() {
  self endon(#"death");

  while(true) {
    in_bull_charge = istrue(self getaiblackboarddynamic("in_bull_charge"));

    if(in_bull_charge) {
      if(self.collide_with_ai) {
        self.collide_with_ai = 0;
      }
    } else if(!self.collide_with_ai) {
      self.collide_with_ai = 1;
    }

    waitframe();
  }
}

function private spawn_reveal(var_55d6198330851d6) {
  self endon(#"death");
  self clearpath();
  self setbtgoalstationary(0);
  self function_786bb6aa1b76c7ee("in_spawn_reveal", 1);

  if(var_55d6198330851d6) {
    waitframe();
  }

  if(!self.var_1c0e0c6ae48aa459) {
    utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal");
  } else {
    namespace_4534ec50a27d4156::function_46d7c08d843dc02f();
    utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal_audio_only");
  }

  if(utility::ent_flag("stealth_enabled")) {
    self.stealth_enabled = 0;
  }

  wait 1;

  if(!var_55d6198330851d6 && !self.var_1c0e0c6ae48aa459) {
    namespace_4534ec50a27d4156::function_46d7c08d843dc02f();
  }

  wait 1;
  self function_f2df0257c63f229("in_spawn_reveal");

  if(utility::ent_flag("stealth_enabled")) {
    self.stealth_enabled = 1;
  }

  utility::function_32b24db3127bff40("spawn_reveal", "off");
}

function private function_f057cead49acde33(var_55d6198330851d6) {
  if(!var_55d6198330851d6) {
    namespace_4534ec50a27d4156::function_d66ba3b0e131ffef();
  }

  utility::function_32b24db3127bff40("spawn_reveal", "off");
}

function private function_f2976906a5c4f8c5() {
  self endon(#"death");
  var_ac67e97247949e6d = 45;

  while(true) {
    in_bull_charge = istrue(self getaiblackboarddynamic("in_bull_charge"));

    if(!in_bull_charge) {
      var_3d59325a317e26b9 = length(self.velocity);

      if(var_3d59325a317e26b9 > 10) {
        var_46e46e7e7783a5e4 = vectorNormalize(self.velocity);
        var_a4e0f2ef8a40ae19 = self.origin + var_46e46e7e7783a5e4 * var_ac67e97247949e6d;
        radiusdamage(var_a4e0f2ef8a40ae19, var_ac67e97247949e6d, 1000, 1000, self, undefined, undefined, 1);
      }
    }

    wait 0.25;
  }
}

function private function_aa62e405eca3c0f5(params) {
  function_f057cead49acde33(1);
  thread spawn_reveal(1);
}

function private function_fd7643c56d126ffd(var_75e7c1be4fd022be) {
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");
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
  utility::function_32b24db3127bff40("burned", "burned_on");
}

function private function_ef6cb4c9a207699d(var_33fdfc6a4e62e0b3) {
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

function private function_e5af2c7270ada1f() {
  self endon(#"corpse_deleted");
  wait 3;
  utility::function_32b24db3127bff40("dark_aether_field_bubble", "dark_aether_field_bubble_off");
}