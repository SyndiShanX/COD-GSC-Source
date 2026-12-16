/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2cc7d9c5796a6eaa.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_aedb47fc309d0f;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"critical_damage", &init);
}

function init() {
  utility::registersharedfunc(#"critical_damage", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"critical_damage", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  var_c376ff92e79bbea6 = var_337abaf6a67108d0.criticaldamagemultiplier;

  if(isDefined(var_c376ff92e79bbea6)) {
    self.var_92a742437d824533 = var_c376ff92e79bbea6;
  }

  var_d4ff1a61c9ffe2f0 = var_337abaf6a67108d0.var_913eaaf8651ce05c;

  if(isDefined(var_d4ff1a61c9ffe2f0)) {
    callback::add(#"hash_2346898712859996", &function_a31bf077b88f64ce);
    self.var_3c53b313ece1b1fa = var_d4ff1a61c9ffe2f0;
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_92a742437d824533 = undefined;
  self.var_3c53b313ece1b1fa = undefined;

  if(callback::exists(#"hash_2346898712859996", &function_a31bf077b88f64ce)) {
    callback::remove(#"hash_2346898712859996", &function_a31bf077b88f64ce);
  }
}

function private function_a31bf077b88f64ce(params) {
  if(!params.eattacker.var_3c53b313ece1b1fa) {
    return;
  }

  if(function_8c7a04852bea0618(params.shitloc)) {
    params.idamage *= params.eattacker.var_3c53b313ece1b1fa;
  }
}

function private function_8c7a04852bea0618(shitloc) {
  return shitloc == "head" || shitloc == "neck" || shitloc == "helmet";
}