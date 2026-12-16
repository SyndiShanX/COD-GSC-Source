/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\gscunittest\test_gscunittest.gsc
**************************************************************/

#using script_171e4f4a4ea34c0;
#using script_29239f1da1d73c26;
#using script_5a35cebc9b1c5c5a;
#using script_5a94d2adfb79ac86;
#using script_5ac37e007aba969a;
#using script_5b8d4951d00a1bd4;
#using script_5d57c26dd1487f0e;
#using script_6b1a8780e4915610;
#using script_6c4b18cf3a82d31d;
#using script_7991a345ed9b2989;
#using script_7cab2632a76cc4a6;
#using script_7d0ac11c9dcaa863;
#using scripts\autotests\autotests;
#using scripts\autotests\gscunittest\test_gscunittest_private;

#namespace test_gscunittest;

function event_handler[testautomation] main() {
  autotests::function_af110396fd3e2290(#"test_gscunittest", #"test", &function_a1314f41f989a4a8, &setup);
  autotests::function_af110396fd3e2290(#"test_gscunittest_atomic", #"test", &function_f4c961b4003698ee, &setup);
  autotests::function_af110396fd3e2290(#"test_gscunittest_call", #"test", &function_7860e40a9085ae7b, &setup);
  autotests::function_af110396fd3e2290(#"hash_403fde77d3b801e0", #"test", &function_5a6e6a0a7a3a897f, &setup);
  autotests::function_af110396fd3e2290(#"hash_e22135fb3a58f6d0", #"test", &function_d2faa744b140139b, &setup);
  autotests::function_af110396fd3e2290(#"test_gscunittest_loop", #"test", &function_c80b59f6006b4e09, &setup);
  autotests::function_af110396fd3e2290(#"test_gscunittest_ops", #"test", &function_557e024a6f605425, &setup);
  autotests::function_af110396fd3e2290(#"test_gscunittest_patch", #"test", &function_4ac6465b0d979e1f, &setup);
  autotests::function_af110396fd3e2290(#"test_gscunittest_private", #"test", &function_d1645fccc9abbc96, &setup);
  autotests::function_af110396fd3e2290(#"test_gscunittest_switch", #"test", &function_837c3e5b563a2b5b, &setup);
  autotests::function_af110396fd3e2290(#"test_gscunittest_threads", #"test", &function_63c0b0ef226fac10, &setup);
  autotests::function_af110396fd3e2290(#"hash_81c45d5731a5fffc", #"test", &function_201c45f66891215, &setup);
  autotests::function_af110396fd3e2290(#"test_gscunittest_variables", #"test", &function_375da3ed38f3f54c, &setup);
}

function setup() {
  return autotests::function_5c8c87763724c132();
}

function function_f4c961b4003698ee() {
  autotests::function_4ddb63d6ba60493b("Unit Tests - atomic");
  var_e0643153a905428 = namespace_224143cb18c5cca9::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Unit Tests - atomic", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest.gsc", 47);
  autotests::function_6bea76bb2060a98a("Unit Tests - atomic");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function function_7860e40a9085ae7b() {
  autotests::function_4ddb63d6ba60493b("Unit Tests - call");
  var_e0643153a905428 = namespace_82ad781700b0d2d0::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Unit Tests - call", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest.gsc", 53);
  autotests::function_6bea76bb2060a98a("Unit Tests - call");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function function_5a6e6a0a7a3a897f() {
  autotests::function_4ddb63d6ba60493b("Unit Tests - cond");
  var_e0643153a905428 = namespace_64cc1e16ea77fe90::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Unit Tests - cond", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest.gsc", 59);
  autotests::function_6bea76bb2060a98a("Unit Tests - cond");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function function_d2faa744b140139b() {
  autotests::function_4ddb63d6ba60493b("Unit Tests - entity_field");
  var_e0643153a905428 = namespace_48dbd7be3ec37280::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Unit Tests - entity_field", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest.gsc", 65);
  autotests::function_6bea76bb2060a98a("Unit Tests - entity_field");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function function_a1314f41f989a4a8() {
  return false;
}

function function_280093c7c0c7f1b3() {
  autotests::function_4ddb63d6ba60493b("Unit Tests - error");
  var_e0643153a905428 = namespace_a85bcb05dca0db6::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Unit Tests - error", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest.gsc", 76);
  autotests::function_6bea76bb2060a98a("Unit Tests - error");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function function_c80b59f6006b4e09() {
  autotests::function_4ddb63d6ba60493b("Unit Tests - loop");
  var_e0643153a905428 = namespace_22a63eef2e58dcce::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Unit Tests - loop", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest.gsc", 82);
  autotests::function_6bea76bb2060a98a("Unit Tests - loop");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function function_557e024a6f605425() {
  autotests::function_4ddb63d6ba60493b("Unit Tests - ops");
  var_e0643153a905428 = namespace_5392e6281adc5f3c::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Unit Tests - ops", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest.gsc", 88);
  autotests::function_6bea76bb2060a98a("Unit Tests - ops");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function function_4ac6465b0d979e1f() {
  autotests::function_4ddb63d6ba60493b("Unit Tests - patch");
  var_e0643153a905428 = namespace_51e6bfb4f7757ee::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Unit Tests - patch", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest.gsc", 94);
  autotests::function_6bea76bb2060a98a("Unit Tests - patch");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function function_d1645fccc9abbc96() {
  autotests::function_4ddb63d6ba60493b("Unit Tests - private");
  var_e0643153a905428 = namespace_44321d084ced26bb::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Unit Tests - private", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest.gsc", 100);
  autotests::function_6bea76bb2060a98a("Unit Tests - private");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function function_837c3e5b563a2b5b() {
  autotests::function_4ddb63d6ba60493b("Unit Tests - switch");
  var_e0643153a905428 = namespace_d5b607c499796e5c::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Unit Tests - switch", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest.gsc", 106);
  autotests::function_6bea76bb2060a98a("Unit Tests - switch");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function function_63c0b0ef226fac10() {
  autotests::function_4ddb63d6ba60493b("Unit Tests - threads");
  var_e0643153a905428 = namespace_72d6e7b10fd15b09::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Unit Tests - threads", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest.gsc", 112);
  autotests::function_6bea76bb2060a98a("Unit Tests - threads");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function function_201c45f66891215() {
  autotests::function_4ddb63d6ba60493b("Unit Tests - undefined_struct_array_object");
  var_e0643153a905428 = namespace_685ac019b10c38ac::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Unit Tests - undefined_struct_array_object", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest.gsc", 118);
  autotests::function_6bea76bb2060a98a("Unit Tests - undefined_struct_array_object");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function function_375da3ed38f3f54c() {
  autotests::function_4ddb63d6ba60493b("Unit Tests - variables");
  var_e0643153a905428 = namespace_2039b41a82eaf059::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Unit Tests - variables", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest.gsc", 124);
  autotests::function_6bea76bb2060a98a("Unit Tests - variables");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}