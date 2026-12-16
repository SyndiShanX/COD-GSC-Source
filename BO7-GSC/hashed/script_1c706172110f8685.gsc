/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c706172110f8685.gsc
**********************************************/

#using script_2fe74ee229c972c3;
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

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  if(!var_337abaf6a67108d0.var_dc39ac56f1eeb616) {
    assertmsg("<dev string:x24>");
    return false;
  }

  playerhealth::function_b1fb4d148779580e(#"hash_6805f05178e9ce7d");
  playerhealth::function_fd91e6d94cab77e7(#"hash_6805f05178e9ce7d", var_337abaf6a67108d0.var_dc39ac56f1eeb616);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  playerhealth::function_b1fb4d148779580e(#"hash_6805f05178e9ce7d");
}