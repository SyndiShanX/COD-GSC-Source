/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_callisto\zombie_callisto.gsc
***************************************************************/

#using scripts\aitypes\zombie_callisto\zombie_callisto_medal.gsc;
#using script_1b396f50949abc02;
#using script_2257e7d3e6c39148;
#using scripts\aitypes\zombie_callisto\zombie_callisto_audio.gsc;
#using script_38c251115537f16e;
#using script_3badb8914eb5ac16;
#using scripts\aitypes\zombie_callisto\zombie_callisto_melee_mode.gsc;
#using scripts\aitypes\zombie_callisto\zombie_callisto_wound.gsc;
#using scripts\aitypes\zombie_callisto\zombie_callisto_zombeehive.gsc;
#using scripts\aitypes\zombie_callisto\zombie_callisto_zombees.gsc;
#using scripts\aitypes\zombie_callisto\zombie_callisto_vehicle_attack.gsc;
#using script_7edf952f8921aa6b;
#using scripts\aitypes\zombie_callisto\zombie_callisto_roar.gsc;
#using scripts\aitypes\zombie_callisto\zombie_callisto_claw_attack.gsc;
#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;

#namespace zombie_callisto;

function precache(classname, aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("callisto_weakpoint_impact_fx", settings.weakpointvfx);
    utility::add_fx("callisto_armored_impact_fx", settings.armoredvfx);
  }
}

function private function_cfbb84b3d7bc65b8(params) {
  namespace_d52820dfbbcb4289::function_82e9556dc07c7882();
  zombie_melee::function_7919d25c0559f49a();
  namespace_5cf49b8f3a452c1f::function_24effdc384d55c98();
  namespace_7bf9c7d90634c36f::function_bb5e0c5b7f749444();
  namespace_2e1125f8d944324d::function_2add3f1f5708b07c();
  namespace_670e19bcbd034d70::function_480aceb42c1bc321();
  namespace_1b5e7367b79b210d::function_8086ecde4f36a364();
  namespace_21febee0fcc93708::function_b845eaef22236e9();
  namespace_90aceb6e9f9a25f::function_3aa66d7f880a42de();
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("shocked", &function_ce4fe5b7b95b73f6);
  callback::get_template(self.animsetname) callback::add("shocked_end", &function_f8cbef2738adcd18);
  callback::get_template(self.animsetname) callback::add("burned", &function_2080c9a8a657bc17);
  callback::get_template(self.animsetname) callback::add("burned_end", &function_ef6cb4c9a207699d);
  callback::get_template(self.animsetname) callback::add("napalm_burned", &function_2b8879e19ccaeef3);
  callback::get_template(self.animsetname) callback::add("napalm_burned_thermite", &function_aa4be0297708a8fa);
  callback::get_template(self.animsetname) callback::add("napalm_burned_end", &function_8b959aabb4069e99);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_fd7643c56d126ffd);
  callback::get_template(self.animsetname) callback::add(#"long_teleport", &function_aa62e405eca3c0f5);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_4caf5b9134c00a31);
  callback::get_template(self.animsetname) callback::add("on_brainrot_end", &function_16751232a9e10970);
  namespace_a6c7c7aed3163b5c::function_8d0fb4f96269b349();
}

function function_b7a9383cfa4294b7(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_cfbb84b3d7bc65b8);
  zombie_melee::function_81d434ad7966b6f4();
  namespace_d52820dfbbcb4289::function_e64eec7ba204378c();
  namespace_5cf49b8f3a452c1f::function_3cd74bdaae85e38e();
  namespace_7bf9c7d90634c36f::function_6e0aee664486fa7a();
  namespace_2e1125f8d944324d::function_314c7501d0310b82();
  namespace_670e19bcbd034d70::function_3b04f622940869d();
  namespace_1b5e7367b79b210d::function_f79343a86c2508da();
  namespace_21febee0fcc93708::function_90018a71767a3c15();
  namespace_9e49cac0d95a9f1c::function_b7dd498e4e63944b();
  namespace_96f746e657c877bf::function_db81cd93849689a8();
  thread initscriptable();
  val::set("callisto_pain", "pain", 0);
  val::set("spawn_healthbar_suppress", "show_healthbar", 0);
  thread function_faa0dd880eca331c();
  self pushplayer(0);
  self function_ff32ea59b2119107();
  self.var_34257b16d1050bab = 0;

  if(getdvarint(@ "hash_22e120690232d8bf", 0)) {
    self.var_2726e44ca10e0a06 = 0;
  }

  self.var_81239cbfa6fb7d8b = &function_a943c725a8657266;

  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.meleemode) {
    namespace_90aceb6e9f9a25f::function_e70a98b820ac4d10();
  }

  thread function_5618ef211db95cd5();
  thread function_583fcb0921e96869();

  if(level.var_b9b5070bae70d850) {
    thread function_8ee8e1211b34de95();
  }

  return anim.success;
}

function initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");

  if(self isscriptable()) {
    function_f057cead49acde33();
    thread spawn_reveal();
  }
}

function function_4b705a0e1a9137e8(value) {
  self function_786bb6aa1b76c7ee("zombeesattack_canattack", value ? 1 : 0);
  self.var_ea0339471f98d3c7 = !value;
}

function private function_7967b606bd03ebf0(params) {
  body = zombie_utils::function_4e99fb1239980783(params);

  if(isDefined(body)) {
    if(self.forceannihilate) {
      body endon(#"hash_11f59b57b3cf7b4f");
      body callback::callback("on_annihilated");
      body utility::function_32b24db3127bff40("death_explosion", "death_explosion");
      waitframe();
      body delete();
      return;
    }

    if(utility::ent_flag("dark_aether_bubble")) {
      body utility::function_32b24db3127bff40("dark_aether_field_bubble", "dissolve");
      body thread function_e5af2c7270ada1f();
    }

    if(utility::ent_flag("burned")) {
      body utility::function_32b24db3127bff40("burned", "burned_on");
    } else if(utility::ent_flag("napalm_burned")) {
      body utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
    } else if(utility::ent_flag("locust_ww_burned")) {
      body utility::function_32b24db3127bff40("burned_locust_ww", "burned_dead");
    } else if(utility::ent_flag("locust_ww_burned_pap")) {
      body utility::function_32b24db3127bff40("burned_locust_ww_pap", "burned_dead");
    }

    body endon(#"hash_11f59b57b3cf7b4f");
    body waittill(#"death_explode");
    body utility::function_32b24db3127bff40("death_explosion", "death_explosion");
    wait 0.2;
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

  if(isDefined(var_e31c53eb403a02dd.metabonename)) {
    return false;
  }

  return true;
}

function private function_faa0dd880eca331c() {
  self endon(#"death");

  while(true) {
    in_bull_charge = istrue(self getaiblackboarddynamic("in_charge"));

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

function private function_5618ef211db95cd5() {
  self endon(#"death");
  self.var_575d70818faf2548 = 0;

  while(true) {
    if(self.enemy) {
      target_pos = self.enemy.origin;
      var_f06c3d8143b76949 = self gettagorigin("j_head");
      var_ee6433c31961982d = target_pos - var_f06c3d8143b76949;
      var_ee6433c31961982d = vectorNormalize(var_ee6433c31961982d);
      forward = anglesToForward(self.angles);
      up = anglestoup(self.angles);
      var_46ed110873e6fddc = vectordot(var_ee6433c31961982d, up) * -1;
      var_ee6433c31961982d += var_46ed110873e6fddc * up;
      var_ee6433c31961982d = vectorNormalize(var_ee6433c31961982d);
      dot = clamp(vectordot(var_ee6433c31961982d, forward), -1, 1);
      var_1694f943e71c8674 = acos(dot);
      isleft = vectordot(vectorcross(forward, var_ee6433c31961982d), up) > 0;

      if(isleft) {
        yaw = var_1694f943e71c8674 * -1;
      } else {
        yaw = var_1694f943e71c8674;
      }

      yaw_delta = yaw - self.var_575d70818faf2548;

      if(abs(yaw_delta) < 5) {
        yaw = self.var_575d70818faf2548;
      } else {
        var_b5d0e89f86da10d9 = 200 * level.framedurationseconds;

        if(yaw_delta > 0) {
          if(var_b5d0e89f86da10d9 > yaw_delta) {
            var_b5d0e89f86da10d9 = yaw_delta;
          }

          yaw = self.var_575d70818faf2548 + var_b5d0e89f86da10d9;
        } else {
          if(var_b5d0e89f86da10d9 > yaw_delta * -1) {
            var_b5d0e89f86da10d9 = yaw_delta * -1;
          }

          yaw = self.var_575d70818faf2548 - var_b5d0e89f86da10d9;
        }
      }

      yaw = clamp(yaw, -65, 65);
      self function_536f8624346a747b(yaw);
      self.var_575d70818faf2548 = yaw;
    } else {
      self function_536f8624346a747b(0);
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
    utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal_audio_only");
  }

  if(utility::ent_flag("stealth_enabled")) {
    self.stealth_enabled = 0;
  }

  wait 1.5;
  val::reset("spawn_healthbar_suppress", "show_healthbar");
  self function_f2df0257c63f229("in_spawn_reveal");

  if(utility::ent_flag("stealth_enabled")) {
    self.stealth_enabled = 1;
  }

  if(!var_55d6198330851d6) {
    namespace_1b5e7367b79b210d::function_87b27756a8931417();
  }

  if(!self.var_698cf8d8d4a8cbb9 && !self.var_16f6f3f5b489a0a2) {
    utility::function_32b24db3127bff40("base", "base_on");
  }

  utility::function_32b24db3127bff40("spawn_reveal", "off");
}

function private function_f057cead49acde33(var_55d6198330851d6) {
  if(!var_55d6198330851d6) {
    namespace_1b5e7367b79b210d::function_dabab364c6f054aa();
  }

  utility::function_32b24db3127bff40("base", "base_off");
  utility::function_32b24db3127bff40("spawn_reveal", "off");
}

function private function_aa62e405eca3c0f5(params) {
  function_f057cead49acde33(1);
  thread spawn_reveal(1);
}

function private function_fd7643c56d126ffd(var_75e7c1be4fd022be) {
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");
  thread function_f28f2022b3f6ff6f();
  self function_786bb6aa1b76c7ee("zombeesattack_canattack", 0);
}

function private function_f28f2022b3f6ff6f() {
  self endon(#"death");
  wait 2;
  namespace_670e19bcbd034d70::function_9309d1e852c8479d();
}

function private function_16751232a9e10970(params) {
  utility::function_32b24db3127bff40("brainrot", "brainrot_off");

  if(self.var_c2c4733342e35fa9 > 0 && !istrue(self.var_ea0339471f98d3c7)) {
    self function_786bb6aa1b76c7ee("zombeesattack_canattack", 1);
  }
}

function private function_ce4fe5b7b95b73f6(var_e413418973ad5ea2) {
  utility::function_32b24db3127bff40("shocked", "shocked_on");
}

function private function_f8cbef2738adcd18(var_e413418973ad5ea2) {
  utility::function_7c10ea82c1e305b8("shocked", "shocked_off");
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

function private function_e5af2c7270ada1f() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 3;
  utility::function_32b24db3127bff40("dark_aether_field_bubble", "dark_aether_field_bubble_off");
}

function private function_4caf5b9134c00a31(params) {
  if(isDefined(params.metabonename)) {
    if(params.biscritical) {
      playFX(utility::getfx("callisto_weakpoint_impact_fx"), params.vpoint);
    } else {
      playFX(utility::getfx("callisto_armored_impact_fx"), params.vpoint);
    }
  }

  if(self.health < params.idamage && params.smeansofdeath == "MOD_CRUSH" && params.eattacker && params.eattacker vehicle::is_vehicle()) {
    self function_786bb6aa1b76c7ee("death_fast", 1);
  }

  if(!isDefined(self.var_becf6aec57a489d8) || gettime() > self.var_becf6aec57a489d8) {
    self.var_becf6aec57a489d8 = gettime() + utility::function_4b74c15943231980(5);

    if(self getaiblackboarddynamic("in_charge_loop")) {
      asm::function_7256f5ba459c840b("charge_loop_pain");
    } else {
      var_7fbc9caba037d6af = 0;
      angles = self.angles;
      origin = self.origin;

      if(isDefined(params.vpoint)) {
        to_point = params.vpoint - origin;
        right = anglestoright(angles);
        dot = vectordot(to_point, right);

        if(dot > 0) {
          var_7fbc9caba037d6af = 1;
        }
      }

      var_775686dcd1ed728d = var_7fbc9caba037d6af ? 1 : 2;
      self function_6ecae54580d8f0aa(1, var_775686dcd1ed728d);
    }

    utility::delaycallendon(5, "death", &function_6ecae54580d8f0aa, 0, 0);
  }
}

function private function_583fcb0921e96869() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_caac739e1a2307d");

    if(self) {
      self.currentpose = "stand";
    }
  }
}

function private function_8ee8e1211b34de95() {
  self endon(#"death");
  wait 5;
  start_time = gettime();

  while(self.var_66f3cbed3259b86f) {
    if(self && gettime() - start_time > 15000) {
      level notify(#"hash_278e8250b8dee365", self);
      break;
    }

    wait 5;
  }
}