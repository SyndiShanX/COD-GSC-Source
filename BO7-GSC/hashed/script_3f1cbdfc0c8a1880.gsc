/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3f1cbdfc0c8a1880.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_459d37d348a75c7f;
#using scripts\common\ai;
#using scripts\common\damage_effects;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\utility\player_utility;
#using scripts\mp\weapons;

#namespace namespace_f00ed5127b2e50b5;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"valkyrie", &init);
}

function init() {
  utility::registersharedfunc(#"valkyrie", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"valkyrie", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"valkyrie", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
  weapons::registerusedcallback("valkyrie_grenade", &function_159b933384f8d622);

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_492a1568a847cc40", &function_4903043576843e8b);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_deffdc1caf7d89fd", &function_7c8def2435280b18);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"valkyrie"][rarity];
  var_da55798eb12048a0 = {
    #var_eae87a09c4324f5b: var_337abaf6a67108d0.var_537434b2cc832ce ?? 0, #var_39a035c9e5a14d82: var_337abaf6a67108d0.var_6ae6ac8d4809c945 ?? 0, #var_bced11f5318629ee: var_337abaf6a67108d0.var_dbe5ecc4e87cd56e ?? 0, #var_7527c657f605d1a4: var_337abaf6a67108d0.var_f881f505bd8f53c8 ?? 0, #var_2e4f02ab0d88f97c: var_337abaf6a67108d0.var_e81f176ee4e670af ?? 0, #var_28316f721ee17be9: var_337abaf6a67108d0.var_d6006fd31642b228 ?? 0, #var_4b492fb3310b4973: var_337abaf6a67108d0.var_7427ca8d171a6d7f, #var_4088af4cecdb4929: var_337abaf6a67108d0.var_b25a4d69d2588f46, #var_7636d04e0e82f2b6: var_337abaf6a67108d0.var_3c315dc341bfac14 ?? 0, #var_c37b6cd024202e4: var_337abaf6a67108d0.var_204c3c1a8b3a7aa2 ?? 0, #var_e7a188ed7f880180: var_337abaf6a67108d0.var_a46ec6c7fde9280c, #var_db27aa36aecd9f5: var_337abaf6a67108d0.var_3e0eb51d825ad091 ?? 0.1, #var_4016fcc71114b90f: var_337abaf6a67108d0.var_2f689e5c85467908 ?? 0, #grenade_weapon: var_337abaf6a67108d0.valkyriegrenadeweapon
  };
  var_da55798eb12048a0.var_fb9ae0d3f991880b = function_df4f944089d614b8(var_337abaf6a67108d0);
  assert(var_da55798eb12048a0.var_c37b6cd024202e4 < var_da55798eb12048a0.var_7636d04e0e82f2b6, "<dev string:x24>");

  if(var_da55798eb12048a0.var_4b492fb3310b4973 && !self tagexists(var_da55798eb12048a0.var_4b492fb3310b4973)) {
    assertmsg("<dev string:x4f>" + var_da55798eb12048a0.var_4b492fb3310b4973 + "<dev string:x54>" + rarity);
    var_da55798eb12048a0.var_4b492fb3310b4973 = "<dev string:xb1>";
  }

  thread function_dc037865a2dabf5b(var_da55798eb12048a0);
  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_5b3efee670eee142");
  self.var_3f47493b8f551b7f = undefined;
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

