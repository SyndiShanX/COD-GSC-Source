/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6036f2305ff72eb5.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_5fdf68c7957b0d13;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_cf8fd9db84928439;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"flame_blast_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"flame_blast_upgrade", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"flame_blast_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"flame_blast_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"flame_blast_upgrade", #"hash_64e64b094ad00886", &function_6b5e652b3723897);
  utility::registersharedfunc(#"flame_blast_upgrade", #"hash_4bed473d5147db4d", &function_547d04540d5b3e76);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_a97cc56727123d15) {
    fx_id = "flame_blast_upgrade_stun_vfx" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = loadfxasset(var_337abaf6a67108d0.var_a97cc56727123d15);
    var_337abaf6a67108d0.var_c20bf8777741be70 = fx_id;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_364df38409e63865) {
    assert(var_337abaf6a67108d0.var_4ab2714b61d3d9b3, "<dev string:x24>");
    assert(var_337abaf6a67108d0.var_85e87f302d2fd762, "<dev string:x80>");
    assert(var_337abaf6a67108d0.var_a3ed6f915e5067c4, "<dev string:xdc>");
  }

  self.var_956e5cc6c1524223 = {
    #bundle: var_337abaf6a67108d0
  };

  if(var_337abaf6a67108d0.var_feae510b6bef852c) {
    assert(var_337abaf6a67108d0.var_d739f4eb9b46abe5, "<dev string:x136>");
    assert(var_337abaf6a67108d0.var_dfb7cf6a7ba38d43, "<dev string:x185>");
    assert(var_337abaf6a67108d0.var_a97cc56727123d15, "<dev string:x1d6>");
    assert(!callback::exists(#"hash_327a67cb6dd97f77", &function_ee43e7bfcf231268));
    callback::add(#"hash_327a67cb6dd97f77", &function_ee43e7bfcf231268);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_feae510b6bef852c) {
    assert(callback::exists(#"hash_327a67cb6dd97f77", &function_ee43e7bfcf231268));
    callback::remove(#"hash_327a67cb6dd97f77", &function_ee43e7bfcf231268);
  }

  self.var_956e5cc6c1524223 = undefined;
}

function private function_ee43e7bfcf231268(params) {
  bundle = self.var_956e5cc6c1524223.bundle;
  var_e3aa705aa59671ab = {
    #var_794fc2a038c4bc78: self.origin, #var_c27a2418f1d8f32d: 1, #playersstunduration: bundle.var_dfb7cf6a7ba38d43, #aistunduration: bundle.var_dfb7cf6a7ba38d43, #var_e5ce0701eab1c69c: bundle.var_d739f4eb9b46abe5, #source: #"flame_blast_upgrade"
  };

  if(bundle.var_c20bf8777741be70) {
    playFX(utility::getfx(bundle.var_c20bf8777741be70), self.origin);
  }

  thread namespace_1737a6b20b5b89c4::function_f3eb76017907e72f(var_e3aa705aa59671ab);
}

function private function_6b5e652b3723897() {
  return self.var_956e5cc6c1524223.bundle.var_8000ee4890a0ac94;
}

function private function_547d04540d5b3e76() {
  bundle = self.var_956e5cc6c1524223.bundle;

  if(!bundle.var_364df38409e63865) {
    return;
  }

  return {
    #tick: bundle.var_a3ed6f915e5067c4, #height: bundle.var_85e87f302d2fd762, #radius: bundle.var_4ab2714b61d3d9b3
  };
}