/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_61ce523ceb64b425.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\mp\playerhealth;

#namespace namespace_78c18b9839d78688;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"health_recovery", &init);
}

function init() {
  utility::registersharedfunc(#"health_recovery", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"health_recovery", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"health_recovery"][rarity];

  if(!var_337abaf6a67108d0.var_dc39ac56f1eeb616) {
    assertmsg("<dev string:x24>");
    return false;
  }

  playerhealth::function_b1fb4d148779580e("health_recovery_regen_delay");
  playerhealth::function_fd91e6d94cab77e7("health_recovery_regen_delay", var_337abaf6a67108d0.var_dc39ac56f1eeb616);
  return true;
}

function private function_c51f1692ecb73bfe() {
  playerhealth::function_b1fb4d148779580e("health_recovery_regen_delay");
}