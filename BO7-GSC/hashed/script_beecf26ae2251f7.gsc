/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_beecf26ae2251f7.gsc
*********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\debug;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_605f8d30e5ea2e42;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"tackle", &init);
}

function init() {
  utility::registersharedfunc(#"tackle", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"tackle", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"tackle", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_b909bdb22582657e) {
    var_337abaf6a67108d0.var_4057364fc632a931 = cos(var_337abaf6a67108d0.var_b909bdb22582657e);
  }

  if(var_337abaf6a67108d0.var_2e2837251d31b4de) {
    var_337abaf6a67108d0.var_7fe9d3200ccffe6e = var_337abaf6a67108d0.var_2e2837251d31b4de * 1000;
  }

  if(var_337abaf6a67108d0.var_16c073dfa9e65763) {
    var_337abaf6a67108d0.var_105ac08be9f9b9c9 = function_32ce5cfd06e32e8(var_337abaf6a67108d0.var_16c073dfa9e65763);
  }

  if(var_337abaf6a67108d0.var_cea44f4fb98c0b1c) {
    var_337abaf6a67108d0.var_6516b73c3f893132 = function_32ce5cfd06e32e8(var_337abaf6a67108d0.var_cea44f4fb98c0b1c);
  }

  if(var_337abaf6a67108d0.var_bdee3b84de3a10e3) {
    var_337abaf6a67108d0.var_e3cc95f4635b355b = int(var_337abaf6a67108d0.var_bdee3b84de3a10e3 * 1000);
  }

  if(var_337abaf6a67108d0.tacklevfx) {
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.tacklevfx);
    fx_id = "tackle_fx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = var_79c19d93af41a9e7;
    var_337abaf6a67108d0.var_1c1ff60bc3b88289 = fx_id;
  }
}

function private function_32ce5cfd06e32e8(struct_array) {
  new_array = [];

  for(i = 0; i < struct_array.size; i++) {
    new_array[i] = struct_array[i].value;
  }

  return new_array;
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.tackleradius, "<dev string:x24>");
  assert(var_337abaf6a67108d0.tacklefov, "<dev string:x57>");
  assert(var_337abaf6a67108d0.var_b909bdb22582657e, "<dev string:x87>");
  assert(var_337abaf6a67108d0.var_270f168d182cb34, "<dev string:xbf>");
  assert(var_337abaf6a67108d0.var_21eb78406f81976e, "<dev string:xfb>");
  assert(var_337abaf6a67108d0.var_3076b357495c4467, "<dev string:x140>");
  assert(var_337abaf6a67108d0.var_82fc54f2e2e27aa7, "<dev string:x179>");
  assert(var_337abaf6a67108d0.tacklerumble, "<dev string:x1b3>");
  assert(var_337abaf6a67108d0.var_6a30821f5d4aae85, "<dev string:x1e6>");
  assert(var_337abaf6a67108d0.var_fc37ccc93a64baa1, "<dev string:x21d>");
  assert(var_337abaf6a67108d0.var_150f76e40400cef, "<dev string:x257>");
  assert(var_337abaf6a67108d0.var_4df57e0b5aba62af, "<dev string:x28f>");
  assert(var_337abaf6a67108d0.var_8958b16310527118, "<dev string:x2cd>");
  assert(var_337abaf6a67108d0.var_2e2837251d31b4de, "<dev string:x30a>");
  assert(var_337abaf6a67108d0.var_200aa1f2bb3a2d50, "<dev string:x34a>");
  assert(var_337abaf6a67108d0.tacklegesture, "<dev string:x388>");
  assert(var_337abaf6a67108d0.tacklesound, "<dev string:x3bc>");
  assert(var_337abaf6a67108d0.var_a34ca8a75744b54d, "<dev string:x3ee>");
  assert(var_337abaf6a67108d0.var_1eab59bbf557ff46, "<dev string:x425>");
  assert(var_337abaf6a67108d0.var_2ae520d6933cda02, "<dev string:x465>");
  assert(var_337abaf6a67108d0.var_a098ee7c9b4c9eff, "<dev string:x4a7>");
  assert(var_337abaf6a67108d0.var_2617aba17f609a43, "<dev string:x4e6>");
  assert(var_337abaf6a67108d0.var_bb19ce2f5f43aee3, "<dev string:x52e>");
  assert(var_337abaf6a67108d0.var_41a68ac6125e08ed, "<dev string:x577>");
  assert(var_337abaf6a67108d0.var_51036942be2cccf4, "<dev string:x5ba>");
  assert(var_337abaf6a67108d0.var_1397a9f93e2a2aaf, "<dev string:x602>");
  assert(var_337abaf6a67108d0.var_e3cc95f4635b355b, "<dev string:x643>");
  self.var_fb34526a94337689 = {
    #var_15b6249d440374d6: 0, #var_1cc0e6d9ba565be9: [], #var_94ef6a2f469258ec: [], #bundle: var_337abaf6a67108d0
  };
  thread function_158651abe9a1d25f(self.var_fb34526a94337689, var_337abaf6a67108d0);
  thread function_fca2a72e66bf656(self.var_fb34526a94337689, var_337abaf6a67108d0);

  thread function_3f3bbc19959572de();

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_dfa8a02a269d29f5");
  function_51c2be70ebd50079(self.var_fb34526a94337689);
  utility::function_32b24db3127bff40(var_337abaf6a67108d0.var_1eab59bbf557ff46, "exit");
  self.var_fb34526a94337689 = undefined;
}

