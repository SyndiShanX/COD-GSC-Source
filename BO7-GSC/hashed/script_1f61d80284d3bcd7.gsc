/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1f61d80284d3bcd7.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_459d37d348a75c7f;
#using script_5bb3a0801b10adf3;
#using script_686729055b66c6e4;
#using script_7edf952f8921aa6b;
#using scripts\common\debug;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_605f8d30e5ea2e42;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"tackle", &init);
}

function init() {
  utility::registersharedfunc(#"tackle", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"tackle", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  function_dae30526b3926999();
}

function private function_dae30526b3926999() {
  var_7c34069d474e21b9 = level.var_5ff959d4abc65644[#"tackle"];

  foreach(rarity, var_337abaf6a67108d0 in var_7c34069d474e21b9) {
    if(var_337abaf6a67108d0.tacklevfx) {
      level._effect[function_a461352949036ec9(rarity)] = loadfxasset(var_337abaf6a67108d0.tacklevfx);
    }
  }
}

function private function_a461352949036ec9(rarity) {
  return "tackle_fx_" + rarity;
}

function private function_9fa013dd9c4681cb(rarity) {
  init_data(rarity);
  var_e66798b9a28caf6c = function_a461352949036ec9(rarity);
  thread function_158651abe9a1d25f(var_e66798b9a28caf6c);
  thread function_fca2a72e66bf656(var_e66798b9a28caf6c);

  thread function_3f3bbc19959572de();

  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_dfa8a02a269d29f5");
  function_51c2be70ebd50079();
  utility::function_32b24db3127bff40(self.var_8b163b7cada19906.var_544c5e47480f03dc, "exit");
  self.var_8b163b7cada19906 = undefined;
}

function private init_data(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"tackle"][rarity];
  data = {
    #var_bd9f66040431764a: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_bdee3b84de3a10e3, "tackleSprintKnockdownEffectsCooldown is not defined in skill_tackle bundle"), #var_60649dfaf9c39074: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_1397a9f93e2a2aaf, "tackleSprintKnockdownForce is not defined in skill_tackle bundle"), #var_dbc2df908c4443bb: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_51036942be2cccf4, "tackleSprintKnockdownStunDuration is not defined in skill_tackle bundle"), #var_c8901eb9f83df4cd: function_32ce5cfd06e32e8(var_337abaf6a67108d0.var_cea44f4fb98c0b1c), #var_38cbd071a03103ce: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_41a68ac6125e08ed, "tackleSprintKnockdownEnabled is not defined in skill_tackle bundle"), #var_d1ad8626fd5a80fe: function_32ce5cfd06e32e8(var_337abaf6a67108d0.var_16c073dfa9e65763), #var_64e06a67f6e148e6: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_94aefe08900f19bc, "tackleSprintKnockdownPlayerDamage is not defined in skill_tackle bundle"), #var_c75da1d47539b6f5: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_bb19ce2f5f43aee3, "tackleSprintKnockdownSoldierDamage is not defined in skill_tackle bundle"), #var_4e10da3767380457: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_2617aba17f609a43, "tackleSprintKnockdownZombieDamage is not defined in skill_tackle bundle"), #var_64b075f75011b7c2: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_a098ee7c9b4c9eff, "tackleSprintKnockdownFOV is not defined in skill_tackle bundle"), #var_609c6c40ca522a01: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_2ae520d6933cda02, "tackleSprintKnockdownRadius is not defined in skill_tackle bundle"), #var_544c5e47480f03dc: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_1eab59bbf557ff46, "tackleTrailScriptablePart is not defined in skill_tackle bundle"), #var_c3d5a8201dfca5b: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_a34ca8a75744b54d, "tackleVfxZOffset is not defined in skill_tackle bundle"), #vfx: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.tacklevfx, "tackleVFX is not defined in skill_tackle bundle"), #sound: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.tacklesound, "tackleSound is not defined in skill_tackle bundle"), #gesture: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.tacklegesture, "tackleGesture is not defined in skill_tackle bundle"), #var_878966bf2b038637: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_200aa1f2bb3a2d50, "tackleScreenshakeRadius is not defined in skill_tackle bundle"), #var_18df987c1c006269: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_2e2837251d31b4de, "tackleScreenshakeDuration is not defined in skill_tackle bundle"), #var_edbd49d5c84f55dd: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_8958b16310527118, "tackleScreenshakeScale is not defined in skill_tackle bundle"), #var_90c9991f5f61c3b8: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_4df57e0b5aba62af, "tackleScreenshakeRumble is not defined in skill_tackle bundle"), #var_7c70f14ae06e5cea: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_150f76e40400cef, "tackleQuakeRadius is not defined in skill_tackle bundle"), #var_8e474016f7713f7c: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_fc37ccc93a64baa1, "tackleQuakeDuration is not defined in skill_tackle bundle"), #var_7b0f4eeebea5b5ae: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_6a30821f5d4aae85, "tackleQuakeScale is not defined in skill_tackle bundle"), #rumble: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.tacklerumble, "tackleRumble is not defined in skill_tackle bundle"), #player_damage: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.tackleplayerdamage, "tacklePlayerDamage is not defined in skill_tackle bundle"), #var_88e5812bbeba2168: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_82fc54f2e2e27aa7, "tackleSoldierDamage is not defined in skill_tackle bundle"), #zombie_damage: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_3076b357495c4467, "tackleZombieDamage is not defined in skill_tackle bundle"), #var_5fcbcf7b3855a3c3: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_d032c9cd47df0d5d, "tackleStunPlayerDuration is not defined in skill_tackle bundle"), #var_a2fdc34b6abc7b08: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_21eb78406f81976e, "tackleFlashbangSoldierDuration is not defined in skill_tackle bundle"), #var_b122c6c433013b85: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_270f168d182cb34, "tackleZombieMagnitude is not defined in skill_tackle bundle"), #var_7056f7e59cf3f5e2: cos(utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_b909bdb22582657e, "tackleMaxHitAngle is not defined in skill_tackle bundle")), #fov: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.tacklefov, "tackleFOV is not defined in skill_tackle bundle"), #radius: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.tackleradius, "tackleRadius is not defined in skill_tackle bundle")
  };
  self.var_8b163b7cada19906 = data;
}

function function_158651abe9a1d25f(var_e66798b9a28caf6c) {
  self notify("b034e026e6cfd7b7");
  self endon("b034e026e6cfd7b7");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self endon(#"hash_dfa8a02a269d29f5");
  self.var_9994ce189e686773 = [];

  while(true) {
    if(self issprintsliding() || self isdiving()) {
      var_acdd0dd280358ffb = 0;
      mask = 65538;
      targets = sortbydistance(self function_906f4c75be23ff6c(self.var_8b163b7cada19906.radius, self.var_8b163b7cada19906.fov, mask, 0), self.origin);
      var_e3aa705aa59671ab = {
        #playersstunduration: self.var_8b163b7cada19906.var_5fcbcf7b3855a3c3, #source: #"tackle"};

      foreach(target in targets) {
        if(!function_cdc6ba2733ec6e0e(target)) {
          continue;
        }

        self.var_9994ce189e686773[self.var_9994ce189e686773.size] = target;

        if(target.type == "zombie") {
          target utility::callsharedfunc(#"zombie", #"knockdownzombie", self.origin, self.var_8b163b7cada19906.var_b122c6c433013b85);
          target dodamage(self.var_8b163b7cada19906.zombie_damage, target.origin, self, self, undefined, "<explicitweaponnone>");
          function_e4cf58e5cd81aa53(target, var_e66798b9a28caf6c);
          var_acdd0dd280358ffb = 1;
          continue;
        }

        if(target.type == "human") {
          target notify(#"flashbang", target.origin, 1, undefined, self, self.team, self.var_8b163b7cada19906.var_a2fdc34b6abc7b08);
          target dodamage(self.var_8b163b7cada19906.var_88e5812bbeba2168, target.origin, self, self, undefined, "<explicitweaponnone>");
          function_e4cf58e5cd81aa53(target, var_e66798b9a28caf6c);
          var_acdd0dd280358ffb = 1;
          continue;
        }

        if(isPlayer(target)) {
          namespace_1737a6b20b5b89c4::function_c4c4f539eb76482f(var_e3aa705aa59671ab, target);
          target dodamage(self.var_8b163b7cada19906.player_damage, target.origin, self, self, undefined, "<explicitweaponnone>");
          function_e4cf58e5cd81aa53(target, var_e66798b9a28caf6c);
          var_acdd0dd280358ffb = 1;
          continue;
        }

        assertmsg("<dev string:x24>" + target.type);
      }

      if(var_acdd0dd280358ffb) {
        utility::function_32b24db3127bff40(self.var_8b163b7cada19906.var_544c5e47480f03dc, "on");
        thread function_af0b09ff5f7e77d2();
      }
    } else if(self.var_9994ce189e686773.size) {
      utility::function_32b24db3127bff40(self.var_8b163b7cada19906.var_544c5e47480f03dc, "exit");
      self.var_9994ce189e686773 = [];
    }

    waitframe();
  }
}

function private function_e4cf58e5cd81aa53(target, var_e66798b9a28caf6c) {
  self playRumbleOnEntity(self.var_8b163b7cada19906.rumble);
  self earthquakeforplayer(self.var_8b163b7cada19906.var_7b0f4eeebea5b5ae, self.var_8b163b7cada19906.var_8e474016f7713f7c, self.origin, self.var_8b163b7cada19906.var_7c70f14ae06e5cea);
  currentweapon = self getcurrentweapon();

  if(!isnullweapon(currentweapon)) {
    self playgestureviewmodel(self.var_8b163b7cada19906.gesture);
  }

  if(level._effect[var_e66798b9a28caf6c]) {
    var_26ca9e95c20edfd9 = (target.origin[0], target.origin[1], target.origin[2] + self.var_8b163b7cada19906.var_c3d5a8201dfca5b);
    playFX(utility::getfx(var_e66798b9a28caf6c), var_26ca9e95c20edfd9);
  }

  target playsoundevent(self.var_8b163b7cada19906.sound);
}

function private function_af0b09ff5f7e77d2() {
  if(!self.var_1242add814c91d87 || gettime() > self.var_1242add814c91d87) {
    self.var_1242add814c91d87 = gettime() + self.var_8b163b7cada19906.var_18df987c1c006269 * 1000;
    self playRumbleOnEntity(self.var_8b163b7cada19906.var_90c9991f5f61c3b8);
    self earthquakeforplayer(self.var_8b163b7cada19906.var_edbd49d5c84f55dd, self.var_8b163b7cada19906.var_18df987c1c006269, self.origin, self.var_8b163b7cada19906.var_878966bf2b038637);
  }
}

function private function_fca2a72e66bf656(var_e66798b9a28caf6c) {
  self notify("c9fb7a1f00ceb9fa");
  self endon("c9fb7a1f00ceb9fa");
  self endon(#"death_or_disconnect");
  self endon(#"hash_dfa8a02a269d29f5");
  self.var_1cc0e6d9ba565be9 = [];
  self.var_15b6249d440374d6 = 0;
  var_3e2762a53e92d60 = 0;

  while(true) {
    if(getdvarint(@ "hash_36705f3a978e1e9c", 0)) {
      printtoscreen2d(500, 350, "<dev string:x52>" + string(self.var_8b163b7cada19906.var_609c6c40ca522a01), (1, 1, 1), 2);
      debug::sphere(self, self.var_8b163b7cada19906.var_609c6c40ca522a01, (0, 1, 0), 0.1);
    }

    function_3e72c3b0556cc507();

    if(self issupersprinting()) {
      var_3e2762a53e92d60 = 1;
      mask = 65538;
      nearby_ai = sortbydistance(self function_906f4c75be23ff6c(self.var_8b163b7cada19906.var_609c6c40ca522a01, self.var_8b163b7cada19906.var_64b075f75011b7c2, mask, 0), self.origin);

      if(!nearby_ai.size) {
        utility::function_32b24db3127bff40(self.var_8b163b7cada19906.var_544c5e47480f03dc, "exit");
      }

      foreach(agent in nearby_ai) {
        if(!function_cdc6ba2733ec6e0e(agent)) {
          continue;
        }

        utility::function_32b24db3127bff40(self.var_8b163b7cada19906.var_544c5e47480f03dc, "on");
        function_5c2b96e818bdd1fb(agent);
        function_dfa85d3585daeb31(agent);
        agent.var_c58c857ad6f00d4c = 1;
        self.var_1cc0e6d9ba565be9[self.var_1cc0e6d9ba565be9.size] = agent;
        function_e4cf58e5cd81aa53(agent, var_e66798b9a28caf6c);

        if(agent.type == "zombie") {
          agent dodamage(self.var_8b163b7cada19906.var_4e10da3767380457, agent.origin, self, self, undefined, "<explicitweaponnone>");
          continue;
        }

        if(agent.type == "human") {
          agent dodamage(self.var_8b163b7cada19906.var_c75da1d47539b6f5, agent.origin, self, self, undefined, "<explicitweaponnone>");
          continue;
        }

        if(isPlayer(agent)) {
          agent dodamage(self.var_8b163b7cada19906.var_64e06a67f6e148e6, agent.origin, self, self, undefined, "<explicitweaponnone>");
        }
      }
    } else if(var_3e2762a53e92d60) {
      var_3e2762a53e92d60 = 0;

      for(i = self.var_15b6249d440374d6; i < self.var_1cc0e6d9ba565be9.size; i++) {
        target = self.var_1cc0e6d9ba565be9[i];

        if(isalive(target)) {
          target.var_cfc1534f0964700c = gettime() + int(self.var_8b163b7cada19906.var_bd9f66040431764a * 1000);
        }
      }

      self.var_15b6249d440374d6 = self.var_1cc0e6d9ba565be9.size;
      utility::function_32b24db3127bff40(self.var_8b163b7cada19906.var_544c5e47480f03dc, "exit");
    }

    wait 0.1;
  }
}

function private function_cdc6ba2733ec6e0e(target) {
  if(target.var_c58c857ad6f00d4c || arraycontains(self.var_9994ce189e686773, target)) {
    return false;
  }

  if(target.team == self.team) {
    return false;
  }

  if(!isalive(target)) {
    return false;
  }

  if(target zombie_utils::function_bf1464d09f4e4b40()) {
    return false;
  }

  tracecontents = trace::create_contents(0, 1);
  result = trace::ray_trace(self getEye(), target getEye(), [self, target], tracecontents, 0, 0, 0, undefined, self.team);

  if(result["fraction"] < 1) {
    return false;
  }

  view_forward = anglesToForward(self getplayerangles());
  var_390f4af7d351de7b = vectorNormalize(self getvelocity());
  var_88dc69be3d6222f7 = vectordot(view_forward, var_390f4af7d351de7b);

  if(var_88dc69be3d6222f7 < self.var_8b163b7cada19906.var_7056f7e59cf3f5e2) {
    return false;
  }

  return true;
}

function private function_5c2b96e818bdd1fb(agent) {
  var_5240505e4d84b785 = self.var_8b163b7cada19906.var_d1ad8626fd5a80fe;
  var_93732d4d5fac914 = agent namespace_56c17948148b183f::function_93ea8042dfa88681();

  if(var_5240505e4d84b785 && arraycontains(var_5240505e4d84b785, var_93732d4d5fac914)) {
    if(self.var_8b163b7cada19906.var_38cbd071a03103ce) {
      agent utility::callsharedfunc(#"zombie", #"knockdownzombie", self.origin, self.var_8b163b7cada19906.var_60649dfaf9c39074);
    }
  }
}

function private function_dfa85d3585daeb31(agent) {
  var_39711f6f693685e2 = self.var_8b163b7cada19906.var_c8901eb9f83df4cd;
  var_93732d4d5fac914 = agent namespace_56c17948148b183f::function_93ea8042dfa88681();

  if(var_39711f6f693685e2 && arraycontains(var_39711f6f693685e2, var_93732d4d5fac914)) {
    stun_duration = self.var_8b163b7cada19906.var_dbc2df908c4443bb;

    if(stun_duration) {
      if(agent.type == "zombie") {
        agent zombie_stun::stun_ai(stun_duration);
        return;
      }

      if(agent.type == "human") {
        agent notify(#"flashbang", agent.origin, 1, undefined, self, self.team, stun_duration);
      }
    }
  }
}

function private function_3f3bbc19959572de() {
  self endon(#"hash_dfa8a02a269d29f5");

  while(true) {
    if(getdvarint(@ "hash_d66d5547ef0843ce", 0)) {
      origin = self.origin;
      view_forward = anglesToForward(self getplayerangles());
      var_390f4af7d351de7b = vectorNormalize(self getvelocity());
      debug::line(origin, origin + view_forward * 500, (0, 0, 1), 1);
      debug::line(origin, origin + var_390f4af7d351de7b * 500, (1, 0, 0), 1);

      if(length(var_390f4af7d351de7b) > 0) {
        cos = vectordot(view_forward, var_390f4af7d351de7b);
        angle = acos(cos);
        iprintlnbold("<dev string:x6e>" + angle);
      }
    }

    wait 0.1;
  }
}

function private function_3e72c3b0556cc507() {
  var_39c56290baa15ba5 = [];

  foreach(target in self.var_1cc0e6d9ba565be9) {
    var_d129a722a9bd0b76 = 0;

    if(!isalive(target)) {
      var_d129a722a9bd0b76 = 1;
    } else if(target.var_cfc1534f0964700c <= gettime()) {
      var_d129a722a9bd0b76 = 1;
      function_2605535e3313b912(target);
    }

    if(var_d129a722a9bd0b76) {
      var_39c56290baa15ba5[var_39c56290baa15ba5.size] = target;
      self.var_15b6249d440374d6--;
    }
  }

  foreach(target in var_39c56290baa15ba5) {
    self.var_1cc0e6d9ba565be9 = arrayremove(self.var_1cc0e6d9ba565be9, target);
  }
}

function private function_51c2be70ebd50079() {
  foreach(target in self.var_1cc0e6d9ba565be9) {
    if(isalive(target)) {
      function_2605535e3313b912(target);
    }
  }

  self.var_1cc0e6d9ba565be9 = undefined;
  self.var_15b6249d440374d6 = undefined;
}

function private function_2605535e3313b912(target) {
  target.var_cfc1534f0964700c = undefined;
  target.var_c58c857ad6f00d4c = undefined;
}

function private function_32ce5cfd06e32e8(struct_array) {
  if(!struct_array) {
    return;
  }

  new_array = [];

  for(i = 0; i < struct_array.size; i++) {
    new_array[i] = struct_array[i].value;
  }

  return new_array;
}