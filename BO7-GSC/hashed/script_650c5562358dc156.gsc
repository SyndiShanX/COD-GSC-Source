/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_650c5562358dc156.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_d8566ffde3f97e4b;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"thick_skin", &init);
}

function init() {
  utility::registersharedfunc(#"thick_skin", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"thick_skin", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_e8a6f05875b59285 = {
    #bundle: var_337abaf6a67108d0
  };

  if(!callback::exists(#"hash_652eb614ba902b3d", &on_player_damaged)) {
    callback::add(#"hash_652eb614ba902b3d", &on_player_damaged);
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_e8a6f05875b59285 = undefined;

  if(callback::exists(#"hash_652eb614ba902b3d", &on_player_damaged)) {
    callback::remove(#"hash_652eb614ba902b3d", &on_player_damaged);
  }
}

function private on_player_damaged(params) {
  if(params.smeansofdeath == "MOD_MELEE") {
    var_94ab6ec44652f264 = params.idamage * (params.victim.var_e8a6f05875b59285.bundle.var_7adceded6848f3af ?? 0);
    params.idamage -= var_94ab6ec44652f264;
  }
}