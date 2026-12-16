/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54d8a0f6e9d42732.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_97ea9aed5879d207;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"revival_protection", &init);
}

function init() {
  utility::registersharedfunc(#"revival_protection", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"revival_protection", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  level callback::add(#"hash_8a9074faaf7b732f", &function_b0f8cce4da821455);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"revival_protection"][rarity];
  damage_multiplier = var_337abaf6a67108d0.var_e4acdcac6306e5ff;
  var_39cb857719e8f3ce = var_337abaf6a67108d0.var_44466154420b4a8;

  if(!damage_multiplier || !var_39cb857719e8f3ce) {
    assertmsg("<dev string:x24>");
    return false;
  }

  self.var_73e61e1fad004c48 = damage_multiplier;
  self.var_2eb366085aa114cc = var_39cb857719e8f3ce;
  return true;
}

function private function_b0f8cce4da821455(params) {
  reviver = params.reviver;

  if(!reviver.var_73e61e1fad004c48) {
    return;
  }

  thread function_1219854a4dd5a984(reviver);
}

function private function_1219854a4dd5a984(reviver) {
  self endon(#"death_or_disconnect");
  self.var_455ee79bf87eeb35 = reviver.var_73e61e1fad004c48;
  wait reviver.var_2eb366085aa114cc;
  self.var_455ee79bf87eeb35 = undefined;
}

function private function_c51f1692ecb73bfe() {
  self.var_73e61e1fad004c48 = undefined;
  self.var_2eb366085aa114cc = undefined;
}