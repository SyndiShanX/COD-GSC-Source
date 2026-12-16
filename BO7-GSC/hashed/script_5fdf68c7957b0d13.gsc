/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5fdf68c7957b0d13.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using script_30a611dc97bb45c;
#using script_6549c4611bbb9960;
#using script_6dcf9f54cbf3594f;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_1737a6b20b5b89c4;

function autoexec main() {
  utility::registersharedfunc(#"stun", #"hash_6f1d67fc9c0380fd", &function_adaba416dfc16839);
  utility::registersharedfunc(#"stun", #"hash_349a1ff838f53f63", &function_c4c4f539eb76482f);
}

function function_c4c4f539eb76482f(var_5e243bf66254dc2e, target) {
  function_a5bb3ea53a0d1ab(var_5e243bf66254dc2e, [target]);
}

function function_336faa60d5212254(var_5e243bf66254dc2e, potentialtargets) {
  function_a5bb3ea53a0d1ab(var_5e243bf66254dc2e, potentialtargets);
}

function function_f3eb76017907e72f(var_5e243bf66254dc2e) {
  var_794fc2a038c4bc78 = var_5e243bf66254dc2e.var_794fc2a038c4bc78 ?? self.origin;
  potentialtargets = getplayersandaiarrayinradius(var_794fc2a038c4bc78, var_5e243bf66254dc2e.var_e5ce0701eab1c69c);
  function_a5bb3ea53a0d1ab(var_5e243bf66254dc2e, potentialtargets, var_794fc2a038c4bc78);
}

function function_adaba416dfc16839(var_5e243bf66254dc2e) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_a4d3230c75ae013c = [];
  potentialplayertargets = [];

  if(var_5e243bf66254dc2e.var_151ed9464ec398ca && var_5e243bf66254dc2e.var_595de568155e6bbf) {
    alltargets = utility::function_f754506ecfae9afb(self.origin, var_5e243bf66254dc2e.var_151ed9464ec398ca, undefined, var_5e243bf66254dc2e.var_595de568155e6bbf, 1);

    foreach(target in alltargets) {
      if(!isPlayer(target)) {
        var_a4d3230c75ae013c[var_a4d3230c75ae013c.size] = target;
      }
    }
  }

  if(var_5e243bf66254dc2e.var_2574d45002fd6e91 && var_5e243bf66254dc2e.var_3a79d2bad66cb960) {
    alltargets = utility::function_f754506ecfae9afb(self.origin, var_5e243bf66254dc2e.var_2574d45002fd6e91, undefined, var_5e243bf66254dc2e.var_3a79d2bad66cb960, 1);

    foreach(target in alltargets) {
      if(isPlayer(target)) {
        potentialplayertargets[potentialplayertargets.size] = target;
      }
    }
  }

  potentialtargets = arraycombine(var_a4d3230c75ae013c, potentialplayertargets);
  ignorelist = arraycopy(potentialtargets);
  ignorelist[ignorelist.size] = self;

  if(var_5e243bf66254dc2e.knockbackenemies) {
    function_6f298e815daac60e(var_5e243bf66254dc2e, potentialtargets);
  }

  if(var_5e243bf66254dc2e.stunenemies) {
    if(var_5e243bf66254dc2e.var_996156cbbcea8faa) {
      visibletargets = [];

      foreach(ent in potentialtargets) {
        canseetarget = trace::ray_trace_passed(self getEye(), ent.origin, ignorelist);

        if(ent != self && canseetarget) {
          if(!isDefined(visibletargets)) {
            visibletargets = [];
          }

          visibletargets[visibletargets.size] = ent;
        }
      }

      potentialtargets = visibletargets;
    }

    function_a5bb3ea53a0d1ab(var_5e243bf66254dc2e, potentialtargets, self.origin);
  }
}

function cancel_stun() {
  if(!self.var_cc997278e6e6e01) {
    return;
  }

  if(self.type == "zombie") {
    utility::callsharedfunc(#"zombie", #"clearstunzombie");
  }

  self notify(#"cancel_stun");
}

function private function_a5bb3ea53a0d1ab(var_5e243bf66254dc2e, potentialtargets, var_794fc2a038c4bc78) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!isDefined(potentialtargets)) {
    return;
  }

  if(!isDefined(var_794fc2a038c4bc78)) {
    var_794fc2a038c4bc78 = var_5e243bf66254dc2e.var_794fc2a038c4bc78 ?? self.origin;
  }

  if(!isDefined(level.stun_system_throttle)) {
    level.stun_system_throttle = throttle::throttle_initialize("stun_system_throttle", getdvarint(@ "hash_2087029a5b1b22b7", 1), level.framedurationseconds);
  }

  if(var_5e243bf66254dc2e.debug) {
    var_f8d5b6e4947f516 = 5;

    if(var_5e243bf66254dc2e.var_151ed9464ec398ca) {
      level thread debug::drawsphere(var_794fc2a038c4bc78, var_5e243bf66254dc2e.var_151ed9464ec398ca, var_f8d5b6e4947f516, (1, 0, 0));
      print3d(var_794fc2a038c4bc78, "<dev string:x24>", (1, 0, 0), 1, 1, int(var_f8d5b6e4947f516 / level.framedurationseconds));
    }

    if(var_5e243bf66254dc2e.var_2574d45002fd6e91) {
      level thread debug::drawsphere(var_794fc2a038c4bc78, var_5e243bf66254dc2e.var_2574d45002fd6e91, var_f8d5b6e4947f516, (0, 0, 1));
      print3d(var_794fc2a038c4bc78 + (0, 0, 10), "<dev string:x27>", (0, 0, 1), 1, 1, int(var_f8d5b6e4947f516 / level.framedurationseconds));
    }
  }

  sortedtargets = sortbydistance(potentialtargets, var_794fc2a038c4bc78);

  foreach(ent in sortedtargets) {
    if(!isalive(ent) || ent.team == self.team || ent is_in_vehicle()) {
      continue;
    }

    source = var_5e243bf66254dc2e.source;
    assert(source, "<dev string:x2e>");

    if(!isDefined(ent.var_cc997278e6e6e01)) {
      ent.var_cc997278e6e6e01 = [];
    }

    ent.var_cc997278e6e6e01[source] = 1;
    stunduration = 0;

    if(ent.type == "zombie") {
      ent utility::callsharedfunc(#"zombie", #"stunzombie", var_5e243bf66254dc2e.aistunduration, "stunned_on");
      stunduration = var_5e243bf66254dc2e.aistunduration;
    } else if(ent.subclass == "dawg" || ent.dawg) {
      dawg = ent.dawg ?? ent;

      if("inactive" == dawg.mode) {
        continue;
      }

      hackeffect = {
        #hackduration: var_5e243bf66254dc2e.aistunduration * 1000, #var_bdd964bba0312052: 1
      };
      dawg dawg_mp::dawg_hack(hackeffect, self);
    } else if(isagent(ent)) {
      if(isDefined(ent.callbacks[#"stun"]) || isDefined(level.callbacks[#"stun"])) {
        ent callback::callback(#"stun", {
          #var_c27a2418f1d8f32d: var_5e243bf66254dc2e.var_c27a2418f1d8f32d, #duration: var_5e243bf66254dc2e.aistunduration
        });
      } else {
        ent notify(#"flashbang", ent.origin, 1, undefined, self, self.team, var_5e243bf66254dc2e.aistunduration);
      }

      stunduration = var_5e243bf66254dc2e.aistunduration;

      if(var_5e243bf66254dc2e.var_d77e705f0ccb6392) {
        namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_5e243bf66254dc2e.var_d77e705f0ccb6392);
      }
    } else if(ent.classname == "player") {
      var_b6512b7c5e2e881 = var_5e243bf66254dc2e.var_b46f2cd1d2ce3065 ?? % "bomb_stun_mp";
      ent thread shellshock_utility_cpmp::_shellshock(var_b6512b7c5e2e881, #"stun", var_5e243bf66254dc2e.playersstunduration);
      stunduration = var_5e243bf66254dc2e.playersstunduration;

      if(var_5e243bf66254dc2e.var_eed7703e78988f29) {
        namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(var_5e243bf66254dc2e.var_eed7703e78988f29);
      }
    }

    throttle::throttle_wait_in_queue(level.stun_system_throttle, self);
    ent thread function_d738299157923d28(stunduration, source);
  }
}

function private is_in_vehicle() {
  if(isPlayer(self)) {
    return vehicle::is_in_vehicle();
  } else if(isagent(self)) {
    return self._blackboard.invehicle;
  }

  return 0;
}

function private function_d738299157923d28(duration, source) {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  utility::waittill_notify_or_timeout("cancel_stun", duration);

  if(!isDefined(self)) {
    return;
  }

  if(self.var_cc997278e6e6e01) {
    self.var_cc997278e6e6e01[source] = undefined;
  }
}

function private function_6f298e815daac60e(var_5e243bf66254dc2e, potentialtargets) {
  if(!isDefined(potentialtargets)) {
    return;
  }

  foreach(ent in potentialtargets) {
    if(!isalive(ent) || ent.team == self.team) {
      continue;
    }

    if(ent.type == "zombie" && ent function_4de5a741f5baa1c4(var_5e243bf66254dc2e.var_318512672428e90f)) {
      ent utility::callsharedfunc(#"zombie", #"knockdownzombie", self.origin, var_5e243bf66254dc2e.var_b347a841e826d76b);
      continue;
    }

    if(ent.classname == "player") {
      ent knockback(function_66e524a192b0217a(ent), var_5e243bf66254dc2e.var_f01f8e2076f48d47);
    }
  }
}

function private function_4de5a741f5baa1c4(var_4bdaa0ce0e924a5a) {
  if(isDefined(var_4bdaa0ce0e924a5a)) {
    tiernumber = namespace_56c17948148b183f::function_93ea8042dfa88681();
    return (var_4bdaa0ce0e924a5a >= tiernumber);
  }

  return true;
}

function private function_66e524a192b0217a(ent) {
  var_f33f8b9259fbb7e9 = ent.origin - self.origin;
  var_f33f8b9259fbb7e9 = vectorNormalize(var_f33f8b9259fbb7e9);
  return var_f33f8b9259fbb7e9;
}