function function_158651abe9a1d25f(var_da55798eb12048a0, bundle) {
  self notify(#"hash_1b951d71749597f0");
  self endon(#"hash_1b951d71749597f0");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self endon(#"hash_dfa8a02a269d29f5");

  while(true) {
    if(self issprintsliding() || self isdiving()) {
      var_acdd0dd280358ffb = 0;
      targets = sortbydistance(self function_906f4c75be23ff6c(bundle.tackleradius, bundle.tacklefov, 65536, 0), self.origin);

      foreach(target in targets) {
        if(!function_cdc6ba2733ec6e0e(target, var_da55798eb12048a0, bundle)) {
          continue;
        }

        var_da55798eb12048a0.var_94ef6a2f469258ec[var_da55798eb12048a0.var_94ef6a2f469258ec.size] = target;
        var_acdd0dd280358ffb = 1;
        function_979058a3af3f844(target, bundle);
        function_250bdd93e3cf449b(target, bundle);
      }

      if(var_acdd0dd280358ffb) {
        thread function_e0a1908b1bf40ac4(bundle);
      }
    } else if(var_da55798eb12048a0.var_94ef6a2f469258ec.size) {
      utility::function_32b24db3127bff40(bundle.var_1eab59bbf557ff46, "exit");
      var_da55798eb12048a0.var_94ef6a2f469258ec = [];
    }

    wait 0.1;
  }
}

function private function_250bdd93e3cf449b(target, bundle) {
  if(target.type == "zombie") {
    target utility::callsharedfunc(#"zombie", #"knockdownzombie", self.origin, bundle.var_270f168d182cb34);
    target dodamage(bundle.var_3076b357495c4467, target.origin, self, self, "MOD_IMPACT", "<explicitweaponnone>", "torso_upper");
    return;
  }

  if(target.type == "human") {
    target notify(#"flashbang", target.origin, 1, undefined, self, self.team, bundle.var_21eb78406f81976e);
    target dodamage(bundle.var_82fc54f2e2e27aa7, target.origin, self, self, "MOD_IMPACT", "<explicitweaponnone>", "torso_upper");
  }
}

function private function_979058a3af3f844(target, bundle) {
  utility::function_32b24db3127bff40(bundle.var_1eab59bbf557ff46, "on");
  self playRumbleOnEntity(bundle.tacklerumble);
  self earthquakeforplayer(bundle.var_6a30821f5d4aae85, bundle.var_fc37ccc93a64baa1, self.origin, bundle.var_150f76e40400cef);
  currentweapon = self getcurrentweapon();

  if(!isnullweapon(currentweapon)) {
    self playgestureviewmodel(bundle.tacklegesture);
  }

  if(bundle.var_1c1ff60bc3b88289 && level._effect[bundle.var_1c1ff60bc3b88289]) {
    var_26ca9e95c20edfd9 = (target.origin[0], target.origin[1], target.origin[2] + bundle.var_a34ca8a75744b54d);
    playFX(utility::getfx(bundle.var_1c1ff60bc3b88289), var_26ca9e95c20edfd9);
  }

  self playsoundevent(bundle.tacklesound, target);
}

function private function_e0a1908b1bf40ac4(bundle) {
  if(!self.var_1242add814c91d87 || gettime() > self.var_1242add814c91d87) {
    self.var_1242add814c91d87 = gettime() + bundle.var_7fe9d3200ccffe6e;
    self playRumbleOnEntity(bundle.var_4df57e0b5aba62af);
    self earthquakeforplayer(bundle.var_8958b16310527118, bundle.var_2e2837251d31b4de, self.origin, bundle.var_200aa1f2bb3a2d50);
  }
}

function private function_fca2a72e66bf656(var_da55798eb12048a0, bundle) {
  self notify(#"hash_8a453c3cfaeeca9a");
  self endon(#"hash_8a453c3cfaeeca9a");
  self endon(#"death_or_disconnect");
  self endon(#"hash_dfa8a02a269d29f5");
  var_3e2762a53e92d60 = 0;

  while(true) {
    if(getdvarint(@ "hash_36705f3a978e1e9c", 0)) {
      printtoscreen2d(500, 350, "<dev string:x68e>" + string(bundle.var_2ae520d6933cda02), (1, 1, 1), 2);
      debug::sphere(self, bundle.var_2ae520d6933cda02, (0, 1, 0), 0.1);
    }

    function_3e72c3b0556cc507(var_da55798eb12048a0);

    if(self issupersprinting()) {
      var_3e2762a53e92d60 = 1;
      nearby_ai = sortbydistance(self function_906f4c75be23ff6c(bundle.var_2ae520d6933cda02, bundle.var_a098ee7c9b4c9eff, 65536, 0), self.origin);

      if(!nearby_ai.size) {
        utility::function_32b24db3127bff40(bundle.var_1eab59bbf557ff46, "exit");
      }

      foreach(agent in nearby_ai) {
        if(!function_cdc6ba2733ec6e0e(agent, var_da55798eb12048a0, bundle)) {
          continue;
        }

        function_979058a3af3f844(agent, bundle);
        function_5c2b96e818bdd1fb(agent, bundle);
        function_dfa85d3585daeb31(agent, bundle);
        agent.var_c58c857ad6f00d4c = 1;
        var_da55798eb12048a0.var_1cc0e6d9ba565be9[var_da55798eb12048a0.var_1cc0e6d9ba565be9.size] = agent;

        if(agent.type == "zombie") {
          agent dodamage(bundle.var_2617aba17f609a43, agent.origin, self, self, "MOD_IMPACT", "<explicitweaponnone>", "torso_upper");
          continue;
        }

        if(agent.type == "human") {
          agent dodamage(bundle.var_bb19ce2f5f43aee3, agent.origin, self, self, "MOD_IMPACT", "<explicitweaponnone>", "torso_upper");
        }
      }
    } else if(var_3e2762a53e92d60) {
      var_3e2762a53e92d60 = 0;

      for(i = var_da55798eb12048a0.var_15b6249d440374d6; i < var_da55798eb12048a0.var_1cc0e6d9ba565be9.size; i++) {
        target = var_da55798eb12048a0.var_1cc0e6d9ba565be9[i];

        if(isalive(target)) {
          target.var_cfc1534f0964700c = gettime() + bundle.var_e3cc95f4635b355b;
        }
      }

      var_da55798eb12048a0.var_15b6249d440374d6 = var_da55798eb12048a0.var_1cc0e6d9ba565be9.size;
      utility::function_32b24db3127bff40(bundle.var_1eab59bbf557ff46, "exit");
    }

    wait 0.1;
  }
}

function private function_cdc6ba2733ec6e0e(target, var_da55798eb12048a0, bundle) {
  if(target.var_c58c857ad6f00d4c || arraycontains(var_da55798eb12048a0.var_94ef6a2f469258ec, target)) {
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

  if(!target val::get("damage")) {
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

  if(var_88dc69be3d6222f7 < bundle.var_4057364fc632a931) {
    return false;
  }

  return true;
}

function private function_5c2b96e818bdd1fb(agent, bundle) {
  var_5240505e4d84b785 = bundle.var_105ac08be9f9b9c9;
  var_93732d4d5fac914 = agent namespace_56c17948148b183f::function_93ea8042dfa88681();

  if(var_5240505e4d84b785 && arraycontains(var_5240505e4d84b785, var_93732d4d5fac914)) {
    if(bundle.var_41a68ac6125e08ed) {
      agent utility::callsharedfunc(#"zombie", #"knockdownzombie", self.origin, bundle.var_1397a9f93e2a2aaf);
    }
  }
}

function private function_dfa85d3585daeb31(agent, bundle) {
  var_39711f6f693685e2 = bundle.var_6516b73c3f893132;
  var_93732d4d5fac914 = agent namespace_56c17948148b183f::function_93ea8042dfa88681();

  if(var_39711f6f693685e2 && arraycontains(var_39711f6f693685e2, var_93732d4d5fac914)) {
    stun_duration = bundle.var_51036942be2cccf4;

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
        iprintlnbold("<dev string:x6aa>" + angle);
      }
    }

    wait 0.1;
  }
}

function private function_3e72c3b0556cc507(var_da55798eb12048a0) {
  var_39c56290baa15ba5 = [];

  foreach(target in var_da55798eb12048a0.var_1cc0e6d9ba565be9) {
    var_d129a722a9bd0b76 = 0;

    if(!isalive(target)) {
      var_d129a722a9bd0b76 = 1;
    } else if(target.var_cfc1534f0964700c <= gettime()) {
      var_d129a722a9bd0b76 = 1;
      function_2605535e3313b912(target);
    }

    if(var_d129a722a9bd0b76) {
      var_39c56290baa15ba5[var_39c56290baa15ba5.size] = target;
      var_da55798eb12048a0.var_15b6249d440374d6--;
    }
  }

  foreach(target in var_39c56290baa15ba5) {
    var_da55798eb12048a0.var_1cc0e6d9ba565be9 = arrayremove(var_da55798eb12048a0.var_1cc0e6d9ba565be9, target);
  }
}

function private function_51c2be70ebd50079(var_da55798eb12048a0) {
  foreach(target in var_da55798eb12048a0.var_1cc0e6d9ba565be9) {
    if(isalive(target)) {
      function_2605535e3313b912(target);
    }
  }
}

function private function_2605535e3313b912(target) {
  target.var_cfc1534f0964700c = undefined;
  target.var_c58c857ad6f00d4c = undefined;
}