/****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_ghoul\zombie_ghoul_evolve.gsc
****************************************************************/

#using script_16ea1b94f0f381b3;
#using script_26f1657878523f4c;
#using script_7edf952f8921aa6b;
#using script_9880b9dc28bc25e;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_76f242c9db551a52;

function precache(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx(#"hash_1e82fd90ac15f030", settings.var_9790356329a0b80c);
    utility::add_fx(#"hash_362e8a8c8d649f0c", settings.var_a657f5514c73c750);
    utility::add_fx(#"hash_b953a3fef4047fdf", settings.var_cca984a13a6d3e2d);
  }

  utility::registersharedfunc(aitypescriptbundle.subclass, #"hash_ac1e78b85ea96df4", &function_52ca89363e4a2498);
  utility::registersharedfunc(aitypescriptbundle.subclass, #"hash_41aeb3f5f201459", &function_509659f755672e37);
  utility::registersharedfunc(aitypescriptbundle.subclass, #"hash_88bce97e9df03b00", &function_db539a02d793fc45);
}

function function_7cf79a3bca1e2c3b() {
  function_ef813ac18b5aba6e();
}

function function_68f23cdac5f0a183() {
  self.evolution = {};
  self.evolution.var_10b86c4ef7045c6 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_17ebd66a50287fe0;
  self.evolution.var_8dd703ea5686c692 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_37a085d02ab344e0;
  self.evolution.var_6e4a9f218adc0f24 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_746527a3621947cf;
  self.evolution.payload = [];

  if(isDefined(self.evolution.var_10b86c4ef7045c6) && isDefined(self.evolution.var_8dd703ea5686c692)) {
    thread function_639c8f566ae07287(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb);
  }
}

function private function_52ca89363e4a2498(params) {
  if(isDefined(params.var_6312bbd31744f16d)) {
    self.var_7f3f157a75bdec67 = params.var_6312bbd31744f16d;

    if(!utility::ent_flag_exist("seconds_between_evolution_attempts_changed")) {
      utility::ent_flag_set("seconds_between_evolution_attempts_changed");
    }
  }

  if(isDefined(params.var_22f864c06ba32b89)) {
    self.evolution.var_bbcf8ce3fc9ca06f = params.var_22f864c06ba32b89;

    if(!utility::ent_flag_exist("on_spawn_max_evolved_from_ghoul_ai_limit_changed")) {
      utility::ent_flag_set("on_spawn_max_evolved_from_ghoul_ai_limit_changed");
    }
  }

  if(params.var_43cf17167466e1dc) {
    utility::ent_flag_set("ghoul_evolve_forced");
  }
}

function function_db539a02d793fc45(id, data) {
  if(!isDefined(self.evolution.payload)) {
    return;
  }

  self.evolution.payload[id] = data;
}

function function_f682288906366dc0(id) {
  if(!isDefined(self.evolution.payload)) {
    return;
  }

  if(isDefined(id)) {
    self.evolution.payload[id] = undefined;
    return;
  }

  self.evolution.payload = undefined;
}

function function_5740e31b0bc8593c() {
  var_36c2599380d5012b = self.var_3ca9f93fd45320fe["disciple_parent"];

  if(isDefined(var_36c2599380d5012b)) {
    self[[var_36c2599380d5012b.var_b3e176999aae46d7]](var_36c2599380d5012b.disciple_parent, var_36c2599380d5012b.var_9ad7cc5d07653ebc);
  }
}

function private function_639c8f566ae07287(var_d3de1a9faac42deb) {
  self endon(#"death");
  utility::ent_flag_wait_or_timeout("on_spawn_max_evolved_from_ghoul_ai_limit_changed", 2);

  if(!isDefined(self.var_7f3f157a75bdec67)) {
    self.var_7f3f157a75bdec67 = undefined;
  }

  if(!isDefined(self.evolution.var_bbcf8ce3fc9ca06f)) {
    self.evolution.var_bbcf8ce3fc9ca06f = var_d3de1a9faac42deb.var_7b35a9cabadcc2f7;
  }

  while(true) {
    utility::ent_flag_wait_or_timeout("ghoul_evolve_forced", self.var_7f3f157a75bdec67 ?? 180);
    utility::function_adae3a467e19ce3("ghoul_evolve_disabled");

    if(!utility::ent_flag("seconds_between_evolution_attempts_changed")) {
      self.var_7f3f157a75bdec67 = undefined;
    }

    var_d8414f13d6081221 = 0;

    if(utility::ent_flag("ghoul_evolve_forced")) {
      if(utility::ent_flag("ghoul_evolve_skip_anim")) {
        var_d8414f13d6081221 = 1;
      }

      utility::ent_flag_clear("ghoul_evolve_forced");
    } else {
      if(isDefined(level.var_601b5149340f96ae) && !utility::ent_flag("seconds_between_evolution_attempts_changed")) {
        if(!self[[level.var_601b5149340f96ae]]()) {
          self.var_7f3f157a75bdec67 = 3;
          continue;
        }
      }

      if(!function_509659f755672e37() && !utility::ent_flag("seconds_between_evolution_attempts_changed")) {
        self.var_7f3f157a75bdec67 = 3;
        continue;
      }
    }

    if(zombie_utils::function_bf1464d09f4e4b40() && !utility::ent_flag("seconds_between_evolution_attempts_changed")) {
      self.var_7f3f157a75bdec67 = 3;
      continue;
    }

    self function_786bb6aa1b76c7ee("in_evolve", 1);
    utility::ent_flag_set("in_evolution_state");

    if(!isDefined(level.var_16cdf431aa127631)) {
      level.var_16cdf431aa127631 = 0;
    }

    level.var_16cdf431aa127631++;
    self waittill(#"hash_d10bc053b5286b17");
    self setscriptablepartstate("evolve_fx", "on");
    zombie_utils::function_dfae6a5bd222c586(&function_6dba37dc2120b435);
    var_afa2599fcc4e6591 = getaiarrayinradius(self.origin, 300, self.team);
    a_zombies = [];

    foreach(zombie in var_afa2599fcc4e6591) {
      if(isalive(zombie) && zombie.subclass == self.evolution.var_10b86c4ef7045c6) {
        a_zombies[a_zombies.size] = zombie;

        if(a_zombies.size >= 10) {
          break;
        }
      }
    }

    if(a_zombies.size < 5) {
      childthread function_cb11da9a20c387c5(5 - a_zombies.size);
    }

    foreach(zombie in a_zombies) {
      thread function_6c753cac5f683144(zombie);
    }

    self.var_20e90da189aed81d = 0;
    var_efc7e62d95264c88 = function_f314569bdb12772e(var_d8414f13d6081221);

    if(var_efc7e62d95264c88) {
      var_e97930e2eb1b6b3c = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(function_b3988325430ce242(self.evolution.var_8dd703ea5686c692), self.origin, self.angles, self.team);

      if(var_e97930e2eb1b6b3c) {
        var_e97930e2eb1b6b3c.var_a96031a01ed6e18c = 1;

        if(isDefined(self.evolution.payload)) {
          var_e97930e2eb1b6b3c.var_3ca9f93fd45320fe = self.evolution.payload;
        }

        var_e97930e2eb1b6b3c function_5740e31b0bc8593c();
        var_e97930e2eb1b6b3c callback::callback("spawned_from_emergence");
        callback::callback(#"hash_b73376de6ebeff76", {
          #ai: var_e97930e2eb1b6b3c
        });
      }

      self.nocorpse = 1;
      self.var_a13bed1ac47e1b2c = 1;
      self kill(self.origin);
      level.var_16cdf431aa127631 = int(max(level.var_16cdf431aa127631 - 1, 0));
      break;
    }

    self function_786bb6aa1b76c7ee("in_evolve", 0);
    utility::ent_flag_clear("in_evolution_state");
    level.var_16cdf431aa127631 = int(max(level.var_16cdf431aa127631 - 1, 0));
    self function_786bb6aa1b76c7ee("evolve_result", 0);
    self setscriptablepartstate("evolve_fx", "off");
    zombie_utils::function_10c0c35c21e3ed9d(&function_6dba37dc2120b435);
    self.health = int(min(self.health + self.maxhealth * self.var_20e90da189aed81d * self.evolution.var_6e4a9f218adc0f24, self.maxhealth));

    if(!utility::ent_flag("seconds_between_evolution_attempts_changed")) {
      self.var_7f3f157a75bdec67 = 120;
    }
  }
}

function function_509659f755672e37() {
  if(!isDefined(level.var_9335940a4e492645)) {
    level.var_9335940a4e492645 = 0;
  }

  if(!isDefined(level.var_16cdf431aa127631)) {
    level.var_16cdf431aa127631 = 0;
  }

  return level.var_9335940a4e492645 + level.var_16cdf431aa127631 < self.evolution.var_bbcf8ce3fc9ca06f;
}

function private function_f314569bdb12772e(var_d8414f13d6081221) {
  self endon(#"evolve_fail");

  if(var_d8414f13d6081221) {
    var_efc7e62d95264c88 = var_d8414f13d6081221;
  } else {
    wait 10;
    self notify(#"hash_4e34ece7a2a985c4");
    wait 0.5;
    var_efc7e62d95264c88 = self.var_20e90da189aed81d >= 3;
  }

  self function_786bb6aa1b76c7ee("evolve_result", var_efc7e62d95264c88 ? 1 : 2);

  if(var_efc7e62d95264c88) {
    utility::waittill_any_timeout(3, "start_evolution");
    return true;
  }

  waitframe();
  return false;
}

function private function_6dba37dc2120b435(params) {
  return params.idamage * 0.35;
}

function private function_cb11da9a20c387c5(n_count) {
  spawn_points = ai::function_7bcb54b16c07d1ec(n_count, self.origin, 80, 220, 140);
  ai_type = function_b3988325430ce242(self.evolution.var_10b86c4ef7045c6);

  foreach(spawn_point in spawn_points) {
    spawn_angles = vectortoangles(self.origin - spawn_point);
    var_98fb882c060e473b = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(ai_type, spawn_point, spawn_angles, self.team);

    if(isDefined(var_98fb882c060e473b)) {
      var_98fb882c060e473b.var_5d3022108c155ed4 = #"hash_76b6069e721f145b";
      var_98fb882c060e473b thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("spawn", "spawn_end", undefined, undefined, "spawn_animating");
      thread function_6c753cac5f683144(var_98fb882c060e473b);
    }

    wait 1;
  }
}

function private function_6c753cac5f683144(zombie) {
  self endon(#"death");
  self endon(#"evolve_fail");
  zombie endon(#"death");
  s_attractor = {
    #team: "neutral", #origin: self.origin
  };
  zombie zombie_attractor_manager::function_7eb1aaa8bc7cc15(s_attractor, 4, 300);
  zombie thread function_9e5fc1e047fee1e2(self, s_attractor);

  while(isalive(self) && distance2dsquared(self.origin, zombie.origin) > squared(140)) {
    wait 0.5;
  }

  zombie zombie_attractor_manager::function_dcfb4c31f1d97cd2(s_attractor);
  zombie namespace_27d28dc1345f6289::function_2cd238f58ce9245b(13);
  playFXOnTag(utility::getfx(#"hash_1e82fd90ac15f030"), zombie, "j_spine4");
  zombie.forceannihilate = 1;
  zombie.var_cfc66782eb4df4c2 = playfxontagsbetweenclients(utility::getfx(#"hash_b953a3fef4047fdf"), self, "j_spine4", zombie, "j_spine4");
  zombie.var_cfc66782eb4df4c2 namespace_9d8e359c3b1041e5::forcenetfieldhighlod_sharedfunc(1);
  zombie thread utility::delete_on_death(zombie.var_cfc66782eb4df4c2);
  self waittill(#"hash_4e34ece7a2a985c4");
  self.var_20e90da189aed81d++;
  wait self.var_20e90da189aed81d * 0.1 + 0.1;
  level thread function_f206e127448ee3f7(self, zombie);
  zombie.var_a13bed1ac47e1b2c = 1;
  zombie kill(zombie.origin);
}

function private function_9e5fc1e047fee1e2(var_14cbc576bb233b4b, s_attractor) {
  self endon(#"death");
  var_14cbc576bb233b4b utility::waittill_any("death", "evolve_fail");
  stopFXOnTag(utility::getfx(#"hash_1e82fd90ac15f030"), self, "j_spine4");
  zombie_attractor_manager::function_dcfb4c31f1d97cd2(s_attractor);
  namespace_27d28dc1345f6289::function_283d2dbdc4ac8f96();
  self.forceannihilate = undefined;

  if(isDefined(self.var_cfc66782eb4df4c2)) {
    self.var_cfc66782eb4df4c2 delete();
  }
}

function private function_f206e127448ee3f7(var_14cbc576bb233b4b, zombie) {
  level endon(#"game_ended");
  var_58fd2fa51809e6f5 = zombie.origin + (0, 0, 40);
  var_4fbffc853bdac74c = var_14cbc576bb233b4b.origin + (0, 0, 50);

  if(zombie tagexists("j_spine4")) {
    var_58fd2fa51809e6f5 = zombie gettagorigin("j_spine4");
  }

  if(var_14cbc576bb233b4b tagexists("j_spine4")) {
    var_4fbffc853bdac74c = var_14cbc576bb233b4b gettagorigin("j_spine4");
  }

  var_4fc00c853bdaea7c = utility::spawn_model("tag_origin", var_58fd2fa51809e6f5, zombie.angles);
  playFXOnTag(utility::getfx(#"hash_362e8a8c8d649f0c"), var_4fc00c853bdaea7c, "tag_origin");
  var_4fc00c853bdaea7c moveTo(var_4fbffc853bdac74c, 0.2);
  wait 0.5;
  var_4fc00c853bdaea7c delete();
}

function private function_ef813ac18b5aba6e() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x42>", "<dev string:x53>", &function_cb0423985b574ecf);
  devgui::function_77df7fe7dd273e10();
}

function private function_cb0423985b574ecf() {
  var_14cbc576bb233b4b = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x63>");

  if(isDefined(var_14cbc576bb233b4b)) {
    var_14cbc576bb233b4b utility::ent_flag_set("<dev string:x70>");
  }
}

# /