/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5f762bab1dd41428.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\shared\mp\utility;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_53412105d17cf40d;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"nuke", &init);
}

function init() {
  utility::registersharedfunc(#"nuke", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"nuke", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"nuke", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"nuke", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
  callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_28b493ccbaf302) {
    var_337abaf6a67108d0.var_2a8236bbdf2c78ea = var_337abaf6a67108d0.var_28b493ccbaf302 * 1000;
  }

  if(var_337abaf6a67108d0.var_403754e9a928d382) {
    max_distance = var_337abaf6a67108d0.var_403754e9a928d382;
    var_337abaf6a67108d0.var_fce6bfd884532ef = max_distance * max_distance;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_11ad8aac50b2d8ef, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_341fc60ce7c2fe17, "<dev string:x5d>");
  assert(var_337abaf6a67108d0.var_2a8236bbdf2c78ea, "<dev string:x8c>");
  assert(var_337abaf6a67108d0.var_4223c1cad940f5f5, "<dev string:xbd>");
  assert(var_337abaf6a67108d0.var_b7c413828e7feb66, "<dev string:xec>");
  assert(var_337abaf6a67108d0.var_3cf1e2546ec17fba, "<dev string:x122>");
  assert(var_337abaf6a67108d0.var_3c28c77147be8e4b, "<dev string:x135>");

  if(var_337abaf6a67108d0.var_6310609dfb87a8b7) {
    assert(var_337abaf6a67108d0.var_401b329f4a6e6a16, "<dev string:x16c>");
    assert(var_337abaf6a67108d0.var_5cad123bc74d04b0, "<dev string:x1a1>");
    assert(var_337abaf6a67108d0.var_e3b94e9606e3d4c6, "<dev string:x1d6>");
    assert(var_337abaf6a67108d0.var_805384def49de40d, "<dev string:x20d>");
    assert(var_337abaf6a67108d0.var_3870da7b83f65428, "<dev string:x24b>");
    assert(var_337abaf6a67108d0.var_b150bafd874b0402, "<dev string:x288>");
    assert(var_337abaf6a67108d0.var_538475ccf1250454, "<dev string:x2c6>");
    assert(var_337abaf6a67108d0.var_320b8f613ba5729c, "<dev string:x2ff>");
    assert(var_337abaf6a67108d0.nukeweapon, "<dev string:x337>");

    if(var_337abaf6a67108d0.var_c73a49b200fec61e) {
      assert(var_337abaf6a67108d0.var_37c4522c26ca6db3, "<dev string:x366>");
      assert(var_337abaf6a67108d0.var_7495b6ac618e7219, "<dev string:x3a3>");
      assert(var_337abaf6a67108d0.var_8da03c1e2ae1242b, "<dev string:x3e0>");
      assert(var_337abaf6a67108d0.var_403754e9a928d382, "<dev string:x424>");
    }
  }

  self.var_b34bf39bda6da192 = {
    #var_2127f21894158235: undefined, #bundle: var_337abaf6a67108d0
  };

  thread function_79db424e287a0db4(var_337abaf6a67108d0);

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_b34bf39bda6da192 = undefined;
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.nukeweapon];
}

function private function_8c5e06ee1e60aeb7(params) {
  attacker = params.eattacker;

  if(!attacker) {
    return;
  }

  var_da55798eb12048a0 = attacker.var_b34bf39bda6da192;

  if(!var_da55798eb12048a0) {
    return;
  }

  bundle = var_da55798eb12048a0.bundle;
  var_d2d0379408c993f6 = function_67df803ff3ce4084();

  if(!var_d2d0379408c993f6 || var_d2d0379408c993f6 != bundle.var_11ad8aac50b2d8ef) {
    return;
  }

  if(!utility::percent_chance(bundle.var_341fc60ce7c2fe17)) {
    return;
  }

  current_time = gettime();
  var_f24cb827ddded220 = var_da55798eb12048a0.var_2127f21894158235 && current_time - var_da55798eb12048a0.var_2127f21894158235 < bundle.var_2a8236bbdf2c78ea;

  if(var_f24cb827ddded220) {
    return;
  }

  var_da55798eb12048a0.var_2127f21894158235 = current_time;
  origin = self.origin;
  angles = self.angles;
  attacker thread function_d334ce2d059e31fd(bundle, origin, angles);
  attacker thread function_9464570ccdf080fd(bundle, origin, angles);
}

