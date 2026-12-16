/********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_parasite\zombie_parasite_evolve.gsc
********************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\common\ai;
#using scripts\common\ai\aitypes\zombie_parasite\zombie_parasite;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_c5a0539859446008;

function function_59a9a94e2620a6e8(aitypescriptbundle) {
  var_5aa57caf5f1a1879 = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isarray(var_5aa57caf5f1a1879.var_5a9c61a1fefca8c9)) {
    foreach(var_4f56e49447188a82 in var_5aa57caf5f1a1879.var_5a9c61a1fefca8c9) {
      var_d747b045cfa2369e = var_4f56e49447188a82.aianimsetname;

      if(isDefined(var_d747b045cfa2369e)) {
        level.scr_anim[var_d747b045cfa2369e]["parasite_evolve"] = "parasite_evolve";
        level.scr_anim[var_d747b045cfa2369e]["parasite_evolve_low"] = "parasite_evolve_low";
      }
    }
  }

  var_1419c69355e20335 = var_5aa57caf5f1a1879.var_fa4148999d185df6.aianimsetname;

  if(isDefined(var_1419c69355e20335)) {
    level.scr_anim[var_1419c69355e20335]["parasite_evolve"] = "parasite_evolve";
    level.scr_anim[var_1419c69355e20335]["parasite_evolve_low"] = "parasite_evolve_low";
  }

  utility::registersharedfunc(aitypescriptbundle.subclass, #"hash_ac1e78b85ea96df4", &function_2d5a4771c61fa5b2);
  utility::registersharedfunc(aitypescriptbundle.subclass, #"hash_41aeb3f5f201459", &function_509659f755672e37);
  utility::registersharedfunc(aitypescriptbundle.subclass, #"hash_88bce97e9df03b00", &function_db539a02d793fc45);
  utility::registersharedfunc(aitypescriptbundle.subclass, #"hash_6ace5c7a2f86f75", &function_8814e2a79953d036);

  level function_79c7be22987f5505();
}

function function_22ef62a6d61cae96() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_7914468a909df6cb);
}

function private function_2d5a4771c61fa5b2(params) {
  self endon(#"death");
  utility::ent_flag_wait("register_parasite_evolve_data_completed");

  if(isDefined(params.var_b418cb52dbca2613)) {
    self.evolution.var_c35aef035e42c824 = params.var_b418cb52dbca2613;
  }

  if(isDefined(params.var_aaab9ed74aa76dc2)) {
    self.evolution.var_69221ee3c5a83fb0 = params.var_aaab9ed74aa76dc2;
  }

  if(isDefined(params.var_8d449b07071097c0)) {
    self.evolution.var_bbcf8ce3fc9ca06f = params.var_8d449b07071097c0;
  }

  if(isDefined(params.var_d8e646f5fdfb1e70)) {
    self.evolution.var_d2dea1eb5c269d79 = utility::function_4b74c15943231980(params.var_d8e646f5fdfb1e70);
  }

  if(isarray(params.var_ae78eaeea8430741)) {
    self.evolution.var_987755f3cb923941 = [int(utility::function_4b74c15943231980(params.var_ae78eaeea8430741[0])), int(utility::function_4b74c15943231980(params.var_ae78eaeea8430741[1]))];
  }

  if(params.var_43cf17167466e1dc) {
    self.var_f08b69f0eea75d13 = params.var_43cf17167466e1dc;
  }
}

function private function_760a0b30bdd1e70e(var_4879407fc453a59d) {
  self.evolution.var_d2dea1eb5c269d79 = int(utility::function_4b74c15943231980(var_4879407fc453a59d.var_b606f68f3fe694e9));
  self.evolution.var_cc33767e23c68bc3 = squared(var_4879407fc453a59d.var_21dbe2b7ee915775);
  self.evolution.var_3ef51b48339ded2b = var_4879407fc453a59d.var_37b928f05576b53;
  self.evolution.var_c35aef035e42c824 = var_4879407fc453a59d.var_f4b470f5ac3a3abc;
  var_4bdd0264c706f6e = min(var_4879407fc453a59d.var_abce0fc296836e23, var_4879407fc453a59d.var_abf105c296a99fdd);
  var_49ac2264c4a08ec = max(var_4879407fc453a59d.var_abce0fc296836e23, var_4879407fc453a59d.var_abf105c296a99fdd);
  self.evolution.var_987755f3cb923941 = [int(utility::function_4b74c15943231980(var_4bdd0264c706f6e)), int(utility::function_4b74c15943231980(var_49ac2264c4a08ec))];
  self.evolution.var_99ae42a93a5efa08 = int(utility::function_4b74c15943231980(var_4879407fc453a59d.var_556337ac4dbe29a5));
  self.evolution.var_69221ee3c5a83fb0 = var_4879407fc453a59d.var_e0a6f03bb93b3648;
  self.evolution.var_bbcf8ce3fc9ca06f = var_4879407fc453a59d.var_ca7e1b8f766a66ce;
  utility::ent_flag_set("register_parasite_evolve_data_completed");
}

function private function_3608177d0551ddb1(var_1da842fed720cb75, round_number) {
  if(!isDefined(level.var_bece46856e380d17[var_1da842fed720cb75])) {
    level.var_bece46856e380d17[var_1da842fed720cb75] = getscriptbundle("zombieparasiteevolutionscalinground:" + var_1da842fed720cb75);
  }

  var_c46fdbf3f5bccdfe = level.var_bece46856e380d17[var_1da842fed720cb75];

  if(!isDefined(var_c46fdbf3f5bccdfe)) {
    return;
  }

  var_c7b3d5941764bc92 = var_c46fdbf3f5bccdfe.var_52b0af10beac9a2a;

  if(var_c7b3d5941764bc92.size > 0) {
    var_13d9409e57c9dcac = undefined;

    for(i = var_c7b3d5941764bc92.size - 1; i >= 0; i--) {
      if(var_c7b3d5941764bc92[i].startround >= var_13d9409e57c9dcac) {
        assert("<dev string:x24>" + (var_1da842fed720cb75 ?? "<dev string:x7f>"));
        break;
      }

      if(round_number >= var_c7b3d5941764bc92[i].startround) {
        return var_c7b3d5941764bc92[i].evolutionsettings;
      }

      var_13d9409e57c9dcac = var_c7b3d5941764bc92[i].startround;
    }
  }
}

function function_fad1c294cde8b59e() {
  var_5aa57caf5f1a1879 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.evolution = {};

  if(var_5aa57caf5f1a1879.enableevolution) {
    self function_786bb6aa1b76c7ee("can_evolve", 1);
  }

  if(isDefined(var_5aa57caf5f1a1879.var_f1d8f7a4cba3024b)) {
    var_4879407fc453a59d = function_3608177d0551ddb1(var_5aa57caf5f1a1879.var_f1d8f7a4cba3024b, zombie_utils::function_4bf8f8029470b1a());
  }

  if(!isDefined(var_4879407fc453a59d)) {
    var_4879407fc453a59d = var_5aa57caf5f1a1879.evolutionsettings;
  }

  thread function_760a0b30bdd1e70e(var_4879407fc453a59d);
  self.evolution.var_bd00a49229fd5174 = squared(var_5aa57caf5f1a1879.var_3fc22a57e311a348);
  self.evolution.var_3644b16e2cbdb607 = [];

  if(isarray(var_5aa57caf5f1a1879.var_5a9c61a1fefca8c9)) {
    foreach(var_4f56e49447188a82 in var_5aa57caf5f1a1879.var_5a9c61a1fefca8c9) {
      if(var_4f56e49447188a82.aisubclass != % "") {
        var_b6086e3961dbeaff = getscriptbundle(var_4f56e49447188a82.aisubclass);

        if(isDefined(var_b6086e3961dbeaff)) {
          self.evolution.var_3644b16e2cbdb607[self.evolution.var_3644b16e2cbdb607.size] = var_b6086e3961dbeaff.name;
        }
      }
    }
  }

  if(var_5aa57caf5f1a1879.var_fa4148999d185df6.aisubclass != % "") {
    var_5c66301b6129e9c4 = getscriptbundle(var_5aa57caf5f1a1879.var_fa4148999d185df6.aisubclass);

    if(isDefined(var_5c66301b6129e9c4)) {
      self.evolution.var_96ff97ef2bb6c696 = var_5c66301b6129e9c4.name;
      var_d922df4b0049fb4e = function_b3988325430ce242(var_5c66301b6129e9c4.name);

      if(isDefined(var_d922df4b0049fb4e)) {
        self.evolution.var_f51428c81207fc3c = var_d922df4b0049fb4e;
      }
    }
  }

  thread function_f5030cc37a141c13();
}

function function_82a7d7045838a32c(value) {
  self.var_476561893aef2c3b = !value ?? 0;
}

function function_db539a02d793fc45(id, data) {
  if(!isDefined(self.evolution)) {
    return;
  }

  self.evolution.payload[id] = data;
}

function function_f682288906366dc0(id) {
  if(!isDefined(self.evolution)) {
    return;
  }

  if(isDefined(id)) {
    self.evolution.payload[id] = undefined;
    return;
  }

  self.evolution.payload = undefined;
}

function private function_7914468a909df6cb(params) {
  function_82d0182526584fb2();
}

function private function_2b5b7bdc5a9533a() {
  self endon(#"death");

  while(true) {
    self waittill(#"evolve_fail");

    if(utility::ent_flag("in_evolution_state")) {
      if(self getaiblackboarddynamic("is_evolving")) {
        function_82d0182526584fb2();
      } else {
        function_37a63c2399b69fa4();
      }
    }

    waitframe();
  }
}

function private function_f5030cc37a141c13() {
  self endon(#"death");
  thread function_2b5b7bdc5a9533a();

  while(true) {
    var_8111f7e2582192f = isalive(self.evolution.host);
    in_evolution_state = utility::ent_flag("in_evolution_state");

    if(in_evolution_state && !var_8111f7e2582192f) {
      function_37a63c2399b69fa4();
    }

    utility::function_32b24db3127bff40("evolve", in_evolution_state ? "evolve_tell" : "off");
    waitframe();
  }
}

function function_509659f755672e37() {
  if(!isDefined(level.var_3f7c286049c0018c)) {
    level.var_3f7c286049c0018c = 0;
  }

  if(!isDefined(level.var_2cec6ea0a6e9ffeb)) {
    level.var_2cec6ea0a6e9ffeb = 0;
  }

  return level.var_3f7c286049c0018c < self.evolution.var_bbcf8ce3fc9ca06f && level.var_2cec6ea0a6e9ffeb < self.evolution.var_69221ee3c5a83fb0;
}

function function_27bf438cb21da198(taskid, params) {
  if(!utility::ent_flag("register_parasite_evolve_data_completed")) {
    return anim.failure;
  }

  if(self.var_f08b69f0eea75d13) {
    return (function_b2401bc025510d4f() ? anim.success : anim.failure);
  }

  if(level.var_7035193e00b67ef0 || val::get("dont_evolve")) {
    function_37a63c2399b69fa4();
    return anim.failure;
  }

  if(self.var_a983686954b241f5) {
    return anim.failure;
  }

  if(isalive(self.evolution.host)) {
    return anim.success;
  }

  current_time = gettime();

  if(current_time - self.evolution.var_d2dea1eb5c269d79 < self.spawn_time) {
    return anim.failure;
  }

  if(current_time < self.evolution.var_813abb7710d169e3) {
    return anim.failure;
  }

  if(isPlayer(self.enemy) && distancesquared(self.var_5e0be30a5816a64d, self.enemy.origin) <= self.evolution.var_cc33767e23c68bc3 && self cansee(self.enemy)) {
    if(function_509659f755672e37()) {
      if(utility::percent_chance(self.evolution.var_c35aef035e42c824)) {
        if(function_b2401bc025510d4f()) {
          return anim.success;
        }
      } else {
        var_a983bea9063113d5 = randomintrange(self.evolution.var_987755f3cb923941[0], self.evolution.var_987755f3cb923941[1]);
        function_37a63c2399b69fa4(var_a983bea9063113d5);
      }
    } else {
      function_37a63c2399b69fa4(10000);
    }
  }

  return anim.failure;
}

function private function_c9f6302813b89a42() {
  if(self.var_476561893aef2c3b) {
    return false;
  }

  var_efab5a538fe3db7a = self.spawn_time == gettime() || utility::ent_flag("spawn_animating") || self.var_66f3cbed3259b86f;
  var_1e088c2bdb482288 = asm_bb::bb_isanimScripted();
  is_traversing = ai::function_4dfef669cb588e3f(self) || self.is_traversing;
  is_crawling = istrue(self._blackboard.var_6391b373c0f57a6d);
  return !var_efab5a538fe3db7a && !var_1e088c2bdb482288 && !is_traversing && !is_crawling;
}

function function_8814e2a79953d036() {
  var_4f56e49447188a82 = undefined;

  if(isPlayer(self.enemy) || self.evolution.var_12de73d542d2db5d) {
    origin = self.evolution.var_12de73d542d2db5d ? self.origin : self.enemy.origin;
    team = self.evolution.var_12de73d542d2db5d ? undefined : self.team;
    var_1291dd85e7e42bec = getaiarrayinradius(origin, self.evolution.var_3ef51b48339ded2b, team);
    min_dist_sqr = undefined;

    foreach(ai in var_1291dd85e7e42bec) {
      if(!isalive(ai) || ai == self) {
        continue;
      }

      if(isDefined(ai.subclass) && arraycontains(self.evolution.var_3644b16e2cbdb607, ai.subclass) && ai function_c9f6302813b89a42()) {
        dist_sqr = distancesquared(ai.origin, self.origin);

        if(!isDefined(var_4f56e49447188a82) || dist_sqr < min_dist_sqr) {
          var_4f56e49447188a82 = ai;
          min_dist_sqr = dist_sqr;
        }
      }
    }
  }

  return var_4f56e49447188a82;
}

function private function_b2401bc025510d4f() {
  if(!isDefined(self.evolution)) {
    return;
  }

  self.evolution.host = function_8814e2a79953d036();

  if(isDefined(self.evolution.host)) {
    if(!utility::ent_flag("in_evolution_state")) {
      utility::ent_flag_set("in_evolution_state");

      if(!isDefined(level.var_2cec6ea0a6e9ffeb)) {
        level.var_2cec6ea0a6e9ffeb = 0;
      }

      level.var_2cec6ea0a6e9ffeb++;
    }

    return 1;
  }

  utility::ent_flag_clear("in_evolution_state");

  if(!isDefined(level.var_2cec6ea0a6e9ffeb)) {
    level.var_2cec6ea0a6e9ffeb = 0;
  }

  level.var_2cec6ea0a6e9ffeb = int(max(level.var_2cec6ea0a6e9ffeb - 1, 0));
  return 0;
}

function private function_37a63c2399b69fa4(var_b002e91aa3d1a117) {
  if(!isDefined(self.evolution)) {
    return;
  }

  self.evolution.host = undefined;

  if(var_b002e91aa3d1a117 > 0) {
    self.evolution.var_813abb7710d169e3 = gettime() + var_b002e91aa3d1a117;
  }

  utility::ent_flag_clear("in_evolution_state");

  if(!isDefined(level.var_2cec6ea0a6e9ffeb)) {
    level.var_2cec6ea0a6e9ffeb = 0;
  }

  level.var_2cec6ea0a6e9ffeb = int(max((level.var_2cec6ea0a6e9ffeb ?? 0) - 1, 0));
}

function private function_82d0182526584fb2() {
  if(isalive(self.evolution.host)) {
    if(!self.evolution.host.ignore_enemy_count) {
      self.evolution.host utility::callsharedfunc(#"zombie", #"hash_6c2d9080e508d382");
    }

    self.evolution.host.var_a13bed1ac47e1b2c = 1;
    self.evolution.host.forceannihilate = 1;
    self.evolution.host kill();
  }

  function_37a63c2399b69fa4();
}

function private function_5740e31b0bc8593c() {
  var_36c2599380d5012b = self.var_3ca9f93fd45320fe["disciple_parent"];

  if(isDefined(var_36c2599380d5012b)) {
    self[[var_36c2599380d5012b.var_b3e176999aae46d7]](var_36c2599380d5012b.disciple_parent, var_36c2599380d5012b.var_9ad7cc5d07653ebc);
  }
}

function private function_d477760bdad3e482(var_702c3eedecca1379) {
  self notify(#"hash_435004556a898b6a");
  self endon(#"hash_435004556a898b6a");
  self endon(#"death");

  if(effect_slow::function_6fab6266b5f636c3() || self.evolution.host effect_slow::function_6fab6266b5f636c3()) {
    effect_slow::function_81378d17df472373();
    self.evolution.host effect_slow::function_81378d17df472373();
    waitframe();
  } else {
    waittillframeend();
  }

  if(!isalive(self.evolution.host) || !self.evolution.host function_c9f6302813b89a42()) {
    self function_f2df0257c63f229("is_evolving");
    return;
  }

  if(self.evolution.host utility::callsharedfunc(#"ai", #"hash_eeabeb442ca0054", var_702c3eedecca1379)) {
    self.evolution.host thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc(var_702c3eedecca1379, "parasite_evolve_end", self.evolution.host.origin, self.evolution.host.angles, undefined, 1);
  }

  asm::function_7256f5ba459c840b("evolve_in");
  result = utility::waittill_any_return("evolved", "evolution_end");

  if(result == "evolved" && isalive(self.evolution.host)) {
    spawn_origin = self.evolution.host.origin;
    spawn_angles = self.evolution.host.angles;
    self function_786bb6aa1b76c7ee("is_evolved", 1);
    self.evolution.host.var_a13bed1ac47e1b2c = 1;
    self.evolution.host.nocorpse = 1;
    self.evolution.host kill();

    if(isDefined(self.evolution.var_f51428c81207fc3c)) {
      var_e97930e2eb1b6b3c = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(self.evolution.var_f51428c81207fc3c, spawn_origin, spawn_angles, self.team);

      if(isDefined(var_e97930e2eb1b6b3c)) {
        if(isDefined(self.evolution.payload)) {
          var_e97930e2eb1b6b3c.var_3ca9f93fd45320fe = self.evolution.payload;
        }

        var_e97930e2eb1b6b3c function_5740e31b0bc8593c();
        var_e97930e2eb1b6b3c.var_a96031a01ed6e18c = 1;
        var_e97930e2eb1b6b3c.var_50b2eb7be2a4c8b0 = 1;
        var_e97930e2eb1b6b3c callback::callback("spawned_from_emergence");

        if(var_e97930e2eb1b6b3c utility::callsharedfunc(#"ai", #"hash_eeabeb442ca0054", var_702c3eedecca1379)) {
          var_e97930e2eb1b6b3c thread function_4538045e1a635f01();
          var_e97930e2eb1b6b3c thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc(var_702c3eedecca1379, "parasite_evolve_end", spawn_origin, spawn_angles, "spawn_animating");
        }
      }
    }

    self.var_a13bed1ac47e1b2c = 1;
    self.nocorpse = 1;
    self kill();
    return;
  }

  function_82d0182526584fb2();
}

function private function_4538045e1a635f01() {
  self endon(#"death");
  val::set("parasite_evolve", "disallow_stun", 1);
  val::set("parasite_evolve", "disallow_slow", 1);
  utility::waittill_notify_or_timeout("parasite_evolve_end", 5);
  val::reset_all("parasite_evolve");
}

function function_50e387bb3bec9c8a(taskid, params) {
  if(!isalive(self.evolution.host)) {
    function_37a63c2399b69fa4(self.evolution.var_99ae42a93a5efa08);
    return anim.failure;
  }

  if(self getaiblackboarddynamic("is_evolving")) {
    return anim.running;
  }

  if(!self.evolution.host function_c9f6302813b89a42()) {
    function_b2401bc025510d4f();
  }

  if(isDefined(self.evolution.host)) {
    self function_f2fdf8ef124744e8(0, self.evolution.host);
  } else {
    function_37a63c2399b69fa4(self.evolution.var_99ae42a93a5efa08);
    return anim.failure;
  }

  if(distancesquared(self.var_5e0be30a5816a64d, self.evolution.host.origin) <= self.evolution.var_bd00a49229fd5174) {
    if(navisstraightlinereachable(self.var_5e0be30a5816a64d, self.evolution.host.origin, self)) {
      val::set("evolve", "ignore_ai_collision", 1);
      val::set("evolve", "disallow_knockdown", 1);
      val::set("evolve", "disallow_slow", 1);
      self.evolution.var_723f90001b900e27 = {
        #origin: self.origin
      };
      utility::callsharedfunc(#"zombie_attractor", #"addonself", self.evolution.var_723f90001b900e27, 1, undefined, undefined, undefined, undefined, 1);
      utility::callsharedfunc(#"vortex", #"hash_fd3f2ff8b376e106", "evolve", 1);
      self.evolution.host val::set("parasite_evolve", "ignoreall", 1);
      self.evolution.host val::set("parasite_evolve", "disallow_knockdown", 1);
      self.evolution.host val::set("parasite_evolve", "disallow_stun", 1);
      self.evolution.host val::set("parasite_evolve", "disallow_slow", 1);
      up_vector = (0, 0, 1);
      var_8d798be309f29082 = zombie_parasite::function_82e58dc285b423c7();
      trace_start = self.evolution.host.origin + 64 * up_vector;
      trace_end = trace_start + 100 * up_vector;
      trace_passed = trace::capsule_trace_passed(trace_start, trace_end, var_8d798be309f29082.capsule_radius, var_8d798be309f29082.capsule_height, undefined, [self, self.evolution.host], var_8d798be309f29082.contents);
      var_702c3eedecca1379 = "parasite_evolve";

      if(!trace_passed) {
        self function_786bb6aa1b76c7ee("evolve_low", 1);
        var_702c3eedecca1379 += "_low";
      }

      self function_786bb6aa1b76c7ee("is_evolving", 1);
      thread function_d477760bdad3e482(var_702c3eedecca1379);
    }
  }

  return anim.running;
}

function function_cca8cab00ce14dce(taskid, params) {
  self function_f2df0257c63f229("is_evolving");
  self function_f2df0257c63f229("evolve_low");
  val::reset_all("evolve");

  if(isDefined(self.evolution)) {
    if(isDefined(self.evolution.host)) {
      self.evolution.host val::reset_all("parasite_evolve");
    }

    utility::callsharedfunc(#"vortex", #"hash_36a1e7016033f741", "evolve");
    utility::callsharedfunc(#"zombie_attractor", #"removeonself", self.evolution.var_723f90001b900e27);
    self.evolution.var_723f90001b900e27 = undefined;
  }

  return anim.success;
}

function function_79c7be22987f5505() {
  devgui::function_9082edeb5db93280("<dev string:x80>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9a>", "<dev string:xaa>", &function_1f23c6d02aa90eb5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc0>", "<dev string:xd4>", &function_3f8c6e09aae9d9c5);
  devgui::function_77df7fe7dd273e10();
}

function private function_1f23c6d02aa90eb5() {
  Parasite = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xe9>");

  if(isDefined(Parasite)) {
    Parasite.var_f08b69f0eea75d13 = 1;
  }
}

function private function_3f8c6e09aae9d9c5() {
  Parasite = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xe9>");

  if(isDefined(Parasite)) {
    Parasite notify(#"evolve_fail");
  }
}

# /