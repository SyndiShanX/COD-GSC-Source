/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e72c12918e06055.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\utility;

#namespace namespace_39f0052c49fc0e3;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"shadow_break_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"shadow_break_upgrade", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"shadow_break_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"shadow_break_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc("super_shadow_break", #"hash_fdc83a83ca08d8d0", &function_60b56b59f1514358);
  utility::registersharedfunc("super_shadow_break", #"hash_ad810e4e9a8ee69b", &function_9e4d131e6af3ac76);
  utility::registersharedfunc("super_shadow_break", #"hash_a180efbdefec2fb5", &function_922de79173882125);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_76b1dcc891ad5557) {
    var_337abaf6a67108d0.var_af4f1bbe909b687d = {
      #var_e71d288804f74563: var_337abaf6a67108d0.var_830a6fb86ea3a13d, #var_afa1292b0d50210a: var_337abaf6a67108d0.var_a3307a7697e0f2dc, #var_d96a6d2b1d7ef957: var_337abaf6a67108d0.var_31497d931a0c2b84, #var_4d7b7bc1f5299574: var_337abaf6a67108d0.var_58947dea40d3705d, #radius: var_337abaf6a67108d0.var_c35ae2841e3ced7e
    };
  }

  if(var_337abaf6a67108d0.var_6d90385d254c2dee) {
    var_337abaf6a67108d0.var_84da3c6f02fcff1a = {
      #var_42308b4598c33164: var_337abaf6a67108d0.var_f3c480d41cbd5e0c, #var_97657c3f9690ba18: var_337abaf6a67108d0.var_86093780f93ae938, #var_b253ab2de9e9a305: var_337abaf6a67108d0.var_edb390bf3b98be9f, #var_abe7fba23e36da55: var_337abaf6a67108d0.var_4baaa25265f0f99f, #var_e563b07b0abdc68e: var_337abaf6a67108d0.var_d3046293e9d44d4b, #var_98bbc540a20bdef3: var_337abaf6a67108d0.var_d1caba7d2fb0a30, #scriptablepartname: var_337abaf6a67108d0.var_873ec04c8b6d56f4, #var_19abb9f9fe11422d: var_337abaf6a67108d0.var_f1595f14e6692430, #var_4e6445fce7deec45: var_337abaf6a67108d0.var_af304fed8d3f110, #var_f05410d0a0682850: var_337abaf6a67108d0.var_9476596b5dc3b437, #var_711385a67f4f5a30: var_337abaf6a67108d0.var_8a32ba65290e41c3, #var_44c84d5e4144e704: var_337abaf6a67108d0.var_b525f44119db2b09, #teleportheight: var_337abaf6a67108d0.var_883928d577ed5c5
    };
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_76b1dcc891ad5557) {
    assert(var_337abaf6a67108d0.var_c35ae2841e3ced7e, "<dev string:x24>");
    assert(var_337abaf6a67108d0.var_58947dea40d3705d, "<dev string:x75>");
  }

  if(var_337abaf6a67108d0.var_6d90385d254c2dee) {
    var_44c84d5e4144e704 = var_337abaf6a67108d0.var_b525f44119db2b09;
    var_f05410d0a0682850 = var_337abaf6a67108d0.var_9476596b5dc3b437;
    var_19abb9f9fe11422d = var_337abaf6a67108d0.var_f1595f14e6692430;
    assert(var_44c84d5e4144e704, "<dev string:xcc>");
    assert(var_44c84d5e4144e704 == var_f05410d0a0682850 + var_19abb9f9fe11422d, "<dev string:x128>" + var_44c84d5e4144e704 + "<dev string:x16e>" + var_f05410d0a0682850 + "<dev string:x196>" + var_19abb9f9fe11422d + "<dev string:x1bc>");
    assert(var_337abaf6a67108d0.var_883928d577ed5c5, "<dev string:x1be>");
  }

  self.var_f0609beb8639c3f = {
    #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_f0609beb8639c3f = undefined;
}

function private function_60b56b59f1514358() {
  return self.var_f0609beb8639c3f.bundle.var_af4f1bbe909b687d;
}

function private function_9e4d131e6af3ac76() {
  return self.var_f0609beb8639c3f.bundle.var_cf100e09bf2f6942 ?? 1;
}

function private function_922de79173882125() {
  return self.var_f0609beb8639c3f.bundle.var_84da3c6f02fcff1a;
}