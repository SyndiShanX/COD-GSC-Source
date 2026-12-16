/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3dd7e5511c578a60.gsc
**********************************************/

#using script_26633cc19c31f1db;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\poi;

#namespace namespace_70597ca975b0c1f0;

function private autoexec __init__system__() {
  system::register(#"hash_eb8ef51e40311347", #"hash_36a29236314b7c74", &pre_main, undefined);
}

function private pre_main() {
  if(!level.package_airdrop.enabled) {
    return;
  }

  br_circle::registercirclecallbacks(28, &dangercircletick, &dangermulticircletick);
  utility::registersharedfunc(#"hash_9977cea9e8e46540", #"loot_cache", &function_8406fdf45f96e9f8);
  utility::registersharedfunc(#"hash_c0543f4480543c68", #"loot_cache", &function_d78f3690c78536de);
  utility::registersharedfunc(#"hash_270838ed4fd5716e", #"loot_cache", &function_a3e10cb868818fa8);

  utility::registersharedfunc(#"hash_957e5882bc1fa7c5", #"loot_cache", &function_f7e29d453612651c);
  utility::registersharedfunc(#"hash_da0b3038771ec485", #"loot_cache", &function_f455d7b04ff59498);

  level callback::add(#"cache_opened", &function_ff0cca529842eb06);
  level.package_airdrop.var_86ed09d46a5c6f8f = getdvarint(@ "hash_599ecccae40cc871", 20);
  level.package_airdrop.var_b6456acf0ffbf6b7 = getdvarint(@ "hash_2cced7736d23f3f", 1);
  level.package_airdrop.var_ffe0b093b922a873 = getdvarint(@ "hash_3f0579704eb5d8c1", 1);
}

function private function_a3e10cb868818fa8(var_43afd42204b001ce) {
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  var_9515ae8f5098529b.var_c8cb16da52719c73 = (var_9515ae8f5098529b.var_c8cb16da52719c73.x, var_9515ae8f5098529b.var_c8cb16da52719c73.y, var_9515ae8f5098529b.var_c8cb16da52719c73.z);
  var_9515ae8f5098529b.var_2ac4f3c58b653a3d = (var_9515ae8f5098529b.var_2ac4f3c58b653a3d.x, var_9515ae8f5098529b.var_2ac4f3c58b653a3d.y, var_9515ae8f5098529b.var_2ac4f3c58b653a3d.z);
}

function private function_8406fdf45f96e9f8() {
  return level.package_airdrop.var_c8ea1e210052cfc0.size < level.package_airdrop.var_86ed09d46a5c6f8f;
}

function private function_d78f3690c78536de(var_43afd42204b001ce, dropposition, dropdestination, dropangles, initialvelocity, var_e9a9d186782e327b = 1, var_68d5bca3cd17f657) {
  level endon(#"game_ended");
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  assert(isDefined(var_9515ae8f5098529b.var_b01b4c08bbce710f), "<dev string:x24>");
  var_fd400403342b1a24 = (0, 0, randomfloatrange(var_9515ae8f5098529b.var_9983164080524de3, var_9515ae8f5098529b.var_46e1cf80d4b0bf3d) * -1);
  cache = spawn("script_model", dropposition);
  cache.angles = dropangles ?? (0, 0, 0);
  cache setModel(var_9515ae8f5098529b.var_b01b4c08bbce710f);
  cache.spawnorigin = dropposition;
  cache.var_83f994db6ffbd58d = dropposition[2];

  if(isDefined(var_43afd42204b001ce.var_c1a665690b72db5b)) {
    cache.var_c1a665690b72db5b = var_43afd42204b001ce.var_c1a665690b72db5b;
    cache.var_f7f321cb87219557 = gettime() + 50;
  }

  launchvelocity = initialvelocity ?? var_fd400403342b1a24;
  var_ae148aec4252c62e = utility::function_45361634b6ee16ea(var_9515ae8f5098529b.var_c8cb16da52719c73, var_9515ae8f5098529b.var_2ac4f3c58b653a3d);
  var_1a68e1ff1e1f4007 = randomfloatrange(var_9515ae8f5098529b.var_568a594716db1d64, var_9515ae8f5098529b.var_56ad6747170183e6);
  var_ddb6d8b19b1d411a = randomfloatrange(var_9515ae8f5098529b.var_568a594716db1d64, var_9515ae8f5098529b.var_56ad6747170183e6);

  if(utility::cointoss()) {
    var_1a68e1ff1e1f4007 *= -1;
  }

  if(utility::cointoss()) {
    var_ddb6d8b19b1d411a *= -1;
  }

  if(!var_e9a9d186782e327b) {
    cache.var_fe2a17068a3c0fa6 = &function_b469043c6432d722;
    cache.var_1967d030207bed9d = launchvelocity;
    cache.var_2282b030b6510534 = var_ae148aec4252c62e[0] + var_1a68e1ff1e1f4007;
    cache.var_2282b130b6510767 = var_ae148aec4252c62e[1] + var_ddb6d8b19b1d411a;
    cache.var_2282b230b651099a = var_ae148aec4252c62e[2];
  } else {
    cache physicslaunchserver((0, 0, 0), launchvelocity);
    cache physics_registerforcollisioncallback();
    bodyid = cache physics_getbodyid(0);
    physics_setbodyangvel(bodyid, var_ae148aec4252c62e[0] + var_1a68e1ff1e1f4007, var_ae148aec4252c62e[1] + var_ddb6d8b19b1d411a, var_ae148aec4252c62e[2]);
  }

  level.package_airdrop.var_c8ea1e210052cfc0[level.package_airdrop.var_c8ea1e210052cfc0.size] = cache;
  var_9ae4b3950522d64e = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58];

  cache.var_45394fecf9989389 = var_9ae4b3950522d64e.var_80bfe8b1a7e67c58;

  cache thread namespace_9f3964457e09acb7::function_4c121ea2c29854e8(var_43afd42204b001ce);
  cache namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(var_43afd42204b001ce, #"hash_f35f0e2b6123474f", var_43afd42204b001ce);
  cache namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(var_43afd42204b001ce, #"hash_f2bed8cbcee2e95f", var_43afd42204b001ce);
  calloutmarkerping::function_6052d1ed5729bcfc(cache);
  cache thread function_ee59dcbb53654d54(var_43afd42204b001ce);
  return cache;
}

function private function_b469043c6432d722() {
  launchvelocity = self.var_1967d030207bed9d;
  var_2bcba263e70c41db = self.var_2282b030b6510534;
  var_2bcba163e70c3fa8 = self.var_2282b130b6510767;
  var_2bcba463e70c4641 = self.var_2282b230b651099a;
  self.var_fe2a17068a3c0fa6 = undefined;
  self.var_1967d030207bed9d = undefined;
  self.var_2282b030b6510534 = undefined;
  self.var_2282b130b6510767 = undefined;
  self.var_2282b230b651099a = undefined;
  self unlink();
  self physicslaunchserver((0, 0, 0), launchvelocity);
  self physics_registerforcollisioncallback();
  bodyid = self physics_getbodyid(0);
  physics_setbodyangvel(bodyid, var_2bcba263e70c41db, var_2bcba163e70c3fa8, var_2bcba463e70c4641);
}

function private function_6270e2ff9468d16d(var_43afd42204b001ce, origin, angles) {
  cache = self;
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  cache physicsstopserver();
  origin = (round(origin[0]), round(origin[1]), round(origin[2]));
  [origin, angles] = function_d66e95106ea59dae(origin, angles);
  var_7c2c2c1f23b5e71d = common_cache::function_9bc018c1b8aad720(var_9515ae8f5098529b.var_788f3d2c979dee70, origin, angles, #"closed_usable", level.commonitem.var_f4a0cd0e44af4832);
  var_7c2c2c1f23b5e71d.var_43afd42204b001ce = var_43afd42204b001ce;
  var_7c2c2c1f23b5e71d.var_f88bf98e7606ea77 = cache;
  var_7c2c2c1f23b5e71d.var_57eb671c310bb38e = cache.var_57eb671c310bb38e;
  var_9ae4b3950522d64e = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58];

  var_7c2c2c1f23b5e71d.var_89753ccdb297c046 = cache.var_89753ccdb297c046;
  var_7c2c2c1f23b5e71d.var_45394fecf9989389 = var_9ae4b3950522d64e.var_80bfe8b1a7e67c58;

  var_7c2c2c1f23b5e71d namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(var_43afd42204b001ce, #"hash_bf45f87bd7e526e0", var_43afd42204b001ce);
  level.package_airdrop.var_4dfa54f2d1f0e195[level.package_airdrop.var_4dfa54f2d1f0e195.size] = var_7c2c2c1f23b5e71d;

  if(isDefined(level.package_airdrop.var_ef017093c633eeef)) {
    [[level.package_airdrop.var_ef017093c633eeef]](var_7c2c2c1f23b5e71d);
  }

  var_7c2c2c1f23b5e71d.var_9b37af822a368683 = cache.var_9b37af822a368683;
  calloutmarkerping::function_9bd4bf4f8fe74b16(cache, var_7c2c2c1f23b5e71d, 9);

  if(cache.var_89753ccdb297c046.var_a64aaeb169f6702d) {
    var_58603c98b3dd7ee = cache.var_89753ccdb297c046.var_a64aaeb169f6702d;
    origin_offset = rotatevectorinverted(var_7c2c2c1f23b5e71d.origin - var_58603c98b3dd7ee.origin, var_58603c98b3dd7ee.angles);
    angles_offset = combineangles(invertangles(var_58603c98b3dd7ee.angles), var_7c2c2c1f23b5e71d.angles);
    var_7c2c2c1f23b5e71d utility::scriptable_setparententity(var_58603c98b3dd7ee, origin_offset, angles_offset);
  }

  waitframe();
  level.package_airdrop.var_c8ea1e210052cfc0 = arrayremove(level.package_airdrop.var_c8ea1e210052cfc0, cache);
  cache delete();
  return var_7c2c2c1f23b5e71d;
}

function private function_c2f5e7b9310cf71a(var_43afd42204b001ce, failurereason) {
  cache = self;
  var_89753ccdb297c046 = cache.var_89753ccdb297c046;
  var_1fb5cd740dc5190a = var_89753ccdb297c046.origin ?? cache.spawnorigin;
  var_d5530130381dd6bf = var_89753ccdb297c046.position ?? var_1fb5cd740dc5190a;
  var_990b03b927f5be22 = var_89753ccdb297c046.normal ?? (0, 0, 1);

  if(!isDefined(var_1fb5cd740dc5190a)) {
    var_2d714e71e4a1057 = "Airdrop Scriptbundle: Dropped loot cache " + failurereason + ". Current location: " + cache.origin + ". Spawned drop origin: " + (cache.spawnorigin ?? "<undefined>") + ". Scripted drop origin: " + (var_43afd42204b001ce.var_c2fa1e6335a19103 ?? "<undefined>") + ". Impact cache origin: " + (var_89753ccdb297c046.origin ?? "<undefined>") + ". Impact cache angles: " + (var_89753ccdb297c046.angles ?? "<undefined>") + ". Impact position: " + (var_89753ccdb297c046.position ?? "<undefined>") + ". Impact normal: " + (var_89753ccdb297c046.normal ?? "<undefined>") + ". Impact impulse: " + (var_89753ccdb297c046.impulse ?? "<undefined>") + ".";
    script::demoforcesre(var_2d714e71e4a1057 + " Recovery failed because no valid impact origin was recorded before the physics error.");
    level.package_airdrop.var_c8ea1e210052cfc0 = arrayremove(level.package_airdrop.var_c8ea1e210052cfc0, cache);
    cache delete();
    return;
  }

  traceresult = trace::ray_trace(var_1fb5cd740dc5190a + (0, 0, 200), var_1fb5cd740dc5190a + (0, 0, -5120), cache, trace::create_solid_ai_contents(1));
  traceorigin = traceresult["position"];
  var_22843a40723b373c = traceresult["normal"];

  if(isDefined(traceorigin)) {
    var_d5530130381dd6bf = traceorigin;
  }

  if(isDefined(var_22843a40723b373c) && lengthsquared(var_22843a40723b373c) > 0) {
    var_990b03b927f5be22 = vectorNormalize(var_22843a40723b373c);
  } else if(lengthsquared(var_990b03b927f5be22) > 0) {
    var_990b03b927f5be22 = vectorNormalize(var_990b03b927f5be22);
  } else {
    var_990b03b927f5be22 = (0, 0, 1);
  }

  var_12eec5326776d6e1 = math::build_matrix_from_up_and_angles(var_990b03b927f5be22, var_89753ccdb297c046.angles ?? cache.angles);
  cache function_6270e2ff9468d16d(var_43afd42204b001ce, var_d5530130381dd6bf, var_12eec5326776d6e1);
}

function private function_ee59dcbb53654d54(var_43afd42204b001ce) {
  level endon(#"game_ended");
  cache = self;
  cache function_da42ae520c0878d(var_43afd42204b001ce);

  if(!cache) {
    level.package_airdrop.var_c8ea1e210052cfc0 = function_5713d46873b29625(level.package_airdrop.var_c8ea1e210052cfc0);
    return;
  }

  origin = (round(cache.origin[0]), round(cache.origin[1]), round(cache.origin[2]));
  angles = cache.angles;

  if(origin[2] < -1500) {
    cache function_c2f5e7b9310cf71a(var_43afd42204b001ce, "fell below map");
    return;
  }

  cache function_6270e2ff9468d16d(var_43afd42204b001ce, origin, angles);
}

function private function_a2c2df16aea81b00(var_43afd42204b001ce) {
  self endon(#"death");
  wait 30;
  function_c2f5e7b9310cf71a(var_43afd42204b001ce, "timed out before settling");
}

function private function_c791346ea79f212c() {
  glassradiusdamage(self.origin - (0, 0, 10), 100, 1000, 1000);
  waitframe();

  if(!isDefined(self)) {
    return;
  }

  self physicslaunchserver((0, 0, 0), (0, 0, 0));
  self physics_registerforcollisioncallback();
}

function private function_6d2fd688d80f2ea2() {
  self endon(#"death");

  while(true) {
    self waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);
    surfacetype = namespace_9f3964457e09acb7::function_aef9ca62004f1c71(flag1);

    if(!namespace_9f3964457e09acb7::function_8372b749a15d1bab(surfacetype, self.origin, position)) {
      continue;
    }

    function_c791346ea79f212c();
  }
}

function private function_bc8863a42d52a5b1(var_43afd42204b001ce) {
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;

  if(!isDefined(var_9515ae8f5098529b.var_67951caebac1449c)) {
    return;
  }

  var_9b37af822a368683 = spawnscriptable(var_9515ae8f5098529b.var_67951caebac1449c, self.origin, self.angles);
  var_9b37af822a368683 utility::scriptable_setparententity(self);
  self.var_9b37af822a368683 = var_9b37af822a368683;

  if(!isDefined(var_9515ae8f5098529b.var_bc64164ea8ee19bf)) {
    return;
  }

  level endon(#"game_ended");
  var_9b37af822a368683 endon(#"death");
  wait var_9515ae8f5098529b.var_bc64164ea8ee19bf;

  if(isDefined(var_9b37af822a368683)) {
    var_9b37af822a368683 freescriptable();
  }
}

function private function_da42ae520c0878d(var_43afd42204b001ce) {
  self endon(#"death");
  childthread function_a2c2df16aea81b00(var_43afd42204b001ce);
  childthread function_6d2fd688d80f2ea2();
  childthread function_d45f301f92a095c4();
  spawnheight = self.var_83f994db6ffbd58d ?? self.origin[2];

  while(true) {
    self waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);
    surfacetype = namespace_9f3964457e09acb7::function_aef9ca62004f1c71(flag1);

    if(namespace_9f3964457e09acb7::function_f2c0966ac33e9339(ent, surfacetype, position)) {
      continue;
    }

    break;
  }

  thread function_bc8863a42d52a5b1(var_43afd42204b001ce);
  self.var_89753ccdb297c046 = {
    #impulse: impulse, #normal: normal, #position: position, #angles: self.angles, #origin: self.origin
  };

  if(ent.classname != "worldspawn") {
    self.var_89753ccdb297c046.var_a64aaeb169f6702d = ent;
  }

  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;

  if(level.package_airdrop.var_ffe0b093b922a873 && var_9515ae8f5098529b.var_531443b319c39ece > 0 && var_9515ae8f5098529b.var_fc8e944c865a2ca > 0) {
    var_8d6f733d74c50670 = max(0, spawnheight - position[2]);
    var_a124c890e755ac35 = var_9515ae8f5098529b.var_1ad11cb130344365 > 0 ? min(1, var_8d6f733d74c50670 / var_9515ae8f5098529b.var_1ad11cb130344365) : 1;
    damage = math::lerp(var_9515ae8f5098529b.var_46bab34e67a10abc, var_9515ae8f5098529b.var_531443b319c39ece, var_a124c890e755ac35);

    if(damage > 0) {
      nearbyplayers = getplayersinradius(position, var_9515ae8f5098529b.var_fc8e944c865a2ca);

      foreach(player in nearbyplayers) {
        eattacker = self.eattacker && self.eattacker.team != player.team ? self.eattacker : self;
        player dodamage(int(damage), position, eattacker, self, "MOD_CRUSH");
      }
    }
  }

  var_6609e08f1f7358 = 0;
  var_836011f20415e3db = 0;
  lastlocation = undefined;
  var_bf13faa6b15cbc60 = undefined;
  var_6041304a5fb4fe32 = 0;

  while(true) {
    if(var_6041304a5fb4fe32) {
      var_6041304a5fb4fe32 = 0;
      waitframe();
      continue;
    }

    bodyid = self physics_getbodyid(0);
    linvel = physics_getbodylinvel(bodyid);
    var_3ea66877c9927e4c = lengthsquared(linvel);

    if(var_3ea66877c9927e4c < 0.0049) {
      var_836011f20415e3db++;

      if(var_836011f20415e3db >= 3) {
        break;
      }
    } else {
      var_836011f20415e3db = 0;
    }

    if(var_3ea66877c9927e4c > 2500) {
      var_6041304a5fb4fe32 = 1;
    }

    if(level.package_airdrop.var_b6456acf0ffbf6b7) {
      if(lastlocation && distancesquared(lastlocation, self.origin) < 0.25 && math::anglebetweenvectorsunit(var_bf13faa6b15cbc60, self.angles) < 35) {
        var_6609e08f1f7358++;

        if(var_6609e08f1f7358 >= 20) {
          break;
        }
      } else {
        lastlocation = self.origin;
        var_bf13faa6b15cbc60 = self.angles;
      }

      angle = math::anglebetweenvectorsunit((0, 0, 1), anglestoup(self.angles));

      if(angle > 50 && angle < 100 && var_3ea66877c9927e4c < 2500) {
        angvel = physics_getbodyangvel(bodyid);
        var_dbe05dd3892cc560 = anglestoup(self.angles);
        var_6092f7b103b764ef = vectorNormalize(vectorcross(var_dbe05dd3892cc560, (0, 0, 1)));
        rotationspeed = min(0.75, (angle - 50) / 40);
        var_bb7869afc2c0de35 = var_6092f7b103b764ef * rotationspeed;
        angvel = angvel * 0.85 + var_bb7869afc2c0de35;
        physics_setbodyangvel(bodyid, angvel[0], angvel[1], angvel[2]);
      }
    }

    waitframe();
  }
}

function private function_d45f301f92a095c4() {
  self endon(#"death");
  var_ae7383a9ceb529da = 0;

  while(true) {
    self waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);
    surfacetype = namespace_9f3964457e09acb7::function_aef9ca62004f1c71(flag1);

    if(namespace_9f3964457e09acb7::function_cb34dc3c8597c121(surfacetype)) {
      continue;
    }

    if(ent.classname != "worldspawn" && !namespace_9f3964457e09acb7::function_f6a906b34d79afe(ent)) {
      if(var_ae7383a9ceb529da >= 5) {
        logstring("<dev string:x79>" + self.origin + "<dev string:x83>" + 5 + "<dev string:x9e>");

        self delete();
        return;
      }

      var_ae7383a9ceb529da++;
      normal += utility::randomvectorrange(0.1, 0.3);
      newvel = normal * 500;
      bodyid = self physics_getbodyid(0);
      function_92291c9a8f734d9a(bodyid, newvel[0], newvel[1], newvel[2]);
    }
  }
}

function private function_d66e95106ea59dae(origin, angles) {
  var_8f5b4f3c4359ea17 = origin;
  var_cfa5a08c2faad899 = angles;

  while(abs(var_cfa5a08c2faad899[2]) > 50) {
    if(var_cfa5a08c2faad899[2] > 50) {
      var_cfa5a08c2faad899 = (var_cfa5a08c2faad899[0], var_cfa5a08c2faad899[1], var_cfa5a08c2faad899[2] - 90);
      up = anglestoup(var_cfa5a08c2faad899);
      left = anglestoleft(var_cfa5a08c2faad899);
      var_8f5b4f3c4359ea17 = var_8f5b4f3c4359ea17 + up * -9 + left * -9;
      continue;
    }

    if(var_cfa5a08c2faad899[2] < -50) {
      var_cfa5a08c2faad899 = (var_cfa5a08c2faad899[0], var_cfa5a08c2faad899[1], var_cfa5a08c2faad899[2] + 90);
      up = anglestoup(var_cfa5a08c2faad899);
      left = anglestoleft(var_cfa5a08c2faad899);
      var_8f5b4f3c4359ea17 = var_8f5b4f3c4359ea17 + up * -9 + left * 9;
    }
  }

  up = anglestoup(var_cfa5a08c2faad899);
  left = anglestoleft(var_cfa5a08c2faad899);
  var_7047403caffe1aaf = var_8f5b4f3c4359ea17 + up * 9;
  var_c6b1816748a6d57c = trace::create_contents(0, 1, 1, 1, 0, 0, 1);
  var_1e124d085c719be2 = trace::ray_trace(var_7047403caffe1aaf, var_7047403caffe1aaf + left * 50, undefined, var_c6b1816748a6d57c);

  if(var_1e124d085c719be2["fraction"] < 0.99) {
    var_eb36296225dcfb2f = trace::ray_trace(var_7047403caffe1aaf, var_7047403caffe1aaf + left * -50, undefined, var_c6b1816748a6d57c);

    if(var_1e124d085c719be2["fraction"] < var_eb36296225dcfb2f["fraction"]) {
      var_cfa5a08c2faad899 = (var_cfa5a08c2faad899[0] * -1, var_cfa5a08c2faad899[1] + 180, var_cfa5a08c2faad899[2] * -1);
    }
  }

  return [var_8f5b4f3c4359ea17, var_cfa5a08c2faad899];
}

function private function_755d01edff28a85f() {
  if(isDefined(self.var_9b37af822a368683)) {
    self.var_9b37af822a368683 freescriptable();
  }

  self freescriptable();
}

function private function_ff0cca529842eb06(params) {
  if(!isDefined(self.var_43afd42204b001ce)) {
    return;
  }

  if(isDefined(self.var_9b37af822a368683)) {
    self.var_9b37af822a368683 freescriptable();
    self.var_9b37af822a368683 = undefined;
  }

  namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(self.var_43afd42204b001ce, #"hash_bdb69033b1b13c60", self.var_43afd42204b001ce);

  if(!isPlayer(params.player)) {
    return;
  }

  poi = poi::poi_findpoioriginisin(self.origin);
  poiname = poi::function_356e66e91a150a02(poi);
  params.player dlog_recordplayerevent("dlog_event_airdrop_lootcache_used", ["circle_index", level.br_circle.circleindex ?? -1, "airdrop_name", self.var_43afd42204b001ce.var_80bfe8b1a7e67c58, "drone_instance_id", self.var_57eb671c310bb38e ?? -1, "poi_name", poiname]);
}

function private dangercircletick(dangercircleorigin, dangercircleradius, thresholdradius) {
  if(br_gametypes::isfeaturedisabled(#"hash_bd1f8398e2f123b")) {
    return;
  }

  var_1bdc861911b3625e = dangercircleradius + (thresholdradius ?? level.var_ea96217a33eb6457);
  var_cbedc38ce5dedff = function_c44b31a67523b336(level.package_airdrop.var_4dfa54f2d1f0e195, dangercircleorigin, var_1bdc861911b3625e, 1);

  foreach(cache in var_cbedc38ce5dedff) {
    if(isDefined(level.package_airdrop.var_9da990790d9b4759)) {
      [[level.package_airdrop.var_9da990790d9b4759]](cache);
    }

    cache function_755d01edff28a85f();
  }
}

function private dangermulticircletick() {
  if(br_gametypes::isfeaturedisabled(#"hash_bd1f8398e2f123b")) {
    return;
  }

  if(br_circle_util::function_7c3401c47d505872() == 1) {
    dangercircleorigin = br_circle::getdangercircleorigin();
    dangercircleradius = br_circle::getdangercircleradius();
    dangercircletick(dangercircleorigin, dangercircleradius, level.var_ea96217a33eb6457);
    return;
  }

  foreach(cache in level.package_airdrop.var_4dfa54f2d1f0e195) {
    if(br_circle_util::ispointinmulticircledanger(cache.origin, level.var_ea96217a33eb6457)) {
      if(isDefined(level.package_airdrop.var_9da990790d9b4759)) {
        [[level.package_airdrop.var_9da990790d9b4759]](cache);
      }

      cache function_755d01edff28a85f();
    }
  }
}

function function_f7e29d453612651c() {
  foreach(cache in level.package_airdrop.var_4dfa54f2d1f0e195) {
    if(isDefined(level.package_airdrop.var_9da990790d9b4759)) {
      [[level.package_airdrop.var_9da990790d9b4759]](cache);
    }

    cache function_755d01edff28a85f();
  }

  foreach(cache in level.package_airdrop.var_c8ea1e210052cfc0) {
    cache delete();
  }

  level.package_airdrop.var_4dfa54f2d1f0e195 = [];
  level.package_airdrop.var_c8ea1e210052cfc0 = [];
}

function function_f455d7b04ff59498() {
  foreach(cache in level.package_airdrop.var_c8ea1e210052cfc0) {
    if(!cache) {
      continue;
    }

    namespace_9f3964457e09acb7::function_cbfae468752db826(cache.origin, cache.var_45394fecf9989389, (1, 0, 0));
  }

  foreach(cache in level.package_airdrop.var_4dfa54f2d1f0e195) {
    if(!cache) {
      continue;
    }

    namespace_9f3964457e09acb7::function_cbfae468752db826(cache.origin, cache.var_45394fecf9989389, (0, 1, 0));
  }
}

# /