function private function_df4f944089d614b8(var_337abaf6a67108d0) {
  if(getweaponrootstring(var_337abaf6a67108d0.valkyriegrenadeweapon) != "valkyrie_grenade") {
    return;
  }

  var_fb9ae0d3f991880b = {
    #var_9a856654555a2051: var_337abaf6a67108d0.var_1e53489cd9316806, #var_2ad3c2186a7bf595: var_337abaf6a67108d0.var_255a0386423b732a, #var_383c67fac5a83abf: var_337abaf6a67108d0.var_2f6c2aef13e4b0e9, #var_2f349bf69719338f: var_337abaf6a67108d0.var_d4137b08835d24e0, #var_73459e3b0a4df233: var_337abaf6a67108d0.var_d41f7eec8a260db2 ?? 0.1, #var_7efbd21471f8a6e3: var_337abaf6a67108d0.var_cef5998a9f3bc35a, #var_14977c6266a127e0: var_337abaf6a67108d0.var_4da28f750c9f174e, #var_3c316557ec634d7b: var_337abaf6a67108d0.var_162c07edfc488061, #var_1ae4b87fce834126: var_337abaf6a67108d0.var_39f926b8a714ccc0, #var_ad264a8860932cd7: var_337abaf6a67108d0.var_5d342f7b4002d2cd
  };
  assert(var_fb9ae0d3f991880b.var_383c67fac5a83abf, "<dev string:xb2>" + var_337abaf6a67108d0.skilllevel);

  if(var_337abaf6a67108d0.var_a2b32c29aecde6fa) {
    var_fb9ae0d3f991880b.var_ab0abc203e459b37 = [];

    foreach(var_28218bf7633158aa in var_337abaf6a67108d0.var_a2b32c29aecde6fa) {
      angle = var_28218bf7633158aa.var_b4a48c5e30abf8de ?? 0;
      offset = var_28218bf7633158aa.var_64937bf3b4e799ec ?? 0;
      x = cos(angle) * offset;
      y = sin(angle) * offset;
      var_fb9ae0d3f991880b.var_ab0abc203e459b37[var_fb9ae0d3f991880b.var_ab0abc203e459b37.size] = (x, y, 0);
    }
  }

  return var_fb9ae0d3f991880b;
}

