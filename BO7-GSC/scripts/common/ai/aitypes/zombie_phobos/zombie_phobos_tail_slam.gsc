/*******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_tail_slam.gsc
*******************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_290c63919fb4afde;
#using scripts\common\ai\aitypes\zombie_phobos\zombie_phobos_collision.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_a7c522310deff703;

function function_f07df5f77bb2a165(var_4b4d72d84afd1ebd) {}

function function_9617329bae4ffaf4() {
  function_e098d3cdcc071a66();
}

function function_ff8ef10501240e6b() {
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb), "<dev string:x24>");
  thread function_fffcbc4576ccb80c();
}

function private function_fffcbc4576ccb80c() {
  self endon(#"death");

  while(true) {
    self waittill(#"phobos_tail_slam_start");
    function_77320b2a2628d6cd();
  }
}

function private function_77320b2a2628d6cd() {
  self endon(#"death");
  self endon(#"bmeleeended");

  while(true) {
    utility::waittill_notify_or_timeout("hit", 1.25);
    thread function_9fc58a162b42a8a2();
  }
}

function private function_9fc58a162b42a8a2() {
  self notify(#"hash_111f07fe6089c429");
  self endon(#"hash_111f07fe6089c429");
  var_f6f39fe0e57c49c2 = self gettagorigin("j_tail3");
  var_4ebb0c3893987de1 = var_f6f39fe0e57c49c2 + anglesToForward(self gettagangles("j_tail3")) * 0;
  var_ed4f9e6b5701c53f = getgroundposition(var_4ebb0c3893987de1, 15);
  range = 300;
  var_f4ee9efd44c5664 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_312803b9b764a41d ?? 120;
  var_d0999d52cff391e0 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f2b01462ff599805 ?? 60;
  var_c41b29bee5624d00 = "on";
  var_67f64562426f0bd2 = gettime() - (self.var_820f12baf6569517 ?? 0);

  if(var_67f64562426f0bd2 < 2000) {
    var_c41b29bee5624d00 = "on_small";
  }

  self.var_820f12baf6569517 = gettime();
  utility::function_7c10ea82c1e305b8("tail_slam", var_c41b29bee5624d00);
  earthquake(0.4, 3, var_ed4f9e6b5701c53f, range + 100);
  var_840926d75db91652 = function_797bdec91c5f796e(self, var_ed4f9e6b5701c53f, range);
  var_52a66f2dae60afa2 = function_797bdec91c5f796e(self, var_ed4f9e6b5701c53f, range * 1);
  var_8cc756edb2e0df49 = arrayremove(var_52a66f2dae60afa2, var_840926d75db91652);

  foreach(var_90ec0886f9ccf215 in var_840926d75db91652) {
    if(var_90ec0886f9ccf215 utility::ent_flag("tail_slammed") && !var_90ec0886f9ccf215 isonground()) {
      continue;
    }

    if(namespace_b0c007e629005afd::function_3b8d51841b7173d3(var_90ec0886f9ccf215)) {
      continue;
    }

    if(var_90ec0886f9ccf215.inlaststand) {
      continue;
    }

    var_90ec0886f9ccf215 utility::ent_flag_set("tail_slammed");
    var_90ec0886f9ccf215 thread utility::ent_flag_clear_delayed("tail_slammed", 10);

    if(isPlayer(var_90ec0886f9ccf215)) {
      var_90ec0886f9ccf215 dodamage(var_f4ee9efd44c5664, self.origin, self, self, "MOD_MELEE");
      function_aff9e3318887c1fb(self, var_90ec0886f9ccf215);
      var_90ec0886f9ccf215 playRumbleOnEntity("heavy_2s");
      continue;
    }

    if(isai(var_90ec0886f9ccf215)) {
      var_90ec0886f9ccf215 zombie_knockdown::function_6fc167d4a3590991(var_ed4f9e6b5701c53f, 300, 50);

      if(var_90ec0886f9ccf215.team != self.team) {
        var_90ec0886f9ccf215 dodamage(var_f4ee9efd44c5664, self.origin, self, self, "MOD_MELEE");
      }
    }
  }

  foreach(var_90ec0886f9ccf215 in var_8cc756edb2e0df49) {
    if(var_90ec0886f9ccf215 utility::ent_flag("tail_slammed")) {
      continue;
    }

    if(namespace_b0c007e629005afd::function_3b8d51841b7173d3(var_90ec0886f9ccf215)) {
      continue;
    }

    if(isPlayer(var_90ec0886f9ccf215)) {
      var_90ec0886f9ccf215 dodamage(var_d0999d52cff391e0, self.origin, self, self, "MOD_MELEE");
      function_3b6d1c4ba861b9a7(self, var_90ec0886f9ccf215);
    }
  }
}

function private function_797bdec91c5f796e(phobos, center, radius) {
  targets = [];
  potential_targets = getplayersandaiarrayinradius(center, radius);

  foreach(target in potential_targets) {
    if(target == phobos) {
      continue;
    }

    if(isPlayer(target) && target.team == phobos.team) {
      continue;
    }

    targets[targets.size] = target;

    if(function_c7c83b16815bfcb0()) {
      line(target getcentroid(), center, (1, 0, 0));
    }
  }

  if(function_c7c83b16815bfcb0()) {
    utility::draw_circle(center, radius);
  }

  return targets;
}

function private function_aff9e3318887c1fb(phobos, player) {
  player_velocity = player getvelocity();
  var_c51215b779b5fe59 = undefined;

  if(length(player_velocity) > 200 && length2dsquared(player_velocity) > 0) {
    var_c51215b779b5fe59 = vectornormalize2(player_velocity);
  } else {
    var_c51215b779b5fe59 = vectornormalize2(player.origin - phobos.origin);
  }

  var_5353cc84fc825d3 = anglestoright(vectortoangles(var_c51215b779b5fe59));
  var_f33f8b9259fbb7e9 = rotatepointaroundvector(var_5353cc84fc825d3, var_c51215b779b5fe59, getdvarfloat(@ "hash_b27c04183d179395", 75));
  player knockback(var_f33f8b9259fbb7e9, getdvarfloat(@ "hash_8974c77c4c4563cc", 700), 1);
}

function private function_3b6d1c4ba861b9a7(phobos, player) {
  var_c51215b779b5fe59 = vectornormalize2(player.origin - phobos.origin);
  var_5353cc84fc825d3 = anglestoright(vectortoangles(var_c51215b779b5fe59));
  var_f33f8b9259fbb7e9 = rotatepointaroundvector(var_5353cc84fc825d3, var_c51215b779b5fe59, 30);
  player knockback(var_f33f8b9259fbb7e9, 100, 1);
}

function private function_e098d3cdcc071a66() {
  devgui::function_9082edeb5db93280("<dev string:x98>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb0>", "<dev string:xc0>", &function_1bb34a9a10ae57a0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd7>", "<dev string:xe7>", &function_6382a892bfba071f);
  devgui::function_77df7fe7dd273e10();
}

function private function_1bb34a9a10ae57a0(params) {
  phobos = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xfe>");

  if(isDefined(phobos)) {
    phobos namespace_2823e49aa0908abb::function_e5b80d1457b1280();
  }
}

function private function_6382a892bfba071f(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x10c>", @ "hash_cc61e29715266e9c");
}

function private function_c7c83b16815bfcb0() {
  return getdvarint(@ "hash_cc61e29715266e9c", 0) > 0;
}

# /