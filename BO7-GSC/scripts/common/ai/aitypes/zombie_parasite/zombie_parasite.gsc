/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_parasite\zombie_parasite.gsc
*************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\zombie_parasite\zombie_parasite_ranged_attack.gsc;
#using scripts\common\ai\aitypes\zombie_parasite\zombie_parasite_audio.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_parasite\zombie_parasite_emergence_spawning.gsc;
#using scripts\common\ai\aitypes\zombie_parasite\zombie_parasite_evolve.gsc;
#using scripts\common\ai\aitypes\zombie_parasite\zombie_parasite_medal.gsc;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_parasite;

function precache(classname, aitypescriptbundle) {
  var_5aa57caf5f1a1879 = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(var_5aa57caf5f1a1879) && isDefined(var_5aa57caf5f1a1879.var_2da42ccbf4150bb7)) {
    utility::add_fx("parasite_air_spawn_fx", var_5aa57caf5f1a1879.var_2da42ccbf4150bb7);
  }

  namespace_81c11df4b43e4807::function_ef838b48185aceb4(aitypescriptbundle);
  namespace_c5a0539859446008::function_59a9a94e2620a6e8(aitypescriptbundle);
}

function private function_41179d6d1fe7fefa(params) {
  namespace_f0e3b3e4b3226081::function_c40f5c742b6b5d96();
  namespace_f70a0710dd736472::function_22e6cae78206d7e9();
  namespace_9e48e7e35b1b5b14::function_774fb122cb5c4051();
  namespace_c5a0539859446008::function_22ef62a6d61cae96();
  callback::get_template(self.animsetname) callback::add("pre_killed_body_cloned", &function_d7992cb3cc217ca4);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);
  callback::get_template(self.animsetname) callback::add("on_corpse_annihilated", &on_corpse_annihilated);
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_7914468a909df6cb);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_fd7643c56d126ffd);
  callback::get_template(self.animsetname) callback::add("poisoned", &function_91e753b101229a2);
  callback::get_template(self.animsetname) callback::add("poisoned_end", &function_8c2a60ae74d8ce34);
  callback::get_template(self.animsetname) callback::add("wraith_burned", &function_9a92f215ba32b261);
  callback::get_template(self.animsetname) callback::add("wraith_burned_end", &function_c9afe0de75edf987);
  callback::get_template(self.animsetname) callback::add("burned", &function_2080c9a8a657bc17);
  callback::get_template(self.animsetname) callback::add("burned_end", &function_ef6cb4c9a207699d);
  callback::get_template(self.animsetname) callback::add("napalm_burned", &function_2b8879e19ccaeef3);
  callback::get_template(self.animsetname) callback::add("napalm_burned_thermite", &function_aa4be0297708a8fa);
  callback::get_template(self.animsetname) callback::add("napalm_burned_end", &function_8b959aabb4069e99);
  callback::get_template(self.animsetname) callback::add("on_vortex_pull_changed", &function_7fdc2971cce4b3f4);
  callback::get_template(self.animsetname) callback::add("on_vortex_pull_updated", &function_7fdc2971cce4b3f4);
  callback::get_template(self.animsetname) callback::add("on_vortex_pull_ended", &on_vortex_pull_ended);
  callback::get_template(self.animsetname) callback::add("spawn_air_animscripted", &function_c0ba65f988769d23);
  callback::get_template(self.animsetname) callback::add("on_ai_acquire_attractor", &function_9872c82a9b7e0705);
  callback::get_template(self.animsetname) callback::add("on_ai_lose_attractor", &function_a81b0e7a075c2d38);
  callback::get_template(self.animsetname) callback::add("on_ai_stunned", &function_c516ef198623fef9);
  callback::get_template(self.animsetname) callback::add("on_ai_slowed", &function_14dfc509496c969e);
  callback::get_template(self.animsetname) callback::add("on_ai_slowed_end", &function_14dfc509496c969e);
}

