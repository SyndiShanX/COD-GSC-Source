/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d9bb0728a1dc33f.gsc
**********************************************/

#using scripts\mp\common\perks\zombie\perk_phd_flopper.gsc;
#using script_2fe74ee229c972c3;
#using scripts\common\utility;

#namespace namespace_27e4faf967bb8c1a;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"fall_explosions", &init);
}

function init() {
  utility::registersharedfunc(#"fall_explosions", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"fall_explosions", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"fall_explosions", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_4a40e34370d71ee5) {
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_4a40e34370d71ee5);
    fx_id = "fall_explosions_fx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = var_79c19d93af41a9e7;
    var_337abaf6a67108d0.var_dfc7ed7d602c1080 = fx_id;
  }

  if(var_337abaf6a67108d0.var_5cd81debd9a8aab3) {
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_5cd81debd9a8aab3);
    fx_id = "fall_explosions_trail_fx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = var_79c19d93af41a9e7;
    var_337abaf6a67108d0.var_dec9d15b863cbcfe = fx_id;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_6ef90d137d857d8, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_c0335e8f6abc6405, "<dev string:x63>");
  assert(var_337abaf6a67108d0.var_283a8644f416765e, "<dev string:xa4>");
  params = function_f11d1301982b2e61(var_337abaf6a67108d0);
  thread function_a3cd5d8320837761(params);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_886e071fb51cdf5a");
}

function private function_f11d1301982b2e61(var_337abaf6a67108d0) {
  params = {
    #var_f0eb6a76134372d9: 1, #var_8fa7bfe3e393854f: var_337abaf6a67108d0.var_306d78e2702f28cd, #var_5603a67f23e5e542: var_337abaf6a67108d0.var_3d51f7df722ddcce, #var_656a72993752979f: var_337abaf6a67108d0.var_abfe91c13fd5d8e3, #var_8e8ed638a48f555c: var_337abaf6a67108d0.var_31cfef8286d71640, #var_56222268cad7065f: var_337abaf6a67108d0.var_75b75c4390ae1aa2, #var_b1efbe8423eff7e: var_337abaf6a67108d0.var_1cca6b2497f67bb4, #var_746edbdabdf64773: 1, #var_7eee66147ac9da4f: 1, #var_2f4fcf4e4190c74f: 1, #var_db4ca47bfdadd17c: 1, #var_99dd695670e3f5b3: var_337abaf6a67108d0.var_657bca67c9246e0, #var_b3887e1ce877587e: 0, #var_9337ca1f5997e90f: 1, #var_39ecda32e4c28d46: 1, #var_4f01795ea3050b70: 1, #var_8191cca50e08a247: var_337abaf6a67108d0.var_68c03bc9be25643a, #var_81f2b8482f9b5294: var_337abaf6a67108d0.var_8af6e37ee501550f, #var_8880111ae981c5c2: var_337abaf6a67108d0.var_92f7ef64bd3c6d38, #var_ac24682c4931cf3b: var_337abaf6a67108d0.var_e7732cf1e6e5a808, #var_e212c834d0f0a34e: var_337abaf6a67108d0.var_5b3d474e49e8b7b5, #var_3ee726f82780ea1: var_337abaf6a67108d0.var_283a8644f416765e, #var_3e786258d33d4042: var_337abaf6a67108d0.var_c0335e8f6abc6405, #var_d988de028a0c0c19: var_337abaf6a67108d0.var_6ef90d137d857d8
  };

  if(var_337abaf6a67108d0.var_dfc7ed7d602c1080) {
    params.var_57961d2e1c38e320 = utility::getfx(var_337abaf6a67108d0.var_dfc7ed7d602c1080);
  }

  if(var_337abaf6a67108d0.var_dec9d15b863cbcfe) {
    params.var_8fee2f14e90784df = utility::getfx(var_337abaf6a67108d0.var_dec9d15b863cbcfe);
    params.var_d4011240b855eb2e = var_337abaf6a67108d0.var_e3174a058e365f21;
  }

  return params;
}

function private function_a3cd5d8320837761(params) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_886e071fb51cdf5a");
  childthread perk_phd_flopper::function_fab4f1a891d1f478(params);
}