/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_100e0959447585e4.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_260c889ecba91719;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"pinata", &init);
}

function init() {
  utility::registersharedfunc(#"pinata", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"pinata", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  callback::add(#"on_ai_killed", &function_27e23881e5a37b5c);
  callback::add(#"player_death", &function_27e23881e5a37b5c);
  function_dae30526b3926999();
}

function private function_dae30526b3926999() {
  var_7c34069d474e21b9 = level.var_5ff959d4abc65644[#"pinata"];

  foreach(rarity, var_337abaf6a67108d0 in var_7c34069d474e21b9) {
    if(!var_337abaf6a67108d0.var_b0a71ae911fa2683) {
      continue;
    }

    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_b0a71ae911fa2683);
    var_2b1f270043cc62d2 = "pinata_fx_" + rarity;
    level._effect[var_2b1f270043cc62d2] = var_79c19d93af41a9e7;
  }
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"pinata"][rarity];
  self.var_f5dbfcf71228454f = var_337abaf6a67108d0.var_54036db539295af1;
  self.var_cd419702743547c9 = var_337abaf6a67108d0.var_448817cea664e2cb;
  self.var_744e74f5115f6f4e = var_337abaf6a67108d0.var_4446b27c63cdd88f;
  self.var_29e7a06c60eeb28c = var_337abaf6a67108d0.var_611549bea8a4dbea;
  self.var_b229f6d2afb273e6 = var_337abaf6a67108d0.var_5584697faaef1cb4;
  self.var_d9eb724d549f7c9c = var_337abaf6a67108d0.var_d93749fd30594a22;
  self.var_4853b2e94d2ad4ca = var_337abaf6a67108d0.var_143735dec3121bc0;
  self.var_709b6036725c6e5 = var_337abaf6a67108d0.var_cdce68aeea1bca93;
  self.var_70ddbb0f91127d9b = var_337abaf6a67108d0.var_b508e5925c6c0720;
  self.var_e418f360e97b664b = var_337abaf6a67108d0.var_ff6e16bac115997d;
  self.var_c7c1f51c9973c5e1 = var_337abaf6a67108d0.var_5560bb44949bd78;
  self.var_4f788a67d84b1501 = "pinata_fx_" + rarity;
  self.var_f7e6cb95f640e3e3 = [];
  self.var_490553bb75873bc = [];
  callback::add(#"hash_652eb614ba902b3d", &function_b99b228c2297acc5);
  return true;
}

function private function_27e23881e5a37b5c(params) {
  attacker = params.attacker ?? params.eattacker;

  if(!attacker.var_f5dbfcf71228454f) {
    return;
  }

  current_time = gettime();
  attacker function_df88c526f91fdb9b(current_time);
  var_cad2d320ad9a7856 = attacker function_704346e2341c0591();

  if(!utility::percent_chance(var_cad2d320ad9a7856)) {
    return;
  }

  var_e10a5d9db659e6e = attacker function_d4aa017d4de2e57f();
  launch_velocity = function_ac453aebe68941a(attacker);
  var_366a13b083936e31 = self.origin + (0, 0, attacker.var_cd419702743547c9);
  grenade = attacker launchgrenade(var_e10a5d9db659e6e, var_366a13b083936e31, launch_velocity, attacker.var_744e74f5115f6f4e);
  grenade.var_9568f72eeab7cac7 = 1;
  grenade thread function_9396e77bf6d6ce29(attacker);
  var_25de6e4faa84b094 = grenade getentitynumber();
  attacker.var_490553bb75873bc[var_25de6e4faa84b094] = attacker;
  attacker thread function_c972ef2328f0de01(var_25de6e4faa84b094);
  attacker function_52a274dc849c3712(current_time);
}

function private function_704346e2341c0591() {
  var_1ef8667ac856779b = int(min(self.var_f7e6cb95f640e3e3.size / self.var_e418f360e97b664b, self.var_4853b2e94d2ad4ca.size - 1));
  return self.var_4853b2e94d2ad4ca[var_1ef8667ac856779b].value;
}

function private function_df88c526f91fdb9b(current_time) {
  var_7e4a8fa5e67bd230 = self.var_f7e6cb95f640e3e3;
  var_9b9e595590be9855 = self.var_c7c1f51c9973c5e1;
  var_6d766cb6036f1456 = [];

  foreach(time in var_7e4a8fa5e67bd230) {
    if(time + var_9b9e595590be9855 > current_time) {
      var_6d766cb6036f1456[var_6d766cb6036f1456.size] = time;
    }
  }

  self.var_f7e6cb95f640e3e3 = var_6d766cb6036f1456;
}

function private function_52a274dc849c3712(current_time) {
  self.var_f7e6cb95f640e3e3[self.var_f7e6cb95f640e3e3.size] = current_time;
}

function private function_9396e77bf6d6ce29(attacker) {
  self missilehidetrail();
  var_39bad7d3163c003a = utility::getfx(attacker.var_4f788a67d84b1501);
  playFXOnTag(var_39bad7d3163c003a, self, "tag_origin");
  utility::waittill_any("missile_stuck", "missile_bounced", "missile_change_to_dud", "death");

  if(self) {
    stopFXOnTag(var_39bad7d3163c003a, self, "tag_origin");
  }
}

function private function_c972ef2328f0de01(var_25de6e4faa84b094) {
  self endon(#"disconnect");
  utility::waittill_any("explode", "death");
  wait 6.5;

  if(self && isarray(self.var_490553bb75873bc)) {
    self.var_490553bb75873bc[var_25de6e4faa84b094] = undefined;
  }
}

function private function_ac453aebe68941a(attacker) {
  var_80442c6ebf08f5ed = randomintrange(attacker.var_29e7a06c60eeb28c, attacker.var_b229f6d2afb273e6);
  var_47a8bf3b386be5a5 = randomint(attacker.var_d9eb724d549f7c9c);
  var_f0920202e435f50 = var_80442c6ebf08f5ed * cos(var_47a8bf3b386be5a5);
  var_d20c3b5cc2c99b09 = var_80442c6ebf08f5ed * sin(var_47a8bf3b386be5a5);
  var_f9be4154203f88a = attacker.var_709b6036725c6e5;
  return (var_f0920202e435f50, var_d20c3b5cc2c99b09, var_f9be4154203f88a);
}

function private function_d4aa017d4de2e57f() {
  var_f7a4ae795e1574b6 = utility::random_weighted_struct(self.var_f5dbfcf71228454f);
  return var_f7a4ae795e1574b6.ref;
}

function private function_b99b228c2297acc5(params) {
  if(function_596b5026252708cc(params.einflictor, params.eattacker, params.victim)) {
    params.idamage *= params.eattacker.var_70ddbb0f91127d9b;
  }
}

function private function_596b5026252708cc(inflictor, attacker, victim) {
  if(inflictor.var_9568f72eeab7cac7 && isDefined(victim.var_70ddbb0f91127d9b) && attacker == victim) {
    return true;
  }

  if(inflictor.var_a7803e45d8e63517) {
    var_71693eb4c12cd987 = victim.var_490553bb75873bc[inflictor.var_a7803e45d8e63517];

    if(var_71693eb4c12cd987 && var_71693eb4c12cd987 == victim && isDefined(victim.var_70ddbb0f91127d9b) && attacker == victim) {
      return true;
    }
  }

  return false;
}

function private function_c51f1692ecb73bfe() {
  self.var_f5dbfcf71228454f = undefined;
  self.var_cd419702743547c9 = undefined;
  self.var_744e74f5115f6f4e = undefined;
  self.var_29e7a06c60eeb28c = undefined;
  self.var_b229f6d2afb273e6 = undefined;
  self.var_d9eb724d549f7c9c = undefined;
  self.var_4853b2e94d2ad4ca = undefined;
  self.var_709b6036725c6e5 = undefined;
  self.var_70ddbb0f91127d9b = undefined;
  self.var_e418f360e97b664b = undefined;
  self.var_c7c1f51c9973c5e1 = undefined;
  self.var_f7e6cb95f640e3e3 = undefined;
  self.var_4f788a67d84b1501 = undefined;
  self.var_490553bb75873bc = undefined;

  if(callback::exists(#"hash_652eb614ba902b3d", &function_b99b228c2297acc5)) {
    callback::remove(#"hash_652eb614ba902b3d", &function_b99b228c2297acc5);
  }
}