function ZombieParasiteInit(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_41179d6d1fe7fefa);
  self.allowpain = 0;
  self.allowstrafe = 0;
  self.var_b58461ff1ccb968d = 10;
  self.currentpose = "crouch";
  val::set("ZombieParasiteInit", "script_pushable_by_ai", 0);
  self function_786bb6aa1b76c7ee("float_move_skip_intro_anim", 1);
  self function_786bb6aa1b76c7ee("default_float_height", 80);
  self._blackboard.var_adb9ad36e14d100b = 1;
  self._blackboard.var_3b99c1a3e6725c32 = 1.33;
  self.var_a48163c16d11e1b1 = &function_f52c9285668dba42;
  self enabletraversals(1, "zombie", "float", "climb");
  namespace_81c11df4b43e4807::function_1931621539de89ea();
  namespace_f0e3b3e4b3226081::function_18b706ebdd7fff50();
  namespace_f70a0710dd736472::function_f4aed4aa574fef15();
  namespace_c5a0539859446008::function_fad1c294cde8b59e();
  thread initscriptable();
  thread function_568acbeb03c38503();

  if(!isDefined(level.var_29cbaf753d01265a)) {
    level.var_29cbaf753d01265a = 0;
  }

  level.var_29cbaf753d01265a++;
  return anim.success;
}

function function_a3dd2b45bc71cd28(weapon) {
  if(isDefined(weapon) && function_ec5e321fe43d2fc(weapon)) {
    return true;
  }

  if(self.var_65522105f3bdca37 || isDefined(self.var_bd22ba6c600a23a3) || self.forceannihilate) {
    if(!self.var_48960fedb514aedd) {
      return true;
    }
  }

  return false;
}

function private initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();

  if(self.var_72a847bc385703e0) {
    return;
  }

  utility::function_32b24db3127bff40("base", "base_on");
  utility::function_32b24db3127bff40("spit", "idle");
}