function private function_dc037865a2dabf5b(var_da55798eb12048a0) {
  self endon(#"disconnect", #"hash_5b3efee670eee142");

  while(true) {
    self waittill(#"hash_66f9c5f6c9b09f1d");
    childthread function_388fb6dc001967d2(var_da55798eb12048a0);
    self waittill(#"hash_bd6ca3ad421766ad");
    function_5b6cc3fe61c2b7f0(0, 1);
  }
}

function private function_388fb6dc001967d2(var_da55798eb12048a0) {
  self notify("4a4f487f68512f");
  self endon("4a4f487f68512f");
  self endon(#"hash_bd6ca3ad421766ad");
  var_6a60d15d10bd5883 = 0;
  var_4ac400538b8d9e7f = 0;

  while(true) {
    if(self.var_3f47493b8f551b7f) {
      waitframe();
      continue;
    }

    start = self.origin;
    end = start - (0, 0, var_da55798eb12048a0.var_7636d04e0e82f2b6);
    var_74c601fd3cd26c5d = trace::create_contents(0, 1, 0, 0, 1);
    trace_result = trace::ray_trace(start, end, undefined, var_74c601fd3cd26c5d);
    var_6a60d15d10bd5883 = trace_result["hittype"] != "hittype_none" && distancesquared(start, trace_result["position"]) >= var_da55798eb12048a0.var_c37b6cd024202e4 * var_da55798eb12048a0.var_c37b6cd024202e4;

    if(var_da55798eb12048a0.var_4088af4cecdb4929 && var_6a60d15d10bd5883) {
      var_1ee22348ced85e75 = utility::drop_to_ground(self.origin);
      var_a9230a9277528281 = getaiarrayinradius(var_1ee22348ced85e75, var_da55798eb12048a0.var_4088af4cecdb4929);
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
      for(var_19657115a6b90ef = 0; var_19657115a6b90ef < var_da55798eb12048a0.var_e7a188ed7f880180; var_19657115a6b90ef++) {
        spawn_position = (var_da55798eb12048a0.var_4b492fb3310b4973 ? self gettagorigin(var_da55798eb12048a0.var_4b492fb3310b4973) : self.origin) + (0, 0, var_da55798eb12048a0.var_28316f721ee17be9);
        forward_offset = var_da55798eb12048a0.var_2e4f02ab0d88f97c;

        if(var_da55798eb12048a0.var_bced11f5318629ee > 0) {
          var_1ee22348ced85e75 = utility::drop_to_ground(self.origin);
          height = self.origin[2] - var_1ee22348ced85e75[2];
          var_176fe763ff28b8b5 = clamp(height, var_da55798eb12048a0.var_bced11f5318629ee, var_da55798eb12048a0.var_7527c657f605d1a4);
          frac = (var_176fe763ff28b8b5 - var_da55798eb12048a0.var_bced11f5318629ee) / (var_da55798eb12048a0.var_7527c657f605d1a4 - var_da55798eb12048a0.var_bced11f5318629ee);
          forward_offset = math::lerp(var_da55798eb12048a0.var_39a035c9e5a14d82, var_da55798eb12048a0.var_2e4f02ab0d88f97c, frac);
        }

        forward = vectorNormalize(math::vector_project_onto_plane(anglesToForward(self getplayerangles()), (0, 0, 1)));
        impact_position = utility::drop_to_ground(spawn_position) + forward * forward_offset;
        var_e61375ba5b8b909c = vectorNormalize(impact_position - spawn_position) * var_da55798eb12048a0.var_eae87a09c4324f5b;

        if(getdvarint(@ "hash_afe9809541cb48fe", 0)) {
          line(spawn_position, impact_position, (0, 1, 0), 1, 0, 300);
          sphere(impact_position, 50, (1, 0, 0), 0, 300);
        }

        function_6a60d15d10bd5883(var_da55798eb12048a0.grenade_weapon, spawn_position, var_e61375ba5b8b909c, var_da55798eb12048a0.var_fb9ae0d3f991880b);
        wait var_da55798eb12048a0.var_4016fcc71114b90f;
      }
    }

    self.var_3f47493b8f551b7f = 1;
    thread function_7cc3d853944a4e5c(var_da55798eb12048a0.var_db27aa36aecd9f5);
  }
}

function private function_6a60d15d10bd5883(weapon, origin, velocity, var_fb9ae0d3f991880b) {
  grenade = magicgrenademanual(weapon, origin, velocity, 0, self);

  if(var_fb9ae0d3f991880b) {
    grenade.var_8a9cb3a8ddcf6e3e = var_fb9ae0d3f991880b;
  }
}

function private function_7cc3d853944a4e5c(cooldown) {
  self notify("ac24fa31ac5c0c12");
  self endon("ac24fa31ac5c0c12");
  self endon(#"disconnect", #"hash_5b3efee670eee142");
  wait cooldown;
  self.var_3f47493b8f551b7f = 0;
}

function private function_159b933384f8d622(grenade) {
  grenade endon(#"death");
  grenade waittill(#"missile_stuck", stuck_to, var_a45bbfdea1e80e55, surface, var_93531e61285eba13, position, var_3cb607c143ecc1a3);
  grenade setscriptablepartstate("effects", grenade.var_8a9cb3a8ddcf6e3e.var_ad264a8860932cd7);
  ground_normal = var_3cb607c143ecc1a3;
  angles = grenade.angles;

  if(stuck_to && (isPlayer(stuck_to) || isagent(stuck_to))) {
    result = utility::drop_to_ground(grenade.origin, undefined, undefined, undefined, undefined, undefined, 1);
    position = result[0];
    ground_normal = result[1];
    angles = math::build_matrix_from_up_and_angles(ground_normal, grenade.angles);
  }

  var_c2a5d39d67459394 = [];
  var_ab0abc203e459b37 = grenade.var_8a9cb3a8ddcf6e3e.var_ab0abc203e459b37 ?? [(0, 0, 0)];

  foreach(offset in var_ab0abc203e459b37) {
    pos_offset = position + offset;
    vector_dot = vectordot(offset, ground_normal);
    spawn_point = pos_offset - vector_dot * ground_normal;
    var_383c67fac5a83abf = spawnscriptable(grenade.var_8a9cb3a8ddcf6e3e.var_383c67fac5a83abf, spawn_point, angles);
    var_383c67fac5a83abf setscriptablepartstate("effects", grenade.var_8a9cb3a8ddcf6e3e.var_2ad3c2186a7bf595);
    var_c2a5d39d67459394[var_c2a5d39d67459394.size] = var_383c67fac5a83abf;
  }

  var_1ae4b87fce834126 = grenade.var_8a9cb3a8ddcf6e3e.var_1ae4b87fce834126;
  var_d67b847839c5314a = spawn("trigger_rotatable_radius", position, 0, var_1ae4b87fce834126, grenade.var_8a9cb3a8ddcf6e3e.var_3c316557ec634d7b);
  var_d67b847839c5314a.angles = angles;
  var_d67b847839c5314a.var_78c77262d5a3d412 = [];
  var_d67b847839c5314a.weapon_name = grenade.weapon_name;
  var_d67b847839c5314a.owner = self;
  var_d67b847839c5314a.var_85776d0e9f6d9b35 = grenade.var_8a9cb3a8ddcf6e3e.var_7efbd21471f8a6e3;
  var_d67b847839c5314a.var_f483ae587a58b60b = grenade.var_8a9cb3a8ddcf6e3e.var_73459e3b0a4df233;
  var_d67b847839c5314a.var_58f754fa538aa779 = grenade.var_8a9cb3a8ddcf6e3e.var_2f349bf69719338f;

  if(utility::issharedfuncdefined(#"game", #"makeenterexittrigger")) {
    [[utility::getsharedfunc(#"game", #"makeenterexittrigger")]](var_d67b847839c5314a, &function_5538304104699d56, &function_ccf50487ccae0a10);
  }

  var_8bb2e30d9e67c3e1 = (var_1ae4b87fce834126, var_1ae4b87fce834126, 100);
  var_95aa1f3aa2dc2eaf = function_72d497037a6d71fb(position, var_8bb2e30d9e67c3e1, (0, 0, 0));

  if(grenade.var_8a9cb3a8ddcf6e3e.var_9a856654555a2051) {
    var_a9230a9277528281 = getaiarrayinradius(grenade.origin, var_1ae4b87fce834126);

    foreach(ai in var_a9230a9277528281) {
      if(!isalive(ai)) {
        utility::callsharedfunc(#"skills", #"hash_1b1f0da753019fa9", #"valkyrie");
      }

      if(isalive(ai) && !player_utility::isfriendly(ai.team ?? ai.agentteam, self)) {
        if(ai.type == "zombie") {
          ai utility::callsharedfunc(#"zombie", #"stunzombie", grenade.var_8a9cb3a8ddcf6e3e.var_9a856654555a2051, "stunned_on");
          continue;
        }

        ai notify(#"flashbang", ai.origin, 1, undefined, self, self.team, grenade.var_8a9cb3a8ddcf6e3e.var_9a856654555a2051);
      }
    }
  }

  if(getdvarint(@ "hash_88c8071ea10a17e8")) {
    sphere(var_d67b847839c5314a.origin, var_1ae4b87fce834126, (0, 1, 0), 0, 150);
  }

  thread function_957510786680f4b3(var_c2a5d39d67459394, var_d67b847839c5314a, grenade.var_8a9cb3a8ddcf6e3e.var_14977c6266a127e0, var_95aa1f3aa2dc2eaf);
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
    printtoscreen2d(500, 350, "<dev string:xe5>", (1, 0, 0), 1, 300);
    return;
  }

  player = level.players[0];

  if(!isDefined(player.var_dca458d5323eaa16[#"valkyrie"])) {
    printtoscreen2d(500, 350, "<dev string:x12c>", (1, 0, 0), 1, 300);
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
    printtoscreen2d(500, 350, "<dev string:x179>", (1, 0, 0), 1, 300);
    return;
  }

  player = level.players[0];

  if(!isDefined(player.var_dca458d5323eaa16[#"valkyrie"])) {
    printtoscreen2d(500, 350, "<dev string:x1ba>", (1, 0, 0), 1, 300);
    return;
  }

  var_639ed4b838038c2e = player.var_dca458d5323eaa16[#"valkyrie"];
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"valkyrie"][var_639ed4b838038c2e];
  forward = anglesToForward(player getplayerangles()) * 1000;
  pos = player getEye();
  var_fb9ae0d3f991880b = function_df4f944089d614b8(var_337abaf6a67108d0);
  player function_6a60d15d10bd5883(var_337abaf6a67108d0.valkyriegrenadeweapon, pos, forward, var_fb9ae0d3f991880b);
}

# /