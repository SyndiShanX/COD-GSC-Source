/************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_callisto\zombie_callisto_zombeehive.gsc
************************************************************************************/

#using script_16ea1b94f0f381b3;
#using script_2b51dca51198db31;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\mp\mp_agent_damage;

#namespace namespace_1b5e7367b79b210d;

function function_8086ecde4f36a364() {
  function_6f95b591bfbaca5e();

  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_291175cbb5dc9a90);
  level callback::add(#"hash_1cdd3a0e6dfd9860", &function_8657ac31bba7764d);
}

function function_f79343a86c2508da() {
  self.var_9034be615b59cf0f = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.zombeehivemodel;
  self.var_ba9b76291bd8aa93 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_89033a4e3168054b;
  self.var_532f68a86cb260a0 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3e3cf9dc32878ed4;
  self.var_b49feedddee45363 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.zombeehiveduration;
  self.var_f8ed8183fd0c9d3a = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_14ab5858b1531cb8 / 100;
  self.var_c119a555663b936c = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5384706a1e22f20e;
  self.var_a97d624fa9340047 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.zombeehiveactivationdelay;
  self.var_c2c4733342e35fa9 = 3;
  self.var_5b93bea6034ba5cb = ["tag_head_weakpoint", "tag_shoulder_weakpoint", "tag_spine_weakpoint"];
  self.var_94de0b446b2f3e6f = ["hive_head", "hive_shoulder", "hive_stomach"];
}

function function_87b27756a8931417() {
  foreach(part in self.var_94de0b446b2f3e6f) {
    if(metabone::function_81906360882441d4(part) != "destroyed") {
      utility::function_32b24db3127bff40(part, "attached");
      continue;
    }

    utility::function_32b24db3127bff40(part, "destroyed");
  }
}

function function_dabab364c6f054aa() {
  foreach(part in self.var_94de0b446b2f3e6f) {
    utility::function_32b24db3127bff40(part, "off");
  }
}

function function_ea194d5faa21f3be(var_709eb5c68a771b5f) {
  assert(isDefined(self.var_9034be615b59cf0f));
  assert(isDefined(var_709eb5c68a771b5f));
  start_position = self gettagorigin(var_709eb5c68a771b5f);
  hive = spawn("script_model", start_position);
  hive setModel(self.var_9034be615b59cf0f);
  hive.owner = self;
  hive.team = self.team;
  hive.tag = var_709eb5c68a771b5f;
  hive.var_d62ad5bfd64ba592 = "tag_origin";
  damage_utility::function_f03cc5d85cc9cc1d(hive, hive.team);

  if(!isDefined(self.var_5ee266bc636192c)) {
    self.var_5ee266bc636192c = [];
  }

  self.var_5ee266bc636192c[var_709eb5c68a771b5f] = hive;
  self.var_5b93bea6034ba5cb = arrayremove(self.var_5b93bea6034ba5cb, var_709eb5c68a771b5f);
  self.var_c2c4733342e35fa9--;

  if(self.var_c2c4733342e35fa9 <= 0) {
    self function_786bb6aa1b76c7ee("zombeesattack_canattack", 0);
  }

  health = min(self.maxhealth * self.var_f8ed8183fd0c9d3a, self.var_c119a555663b936c);
  hive thread function_c753be37161bc742(self.var_ba9b76291bd8aa93, self.var_532f68a86cb260a0, health, self.var_b49feedddee45363, self.var_a97d624fa9340047);
}

function function_c1e4372f46de0584() {
  if(self.var_c2c4733342e35fa9 <= 0) {
    return;
  }

  index = randomintrange(0, self.var_c2c4733342e35fa9);
  return self.var_5b93bea6034ba5cb[index];
}

