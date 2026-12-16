/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6a52ede4b6ed2544.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_762e73cd6088bff;
#using scripts\common\utility;

#namespace namespace_cc2496c20602ab59;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"reload_speed", &init);
}

function init() {
  utility::registersharedfunc(#"reload_speed", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"reload_speed", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_ff34bf6bae104e46) {
    perk::giveperk(var_337abaf6a67108d0.var_ff34bf6bae104e46);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_ff34bf6bae104e46 && isDefined(self.perks[var_337abaf6a67108d0.var_ff34bf6bae104e46])) {
    perk::removeperk(var_337abaf6a67108d0.var_ff34bf6bae104e46);
  }
}