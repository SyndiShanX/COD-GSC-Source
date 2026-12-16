/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3c728bafbfd264a0.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_2fe74ee229c972c3;
#using script_7b1e082b2533e255;
#using scripts\common\ai;
#using scripts\common\damage_effects;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\weapons;

#namespace namespace_f00ed5127b2e50b5;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"valkyrie", &init);
}

function init() {
  utility::registersharedfunc(#"valkyrie", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"valkyrie", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"valkyrie", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"valkyrie", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
  weapons::registerusedcallback("valkyrie_grenade", &function_159b933384f8d622);

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_492a1568a847cc40", &function_4903043576843e8b);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_deffdc1caf7d89fd", &function_7c8def2435280b18);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_a2b32c29aecde6fa) {
    var_337abaf6a67108d0.var_d3e3858d329e7497 = [];

    foreach(var_28218bf7633158aa in var_337abaf6a67108d0.var_a2b32c29aecde6fa) {
      angle = var_28218bf7633158aa.var_b4a48c5e30abf8de ?? 0;
      offset = var_28218bf7633158aa.var_64937bf3b4e799ec ?? 0;
      x = cos(angle) * offset;
      y = sin(angle) * offset;
      var_337abaf6a67108d0.var_d3e3858d329e7497[var_337abaf6a67108d0.var_d3e3858d329e7497.size] = (x, y, 0);
    }
  }

  if(var_337abaf6a67108d0.var_204c3c1a8b3a7aa2) {
    var_337abaf6a67108d0.var_70279050d6dd40ac = var_337abaf6a67108d0.var_204c3c1a8b3a7aa2 * var_337abaf6a67108d0.var_204c3c1a8b3a7aa2;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_f3e6c12d6b50229a = {
    #oncooldown: 0
  };
  assert(var_337abaf6a67108d0.var_2f6c2aef13e4b0e9, "<dev string:x24>" + var_337abaf6a67108d0.skilllevel);
  assert(var_337abaf6a67108d0.var_204c3c1a8b3a7aa2 < var_337abaf6a67108d0.var_3c315dc341bfac14, "<dev string:x57>");

  if(var_337abaf6a67108d0.var_7427ca8d171a6d7f && !self tagexists(var_337abaf6a67108d0.var_7427ca8d171a6d7f)) {
    assertmsg("<dev string:x82>" + var_337abaf6a67108d0.var_7427ca8d171a6d7f + "<dev string:x87>" + var_337abaf6a67108d0.skilllevel);
  }

  thread function_dc037865a2dabf5b(var_337abaf6a67108d0, self.var_f3e6c12d6b50229a);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_5b3efee670eee142");
  self.var_f3e6c12d6b50229a = undefined;
  function_5b6cc3fe61c2b7f0(0);
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.valkyriegrenadeweapon];
}

function private function_5b6cc3fe61c2b7f0(enable, instant) {
  self setscriptablepartstate("valkyrie_fx", enable ? "enabled" : "disabled");
  function_f2a438d8e8a8d3fe(!enable);
}

function private function_f2a438d8e8a8d3fe(enable) {
  if(!self iswingsuitdeployed()) {
    return;
  }

  if(!level.var_bb86f77304f193c4.wingsuitdata.scriptablepart) {
    return;
  }

  state = enable ? level.var_bb86f77304f193c4.wingsuitdata.var_f5aa4014b0fe262c : "off";
  self setscriptablepartstate(level.var_bb86f77304f193c4.wingsuitdata.scriptablepart, state, 0);
}

