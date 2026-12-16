/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6952da2bb4fdbc69.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using script_2fe74ee229c972c3;
#using script_3528d80049ffbcc0;
#using script_7b1e082b2533e255;
#using script_d4343cc8d54c793;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace skill_decoy;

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

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_5b5ae3cde81df1e5 = {
    #bundle: var_337abaf6a67108d0
  };
  callback::add(#"player_damaged", &on_player_damaged);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_e4076c3dd3bc269a");

  if(callback::exists(#"player_damaged", &on_player_damaged)) {
    callback::remove(#"player_damaged", &on_player_damaged);
  }

  self.var_5b5ae3cde81df1e5 = undefined;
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

  bundle = self.var_5b5ae3cde81df1e5.bundle;

  if(self.health <= bundle.var_da79b931e5c94b4f) {
    function_1b366eeb911be58e(self.origin + (0, 0, bundle.var_4783bc260b545e0), (0, 0, 0), bundle);
    callback::remove(#"player_damaged", &on_player_damaged);
    thread function_a17a36460bf2f81a();
  }
}

function private function_1b366eeb911be58e(origin, speed, bundle) {
  Device = magicgrenademanual(bundle.decoydevice, origin, speed, 0, self);
  Device.var_71ef7a5805150f86 = bundle.decoyduration;
  Device.invulnerable = 1;
  Device.var_12274c4091af22bf = bundle.var_785c14b6416cea78;
  Device.health = 1;
  Device thread function_b1f1bc4d94917193(bundle);
}

function private function_a17a36460bf2f81a() {
  self endon(#"death", #"disconnect", #"hash_e4076c3dd3bc269a");
  utility::waittill_any("healed", "last_stand_enter");
  callback::add(#"player_damaged", &on_player_damaged);
}

function private function_b1f1bc4d94917193(bundle) {
  self endon(#"death");
  self waittill(#"hash_739087185a2a7bf9");

  if(bundle.var_b84b99084a5f11f2) {
    self.attractor = zombie_attractor_manager::add_attractor(self, bundle.var_a00579ab5cf66344 ?? 0, bundle.var_b84b99084a5f11f2, 1, undefined, &function_a92d75a1117625fc, 0, undefined, 0);
    var_b165e434e60be77b = (bundle.var_f50044fc601e578c ?? 0, bundle.var_f50045fc601e59bf ?? 0, bundle.var_f50046fc601e5bf2 ?? 0);
    var_945e0b8210b37153 = (bundle.var_369639853499ed43 ?? 0, bundle.var_8956dc592d188af6 ?? 0, bundle.var_2ff68f463bd2eae9 ?? 0);
    zombie_attractor_manager::function_a2aab3762aaa055f(self.attractor, self.origin + var_b165e434e60be77b, var_945e0b8210b37153, self.angles);

    if(getdvarint(@ "hash_672db1f0420780ba", 0)) {
      function_98268f0e83f4b0fc(self.origin, bundle.var_b84b99084a5f11f2, "<dev string:x24>");
    }
  }

  if(bundle.var_3b6aab83da5adfde) {
    thread function_5b389b3749d04c47(bundle.var_3b6aab83da5adfde, bundle.var_785c14b6416cea78);

    if(getdvarint(@ "hash_d42456d09e1efd9a", 0)) {
      function_98268f0e83f4b0fc(self.origin, bundle.var_3b6aab83da5adfde, "<dev string:x2b>");
    }
  }

  if(bundle.var_745027c38f7e0216) {
    self.var_e4951b26b66770ee = self.origin + (0, 0, bundle.var_ca98dcfe1ba73d0c ?? 0);
    thread function_a0eff8c840c22ea7(bundle.var_745027c38f7e0216);

    if(getdvarint(@ "hash_3d0df2fc25708c32", 0)) {
      function_98268f0e83f4b0fc(self.origin, bundle.var_745027c38f7e0216, "<dev string:x31>");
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

function private function_c1b5ecf0005bad59(throttle, ai, var_46629f9a8025bc14) {
  self endon(#"death");
  assert(ai.type == "<dev string:x2b>");
  throttle::throttle_wait_in_queue(throttle, ai);

  if(!isalive(ai)) {
    self.var_12183f2ca610da4a = arrayremove(self.var_12183f2ca610da4a, ai);
    return;
  }

  friendly = player_utility::isfriendly(ai.team ?? ai.agentteam, self.owner);

  if(friendly && ai.var_b8f3b4cab874d58e) {
    ai function_dc58039caafaf70a();
    self.var_12183f2ca610da4a = arrayremove(self.var_12183f2ca610da4a, ai);
  }

  if(!friendly && !ai.var_b8f3b4cab874d58e && ai cansee(self, 1000)) {
    ai setentitytarget(self);
    ai.var_b8f3b4cab874d58e = self;
    self.var_12183f2ca610da4a[self.var_12183f2ca610da4a.size] = ai;
  }
}

function private function_686ec2f0d86c2f27(ai, throttle, var_46629f9a8025bc14) {
  if(ai.type != "human") {
    return false;
  }

  if(!ai function_e3d3424d7d443cfe(var_46629f9a8025bc14)) {
    return false;
  }

  if(throttle::function_311421fabea78894(throttle, ai)) {
    return false;
  }

  return true;
}

function private function_5b389b3749d04c47(radius, var_46629f9a8025bc14) {
  self notify(#"hash_4a8e8b21842cb4d4");
  self endon(#"hash_4a8e8b21842cb4d4");
  self endon(#"death");
  self.var_12183f2ca610da4a = [];
  var_caa53c8aa5c9e55e = throttle::throttle_initialize("skill_decoy", 3);

  while(true) {
    ai_array = getaiarrayinradius(self.origin, radius);

    foreach(ai in ai_array) {
      if(function_686ec2f0d86c2f27(ai, var_caa53c8aa5c9e55e, var_46629f9a8025bc14)) {
        thread function_c1b5ecf0005bad59(var_caa53c8aa5c9e55e, ai, var_46629f9a8025bc14);
      }
    }

    waitframe();
  }
}

function private function_a0eff8c840c22ea7(radius) {
  self notify(#"hash_b59d592a209d105f");
  self endon(#"hash_b59d592a209d105f");
  self endon(#"death");
  self.var_82de23499fe32c72 = [];
  var_7528c074b53f1679 = createentitytypemask(["etype_turret", "etype_vehicle"]);

  while(true) {
    var_b6bafae9cb5bdb9b = getentitiesinradiusfrompartitiongrid(self.origin, radius, var_7528c074b53f1679);

    foreach(turret in var_b6bafae9cb5bdb9b) {
      if(!turret.var_b8f3b4cab874d58e && !player_utility::isfriendly(turret.team, self.owner) && (entity::isturret(turret) || turret.dawg || turret function_a7378c4908103226())) {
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
  bundle = player.var_5b5ae3cde81df1e5.bundle;

  if(bundle) {
    forward = anglesToForward(player getplayerangles()) * 1000;
    pos = player getEye();
    player function_1b366eeb911be58e(pos, forward, bundle);
    return;
  }

  printtoscreen2d(500, 350, "<dev string:xed>", (1, 0, 0), 2, 300);
}

# /