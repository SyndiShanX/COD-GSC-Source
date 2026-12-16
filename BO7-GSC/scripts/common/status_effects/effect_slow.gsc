/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\status_effects\effect_slow.gsc
*********************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;
#using scripts\common\values;

#namespace effect_slow;

function slow(var_40668aa4c0a87533, var_37363d52762f695e, var_7ac040448f8ace66, var_1e4624a03ea41715, endcallback, var_35e9f0e661545a34, var_749345f344f55b77, payload, cooldowns) {
  assert(isstring(var_40668aa4c0a87533), "<dev string:x24>");
  assert(isnumber(var_37363d52762f695e), "<dev string:x45>");
  assert(isnumber(var_7ac040448f8ace66), "<dev string:x64>");

  if(isai(self) && !function_64adf2cc9d3408ad(var_35e9f0e661545a34)) {
    return 0;
  }

  if(!status_effects::function_98e705c3c729bbbc("slow")) {
    self.var_e105f3af9b5e5e9b = asm::asm_getmoveplaybackrate();
  }

  effect = status_effects::function_93edde8d0fe48bb6("slow", var_7ac040448f8ace66, var_40668aa4c0a87533, &function_f6e0bafa05a4dbb2, &function_b2a0a6c2de8bd645, var_749345f344f55b77, cooldowns);
  effect.var_1e4624a03ea41715 = var_1e4624a03ea41715;
  effect.rate = var_37363d52762f695e;
  effect.var_ec9eab1b0cf732fb = endcallback;
  effect.payload = payload;

  if(isai(self) && isPlayer(var_1e4624a03ea41715) && var_749345f344f55b77 == "cold") {
    if(!isDefined(var_40668aa4c0a87533) || !status_effects::function_fa35fc2723e956eb("slow", var_40668aa4c0a87533)) {
      var_1e4624a03ea41715 namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"frozen");
    }
  }

  return status_effects::function_3747671c47b03216(effect);
}

function function_64adf2cc9d3408ad(var_35e9f0e661545a34) {
  return isai(self) && (var_35e9f0e661545a34 || isDefined(self.aisettings) && self.aisettings.var_3dae55586fee0a61) && !val::get("disallow_slow") && !asm_bb::bb_isanimScripted() && !ai::function_4dfef669cb588e3f(self) && !self.is_traversing;
}