function private function_dc037865a2dabf5b(bundle, var_da55798eb12048a0) {
  self endon(#"disconnect", #"hash_5b3efee670eee142");

  while(true) {
    self waittill(#"hash_66f9c5f6c9b09f1d");
    childthread function_388fb6dc001967d2(bundle, var_da55798eb12048a0);
    self waittill(#"hash_bd6ca3ad421766ad");
    function_5b6cc3fe61c2b7f0(0, 1);
  }
}

function private function_388fb6dc001967d2(bundle, var_da55798eb12048a0) {
  self notify(#"hash_2718667053c2dd46");
  self endon(#"hash_2718667053c2dd46");
  self endon(#"hash_bd6ca3ad421766ad");
  var_6a60d15d10bd5883 = 0;
  var_4ac400538b8d9e7f = 0;

  while(true) {
    if(var_da55798eb12048a0.oncooldown) {
      waitframe();
      continue;
    }

    start = self.origin;
    end = start - (0, 0, bundle.var_3c315dc341bfac14 ?? 0);
    var_74c601fd3cd26c5d = trace::create_contents(0, 1, 0, 0, 1);
    trace_result = trace::ray_trace(start, end, undefined, var_74c601fd3cd26c5d);
    var_6a60d15d10bd5883 = trace_result["hittype"] != "hittype_none" && distancesquared(start, trace_result["position"]) >= (bundle.var_70279050d6dd40ac ?? 0);

    if(bundle.var_b25a4d69d2588f46 && var_6a60d15d10bd5883) {
      var_1ee22348ced85e75 = utility::drop_to_ground(self.origin);
      var_a9230a9277528281 = getaiarrayinradius(var_1ee22348ced85e75, bundle.var_b25a4d69d2588f46);
      var_4181133b64550dd7 = [];

      foreach(ai in var_a9230a9277528281) {
        if(ai.origin[2] <= self.origin[2]) {
          var_4181133b64550dd7[var_4181133b64550dd7.size] = ai;
        }
      }

      var_6a60d15d10bd5883 = var_4181133b64550dd7.size > 0;

      if(getdvarint(@ "hash_61cd72a74446bc26", 0)) {
        var_6a60d15d10bd5883 = 1;
      }
    }

    if(var_4ac400538b8d9e7f != var_6a60d15d10bd5883) {
      var_4ac400538b8d9e7f = var_6a60d15d10bd5883;
      function_5b6cc3fe61c2b7f0(var_4ac400538b8d9e7f);
    }

    if(var_6a60d15d10bd5883) {
      var_983098f6d86f1778 = bundle.var_e81f176ee4e670af ?? 0;
      var_bced11f5318629ee = bundle.var_dbe5ecc4e87cd56e ?? 0;
      var_7527c657f605d1a4 = bundle.var_f881f505bd8f53c8 ?? 0;

      for(var_19657115a6b90ef = 0; var_19657115a6b90ef < bundle.var_a46ec6c7fde9280c; var_19657115a6b90ef++) {
        spawn_position = (bundle.var_7427ca8d171a6d7f ? self gettagorigin(bundle.var_7427ca8d171a6d7f) : self.origin) + (0, 0, bundle.var_d6006fd31642b228 ?? 0);
        forward_offset = var_983098f6d86f1778;

        if(var_bced11f5318629ee > 0) {
          var_1ee22348ced85e75 = utility::drop_to_ground(self.origin);
          height = self.origin[2] - var_1ee22348ced85e75[2];
          var_176fe763ff28b8b5 = clamp(height, var_bced11f5318629ee, var_7527c657f605d1a4);
          frac = (var_176fe763ff28b8b5 - var_bced11f5318629ee) / (var_7527c657f605d1a4 - var_bced11f5318629ee);
          forward_offset = math::lerp(bundle.var_6ae6ac8d4809c945 ?? 0, var_983098f6d86f1778, frac);
        }

        forward = vectorNormalize(math::vector_project_onto_plane(anglesToForward(self getplayerangles()), (0, 0, 1)));
        impact_position = utility::drop_to_ground(spawn_position) + forward * forward_offset;
        var_e61375ba5b8b909c = vectorNormalize(impact_position - spawn_position) * (bundle.var_537434b2cc832ce ?? 0);

        if(getdvarint(@ "hash_afe9809541cb48fe", 0)) {
          line(spawn_position, impact_position, (0, 1, 0), 1, 0, 300);
          sphere(impact_position, 50, (1, 0, 0), 0, 300);
        }

        function_6a60d15d10bd5883(bundle.valkyriegrenadeweapon, spawn_position, var_e61375ba5b8b909c, bundle);
        wait bundle.var_2f689e5c85467908 ?? 0;
      }
    }

    var_da55798eb12048a0.oncooldown = 1;
    thread function_7cc3d853944a4e5c(var_da55798eb12048a0, bundle.var_3e0eb51d825ad091 ?? 0.1);
  }
}

function private function_6a60d15d10bd5883(weapon, origin, velocity, bundle) {
  grenade = magicgrenademanual(weapon, origin, velocity, 0, self);

  if(bundle) {
    grenade.var_38fa2975e0fdd7a2 = bundle;
  }
}

function private function_7cc3d853944a4e5c(var_da55798eb12048a0, cooldown) {
  self notify(#"hash_16ad734001698c5");
  self endon(#"hash_16ad734001698c5");
  self endon(#"disconnect", #"hash_5b3efee670eee142");
  wait cooldown;
  var_da55798eb12048a0.oncooldown = 0;
}

function private function_159b933384f8d622(grenade) {
  grenade endon(#"death");
  grenade waittill(#"missile_stuck", stuck_to, var_a45bbfdea1e80e55, surface, var_93531e61285eba13, position, var_3cb607c143ecc1a3);
  ground_normal = var_3cb607c143ecc1a3;
  angles = grenade.angles;

  if(stuck_to) {
    result = utility::drop_to_ground(grenade.origin, 0, undefined, undefined, undefined, stuck_to, 1);
    position = result[0];
    ground_normal = result[1];
    angles = math::build_matrix_from_up_and_angles(ground_normal, grenade.angles);
    grenade.origin = position;
    waitframe();
  }

  bundle = grenade.var_38fa2975e0fdd7a2;
  grenade setscriptablepartstate("effects", bundle.var_5d342f7b4002d2cd);
  var_c2a5d39d67459394 = [];
  var_ab0abc203e459b37 = bundle.var_d3e3858d329e7497 ?? [(0, 0, 0)];

  foreach(offset in var_ab0abc203e459b37) {
    pos_offset = position + offset;
    vector_dot = vectordot(offset, ground_normal);
    spawn_point = pos_offset - vector_dot * ground_normal;
    var_383c67fac5a83abf = spawnscriptable(bundle.var_2f6c2aef13e4b0e9, spawn_point, angles);
    var_383c67fac5a83abf setscriptablepartstate("effects", bundle.var_255a0386423b732a);
    var_c2a5d39d67459394[var_c2a5d39d67459394.size] = var_383c67fac5a83abf;
  }

  var_1ae4b87fce834126 = bundle.var_39f926b8a714ccc0;
  var_d67b847839c5314a = spawn("trigger_rotatable_radius", position, 1, var_1ae4b87fce834126, bundle.var_162c07edfc488061);
  var_d67b847839c5314a.angles = angles;
  var_d67b847839c5314a.var_78c77262d5a3d412 = [];
  var_d67b847839c5314a.weapon_name = grenade.weapon_name;
  var_d67b847839c5314a.owner = self;
  var_d67b847839c5314a.var_85776d0e9f6d9b35 = bundle.var_cef5998a9f3bc35a;
  var_d67b847839c5314a.var_f483ae587a58b60b = bundle.var_d41f7eec8a260db2 ?? 0.1;
  var_d67b847839c5314a.var_58f754fa538aa779 = bundle.var_d4137b08835d24e0;

  if(utility::issharedfuncdefined(#"game", #"makeenterexittrigger")) {
    [[utility::getsharedfunc(#"game", #"makeenterexittrigger")]](var_d67b847839c5314a, &function_5538304104699d56, &function_ccf50487ccae0a10);
  }

  var_8bb2e30d9e67c3e1 = (var_1ae4b87fce834126, var_1ae4b87fce834126, 100);
  var_95aa1f3aa2dc2eaf = function_72d497037a6d71fb(position, var_8bb2e30d9e67c3e1, (0, 0, 0));

  if(bundle.var_1e53489cd9316806) {
    var_a04ebeb3e1297b0b = bundle.var_1e53489cd9316806;
    var_a9230a9277528281 = getaiarrayinradius(grenade.origin, var_1ae4b87fce834126);

    foreach(ai in var_a9230a9277528281) {
      if(!player_utility::isfriendly(ai.team ?? ai.agentteam, self)) {
        if(ai.type == "zombie") {
          ai utility::callsharedfunc(#"zombie", #"stunzombie", var_a04ebeb3e1297b0b, "stunned_on");
          continue;
        }

        ai notify(#"flashbang", ai.origin, 1, undefined, self, self.team, var_a04ebeb3e1297b0b);
      }
    }
  }

  if(getdvarint(@ "hash_88c8071ea10a17e8")) {
    sphere(var_d67b847839c5314a.origin, var_1ae4b87fce834126, (0, 1, 0), 0, 150);
  }

  thread function_957510786680f4b3(var_c2a5d39d67459394, var_d67b847839c5314a, bundle.var_4da28f750c9f174e, var_95aa1f3aa2dc2eaf);
  wait 2;

  if(isDefined(grenade)) {
    grenade delete();
  }
}

function private function_5538304104699d56(entity, trigger) {
  if((isPlayer(entity) || isagent(entity)) && isalive(entity)) {
    if(!trigger.var_58f754fa538aa779 && player_utility::isfriendly(entity.team ?? entity.agentteam, trigger.owner)) {
      return;
    }

    entnum = entity getentitynumber();

    if(!trigger.var_78c77262d5a3d412[entnum]) {
      trigger.var_78c77262d5a3d412[entnum] = entity;
      entity thread function_85776d0e9f6d9b35(trigger.var_85776d0e9f6d9b35, trigger.var_f483ae587a58b60b, trigger.weapon_name, trigger.owner, trigger.origin);
      entity function_bd98ae3e72eca319(trigger.origin);
    }
  }
}

function private function_ccf50487ccae0a10(entity, trigger) {
  entnum = entity getentitynumber();

  if(trigger.var_78c77262d5a3d412[entnum]) {
    trigger.var_78c77262d5a3d412[entnum] notify(#"hash_b66c37785c5c7da7");
    trigger.var_78c77262d5a3d412[entnum] function_5818a95f73539e5b();
    trigger.var_78c77262d5a3d412[entnum] = undefined;
  }
}

function private function_85776d0e9f6d9b35(var_85776d0e9f6d9b35, var_f483ae587a58b60b, weapon_name, inflictor, origin) {
  self endon(#"hash_b66c37785c5c7da7", #"death_or_disconnect");

  while(true) {
    var_4ff2d51debdd3547 = self tagexists("j_spine4") ? self gettagorigin("j_spine4") : self.origin;
    self dodamage(var_85776d0e9f6d9b35, var_4ff2d51debdd3547, inflictor, inflictor, "MOD_FIRE", weapon_name, "torso_upper", undefined);
    wait var_f483ae587a58b60b;
  }
}

function private function_bd98ae3e72eca319(var_eb1f96c921ef5095) {
  if(isagent(self)) {
    if(self._blackboard) {
      self._blackboard.isburning = 1;
    }

    self.var_553ae45c1a5786fb = gettime();
    self.burningdirection = undefined;
    right = anglestoright(self.angles);
    var_41b92667211d327f = vectorNormalize(var_eb1f96c921ef5095 - self.origin);

    if(vectordot(right, var_41b92667211d327f) > 0) {
      self.burningdirection = "right";
    } else {
      self.burningdirection = "left";
    }

    return;
  }

  thread damage_effects::enableburnfxfortime(0.5, undefined, undefined, undefined);
}

function private function_5818a95f73539e5b() {
  if(!isalive(self)) {
    return;
  }

  if(isagent(self)) {
    level thread ai::remove_blackboard_isburning(self);
    self.burningdirection = "none";
  }
}

function private function_957510786680f4b3(var_c2a5d39d67459394, var_d67b847839c5314a, var_14977c6266a127e0, var_95aa1f3aa2dc2eaf) {
  wait var_14977c6266a127e0;

  foreach(var_45d6c536d82b526f in var_c2a5d39d67459394) {
    var_45d6c536d82b526f freescriptable();
  }

  if(var_d67b847839c5314a) {
    foreach(entity in var_d67b847839c5314a.var_78c77262d5a3d412) {
      function_ccf50487ccae0a10(entity, var_d67b847839c5314a);
    }

    var_d67b847839c5314a delete();
  }

  if(isDefined(var_95aa1f3aa2dc2eaf)) {
    destroynavobstacle(var_95aa1f3aa2dc2eaf);
  }
}

function private function_4903043576843e8b(params) {
  if(level.players.size > 1) {
    printtoscreen2d(500, 350, "<dev string:xe4>", (1, 0, 0), 1, 300);
    return;
  }

  player = level.players[0];

  if(!isDefined(player.var_dca458d5323eaa16[#"valkyrie"])) {
    printtoscreen2d(500, 350, "<dev string:x12b>", (1, 0, 0), 1, 300);
    return;
  }

  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"valkyrie"][player.var_dca458d5323eaa16[#"valkyrie"]];
  forward = anglesToForward(player getplayerangles()) * 500;
  var_870f06943fb1bf2b = player.origin + (forward[0], forward[1], 0);
  var_c512b47572fe9cea = var_870f06943fb1bf2b + (0, 0, var_337abaf6a67108d0.var_204c3c1a8b3a7aa2);
  var_82e4ffd4c82c83c1 = var_870f06943fb1bf2b + (0, 0, var_337abaf6a67108d0.var_3c315dc341bfac14);
  line(var_870f06943fb1bf2b, var_c512b47572fe9cea, (1, 0, 0), 1, 0, 1000);
  line(var_c512b47572fe9cea, var_82e4ffd4c82c83c1, (0, 1, 0), 1, 0, 10000);
}

function private function_7c8def2435280b18(params) {
  if(level.players.size > 1) {
    printtoscreen2d(500, 350, "<dev string:x178>", (1, 0, 0), 1, 300);
    return;
  }

  player = level.players[0];

  if(!isDefined(player.var_dca458d5323eaa16[#"valkyrie"])) {
    printtoscreen2d(500, 350, "<dev string:x1b9>", (1, 0, 0), 1, 300);
    return;
  }

  skill_level = player.var_dca458d5323eaa16[#"valkyrie"];
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"valkyrie"][skill_level];
  forward = anglesToForward(player getplayerangles()) * 1000;
  pos = player getEye();
  player function_6a60d15d10bd5883(var_337abaf6a67108d0.valkyriegrenadeweapon, pos, forward, var_337abaf6a67108d0);
}

# /