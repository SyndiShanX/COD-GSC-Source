/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_59bb7dbd5246eb79.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_459d37d348a75c7f;
#using script_5bb3a0801b10adf3;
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

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"aether_blade_upgrade"][rarity];

  if(var_337abaf6a67108d0.var_5347e1a5d66e5af5) {
    if(!isDefined(self.var_46bd6828ff8d16ee)) {
      self.var_46bd6828ff8d16ee = spawnStruct();
    }

    self.var_46bd6828ff8d16ee.stun_duration = var_337abaf6a67108d0.var_5347e1a5d66e5af5;
  }

  if(var_337abaf6a67108d0.var_988bad629ca9743) {
    if(!isDefined(self.var_46bd6828ff8d16ee)) {
      self.var_46bd6828ff8d16ee = spawnStruct();
    }

    self.var_46bd6828ff8d16ee.var_46629f9a8025bc14 = var_337abaf6a67108d0.var_988bad629ca9743;
  }

  if(self.var_46bd6828ff8d16ee) {
    assert(!callback::exists(#"hash_ea663131e462d68a", &function_906bfba75750adb6));
    callback::add(#"hash_ea663131e462d68a", &function_906bfba75750adb6);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  if(self.var_46bd6828ff8d16ee) {
    assert(callback::exists(#"hash_ea663131e462d68a", &function_906bfba75750adb6));
    callback::remove(#"hash_ea663131e462d68a", &function_906bfba75750adb6);
    self.var_46bd6828ff8d16ee = undefined;
  }
}

function private function_906bfba75750adb6(params) {
  target = params.target;

  if(!target || !isalive(target)) {
    return;
  }

  if(self.var_46bd6828ff8d16ee.var_46629f9a8025bc14 > 0) {
    var_8fda4a0b6ae538e4 = target namespace_56c17948148b183f::function_93ea8042dfa88681();
    var_a468f015b73fb7ff = var_8fda4a0b6ae538e4 <= self.var_46bd6828ff8d16ee.var_46629f9a8025bc14;

    if(!var_a468f015b73fb7ff) {
      return;
    }
  }

  var_e3aa705aa59671ab = {
    #aistunduration: self.var_46bd6828ff8d16ee.stun_duration, #source: #"aether_blade_upgrade"
  };
  namespace_1737a6b20b5b89c4::function_c4c4f539eb76482f(var_e3aa705aa59671ab, target);
}