/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_57d5836be7ff4175.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;

#namespace namespace_39f0052c49fc0e3;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"shadow_break_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"shadow_break_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"shadow_break_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc("super_shadow_break", #"hash_fdc83a83ca08d8d0", &function_60b56b59f1514358);
  utility::registersharedfunc("super_shadow_break", #"hash_ad810e4e9a8ee69b", &function_9e4d131e6af3ac76);
  utility::registersharedfunc("super_shadow_break", #"hash_a180efbdefec2fb5", &function_922de79173882125);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"shadow_break_upgrade"][rarity];
  self.var_cfd393ac6f2e1dfa = {
    #var_60223267ea846f6a: var_337abaf6a67108d0.abilityref
  };

  if(var_337abaf6a67108d0.var_76b1dcc891ad5557) {
    self.var_cfd393ac6f2e1dfa.var_99086a8d8694846 = {
      #var_e71d288804f74563: var_337abaf6a67108d0.var_830a6fb86ea3a13d, #var_afa1292b0d50210a: var_337abaf6a67108d0.var_a3307a7697e0f2dc, #var_d96a6d2b1d7ef957: var_337abaf6a67108d0.var_31497d931a0c2b84, #var_4d7b7bc1f5299574: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_58947dea40d3705d, "shadowBreakUpgradeMaxTargetsPulled is not defined in skill_shadow_break_upgrade bundle"), #radius: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_c35ae2841e3ced7e, "shadowBreakUpgradePullRadius is not defined in skill_shadow_break_upgrade bundle")
    };
  }

  var_dbf68f32b2274fb5 = var_337abaf6a67108d0.var_cf100e09bf2f6942;

  if(var_dbf68f32b2274fb5) {
    self.var_cfd393ac6f2e1dfa.var_dbf68f32b2274fb5 = var_dbf68f32b2274fb5 ?? 1;
  }

  if(var_337abaf6a67108d0.var_6d90385d254c2dee) {
    self.var_cfd393ac6f2e1dfa.var_836e02b5a3131c17 = {
      #teleportheight: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_883928d577ed5c5, "shadowBreakUpgradeInteractionTeleportHeight is not defined in skill_shadow_break_upgrade bundle")
    };
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_cfd393ac6f2e1dfa = undefined;
}

function private function_60b56b59f1514358() {
  return self.var_cfd393ac6f2e1dfa.var_99086a8d8694846;
}

function private function_9e4d131e6af3ac76() {
  return self.var_cfd393ac6f2e1dfa.var_dbf68f32b2274fb5;
}

function private function_922de79173882125() {
  return self.var_cfd393ac6f2e1dfa.var_836e02b5a3131c17;
}