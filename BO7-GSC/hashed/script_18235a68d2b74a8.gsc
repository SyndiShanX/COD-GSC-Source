/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_18235a68d2b74a8.gsc
*********************************************/

#using script_169d47bdecd29782;
#using script_2243f8c9d0f838e2;
#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\utility\player_utility;

#namespace namespace_2cd61a0b4336ef2d;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"mega_punch", &init);
}

function init() {
  utility::registersharedfunc(#"mega_punch", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"mega_punch", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"mega_punch", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"mega_punch"][rarity];
  self.var_eb77c92a37612604 = {
    #damage: 0
  };
  self.var_c017eb90f5ae7256 = {
    #weapon: var_337abaf6a67108d0.var_a7360baff4b71338, #var_890942a5c4b87751: 0, #var_1ea7eca19d87638e: var_337abaf6a67108d0.var_665c85ca86856e3d, #var_40d92ca9ba2d50e2: var_337abaf6a67108d0.var_4ef102e362854f17, #var_99dc6faa6532b93f: var_337abaf6a67108d0.var_7ae9804ebc9ec178, #var_3b5cb2d5b097547: var_337abaf6a67108d0.var_1d04687d4539499b, #var_309229806d2f5528: var_337abaf6a67108d0.var_d849af8021f6153c, #var_efd44c868ad80625: var_337abaf6a67108d0.var_b37e7aedf72cff6e, #var_b25dce2ca0960708: var_337abaf6a67108d0.var_f67bb090935ff389, #var_1b1cf71f74a3c93e: var_337abaf6a67108d0.var_810e488c96a8637b, #var_8be576a0e293d862: var_337abaf6a67108d0.var_1ef7bf3eee89911a, #var_46166bd3ef23e211: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_24c5bd431eaaf148, "Human Damage needs to be defined for skill mega_punch"), #zombie_damage: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_9fa2409f11a0f0cb, "Zombie Damage needs to be defined for skill mega_punch"), #var_371e8e407acab181: var_337abaf6a67108d0.var_c76aa95017250360, #var_d9377aad9100b669: var_337abaf6a67108d0.var_512f17a57e9fe6d3, #radius: var_337abaf6a67108d0.var_2085bf5d166afeea
  };
  self.var_17f492ff119958ff = var_337abaf6a67108d0.var_b00f85cb2d97c6bc;
  namespace_d3eea05efd01cb21::function_a83a14617a6b9969();
  callback::add("on_m_mod_punch", &function_98fbeeee8b71dd3d);
  return true;
}

function private function_c51f1692ecb73bfe() {
  namespace_d3eea05efd01cb21::function_40be123087ac0173();
  self.var_c017eb90f5ae7256 = undefined;
  self.var_eb77c92a37612604 = undefined;
  callback::remove("on_m_mod_punch", &function_98fbeeee8b71dd3d);
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.var_a7360baff4b71338];
}

function private function_98fbeeee8b71dd3d(sparams) {
  utility::waittill_any_timeout(2, "offhand_pullback");
  [trace_start, trace_end] = function_1c4074466a97b4b7();
  [var_fad35960c050269b, var_e4dd20fa757bcee4] = function_641f10d456d27b8d(trace_start, trace_end);
  function_838925a58a22a0ce(var_fad35960c050269b, var_e4dd20fa757bcee4, trace_end);
}

function private function_1c4074466a97b4b7() {
  eye_pos = self getEye();
  forward = anglesToForward(self getplayerangles());
  trace_start = eye_pos;
  trace_end = eye_pos + forward * self.var_c017eb90f5ae7256.radius;
  return [trace_start, trace_end];
}

