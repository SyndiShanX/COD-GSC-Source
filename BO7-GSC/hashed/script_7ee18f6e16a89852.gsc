/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ee18f6e16a89852.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\supers;

#namespace namespace_e0fcd4769f2d0aca;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"black_hat_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"black_hat_upgrade", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"black_hat_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"black_hat_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"super_black_hat", #"hash_58e6af5b72d0a002", &function_533fc142226d5a53);
  utility::registersharedfunc(#"super_black_hat", #"hash_2a678715a290a1b6", &function_8a2e03b6df26336c);
  utility::registersharedfunc(#"super_black_hat", #"hash_7af2b8cfb2b3a6c", &function_ed67a3e1788dc24d);
  utility::registersharedfunc(#"super_black_hat", #"hash_903dd7726ab06c33", &function_95487bdfd73faca7);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_d05978dc74fc5b97) {
    var_337abaf6a67108d0.var_3ddfb678c2669a8c = squared(var_337abaf6a67108d0.var_d05978dc74fc5b97);
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_c0e1d63907e7c64a = {
    #bundle: var_337abaf6a67108d0
  };

  if(var_337abaf6a67108d0.var_fa2e86d05111ef95) {
    assert(!callback::exists("<dev string:x24>", &function_a642120bcaea8e15));
    callback::add("super_black_hat_success_hack", &function_a642120bcaea8e15);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_fa2e86d05111ef95) {
    assert(callback::exists("<dev string:x24>", &function_a642120bcaea8e15));
    callback::remove("super_black_hat_success_hack", &function_a642120bcaea8e15);
  }

  self.var_c0e1d63907e7c64a = undefined;
}

function private function_533fc142226d5a53() {
  return self.var_c0e1d63907e7c64a.bundle.var_d05978dc74fc5b97;
}

function private function_8a2e03b6df26336c() {
  return self.var_c0e1d63907e7c64a.bundle.var_3ddfb678c2669a8c;
}

function private function_ed67a3e1788dc24d() {
  return self.var_c0e1d63907e7c64a.bundle.var_2f0efcbbcaa92377;
}

function private function_95487bdfd73faca7() {
  return self.var_bcde97a1f15e0648[#"black_hat_upgrade"];
}

function private function_a642120bcaea8e15(params) {
  bundle = self.var_c0e1d63907e7c64a.bundle;
  assert(bundle.var_fa2e86d05111ef95);
  points = bundle.var_fa2e86d05111ef95;
  supers_mp::givesuperpoints(points, undefined, 0);

  if(bundle.var_341969a194d4382f) {
    self playsoundtoplayer(bundle.var_341969a194d4382f, self);
  }
}