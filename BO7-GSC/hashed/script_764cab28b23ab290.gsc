/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_764cab28b23ab290.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_26449e17ccb5e71b;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_407972ed40797fe5;
#using script_456cc4da5869140b;
#using script_49e4a4c208f44b76;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using script_d8c202a343c56c2;
#using scripts\anim\dialogue;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;

#namespace namespace_52aba2f352ef9408;

function function_cb4bc3471c76788c(origin, playerradius = 64, airadius = 128, var_c1fce28842b12ea = 100, var_9a61a837f7029c25 = 512, owner = undefined, mod = "MOD_EXPLOSIVE") {
  radiusdamage(origin, playerradius, var_c1fce28842b12ea, var_c1fce28842b12ea >> 2, owner, mod);

  if(getdvarint(@ "hash_8ea44c9fb3058bb5", 0) >= 1) {
    level thread namespace_9b1aa3bb57fcf203::drawsphere(origin, playerradius, 1, (1, 0, 0));
  }

  function_7e8b8153f3f2566(origin, airadius, var_9a61a837f7029c25, owner);
}

function function_7e8b8153f3f2566(origin, radius = 128, damage = 512, owner = undefined, mod = "MOD_EXPLOSIVE") {
  if(getdvarint(@ "hash_8ea44c9fb3058bb5", 0) >= 1) {
    level thread namespace_9b1aa3bb57fcf203::drawsphere(origin, radius, 1, (1, 1, 0));
  }

  aigroup = getaiarrayinradius(origin, radius);
  processed = 0;
  radiussq = radius * radius;

  foreach(ai in aigroup) {
    if(ai.team == owner.team) {
      continue;
    }

    if(ai.ztron.boss) {
      continue;
    }

    if(!isalive(owner)) {
      owner = undefined;
    }

    var_cf670d937911be62 = clamp(distance2dsquared(ai.origin, origin) / radiussq, 0, 1);
    dmg = int(damage * var_cf670d937911be62);
    ai dodamage(dmg, origin + (0, 0, 12), owner, owner, mod);

    if(ai.health > 0) {
      if(ai zombie_knockdown::function_19d6107cb6bdff5c() == 0) {
        ai zombie_knockdown::function_6fc167d4a3590991(origin);
      }
    }

    processed++;

    if(processed > 5) {
      processed = 0;
      waitframe();
    }
  }
}

