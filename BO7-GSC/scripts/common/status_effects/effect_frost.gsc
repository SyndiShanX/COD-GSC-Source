/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\status_effects\effect_frost.gsc
**********************************************************/

#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;

#namespace namespace_a9e1f27764c8fdfa;

function frost(var_c0a699811266b2e3, var_f170a3c818b65973, endcallback) {
  assert(isstring(var_c0a699811266b2e3), "<dev string:x24>");
  assert(isnumber(var_f170a3c818b65973), "<dev string:x41>");

  if(isscriptedai(self)) {
    return 0;
  }

  effect = status_effects::function_93edde8d0fe48bb6("frost", -2, var_c0a699811266b2e3, &function_86f10f8782a74d9f, &function_e7a3d4f54deaeefa, "cold");
  effect.var_f170a3c818b65973 = var_f170a3c818b65973;
  effect.var_ec9eab1b0cf732fb = endcallback;
  return status_effects::function_3747671c47b03216(effect);
}

function private function_86f10f8782a74d9f(effect) {
  var_ec5dc28f09d7fdcc = undefined;

  foreach(effect in self.status_effects["frost"]) {
    if(!isDefined(var_ec5dc28f09d7fdcc) || effect.var_f170a3c818b65973 < var_ec5dc28f09d7fdcc.var_f170a3c818b65973) {
      var_ec5dc28f09d7fdcc = effect;
    }
  }

  if(isDefined(var_ec5dc28f09d7fdcc) && var_ec5dc28f09d7fdcc.var_f170a3c818b65973 < 1) {
    utility::callsharedfunc(#"weapons", #"hash_4ccf3b3fcf5ae366", var_ec5dc28f09d7fdcc.unique_id, var_ec5dc28f09d7fdcc.var_f170a3c818b65973);
    utility::callsharedfunc(#"weapons", #"updatemovespeedscale");
  }

  utility::function_32b24db3127bff40("frost_fx", "frost_on");
}

function private function_e7a3d4f54deaeefa(effect) {
  if(!(isDefined(self) && isDefined(self.status_effects) && isDefined(effect))) {
    return;
  }

  utility::callsharedfunc(#"weapons", #"hash_4ccf3b3fcf5ae366", effect.unique_id, 1);
  var_e832c152ed9fd7f6 = 1;
  var_31a11a986c47385a = undefined;

  foreach(var_c6321cb8cd32b6a0 in self.status_effects["frost"]) {
    if(var_c6321cb8cd32b6a0.var_f170a3c818b65973 < var_e832c152ed9fd7f6) {
      var_e832c152ed9fd7f6 = var_c6321cb8cd32b6a0.var_f170a3c818b65973;
      var_31a11a986c47385a = var_c6321cb8cd32b6a0.unique_id;
    }
  }

  if(var_31a11a986c47385a) {
    utility::callsharedfunc(#"weapons", #"hash_4ccf3b3fcf5ae366", var_31a11a986c47385a, var_e832c152ed9fd7f6);
  }

  utility::callsharedfunc(#"weapons", #"updatemovespeedscale");

  if(isDefined(effect.var_ec9eab1b0cf732fb)) {
    self[[effect.var_ec9eab1b0cf732fb]]();
  }

  if(!function_6a60f3f46de4255e()) {
    utility::function_7c10ea82c1e305b8("frost_fx", "frost_off");
  }
}

function function_469529075965d8a7(var_c0a699811266b2e3) {
  assert(isstring(var_c0a699811266b2e3), "<dev string:x24>");

  if(!(isDefined(self) && isDefined(self.status_effects))) {
    return;
  }

  if(!isarray(self.status_effects["frost"])) {
    return;
  }

  foreach(var_c6321cb8cd32b6a0 in self.status_effects["frost"]) {
    if(var_c0a699811266b2e3 == var_c6321cb8cd32b6a0.unique_id) {
      var_c6321cb8cd32b6a0.var_efcde2142240af7 = 1;
    }
  }
}

function function_7311a7c4f85f279f() {
  if(!(isDefined(self) && isDefined(self.status_effects))) {
    return;
  }

  if(!isarray(self.status_effects["frost"])) {
    return;
  }

  foreach(var_c6321cb8cd32b6a0 in self.status_effects["frost"]) {
    var_c6321cb8cd32b6a0.end_time = -1;
  }
}

function function_6a60f3f46de4255e() {
  return status_effects::function_98e705c3c729bbbc("frost");
}

function function_e660dbd24b5533f(var_c0a699811266b2e3) {
  assert(isstring(var_c0a699811266b2e3), "<dev string:x24>");

  if(!status_effects::function_98e705c3c729bbbc("frost")) {
    return false;
  }

  foreach(var_c6321cb8cd32b6a0 in self.status_effects["frost"]) {
    if(var_c0a699811266b2e3 == var_c6321cb8cd32b6a0.unique_id) {
      return true;
    }
  }

  return false;
}