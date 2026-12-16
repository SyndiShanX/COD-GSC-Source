/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54175f6b64dbac12.gsc
**********************************************/

#using script_2fe74ee229c972c3;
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

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_e4acdcac6306e5ff, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_44466154420b4a8, "<dev string:x5f>");
  self.var_d3600d36245ad411 = {
    #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_b0f8cce4da821455(params) {
  reviver = params.reviver;
  var_2eea330c635506f6 = reviver.var_d3600d36245ad411;

  if(!var_2eea330c635506f6) {
    return;
  }

  thread function_1219854a4dd5a984(var_2eea330c635506f6.bundle);
}

function private function_1219854a4dd5a984(bundle) {
  self endon(#"death_or_disconnect");
  self.var_455ee79bf87eeb35 = bundle.var_e4acdcac6306e5ff;
  wait bundle.var_44466154420b4a8;
  self.var_455ee79bf87eeb35 = undefined;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_d3600d36245ad411 = undefined;
}