function private function_568acbeb03c38503() {
  self endon(#"death");

  while(true) {
    var_7d83f520111c08a5 = isDefined(self._blackboard) && self._blackboard.zombieattractoristarget;
    var_82c44be158826209 = 0;

    if(!var_7d83f520111c08a5 && isalive(self.enemy)) {
      var_3ed8ec071289b253 = self seerecently(self.enemy, 2);
      var_bcd935941a082859 = distancesquared(self.origin, self.enemy.origin) <= 2560000;
      var_82c44be158826209 = var_3ed8ec071289b253 && var_bcd935941a082859;
    }

    self.allowstrafe = var_82c44be158826209;
    self.var_cdf48282bb6d1237 = self aigetdesiredspeed() * (var_82c44be158826209 ? 2 : 1);
    function_dc96ef23d61b0f20(var_82c44be158826209);
    wait 0.2;
  }
}

function private function_dc96ef23d61b0f20(var_82c44be158826209) {
  if(!var_82c44be158826209 || self._blackboard.var_a1343e824832d912) {
    self.var_610685debe870202 = undefined;
    return;
  }

  enemy_entity = self.enemy;

  if(!isPlayer(enemy_entity) && !isagent(enemy_entity)) {
    self.var_610685debe870202 = undefined;
    return;
  }

  var_21db003a019b038c = enemy_entity getEye();

  if(enemy_entity getcamerathirdperson()) {
    var_21db003a019b038c = enemy_entity getcamerathirdpersonorigin();
  }

  enemy_angles = enemy_entity getplayerangles();
  var_e6716439d58c8fa0 = anglesToForward(enemy_angles);

  var_ea367d17289c994b = getdvarint(@ "hash_e4493614b89d5c2", 0) == 1;

  if(var_ea367d17289c994b) {
    debug_color = (0, 1, 0);
    var_d4618b70ea2e3eee = 4;
  }

  var_e1e4f793bedb912b = self getcentroid() - var_21db003a019b038c;
  var_1e2a1c4e2f050a54 = vectordot(var_e1e4f793bedb912b, var_e6716439d58c8fa0);

  if(var_1e2a1c4e2f050a54 > 0 && lengthsquared(var_e1e4f793bedb912b) - var_1e2a1c4e2f050a54 * var_1e2a1c4e2f050a54 <= 1024) {
    if(self.var_610685debe870202 == enemy_entity) {
      if(gettime() - self.var_aa703791cd800e2b >= 800) {
        self._blackboard.var_7b88cccdec53c07e = 0;
        self.var_aa703791cd800e2b = gettime();
      }
    } else {
      self.var_610685debe870202 = enemy_entity;
      self.var_aa703791cd800e2b = gettime();
    }

    if(var_ea367d17289c994b) {
      var_31ebee745e4769bc = self.var_610685debe870202 getentitynumber();
      var_13fe0274328a49ed = clamp((gettime() - self.var_aa703791cd800e2b) / 800, 0, 1);
      debug_color = vectorlerp((0, 1, 0), (1, 0, 0), var_13fe0274328a49ed);
      print3d(self.origin, "<dev string:x24>" + var_31ebee745e4769bc + "<dev string:x33>" + int(var_13fe0274328a49ed * 100) / 100 + "<dev string:x36>", debug_color, 1, 0.4, var_d4618b70ea2e3eee, 1);
    }
  } else {
    self.var_610685debe870202 = undefined;
  }

  if(var_ea367d17289c994b) {
    sphere(self getcentroid(), sqrt(1024), debug_color, 1, var_d4618b70ea2e3eee);
  }
}

function function_82e58dc285b423c7() {
  contents = trace::create_contents(0, 1, 1, 0, 0, 0, 1);
  var_dbcd1330e1c3e98d = self getboundshalfsize();
  capsule_radius = max(var_dbcd1330e1c3e98d[0], var_dbcd1330e1c3e98d[1]) + 8;
  capsule_height = var_dbcd1330e1c3e98d[2] * 2;
  return {
    #contents: contents, #capsule_height: capsule_height, #capsule_radius: capsule_radius
  };
}

function private function_d7992cb3cc217ca4(params) {
  up_vector = (0, 0, 1);
  var_8d798be309f29082 = function_82e58dc285b423c7();
  trace_start = self.origin + 8 * up_vector - 16 * anglesToForward(self.angles);
  var_b58f7ac37034dbb9 = 8 + self.var_ed3c19fec55b26cc + 8;
  trace_result = trace::capsule_trace(trace_start, trace_start - var_b58f7ac37034dbb9 * up_vector, var_8d798be309f29082.capsule_radius, var_8d798be309f29082.capsule_height, undefined, self, var_8d798be309f29082.contents);

  if(!isDefined(trace_result)) {
    return;
  }

  drop_height = trace_result["fraction"] * var_b58f7ac37034dbb9;
  var_6f3f386a3d775f35 = trace_result["normal"];
  var_f92f9211cf76f761 = drop_height < self.var_ed3c19fec55b26cc;
  var_753ef4c77f0a2bb9 = vectordot(var_6f3f386a3d775f35, up_vector) < 0.866;
  self.var_16e99c168b31e75d = var_f92f9211cf76f761 ? 0 : var_753ef4c77f0a2bb9 ? 1 : 2;

  var_ce53d8f615ce4a2d = getdvarint(@ "hash_e4493614b89d5c2", 0) == 2;

  if(var_ce53d8f615ce4a2d) {
    end_position = trace_start - drop_height * up_vector;
    debug_color = var_f92f9211cf76f761 ? (1, 0, 0) : var_753ef4c77f0a2bb9 ? (1, 1, 0) : (0, 1, 0);
    var_d4618b70ea2e3eee = 100;
    cylinder(end_position + var_8d798be309f29082.capsule_radius * up_vector, end_position + (var_8d798be309f29082.capsule_height - var_8d798be309f29082.capsule_radius) * up_vector, var_8d798be309f29082.capsule_radius, debug_color, 1, var_d4618b70ea2e3eee);
    sphere(end_position + var_8d798be309f29082.capsule_radius * up_vector, var_8d798be309f29082.capsule_radius, debug_color, 1, var_d4618b70ea2e3eee);
    sphere(end_position + (var_8d798be309f29082.capsule_height - var_8d798be309f29082.capsule_radius) * up_vector, var_8d798be309f29082.capsule_radius, debug_color, 1, var_d4618b70ea2e3eee);
    line(trace_start, end_position, debug_color, 1, 1, var_d4618b70ea2e3eee);

    if(var_753ef4c77f0a2bb9) {
      line(end_position, end_position + 10 * var_6f3f386a3d775f35, (1, 1, 0), 1, 1, var_d4618b70ea2e3eee);
    }
  }

}

function private function_7967b606bd03ebf0(params) {
  body = zombie_utils::function_4e99fb1239980783(params);
  utility::function_32b24db3127bff40("base", "base_off");
  utility::function_32b24db3127bff40("spit", "death");

  if(isDefined(body) && function_a3dd2b45bc71cd28(params.eattacker.currentprimaryweapon)) {
    body endon(#"corpse_deleted");
    body callback::callback("on_annihilated");
    body utility::function_32b24db3127bff40("death", "death_annihilate");
    wait 0.05;
    body delete();
    return;
  }

  if(isDefined(body)) {
    body utility::function_32b24db3127bff40("death", "death");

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
    }
  }
}

function private function_7914468a909df6cb(params) {
  if(params.shitloc == "head") {
    self.forceannihilate = 1;
  }

  level.var_29cbaf753d01265a = int(max(level.var_29cbaf753d01265a - 1, 0));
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

function private function_fd7643c56d126ffd(var_75e7c1be4fd022be) {
  zombie_utils::function_a8ce00e0448cb6f0("sprint", "turned", 26);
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
  utility::function_32b24db3127bff40("burned" + var_7dddc60e0205506b, "burned_off");
}

function private function_fc12a24729ef4e67() {
  self endon(#"corpse_deleted");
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

function private function_7fdc2971cce4b3f4(params) {
  if(isDefined(params) && isDefined(params.height)) {
    self function_786bb6aa1b76c7ee("vortex_pull_height", params.height);
  }
}

function private on_vortex_pull_ended(params) {
  self function_786bb6aa1b76c7ee("vortex_pull_height", 0);
}

function private function_c0ba65f988769d23(params) {
  self endon(#"death");
  self hide();
  val::set("air_spawn", "damage", 0);
  val::set("air_spawn", "ignoreme", 1);

  if(utility::fxexists("parasite_air_spawn_fx")) {
    playFX(utility::getfx("parasite_air_spawn_fx"), self.origin, anglesToForward(self.angles));
  }

  utility::waittill_any_timeout(5, "spawn_end", "emerge");
  self show();
  utility::function_7c10ea82c1e305b8("air_spawned", "spawned");
  val::reset_all("air_spawn");
}

function private function_8413fe65c2c3e908(var_6a2c8ebce0aca254) {
  self notify(#"hash_5a290321fd9e940c");
  self endon(#"hash_5a290321fd9e940c");
  self endon(#"death");
  self setentitytarget(var_6a2c8ebce0aca254);
  self waittill(#"hash_eac322c10971ee73");
  self clearentitytarget();
}

function private function_9872c82a9b7e0705(params) {
  target_attractor = params.target_attractor;

  if(target_attractor.var_927d86585b9a5ff7) {
    var_6a2c8ebce0aca254 = target_attractor.source;

    if(isent(var_6a2c8ebce0aca254) && !issentient(var_6a2c8ebce0aca254)) {
      thread function_8413fe65c2c3e908(var_6a2c8ebce0aca254);
      return;
    }
  }

  self notify(#"hash_eac322c10971ee73");
}

function private function_a81b0e7a075c2d38(params) {
  self notify(#"hash_eac322c10971ee73");
}

function private function_14dfc509496c969e(params) {
  if(!isDefined(params.rate)) {
    return;
  }

  if(params.rate < 0.5) {
    utility::function_7c10ea82c1e305b8("wingflap_audio", "off");
    return;
  }

  if(!zombie_stun::is_stunned()) {
    utility::function_7c10ea82c1e305b8("wingflap_audio", "on");
  }
}

function private function_c4d265f2504cf861(duration) {
  self notify(#"hash_f9c9c02f16137bb2");
  self endon(#"hash_f9c9c02f16137bb2");
  self endon(#"death");
  utility::function_7c10ea82c1e305b8("wingflap_audio", "off");
  wait duration;
  utility::function_7c10ea82c1e305b8("wingflap_audio", "on");
}

function private function_c516ef198623fef9(params) {
  if(params.duration > 0) {
    thread function_c4d265f2504cf861(params.duration);
  }
}

function private function_a67c6606a684a2dd() {
  self endon(#"corpse_deleted");
  wait 3.7;
  var_80f3576404b5eba0 = utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_dead");

  if(var_80f3576404b5eba0) {
    return;
  }

  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_end");
  wait 3;
  utility::function_7c10ea82c1e305b8("napalm_burned", "napalm_burned_off");
}

function private function_f52c9285668dba42(damageabsorbed, attacker, smeansofdeath) {
  if(damageabsorbed > 0 && isDefined(attacker.var_d3a22902cf4978d5)) {
    damageabsorbed *= attacker.var_d3a22902cf4978d5;
  }

  return damageabsorbed;
}