function private function_c753be37161bc742(var_38dad64a4a4916b4, var_f1ec09d80b804ab1, health, duration, var_94307bf62370a4ee) {
  self.owner endon(#"death");
  self endon(#"death");
  start_pos = self.origin;
  var_1da34d6eb2f7801f = 225;
  max_dist = 75;
  min_dist = 50;
  var_80cbf954897ba52a = -30;
  max_angle = 30;
  end_pos = function_1ca04135f0fb5fe2(start_pos, start_pos - self.owner.origin, min_dist, max_dist, var_80cbf954897ba52a, max_angle);
  end_pos = utility::drop_to_ground(end_pos, 0);
  acceleration = -1 * self.owner function_88d2c65d5eed0e87();
  time = function_c5fccb058e4b5f2e(start_pos[2] - end_pos[2], var_1da34d6eb2f7801f, acceleration);
  var_9d6a6a28cc4d72e0 = (end_pos[0] - start_pos[0], end_pos[1] - start_pos[1], 0);
  var_9d6a6a28cc4d72e0 *= 1 / time;
  var_9d6a6a28cc4d72e0 += (0, 0, var_1da34d6eb2f7801f);
  childthread function_e94d1137ccb486da(var_9d6a6a28cc4d72e0, (0, 0, acceleration), time, end_pos);
  thread function_bb292e397079dfc3();
  wait time;
  self setCanDamage(1);
  self.health = int(health);
  self.var_3343534bd4a927d8 = 1;
  thread function_574927fa0258d6b4();
  thread function_5e95ded5eb7db74a(duration);
  wait var_94307bf62370a4ee;
  self setscriptablepartstate("hive", "active");
  thread function_91832b36c740563(var_f1ec09d80b804ab1, var_38dad64a4a4916b4);
}

function private function_e94d1137ccb486da(var_9d6a6a28cc4d72e0, acceleration, duration, end_pos) {
  self notify(#"hash_e20fe4eaee60519");
  self endon(#"hash_e20fe4eaee60519");
  current_pos = self.origin;
  var_fe9472a172657693 = var_9d6a6a28cc4d72e0;
  elapsed_time = 0;
  timestep = 0.1;
  duration -= timestep;
  var_402653d154a75a2 = (randomfloatrange(-1, 1), randomfloatrange(-1, 1), randomfloatrange(-1, 1));
  var_402653d154a75a2 = vectorNormalize(var_402653d154a75a2);
  var_402653d154a75a2 *= 50 * duration / timestep;
  self rotateby(var_402653d154a75a2, duration);

  while(elapsed_time < duration) {
    current_pos += var_fe9472a172657693 * timestep;
    var_fe9472a172657693 += acceleration * timestep;
    self moveTo(current_pos, timestep);
    elapsed_time += timestep;
    wait timestep;
  }

  self moveTo(end_pos, timestep);
}

function private function_1ca04135f0fb5fe2(var_a43c29a0f6626da, forward, mindist, maxdist, var_93decdf767e26ae2, var_93bbb7f767bbf2c8) {
  theta = randomfloatrange(var_93decdf767e26ae2, var_93bbb7f767bbf2c8);
  dir = rotatevector((forward[0], forward[1], 0), (0, theta, 0));
  dir = vectorNormalize(dir);
  dist = randomfloatrange(mindist, maxdist);
  end_pos = dir * dist + var_a43c29a0f6626da;
  return end_pos;
}

function private function_c5fccb058e4b5f2e(dist, initialvelocity, acceleration) {
  a = acceleration * 0.5;
  b = initialvelocity;
  c = dist;
  time = 1;
  var_e08ff8590d9165e = b * b - 4 * a * c;

  if(var_e08ff8590d9165e >= 0 && a > 0) {
    var_629bd9436bd16dd0 = (b * -1 - sqrt(var_e08ff8590d9165e)) / 2 * a;
    var_f26df886deafe5f8 = (b * -1 + sqrt(var_e08ff8590d9165e)) / 2 * a;

    if(var_629bd9436bd16dd0 > 0 && var_f26df886deafe5f8 > 0) {
      if(var_629bd9436bd16dd0 < var_f26df886deafe5f8) {
        time = var_629bd9436bd16dd0;
      } else {
        time = var_f26df886deafe5f8;
      }
    } else if(var_629bd9436bd16dd0 > 0) {
      time = var_629bd9436bd16dd0;
    } else if(var_f26df886deafe5f8 > 0) {
      time = var_f26df886deafe5f8;
    }
  }

  return time;
}

function private function_574927fa0258d6b4() {
  self endon(#"death");
  self.owner endon(#"death");

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(!isDefined(objweapon)) {
      objweapon = level.weaponnone;
    }

    element = zombie_damage::get_element(objweapon, attacker, meansofdeath);
    dmgstruct = zombie_damage::function_a587aa40426102e2(inflictor, attacker, damage, idflags, meansofdeath, objweapon, point, direction_vec, undefined, undefined, undefined, undefined, objweapon);
    dmgstruct.idamage = zombie_damage::function_881dfa87252ee0ea(dmgstruct);
    damage = zombie_damage::function_cef159ba09a96f98(dmgstruct);

    if(element == "fire") {
      damage = int(damage * 1.5);
    }

    self.health -= int(damage);
    var_c57ed7c52106c0f3 = 0;

    if(self.health <= 0) {
      var_c57ed7c52106c0f3 = 1;
    }

    if(isPlayer(attacker)) {
      attacker namespace_9d8e359c3b1041e5::updatehitmarker_sharedfunc("standard", var_c57ed7c52106c0f3);

      if(mp_agent_damage::function_e7d118eb7b017fa4()) {
        namespace_9d8e359c3b1041e5::displaydamagenumber_sharedfunc(attacker, self, "none", meansofdeath, objweapon, int(damage), self.origin, 0, element, 0, 0);
      }
    }

    playFX(utility::getfx("callisto_armored_impact_fx"), point);

    if(var_c57ed7c52106c0f3) {
      self notify(#"death");
    }
  }
}

function private function_5e95ded5eb7db74a(duration) {
  self endon(#"death");
  self.owner endon(#"death");
  wait duration;
  self notify(#"death");
}

function private function_bb292e397079dfc3() {
  self waittill(#"death");
  self setscriptablepartstate("hive", "dead");

  if(isDefined(self.owner.var_5ee266bc636192c[self.tag])) {
    self.owner.var_5ee266bc636192c[self.tag] = undefined;
  }

  damage_utility::function_b84e11c8ca9801fe(self, self.team);
  waitframe();
  self delete();
}

function private function_291175cbb5dc9a90(params) {
  foreach(hive in self.var_5ee266bc636192c) {
    hive notify(#"death");
  }
}

function private function_8657ac31bba7764d(params) {
  all_ai = getaispeciesarray("all", "zombie");
  radius = 40;

  if(params.bundle.var_e49e62c5ddf71be1.triggerradius && params.bundle.var_394db5a246de59ce.triggerradius) {
    radius = params.bundle.var_e49e62c5ddf71be1.triggerradius + params.bundle.var_394db5a246de59ce.triggerradius + 8;
  }

  radiussqrd = radius * radius;

  foreach(ai in all_ai) {
    if(ai.subclass != "zombie_callisto") {
      continue;
    }

    foreach(hive in ai.var_5ee266bc636192c) {
      if(distancesquared(params.grenade.origin, hive.origin) <= radiussqrd) {
        if(utility::issharedfuncdefined(#"molotov", #"hash_42699d8a779042f6")) {
          hive thread[[utility::getsharedfunc(#"molotov", #"hash_42699d8a779042f6")]](params.bundle.var_f81d0343e92b24c6 ?? 6, self, params.grenade, params.grenade);
        }
      }
    }
  }
}

function private function_91832b36c740563(var_f1ec09d80b804ab1, var_38dad64a4a4916b4) {
  self endon(#"death");

  while(true) {
    wait 1;
    potential_targets = getplayersandaiarrayinradius(self.origin, var_f1ec09d80b804ab1);

    if(getdvarint(@ "hash_7ef88fa841162238", 0) > 0) {
      sphere(self.origin, var_f1ec09d80b804ab1, (255, 0, 0), 0, 30);
    }

    foreach(target in potential_targets) {
      if(target.team != self.team && !isDefined(target.var_742c28a60b0d140d) && isDefined(var_38dad64a4a4916b4) && var_38dad64a4a4916b4.size > 0) {
        thread function_3060c43c7e7b4133(target, var_f1ec09d80b804ab1, var_38dad64a4a4916b4);
      }
    }
  }
}

function private function_3060c43c7e7b4133(target, var_f1ec09d80b804ab1, var_38dad64a4a4916b4) {
  self endon(#"death");
  target endon(#"death_or_disconnect");
  damage_interval = 1;
  var_bba5db50e1875a1 = var_f1ec09d80b804ab1 * var_f1ec09d80b804ab1;
  target.var_742c28a60b0d140d = 1;
  target.var_4474fdcc11ad12d7 = gettime();
  target thread function_88ae78b65d26254(self);

  while(distancesquared(self.origin, target.origin) < var_bba5db50e1875a1) {
    var_76bc92bf76b72731 = utility::function_6f5d2e1f1ff70482(gettime() - target.var_4474fdcc11ad12d7);
    var_5835420be8571f62 = undefined;

    foreach(struct in var_38dad64a4a4916b4) {
      if(!isDefined(struct.var_a95ee436898b4a2f)) {
        struct.var_a95ee436898b4a2f = 0;
      }

      if(!isDefined(var_5835420be8571f62) || var_5835420be8571f62.var_a95ee436898b4a2f < var_76bc92bf76b72731 && struct.var_a95ee436898b4a2f > var_5835420be8571f62.var_a95ee436898b4a2f) {
        var_5835420be8571f62 = struct;
      }
    }

    damage = int(var_5835420be8571f62.damagetick);
    damage_interval = var_5835420be8571f62.damageinterval;

    if(isDefined(self.owner) && isDefined(target) && isDefined(damage)) {
      target dodamage(damage, self.origin, self.owner, self, "MOD_PROJECTILE", "<explicitweaponnone>");

      if(isPlayer(target)) {
        target playsoundtoplayer(#"hash_cd2a97ee53f603ef", target);
      }
    }

    wait damage_interval ?? 1;
  }

  target notify(#"hash_bf6a9beec7c8d59b");
  target.var_742c28a60b0d140d = undefined;
}

function private function_88ae78b65d26254(hive) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_bf6a9beec7c8d59b");
  hive waittill(#"death");
  self.var_742c28a60b0d140d = undefined;
}

function function_6f95b591bfbaca5e() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e>", "<dev string:x4d>", &function_2cc32cd6e2f13057);
  devgui::function_77df7fe7dd273e10();
}

function private function_2cc32cd6e2f13057() {
  devgui::function_3f8a26ec96988e80("<dev string:x5e>", @ "hash_7ef88fa841162238");
}

# /