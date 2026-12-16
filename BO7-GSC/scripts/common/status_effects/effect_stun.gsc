/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\status_effects\effect_stun.gsc
*********************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\status_effects\status_effects;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_f4f7019540228268;

function private autoexec __init__system__() {
  system::register(#"effect_stun", undefined, undefined, &post_main);
}

function private post_main() {
  utility::registersharedfunc(#"effect_stun", #"stun", &stun);
  utility::registersharedfunc(#"effect_stun", #"stop_stun", &function_cf15e13610c1177);
}

function stun(var_1cedb6873f3abee2, var_7ac040448f8ace66, var_1e4624a03ea41715, var_7359b4d85787367e, var_a64ce253f7d8dcdd, var_749345f344f55b77, var_9f6a9444bcaf41c6 = undefined, cooldown = 0) {
  assert(isstring(var_1cedb6873f3abee2), "<dev string:x24>");
  assert(isnumber(var_7ac040448f8ace66), "<dev string:x45>");

  if(isPlayer(self)) {
    return 0;
  }

  if(isai(self) && !self.aisettings.var_b11b8458c44f3024) {
    return 0;
  }

  effect = status_effects::function_93edde8d0fe48bb6("stun", var_7ac040448f8ace66, var_1cedb6873f3abee2, &function_6a82fbfa5a40ae1f, &function_c0295c3dab1cd68, var_749345f344f55b77, cooldown);
  effect.var_1e4624a03ea41715 = var_1e4624a03ea41715;
  effect.var_7359b4d85787367e = var_7359b4d85787367e;
  effect.var_a64ce253f7d8dcdd = var_a64ce253f7d8dcdd;
  effect.var_749345f344f55b77 = var_749345f344f55b77;
  var_8d68b44d7add0ad5 = status_effects::function_3747671c47b03216(effect);

  if(var_8d68b44d7add0ad5 && isPlayer(var_1e4624a03ea41715) && !isDefined(var_9f6a9444bcaf41c6)) {
    if(!isDefined(var_1cedb6873f3abee2) || !status_effects::function_fa35fc2723e956eb("stun", var_1cedb6873f3abee2)) {
      if(var_749345f344f55b77 == "electrical") {
        var_1e4624a03ea41715 namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"electrocuted");
      } else {
        var_1e4624a03ea41715 namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"stunned");
      }
    }
  }

  return var_8d68b44d7add0ad5;
}

function private function_6a82fbfa5a40ae1f(effect) {
  if(self.type == "zombie") {
    if(utility::issharedfuncdefined(#"zombie", #"stunzombie")) {
      self[[utility::getsharedfunc(#"zombie", #"stunzombie")]](effect.durations, effect.var_7359b4d85787367e, effect.var_a64ce253f7d8dcdd);
    }

    return;
  }

  if(self.type == "human") {
    function_16ba258200f121af(effect);
  }
}

function private function_c0295c3dab1cd68(effect) {}

function function_cf15e13610c1177(var_1cedb6873f3abee2) {
  assert(isstring(var_1cedb6873f3abee2), "<dev string:x24>");

  if(self.status_effects[var_1cedb6873f3abee2].size > 1) {
    return;
  }

  if(self.type == "human") {
    function_e0c23e97fa9268f8(var_1cedb6873f3abee2);
    return;
  }

  if(utility::issharedfuncdefined(#"zombie", #"clearstunzombie")) {
    self[[utility::getsharedfunc(#"zombie", #"clearstunzombie")]]();
  }
}

function function_715dc69554c2d9ed(entity, var_1cedb6873f3abee2) {
  assert(isstring(var_1cedb6873f3abee2), "<dev string:x24>");

  if(!status_effects::function_98e705c3c729bbbc("stun")) {
    return false;
  }

  foreach(var_c6321cb8cd32b6a0 in self.status_effects["stun"]) {
    if(var_1cedb6873f3abee2 == var_c6321cb8cd32b6a0.unique_id && entity === var_c6321cb8cd32b6a0.var_1e4624a03ea41715) {
      return (var_c6321cb8cd32b6a0.var_1e4624a03ea41715 == entity);
    }
  }

  return false;
}

function function_75ca528f26ee06d(entity) {
  var_72c432ad8a90fee4 = 0;

  if(isagent(entity)) {
    if(isDefined(entity.aicategory)) {
      switch (entity.aicategory) {
        case #"hash_84fcf5e68d7230b2":
        case #"hash_8c089e813083e510":
          var_72c432ad8a90fee4 = 1;
          break;
        case #"hash_7b0e2f2ed84f34":
          break;
        default:
          break;
      }
    } else if(entity.aisettings.var_b11b8458c44f3024) {
      var_72c432ad8a90fee4 = 1;
    }
  }

  return var_72c432ad8a90fee4;
}

function private function_e0c23e97fa9268f8(var_1cedb6873f3abee2) {
  self notify(#"stop_stun");

  if(isDefined(self._blackboard)) {
    self._blackboard.shockedendtime = 0;
  }

  self.status_effects[var_1cedb6873f3abee2][0].end_time = 0;
  self.stunendtime = 0;
  utility::function_7c10ea82c1e305b8("stunned", "stunned_off");
}

function private function_16ba258200f121af(effect) {
  if(isDefined(self._blackboard)) {
    firstshock = gettime() > self._blackboard.shockedendtime;

    if(self asmhaspainstate(self.asmname)) {
      if(effect.var_749345f344f55b77 == "electrical") {
        self._blackboard.shockedendtime = gettime() + int(utility::function_4b74c15943231980(effect.durations));
        self._blackboard.var_ba9517cfc0287af8 = gettime();
      } else {
        self.stunendtime = gettime() + int(utility::function_4b74c15943231980(effect.durations));
      }

      if(effect.var_7359b4d85787367e) {
        thread function_ca74d22a62bd2fcd(effect.durations, effect.var_7359b4d85787367e);
      }
    }
  }

  if(firstshock && self asmhaspainstate(self.asmname)) {
    self asmevalpaintransition(self.asmname);
  }

  callback::callback("on_ai_stunned", {
    #duration: effect.durations
  });
}

function private function_ca74d22a62bd2fcd(duration, var_7359b4d85787367e) {
  self notify(#"hash_ee2fb4159fab3ede");
  self endon(#"hash_ee2fb4159fab3ede");

  if(utility::function_7c10ea82c1e305b8("stunned", var_7359b4d85787367e)) {
    self endon(#"death");
    self endon(#"stop_stun");
    wait duration;
    utility::function_7c10ea82c1e305b8("stunned", "stunned_off");
  }
}