function private function_d334ce2d059e31fd(bundle, origin, angles) {
  level endon(#"game_ended");
  var_8583570d97203f0d = spawnscriptable(bundle.var_3c28c77147be8e4b, origin, angles);

  if(var_8583570d97203f0d) {
    var_8583570d97203f0d utility::function_7c10ea82c1e305b8("base", "on");
  }

  wait bundle.var_b4855c47e18bb7e6 ?? 0;

  if(getdvarint(@ "hash_e53b9d7f6f2ac00b")) {
    sphere(origin, bundle.var_4223c1cad940f5f5, (0, 1, 0), 0, 100);
  }

  enemies_in_range = getaiarrayinradius(origin, bundle.var_4223c1cad940f5f5);

  foreach(enemy in enemies_in_range) {
    var_d2d0379408c993f6 = enemy function_67df803ff3ce4084();
    damage = var_d2d0379408c993f6 < bundle.var_11ad8aac50b2d8ef ? bundle.var_b7c413828e7feb66 : bundle.var_3cf1e2546ec17fba;
    enemy dodamage(damage, origin, self, self, "MOD_EXPLOSIVE", bundle.nukeweapon, "torso_upper");
  }

  self notify(#"hash_a0a111c28421f704");
  wait bundle.var_7100c6e772bd7553 ?? 0;

  if(var_8583570d97203f0d) {
    var_8583570d97203f0d freescriptable();
  }
}

function private function_9464570ccdf080fd(bundle, origin, angles) {
  level endon(#"game_ended");

  if(!bundle.var_6310609dfb87a8b7) {
    return;
  }

  self waittill(#"hash_a0a111c28421f704");
  var_a29a0e5f1866c08f = ai_spawn_director::function_e19f6a00c4bb7490("skill_" + #"nuke", 0, 1, 1, 0, 3);
  ai_spawn_director::function_35aa3b1d92cd8207("OnSpawned", var_a29a0e5f1866c08f, &function_24bb5c2aa0708efb, {
    #bundle: bundle, #owner: self
  });

  for(i = 0; i < bundle.var_401b329f4a6e6a16; i++) {
    var_179aa7fc7564b0c = function_85949adaafbf2250(origin, bundle);

    if(!var_179aa7fc7564b0c) {
      continue;
    }

    ai_spawn_director::function_9893a28f1d682a28(var_a29a0e5f1866c08f, bundle.var_5cad123bc74d04b0, var_179aa7fc7564b0c, angles, 1, 0, 1, self.team);
    wait bundle.var_538475ccf1250454;
  }
}

function private function_85949adaafbf2250(var_d0a9d177707a4448, bundle) {
  if(bundle.var_c73a49b200fec61e) {
    return function_7db62871c93c7eed(var_d0a9d177707a4448, bundle);
  }

  var_4d7d4fdebb3384d2 = getclosestpointonnavmesh(var_d0a9d177707a4448);
  return function_1903b0608eefee96(var_4d7d4fdebb3384d2, var_d0a9d177707a4448, bundle) ? var_4d7d4fdebb3384d2 : undefined;
}

function private function_7db62871c93c7eed(var_d0a9d177707a4448, bundle) {
  max_radius = bundle.var_37c4522c26ca6db3;
  min_radius = bundle.var_7495b6ac618e7219;
  var_6f9342cbcf7782ef = bundle.var_8da03c1e2ae1242b;

  while(max_radius > min_radius) {
    var_b3c31fd6b436ba17 = randomfloatrange(max_radius * -1, max_radius);
    var_b3c31ed6b436b7e4 = randomfloatrange(max_radius * -1, max_radius);
    var_4d7d4fdebb3384d2 = getclosestpointonnavmesh(var_d0a9d177707a4448 + (var_b3c31fd6b436ba17, var_b3c31ed6b436b7e4, 0));

    if(function_1903b0608eefee96(var_4d7d4fdebb3384d2, var_d0a9d177707a4448, bundle)) {
      return var_4d7d4fdebb3384d2;
    }

    max_radius -= var_6f9342cbcf7782ef;
  }
}

function private function_1903b0608eefee96(var_4d7d4fdebb3384d2, var_d0a9d177707a4448, bundle) {
  if(getdvarint(@ "hash_7959122f2167da4f", 0) == 1) {
    max_distance = bundle.var_403754e9a928d382;
    debugstar(var_4d7d4fdebb3384d2, (1, 0, 0), 100, "<dev string:x463>");
    debugstar(var_d0a9d177707a4448, (1, 0, 1), 100, "<dev string:x474>");
    sphere(var_4d7d4fdebb3384d2, max_distance / 2, (0, 1, 1), 0, 100);
    sphere(var_d0a9d177707a4448, max_distance / 2, (1, 0, 0), 0, 100);
  }

  return distancesquared(var_4d7d4fdebb3384d2, var_d0a9d177707a4448) < bundle.var_fce6bfd884532ef;
}

function private function_67df803ff3ce4084() {
  if(self.type == "zombie") {
    switch (self.aicategory) {
      case #"hash_84fcf5e68d7230b2":
        return 1;
      case #"hash_8c089e813083e510":
        return 3;
      case #"hash_7b0e2f2ed84f34":
      case #"hash_4e47eb6c32f5b165":
      case #"hash_7e8a002ed096276c":
        return 4;
    }

    return;
  }

  if(self.type == "human") {
    return namespace_56c17948148b183f::function_93ea8042dfa88681();
  }
}

function private function_24bb5c2aa0708efb(groupid, userdata, zombie, agentindex) {
  bundle = userdata.bundle;
  var_edf196138adf1c4 = userdata.owner.var_f6ce3f6c3c2ead86.bundle.var_2c3f6969e027207e ?? bundle.var_805384def49de40d;
  zombie function_ff61319339239987(var_edf196138adf1c4);
  zombie zombie_utils::function_c2cee1190760989c(userdata.owner, {
    #state: bundle.var_b150bafd874b0402, #part: bundle.var_3870da7b83f65428
  });
  zombie.owner = userdata.owner;
  zombie thread function_1219854a4dd5a984(bundle);
  zombie function_664eafc84079325(zombie.origin, zombie.angles, bundle.var_320b8f613ba5729c);
  zombie thread function_571e67e590f56d20(bundle.var_e3b94e9606e3d4c6);
}

function private function_ff61319339239987(roundnumber) {
  if(utility::issharedfuncdefined(#"region_difficulty_manager", #"hash_92c9697fbfaef62e")) {
    self.difficulty = utility::callsharedfunc(#"region_difficulty_manager", #"hash_92c9697fbfaef62e", roundnumber);
    zombie_utils::function_b9f07a39b299f9d6(roundnumber);
    return;
  }

  zombie_utils::function_b9f07a39b299f9d6(roundnumber, 0);
}

function private function_664eafc84079325(position, angles, spawn_anim) {
  move_delta = utility::function_80505911b6822d3(spawn_anim);
  angle_delta = utility::function_f59c00aad3d87ab9(spawn_anim);
  move_delta = rotatevector(move_delta, angles);
  start_origin = position - move_delta;
  start_angles = (angles[0], angleclamp(angles[1] - angle_delta), angles[2]);
  utility::animscriptedagent(spawn_anim, "spawn_end", start_origin, start_angles, "spawn_animating");
}

function private function_1219854a4dd5a984(bundle) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!bundle.var_39292570bc53ade5) {
    return;
  }

  self.var_178270d5fd4af91b = bundle.var_39292570bc53ade5;
  zombie_utils::function_dfae6a5bd222c586(&function_caa912d55ef6f3ee);
  self waittill(#"spawn_end");
  self.var_178270d5fd4af91b = undefined;

  if(isalive(self)) {
    zombie_utils::function_10c0c35c21e3ed9d(&function_caa912d55ef6f3ee);
  }
}

function private function_caa912d55ef6f3ee(params) {
  if(!self.var_178270d5fd4af91b) {
    return params.idamage;
  }

  return params.idamage * (1 - self.var_178270d5fd4af91b);
}

function private function_571e67e590f56d20(time) {
  level endon(#"game_ended");
  self endon(#"death");

  if(time) {
    wait time;
  }

  self dodamage(self.maxhealth, self.origin);
}

function private function_79db424e287a0db4(bundle) {
  self notify(#"hash_36efaedeb56b171b");
  self endon(#"hash_36efaedeb56b171b");
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_e50ac3d4804f30b8", 0) == 0) {
      wait 0.1;
      continue;
    }

    thread function_d334ce2d059e31fd(bundle, self.origin, self.angles);
    thread function_9464570ccdf080fd(bundle, self.origin, self.angles);
    setDvar(@ "hash_e50ac3d4804f30b8", 0);
  }
}

# /