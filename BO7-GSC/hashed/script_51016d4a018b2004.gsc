/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_51016d4a018b2004.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_260c889ecba91719;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"pinata", &init);
}

function init() {
  utility::registersharedfunc(#"pinata", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"pinata", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"pinata", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  callback::add(#"on_ai_killed", &function_27e23881e5a37b5c);
  callback::add(#"player_death", &function_27e23881e5a37b5c);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(!var_337abaf6a67108d0.var_b0a71ae911fa2683) {
    return;
  }

  var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_b0a71ae911fa2683);
  var_2b1f270043cc62d2 = "pinata_fx_" + var_337abaf6a67108d0.skilllevel;
  level._effect[var_2b1f270043cc62d2] = var_79c19d93af41a9e7;
  var_337abaf6a67108d0.var_ae1004439940a1ce = var_2b1f270043cc62d2;
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_52fc1d65b544f92e = {
    #var_3185dcd9edbdefeb: [], #var_626ba3dc8a02e87f: [], #bundle: var_337abaf6a67108d0
  };
  callback::add(#"hash_652eb614ba902b3d", &function_b99b228c2297acc5);
  return true;
}

function private function_27e23881e5a37b5c(params) {
  attacker = params.attacker ?? params.eattacker;
  var_da55798eb12048a0 = attacker.var_52fc1d65b544f92e;
  bundle = var_da55798eb12048a0.bundle;

  if(!bundle.var_54036db539295af1) {
    return;
  }

  current_time = gettime();
  attacker function_df88c526f91fdb9b(current_time, var_da55798eb12048a0, bundle);
  var_cad2d320ad9a7856 = attacker function_704346e2341c0591(var_da55798eb12048a0, bundle);

  if(!utility::percent_chance(var_cad2d320ad9a7856)) {
    return;
  }

  var_e10a5d9db659e6e = attacker function_d4aa017d4de2e57f(bundle);
  launch_velocity = function_ac453aebe68941a(attacker, bundle);
  var_366a13b083936e31 = self.origin + (0, 0, bundle.var_448817cea664e2cb);
  grenade = attacker launchgrenade(var_e10a5d9db659e6e, var_366a13b083936e31, launch_velocity, bundle.var_4446b27c63cdd88f);
  grenade.var_9568f72eeab7cac7 = 1;
  grenade thread function_9396e77bf6d6ce29(attacker, bundle);
  var_25de6e4faa84b094 = grenade getentitynumber();
  var_da55798eb12048a0.var_3185dcd9edbdefeb[var_25de6e4faa84b094] = attacker;
  attacker thread function_c972ef2328f0de01(var_25de6e4faa84b094, var_da55798eb12048a0);
  attacker function_52a274dc849c3712(current_time, var_da55798eb12048a0);
}

function private function_704346e2341c0591(var_da55798eb12048a0, bundle) {
  var_1ef8667ac856779b = int(min(var_da55798eb12048a0.var_626ba3dc8a02e87f.size / bundle.var_ff6e16bac115997d, bundle.var_143735dec3121bc0.size - 1));
  return bundle.var_143735dec3121bc0[var_1ef8667ac856779b].value;
}

function private function_df88c526f91fdb9b(current_time, var_da55798eb12048a0, bundle) {
  var_7e4a8fa5e67bd230 = var_da55798eb12048a0.var_626ba3dc8a02e87f;
  var_9b9e595590be9855 = bundle.var_5560bb44949bd78;
  var_6d766cb6036f1456 = [];

  foreach(time in var_7e4a8fa5e67bd230) {
    if(time + var_9b9e595590be9855 > current_time) {
      var_6d766cb6036f1456[var_6d766cb6036f1456.size] = time;
    }
  }

  var_da55798eb12048a0.var_626ba3dc8a02e87f = var_6d766cb6036f1456;
}

function private function_52a274dc849c3712(current_time, var_da55798eb12048a0) {
  var_da55798eb12048a0.var_626ba3dc8a02e87f[var_da55798eb12048a0.var_626ba3dc8a02e87f.size] = current_time;
}

function private function_9396e77bf6d6ce29(attacker, bundle) {
  self missilehidetrail();
  var_39bad7d3163c003a = utility::getfx(bundle.var_ae1004439940a1ce);
  playFXOnTag(var_39bad7d3163c003a, self, "tag_origin");
  utility::waittill_any("missile_stuck", "missile_bounced", "missile_change_to_dud", "death");

  if(self) {
    stopFXOnTag(var_39bad7d3163c003a, self, "tag_origin");
  }
}

function private function_c972ef2328f0de01(var_25de6e4faa84b094, var_da55798eb12048a0) {
  self endon(#"disconnect");
  utility::waittill_any("explode", "death");
  wait 6.5;

  if(self && isarray(var_da55798eb12048a0.var_3185dcd9edbdefeb)) {
    var_da55798eb12048a0.var_3185dcd9edbdefeb[var_25de6e4faa84b094] = undefined;
  }
}

function private function_ac453aebe68941a(attacker, bundle) {
  var_80442c6ebf08f5ed = randomintrange(bundle.var_611549bea8a4dbea, bundle.var_5584697faaef1cb4);
  var_47a8bf3b386be5a5 = randomint(bundle.var_d93749fd30594a22);
  var_f0920202e435f50 = var_80442c6ebf08f5ed * cos(var_47a8bf3b386be5a5);
  var_d20c3b5cc2c99b09 = var_80442c6ebf08f5ed * sin(var_47a8bf3b386be5a5);
  var_f9be4154203f88a = bundle.var_cdce68aeea1bca93;
  return (var_f0920202e435f50, var_d20c3b5cc2c99b09, var_f9be4154203f88a);
}

function private function_d4aa017d4de2e57f(bundle) {
  var_f7a4ae795e1574b6 = utility::random_weighted_struct(bundle.var_54036db539295af1);
  return var_f7a4ae795e1574b6.ref;
}

function private function_b99b228c2297acc5(params) {
  var_da55798eb12048a0 = params.eattacker.var_52fc1d65b544f92e;
  bundle = var_da55798eb12048a0.bundle;

  if(function_596b5026252708cc(params.einflictor, params.eattacker, params.victim, var_da55798eb12048a0, bundle)) {
    params.idamage *= bundle.var_b508e5925c6c0720;
  }
}

function private function_596b5026252708cc(inflictor, attacker, victim, var_da55798eb12048a0, bundle) {
  if(inflictor.var_9568f72eeab7cac7 && isDefined(bundle.var_b508e5925c6c0720) && attacker == victim) {
    return true;
  }

  if(inflictor.var_a7803e45d8e63517) {
    var_71693eb4c12cd987 = var_da55798eb12048a0.var_3185dcd9edbdefeb[inflictor.var_a7803e45d8e63517];

    if(var_71693eb4c12cd987 && var_71693eb4c12cd987 == victim && isDefined(bundle.var_b508e5925c6c0720) && attacker == victim) {
      return true;
    }
  }

  return false;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_52fc1d65b544f92e = undefined;

  if(callback::exists(#"hash_652eb614ba902b3d", &function_b99b228c2297acc5)) {
    callback::remove(#"hash_652eb614ba902b3d", &function_b99b228c2297acc5);
  }
}