/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_amalgam\zombie_amalgam.gsc
***********************************************************************/

#using script_142c4b49b738e3d8;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_18a87900fcfe1bc;
#using script_2421dcafb2a93ef1;
#using scripts\common\ai\aitypes\zombie_amalgam\zombie_amalgam_parts.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_ranged_attack.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using script_f5fde6d7a94a9dc;
#using scripts\asm\asm;
#using scripts\asm\shared\variant_asm;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_amalgam;

function precache(classname, aitypescriptbundle) {
  namespace_93f06825aa3be410::function_813e8d5ae56f2a4b(aitypescriptbundle);
  var_4b4d72d84afd1ebd = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(var_4b4d72d84afd1ebd)) {
    utility::add_fx("amalgam_death_ground_fx", var_4b4d72d84afd1ebd.var_b8d49ee554b382d);
    utility::add_fx("amalgam_death_small_ground_fx", var_4b4d72d84afd1ebd.var_92366a2ab00f3280);
  }
}

function function_cfbb84b3d7bc65b8(params) {
  zombie_melee::function_7919d25c0559f49a();
  namespace_ef593377fdc8b4e0::function_459d42e2661e79e3();
  namespace_22232c840a00551b::function_840215f8bcd481f6();
  namespace_e34daa855be4fe3c::function_1026e8c0b4ce793b();

  function_4b5fa99d38797d94();

  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_3df69063bb77d164);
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
  callback::get_template(self.animsetname) callback::add("on_brainrot_end", &function_16751232a9e10970);
  namespace_35a15686b39cfad9::function_3e2ebd0315b2a350();
}

function function_81aa6d5dd7d092d8(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_cfbb84b3d7bc65b8);
  callback::add("on_zombie_init_restore_metabones", &namespace_ef593377fdc8b4e0::restore_metabones);
  zombie_melee::function_81d434ad7966b6f4();
  namespace_96f746e657c877bf::function_db81cd93849689a8();
  namespace_e34daa855be4fe3c::function_5476908442011883();
  namespace_22232c840a00551b::function_b6cd61cbc2cd5470();
  thread namespace_ef593377fdc8b4e0::function_4e46a3d0e07dd43b();
  thread function_a071100741971776();
  self function_10006c8216ad87fd("focus_behaviors", "fsm", "no_focus");
  self function_ff32ea59b2119107();
  self.var_fa5af4b8fd716cf5 = 0;
  self.var_20117f0b983110f3 = gettime() + self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1cf7d5666acd07a4 * 1000;
  self.allowpain = 0;
  self.allowfriendlyfire = 1;
  self._blackboard.var_224d529c5512a171 = 1;
  self.nododgemove = 1;

  if(!isDefined(level.var_9335940a4e492645)) {
    level.var_9335940a4e492645 = 0;
  }

  level.var_9335940a4e492645++;
  val::set("amalgam_init", "damage_knockback", 0);
  thread function_e036d053e06747ff();
  return anim.success;
}

