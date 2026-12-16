/******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_spithose.gsc
******************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_jumpout.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_puke.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_cannonball.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_roar.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_enraged.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_toxic_gas.gsc;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_metabones;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_7e1f292ab5d9b01c;

function function_ce7e38db4fa0fa36(var_4b4d72d84afd1ebd) {}

function function_115f39adad17c83b() {
  function_c031c6f4457a8b7a();
}

function function_d8cebb9480b83583() {
  thread function_ca341f63c920e3e2();
}

function function_44f6140c3baa49bb() {
  self function_786bb6aa1b76c7ee("spithose_requested", 1);
}

function function_2d0d49a449096435(structs) {
  self.var_d0d5cbc782b8a602 = structs;
}

function private function_20d9edaee08c69a5() {
  if(self pathdisttogoal() > 500) {
    var_ce4c30c67311cb7b = self getposonpath(500);
    return var_ce4c30c67311cb7b;
  }
}

function private function_9430d42475e91a0b() {
  self endon(#"death");
  self.var_9a27451a1b37351a = gettime();
  self.var_dd39ee1db08a2253 = function_20d9edaee08c69a5();
  utility::ent_flag_set("in_spithose");
  thread utility::thread_on_notify("spithose_end", &function_c1f5c9d89f22c23e);
  var_69358bd29c78a77 = getdvarfloat(@ "hash_444012dacf2a4a93", 1000);

  if(namespace_6c4d6141d1639ba9::is_outside_arena()) {
    var_69358bd29c78a77 = getdvarfloat(@ "hash_37bb1125144d88bb", 6200);
  } else if(namespace_9b5133e30c53a4d3::is_enraged()) {
    var_69358bd29c78a77 = getdvarfloat(@ "hash_6aff0cf6330839d6", 600);
  }

  self function_786bb6aa1b76c7ee("spithose_end_time", var_69358bd29c78a77);
  self waittill(#"mouth_open");
  waittill_return = utility::waittill_any_in_array_or_timeout(["hose_release", "spithose_loop_start"], 5);
  var_a663d38c6345882 = function_43a194b46b4f166d();
  scriptable_state = "" + var_a663d38c6345882;

  if(namespace_6c4d6141d1639ba9::is_outside_arena()) {
    scriptable_state = "flood_arena";
  }

  utility::function_7c10ea82c1e305b8("vomit", scriptable_state);

  if(!namespace_6c4d6141d1639ba9::is_outside_arena()) {
    level callback::callback("phobos_puke_vo");
    thread function_9464570ccdf080fd(var_a663d38c6345882);
  }

  if(waittill_return != "spithose_loop_start") {
    self waittill(#"spithose_loop_start");
  }

  var_a3279a56ff45067f = getdvarfloat(@ "hash_da53aa1e161736b5", 0.5);

  if(namespace_6c4d6141d1639ba9::is_outside_arena() && isDefined(level.var_4483e04bc4fda5ef)) {
    scriptable = self.var_d6894f01a36b4ff3.var_fda156cf6c87580d;
    var_f494964f8be97eb8 = spawnscriptable(scriptable, level.var_4483e04bc4fda5ef, (0, 0, 0));

    if(isDefined(var_f494964f8be97eb8)) {
      var_f494964f8be97eb8 utility::function_7c10ea82c1e305b8("base", "flood_fill");
      var_f494964f8be97eb8 utility::delaycall(10, &freescriptable);
    }
  }

  wait var_a3279a56ff45067f;

  if(!namespace_6c4d6141d1639ba9::is_outside_arena()) {
    var_b7c54bda884290b8 = 5;
    var_1f378f2505cfed68 = function_1e4a5e192fe3096d();

    foreach(struct in var_1f378f2505cfed68) {
      var_ddefaf2f844c89f4 = function_57b58f3d5c50f271(struct.origin);
      namespace_c64d7b3dd0a8ccd6::function_406853fa76ebcedb(self, struct.origin, var_ddefaf2f844c89f4 ?? (0, 0, 0), "from_spithose", var_b7c54bda884290b8, 128, 64, "outside_arena_roar_end");
    }
  }

  self waittill(#"spithose_loop_end");

  if(namespace_6c4d6141d1639ba9::is_outside_arena()) {
    var_b7c54bda884290b8 = undefined;
    var_1f378f2505cfed68 = function_1e4a5e192fe3096d();

    foreach(struct in var_1f378f2505cfed68) {
      var_ddefaf2f844c89f4 = function_57b58f3d5c50f271(struct.origin);
      toxic_gas = namespace_c64d7b3dd0a8ccd6::function_406853fa76ebcedb(self, struct.origin, var_ddefaf2f844c89f4 ?? (0, 0, 0), "from_spithose_outside_arena", var_b7c54bda884290b8, 128, 64);
      toxic_gas utility::function_7c10ea82c1e305b8("base", "on_128");
    }
  }

  utility::function_7c10ea82c1e305b8("mouth", "base");
  utility::function_7c10ea82c1e305b8("vomit", "off");

  if(namespace_6c4d6141d1639ba9::is_outside_arena()) {
    namespace_ca9978cebbb3215f::function_a83a7491b3c6fb39();
  }
}

function private function_57b58f3d5c50f271(var_87728ba4b4ee3210) {
  var_a1070fb6169644b7 = 25;
  var_28dc1e2b877264a3 = 500;
  var_7e7092c99f8aa9ba = -12000;
  var_aab4f023f549dee7 = 0.9;
  var_cbe1afdfad47f465 = 0.6;
  var_70a87f7d2445d611 = getaiarrayinradius(var_87728ba4b4ee3210, var_a1070fb6169644b7);
  var_b219978b5e657f6d = utility::function_3c07db10baab63d2(var_87728ba4b4ee3210, var_a1070fb6169644b7, var_28dc1e2b877264a3, var_7e7092c99f8aa9ba, undefined, var_70a87f7d2445d611);
  var_3d21eec29b566ffb = (0, 0, 1);

  if(vectordot(var_b219978b5e657f6d, var_3d21eec29b566ffb) < var_aab4f023f549dee7 && vectordot(var_b219978b5e657f6d, var_3d21eec29b566ffb) >= var_cbe1afdfad47f465) {
    var_1086be057f657492 = vectorcross(var_b219978b5e657f6d, var_3d21eec29b566ffb);
    var_a13a53d62333e15 = vectorcross(var_b219978b5e657f6d, var_1086be057f657492);
    var_5fe5c800f23be7b2 = axistoangles(var_a13a53d62333e15, var_1086be057f657492, var_b219978b5e657f6d);
  } else {
    var_5fe5c800f23be7b2 = (0, 0, 0);
  }

  return var_5fe5c800f23be7b2;
}

function private function_c1f5c9d89f22c23e() {
  utility::function_7c10ea82c1e305b8("mouth", "base");
  utility::function_7c10ea82c1e305b8("vomit", "off");
  self.var_a663d38c6345882 = undefined;
  self.var_dd39ee1db08a2253 = undefined;
  utility::ent_flag_clear("in_spithose");
}

function private function_9464570ccdf080fd(var_a663d38c6345882) {
  self endon(#"death");
  var_55e08fcde7d2fbc7 = getdvarfloat(@ "hash_e7826634bbb774cf", 1.1);
  var_4ecbecea68f9f02a = namespace_2d0a57ffee9b23a0::function_280534335219c0e5();
  var_342976f572f635d7 = namespace_2d0a57ffee9b23a0::function_1429567d6a7418fd();
  spawn_point = namespace_2d0a57ffee9b23a0::function_fec5fb82cf63a71e();

  if(!isDefined(spawn_point)) {
    return;
  }

  zombie_phobos_metabones::function_2b7c1d11b4ee6412(self);
  var_23785c82e407b454 = 0;

  while(var_23785c82e407b454 < var_4ecbecea68f9f02a) {
    spawn_point = namespace_2d0a57ffee9b23a0::function_fec5fb82cf63a71e();

    if(!isDefined(spawn_point)) {
      return;
    }

    spawn_point = (spawn_point[0], spawn_point[1], spawn_point[2]);
    var_e2a329852bf32f81 = (0, self.angles[1] - self.var_575d70818faf2548, 0);
    zombie = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(var_342976f572f635d7, spawn_point, var_e2a329852bf32f81, self.team);

    if(isDefined(zombie)) {
      namespace_2d0a57ffee9b23a0::function_29b311dc224829f8(zombie, self);
      order = (var_23785c82e407b454 + 1) / 2;

      if(var_23785c82e407b454 % 2 == 1) {
        order *= -1;
      }

      var_7462500b0e9dcd21 = anglestoright(var_e2a329852bf32f81) * order * getdvarfloat(@ "hash_bc17544cde0c57f8", 0.2);
      zombie.var_7a679e69584d580c = &function_de99d28d05984f96;
      zombie namespace_5ab1d264026f6371::function_24f16fda82b04529(anglesToForward(var_e2a329852bf32f81) + var_7462500b0e9dcd21, var_a663d38c6345882 * var_55e08fcde7d2fbc7, namespace_5ab1d264026f6371::function_7675d8c512712a21(0.7, 10, 0, getdvarfloat(@ "hash_4f96395bf34e53d4", 400)), "roll_forward");
      wait 0.25;
    }

    var_23785c82e407b454 += 1;
  }
}

function function_de99d28d05984f96(origin, radius, phobos) {
  foreach(toxic_gas in phobos.var_f744e8be8b657e6e) {
    var_a3a78d39eeacb0c0 = distance(origin, toxic_gas.origin);
    is_touching = var_a3a78d39eeacb0c0 < toxic_gas.radius + radius + 10;

    if(is_touching) {
      return false;
    }
  }

  return true;
}

function private function_1e4a5e192fe3096d() {
  if(!namespace_6c4d6141d1639ba9::is_outside_arena()) {
    assert(isDefined(self.var_a663d38c6345882));
    var_e2a329852bf32f81 = (0, self.angles[1] - self.var_575d70818faf2548, 0);
    origin = self gettagorigin("j_jaw") + anglesToForward(var_e2a329852bf32f81) * (self.var_a663d38c6345882 ?? 256);
    var_965b96ec03c5e2f4 = [function_8411c17c04a23610(origin)];
    var_965b96ec03c5e2f4[1] = function_8411c17c04a23610(origin - anglesToForward(var_e2a329852bf32f81) * 100);
    var_9739954b9215b200 = [];

    foreach(var_23dacf8202bc254f in var_965b96ec03c5e2f4) {
      if(isDefined(var_23dacf8202bc254f)) {
        var_9739954b9215b200[var_9739954b9215b200.size] = var_23dacf8202bc254f;
      }
    }

    if(var_9739954b9215b200.size == 0) {
      return [];
    }

    if(var_9739954b9215b200.size == 1) {
      origin = var_9739954b9215b200[0];
    } else if(abs(var_9739954b9215b200[0][2] - var_9739954b9215b200[1][2]) > 128) {
      origin = var_9739954b9215b200[0][2] > var_9739954b9215b200[1][2] ? var_9739954b9215b200[0] : var_9739954b9215b200[1];
    } else {
      origin = var_9739954b9215b200[0][2] < var_9739954b9215b200[1][2] ? var_9739954b9215b200[0] : var_9739954b9215b200[1];
    }

    return [{
      #origin: origin
    }];
  }

  var_d10ac0ee5678bd83 = self.var_d0d5cbc782b8a602 ?? level.var_5f5141a928962c86;
  num_to_spawn = getdvarfloat(@ "hash_c46ce3085adb8814", -1);

  if(num_to_spawn <= 0) {
    var_e91473a167ff0d8c = [4, 6, 9];

    if(self._blackboard.var_606bf8ea1f70975d == 0) {
      var_e91473a167ff0d8c = [3, 5, 7];
    }

    var_bfd9a1b518cc6aa6 = self.health / self.maxhealth;

    if(var_bfd9a1b518cc6aa6 > 0.55) {
      num_to_spawn = var_e91473a167ff0d8c[0];
    } else if(var_bfd9a1b518cc6aa6 > 0.3) {
      num_to_spawn = var_e91473a167ff0d8c[1];
    } else {
      num_to_spawn = var_e91473a167ff0d8c[2];
    }
  }

  var_1f378f2505cfed68 = [];

  if(isDefined(var_d10ac0ee5678bd83)) {
    var_d10ac0ee5678bd83 = arrayrandomize(var_d10ac0ee5678bd83);
    var_55fb908e1d951e9f = 0;

    while(var_55fb908e1d951e9f < num_to_spawn) {
      var_1f378f2505cfed68[var_1f378f2505cfed68.size] = var_d10ac0ee5678bd83[var_55fb908e1d951e9f];
      var_55fb908e1d951e9f += 1;
    }
  }

  return var_1f378f2505cfed68;
}

function private function_8411c17c04a23610(origin) {
  trace_contents = trace::create_solid_ai_contents(1);
  trace_contents += trace::create_world_contents();
  trace_start = origin + (0, 0, 600);
  trace_end = origin + (0, 0, -2000);
  var_c563b215b9d1ddb7 = trace::ray_trace(trace_start, trace_end, self, trace_contents);

  if(!isDefined(var_c563b215b9d1ddb7) || !isDefined(var_c563b215b9d1ddb7["position"]) || var_c563b215b9d1ddb7["fraction"] >= 1) {
    return;
  }

  return var_c563b215b9d1ddb7["position"];
}

function private function_8823fbe4007b72bc(var_21a2b13447353170, var_21a2b43447353809) {
  dista = distancesquared(var_21a2b13447353170.origin, self.origin);
  distb = distancesquared(var_21a2b43447353809.origin, self.origin);
  return dista > distb;
}

function private function_43a194b46b4f166d() {
  var_a663d38c6345882 = getdvarfloat(@ "hash_8e5888375715bc6a", -1);

  if(var_a663d38c6345882 > 0) {
    self.var_a663d38c6345882 = var_a663d38c6345882;
    return var_a663d38c6345882;
  }

  if(namespace_6c4d6141d1639ba9::is_outside_arena()) {
    var_a663d38c6345882 = getdvarfloat(@ "hash_a6d5a5619834560a", 512);
    self.var_a663d38c6345882 = var_a663d38c6345882;
    return var_a663d38c6345882;
  }

  var_a057aa5582c3a5ae = [256, 512, 700, 1000];

  if(isDefined(self.var_dd39ee1db08a2253)) {
    var_d0b326f85024537a = utility::flatten_vector(self.var_dd39ee1db08a2253 - self.origin);
    forward_angles = vectortoangles(var_d0b326f85024537a);
  } else {
    forward_angles = self.angles;
  }

  var_7e019fa1b4246c5d = self.origin + anglesToForward(forward_angles) * var_a057aa5582c3a5ae[var_a057aa5582c3a5ae.size - 1];
  target = function_71e16365ee19f593(self.origin, var_7e019fa1b4246c5d);

  if(!isDefined(target)) {
    self.var_a663d38c6345882 = var_a057aa5582c3a5ae[1];
    return self.var_a663d38c6345882;
  }

  var_49062568a991bed5 = function_267ed3ba8df180f8(target.origin, var_a057aa5582c3a5ae, self.origin);
  var_864bc1bb0529a37d = var_49062568a991bed5;

  while(var_49062568a991bed5 >= 1) {
    if(function_dd41bfdcb639acc5(var_a057aa5582c3a5ae[var_864bc1bb0529a37d])) {
      self.var_a663d38c6345882 = var_a057aa5582c3a5ae[var_864bc1bb0529a37d];
      return self.var_a663d38c6345882;
    }

    var_49062568a991bed5--;
  }

  self.var_a663d38c6345882 = var_a057aa5582c3a5ae[0];
  return self.var_a663d38c6345882;
}

function private function_71e16365ee19f593(start, end) {
  radius = 500;
  targets = self function_f017e352a29a57a1(averagepoint([start, end]), distance(start, end) + radius * 2, 1);
  best_target = undefined;
  best_dist = 999999;

  foreach(target in targets) {
    var_aae9e5f102accb15 = function_714341c51423832d(start, end, target.origin);

    if(var_aae9e5f102accb15 <= radius) {
      var_b7234deb99f59b54 = distance(target.origin, end);

      if(var_b7234deb99f59b54 < best_dist) {
        best_dist = var_b7234deb99f59b54;
        best_target = target;
      }
    }
  }

  return best_target;
}

function private function_267ed3ba8df180f8(point, distances, var_956b18bbcf4fdd86) {
  var_360cb2e513382061 = distance((0, 0, 0), point);
  var_275d609c68e26c32 = distances[0];
  var_1d187d30814cbd4a = abs(var_360cb2e513382061 - var_275d609c68e26c32);
  var_2bfd1e98bd556afb = 0;

  for(i = 1; i < distances.size; i++) {
    var_aa408469b11841bf = abs(var_360cb2e513382061 - distances[i]);

    if(var_aa408469b11841bf < var_1d187d30814cbd4a) {
      var_1d187d30814cbd4a = var_aa408469b11841bf;
      var_275d609c68e26c32 = distances[i];
      var_2bfd1e98bd556afb = i;
    }
  }

  var_2bfd1e98bd556afb = int(min(distances.size - 1, var_2bfd1e98bd556afb + 1));
  return var_2bfd1e98bd556afb;
}

function private function_ca341f63c920e3e2() {
  self endon(#"death");

  while(true) {
    self waittill(#"spithose_start");
    thread function_9430d42475e91a0b();
    waitframe();
  }
}

function private function_dd41bfdcb639acc5(dist = 256) {
  dist += 300;
  var_93690ef41c0ef3c3 = self getcentroid() + anglesToForward(self.angles) * dist;
  trace_passed = trace::ray_trace_passed(self getcentroid(), var_93690ef41c0ef3c3, self, trace::create_solid_ai_contents(1));

  if(function_9cf2c15d19b84ae1()) {
    col = trace_passed ? (0, 1, 0) : (1, 0, 0);
    print3d(var_93690ef41c0ef3c3, "<dev string:x24>" + (trace_passed ? "<dev string:x33>" : "<dev string:x3c>"), col);
    line(self getcentroid(), var_93690ef41c0ef3c3, col);
  }

  return trace_passed;
}

function function_47f30018dedc0497(taskid, params) {
  trace_passed = function_dd41bfdcb639acc5();

  if(!trace_passed) {
    return anim.failure;
  }

  return anim.success;
}

function function_22a2948ce125a411(taskid, params) {
  var_17361ac63801f3c0 = gettime() - (self.var_9a27451a1b37351a ?? 0);
  var_41a56ae8b462ba1a = clamp(math::remap(var_17361ac63801f3c0, 0, utility::function_4b74c15943231980(30), 0, 1), 0, 1);
  return var_41a56ae8b462ba1a;
}

function function_6a8499e42eda8b00(taskid, params) {
  if(!isDefined(self.var_f744e8be8b657e6e)) {
    return 1;
  }

  var_7fe1fb55bb2d6630 = 0;

  foreach(Gas in self.var_f744e8be8b657e6e) {
    if(isDefined(Gas) && Gas.id == "from_spithose") {
      var_7fe1fb55bb2d6630 += 1;
    }
  }

  var_24cb63031538dab = math::remap(max(1 - var_7fe1fb55bb2d6630 / 3, 0), 0, 1, 0.25, 0.75);
  return var_24cb63031538dab;
}

function function_d49e18e024448267(taskid, params) {
  look_pos = function_20d9edaee08c69a5();

  if(!isDefined(look_pos)) {
    if(isDefined(self.enemy)) {
      look_pos = self.enemy.origin;
    } else {
      return 0.5;
    }
  }

  var_e2cd873b2ecafb7f = vectornormalize2(look_pos - self.origin);
  forward = anglesToForward(self.angles);
  var_c5bd4c08173f1057 = vectordot(var_e2cd873b2ecafb7f, forward);
  score = max(math::remap(var_c5bd4c08173f1057, 0, 0.8, 0, 0.5), 0);

  if(var_c5bd4c08173f1057 > 0.8) {
    score = 1;
  }

  return score;
}

function function_c031c6f4457a8b7a() {
  devgui::function_9082edeb5db93280("<dev string:x44>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x61>", "<dev string:x70>", &function_eeb86c7b54c6d111);
  devgui::function_77df7fe7dd273e10();
}

function private function_eeb86c7b54c6d111(params) {
  phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x86>");

  if(isDefined(phobos)) {
    phobos function_44f6140c3baa49bb();
  }
}

function private function_9cf2c15d19b84ae1() {
  return getdvarint(@ "hash_be2ddf6ebf01a118", 0) > 0;
}

function private function_d0cd809659775789(text, pos) {
  if(function_9cf2c15d19b84ae1()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x94>" + text, (1, 0, 0));
  }
}

# /