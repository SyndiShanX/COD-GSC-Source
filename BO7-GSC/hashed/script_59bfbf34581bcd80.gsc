/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_59bfbf34581bcd80.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_5ad87ac882bc3875;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"ammo_armor_dropper", &init);
}

function init() {
  utility::registersharedfunc(#"ammo_armor_dropper", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"ammo_armor_dropper", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  callback::add(#"hash_e62e1bb16840185b", &function_411c5865182f66fd);
  assert(var_337abaf6a67108d0.var_53f424ee33dac81, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_8bc748e0d420fc99, "<dev string:x81>");
  assert(var_337abaf6a67108d0.var_d58eefe3e38d1219, "<dev string:xd7>");
  assert(var_337abaf6a67108d0.var_b8aedd0f3843701, "<dev string:x12b>");
  assert(var_337abaf6a67108d0.var_1691f8e10dbfde0d, "<dev string:x17f>");
  assert(var_337abaf6a67108d0.var_78a20b84c0eae605, "<dev string:x1d3>");
  self.var_cf59b97f309af340 = {
    #bundle: var_337abaf6a67108d0
  };
  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  callback::remove(#"hash_e62e1bb16840185b", &function_411c5865182f66fd);
  self.var_cf59b97f309af340 = undefined;
}

function private function_411c5865182f66fd(var_9fbd1578e3fe4f90) {
  bundle = self.var_cf59b97f309af340.bundle;
  var_9fbd1578e3fe4f90.var_785ae9750b5379e6 = bundle.var_5c3dc1a44fdc7826 ?? var_9fbd1578e3fe4f90.var_785ae9750b5379e6;
  var_9fbd1578e3fe4f90.execution = bundle.var_c1a25a86c504ea20 ?? var_9fbd1578e3fe4f90.execution;
  var_9fbd1578e3fe4f90.var_f8356bb1b823bbb2 = bundle.var_fc8dcea159332ba0 ?? var_9fbd1578e3fe4f90.var_f8356bb1b823bbb2;
  var_9fbd1578e3fe4f90.var_523f42d5076356fa = bundle.var_a76b4cde02a3c78 ?? var_9fbd1578e3fe4f90.var_523f42d5076356fa;
  var_9fbd1578e3fe4f90.var_3b40d48b1fb3042e = bundle.var_6a4f8627d3368a2c ?? var_9fbd1578e3fe4f90.var_3b40d48b1fb3042e;
  var_9fbd1578e3fe4f90.var_ddc04754c8c96d14 = bundle.var_32dca66400819f06 ?? var_9fbd1578e3fe4f90.var_ddc04754c8c96d14;
}