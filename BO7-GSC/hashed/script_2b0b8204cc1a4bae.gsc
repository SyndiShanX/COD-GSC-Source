/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2b0b8204cc1a4bae.gsc
**********************************************/

#using script_2b51dca51198db31;
#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_b5d2ce039b50abb3;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"turtle_shell", &init);
}

function init() {
  utility::registersharedfunc(#"turtle_shell", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"turtle_shell", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_86f47484db95d343, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_4b28905ddc354a00, "<dev string:x78>");
  self.var_e8f4843445567749 = {
    #var_2bc7dc430061d0ef: undefined, #bundle: var_337abaf6a67108d0
  };
  self.var_bba1e16138d312c8 = &function_a20b61757ca681b8;
  self.var_a48163c16d11e1b1 = &function_2a5240e962b4701;

  if(var_337abaf6a67108d0.var_938b511a81cb585a) {
    assert(!callback::exists(#"hash_652eb614ba902b3d", &function_b99b228c2297acc5));
    callback::add(#"hash_652eb614ba902b3d", &function_b99b228c2297acc5);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_bba1e16138d312c8 = undefined;
  self.var_a48163c16d11e1b1 = undefined;

  if(callback::exists(#"hash_652eb614ba902b3d", &function_b99b228c2297acc5)) {
    callback::remove(#"hash_652eb614ba902b3d", &function_b99b228c2297acc5);
  }

  self.var_e8f4843445567749 = undefined;
}

function private function_a20b61757ca681b8(damage, attacker, means_of_death, var_13003337d263b816) {
  var_da55798eb12048a0 = self.var_e8f4843445567749;
  bundle = var_da55798eb12048a0.bundle;
  var_c50767e497c48051 = 0;

  if(isDefined(self) && isDefined(attacker)) {
    var_c50767e497c48051 = damage_utility::function_96098e54715671d3(self.origin - attacker.origin, self.angles, bundle.var_4b28905ddc354a00);
  }

  var_da55798eb12048a0.var_2bc7dc430061d0ef = var_c50767e497c48051;

  if(!var_c50767e497c48051) {
    return var_13003337d263b816;
  }

  self.var_f79429dae9c2e77 = 1;
  function_17ae330a7014969a(bundle);
  return damage;
}

function private function_2a5240e962b4701(var_fc1da214fbf4bea8, attacker, means_of_death) {
  var_da55798eb12048a0 = self.var_e8f4843445567749;

  if(!var_da55798eb12048a0) {
    return var_fc1da214fbf4bea8;
  }

  var_c50767e497c48051 = var_da55798eb12048a0.var_2bc7dc430061d0ef;
  var_da55798eb12048a0.var_2bc7dc430061d0ef = undefined;

  if(!var_c50767e497c48051) {
    return var_fc1da214fbf4bea8;
  }

  self.var_f79429dae9c2e77 = undefined;
  return var_fc1da214fbf4bea8 * var_da55798eb12048a0.bundle.var_86f47484db95d343;
}

function private function_b99b228c2297acc5(params) {
  var_f804d3d8880c383e = int(ceil(self.armorhealth / level.var_1bfbe247e8d32b1b));

  if(var_f804d3d8880c383e > 0 || !params.vdamagedir) {
    return;
  }

  bundle = self.var_e8f4843445567749.bundle;
  var_c50767e497c48051 = damage_utility::function_96098e54715671d3(params.vdamagedir, self.angles, bundle.var_4b28905ddc354a00);

  if(!var_c50767e497c48051) {
    return;
  }

  params.idamage *= bundle.var_938b511a81cb585a;
  function_17ae330a7014969a(bundle);
}

function private function_17ae330a7014969a(bundle) {
  scriptable_part = bundle.var_bc2582843a9bb4b7;
  scriptable_state = bundle.var_57fea9c60cd5ac83;

  if(scriptable_part && scriptable_state) {
    utility::function_32b24db3127bff40(scriptable_part, scriptable_state);
  }
}