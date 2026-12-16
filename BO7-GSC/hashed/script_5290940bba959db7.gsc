/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5290940bba959db7.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\utility;

#namespace namespace_cb68057b3c33df43;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"portal_summon_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"portal_summon_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"portal_summon_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"super_portal_summon", #"hash_84ff6629a1de214f", &function_251c3995797cf988);
  utility::registersharedfunc(#"super_portal_summon", #"hash_d3766d9fcce3bda0", &function_e3ebe48a1646441a);
  utility::registersharedfunc(#"super_portal_summon", #"hash_b670f3895a269ae", &function_4143827200f40347);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_f6aa2a854fbc51f) {
    assert(var_337abaf6a67108d0.var_7989887dcf5d9dda, "<dev string:x24>");
    assert(var_337abaf6a67108d0.var_6174db9417f986c0, "<dev string:x84>");
    assert(var_337abaf6a67108d0.var_92d24e2de2ca0e17, "<dev string:xe4>");
    assert(var_337abaf6a67108d0.var_6aec29c1e92657e8, "<dev string:x146>");
    assert(var_337abaf6a67108d0.var_e72bba8c3cbce14e, "<dev string:x1a7>");
  }

  self.var_d552d5eb7f67b3ad = {
    #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_d552d5eb7f67b3ad = undefined;
}

function private function_251c3995797cf988() {
  bundle = self.var_d552d5eb7f67b3ad.bundle;

  if(!bundle.var_f6aa2a854fbc51f) {
    return;
  }

  return bundle;
}

function private function_e3ebe48a1646441a() {
  return self.var_d552d5eb7f67b3ad.bundle.var_137baaf3ae5e272a;
}

function private function_4143827200f40347() {
  return self.var_d552d5eb7f67b3ad.bundle.var_8c5acf4d035205d0;
}