/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1187904f70bad0ea.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace zombie_deathworm;

function function_1e7b97dd052505ac(aitypescriptbundle) {
  if(utility::flag("deathworm_arena_precache_init")) {
    return;
  }

  utility::flag_set("deathworm_arena_precache_init");
  function_c4610ba5961e672a();
  level.var_28dd04f9f480d5b1 = getnoentvolumearray("deathworm_exclude_unburrow", #script_noteworthy);
  level.var_6c7067692ba0c727 = getnoentvolumearray("deathworm_exclude_melee", #script_noteworthy);

  level thread function_dbf49c34a49c13e8();
}

function function_b99d9c9e039f92b0() {
  var_a0ea22c4dcbee483 = function_73c9382b02f4adc(self.origin);

  if(!isDefined(var_a0ea22c4dcbee483)) {
    level.var_9c8a418786233583++;
    var_a0ea22c4dcbee483 = {
      #var_acbda1a613de7dcb: level.var_9c8a418786233583, #radius: 2000, #origin: self.origin
    };
    level.var_a0fd3f0c0b2b982c[level.var_a0fd3f0c0b2b982c.size] = var_a0ea22c4dcbee483;
    level.var_4398231e0c7c7480[level.var_9c8a418786233583] = [var_a0ea22c4dcbee483];
  }

  function_435fe0c474d150b8(var_a0ea22c4dcbee483);

  function_d6cc3c0f8580e9dd();
}

function function_7f3537fdfe0848b5() {
  assert(isDefined(self.var_bd1f15490f7391d.origin));
  return self.var_bd1f15490f7391d.origin;
}

function function_c4a508831f32363f() {
  assert(isDefined(self.var_bd1f15490f7391d.radius));
  return self.var_bd1f15490f7391d.radius;
}

function function_34a6c2e0df88688c() {
  assert(isDefined(self.var_bd1f15490f7391d.var_acbda1a613de7dcb));
  return self.var_bd1f15490f7391d.var_acbda1a613de7dcb;
}

function function_435fe0c474d150b8(var_a0ea22c4dcbee483) {
  assert(isDefined(var_a0ea22c4dcbee483.origin));
  assert(isDefined(var_a0ea22c4dcbee483.radius));
  self.var_bd1f15490f7391d = var_a0ea22c4dcbee483;
}

function function_9073d5c7012a71b6(pos) {
  foreach(volume in level.var_28dd04f9f480d5b1) {
    if(ispointinvolume(pos, volume)) {
      return true;
    }
  }

  return false;
}

function function_c1592b3e647c3368(pos) {
  foreach(volume in level.var_6c7067692ba0c727) {
    if(ispointinvolume(pos, volume)) {
      return true;
    }
  }

  return false;
}

function function_73c9382b02f4adc(pos) {
  foreach(var_a0ea22c4dcbee483 in level.var_a0fd3f0c0b2b982c) {
    dist_sq = distancesquared(var_a0ea22c4dcbee483.origin, pos);

    if(dist_sq < squared(var_a0ea22c4dcbee483.radius)) {
      return var_a0ea22c4dcbee483;
    }
  }
}

function function_933a125e28cb04b5() {
  self endon(#"death");

  while(utility::ent_flag("is_underground")) {
    var_acbda1a613de7dcb = function_34a6c2e0df88688c();

    if(level.var_4398231e0c7c7480[var_acbda1a613de7dcb].size <= 1) {
      return;
    }

    var_a2c1ba543c7b09c0 = undefined;
    var_9c934b9e29e875f8 = -1;

    foreach(var_a0ea22c4dcbee483 in level.var_4398231e0c7c7480[var_acbda1a613de7dcb]) {
      influence = getplayerinfluenceatposition(var_a0ea22c4dcbee483.origin, 1);

      if(influence > var_9c934b9e29e875f8) {
        var_9c934b9e29e875f8 = influence;
        var_a2c1ba543c7b09c0 = var_a0ea22c4dcbee483;
      }

      waitframe();
    }

    function_435fe0c474d150b8(var_a2c1ba543c7b09c0);
    waitframe();
  }
}

function function_c4610ba5961e672a() {
  while(!isDefined(level.struct_class_names)) {
    waitframe();
  }

  level.var_4398231e0c7c7480 = [];
  level.var_a0fd3f0c0b2b982c = [];
  var_a1cf66f177d17bd0 = utility::getStructArray("deathworm_arena", "script_noteworthy");
  level.var_9c8a418786233583 = 0;

  foreach(var_a0ea22c4dcbee483 in var_a1cf66f177d17bd0) {
    function_8d188c61de6a181(var_a0ea22c4dcbee483);
  }
}

function function_8d188c61de6a181(var_a0ea22c4dcbee483) {
  if(!isDefined(var_a0ea22c4dcbee483)) {
    level.var_9c8a418786233583++;
    return level.var_9c8a418786233583;
  }

  if(isDefined(var_a0ea22c4dcbee483.var_acbda1a613de7dcb)) {
    return var_a0ea22c4dcbee483.var_acbda1a613de7dcb;
  }

  var_ed92d3edd3eded9 = undefined;

  if(isDefined(var_a0ea22c4dcbee483.target)) {
    var_ed92d3edd3eded9 = utility::getStruct(var_a0ea22c4dcbee483.target, "targetname");
  }

  var_acbda1a613de7dcb = function_8d188c61de6a181(var_ed92d3edd3eded9);
  var_a0ea22c4dcbee483.var_acbda1a613de7dcb = var_acbda1a613de7dcb;

  if(!isDefined(level.var_4398231e0c7c7480[var_acbda1a613de7dcb])) {
    level.var_4398231e0c7c7480[var_acbda1a613de7dcb] = [];
  }

  level.var_4398231e0c7c7480[var_acbda1a613de7dcb][level.var_4398231e0c7c7480[var_acbda1a613de7dcb].size] = var_a0ea22c4dcbee483;
  level.var_a0fd3f0c0b2b982c[level.var_a0fd3f0c0b2b982c.size] = var_a0ea22c4dcbee483;
  return var_acbda1a613de7dcb;
}

function function_d6cc3c0f8580e9dd() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x40>", "<dev string:x4c>", &function_ad47fa9ad7a65d46);
  devgui::function_77df7fe7dd273e10();
}

function private function_6092041cbc2ec025() {
  return getdvarint(@ "deathworm_debug_arena", 0) > 0;
}

function private function_ad47fa9ad7a65d46() {
  devgui::function_3f8a26ec96988e80("<dev string:x5d>", @ "deathworm_debug_arena");
}

function private function_ab638dc78621c131(text, pos) {
  if(function_6092041cbc2ec025()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x73>" + text, (1, 0, 0));
  }
}

function private function_dbf49c34a49c13e8() {
  level endon(#"game_ended");

  while(true) {
    if(!function_6092041cbc2ec025()) {
      waitframe();
      continue;
    }

    if(!isDefined(level.players[0])) {
      waitframe();
      continue;
    }

    var_f39d8960915f9a15 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x85>");

    if(isDefined(var_f39d8960915f9a15)) {
      var_793675ba2ccf7f79 = (0, 0.5, 1);
      utility::draw_circle(var_f39d8960915f9a15 function_7f3537fdfe0848b5(), var_f39d8960915f9a15 function_c4a508831f32363f(), var_793675ba2ccf7f79, 1, 1, 1);
      sphere(var_f39d8960915f9a15 function_7f3537fdfe0848b5(), 100, var_793675ba2ccf7f79, 1, 1);
      print3d(var_f39d8960915f9a15 function_7f3537fdfe0848b5(), "<dev string:x96>", var_793675ba2ccf7f79);
      var_aaf3810410e21411 = (1, 0.2, 0.2);
      sphere(var_f39d8960915f9a15.var_ab01c4e7e6729879.origin, 30, var_aaf3810410e21411, 1, 1);
      print3d(var_f39d8960915f9a15.var_ab01c4e7e6729879.origin + (0, 0, -10), "<dev string:xab>", var_aaf3810410e21411, 0.8, 0.5);
    }

    foreach(var_a0ea22c4dcbee483 in level.var_a0fd3f0c0b2b982c) {
      var_793675ba2ccf7f79 = (0.2, 0.5, 0.8);

      if(isDefined(var_a0ea22c4dcbee483.radius)) {
        influence = getplayerinfluenceatposition(var_a0ea22c4dcbee483.origin, 1);
        utility::draw_circle(var_a0ea22c4dcbee483.origin, var_a0ea22c4dcbee483.radius, var_793675ba2ccf7f79, 0.7, 1, 1);
        sphere(var_a0ea22c4dcbee483.origin, 50, var_793675ba2ccf7f79, 1, 1);
        print3d(var_a0ea22c4dcbee483.origin, "<dev string:xc7>" + var_a0ea22c4dcbee483.var_acbda1a613de7dcb + "<dev string:xdd>" + influence, var_793675ba2ccf7f79, 0.7);
      }
    }

    foreach(var_790844c409a3f2c3 in level.var_28dd04f9f480d5b1) {
      orientedbox(var_790844c409a3f2c3.origin, (20, 20, 20), var_790844c409a3f2c3.angles, (1, 0, 0), 1, 1);
      print3d(var_790844c409a3f2c3.origin, "<dev string:xee>", (1, 0, 0), 0.7, 0.5);
    }

    waitframe();
  }
}

# /