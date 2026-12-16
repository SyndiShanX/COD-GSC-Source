/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2ee16882b16fd349.gsc
**********************************************/

#using scripts\mp\supers\combat_hologram.gsc;
#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using script_459d37d348a75c7f;
#using script_9880b9dc28bc25e;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\utility\entity;
#using scripts\mp\utility\player_utility;

#namespace namespace_fc96f66c03de4b4c;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"decoy", &init);
}

function init() {
  utility::registersharedfunc(#"decoy", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"decoy", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_3f0701e5a66d7a2f", &function_a70e5c6e079bdca);

  if(!level.superglobals.staticsuperdata["super_combat_hologram"]) {
    var_c92f46c7f0b54a99 = level.var_5ff959d4abc65644[#"decoy"][0].var_8bb92b5924373628;
    level.superglobals.staticsuperdata["super_combat_hologram"] = {
      #bundle: getscriptbundle(var_c92f46c7f0b54a99)
    };
    combat_hologram::function_651e7b335b4f4805();
  }
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"decoy"][rarity];
  self.var_318ceb350312d499 = {
    #var_50dc72bc8ed8b9f4: (var_337abaf6a67108d0.var_369639853499ed43 ?? 0, var_337abaf6a67108d0.var_8956dc592d188af6 ?? 0, var_337abaf6a67108d0.var_2ff68f463bd2eae9 ?? 0), #var_12ddf2c7970b6697: (var_337abaf6a67108d0.var_f50044fc601e578c ?? 0, var_337abaf6a67108d0.var_f50045fc601e59bf ?? 0, var_337abaf6a67108d0.var_f50046fc601e5bf2 ?? 0), #var_66c2e492c8060b10: var_337abaf6a67108d0.var_4783bc260b545e0, #var_b101d6e05b77536c: var_337abaf6a67108d0.var_a00579ab5cf66344 ?? 0, #var_46629f9a8025bc14: var_337abaf6a67108d0.var_785c14b6416cea78, #var_7c19ece73ed4cb3f: var_337abaf6a67108d0.var_ca98dcfe1ba73d0c ?? 0, #var_c99fd6ad7e9ded78: var_337abaf6a67108d0.var_745027c38f7e0216, #var_4bc216526b6b3c60: var_337abaf6a67108d0.var_3b6aab83da5adfde, #var_89473c0b6f26e478: var_337abaf6a67108d0.var_b84b99084a5f11f2, #var_c5142e0d1342bef0: var_337abaf6a67108d0.decoydevice, #duration: var_337abaf6a67108d0.decoyduration, #var_90a80bf67019d1ed: var_337abaf6a67108d0.var_da79b931e5c94b4f
  };
  callback::add(#"player_damaged", &on_player_damaged);
  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_e4076c3dd3bc269a");

  if(callback::exists(#"player_damaged", &on_player_damaged)) {
    callback::remove(#"player_damaged", &on_player_damaged);
  }

  self.var_318ceb350312d499 = undefined;
}

function private on_player_damaged(params) {
  if(!params.healthdamage) {
    return;
  }

  if(self.health <= 0) {
    return;
  }

  if(params.smeansofdeath == "MOD_FALLING") {
    return;
  }

  if(self isswimming() || vehicle::is_in_vehicle() || self isonascender() || self isparachuting() || self isskydiving() || self isonladder()) {
    return;
  }

  if(self.health <= self.var_318ceb350312d499.var_90a80bf67019d1ed) {
    function_1b366eeb911be58e(self.origin + (0, 0, self.var_318ceb350312d499.var_66c2e492c8060b10), (0, 0, 0));
    callback::remove(#"player_damaged", &on_player_damaged);
    thread function_a17a36460bf2f81a();
  }
}

function private function_1b366eeb911be58e(origin, speed) {
  var_c5142e0d1342bef0 = magicgrenademanual(self.var_318ceb350312d499.var_c5142e0d1342bef0, origin, speed, 0, self);
  var_c5142e0d1342bef0.var_71ef7a5805150f86 = self.var_318ceb350312d499.duration;
  var_c5142e0d1342bef0.invulnerable = 1;
  var_c5142e0d1342bef0.var_12274c4091af22bf = self.var_318ceb350312d499.var_46629f9a8025bc14;
  var_c5142e0d1342bef0.health = 1;
  var_c5142e0d1342bef0 thread function_b1f1bc4d94917193(self.var_318ceb350312d499);
}

function private function_a17a36460bf2f81a() {
  self endon(#"death", #"disconnect", #"hash_e4076c3dd3bc269a");
  utility::waittill_any("healed", "last_stand_enter");
  callback::add(#"player_damaged", &on_player_damaged);
}

function private function_b1f1bc4d94917193(var_318ceb350312d499) {
  self endon(#"death");
  self waittill(#"hash_739087185a2a7bf9");

  if(var_318ceb350312d499.var_89473c0b6f26e478) {
    self.attractor = zombie_attractor_manager::add_attractor(self, var_318ceb350312d499.var_b101d6e05b77536c, var_318ceb350312d499.var_89473c0b6f26e478, 1, undefined, &function_a92d75a1117625fc, 0, undefined, 0);
    zombie_attractor_manager::function_a2aab3762aaa055f(self.attractor, self.origin + var_318ceb350312d499.var_12ddf2c7970b6697, var_318ceb350312d499.var_50dc72bc8ed8b9f4, self.angles);

    if(getdvarint(@ "hash_672db1f0420780ba", 0)) {
      function_98268f0e83f4b0fc(self.origin, var_318ceb350312d499.var_89473c0b6f26e478, "<dev string:x24>");
    }
  }

  if(var_318ceb350312d499.var_4bc216526b6b3c60) {
    thread function_5b389b3749d04c47(var_318ceb350312d499.var_4bc216526b6b3c60, var_318ceb350312d499.var_46629f9a8025bc14);

    if(getdvarint(@ "hash_d42456d09e1efd9a", 0)) {
      function_98268f0e83f4b0fc(self.origin, var_318ceb350312d499.var_4bc216526b6b3c60, "<dev string:x2b>");
    }
  }

  if(var_318ceb350312d499.var_c99fd6ad7e9ded78) {
    self.var_e4951b26b66770ee = self.origin + (0, 0, var_318ceb350312d499.var_7c19ece73ed4cb3f);
    thread function_a0eff8c840c22ea7(var_318ceb350312d499.var_c99fd6ad7e9ded78);

    if(getdvarint(@ "hash_3d0df2fc25708c32", 0)) {
      function_98268f0e83f4b0fc(self.origin, var_318ceb350312d499.var_c99fd6ad7e9ded78, "<dev string:x31>");
    }
  }

  thread function_93553c0d5ae12ecd();
}

function private function_93553c0d5ae12ecd() {
  self waittill(#"death");

  if(self.attractor) {
    zombie_attractor_manager::remove_attractor(self.attractor);
  }

  if(self.var_12183f2ca610da4a) {
    foreach(var_bd1f344712454b47 in self.var_12183f2ca610da4a) {
      var_bd1f344712454b47 function_dc58039caafaf70a();
    }
  }

  if(self.var_82de23499fe32c72) {
    foreach(turret in self.var_82de23499fe32c72) {
      turret.force_target = undefined;
      turret.var_b8f3b4cab874d58e = undefined;
    }
  }
}

function private function_a92d75a1117625fc(attractor, ai) {
  return ai function_e3d3424d7d443cfe(attractor.source.var_12274c4091af22bf);
}

function private function_5b389b3749d04c47(radius, var_46629f9a8025bc14) {
  self notify("b77216ed06d36b34");
  self endon("b77216ed06d36b34");
  self endon(#"death");
  self.var_12183f2ca610da4a = [];
  var_559ad64c3092a0dc = 0;

  while(true) {
    ai_array = getaiarrayinradius(self.origin, radius);

    foreach(ai in ai_array) {
      if(!isalive(ai)) {
        utility::callsharedfunc(#"skills", #"hash_1b1f0da753019fa9", #"decoy");
      }

      if(isalive(ai) && ai.type == "human") {
        friendly = player_utility::isfriendly(ai.team ?? ai.agentteam, self.owner);

        if(friendly && ai.var_b8f3b4cab874d58e) {
          ai function_dc58039caafaf70a();
          self.var_12183f2ca610da4a = arrayremove(self.var_12183f2ca610da4a, ai);
        }

        if(!friendly && !ai.var_b8f3b4cab874d58e && ai function_e3d3424d7d443cfe(var_46629f9a8025bc14) && ai cansee(self, 1000)) {
          ai setentitytarget(self);
          ai.var_b8f3b4cab874d58e = self;
          self.var_12183f2ca610da4a[self.var_12183f2ca610da4a.size] = ai;
        }
      }

      var_559ad64c3092a0dc++;

      if(var_559ad64c3092a0dc == 3) {
        var_559ad64c3092a0dc = 0;
        waitframe();
      }
    }

    var_559ad64c3092a0dc = 0;
    waitframe();
  }
}

function private function_a0eff8c840c22ea7(radius) {
  self notify("f7204cc6a1436067");
  self endon("f7204cc6a1436067");
  self endon(#"death");
  self.var_82de23499fe32c72 = [];
  var_7528c074b53f1679 = createentitytypemask(["etype_turret", "etype_vehicle"]);

  while(true) {
    var_b6bafae9cb5bdb9b = getentitiesinradiusfrompartitiongrid(self.origin, radius, var_7528c074b53f1679);

    foreach(turret in var_b6bafae9cb5bdb9b) {
      if(!turret.var_b8f3b4cab874d58e && !player_utility::isfriendly(turret.team, self.owner) && (turret function_a7378c4908103226() || entity::isturret(turret) || turret.dawg)) {
        turret.force_target = self;
        turret.var_b8f3b4cab874d58e = self;
        self.var_82de23499fe32c72[self.var_82de23499fe32c72.size] = turret;
      }
    }

    waitframe();
  }
}

function private function_dc58039caafaf70a() {
  self clearentitytarget();
  self.var_b8f3b4cab874d58e = undefined;
}

function private function_e3d3424d7d443cfe(var_46629f9a8025bc14) {
  var_fc2507aca41973ca = namespace_56c17948148b183f::function_93ea8042dfa88681();
  assert(isDefined(var_fc2507aca41973ca), "<dev string:x39>");
  return var_46629f9a8025bc14 >= var_fc2507aca41973ca;
}

function private function_98268f0e83f4b0fc(origin, radius, type) {
  text = type + "<dev string:xa2>" + string(radius);
  printtoscreen2d(500, 350, text, (1, 1, 1), 2, 300);
  sphere(origin, radius, (0, 1, 0), 0, 300);
}

function private function_a70e5c6e079bdca(params) {
  if(level.players.size > 1) {
    printtoscreen2d(500, 350, "<dev string:xb2>", (1, 0, 0), 2, 300);
    return;
  }

  player = level.players[0];

  if(isDefined(player.var_dca458d5323eaa16[#"decoy"])) {
    forward = anglesToForward(player getplayerangles()) * 1000;
    pos = player getEye();
    player function_1b366eeb911be58e(pos, forward);
    return;
  }

  printtoscreen2d(500, 350, "<dev string:xed>", (1, 0, 0), 2, 300);
}

# /