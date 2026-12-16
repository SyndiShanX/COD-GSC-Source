/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_513e8e5ad9bcfdf6.gsc
**********************************************/

#using script_459d37d348a75c7f;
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

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"thick_skin"][rarity];
  self.var_58010a75983086b5 = var_337abaf6a67108d0.var_7adceded6848f3af;

  if(!callback::exists(#"hash_652eb614ba902b3d", &on_player_damaged)) {
    callback::add(#"hash_652eb614ba902b3d", &on_player_damaged);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self.var_58010a75983086b5 = undefined;

  if(callback::exists(#"hash_652eb614ba902b3d", &on_player_damaged)) {
    callback::remove(#"hash_652eb614ba902b3d", &on_player_damaged);
  }
}

function private on_player_damaged(params) {
  if(params.smeansofdeath == "MOD_MELEE") {
    var_94ab6ec44652f264 = params.idamage * (params.victim.var_58010a75983086b5 ?? 0);
    params.idamage -= var_94ab6ec44652f264;
  }
}