function private function_641f10d456d27b8d(var_1cbb67ee01fc8fe4, var_4bb11d45f96aa15d) {
  var_fad35960c050269b = [];
  var_e4dd20fa757bcee4 = [];
  trace = trace::sphere_trace_get_all_results(var_1cbb67ee01fc8fe4, var_4bb11d45f96aa15d, self.var_c017eb90f5ae7256.radius, self, undefined, undefined, 1);

  foreach(trace_result in trace) {
    if(isent(trace_result["entity"])) {
      if(player_utility::playersareenemies(self, trace_result["entity"])) {
        var_fad35960c050269b[var_fad35960c050269b.size] = trace_result["entity"];
      }
    }

    if(trace_result["scriptable"]) {
      var_e4dd20fa757bcee4[var_e4dd20fa757bcee4.size] = trace_result["scriptable"];
    }
  }

  if(getdvarint(@ "hash_e4dcbca03b2f8a9b", 0)) {
    sphere(var_4bb11d45f96aa15d, self.var_c017eb90f5ae7256.radius, (1, 0, 0), 0, 60);
  }

  return [var_fad35960c050269b, var_e4dd20fa757bcee4];
}

function private function_838925a58a22a0ce(var_fad35960c050269b, var_e4dd20fa757bcee4, trace_end) {
  function_2884ebebaac233ec(var_e4dd20fa757bcee4);
  function_9601a68e66866895(trace_end);
  function_e4db458d211c25b7(var_fad35960c050269b, trace_end);
}

function private function_2884ebebaac233ec(var_e4dd20fa757bcee4) {
  foreach(scriptable in var_e4dd20fa757bcee4) {
    if(scriptable && (scriptable scriptableisdoor() || scriptable scriptabledoorisdouble())) {
      var_600624b55689ed48 = scriptable getscriptablepartstate("door", 1);

      if(var_600624b55689ed48 != "frozen" && var_600624b55689ed48 != "locked") {
        scriptable scriptabledoorbashopen("away", self.origin);
      }
    }
  }
}

function private function_9601a68e66866895(position) {
  self radiusdamage(position, self.var_c017eb90f5ae7256.radius, self.var_c017eb90f5ae7256.var_371e8e407acab181, 1, self, "MOD_MELEE", "<explicitweaponnone>", 1);
}

function private function_e4db458d211c25b7(var_fad35960c050269b, trace_end) {
  foreach(entity in var_fad35960c050269b) {
    if(!isent(entity)) {
      continue;
    }

    var_faf041b958fa769f = issentient(entity) ? entity getEye() : entity.origin;
    var_617f2876f4b4344e = [self, entity];
    trace = trace::ray_trace(self getEye(), var_faf041b958fa769f, var_617f2876f4b4344e, undefined, 0, 0, 0, undefined, self.team);

    if(trace["hittype"] == "hittype_none" || entity == trace["entity"].dawg) {
      if(entity vehicle::is_vehicle()) {
        if(self.var_c017eb90f5ae7256.var_d9377aad9100b669 && !entity.var_8839162ef17bfbc1 && !entity hascomponent("c2p")) {
          entity vehphys_impulse(vectornormalize2(entity.origin - trace_end), self.var_c017eb90f5ae7256.var_d9377aad9100b669);
        }

        continue;
      }

      if(isagent(entity)) {
        function_4e11260013517a0f(entity);
      }
    }
  }
}

function private function_4e11260013517a0f(entity) {
  damage = entity function_af1feabe896eff01() ? self.var_c017eb90f5ae7256.zombie_damage : self.var_c017eb90f5ae7256.var_46166bd3ef23e211;
  var_5beaff634c597287 = anglesToForward(self getplayerangles()) * 10 + self getEye();
  function_d8e12762ffc127fd(entity, var_5beaff634c597287, 1, 0);
  aicategory = entity.aicategory;
  powertier = entity.powertier;
  var_6daf8213a350fef7 = !isDefined(entity.var_ea900b480a55e803);
  hit_loc = "torso_upper";

  if(entity.bhasriotshieldattached) {
    var_e3561cfc3db04e50 = entity damage_utility::function_7c59274be5208560(self.angles, entity.angles, self.var_c017eb90f5ae7256.var_8be576a0e293d862);

    if(!var_e3561cfc3db04e50) {
      hit_loc = "shield";
    }
  }

  entity dodamage(damage, var_5beaff634c597287, self, self, "MOD_MELEE", self.var_c017eb90f5ae7256.weapon, hit_loc);

  if(entity.health <= 0) {
    if(var_6daf8213a350fef7) {
      function_c0a18c4ac5c03a46(entity);
    }

    entity.aicategory = aicategory;
    entity.powertier = powertier;
    function_d8e12762ffc127fd(entity, var_5beaff634c597287, 0, 1);
  }
}