function private function_a071100741971776() {
  self endon(#"death");
  self function_786bb6aa1b76c7ee("in_spawn_reveal", 1);
  utility::flag_wait("scriptables_ready");
  waitframe();
  var_4fa532b4c6657721 = 0;

  if(self.var_a96031a01ed6e18c) {
    asm::function_7256f5ba459c840b("roar_in");
  }

  if(self isscriptable()) {
    utility::function_32b24db3127bff40("base", "base_on");

    if(self.var_a96031a01ed6e18c) {
      utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal_evo");
    } else if(!self.var_1c0e0c6ae48aa459) {
      utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal");
    } else {
      utility::function_32b24db3127bff40("spawn_reveal", "spawn_reveal_audio_only");
    }

    wait 1;
    utility::function_32b24db3127bff40("spawn_reveal", "off");
  }

  self function_f2df0257c63f229("in_spawn_reveal");
}

function private function_e036d053e06747ff() {
  self endon(#"death");
  ai_settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  wait ai_settings.var_20a0b2d46b6b1b96;

  while(true) {
    if(self.team != "team_hundred_eighty_nine" && !zombie_utils::function_bf1464d09f4e4b40() && self.health < self.maxhealth && self.var_fa5af4b8fd716cf5 < gettime()) {
      target = function_34444a2421806e2a();

      if(isDefined(target)) {
        function_d201b3984f6f0a46(target);
        wait ai_settings.var_ba57255e7169f6e;

        if(self.team == "team_hundred_eighty_nine") {
          function_9db3d608d28ba510();
        }

        wait max(1, ai_settings.var_20a0b2d46b6b1b96 - ai_settings.var_ba57255e7169f6e);
      }
    }

    waitframe();
  }
}

function function_d201b3984f6f0a46(target_ent) {
  assert(!zombie_utils::function_bf1464d09f4e4b40());
  self.var_dae90b63fe19f38d = self.team;
  self.team = "team_hundred_eighty_nine";
  utility::callsharedfunc(#"ai", #"hash_d1ade7b3c059cba9", "amalgam_opportunistic_attack", 1);

  if(isDefined(target_ent)) {
    zombie_utils::function_943c4490a2b966c8(target_ent, "opportunistic_target", 99999);
  }

  utility::ent_flag_set("opportunistic_attack");
}

function function_9db3d608d28ba510(var_3ec7444e5bce7d0a) {
  self.team = var_3ec7444e5bce7d0a ?? self.var_dae90b63fe19f38d;
  assert(self.team);
  utility::callsharedfunc(#"ai", #"hash_d1ade7b3c059cba9", "amalgam_opportunistic_attack", 0);
  zombie_utils::function_943c4490a2b966c8(undefined, "opportunistic_target", 99999);
  variant_asm::function_1e9b4a2fe400d128("melee");
  utility::ent_flag_clear("opportunistic_attack");
}

function private function_34444a2421806e2a() {
  ai_settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_d3bf5c32e7a64eb1 = getaispeciesarray("all", "zombie");
  var_3c2c994a35a134cf = undefined;
  var_f8703a0a2b0bbafc = squared(ai_settings.var_ff117d8293aa2ce4);

  foreach(zombie in var_d3bf5c32e7a64eb1) {
    var_6ac1ac36fa586b4e = zombie.origin - self.origin;
    dist_sqr = lengthsquared(var_6ac1ac36fa586b4e);

    if(dist_sqr >= var_f8703a0a2b0bbafc) {
      continue;
    }

    if(!namespace_93f06825aa3be410::function_af2f4170c8a8cf2(zombie)) {
      continue;
    }

    if(absangleclamp180(vectortoyaw(var_6ac1ac36fa586b4e) - self.angles[1]) > ai_settings.var_a20fed1fcca495a) {
      continue;
    }

    var_3c2c994a35a134cf = zombie;
    var_f8703a0a2b0bbafc = dist_sqr;
  }

  return var_3c2c994a35a134cf;
}

function function_3df69063bb77d164(params) {
  level.var_9335940a4e492645 = int(max(level.var_9335940a4e492645 - 1, 0));
}

function private function_7967b606bd03ebf0(params) {
  var_d85b3a96021e46b9 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.deathduration;
  var_65f5be31372bc0db = istrue(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_19a690b105e873ca);
  var_e2ea26ca9ad15079 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_66c04861d54b87d0;
  var_377e93c56edb1234 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e2450f3d61711e4b;
  var_ed4b789c9c9e31f5 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3505e19679ea919d;
  utility::function_32b24db3127bff40("base", "base_off");
  body = zombie_utils::function_4e99fb1239980783(params);

  if(isDefined(body)) {
    body endon(#"hash_11f59b57b3cf7b4f");
    body utility::function_32b24db3127bff40("base", "base_off");

    if(utility::ent_flag("burned")) {
      body utility::function_32b24db3127bff40("burned", "burned_on");
      body thread function_fc12a24729ef4e67();
    } else if(utility::ent_flag("napalm_burned")) {
      body utility::function_32b24db3127bff40("napalm_burned", "napalm_burned_on");
      body thread function_a67c6606a684a2dd();
    }

    var_a9e3af4960ea5384 = self.forceannihilate || zombie_traverse::is_traversing();

    if(!var_a9e3af4960ea5384) {
      if(var_65f5be31372bc0db) {
        ground_pos = utility::drop_to_ground(self.origin, 30, -100);

        if(isDefined(ground_pos)) {
          result = body function_3c07db10baab63d2(var_377e93c56edb1234);

          if(result.normal != (0, 0, 0)) {
            if(result.dist_sqr < squared(var_ed4b789c9c9e31f5)) {
              var_62e858c45bbf3f11 = utility::getfx("amalgam_death_small_ground_fx");
            } else {
              var_62e858c45bbf3f11 = utility::getfx("amalgam_death_ground_fx");
            }

            if(var_62e858c45bbf3f11) {
              body utility::function_32b24db3127bff40("death_reveal", "death_reveal");
              wait var_e2ea26ca9ad15079;
              right_dir = anglestoright(self.angles);
              forward_dir = vectorcross(result.normal, right_dir);
              playFX(var_62e858c45bbf3f11, ground_pos, forward_dir, result.normal);
              wait var_d85b3a96021e46b9 - var_e2ea26ca9ad15079;
            } else {
              var_a9e3af4960ea5384 = 1;
            }
          }
        } else {
          body utility::function_32b24db3127bff40("death_reveal", "death_reveal");
          wait var_d85b3a96021e46b9;
        }
      }
    }

    if(var_a9e3af4960ea5384) {
      body utility::function_32b24db3127bff40("death_reveal", "annihilate");
      wait 0.1;
    }

    body delete();
  }
}

function private function_3c07db10baab63d2(radius, var_d4618b70ea2e3eee) {
  if(radius > 0) {
    var_9ee49467df47d990 = function_a6bb151d99eb43a3(anglesToForward(self.angles), radius, var_d4618b70ea2e3eee);

    if(isDefined(var_9ee49467df47d990) && var_9ee49467df47d990.pos_a != var_9ee49467df47d990.pos_b) {
      var_630da1a0fc4ca10b = function_a6bb151d99eb43a3(anglestoright(self.angles), radius, var_d4618b70ea2e3eee);

      if(isDefined(var_630da1a0fc4ca10b) && var_630da1a0fc4ca10b.pos_a != var_630da1a0fc4ca10b.pos_b) {
        var_c64ed4735dd6711b = var_9ee49467df47d990.pos_a - var_9ee49467df47d990.pos_b;
        var_6259e4026b853a4e = var_630da1a0fc4ca10b.pos_a - var_630da1a0fc4ca10b.pos_b;
        ground_normal = vectorNormalize(vectorcross(var_6259e4026b853a4e, var_c64ed4735dd6711b));
        min_dist_sqr = squared(radius);
        dist_sqr = distancesquared(self.origin, var_9ee49467df47d990.pos_a);

        if(dist_sqr < min_dist_sqr) {
          min_dist_sqr = dist_sqr;
        }

        dist_sqr = distancesquared(self.origin, var_9ee49467df47d990.pos_b);

        if(dist_sqr < min_dist_sqr) {
          min_dist_sqr = dist_sqr;
        }

        dist_sqr = distancesquared(self.origin, var_630da1a0fc4ca10b.pos_a);

        if(dist_sqr < min_dist_sqr) {
          min_dist_sqr = dist_sqr;
        }

        dist_sqr = distancesquared(self.origin, var_630da1a0fc4ca10b.pos_b);

        if(dist_sqr < min_dist_sqr) {
          min_dist_sqr = dist_sqr;
        }

        if(var_d4618b70ea2e3eee >= 0) {
          line(var_9ee49467df47d990.pos_a, var_9ee49467df47d990.pos_b, (1, 0, 0), 1, 0, var_d4618b70ea2e3eee);
          line(var_630da1a0fc4ca10b.pos_a, var_630da1a0fc4ca10b.pos_b, (0, 1, 0), 1, 0, var_d4618b70ea2e3eee);
          line(self.origin, self.origin + ground_normal * 50, (0, 1, 0), 1, 0, var_d4618b70ea2e3eee);
          cylinder(self.origin - ground_normal * 10, self.origin + ground_normal * 10, radius, (1, 1, 1), 0, var_d4618b70ea2e3eee);
        }

        return {
          #dist_sqr: min_dist_sqr, #normal: ground_normal
        };
      }
    }
  }

  return {
    #dist_sqr: 0, #normal: (0, 0, 0)
  };
}

function private function_a6bb151d99eb43a3(direction, dist, var_d4618b70ea2e3eee) {
  offset = direction * dist;
  pos_a = self.origin + offset;
  pos_b = self.origin - offset;
  nav_trace_results = navtrace(self.origin, pos_a, self, 1);

  if(isDefined(nav_trace_results["position"]) && nav_trace_results["fraction"] < 1) {
    pos_a = nav_trace_results["position"];
  }

  nav_trace_results = navtrace(self.origin, pos_b, self, 1);

  if(isDefined(nav_trace_results["position"]) && nav_trace_results["fraction"] < 1) {
    pos_b = nav_trace_results["position"];
  }

  if(distancesquared(pos_a, pos_b) >= 25) {
    vertical_offset = (0, 0, dist * 1.5);
    solid_ai_contents = trace::create_solid_ai_contents(1);
    ray_trace_a = trace::ray_trace(pos_a + vertical_offset, pos_a - vertical_offset, undefined, solid_ai_contents);
    ray_trace_b = trace::ray_trace(pos_b + vertical_offset, pos_b - vertical_offset, undefined, solid_ai_contents);
    var_f92ce27ff3157576 = ray_trace_a["hittype"] != "hittype_none" ? ray_trace_a["position"] : self.origin;
    var_7aaaf478376fc87d = ray_trace_b["hittype"] != "hittype_none" ? ray_trace_b["position"] : self.origin;

    if(var_d4618b70ea2e3eee >= 0) {
      line(pos_a + vertical_offset, pos_a - vertical_offset, ray_trace_a["<dev string:x24>"] != "<dev string:x2c>" ? (1, 1, 0) : (1, 0, 0), 1, 0, var_d4618b70ea2e3eee);
      line(pos_b + vertical_offset, pos_b - vertical_offset, ray_trace_b["<dev string:x24>"] != "<dev string:x2c>" ? (1, 0, 1) : (1, 0, 0), 1, 0, var_d4618b70ea2e3eee);
    }

    return {
      #pos_b: var_7aaaf478376fc87d, #pos_a: var_f92ce27ff3157576
    };
  }
}

function private function_fc12a24729ef4e67() {
  self endon(#"hash_11f59b57b3cf7b4f");
  wait 3;
  utility::function_7c10ea82c1e305b8("burned", "burned_off");
  var_80f3576404b5eba0 = 0;
  var_80f3576404b5eba0 = utility::function_7c10ea82c1e305b8("burned", "burned_dead");

  if(var_80f3576404b5eba0) {
    return;
  }

  utility::function_7c10ea82c1e305b8("burned", "burned_dead");
  wait 3;
  utility::function_7c10ea82c1e305b8("burned", "burned_off");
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

function private function_fd7643c56d126ffd(var_75e7c1be4fd022be) {
  if(utility::ent_flag("opportunistic_attack")) {
    if(isDefined(self.status_effects["charm"])) {
      foreach(var_6bee30cd741982fb in self.status_effects["charm"]) {
        var_6bee30cd741982fb.var_ee6f6b2cdf5ddbd7 = self.var_dae90b63fe19f38d;
      }
    }

    function_9db3d608d28ba510(self.team);
  }

  utility::function_32b24db3127bff40("brainrot", "brainrot_on");

  foreach(index in self.var_522914c02132cc64) {
    utility::function_32b24db3127bff40(namespace_ef593377fdc8b4e0::function_9f0edc5183cdd55e(index), "brainrot");
  }

  foreach(index in self.var_24c5169d1d7aa136) {
    utility::function_32b24db3127bff40(namespace_ef593377fdc8b4e0::function_c65f9af3c4269498(index), "brainrot");
  }
}

function private function_16751232a9e10970(params) {
  utility::function_32b24db3127bff40("brainrot", "brainrot_off");

  foreach(index in self.var_522914c02132cc64) {
    utility::function_32b24db3127bff40(namespace_ef593377fdc8b4e0::function_9f0edc5183cdd55e(index), "on");
  }

  foreach(index in self.var_24c5169d1d7aa136) {
    utility::function_32b24db3127bff40(namespace_ef593377fdc8b4e0::function_c65f9af3c4269498(index), "on");
  }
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

function function_91bb38b63b6c6f13(taskid, params) {
  if(isDefined(self.var_8cb3c9f5176399ed) || effect_slow::function_6fab6266b5f636c3() || self.var_66f3cbed3259b86f || self.var_ec1bfc54caa257ab) {
    return false;
  }

  var_26b1f7170e2ec46a = getdvarint(@ "hash_7d0d25a85963bf41", 0);

  var_75013f7620c22d6f = getdvarint(@ "hash_1bebd89199db7cc3", 0);

  if(!namespace_ef593377fdc8b4e0::function_70dca028b76ae614()) {
    if(var_26b1f7170e2ec46a) {
      print3d(self.origin + (0, 0, 50), "<dev string:x39>", (1, 1, 1), 1, 0.5, 1, 1);
    }

    return false;
  }

  curr_time = gettime();

  if(self.var_fa5af4b8fd716cf5 > curr_time) {
    if(var_26b1f7170e2ec46a) {
      print3d(self.origin + (0, 0, 50), "<dev string:x45>" + self.var_fa5af4b8fd716cf5 - curr_time, (1, 1, 1), 1, 0.5, 1, 1);
    }

    return false;
  }

  if(level.var_fa5af4b8fd716cf5 > curr_time) {
    if(var_26b1f7170e2ec46a) {
      print3d(self.origin + (0, 0, 50), "<dev string:x55>" + level.var_fa5af4b8fd716cf5 - curr_time, (1, 1, 1), 1, 0.5, 1, 1);
    }

    return false;
  }

  if(!namespace_93f06825aa3be410::function_af2f4170c8a8cf2(self.enemy)) {
    if(var_26b1f7170e2ec46a) {
      print3d(self.origin + (0, 0, 50), "<dev string:x6c>", (1, 1, 1), 1, 0.5, 1, 1);
    }

    return false;
  }

  if(self.team == "team_hundred_eighty_nine" && self.var_20117f0b983110f3 > curr_time && !isPlayer(self.enemy)) {
    if(var_26b1f7170e2ec46a) {
      print3d(self.origin + (0, 0, 50), "<dev string:x8b>" + self.var_20117f0b983110f3 - curr_time, (1, 1, 1), 1, 0.5, 1, 1);
    }

    return false;
  }

  ai_settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  var_ee6433c31961982d = self.enemy.origin - self.origin;
  var_d62666ee610a2c20 = absangleclamp180(vectortoyaw(var_ee6433c31961982d) - self.angles[1]);

  if(var_d62666ee610a2c20 > ai_settings.var_a0cc94c4c1fdbb35) {
    if(var_26b1f7170e2ec46a) {
      print3d(self.origin + (0, 0, 50), "<dev string:xa2>" + var_d62666ee610a2c20 + "<dev string:xb4>" + ai_settings.var_a0cc94c4c1fdbb35, (1, 1, 1), 1, 0.5, 1, 1);
    }

    return false;
  }

  dist_sqr = lengthsquared(var_ee6433c31961982d);

  if(dist_sqr > squared(ai_settings.var_db5f0e09f2fcbdf5)) {
    if(var_26b1f7170e2ec46a) {
      print3d(self.origin + (0, 0, 50), "<dev string:xb8>" + sqrt(dist_sqr) + "<dev string:xb4>" + ai_settings.var_db5f0e09f2fcbdf5, (1, 1, 1), 1, 0.5, 1, 1);
    }

    return false;
  }

  var_b0a681d77fccb76d = var_ee6433c31961982d[2];

  if(var_b0a681d77fccb76d > 0 && var_b0a681d77fccb76d > ai_settings.var_afe78d76ca77f484) {
    if(var_26b1f7170e2ec46a) {
      print3d(self.origin + (0, 0, 50), "<dev string:xce>" + var_b0a681d77fccb76d + "<dev string:xb4>" + ai_settings.var_afe78d76ca77f484, (1, 1, 1), 1, 0.5, 1, 1);
    }

    return false;
  }

  if(var_b0a681d77fccb76d < 0 && var_b0a681d77fccb76d < ai_settings.var_1d78f9980a6474bc * -1) {
    if(var_26b1f7170e2ec46a) {
      print3d(self.origin + (0, 0, 50), "<dev string:xe5>" + var_b0a681d77fccb76d + "<dev string:xfc>" + ai_settings.var_1d78f9980a6474bc, (1, 1, 1), 1, 0.5, 1, 1);
    }

    return false;
  }

  var_dc0335c4a52865b2 = dist_sqr;
  var_df9adb69b75ff5f3 = self.enemy getvelocity();

  if(vectordot(var_df9adb69b75ff5f3, var_ee6433c31961982d) > 0) {
    var_2b3d25876db0a7f = self.enemy.origin + var_df9adb69b75ff5f3 * 0.75;
    var_a442d1a1f056424d = var_2b3d25876db0a7f - self.origin;
    var_dc0335c4a52865b2 = lengthsquared(var_a442d1a1f056424d);
  }

  if(var_dc0335c4a52865b2 > squared(ai_settings.var_db5f0e09f2fcbdf5)) {
    if(var_26b1f7170e2ec46a) {
      print3d(self.origin + (0, 0, 50), "<dev string:x101>" + sqrt(var_dc0335c4a52865b2), (1, 1, 1), 1, 0.5, 1, 1);
    }

    return false;
  }

  var_f9cd13c48a97cc0a = getclosestpointonnavmesh(self.origin, self, 0, 1, 0, 1);

  if(!isDefined(var_f9cd13c48a97cc0a)) {
    return false;
  }

  var_d92977c4e8f62e6c = distance2dsquared(var_f9cd13c48a97cc0a, self.origin);

  if(var_d92977c4e8f62e6c > 25) {
    return false;
  }

  min_dist = ai_settings.var_9c107d76e655bcef;
  max_dist = ai_settings.var_db5f0e09f2fcbdf5;
  var_ecb76e9d5126c952 = vectornormalize2(var_ee6433c31961982d);
  var_1abdb13154028110 = namespace_93f06825aa3be410::function_e5b9d5865e560107(max_dist + 30, var_ecb76e9d5126c952);
  var_65b6b613066ff9fd = var_1abdb13154028110 < max_dist + 30;
  var_689670a48066bf03 = squared(var_65b6b613066ff9fd ? max_dist : (max_dist + min_dist) * 0.5);
  var_98dd7f19d32bf169 = squared(min_dist);

  if(var_dc0335c4a52865b2 > var_98dd7f19d32bf169 && var_dc0335c4a52865b2 <= var_689670a48066bf03) {
    if(var_1abdb13154028110 >= max_dist) {
      self function_786bb6aa1b76c7ee("grab_attack_type", 1);

      if(var_75013f7620c22d6f) {
        print3d(self.origin + (0, 0, 70), "<dev string:x122>" + sqrt(var_dc0335c4a52865b2), (1, 1, 1), 1, 0.5, 100, 1);
      }

      return true;
    } else {
      if(var_26b1f7170e2ec46a) {
        print3d(self.origin + (0, 0, 50), "<dev string:x122>" + sqrt(var_dc0335c4a52865b2) + "<dev string:x128>", (1, 1, 1), 1, 0.5, 1, 1);
      }

      return false;
    }
  }

  min_dist = ai_settings.var_d41acb5777365049;
  max_dist = ai_settings.var_9c107d76e655bcef;
  var_65b6b613066ff9fd = var_1abdb13154028110 < max_dist + 30;
  var_689670a48066bf03 = squared(var_65b6b613066ff9fd ? max_dist : (max_dist + min_dist) * 0.5);
  var_98dd7f19d32bf169 = squared(min_dist);

  if(var_dc0335c4a52865b2 > var_98dd7f19d32bf169 && var_dc0335c4a52865b2 <= var_689670a48066bf03) {
    if(var_1abdb13154028110 >= max_dist) {
      self function_786bb6aa1b76c7ee("grab_attack_type", 1);

      if(var_75013f7620c22d6f) {
        print3d(self.origin + (0, 0, 70), "<dev string:x147>" + sqrt(var_dc0335c4a52865b2), (1, 1, 1), 1, 0.5, 100, 1);
      }

      return true;
    } else {
      if(var_26b1f7170e2ec46a) {
        print3d(self.origin + (0, 0, 50), "<dev string:x147>" + sqrt(var_dc0335c4a52865b2) + "<dev string:x128>", (1, 1, 1), 1, 0.5, 1, 1);
      }

      return false;
    }
  }

  max_dist = ai_settings.var_d41acb5777365049;
  var_65b6b613066ff9fd = var_1abdb13154028110 < max_dist + 30;
  var_689670a48066bf03 = squared(var_65b6b613066ff9fd ? max_dist : max_dist - 10);

  if(var_dc0335c4a52865b2 <= var_689670a48066bf03) {
    if(var_1abdb13154028110 >= max_dist) {
      self function_786bb6aa1b76c7ee("grab_attack_type", 0);

      if(var_75013f7620c22d6f) {
        print3d(self.origin + (0, 0, 70), "<dev string:x14d>" + sqrt(var_dc0335c4a52865b2), (1, 1, 1), 1, 0.5, 100, 1);
      }

      return true;
    } else {
      if(var_26b1f7170e2ec46a) {
        print3d(self.origin + (0, 0, 50), "<dev string:x14d>" + sqrt(var_dc0335c4a52865b2) + "<dev string:x128>", (1, 1, 1), 1, 0.5, 1, 1);
      }

      return false;
    }
  }

  return false;
}

function function_6c7ec2b4230f0cbe(taskid, params) {
  self.var_e366c5eecacfffe9 = 0;
  self.var_888f12c741775122 = self.origin;
  self.var_f683e0b4d38e6176 = self.enemy;
  namespace_93f06825aa3be410::function_acf2298db14eb020();
  var_aead62e4adde9ac3 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_94ba1a44137cba42;

  if(var_aead62e4adde9ac3 > 0) {
    var_fa5af4b8fd716cf5 = gettime() + var_aead62e4adde9ac3 * 1000;

    if(!isDefined(level.var_fa5af4b8fd716cf5) || var_fa5af4b8fd716cf5 > level.var_fa5af4b8fd716cf5) {
      level.var_fa5af4b8fd716cf5 = var_fa5af4b8fd716cf5;
    }
  }

  return anim.success;
}

function function_c113ff496e38bd37(taskid, params) {
  if(self getaiblackboarddynamic("in_grab_attack") <= 0) {
    return anim.success;
  }

  return anim.running;
}

function function_b9230c8f9aa09939(taskid, params) {
  if(zombie_utils::function_bf1464d09f4e4b40()) {
    cooldown = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f614cbce3efbd42c;
    self.var_fa5af4b8fd716cf5 = gettime() + cooldown * 1000;
  } else if(self.var_62730a584b1747d1) {
    cooldown = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1cf7d5666acd07a4;
    self.var_20117f0b983110f3 = gettime() + cooldown * 1000;
  } else {
    cooldown = self.var_e366c5eecacfffe9 ? self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_31a40bedc3f70876 : self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ac24fe149c9846ed;
    self.var_fa5af4b8fd716cf5 = gettime() + cooldown * 1000;
    var_aead62e4adde9ac3 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_94ba1a44137cba42;

    if(var_aead62e4adde9ac3 > 0) {
      var_fa5af4b8fd716cf5 = gettime() + var_aead62e4adde9ac3 * 1000;

      if(!isDefined(level.var_fa5af4b8fd716cf5) || var_fa5af4b8fd716cf5 > level.var_fa5af4b8fd716cf5) {
        level.var_fa5af4b8fd716cf5 = var_fa5af4b8fd716cf5;
      }
    }
  }

  self.var_62730a584b1747d1 = undefined;
  self.var_888f12c741775122 = undefined;
  self.var_f683e0b4d38e6176 = undefined;
  self clearpath();
}

function function_2eeb2cd015e8ab9b() {
  Amalgam = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x155>");

  if(!isDefined(Amalgam)) {
    Amalgam = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x164>");
  }

  return Amalgam;
}

function private function_4b5fa99d38797d94() {
  devgui::function_9082edeb5db93280("<dev string:x17a>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x193>", "<dev string:x1a7>", &function_a65f53146148b1f9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1bb>", "<dev string:x1ce>", &function_e1570656ff36fa91);
  devgui::function_77df7fe7dd273e10();
}

function private function_a65f53146148b1f9() {
  Amalgam = function_2eeb2cd015e8ab9b();

  if(Amalgam) {
    Amalgam function_d201b3984f6f0a46();
  }
}

function private function_e1570656ff36fa91() {
  Amalgam = function_2eeb2cd015e8ab9b();

  if(Amalgam) {
    Amalgam function_9db3d608d28ba510();
  }
}

# /