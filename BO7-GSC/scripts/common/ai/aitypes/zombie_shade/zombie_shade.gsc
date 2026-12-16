/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_shade\zombie_shade.gsc
*******************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_284f405aa259887b;
#using script_3d43fcf748e46bdf;
#using scripts\common\ai\aitypes\shared\zombie\zombie_dismemberment.gsc;
#using script_50409b85a7ae7a30;
#using script_612512fe7c58049f;
#using scripts\common\ai\aitypes\zombie_shade\zombie_shade_loot_consume.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_ranged_attack.gsc;
#using script_7343985786c83be6;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;

#namespace zombie_shade;

function precache(classname, aitypescriptbundle) {
  var_4b4d72d84afd1ebd = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(var_4b4d72d84afd1ebd)) {
    namespace_e6fcb3aad44421aa::function_7018a1ac4427fc74(var_4b4d72d84afd1ebd);
  }
}

function private function_b9893aed75d07b8e(params) {
  zombie_melee::function_7919d25c0559f49a();
  namespace_e6fcb3aad44421aa::function_95e08da3ea5ef9fb();
  namespace_5b17cb78d88b124c::function_24302e29474904c1();
  namespace_9e12428219fe41b3::function_be94e63ff4741f52();
  namespace_4fdfa1d7fda5113b::function_45dd9f685e16e82a();
  namespace_c3fb2863ae32230a::function_9b70bb641b6d50cb();
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("zombie_melee", &function_f4c9b6e046ec6bc0);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_9aa35441ce7c4080);
  callback::get_template(self.animsetname) callback::add("burned", &function_2080c9a8a657bc17);
  callback::get_template(self.animsetname) callback::add("burned_end", &function_ef6cb4c9a207699d);
  callback::get_template(self.animsetname) callback::add("napalm_burned", &function_2b8879e19ccaeef3);
  callback::get_template(self.animsetname) callback::add("napalm_burned_thermite", &function_aa4be0297708a8fa);
  callback::get_template(self.animsetname) callback::add("napalm_burned_end", &function_8b959aabb4069e99);
  callback::get_template(self.animsetname) callback::add("shocked", &function_ce4fe5b7b95b73f6);
  callback::get_template(self.animsetname) callback::add("shocked_end", &function_f8cbef2738adcd18);
  callback::get_template(self.animsetname) callback::add("on_vortex_pull_changed", &function_7fdc2971cce4b3f4);
  callback::get_template(self.animsetname) callback::add("zombie_melee_pre", &namespace_c8cb952e01d6508f::function_7a571d3f337c9f5e);
}

function function_ba9c77c3543843ef(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  callback::add("on_first_ai_init", &function_b9893aed75d07b8e);
  self.var_878a729dd9083870 = "swipe_in";
  zombie_melee::function_2cc3729a3cdeadbf("walk", 130);
  zombie_melee::function_2cc3729a3cdeadbf("run", 200);
  zombie_melee::function_2cc3729a3cdeadbf("sprint", 260);
  zombie_melee::function_81d434ad7966b6f4();
  namespace_96f746e657c877bf::function_db81cd93849689a8();
  namespace_c8cb952e01d6508f::function_31600f8787f68800();

  if(self.var_d6894f01a36b4ff3.var_e1709a8e0b14d29b) {
    namespace_e6fcb3aad44421aa::function_de521bec0fc77943();
  }

  namespace_5b17cb78d88b124c::function_e8ae7dea0daf9bfd();
  namespace_9e12428219fe41b3::function_62cd38d58ba3649c();
  namespace_4fdfa1d7fda5113b::function_1fb6e22ae7e86384();
  thread initscriptable();
  return anim.success;
}

function private initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");

  if(self isscriptable()) {
    utility::function_32b24db3127bff40("base", "base_on");
    function_f057cead49acde33();
    thread spawn_reveal();
  }
}

function private function_f057cead49acde33() {
  utility::function_32b24db3127bff40("portal", "off");
}

