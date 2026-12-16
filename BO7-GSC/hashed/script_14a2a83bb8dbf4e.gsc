/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14a2a83bb8dbf4e.gsc
*********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\utility\damage_utility;

#namespace namespace_b5d2ce039b50abb3;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"turtle_shell", &init);
}

function init() {
  utility::registersharedfunc(#"turtle_shell", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"turtle_shell", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"turtle_shell"][rarity];
  var_1e09955480a78433 = var_337abaf6a67108d0.var_86f47484db95d343;
  var_8943aa966ced430e = var_337abaf6a67108d0.var_938b511a81cb585a;
  var_dae2a8aaeefe8591 = var_337abaf6a67108d0.var_4b28905ddc354a00;
  var_c30eaddd14c24e43 = var_337abaf6a67108d0.var_bc2582843a9bb4b7;
  var_458d075b87dfb027 = var_337abaf6a67108d0.var_57fea9c60cd5ac83;

  if(!var_1e09955480a78433 || !var_dae2a8aaeefe8591) {
    assertmsg("<dev string:x24>");
    return false;
  }

  self.var_720014aac7df1d8f = var_1e09955480a78433;
  self.var_8877e20519aa467e = var_8943aa966ced430e;
  self.var_5676b9581d93341d = var_dae2a8aaeefe8591;
  self.var_b4fb644c0cba02af = var_c30eaddd14c24e43;
  self.var_e7a90c37d4bbb18b = var_458d075b87dfb027;
  self.var_bba1e16138d312c8 = &function_a20b61757ca681b8;
  self.var_a48163c16d11e1b1 = &function_2a5240e962b4701;

  if(var_8943aa966ced430e) {
    assert(!callback::exists(#"hash_652eb614ba902b3d", &function_b99b228c2297acc5));
    callback::add(#"hash_652eb614ba902b3d", &function_b99b228c2297acc5);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_720014aac7df1d8f = undefined;
  self.var_8877e20519aa467e = undefined;
  self.var_5676b9581d93341d = undefined;
  self.var_b4fb644c0cba02af = undefined;
  self.var_e7a90c37d4bbb18b = undefined;
  self.var_bba1e16138d312c8 = undefined;
  self.var_a48163c16d11e1b1 = undefined;

  if(callback::exists(#"hash_652eb614ba902b3d", &function_b99b228c2297acc5)) {
    callback::remove(#"hash_652eb614ba902b3d", &function_b99b228c2297acc5);
  }
}

function private function_a20b61757ca681b8(damage, attacker, means_of_death, var_13003337d263b816) {
  var_c50767e497c48051 = 0;

  if(isDefined(self) && isDefined(attacker)) {
    var_c50767e497c48051 = damage_utility::function_7c59274be5208560(attacker.angles, self.angles, self.var_5676b9581d93341d);
  }

  self.var_f0888c079d071b01 = var_c50767e497c48051;

  if(!var_c50767e497c48051) {
    return var_13003337d263b816;
  }

  self.var_f79429dae9c2e77 = 1;
  function_17ae330a7014969a();
  return damage;
}

function private function_2a5240e962b4701(var_fc1da214fbf4bea8, attacker, means_of_death) {
  var_c50767e497c48051 = self.var_f0888c079d071b01;
  self.var_f0888c079d071b01 = undefined;

  if(!var_c50767e497c48051) {
    return var_fc1da214fbf4bea8;
  }

  self.var_f79429dae9c2e77 = undefined;
  return var_fc1da214fbf4bea8 * self.var_720014aac7df1d8f;
}

function private function_b99b228c2297acc5(params) {
  var_f804d3d8880c383e = int(ceil(self.armorhealth / level.var_1bfbe247e8d32b1b));

  if(var_f804d3d8880c383e > 0 || !params.vdamagedir) {
    return;
  }

  var_bed5cd1ce6bbb54c = vectortoangles(params.vdamagedir);
  var_c50767e497c48051 = damage_utility::function_7c59274be5208560(var_bed5cd1ce6bbb54c, self.angles, self.var_5676b9581d93341d);

  if(!var_c50767e497c48051) {
    return;
  }

  params.idamage *= self.var_8877e20519aa467e;
  function_17ae330a7014969a();
}

function private function_17ae330a7014969a() {
  scriptable_part = self.var_b4fb644c0cba02af;
  scriptable_state = self.var_e7a90c37d4bbb18b;

  if(scriptable_part && scriptable_state) {
    utility::function_32b24db3127bff40(scriptable_part, scriptable_state);
  }
}