function private function_c0a18c4ac5c03a46(entity) {
  var_32f514df4faeeaca = self.var_c017eb90f5ae7256.var_1b1cf71f74a3c93e;
  var_51c489a28d5794b0 = self.var_c017eb90f5ae7256.var_b25dce2ca0960708;

  if(!(var_32f514df4faeeaca || var_51c489a28d5794b0)) {
    return;
  }

  v_dir = entity.damagedir;
  var_12bed86b076c8833 = clamp(v_dir[0] * var_32f514df4faeeaca, -10000, 10000);
  var_12bed76b076c8600 = clamp(v_dir[1] * var_32f514df4faeeaca, -10000, 10000);
  var_12beda6b076c8c99 = clamp(var_51c489a28d5794b0, 0, 10000);
  v_launch = (var_12bed86b076c8833, var_12bed76b076c8600, var_12beda6b076c8c99);
  corpse = entity getcorpseentity();

  if(corpse) {
    corpse startragdollfromimpact("torso_lower", v_launch);
  }
}

function private function_af1feabe896eff01() {
  return self.type == "zombie";
}

function private function_d8e12762ffc127fd(entity, var_5beaff634c597287, var_d8de54de493b9078, var_276d319bb15f4d49) {
  if(entity.subclass == #"dawg") {
    return;
  }

  var_3a414167c96708ba = var_d8de54de493b9078 && self.var_c017eb90f5ae7256.var_309229806d2f5528 || var_276d319bb15f4d49 && self.var_c017eb90f5ae7256.var_3b5cb2d5b097547;

  if(var_3a414167c96708ba) {
    now = gettime();
    var_890942a5c4b87751 = self.var_c017eb90f5ae7256.var_890942a5c4b87751;
    cooldown = self.var_c017eb90f5ae7256.var_efd44c868ad80625;
    var_2cb58aea79210 = self.var_c017eb90f5ae7256.var_40d92ca9ba2d50e2;

    if(var_d8de54de493b9078) {
      var_2cb58aea79210 = self.var_c017eb90f5ae7256.var_99dc6faa6532b93f;
    }

    var_d1948b4a47dbfc7f = now - var_890942a5c4b87751;
    var_3d2f64c495ccca90 = var_d1948b4a47dbfc7f >= cooldown;
    var_2cb58aea79210 = randomint(100) < var_2cb58aea79210;
    var_ad6cb2fe80a7ab20 = var_3d2f64c495ccca90 && var_2cb58aea79210;

    if(var_ad6cb2fe80a7ab20) {
      ai_tier = entity namespace_56c17948148b183f::function_93ea8042dfa88681();

      if(ai_tier == 3 && self.var_c017eb90f5ae7256.var_1ea7eca19d87638e >= 3) {
        var_b1487eb1ce65e991 = #"lightray_big_game";
        var_9b94c25b898a5660 = getxhash("lightray");
        var_40c64f99a08dd9de = self.zombie_augments[var_9b94c25b898a5660];
        var_d2c1edec5a9f0994 = level.zombie_augments[var_b1487eb1ce65e991].var_9f9a3afac6467400;
        self.zombie_augments[var_9b94c25b898a5660] = {
          #var_4c411197d5638fd4: var_b1487eb1ce65e991
        };
        level.zombie_augments[var_b1487eb1ce65e991].var_9f9a3afac6467400 = 1;
      }

      entity utility::callsharedfunc(#"lightray", #"hash_c333c3a1e7aa8b2d", 1, self, undefined, "<explicitweaponnone>", entity.origin, var_5beaff634c597287, undefined, 1);
      self.var_c017eb90f5ae7256.var_890942a5c4b87751 = now;

      if(var_b1487eb1ce65e991) {
        self.zombie_augments[var_9b94c25b898a5660] = var_40c64f99a08dd9de;
        level.zombie_augments[var_b1487eb1ce65e991].var_9f9a3afac6467400 = var_d2c1edec5a9f0994;
      }
    }
  }
}