/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7cdaf9b241627ed9.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using script_5fdf68c7957b0d13;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_ce1a969b669c784b;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"aether_blade_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"aether_blade_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"aether_blade_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_5347e1a5d66e5af5 || var_337abaf6a67108d0.var_988bad629ca9743) {
    self.var_d349c25989a310b9 = {
      #bundle: var_337abaf6a67108d0
    };
    assert(!callback::exists(#"hash_ea663131e462d68a", &function_906bfba75750adb6));
    callback::add(#"hash_ea663131e462d68a", &function_906bfba75750adb6);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(self.var_d349c25989a310b9) {
    assert(callback::exists(#"hash_ea663131e462d68a", &function_906bfba75750adb6));
    callback::remove(#"hash_ea663131e462d68a", &function_906bfba75750adb6);
    self.var_d349c25989a310b9 = undefined;
  }
}

function private function_906bfba75750adb6(params) {
  target = params.target;

  if(!target || !isalive(target)) {
    return;
  }

  bundle = self.var_d349c25989a310b9.bundle;

  if(bundle.var_988bad629ca9743 > 0) {
    var_8fda4a0b6ae538e4 = target namespace_56c17948148b183f::function_93ea8042dfa88681();
    var_a468f015b73fb7ff = var_8fda4a0b6ae538e4 <= bundle.var_988bad629ca9743;

    if(!var_a468f015b73fb7ff) {
      return;
    }
  }

  var_e3aa705aa59671ab = {
    #aistunduration: bundle.var_5347e1a5d66e5af5, #source: #"aether_blade_upgrade"
  };
  namespace_1737a6b20b5b89c4::function_c4c4f539eb76482f(var_e3aa705aa59671ab, target);
}