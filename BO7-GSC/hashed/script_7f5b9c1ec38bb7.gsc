/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7f5b9c1ec38bb7.gsc
********************************************/

#using script_2fe74ee229c972c3;
#using script_762e73cd6088bff;
#using scripts\common\utility;

#namespace namespace_461cd6e11e0a84c2;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"trap_avoidance", &init);
}

function init() {
  utility::registersharedfunc(#"trap_avoidance", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"trap_avoidance", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_b3a3f1ff8a41cc36) {
    perk::giveperk("specialty_lightfoot");
  }

  self.var_ff102e941e8065c = var_337abaf6a67108d0.var_91fe058c5ce3d80f;
  self.var_79af01c812a15a4c = var_337abaf6a67108d0.var_42deffa94c9a8ccb;
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(isDefined(self.perks["specialty_lightfoot"])) {
    perk::removeperk("specialty_lightfoot");
  }

  self.var_ff102e941e8065c = undefined;
  self.var_79af01c812a15a4c = undefined;
}