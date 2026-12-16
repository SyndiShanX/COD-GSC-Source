/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_28b401b2194649d7.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;

#namespace namespace_cb68057b3c33df43;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"portal_summon_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"portal_summon_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"portal_summon_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"super_portal_summon", #"hash_84ff6629a1de214f", &function_251c3995797cf988);
  utility::registersharedfunc(#"super_portal_summon", #"hash_d3766d9fcce3bda0", &function_e3ebe48a1646441a);
  utility::registersharedfunc(#"super_portal_summon", #"hash_b670f3895a269ae", &function_4143827200f40347);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"portal_summon_upgrade"][rarity];

  if(var_337abaf6a67108d0.var_f6aa2a854fbc51f) {
    self.var_e8b47ba57c060148 = {
      #var_7a228385641f0e83: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_e72bba8c3cbce14e, "portalSummonUpgradeBrainrotContagionDuration is not defined in skill_portal_summon_upgrade bundle"), #var_b48c4fa2b165d224: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_6aec29c1e92657e8, "portalSummonUpgradeBrainrotContagionMaxTier is not defined in skill_portal_summon_upgrade bundle"), #var_d5cdae1b3d3a2ea6: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_92d24e2de2ca0e17, "portalSummonUpgradeBrainrotContagionInterval is not defined in skill_portal_summon_upgrade bundle"), #var_bfe840decd33a125: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_6174db9417f986c0, "portalSummonUpgradeBrainrotContagionRadius is not defined in skill_portal_summon_upgrade bundle"), #var_500c047e9d8b71e7: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_7989887dcf5d9dda, "portalSummonUpgradeBrainrotContagionChance is not defined in skill_portal_summon_upgrade bundle")
    };
  }

  if(var_337abaf6a67108d0.var_137baaf3ae5e272a) {
    self.var_2a6f4071d552709 = var_337abaf6a67108d0.var_137baaf3ae5e272a;
  }

  if(var_337abaf6a67108d0.var_8c5acf4d035205d0) {
    self.var_b4746fedbafb8014 = var_337abaf6a67108d0.var_8c5acf4d035205d0;
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_e8b47ba57c060148 = undefined;
  self.var_2a6f4071d552709 = undefined;
  self.var_b4746fedbafb8014 = undefined;
}

function private function_251c3995797cf988() {
  return self.var_e8b47ba57c060148;
}

function private function_e3ebe48a1646441a() {
  return self.var_2a6f4071d552709;
}

function private function_4143827200f40347() {
  return self.var_b4746fedbafb8014;
}