function private function_f6e0bafa05a4dbb2(effect) {
  n_time = gettime();
  var_3d46d3ed2467e8d8 = undefined;
  var_77dc4b9513d669d7 = undefined;

  foreach(effect in self.status_effects["slow"]) {
    if(!isDefined(var_77dc4b9513d669d7) || effect.rate < var_77dc4b9513d669d7.rate) {
      var_77dc4b9513d669d7 = effect;
    }

    if(effect.end_time > 0 && (!isDefined(var_3d46d3ed2467e8d8) || effect.end_time < var_3d46d3ed2467e8d8)) {
      var_3d46d3ed2467e8d8 = effect.end_time;
    }
  }

  if(isai(self) && namespace_659599414270bd0a::function_6a07eec097405176()) {
    self.var_214fa57be3687ca6 = 1;
    namespace_659599414270bd0a::function_80623a2279a4d888();
  }

  if(isDefined(var_77dc4b9513d669d7) && n_time < var_3d46d3ed2467e8d8) {
    if(isai(self)) {
      function_abcd722e23b31c8c(var_77dc4b9513d669d7.rate);
      callback::callback("on_ai_slowed", {
        #rate: var_77dc4b9513d669d7.rate
      });
      return;
    }

    if(isPlayer(self)) {
      if(!namespace_9d8e359c3b1041e5::function_698ebbcc057b168f("genericEffectSlowMod")) {
        namespace_9d8e359c3b1041e5::function_3533667d928bc2cf("genericEffectSlowMod", var_77dc4b9513d669d7.rate);
      }

      utility::callsharedfunc(#"weapons", #"hash_4ccf3b3fcf5ae366", "genericEffectSlowMod", var_77dc4b9513d669d7.rate);
      namespace_9d8e359c3b1041e5::function_f44fe9161043ae23();
    }
  }
}

function private function_b2a0a6c2de8bd645(effect) {
  if(!(isDefined(self) && isDefined(self.status_effects) && isDefined(effect))) {
    return;
  }

  current_time = gettime();
  var_46c52fe4b84fc183 = self.var_e105f3af9b5e5e9b ?? 1;
  self.var_e105f3af9b5e5e9b = undefined;

  foreach(var_c6321cb8cd32b6a0 in self.status_effects["slow"]) {
    if(effect.unique_id == var_c6321cb8cd32b6a0.unique_id) {
      return;
    }

    if(var_c6321cb8cd32b6a0.rate < var_46c52fe4b84fc183 && var_c6321cb8cd32b6a0.end_time > current_time) {
      var_46c52fe4b84fc183 = var_c6321cb8cd32b6a0.rate;
    }
  }

  if(isai(self)) {
    function_abcd722e23b31c8c(var_46c52fe4b84fc183);
    callback::callback("on_ai_slowed_end", {
      #rate: var_46c52fe4b84fc183
    });

    if(self.var_214fa57be3687ca6) {
      self.var_214fa57be3687ca6 = undefined;
      namespace_659599414270bd0a::function_341313cbbc642e59();
    }
  } else if(isPlayer(self)) {
    if(namespace_9d8e359c3b1041e5::function_698ebbcc057b168f("genericEffectSlowMod")) {
      namespace_9d8e359c3b1041e5::function_e1ac55197494863e("genericEffectSlowMod");

      if(var_46c52fe4b84fc183 != 1) {
        namespace_9d8e359c3b1041e5::function_3533667d928bc2cf("genericEffectSlowMod", var_46c52fe4b84fc183);
      }
    }

    utility::callsharedfunc(#"weapons", #"hash_4ccf3b3fcf5ae366", "genericEffectSlowMod", var_46c52fe4b84fc183);
    namespace_9d8e359c3b1041e5::function_f44fe9161043ae23();
  }

  if(isDefined(effect.var_ec9eab1b0cf732fb)) {
    self[[effect.var_ec9eab1b0cf732fb]](effect.payload);
  }
}

function private function_abcd722e23b31c8c(var_22aa33c493909a2b) {
  if(!isagent(self)) {
    return;
  }

  if(asm::function_27be172b46a89235() == var_22aa33c493909a2b) {
    return;
  }

  asm::function_d82cb83c9c260d49(var_22aa33c493909a2b);

  if(!self.var_71690721303970f4 && gettime() > self.birthtime) {
    asm::function_24133a663bba593c();
  }
}

function function_80a4bd13b5ba303a(var_40668aa4c0a87533) {
  assert(isstring(var_40668aa4c0a87533), "<dev string:x24>");

  if(!(isDefined(self) && isDefined(self.status_effects))) {
    return;
  }

  if(!isarray(self.status_effects["slow"])) {
    return;
  }

  foreach(var_c6321cb8cd32b6a0 in self.status_effects["slow"]) {
    if(var_40668aa4c0a87533 == var_c6321cb8cd32b6a0.unique_id) {
      var_c6321cb8cd32b6a0.end_time = -1;
    }
  }
}

function function_81378d17df472373() {
  if(!(isDefined(self) && isDefined(self.status_effects))) {
    return;
  }

  if(!isarray(self.status_effects["slow"])) {
    return;
  }

  foreach(var_c6321cb8cd32b6a0 in self.status_effects["slow"]) {
    var_c6321cb8cd32b6a0.end_time = -1;
  }
}

function function_6fab6266b5f636c3(effect_id, var_c497c441f40d363a) {
  if(effect_id) {
    return status_effects::function_fa35fc2723e956eb("slow", effect_id, var_c497c441f40d363a);
  }

  return status_effects::function_98e705c3c729bbbc("slow", var_c497c441f40d363a);
}

function function_c1be3c9f2d0b92d2(var_40668aa4c0a87533) {
  assert(isstring(var_40668aa4c0a87533), "<dev string:x24>");

  if(!status_effects::function_98e705c3c729bbbc("slow")) {
    return false;
  }

  foreach(var_c6321cb8cd32b6a0 in self.status_effects["slow"]) {
    if(var_40668aa4c0a87533 == var_c6321cb8cd32b6a0.unique_id) {
      return true;
    }
  }

  return false;
}

function function_e91f0595ade60e84(var_1e4624a03ea41715, var_40668aa4c0a87533) {
  assert(isstring(var_40668aa4c0a87533), "<dev string:x24>");

  if(!status_effects::function_98e705c3c729bbbc("slow")) {
    return false;
  }

  foreach(var_c6321cb8cd32b6a0 in self.status_effects["slow"]) {
    if(var_40668aa4c0a87533 == var_c6321cb8cd32b6a0.unique_id && var_1e4624a03ea41715 == var_c6321cb8cd32b6a0.var_1e4624a03ea41715) {
      return true;
    }
  }

  return false;
}