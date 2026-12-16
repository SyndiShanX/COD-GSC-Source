/********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc
********************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\status_effects\status_effects;
#using scripts\common\throttle;
#using scripts\common\utility;

#namespace zombie_utils;

function autoexec init() {
  utility::registersharedfunc(#"zombie_utils", #"setmovespeed", &function_a8ce00e0448cb6f0);
  utility::registersharedfunc(#"zombie_utils", #"settarget", &function_943c4490a2b966c8);
  utility::registersharedfunc(#"zombie_utils", #"registerdamagecallback", &function_dfae6a5bd222c586);
  utility::registersharedfunc(#"zombie_utils", #"turn_ai", &function_c2cee1190760989c);
  utility::registersharedfunc(#"zombie_utils", #"turn_ai_back", &function_2740777d1f08b936);
  utility::registersharedfunc(#"zombie_utils", #"hash_ed46e37d3efd53d3", &function_bf1464d09f4e4b40);
  utility::registersharedfunc(#"zombie_utils", #"hash_632d2cdf31504cf3", &function_10c0c35c21e3ed9d);
  utility::registersharedfunc(#"zombie_utils", #"hash_26ee8b7489552ac7", &function_b9f07a39b299f9d6);
  utility::registersharedfunc(#"zombie_utils", #"hash_a9adb1492cbb211b", &function_4bf8f8029470b1a);
}

function function_a8ce00e0448cb6f0(var_5fe30ad64580345, id, priority) {
  assert(utility::ent_flag("<dev string:x24>"), "<dev string:x35>");

  if(!isDefined(id)) {
    id = "default";
  }

  if(!isDefined(priority)) {
    priority = 0;
  }

  if(!isDefined(priority)) {
    priority = 0;
  }

  if(!isDefined(self.var_3e434da475d20265)) {
    self.var_3e434da475d20265 = [];
  }

  if(isDefined(var_5fe30ad64580345)) {
    target_speed = getanimspeedthreshold(self, var_5fe30ad64580345);

    if(!isDefined(target_speed)) {
      return;
    }
  }

  var_37a9e2042a208f3d = spawnStruct();
  var_37a9e2042a208f3d.id = id;
  var_37a9e2042a208f3d.var_5fe30ad64580345 = var_5fe30ad64580345;
  var_37a9e2042a208f3d.priority = priority;

  for(i = 0; i < self.var_3e434da475d20265.size; i++) {
    current = self.var_3e434da475d20265[i];

    if(isDefined(current) && current.id == id) {
      self.var_3e434da475d20265[i] = undefined;

      if(isint(i)) {
        function_cdc669dbc8ea2101(self.var_3e434da475d20265);
      }

      break;
    }
  }

  var_abe85f5f715a6eb5 = 0;

  if(isDefined(var_5fe30ad64580345)) {
    for(i = 0; i < self.var_3e434da475d20265.size; i++) {
      current = self.var_3e434da475d20265[i];

      if(!isDefined(current) || current.priority < priority) {
        continue;
      }

      if(current.priority == priority) {
        assertmsg("<dev string:x7a>" + current.id + "<dev string:xb0>" + id + "<dev string:xbf>");
        arrayinsert(self.var_3e434da475d20265, var_37a9e2042a208f3d, i + 1);
        var_abe85f5f715a6eb5 = 1;
      } else if(current.priority > priority) {
        arrayinsert(self.var_3e434da475d20265, var_37a9e2042a208f3d, i);
        var_abe85f5f715a6eb5 = 1;
      }

      break;
    }

    if(!var_abe85f5f715a6eb5) {
      var_abe85f5f715a6eb5 = 1;
      self.var_3e434da475d20265[self.var_3e434da475d20265.size] = var_37a9e2042a208f3d;
    }
  }

  if(isarray(self.var_3e434da475d20265) && isstruct(self.var_3e434da475d20265[self.var_3e434da475d20265.size - 1])) {
    var_2479fec584964cf0 = self.var_3e434da475d20265[self.var_3e434da475d20265.size - 1].var_5fe30ad64580345;

    if(!asm_bb::bb_movetyperequested(var_2479fec584964cf0)) {
      asm_bb::bb_requestmovetype(var_2479fec584964cf0);
      target_speed = getanimspeedthreshold(self, var_2479fec584964cf0);

      if(isDefined(target_speed)) {
        self aisetdesiredspeed(target_speed);
        self aisettargetspeed(target_speed);
        priority = self.var_3e434da475d20265[self.var_3e434da475d20265.size - 1].priority;
        callback::callback("on_move_speed_changed", {
          #priority: priority, #move_speed: var_2479fec584964cf0
        });
      }
    }
  }
}

function function_5585d9e5cf0a0fa0(id) {
  if(self.var_3e434da475d20265) {
    for(i = 0; i < self.var_3e434da475d20265.size; i++) {
      current = self.var_3e434da475d20265[i];

      if(isDefined(current) && current.id == id) {
        return true;
      }
    }
  }

  return false;
}

function function_acea107db537cb0f(target_ent, priority) {
  if(isDefined(target_ent)) {
    for(i = 0; i < self.var_114c3198056d5fa9.size; i++) {
      current = self.var_114c3198056d5fa9[i];

      if(!isDefined(current) || current.priority < priority) {
        continue;
      }

      if(current.priority == priority) {
        return true;
      }
    }
  }

  return false;
}

function function_943c4490a2b966c8(target_ent, id = "default", priority = 0) {
  if(!isDefined(self.var_114c3198056d5fa9)) {
    self.var_114c3198056d5fa9 = [];
  }

  var_ed92d3edd3eded9 = spawnStruct();
  var_ed92d3edd3eded9.id = id;
  var_ed92d3edd3eded9.target_ent = target_ent;
  var_ed92d3edd3eded9.priority = priority;

  for(i = 0; i < self.var_114c3198056d5fa9.size; i++) {
    current = self.var_114c3198056d5fa9[i];

    if(!isalive(current.target_ent) || isDefined(current) && current.id == id) {
      self.var_114c3198056d5fa9[i] = undefined;

      if(isint(i)) {
        function_cdc669dbc8ea2101(self.var_114c3198056d5fa9);
      }

      break;
    }
  }

  var_abe85f5f715a6eb5 = 0;

  if(isDefined(target_ent)) {
    for(i = 0; i < self.var_114c3198056d5fa9.size; i++) {
      current = self.var_114c3198056d5fa9[i];

      if(!isDefined(current) || current.priority < priority) {
        continue;
      }

      if(current.priority == priority) {
        assertmsg("<dev string:xf2>" + current.id + "<dev string:xb0>" + id + "<dev string:xbf>");
        arrayinsert(self.var_114c3198056d5fa9, var_ed92d3edd3eded9, i + 1);
        var_abe85f5f715a6eb5 = 1;
      } else if(current.priority > priority) {
        arrayinsert(self.var_114c3198056d5fa9, var_ed92d3edd3eded9, i);
        var_abe85f5f715a6eb5 = 1;
      }

      break;
    }

    if(!var_abe85f5f715a6eb5) {
      var_abe85f5f715a6eb5 = 1;
      self.var_114c3198056d5fa9[self.var_114c3198056d5fa9.size] = var_ed92d3edd3eded9;
    }
  }

  if(self.var_114c3198056d5fa9.size > 0 && isstruct(self.var_114c3198056d5fa9[self.var_114c3198056d5fa9.size - 1])) {
    new_target = self.var_114c3198056d5fa9[self.var_114c3198056d5fa9.size - 1].target_ent;

    if(!isDefined(self.favoriteenemy) && isDefined(new_target) || isDefined(self.favoriteenemy) && !isDefined(new_target) || self.favoriteenemy != new_target) {
      self.favoriteenemy = new_target;
    }

    return;
  }

  if(self.var_114c3198056d5fa9.size == 0 && self.favoriteenemy) {
    self.favoriteenemy = undefined;
  }
}

function function_dfae6a5bd222c586(func) {
  if(!isDefined(self.var_f3f3b4d926db02c7)) {
    self.var_f3f3b4d926db02c7 = [];
  }

  self.var_f3f3b4d926db02c7[self.var_f3f3b4d926db02c7.size] = func;
}

function function_10c0c35c21e3ed9d(func) {
  if(!isarray(self.var_f3f3b4d926db02c7)) {
    return;
  }

  self.var_f3f3b4d926db02c7 = arrayremove(self.var_f3f3b4d926db02c7, func);
}

function function_b021918a41e1df51(weapon_name, func) {
  if(!isDefined(self.var_ad4a0c0e90a75e96)) {
    self.var_ad4a0c0e90a75e96 = [];
  }

  self.var_ad4a0c0e90a75e96[weapon_name] = func;
}

function function_f856633da44fa83c(weapon_name) {
  if(!isarray(self.var_ad4a0c0e90a75e96)) {
    return;
  }

  self.var_ad4a0c0e90a75e96[weapon_name] = undefined;
}

function function_4bf8f8029470b1a() {
  assert(isDefined(self._blackboard.var_e9288b4c21f355a9));
  return self._blackboard.var_e9288b4c21f355a9;
}

function function_b9f07a39b299f9d6(round_number, var_a957193b236bb9ba = 1, var_a14bf1d749c136ce = 1) {
  assert(isDefined(self._blackboard.var_e9288b4c21f355a9));
  self._blackboard.var_e9288b4c21f355a9 = round_number;

  if(var_a957193b236bb9ba) {
    new_health = namespace_9d8e359c3b1041e5::function_bb9b98eb7368a15a(self.var_d6894f01a36b4ff3.healthscriptbundle, round_number);
    ai::function_38dbe69f03da5207(new_health);
    self.health = self.maxhealth;
  }

  if(var_a14bf1d749c136ce) {
    if(isDefined(level.var_148e14aa588539af)) {
      [[level.var_148e14aa588539af]](self, round_number);
    }
  }
}

function function_580e82d21a732187(ent, var_bb127cdb796ab40e = 0) {
  assert(isDefined(ent));

  if(!isDefined(self.var_67de6c7cbecd5d28)) {
    self.var_67de6c7cbecd5d28 = [];
  }

  var_ef5fb942f0eba2b5 = !isDefined(self.var_67de6c7cbecd5d28[ent getentitynumber()]);
  var_f4586d1566b33464 = !var_ef5fb942f0eba2b5 && self.var_67de6c7cbecd5d28[ent getentitynumber()].time != gettime();

  if(var_ef5fb942f0eba2b5 || var_f4586d1566b33464) {
    var_c7bbccc052e078f2 = spawnStruct();
    var_c7bbccc052e078f2.time = gettime();
    var_c7bbccc052e078f2.origin = self getclosestreachablepointonnavmesh(ent.origin, var_bb127cdb796ab40e);
    self.var_67de6c7cbecd5d28[ent getentitynumber()] = var_c7bbccc052e078f2;
  }

  var_e16d7c2a575fc93f = self.var_67de6c7cbecd5d28[ent getentitynumber()].origin;
  return var_e16d7c2a575fc93f;
}

function function_578a4940ca2d03d0(pos, priority) {
  assert(isDefined(pos));

  if(!isDefined(priority)) {
    priority = 0;
  }

  if(isDefined(level.var_d0bbf6f7bd75504e) && isDefined(level.var_e9748e0b8c2accd)) {
    var_5297ab9a8e6cfe44 = [[level.var_e9748e0b8c2accd]](self.origin, pos);
    path = undefined;

    if(var_5297ab9a8e6cfe44 > 2) {
      path = [[level.var_d0bbf6f7bd75504e]](self.origin, pos);
    }

    if(isarray(path) && path.size > 2) {
      self.var_16d0ddea9d9dcbb9 = "<dev string:x120>";

      self setbtgoalpos(priority, path[1].origin);
      return;
    }
  }

  self.var_16d0ddea9d9dcbb9 = "<dev string:x12a>";

  self setbtgoalpos(priority, pos);
}

function function_7ae8d980fd719e78(id, value) {
  if(!isDefined(self.var_926019e33c07eee7)) {
    self.var_926019e33c07eee7 = [];
  }

  self.var_926019e33c07eee7[id] = value;
}

function function_b292d64a276f14cc(id) {
  assert(isDefined(self.var_926019e33c07eee7[id]));
  return self.var_926019e33c07eee7[id];
}

function function_dd3887f0e9e7ff79() {
  return utility::ent_flag("turned");
}

function function_33a24849a0dfd13b() {
  return status_effects::function_98e705c3c729bbbc("charm");
}

function function_bf1464d09f4e4b40() {
  return function_dd3887f0e9e7ff79() || function_33a24849a0dfd13b();
}

function function_c2cee1190760989c(attacker, var_ddaa08dd17f1cf5c) {
  if(function_dd3887f0e9e7ff79()) {
    return;
  }

  utility::ent_flag_set("turned");
  callback::callback("on_turned", {
    #var_ddaa08dd17f1cf5c: var_ddaa08dd17f1cf5c, #attacker: attacker
  });
  self.health = self.maxhealth;
  self.allowpain = 0;

  if(isDefined(attacker) && isDefined(attacker.team)) {
    self.team = attacker.team;
  }

  self clearpath();
}

function function_2740777d1f08b936(originalteam, scriptablepart, scriptablestate) {
  if(!function_dd3887f0e9e7ff79() || !originalteam) {
    return;
  }

  utility::ent_flag_clear("turned");
  params = spawnStruct();
  callback::callback("on_brainrot_end", params);
  self.health = self.maxhealth;
  self.allowpain = 1;

  if(scriptablepart) {
    utility::function_32b24db3127bff40(scriptablepart, scriptablestate);
  }

  self.team = originalteam;
}

function function_f2e381737e46096(attacker, var_ddd47269e5d6cd98, var_b2d91ee4aa9cf552, force) {
  if(function_33a24849a0dfd13b()) {
    return;
  }

  if(utility::issharedfuncdefined(#"zombie", #"brainrot_zombie")) {
    utility::callsharedfunc(#"zombie", #"brainrot_zombie", 0, attacker, undefined, undefined, undefined, undefined, undefined, 0, var_ddd47269e5d6cd98, var_b2d91ee4aa9cf552, force);
  }
}

function function_ea00cf9d531b61bd(origin, team, var_c60105d2445aa45f, max_dist, filter) {
  return ai::function_7497ee33e6422649(origin, team, "zombie", var_c60105d2445aa45f, max_dist, filter);
}

function function_a225e7aa4a243fb2(aitypescriptbundle) {
  assert(isDefined(aitypescriptbundle));
  var_22e5e17527a4b653 = getscriptbundle("zombieaisettings:" + aitypescriptbundle.zombieaisetting);

  if(isDefined(var_22e5e17527a4b653.var_394d3c5e6fa40c50)) {
    var_d3de1a9faac42deb = getscriptbundle(var_22e5e17527a4b653.var_394d3c5e6fa40c50);
    return var_d3de1a9faac42deb;
  }
}

function function_4e99fb1239980783(params) {
  if(isDefined(params.body)) {
    return params.body;
  }

  if(isDefined(params.var_e5f1bac5fedade9)) {
    body = getentbynum(params.var_e5f1bac5fedade9);

    if(isactorcorpse(body) && body.classname == params.var_dffcc08130652cbe) {
      return body;
    }
  }
}

function function_607ff821e430d594(origin, var_29e6002bcbd21280 = 128, stunduration = 1.75, team = "allies", var_b92e88d28029b2ed = 0) {
  if(!isDefined(origin)) {
    return;
  }

  if(!isDefined(level.var_72d57703c4d6ec4b)) {
    level.var_72d57703c4d6ec4b = throttle::throttle_initialize("zombie_util_knockdown", 3, level.framedurationseconds);
  }

  var_3e5df7c437647749 = getaiarrayinradius(origin, var_29e6002bcbd21280);

  if(isPlayer(self)) {
    if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
      var_3e5df7c437647749 = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](var_3e5df7c437647749, self);
    }
  }

  foreach(zombie in var_3e5df7c437647749) {
    if(zombie.team == team) {
      continue;
    }

    if(!isalive(zombie)) {
      continue;
    }

    if(isDefined(zombie.aicategory)) {
      if(zombie.aicategory == "normal") {
        if(zombie zombie_knockdown::function_2eb6752428726543()) {
          zombie zombie_knockdown::function_6fc167d4a3590991(origin);
        } else {
          zombie zombie_stun::stun_ai(stunduration);
        }
      } else if(var_b92e88d28029b2ed) {
        zombie zombie_stun::stun_ai(stunduration);
      }
    } else if(zombie.unittype == "human") {
      zombie notify(#"flashbang", zombie.origin, 1, 1, undefined, team);
    }

    throttle::throttle_wait_in_queue(level.var_72d57703c4d6ec4b, self);
  }
}

function function_46ea1b3f9d0c30e9(var_2dc752e7a6ddf0d5 = 0) {
  if(!isDefined(self.asmname) || !self asmhasstate(self.asmname, "despawn_in")) {
    return false;
  }

  aliases = archetypegetaliases(self.animsetname, "despawn");

  if(!isDefined(aliases) || aliases.size == 0) {
    return false;
  }

  if(self.disallow_despawn) {
    return false;
  }

  if(!self._blackboard.zombieindespawn) {
    self notify(#"despawn");

    if(!var_2dc752e7a6ddf0d5) {
      self.var_b1d9042e7d29abb8 = 1;
    }

    asm::asm_setstate("despawn_in");
  }

  return true;
}

function function_6035a36f7698f5f6(var_35069c22d08b1f24, callback) {
  if(!(isDefined(var_35069c22d08b1f24) && isDefined(callback))) {
    return;
  }

  if(!isDefined(self.var_442059c1bb4edac1)) {
    self.var_442059c1bb4edac1 = [];
  }

  if(!self.var_442059c1bb4edac1.size) {
    self.var_442059c1bb4edac1[self.var_442059c1bb4edac1.size] = {
      #callback: callback, #var_35069c22d08b1f24: var_35069c22d08b1f24
    };
    return;
  }

  foreach(index, var_6fcb51fd383c5fa in self.var_442059c1bb4edac1) {
    if(var_35069c22d08b1f24 < var_6fcb51fd383c5fa.var_35069c22d08b1f24) {
      arrayinsert(self.var_442059c1bb4edac1, {
        #callback: callback, #var_35069c22d08b1f24: var_35069c22d08b1f24
      }, index);
      return;
    }
  }
}

function function_584d912c70295d81(healthpct, var_45f2beaaf602ef55) {
  if(!isDefined(self.var_d6894f01a36b4ff3.var_a8c018f581370760)) {
    return false;
  }

  foreach(var_7925904a1cea643c in self.var_d6894f01a36b4ff3.var_a8c018f581370760) {
    if(var_7925904a1cea643c.healthpct > 0 && var_7925904a1cea643c.healthpct == healthpct) {
      self.var_2127b832226be646 = clamp(1 - var_7925904a1cea643c.reducedamage, 0, 1);
      self.var_45f2beaaf602ef55 = var_45f2beaaf602ef55;
      return true;
    }
  }

  return false;
}

function function_6467c6da3b68c7e5() {
  self.var_2127b832226be646 = undefined;
  self.var_45f2beaaf602ef55 = undefined;
}