function function_9fc51a12002e4f4f(bossKills = 1, var_33a232241e88ec53 = 0) {
  self notify(#"hash_ecd915aff8fde12b");
  self endon(#"hash_ecd915aff8fde12b");
  level.ztron.var_87c3bb3342238709 = 1;
  zombies = level.ztron.zombies;

  foreach(zombie in zombies) {
    if(!isalive(zombie)) {
      continue;
    }

    if(!bossKills && zombie.ztron.boss) {
      continue;
    }

    if(var_33a232241e88ec53) {
      zombie delete();
    } else {
      zombie kill();
    }

    waitframe();
  }

  level.ztron.var_87c3bb3342238709 = 0;
}

function function_c8250171b708089c(ent = level, flag = "ztron_round_spawning", time = 0, attacker, mod = "MOD_UNKNOWN", var_f7ac6c0c54ca2011 = 1, var_95ece2c22ad2865 = 1) {
  self notify(#"hash_942f04fc1e9c0172");
  self endon(#"hash_942f04fc1e9c0172");
  self endon(#"death");

  while(ent utility::flag(flag)) {
    wait 0.5;
  }

  thread function_ea0a0be5c5468c48(time, attacker, mod, var_f7ac6c0c54ca2011, var_95ece2c22ad2865);
}

function function_ea0a0be5c5468c48(time = 0, attacker, mod = "MOD_UNKNOWN", var_f7ac6c0c54ca2011 = 1, var_95ece2c22ad2865 = 1) {
  self notify(#"hash_fad296df3b4f9a45");
  self endon(#"hash_fad296df3b4f9a45");
  level endon(#"ztron_game_is_over");

  if(!isDefined(self)) {
    return;
  }

  if(self.var_d89c9a083a4bef17) {
    return;
  }

  if(self.ztron.boss && var_95ece2c22ad2865) {
    return;
  }

  self endon(#"death");
  function_d2b15d607da99c9c(time);

  while(gettime() < self.var_def84e346e4db0c2) {
    wait 0.28;
  }

  self setCanDamage(1);
  val::function_fe5fe7cd67808fa1(1);
  self.var_a436a6789de5017c = var_f7ac6c0c54ca2011;

  if(self.ztron.boss) {
    self kill();
    return;
  }

  self dodamage(self.health, self.origin, attacker, attacker, mod, undefined);
}

function function_b9c77e54af91a636(dir, var_158a61221e6b27b4 = 100, var_24ed309d808c077a) {
  profilestart();

  if(self.no_ragdoll) {
    profilestop();
    return;
  }

  self.var_33df89471a965163 = 1;

  if(!isDefined(var_24ed309d808c077a)) {
    var_24ed309d808c077a = self getcorpseentity();
  }

  if(dir && isDefined(var_24ed309d808c077a)) {
    var_158a61221e6b27b4 = clamp(var_158a61221e6b27b4, 0, 400000);
    v_launch = dir * var_158a61221e6b27b4;
    var_24ed309d808c077a startragdollfromimpact("torso_lower", v_launch);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_ragdoll_launched", self.origin);
  }

  profilestop();
  return var_24ed309d808c077a;
}

function function_afa1f6a404783c8a(dir, var_158a61221e6b27b4 = 100, attacker, var_f7ac6c0c54ca2011 = 1) {
  assert(!isPlayer(self));

  if(!isDefined(self)) {
    return;
  }

  if(self.ztron.boss) {
    return;
  }

  function_ea0a0be5c5468c48(0, attacker, undefined, var_f7ac6c0c54ca2011);

  if(!isagent(self)) {
    return;
  }

  if(isalive(self)) {
    return;
  }

  if(self.var_33df89471a965163) {
    return;
  }

  dir = vectorNormalize(dir);
  return function_b9c77e54af91a636(dir, var_158a61221e6b27b4);
}

function function_d2b15d607da99c9c(timesec) {
  var_e52b455ce622a709 = gettime();

  if(isDefined(timesec)) {
    var_e52b455ce622a709 += timesec * 1000;
  }

  self.marked_for_death = 1;
  self.var_def84e346e4db0c2 = var_e52b455ce622a709;
}

function function_494e6b73ea596cc7(timeout = 5, var_62674cf7698a32f9) {
  if(timeout > 0) {
    timeout = gettime() + timeout * 1000;

    while(function_cdd411b0cc1f9d80(var_62674cf7698a32f9).size > 0 && gettime() < timeout) {
      waitframe();
    }

    return;
  }

  while(function_cdd411b0cc1f9d80(var_62674cf7698a32f9).size > 0) {
    waitframe();
  }
}

function function_3fe38741460a4a49(start, var_7aacb80d67dab837 = 48, var_1549f1d77c2d2270 = -1024) {
  groundtracecontents = trace::create_world_contents();
  groundtrace = trace::ray_trace(start + (0, 0, var_7aacb80d67dab837), start + (0, 0, var_1549f1d77c2d2270), undefined, groundtracecontents);
  return groundtrace["position"];
}

function function_edbdef29925b4c66(start, var_7aacb80d67dab837 = 48, var_1549f1d77c2d2270 = -1024) {
  groundtracecontents = physics_createcontents(["physicscontents_playerclip", "physicscontents_aiclip", "physicscontents_itemclip", "physicscontents_water"]);
  groundtrace = trace::ray_trace(start + (0, 0, var_7aacb80d67dab837), start + (0, 0, var_1549f1d77c2d2270), undefined, groundtracecontents);
  return groundtrace["position"];
}

function function_2dcb2513692d8ffa(time) {
  self endon(#"death");

  if(time > 0) {
    wait time;
  }

  self notify(#"deletemedelay");

  if(isDefined(self.anchor)) {
    self.anchor delete();
  }

  if(isDefined(self.pickup)) {
    self.pickup = undefined;
  }

  if(isDefined(self.trigger)) {
    self.trigger delete();
  }

  waittillframeend();

  if(isai(self)) {
    agent_utils::despawnagent();
    return;
  }

  self delete();
}

function function_7107a319b8a253f7(note, waittime = 6) {
  self endon(#"death");
  self endon(note);
  wait waittime;
  self notify(note);
}

function function_d54d1c1fe00833d6(waitdelay) {
  if(isDefined(waitdelay)) {
    wait waitdelay;
  }

  removeallcorpses();
}

function function_7b0c2b51587cc10b() {
  enemies = function_cdd411b0cc1f9d80();
  return enemies.size;
}

function function_8d52724a8d58c635(name) {
  results = [];

  foreach(enemy in function_cdd411b0cc1f9d80()) {
    if(isDefined(enemy.var_71c2b26838e90f44.name) && getxhash(enemy.var_71c2b26838e90f44.name) == getxhash(name)) {
      results = arraycombineunique(results, [enemy]);
    }
  }

  return results.size;
}

function function_cdd411b0cc1f9d80(var_62674cf7698a32f9 = 0) {
  enemies = level.ztron.zombies;

  if(var_62674cf7698a32f9) {
    var_642a703e8da6eabc = [];

    foreach(enemy in enemies) {
      if(enemy.allowdeath) {
        var_642a703e8da6eabc[var_642a703e8da6eabc.size] = enemy;
      }
    }

    return var_642a703e8da6eabc;
  }

  return enemies;
}

function function_4430e75095fb2a8() {
  enemies = function_cdd411b0cc1f9d80();

  foreach(var_47e68fbe52b828e8 in enemies) {
    var_47e68fbe52b828e8 thread function_2dcb2513692d8ffa();
  }
}

function function_618be0d14a064e83(killNote = "death", note, callback, param) {
  self notify(#"hash_6187e1ec70cfddc7");
  self endon(#"hash_6187e1ec70cfddc7");
  self endon(killNote);
  self waittill(note);

  if(!isDefined(callback)) {
    return;
  }

  if(isDefined(param)) {
    self thread[[callback]](param);
    return;
  }

  self thread[[callback]]();
}

function function_5006c63bedcbf32(note, callback, param) {
  self notify(#"hash_757ef4a0474f393d");
  self endon(#"hash_757ef4a0474f393d");
  function_618be0d14a064e83("disconnect", note, callback, param);
}

function function_1544885c712921f8(player) {
  assert(isDefined(self), "<dev string:x24>");
  assert(isDefined(player), "<dev string:x45>");
  assert(isPlayer(player), "<dev string:x68>");
  self endon(#"death");
  player waittill(#"disconnect");

  if(isDefined(self)) {
    function_2dcb2513692d8ffa(0.05);
  }
}

function function_f7544bfa701db406(other) {
  self endon(#"death");
  other waittill(#"death");
  self delete();
}

function function_36239518d8da65f0(other, note) {
  if(!isDefined(other)) {
    return;
  }

  self endon(#"death");
  killNote = function_86d9bcab81b0ff0d("DeleteNote");
  thread function_2cd33e629c27f1a(other, killNote);

  if(isPlayer(other)) {
    if(note == "disconnect") {
      other waittill(note, killNote);
    } else {
      other utility::waittill_any(note, "disconnect", killNote);
    }
  } else {
    other waittill(note, killNote);
  }

  if(isDefined(self)) {
    function_2dcb2513692d8ffa(0);
  }
}

function function_86d9bcab81b0ff0d(note) {
  if(!isDefined(level.ztron.var_ca3e3ed09aecd236)) {
    level.ztron.var_ca3e3ed09aecd236 = [];
  }

  if(!isDefined(level.ztron.var_ca3e3ed09aecd236[note])) {
    level.ztron.var_ca3e3ed09aecd236[note] = 0;
  }

  level.ztron.var_ca3e3ed09aecd236[note]++;
  return note + level.ztron.var_ca3e3ed09aecd236[note];
}

function function_2cd33e629c27f1a(other, note) {
  self endon(note);
  other endon(#"death");
  self waittill(#"death");

  if(isDefined(other)) {
    other notify(note);
  }
}

function function_b0697f1cfec70e89(other, ...) {
  if(!isDefined(other)) {
    return;
  }

  self endon(#"death");
  killNote = function_86d9bcab81b0ff0d("killNote");
  thread function_2cd33e629c27f1a(other, killNote);

  if(isPlayer(other)) {
    vararg[vararg.size] = "disconnect";
  }

  other utility::waittill_any_in_array(vararg);

  if(isDefined(self)) {
    self notify(killNote);
    self.var_733489a99ee7b669 = undefined;
    self.allowdeath = 1;
    self dodamage(self.health + 187, self.origin);
  }
}

function function_9ecee6f38c56d30f(var_748d21f0ae3805f1) {
  thread function_52e0fef35e5a26f1(var_748d21f0ae3805f1);

  if(var_748d21f0ae3805f1 > 0) {
    wait var_748d21f0ae3805f1;
  }
}

function function_52cbd62de5b033c9() {
  self notify(#"hash_7efa5ec337acbfb7");
  self endon(#"hash_7efa5ec337acbfb7");

  foreach(player in level.players) {
    player fade_in();
  }

  level utility::flag_clear("ztron_screen_faded");
}

function function_52e0fef35e5a26f1(var_748d21f0ae3805f1 = 0) {
  self notify(#"hash_2a9be336a1ec77d4");
  self endon(#"hash_2a9be336a1ec77d4");
  level endon(#"ztron_game_is_over");
  level endon(#"hash_29ae96b30157b13c");
  level utility::flag_set("ztron_screen_faded", 1);
  level notify(#"hash_d9a7f0fda417e8ee");

  foreach(player in level.players) {
    player fade_out(1, 0, var_748d21f0ae3805f1);
  }
}

function fade_out(b_freeze = 1, var_41fbce870ab6901b = 0, var_748d21f0ae3805f1 = 1) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");

  if(b_freeze) {
    function_bc948fc39bbbb4bc(1, "ztron_fade");
  }

  var_ca9cb6982d80ca20 = var_41fbce870ab6901b ? self.ztron.var_3adf48c8e0d5c38 : self.ztron.var_826c4ba9ffdf5dda;

  if(isDefined(self.ztron) && !var_ca9cb6982d80ca20) {
    if(var_41fbce870ab6901b) {
      self.ztron.var_3adf48c8e0d5c38 = 1;
      thread game_utility::fadetoblackforplayerkeepui(self, 1, var_748d21f0ae3805f1);
    } else {
      self.ztron.var_826c4ba9ffdf5dda = 1;
      thread game_utility::fadetoblackforplayer(self, 1, var_748d21f0ae3805f1);
    }
  }

  namespace_9b1aa3bb57fcf203::debugmsg("Player fade_out called: " + self.name);
  level notify(#"hash_beb4e1afd31ce6b2");
  self notify(#"hash_beb4e1afd31ce6b2");
}

function fade_in(var_a8bbbe908a902511 = 1, var_41fbce870ab6901b = 0, var_748d21f0ae3805f1 = 1) {
  level endon(#"ztron_game_is_over");
  self endon(#"disconnect");
  level notify(#"hash_29ae96b30157b13c");
  var_ca9cb6982d80ca20 = var_41fbce870ab6901b ? self.ztron.var_3adf48c8e0d5c38 : self.ztron.var_826c4ba9ffdf5dda;

  if(var_ca9cb6982d80ca20) {
    if(var_41fbce870ab6901b) {
      self.ztron.var_3adf48c8e0d5c38 = 0;
      thread game_utility::fadetoblackforplayerkeepui(self, 0, var_748d21f0ae3805f1);
    } else {
      self.ztron.var_826c4ba9ffdf5dda = 0;
      thread game_utility::fadetoblackforplayer(self, 0, var_748d21f0ae3805f1);
    }
  }

  if(var_a8bbbe908a902511) {
    function_bc948fc39bbbb4bc(0, "ztron_fade");
  }

  namespace_9b1aa3bb57fcf203::debugmsg("Player fade_in called: " + self.name);
  level notify(#"hash_ff600b788bdf3ac3");
  self notify(#"hash_ff600b788bdf3ac3");
}

function teleport_player(v_origin, v_angles) {
  profilestart();

  if(namespace_5dacfe5e65973b06::isplayerspectating()) {
    profilestop();
    return;
  }

  self dontinterpolate();

  if(isDefined(self.ztron.vehicle)) {
    var_79858549043f6653 = (0, 0, 0);

    if(isDefined(v_angles)) {
      var_79858549043f6653 = v_angles;
    }

    self.ztron.vehicle vehicle_teleport(v_origin, var_79858549043f6653);
  } else {
    self setOrigin(v_origin);

    if(isDefined(v_angles)) {
      self setplayerangles(v_angles);
    }
  }

  profilestop();
}

function function_ec9db5424b0ef011(player, point, var_73b42356d9fb64b5 = 1, fade = 1) {
  player endon(#"death_or_disconnect");

  if(fade) {
    player fade_out();
  }

  if(getdvarint(@ "hash_6cb980a6d9b2caee", 1) == 1) {
    player thread namespace_5dacfe5e65973b06::function_ca24a1915072ab29(point.origin, level.ztron.var_d2cdda04885d49d2 ?? 0);
  }

  player teleport_player(point.origin, point.angles);
  player namespace_5dacfe5e65973b06::function_e914a81b9f8ce0c8(point.origin);
  player namespace_50e888b3bf11cfc3::flipTopdownCamera(level.ztron.arenaCamFlip, var_73b42356d9fb64b5);
  player namespace_50e888b3bf11cfc3::function_9fbc0b40b3c0f437(1);
  player notify(#"ztron_playerDumpFPS");
  player notify(#"ztron_player_dump_vehicle");

  if(fade) {
    wait 1;
    player namespace_50e888b3bf11cfc3::function_9fbc0b40b3c0f437(0);
    player fade_in();
    return;
  }

  wait 0.1;
  player namespace_50e888b3bf11cfc3::function_9fbc0b40b3c0f437(0);
}

function function_bc948fc39bbbb4bc(var_94d1ab5da995e573, str_id) {
  if(!isDefined(self)) {
    return;
  }

  if(var_94d1ab5da995e573) {
    val::set(str_id, "fire", 0);
    val::set(str_id, "allow_movement", 0);
    val::set(str_id, "ignoreme", 1);
    val::set(str_id, "freezecontrols", 1);
    val::set(str_id, "killstreaks", 0);
    self.var_40ecaafdee9445f1 = 1;
    return;
  }

  self.var_40ecaafdee9445f1 = 0;
  val::reset_all(str_id);
}

function function_5daccb5b5c655ae5(origin, dist = 1024) {
  closestplayer = undefined;
  closestdistsq = undefined;

  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    distsq = distancesquared(origin, player.origin);

    if(distsq > squared(dist)) {
      continue;
    }

    if(!isDefined(closestdistsq) || distsq < closestdistsq) {
      closestdistsq = distsq;
      closestplayer = player;
    }
  }

  return closestplayer;
}

function function_b1b04d15b778298b(array, origin, dist) {
  var_57377908a9b121fa = sortbydistance(array, origin, 1);
  return var_57377908a9b121fa[0];
}

function function_5659cc5e67df6dfe(origin, dist = 1024) {
  aiarray = getaiarrayinradius(origin, dist);
  closestai = sortbydistance(aiarray, origin);
  return closestai[0];
}

function function_3b544615f0db8722(origin, dist = 1024) {
  var_90a3a8a63f11769 = getaiarrayinradius(origin, dist);

  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    var_90a3a8a63f11769[var_90a3a8a63f11769.size] = player;
  }

  var_d397df760bd4d677 = sortbydistance(var_90a3a8a63f11769, origin);
  return var_d397df760bd4d677[0];
}

function function_8627e0c504e1c2fb(time = 4) {
  thread function_b59665f20a2dbee(time);
}

function function_b59665f20a2dbee(var_ca51a20bd7360ae0 = 0.6, clockwise = 1) {
  self endon(#"death", #"stoprotate");
  angle = clockwise ? (0, 180, 0) : (0, -180, 0);

  while(isDefined(self)) {
    self.var_bf867bb2358a3193 = self.angles + angle;
    self rotateTo(self.var_bf867bb2358a3193, var_ca51a20bd7360ae0);
    wait var_ca51a20bd7360ae0;
  }
}

function function_cde6c04630af91cf(location, timesec = 1) {
  self notify(#"fakemoveto");
  self endon(#"fakemoveto");
  self endon(#"death");

  if(isPlayer(self)) {
    self endon(#"disconnect");
  }

  if(timesec <= 0) {
    timesec = 1;
  }

  frames = timesec / level.framedurationseconds;
  increment = (self.origin - location) / frames;
  targettime = gettime() + timesec * 1000;

  while(gettime() < targettime) {
    self.origin -= increment;
    waitframe();
  }

  self.origin = location;
  waitframe();
  self notify(#"movedone");
}

function function_93f43b1536a8b155(range = 3000) {
  var_c6feb687ab60965 = getaiarrayinradius(self.origin, range, zm_utility::function_bd2c15d9f0354e97());
  var_32636ba23e9e3567 = sortbydistance(var_c6feb687ab60965, self.origin);
  return var_32636ba23e9e3567[0];
}

function function_aff0434b226c0f6d() {
  foreach(player in level.players) {
    if(player.team) {
      return player.team;
    }
  }

  return "tie";
}

function function_da4039e4c338f818(attacker) {
  playerattacker = undefined;

  if(isPlayer(attacker)) {
    playerattacker = attacker;
  } else if(isPlayer(attacker.owner)) {
    playerattacker = attacker.owner;
  }

  return playerattacker;
}

function function_5a0e1527359f13d7() {
  var_44a2099874d18c05 = self.subclass == "ztron_papaback" && !self.ztron.var_409dbcca0b46e13d && !self.var_9f4fae59ff4e962a;
  var_f6fc2518adb01b33 = !self.ignoreme;
  var_515c824ad5cf4b42 = !self.ignoreall && self getcandamage();
  return var_44a2099874d18c05 && var_f6fc2518adb01b33 &var_515c824ad5cf4b42;
}

function getyaw2d(var_4c45efa0842e8d6f, var_221b94e9651fc574) {
  angles = vectortoangles((var_4c45efa0842e8d6f[0], var_4c45efa0842e8d6f[1], 0) - (var_221b94e9651fc574[0], var_221b94e9651fc574[1], 0));
  return angles[1];
}

function function_8a7307d20b12f13f() {
  playercount = level.players.size;

  if(!isDefined(level.ztron.var_7364f0b1911ea3e2) || level.ztron.var_7364f0b1911ea3e2 == 0) {
    level.ztron.var_7364f0b1911ea3e2 = playercount;
  }

  var_e0274c726d920cb = int(clamp(level.ztron.roundnumber, 1, level.ztron.roundnumber));
  var_f4357ab18f2b9946 = int(clamp(level.ztron.var_7364f0b1911ea3e2 / var_e0274c726d920cb, playercount, 4));
  return var_f4357ab18f2b9946;
}

function private function_45b40e02f6d7f9fd() {
  var_7a78e323f5aaf197 = ["trigger_multiple", "trigger_once", "trigger_use", "trigger_radius", "noent_volume_trigger_box", "noent_volume_trigger_radius"];

  foreach(classname in var_7a78e323f5aaf197) {
    if(self.code_classname == classname || self.classname == classname) {
      return true;
    }
  }

  return false;
}

function function_2f4d27d87e05d778() {
  if(isDefined(self.target)) {
    ent = function_95ca81ff822c3de4(self.target, #targetname);

    if(isDefined(ent) && ent function_45b40e02f6d7f9fd()) {
      while(true) {
        ent waittill(#"trigger", triggerent);

        if(isPlayer(triggerent) && ent function_b0b72d20769d0233()) {
          return triggerent;
        }
      }
    }
  }
}

function function_4906e5def3339380(vel = 1080, time = 9999) {
  self endon(#"death");
  self rotatevelocity((0, vel, 0), time);
}

function function_8d1a24abbfcff544(a, b, originpoint) {
  var_30fb80e4595ff75d = distancesquared(a.origin, originpoint);
  dist2sq = distancesquared(b.origin, originpoint);
  return var_30fb80e4595ff75d < dist2sq;
}

function function_c5ac6dde1c89cb8f(var_adb17f6398e92e69, var_899ec8cfd6f89eb7) {
  assert(isDefined(var_adb17f6398e92e69));
  assert(isDefined(var_899ec8cfd6f89eb7));

  if(var_adb17f6398e92e69.size == 0) {
    return;
  }

  sorted = arraysort(var_adb17f6398e92e69, var_899ec8cfd6f89eb7, &function_8d1a24abbfcff544);
  return sorted[0];
}

function function_95ca81ff822c3de4(name, key, ignore_spawners) {
  ent = getEnt(name, key, ignore_spawners ?? 0);

  if(!isDefined(ent)) {
    entarray = getnoentvolumearray(name, key);

    if(entarray.size > 0) {
      ent = entarray[0];
    }
  }

  return ent;
}

function function_2d9de5c7b97db39(name, key, ignore_spawners) {
  ents = getEntArray(name, key, ignore_spawners ?? 0);
  ents = arraycombine(ents, getnoentvolumearray(name, key));
  return ents;
}

function function_78a5b128a3e32460(origin, radius, minradius = 0) {
  theta = randomfloat(360);
  radius = randomfloatrange(minradius, radius);
  offset = (radius * cos(theta), radius * sin(theta), 0);
  randompoint = origin + offset + (0, 0, 24);
  randompoint = getclosestpointonnavmesh(randompoint);
  return randompoint;
}

function function_9737472712bf3b7e(deltavelocity) {
  multiplier = getdvarfloat(@ "hash_e2af68e4ea4a9ddf", 10000);
  mass = vehicle::get_mass();

  if(multiplier > 0) {
    force = deltavelocity * mass / multiplier;
  }

  return clamp(force, 0, 255);
}

function function_3303f688310cf755() {
  self.var_7b446d047112ac1c = getdvarint(@ "hash_5218f366e6f0bb3e", 0);
  self.var_b66b989a622bb6 = getdvarint(@ "hash_f6f640e9b0a7a03c", 0);
}

function function_1d3594e656e292e5() {
  setDvar(@ "hash_5218f366e6f0bb3e", 1);
  setDvar(@ "hash_f6f640e9b0a7a03c", 1);
}

function function_cec54a2ec89448fa() {
  setDvar(@ "hash_5218f366e6f0bb3e", self.var_7b446d047112ac1c);
  setDvar(@ "hash_f6f640e9b0a7a03c", self.var_b66b989a622bb6);
}

function function_b8bad2390c86cb38() {
  return getdvarfloat(@ "hash_d987cd10ad6f5260", 12);
}

function function_bcfd602f958f46bb(ai) {
  if(isDefined(ai.var_cc0cadd2af1c46b5)) {
    return ai.var_cc0cadd2af1c46b5;
  }

  if(ai.ztron.boss) {
    return level.ztron.var_c38ef096a66e58de;
  }

  if(ai.ztron.elite) {
    return level.ztron.var_465fa6f0e489652c;
  }

  return level.ztron.var_9cf884fc9f76b015;
}

function function_48adcba773dadf31(var_fcc69eea267291a6) {
  return int(function_b8bad2390c86cb38() * var_fcc69eea267291a6 + 0.5);
}

function function_4693a81423b56106(origin) {
  navpoint = getclosestpointonnavmesh(origin);

  if(isDefined(navpoint)) {
    startpos = navpoint + (0, 0, 100);
    endpos = navpoint + (0, 0, -100);
    var_7b9ae2047be4c11d = trace::create_contents(0, 1, 0, 0, 1, 0, 1);
    groundresult = physics_raycast(startpos, endpos, var_7b9ae2047be4c11d, undefined, 0, "physicsquery_closest");
    exitposition = groundresult[0]["position"] ?? navpoint;
    return exitposition;
  } else if(utility::issharedfuncdefined(#"player", #"hash_9bc79685259c8dd2")) {
    exitposition = utility::callsharedfunc(#"player", #"hash_9bc79685259c8dd2");

    if(isDefined(exitposition)) {
      return exitposition;
    }
  }

  logstring("<dev string:x8d>" + navpoint);
}

function function_5bd5e2f5c01a2138(scale = undefined, duration = undefined, context = "veh") {
  self notify(#"hash_5a92d1e5d4284e94");
  self endon(#"hash_5a92d1e5d4284e94");
  self endon(#"death");
  self endon(#"hash_13103ab133cfbea9");
  scale = scale ?? 1;
  self.var_25438c6f6296d6f = self vehicle_gettopspeedforward();
  self.var_e3d006c6257913eb = self vehicle_gettopspeedreverse();
  self.var_a80a7013e007169e = self vehicle_gettopspeedforward(1) * scale;
  self.var_85ac4a130b19cd5e = self vehicle_gettopspeedreverse(1) * scale;
  durationms = (duration ?? 0) * 1000;
  starttime = gettime();

  logstring("<dev string:xbd>" + context + "<dev string:xd5>" + "<dev string:xd8>" + self.var_25438c6f6296d6f + "<dev string:xe1>" + self.var_a80a7013e007169e + "<dev string:xeb>" + durationms);
  logstring("<dev string:xbd>" + context + "<dev string:xd5>" + "<dev string:xd8>" + self.var_e3d006c6257913eb + "<dev string:xe1>" + self.var_85ac4a130b19cd5e + "<dev string:xeb>" + durationms);

  while(true) {
    var_4c5d15cdeda35583 = gettime() - starttime;
    scale = 1;

    if(durationms != 0) {
      scale = clamp(float(var_4c5d15cdeda35583 / durationms), 0, 1);
    }

    var_1967936a53e2e966 = math::lerp(self.var_25438c6f6296d6f, self.var_a80a7013e007169e, scale);
    var_f7976d697f932506 = math::lerp(self.var_e3d006c6257913eb, self.var_85ac4a130b19cd5e, scale);
    self vehicle_settopspeedforward(var_1967936a53e2e966);
    self vehicle_settopspeedreverse(var_f7976d697f932506);

    if(var_1967936a53e2e966 == self.var_a80a7013e007169e) {
      break;
    }

    if(var_4c5d15cdeda35583 >= durationms) {
      break;
    }

    wait 0.1;
  }
}

function function_5ba0edd1761596a2() {
  return getdvarint(@ "party_maxplayers", 0) == 1;
}

function function_40ad6a6cc144aa3f(soundalias, delay = 0) {
  if(!isDefined(soundalias)) {
    return;
  }

  thread dialogue::say(soundalias, undefined, undefined, undefined, delay);
}

function function_d0cfe1c172136d8a() {
  if(!level.ztron.var_a58d52a0faa75a57) {
    return 0;
  }

  return int(clamp(level.ztron.var_a58d52a0faa75a57.size, 0, 16));
}

function function_34cfaede9c9a96ef() {
  if(!level.ztron.var_a58d52a0faa75a57) {
    return 0;
  }

  value = 0;

  for(arrayindex = 0; arrayindex < level.ztron.var_a58d52a0faa75a57.size; arrayindex++) {
    value += level.ztron.var_a58d52a0faa75a57[arrayindex] << arrayindex * 2;
  }

  return value;
}

function function_ee48ff8cfbc2fe5(var_a4f3910f283b35ce, var_75c1a889a25f77e9) {
  if(!isDefined(var_a4f3910f283b35ce) || var_75c1a889a25f77e9 <= 0) {
    return;
  }

  level.ztron.var_a58d52a0faa75a57 = [];

  for(i = 0; i < var_75c1a889a25f77e9; i++) {
    var_60c1611f88cf0ea1 = var_a4f3910f283b35ce >> i * 2;
    bit = var_60c1611f88cf0ea1 & 3;
    level.ztron.var_a58d52a0faa75a57[level.ztron.var_a58d52a0faa75a57.size] = bit;
  }
}

function function_8cebff05cffb4fa5() {
  arena = "island";
  branch = level.ztron.var_30dc288b7210c158[arena];

  for(i = 0; i < level.ztron.var_a58d52a0faa75a57.size; i++) {
    assert(branch);
    var_e746807a13857a76 = level.ztron.var_a58d52a0faa75a57[i];
    var_e746807a13857a76 = int(clamp(var_e746807a13857a76, 0, branch.size - 1));
    arena = branch[var_e746807a13857a76];
    branch = level.ztron.var_30dc288b7210c158[arena];
  }

  return namespace_e8cf454f51a4286b::function_973956bb5a6e60f7(arena).id;
}

function function_9bb4cd8565cc00() {
  return level.players.size - level.ztron.var_909f9ee392414e7.size;
}

function function_a5baa3e740328ff1() {
  playersintrigger = [];

  foreach(player in level.players) {
    if(player istouching(self) || player.ztron.vehicle && player.ztron.vehicle istouching(self)) {
      playersintrigger[playersintrigger.size] = player;
    }
  }

  return playersintrigger;
}

function function_615c5e65f63b006a(trigger) {
  var_e3034ec31a8bf4ae = 1;

  if(level.ztron.dev.var_fd17659ef5557a41) {
    return var_e3034ec31a8bf4ae;
  }

  playercount = function_9bb4cd8565cc00();

  if(playercount > 1) {
    playersintrigger = trigger function_a5baa3e740328ff1();

    if(playersintrigger.size < getdvarint(@ "hash_be474cc3316b1b0c", 2)) {
      var_e3034ec31a8bf4ae = 0;
    }
  }

  return var_e3034ec31a8bf4ae;
}

function function_eb8ba16055d6da7c(eattacker, etargethit, shitloc, smeansofdeath, sweapon, idamage, vpoint, isimmnue, selement, biscritical, var_4f9d5587bf9a2b1e, var_cd5368faab079fc8 = undefined, var_453f10fe0cab5896 = 0, einflictor = undefined, stype = undefined) {
  if(!isDefined(eattacker)) {
    return;
  }

  if(eattacker.var_9d75436b168f4f54 && eattacker.var_6cbefd23c1b3a72d.size > 100) {
    var_6cbefd23c1b3a72d = eattacker.var_6cbefd23c1b3a72d;
    eattacker.var_6cbefd23c1b3a72d = [];
    now = gettime();

    for(index = 0; index < var_6cbefd23c1b3a72d.size; index++) {
      var_817ec4f1dd2382fa = var_6cbefd23c1b3a72d[index];

      if(now - var_817ec4f1dd2382fa.damagetime < 1000) {
        eattacker.var_6cbefd23c1b3a72d[eattacker.var_6cbefd23c1b3a72d.size] = var_817ec4f1dd2382fa;
      }
    }
  }

  namespace_7738a74603bccaaa::display(eattacker, etargethit, shitloc, smeansofdeath, sweapon, idamage, vpoint, isimmnue, selement, biscritical, var_4f9d5587bf9a2b1e, var_cd5368faab079fc8, var_453f10fe0cab5896, einflictor, stype);
}