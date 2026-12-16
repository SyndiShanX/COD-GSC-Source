/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_17d15e908bf9681d.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using script_762e73cd6088bff;
#using scripts\common\utility;

#namespace namespace_d698ddcde0c27d90;

function private autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"fast_weapon_fire", &init);
}

function private init() {
  utility::registersharedfunc(#"fast_weapon_fire", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"fast_weapon_fire", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"fast_weapon_fire", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_a3036800b6a3f156) {
    var_570b958c3041f87c = var_337abaf6a67108d0.var_a3036800b6a3f156;
    var_10d8819c10f83ecb = round((var_570b958c3041f87c - 1) * 100);
    var_337abaf6a67108d0.var_e631145156553ce1 = 100 - int(var_10d8819c10f83ecb);
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  function_5b5a8ccae6fb5ce3(var_337abaf6a67108d0);
  function_fb3955f8f5ffab7a(var_337abaf6a67108d0);
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  function_a7bf1a1b4f228f6c();
  function_92eee9ef5b692b47();
}

function private function_5b5a8ccae6fb5ce3(var_337abaf6a67108d0) {
  self setfiretimescaleon(var_337abaf6a67108d0.var_e631145156553ce1 ?? 100);
}

function private function_fb3955f8f5ffab7a(var_337abaf6a67108d0) {
  perk::giveperk("specialty_skill_fast_weapon_fire_fast_rechamber");
  self setclientomnvar("skill_fast_weapon_fire_fast_rechamber_perk_tier", var_337abaf6a67108d0.skilllevel);
}

function private function_a7bf1a1b4f228f6c() {
  self setfiretimescaleoff();
}

function private function_92eee9ef5b692b47() {
  perk::removeperk("specialty_skill_fast_weapon_fire_fast_rechamber");
  self setclientomnvar("skill_fast_weapon_fire_fast_rechamber_perk_tier", 0);
}