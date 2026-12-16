/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_699d3b456bfdd52f.gsc
**********************************************/

#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_9e3a64b15429f7c9;

function input() {
  closeai = undefined;
  var_d39b89d29cca1276 = undefined;
  spawnaimode = level.debug.spawnaimode;

  foreach(ai in spawnaimode.var_7fbb41d0fd1eb9de) {
    if(distancesquared(ai.origin, level.debug.cursor_pos) < 2304) {
      closeai = ai;
      break;
    }
  }

  foreach(enemy in spawnaimode.var_e8ba4b436d5a04a1) {
    if(distancesquared(enemy.origin, level.debug.cursor_pos) < 2304) {
      closeai = enemy;
    }
  }

  if(isDefined(closeai)) {
    highlightent(closeai);
  }

  if(!canpressuse()) {
    return;
  }

  if(!isDefined(closeai)) {
    if(isDefined(spawnaimode.var_3eab264f0d736634)) {} else {
      unhighlightent();
    }
  }

  if(isDefined(spawnaimode.highlightent) && spawnaimode.var_e8ba4b436d5a04a1.size > 0) {
    if(level.player useButtonPressed()) {
      var_eabe625d234e4b42 = undefined;

      if(isDefined(spawnaimode.var_3eab264f0d736634)) {
        if(spawnaimode.var_3eab264f0d736634 == spawnaimode.highlightent) {
          var_eabe625d234e4b42 = spawnaimode.var_3eab264f0d736634;
        }
      }

      if(isDefined(var_eabe625d234e4b42)) {
        function_eabe625d234e4b42(var_eabe625d234e4b42);
      } else {
        function_a831fbdafa79fe13(spawnaimode.highlightent);
      }

      delayusetime();
      return;
    }
  }

  if(isDefined(spawnaimode.var_f6a4c55ae04fe47c)) {
    for(i = 0; i < spawnaimode.var_f6a4c55ae04fe47c.size; i++) {
      node = spawnaimode.var_f6a4c55ae04fe47c[i];

      if(distancesquared(node.origin, level.debug.cursor_pos) < 2304) {
        var_d39b89d29cca1276 = node;
        var_262f74df41e24e1 = i;
        break;
      }
    }

    if(isDefined(var_d39b89d29cca1276)) {
      if(var_d39b89d29cca1276 != spawnaimode.var_45d28c59fd11a623) {
        var_d39b89d29cca1276 thread function_b84f41d8e3217687();
      }
    }

    if(!isDefined(var_d39b89d29cca1276)) {
      function_29d89223ccb156a8();
    }
  }

  if(isDefined(var_d39b89d29cca1276)) {
    for(button = 1; button <= 9; button++) {
      if(level.player buttonPressed(button)) {
        var_d39b89d29cca1276 notify(#"relabeled");
        var_d39b89d29cca1276 thread function_6adea47f1fc567f9(var_262f74df41e24e1, button);
        break;
      }
    }

    if(level.player buttonPressed("del")) {
      function_1956572bb60821ee(var_262f74df41e24e1);
    } else if(level.player buttonPressed("BUTTON_A")) {
      function_69bfed0e9f242145(var_d39b89d29cca1276, var_262f74df41e24e1);
    } else if(level.player buttonPressed("BUTTON_Y")) {
      function_314def0fa30afa5b(var_d39b89d29cca1276, var_262f74df41e24e1);
    }
  }

  if(level.player buttonPressed("<dev string:x24>")) {
    function_45f9db6212ade90d();
  }
}

function debug_cursor(usenavmesh) {
  level.debug.cursor_pos = (0, 0, 0);
  level notify(#"stop_debug_cursor");
  level endon(#"stop_debug_cursor");

  if(!isDefined(usenavmesh)) {
    usenavmesh = 0;
  }

  while(true) {
    start = level.player getEye();
    forward = anglesToForward(level.player getplayerangles());

    if(usenavmesh) {
      end = start + forward * 1000;
    } else {
      end = start + forward * 10000;
    }

    trace = trace::_bullet_trace(start, end, 0);

    if(usenavmesh) {
      level.debug.cursor_pos = getclosestpointonnavmesh(trace["position"]) + (0, 0, -2);
    } else {
      level.debug.cursor_pos = trace["position"];
    }

    debugaxis(level.debug.cursor_pos, (0, 0, 0), 4, 1);

    waitframe();
  }
}

function take_weapons_away() {
  storedweapons = spawnStruct();
  storedweapons.weapons = level.player getweaponslistall();
  storedweapons.clip_ammo = [];
  storedweapons.stock_ammo = [];

  foreach(index, weapon in storedweapons.weapons) {
    storedweapons.clip_ammo[index] = level.player getweaponammoclip(weapon);
    storedweapons.stock_ammo[index] = level.player getweaponammostock(weapon);
  }

  level.player takeallweapons();
  return storedweapons;
}

function give_weapons_back(storedweapons) {
  switchweaponindex = -1;

  foreach(index, weapon in storedweapons.weapons) {
    level.player giveweapon(weapon);

    if(weapon.ismelee) {
      level.player assignweaponmeleeslot(weapon);
      continue;
    }

    if(switchweaponindex < 0) {
      switchweaponindex = index;
    }

    if(isDefined(storedweapons.clip_ammo[index])) {
      level.player setweaponammoclip(weapon, storedweapons.clip_ammo[index]);
    }

    if(isDefined(storedweapons.stock_ammo[index])) {
      level.player setweaponammostock(weapon, storedweapons.stock_ammo[index]);
    }
  }

  level.player switchtoweapon(storedweapons.weapons[switchweaponindex]);
}

function canpressuse() {
  return gettime() > level.debug.spawnaimode.nextusepress;
}

function delayusetime() {
  level.debug.spawnaimode.nextusepress = gettime() + 400;
}

function function_45f9db6212ade90d() {
  spawnaimode = level.debug.spawnaimode;

  if(isDefined(spawnaimode.var_3eab264f0d736634) && isDefined(spawnaimode.var_9fe4e55604203631) && spawnaimode.var_46e7946a3de55cfa.size > 0) {
    var_74baacb4641c5bc1 = function_2eb6c235019b030c(spawnaimode.var_3eab264f0d736634);

    for(nodeindex = 0; nodeindex < spawnaimode.var_f6a4c55ae04fe47c.size; nodeindex++) {
      if(arraycontains(spawnaimode.var_9fe4e55604203631, nodeindex)) {
        function_23c0e7f2007be427(spawnaimode.var_3eab264f0d736634, spawnaimode.var_f6a4c55ae04fe47c[nodeindex], var_74baacb4641c5bc1, spawnaimode.var_46e7946a3de55cfa[nodeindex].rank);
        continue;
      }

      function_23c0e7f2007be427(spawnaimode.var_3eab264f0d736634, spawnaimode.var_f6a4c55ae04fe47c[nodeindex], var_74baacb4641c5bc1, 10);
    }

    function_17f24b8b293ae251();
  }

  function_eabe625d234e4b42(spawnaimode.var_3eab264f0d736634);
}

function function_79c823f7276acce1(var_dd0f0ba1549f1318) {
  var_e77976b1d36b5e2f = getaitypenames();

  if(var_e77976b1d36b5e2f.size == 0) {
    return;
  }

  var_294443b0502f4dc9 = [];
  var_e0307192a35a7cb7 = [];

  foreach(aitype in var_e77976b1d36b5e2f) {
    scriptbundle = getaitypescriptbundle(aitype);

    if(scriptbundle.unittype == "soldier") {
      if(scriptbundle.team == "allies" || issubstr(aitype, "ally")) {
        if(!isstartstr(aitype, "actor")) {
          aitype = strjoin("_", "actor", aitype);
        }

        var_294443b0502f4dc9[var_294443b0502f4dc9.size] = aitype;
        continue;
      }

      if(scriptbundle.team == "axis" || issubstr(aitype, "enemy")) {
        if(!isstartstr(aitype, "actor")) {
          aitype = strjoin("_", "actor", aitype);
        }

        var_e0307192a35a7cb7[var_e0307192a35a7cb7.size] = aitype;
      }
    }
  }

  var_a4bedcecf6a51e56 = function_264079d7915e1b28(var_294443b0502f4dc9);
  var_6ac826db9bff70d4 = function_264079d7915e1b28(var_e0307192a35a7cb7);
  r = randomfloat(1);
  var_36222c983d07418a = 0;

  if(var_dd0f0ba1549f1318) {
    for(i = 0; i < var_294443b0502f4dc9.size; i++) {
      if(var_36222c983d07418a + var_a4bedcecf6a51e56[i] >= r) {
        return var_294443b0502f4dc9[i];
      }

      var_36222c983d07418a += var_a4bedcecf6a51e56[i];
    }

    return;
  }

  for(i = 0; i < var_e0307192a35a7cb7.size; i++) {
    if(var_36222c983d07418a + var_6ac826db9bff70d4[i] >= r) {
      return var_e0307192a35a7cb7[i];
    }

    var_36222c983d07418a += var_6ac826db9bff70d4[i];
  }
}

function function_264079d7915e1b28(aitypes) {
  weights = [];
  var_f3d51966a83e8c4 = 1;

  if(aitypes.size == 1) {
    return [1];
  }

  if(aitypes[0] == "actor_rex_ally_sp_us_marine_ar" || aitypes[0] == "actor_rex_ally_sp_sk_marine_ar") {
    weights[weights.size] = 0.7;
    var_f3d51966a83e8c4 -= 0.7;
  } else if(aitypes[0] == "actor_rex_enemy_sp_tier1_nk_ar") {
    weights[weights.size] = 0.5;
    var_f3d51966a83e8c4 -= 0.5;
  }

  var_6a1b2b4035d4a746 = aitypes.size - 1;
  var_2f193afb37341729 = var_f3d51966a83e8c4 / var_6a1b2b4035d4a746;

  for(i = 0; i < var_6a1b2b4035d4a746; i++) {
    weights[weights.size] = var_2f193afb37341729;
  }

  return weights;
}

function function_4108dc01aa6a9b9c(origin, maxradius, minradius) {
  tacpoints = [];

  while(tacpoints.size < 1) {
    if(maxradius > 2048) {
      break;
    }

    tacpoints = function_a034a927128ada11(origin, maxradius, minradius);
    maxradius *= 2;
  }

  return tacpoints;
}

function function_8d951424b6e9c320(ai, origin, avgorigin, var_490adb9fc98d3280, var_86c13f756d0a998c, var_a429ea8eb7d16627, max_radius) {
  var_44799031d8ee360c = origin;
  tacpoints = [];
  var_94a3b343d60cc55b = 50;

  while(tacpoints.size < var_490adb9fc98d3280 && var_94a3b343d60cc55b < 2048) {
    newpoints = arraycombineunique(tacpoints, function_a034a927128ada11(var_44799031d8ee360c, max_radius, 0));

    foreach(point in newpoints) {
      if(point.groundpos == ai.origin || arraycontains(var_86c13f756d0a998c, point)) {
        newpoints = arrayremove(newpoints, point);
      }

      if(var_a429ea8eb7d16627) {
        if(distance(point.groundpos, avgorigin) < distance(ai.origin, avgorigin)) {
          newpoints = arrayremove(newpoints, point);
        }

        continue;
      }

      if(distance(point.groundpos, avgorigin) > distance(ai.origin, avgorigin)) {
        newpoints = arrayremove(newpoints, point);
      }
    }

    if(var_a429ea8eb7d16627) {
      var_44799031d8ee360c = function_3f53afe4531ac101(origin, avgorigin, var_94a3b343d60cc55b);
    } else {
      var_44799031d8ee360c = function_3f53afe4531ac101(origin, avgorigin, var_94a3b343d60cc55b * -1);
    }

    tacpoints = newpoints;
    var_94a3b343d60cc55b += 10;
  }

  return tacpoints;
}

function function_62301cb6c3432997(origin, maxradius, var_c2f7f6023c3ad01f, var_490adb9fc98d3280) {
  tacpoints = [];

  while(tacpoints.size < var_490adb9fc98d3280) {
    if(maxradius > 2048) {
      break;
    }

    tacpoints = function_83f92b0d77ecfcd3(origin, maxradius, var_c2f7f6023c3ad01f, 80);
    maxradius *= 2;
  }

  return tacpoints;
}

function function_3f53afe4531ac101(originalorigin, averageorigin, var_94a3b343d60cc55b) {
  dir = vectornormalize2(originalorigin - averageorigin);
  spawnorigin = (originalorigin[0] + dir[0] * var_94a3b343d60cc55b, originalorigin[1] + dir[1] * var_94a3b343d60cc55b, originalorigin[2]);
  return spawnorigin;
}

function function_7973bc6aa83754f0() {
  spawnaimode = level.debug.spawnaimode;
  function_3a097fd56285cd51(spawnaimode.var_7fbb41d0fd1eb9de);
  return function_f9298c1604f9e65f(spawnaimode.var_7fbb41d0fd1eb9de, spawnaimode.var_b68c29fc018b771f);
}

function function_d8a17f8e640afb34() {
  spawnaimode = level.debug.spawnaimode;
  function_c24b9ee53603753d(spawnaimode.var_7fbb41d0fd1eb9de);
  return function_f9298c1604f9e65f(spawnaimode.var_7fbb41d0fd1eb9de, spawnaimode.var_b68c29fc018b771f);
}

function function_138c8ac9339e913a() {
  spawnaimode = level.debug.spawnaimode;
  function_3a097fd56285cd51(spawnaimode.var_e8ba4b436d5a04a1);
  return function_f9298c1604f9e65f(spawnaimode.var_e8ba4b436d5a04a1, spawnaimode.enemy_origin);
}

function function_d50ca80033c9a7f6() {
  spawnaimode = level.debug.spawnaimode;
  function_c24b9ee53603753d(spawnaimode.var_e8ba4b436d5a04a1);
  return function_f9298c1604f9e65f(spawnaimode.var_e8ba4b436d5a04a1, spawnaimode.enemy_origin);
}

function function_3a097fd56285cd51(soldiers) {
  if(!canpressuse()) {
    return;
  }

  angles = (0, 0, 0);
  var_5a02e2a82c5bea52 = utility::function_11a2ebb045201379(soldiers);
  usedpoints = [];

  foreach(var_b1a515a410d1acd9 in soldiers) {
    spawnorigin = function_3f53afe4531ac101(var_b1a515a410d1acd9.origin, var_5a02e2a82c5bea52, 50);
    var_13d42d71fd1fc874 = function_8d951424b6e9c320(var_b1a515a410d1acd9, spawnorigin, var_5a02e2a82c5bea52, 1, usedpoints, 1, 50);

    if(var_13d42d71fd1fc874.size > 0) {
      point = var_13d42d71fd1fc874[0];
      var_b1a515a410d1acd9 forceteleport(point.groundpos, angles);
      var_b1a515a410d1acd9 setgoalpos(point.groundpos, 32);
      usedpoints[usedpoints.size] = point;
      continue;
    }

    iprintlnbold("Can't move further");
  }

  delayusetime();
}

function function_c24b9ee53603753d(soldiers) {
  if(!canpressuse()) {
    return;
  }

  angles = (0, 0, 0);
  var_5a02e2a82c5bea52 = utility::function_11a2ebb045201379(soldiers);
  usedpoints = [];

  foreach(var_b1a515a410d1acd9 in soldiers) {
    if(distance(var_5a02e2a82c5bea52, var_b1a515a410d1acd9.origin) < 50) {
      iprintlnbold("Can't move closer");
      return;
    }

    spawnorigin = function_3f53afe4531ac101(var_b1a515a410d1acd9.origin, var_5a02e2a82c5bea52, -50);
    var_13d42d71fd1fc874 = function_8d951424b6e9c320(var_b1a515a410d1acd9, spawnorigin, var_5a02e2a82c5bea52, 1, usedpoints, 0, 50);

    if(var_13d42d71fd1fc874.size > 0) {
      point = var_13d42d71fd1fc874[0];
      var_b1a515a410d1acd9 forceteleport(point.groundpos, angles);
      var_b1a515a410d1acd9 setgoalpos(point.groundpos, 32);
      usedpoints[usedpoints.size] = point;
      continue;
    }

    iprintlnbold("Can't move closer");
  }

  delayusetime();
}

function function_340236c8a810352f() {
  if(!canpressuse()) {
    return;
  }

  spawnaimode = level.debug.spawnaimode;

  if(!isDefined(spawnaimode) || !isDefined(spawnaimode.var_7fbb41d0fd1eb9de)) {
    return;
  }

  angles = (0, 0, 0);
  var_5a02e2a82c5bea52 = utility::function_11a2ebb045201379(spawnaimode.var_7fbb41d0fd1eb9de);
  usedpoints = [];

  foreach(var_f241f14cdca1730d in spawnaimode.var_e8ba4b436d5a04a1) {
    spawnorigin = function_3f53afe4531ac101(var_f241f14cdca1730d.origin, var_5a02e2a82c5bea52, 50);
    var_13d42d71fd1fc874 = function_8d951424b6e9c320(var_f241f14cdca1730d, spawnorigin, var_5a02e2a82c5bea52, 1, usedpoints, 1, 50);

    if(var_13d42d71fd1fc874.size > 0) {
      var_f241f14cdca1730d forceteleport(var_13d42d71fd1fc874[0].groundpos, angles);
      var_f241f14cdca1730d setgoalpos(var_13d42d71fd1fc874[0].groundpos, 32);
      usedpoints[usedpoints.size] = var_13d42d71fd1fc874[0];
      continue;
    }

    iprintlnbold("Not enough tacpoints found");
  }

  delayusetime();
  return function_f9298c1604f9e65f(spawnaimode.var_e8ba4b436d5a04a1, spawnaimode.var_b68c29fc018b771f);
}

function function_f2da74831e0f5a63() {
  if(!canpressuse()) {
    return;
  }

  spawnaimode = level.debug.spawnaimode;

  if(!isDefined(spawnaimode) || !isDefined(spawnaimode.var_7fbb41d0fd1eb9de)) {
    return;
  }

  angles = (0, 0, 0);
  var_5a02e2a82c5bea52 = utility::function_11a2ebb045201379(spawnaimode.var_7fbb41d0fd1eb9de);
  usedpoints = [];

  foreach(var_f241f14cdca1730d in spawnaimode.var_e8ba4b436d5a04a1) {
    spawnorigin = function_3f53afe4531ac101(var_f241f14cdca1730d.origin, var_5a02e2a82c5bea52, -50);
    var_13d42d71fd1fc874 = function_8d951424b6e9c320(var_f241f14cdca1730d, spawnorigin, var_5a02e2a82c5bea52, 1, usedpoints, 0, 50);

    if(var_13d42d71fd1fc874.size > 0) {
      var_f241f14cdca1730d forceteleport(var_13d42d71fd1fc874[0].groundpos, angles);
      var_f241f14cdca1730d setgoalpos(var_13d42d71fd1fc874[0].groundpos, 32);
      usedpoints[usedpoints.size] = var_13d42d71fd1fc874[0];
      continue;
    }

    iprintlnbold("Not enough tacpoints found");
  }

  delayusetime();
  return function_f9298c1604f9e65f(spawnaimode.var_e8ba4b436d5a04a1, spawnaimode.var_b68c29fc018b771f);
}

function function_f9298c1604f9e65f(var_88a3136173e293fb, origin) {
  var_fde027caf8dc422e = [];

  foreach(soldier in var_88a3136173e293fb) {
    var_fde027caf8dc422e[var_fde027caf8dc422e.size] = distance(soldier.origin, origin);
  }

  return utility::array_average(var_fde027caf8dc422e);
}

function highlightent(ent) {
  if(level.debug.spawnaimode.highlightent == ent) {
    return;
  }

  unhighlightent();
  ent hudoutlineenable("outline_nodepth_orange");
  level.debug.spawnaimode.highlightent = ent;
}

function unhighlightent() {
  if(!isDefined(level.debug.spawnaimode.highlightent)) {
    return;
  }

  level.debug.spawnaimode.highlightent hudoutlinedisable();

  if(level.debug.spawnaimode.var_3eab264f0d736634 == level.debug.spawnaimode.highlightent) {
    level.debug.spawnaimode.var_3eab264f0d736634 hudoutlineenable("outline_nodepth_cyan");
  }

  level.debug.spawnaimode.highlightent = undefined;
}

function function_a831fbdafa79fe13(ent) {
  function_eabe625d234e4b42(level.debug.spawnaimode.var_3eab264f0d736634);
  level.debug.spawnaimode.var_3eab264f0d736634 = ent;
  ent hudoutlineenable("outline_nodepth_cyan");
  ent notify(#"selected");
  level.debug.spawnaimode.highlightent = undefined;
  ent thread function_370042f865b97674(ent getorigin());
}

function function_eabe625d234e4b42(ent) {
  if(!isDefined(ent)) {
    return;
  }

  level.debug.spawnaimode.var_3eab264f0d736634 = undefined;
  ent hudoutlinedisable();
  ent notify(#"deselected");
  function_c103522153e1ec47();
  function_29d89223ccb156a8();
  function_5f8067988be27db0();
}

function function_370042f865b97674(pos) {
  self endon(#"deselected");
  spawnaimode = level.debug.spawnaimode;
  spawnaimode.var_f6a4c55ae04fe47c = [];
  spawnaimode.var_eb8e690f0786f43b = [];

  foreach(ai in spawnaimode.var_7fbb41d0fd1eb9de) {
    if(isDefined(ai.covernode)) {
      spawnaimode.var_eb8e690f0786f43b[spawnaimode.var_eb8e690f0786f43b.size] = ai.covernode;
      continue;
    }

    if(isDefined(ai.prevcovernode)) {
      spawnaimode.var_eb8e690f0786f43b[spawnaimode.var_eb8e690f0786f43b.size] = ai.prevcovernode;
    }
  }

  radius = 1024;
  nodes = getnodesinradius(pos, radius, 0);

  foreach(node in nodes) {
    if(!isDefined(spawnaimode.var_eb8e690f0786f43b) || !arraycontains(spawnaimode.var_eb8e690f0786f43b, node)) {
      spawnaimode.var_f6a4c55ae04fe47c[spawnaimode.var_f6a4c55ae04fe47c.size] = node;
    }
  }

  while(true) {
    foreach(node in spawnaimode.var_f6a4c55ae04fe47c) {
      orientedbox(node.origin, (32, 32, 16), node.angles, (1, 1, 1), 1);
      forward = vectorNormalize(anglesToForward(node.angles));
      endpoint = (node.origin[0] + forward[0] * 32, node.origin[1] + forward[1] * 32, node.origin[2]);
      line(node.origin, endpoint, (1, 1, 0), 1, 1);
    }

    waitframe();
  }
}

function function_5f8067988be27db0() {
  if(!isDefined(level.debug.spawnaimode.var_f6a4c55ae04fe47c)) {
    return;
  }

  level.debug.spawnaimode.var_f6a4c55ae04fe47c = undefined;
}

function function_b84f41d8e3217687() {
  function_29d89223ccb156a8();
  self endon(#"hash_48b79a9b6cd69de7");
  level.debug.spawnaimode.var_45d28c59fd11a623 = self;

  while(true) {
    orientedbox(self.origin, (32, 32, 16), self.angles, (1, 1, 0), 0);
    waitframe();
  }
}

function function_29d89223ccb156a8() {
  if(!isDefined(level.debug.spawnaimode.var_45d28c59fd11a623)) {
    return;
  }

  level.debug.spawnaimode.var_45d28c59fd11a623 notify(#"hash_48b79a9b6cd69de7");
  level.debug.spawnaimode.var_45d28c59fd11a623 = undefined;
}

function function_69bfed0e9f242145(node, nodeid) {
  spawnaimode = level.debug.spawnaimode;

  if(isDefined(spawnaimode.var_46e7946a3de55cfa[nodeid])) {
    var_a43321a6feee262d = spawnaimode.var_46e7946a3de55cfa[nodeid].rank;

    if(var_a43321a6feee262d == 9) {
      function_1956572bb60821ee(nodeid);
    } else {
      function_1956572bb60821ee(nodeid);
      node thread function_6adea47f1fc567f9(nodeid, var_a43321a6feee262d + 1);
    }
  } else {
    node thread function_6adea47f1fc567f9(nodeid, 1);
  }

  delayusetime();
}

function function_314def0fa30afa5b(node, nodeid) {
  spawnaimode = level.debug.spawnaimode;

  if(isDefined(spawnaimode.var_46e7946a3de55cfa[nodeid])) {
    var_a43321a6feee262d = spawnaimode.var_46e7946a3de55cfa[nodeid].rank;

    if(var_a43321a6feee262d == 1) {
      function_1956572bb60821ee(nodeid);
    } else {
      function_1956572bb60821ee(nodeid);
      node thread function_6adea47f1fc567f9(nodeid, var_a43321a6feee262d - 1);
    }
  } else {
    node thread function_6adea47f1fc567f9(nodeid, 9);
  }

  delayusetime();
}

function function_6adea47f1fc567f9(nodeid, rank) {
  self endon(#"relabeled");
  spawnaimode = level.debug.spawnaimode;

  if(!isDefined(spawnaimode.var_46e7946a3de55cfa)) {
    spawnaimode.var_46e7946a3de55cfa = [];
  }

  if(!isDefined(spawnaimode.var_46e7946a3de55cfa[nodeid])) {
    spawnaimode.var_46e7946a3de55cfa[nodeid] = {};
  }

  spawnaimode.var_46e7946a3de55cfa[nodeid].rank = rank;

  if(!isDefined(spawnaimode.var_9fe4e55604203631)) {
    spawnaimode.var_9fe4e55604203631 = [];
  }

  if(!arraycontains(spawnaimode.var_9fe4e55604203631, nodeid)) {
    spawnaimode.var_9fe4e55604203631[spawnaimode.var_9fe4e55604203631.size] = nodeid;
  }

  while(true) {
    print3d(self.origin, rank);
    waitframe();
  }
}

function function_1956572bb60821ee(nodeid) {
  spawnaimode = level.debug.spawnaimode;

  if(isDefined(spawnaimode.var_9fe4e55604203631) && arraycontains(spawnaimode.var_9fe4e55604203631, nodeid)) {
    spawnaimode.var_f6a4c55ae04fe47c[nodeid] notify(#"relabeled");
    spawnaimode.var_46e7946a3de55cfa[nodeid] = undefined;
    spawnaimode.var_9fe4e55604203631 = arrayremove(spawnaimode.var_9fe4e55604203631, nodeid);
  }
}

function function_c103522153e1ec47() {
  spawnaimode = level.debug.spawnaimode;

  if(isDefined(spawnaimode.var_9fe4e55604203631)) {
    foreach(node in spawnaimode.var_9fe4e55604203631) {
      function_1956572bb60821ee(node);
    }
  }

  spawnaimode.var_46e7946a3de55cfa = undefined;
  spawnaimode.var_9fe4e55604203631 = undefined;
}

function function_4705bade66cfbb4b(label) {
  self endon(#"death");

  while(true) {
    print3d(self.origin, label);
    waitframe();
  }
}

function function_ef0aa4a050bec677(target) {
  while(!isDefined(target)) {
    self function_fa32376aaa88a7a2(self.origin, 2048);
    target = self.enemy;
    waitframe();
  }

  self endon(#"hash_9d60c876021689b9");
  self endon(#"death");

  while(true) {
    if(isDefined(self) && isDefined(target)) {
      line(self.origin, target.origin, (1, 1, 0));
    }

    waitframe();
  }
}

# /