function private spawn_reveal(var_55d6198330851d6) {
  self endon(#"death");
  self clearpath();
  self setbtgoalstationary(0);
  self function_786bb6aa1b76c7ee("in_spawn_reveal", 1);

  if(!self.var_1c0e0c6ae48aa459) {
    utility::function_32b24db3127bff40("portal", "portal");
  } else if(self.var_d29d3d6aae60e71e) {
    utility::function_32b24db3127bff40("portal", "portal_audio_only");
  }

  if(utility::ent_flag("stealth_enabled")) {
    self.stealth_enabled = 0;
  }

  utility::waittill_notify_or_timeout("shade_spawn_portal_end", 0.7);
  self function_f2df0257c63f229("in_spawn_reveal");
  asm_bb::bb_clearanimScripted();
  wait 0.5;

  if(utility::ent_flag("stealth_enabled")) {
    self.stealth_enabled = 1;
  }

  utility::function_32b24db3127bff40("portal", "off");
}

function private function_7967b606bd03ebf0(params) {
  body = zombie_utils::function_4e99fb1239980783(params);
  utility::function_32b24db3127bff40("base", "base_off");

  if(isDefined(body) && namespace_61dff66555a7651d::function_29164cae62119e2f(params.eattacker, params.shitloc, params.eattacker.currentprimaryweapon)) {
    body endon(#"hash_11f59b57b3cf7b4f");

    if(self.var_43c8b099cb9651b2) {
      if(isDefined(self.asmname)) {
        var_53c72034d2c5ef25 = "start_annihilate";
        statename = self asmgetcurrentstate(self.asmname);

        if(isDefined(statename)) {
          animid = asm::asm_getanim(self.asmname, statename);

          if(isDefined(animid)) {
            xanim = asm::asm_getxanim(statename, animid);

            if(isanimation(xanim)) {
              animlength = getanimlength(xanim);

              if(animhasnotetrack(xanim, var_53c72034d2c5ef25)) {
                frac = getnotetracktimes(xanim, var_53c72034d2c5ef25)[0];
                annihilate_time = animlength * frac;
              } else {
                annihilate_time = animlength * 0.5;
              }

              wait annihilate_time;
            }
          }
        }
      }
    }

    body callback::callback("on_annihilated");

    if(!self.var_a3a36028f994972a) {
      body utility::function_32b24db3127bff40("death", "death_annihilate");
    }

    wait 0.08;
    body delete();
    return;
  } else {
    body utility::function_32b24db3127bff40("death", "death");
  }

  if(isDefined(self) && isDefined(body)) {
    var_73b7de7f72e04734 = 5;
    upvec = anglestoup(body.angles);
    body.origin += var_73b7de7f72e04734 * upvec;

    if(utility::ent_flag("burned")) {
      body utility::function_32b24db3127bff40("burned", "burned_on");
      body thread function_fc12a24729ef4e67();
      return;
    }

    if(utility::ent_flag("napalm_burned")) {
      body utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
      body thread function_a67c6606a684a2dd();
      return;
    }

    if(utility::ent_flag("dissolve_purple")) {
      body utility::function_32b24db3127bff40("reveal_death_purple", "reveal_death_purple");
      return;
    }

    if(utility::ent_flag("locust_ww_burned")) {
      body utility::function_32b24db3127bff40("burned_locust_ww", "burned_dead");
      return;
    }

    if(utility::ent_flag("locust_ww_burned_pap")) {
      body utility::function_32b24db3127bff40("burned_locust_ww_pap", "burned_dead");
    }
  }
}

function private function_f4c9b6e046ec6bc0(params) {
  if(isDefined(params.var_2d2aab21299551f8) && params.var_2d2aab21299551f8 vehicle::is_vehicle()) {
    thread function_404c02bebf41ade1(params.msg);
  }
}

function private function_9aa35441ce7c4080(attacker) {
  zombie_utils::function_a8ce00e0448cb6f0("sprint", "turned", 26);
  utility::function_32b24db3127bff40("base", "base_off");
  utility::function_32b24db3127bff40("loot_consume_stage", "off");
  utility::function_7c10ea82c1e305b8("fog", "off");
  utility::function_32b24db3127bff40("brainrot", "brainrot_on");
}

function private function_404c02bebf41ade1(hand) {
  self endon(#"death");

  switch (hand) {
    case #"hash_da51cc36a471058":
      utility::function_32b24db3127bff40("swipe", "swipe_left");
      break;
    case #"hash_da2f35145aa58933":
      utility::function_32b24db3127bff40("swipe", "swipe_right");
      break;
  }

  wait 0.15;

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("swipe", "off");
  }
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

function private function_7fdc2971cce4b3f4(params) {
  var_619ecd6a2a05bd4e = 10;
  var_b886935ed2964a94 = 0.5;
  var_d5b33233990b74b4 = self._blackboard.vortexpullorigin + (0, 0, params.height);
  self.var_fe7f2e477eb71311 = 1;
  utility::waittill_notify_or_timeout("vortex_death_start", var_619ecd6a2a05bd4e);

  if(self._blackboard.var_431d45d5a00efc3d) {
    self settraversalattributes(self.origin, var_d5b33233990b74b4, self.angles, var_d5b33233990b74b4);
    utility::waittill_notify_or_timeout("vortex_center_reached", var_b886935ed2964a94);
    self.forceannihilate = 1;

    if(!self.var_bd3832dce50941ae && !val::get("damageshield")) {
      self kill(var_d5b33233990b74b4, params.grenade.owner, params.grenade, "MOD_CRUSH");
    }
  }
}