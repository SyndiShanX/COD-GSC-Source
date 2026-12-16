/******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\gscunittest\test_gscunittest_all.gsc
******************************************************************/

#using script_171e4f4a4ea34c0;
#using script_29239f1da1d73c26;
#using script_5a35cebc9b1c5c5a;
#using script_5a94d2adfb79ac86;
#using script_5ac37e007aba969a;
#using script_5b8d4951d00a1bd4;
#using script_6b1a8780e4915610;
#using script_6c4b18cf3a82d31d;
#using script_7991a345ed9b2989;
#using script_7cab2632a76cc4a6;
#using script_7d0ac11c9dcaa863;
#using scripts\autotests\autotests;
#using scripts\autotests\gscunittest\test_gscunittest_private;

#namespace test_gscunittest_all;

function test() {
  autotests::function_4ddb63d6ba60493b("ops");
  var_e0643153a905428 = namespace_5392e6281adc5f3c::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("ops", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest_all.gsc", 24);
  autotests::function_6bea76bb2060a98a("ops");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  waitframe();
  autotests::function_4ddb63d6ba60493b("call");
  var_e0643153a905428 = namespace_82ad781700b0d2d0::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("call", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest_all.gsc", 26);
  autotests::function_6bea76bb2060a98a("call");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  waitframe();
  autotests::function_4ddb63d6ba60493b("variables");
  var_e0643153a905428 = namespace_2039b41a82eaf059::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("variables", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest_all.gsc", 28);
  autotests::function_6bea76bb2060a98a("variables");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  waitframe();
  autotests::function_4ddb63d6ba60493b("cond");
  var_e0643153a905428 = namespace_64cc1e16ea77fe90::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("cond", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest_all.gsc", 30);
  autotests::function_6bea76bb2060a98a("cond");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  waitframe();
  autotests::function_4ddb63d6ba60493b("loop");
  var_e0643153a905428 = namespace_22a63eef2e58dcce::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("loop", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest_all.gsc", 32);
  autotests::function_6bea76bb2060a98a("loop");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  waitframe();
  autotests::function_4ddb63d6ba60493b("switch");
  var_e0643153a905428 = namespace_d5b607c499796e5c::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("switch", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest_all.gsc", 34);
  autotests::function_6bea76bb2060a98a("switch");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  waitframe();
  autotests::function_4ddb63d6ba60493b("threads");
  var_e0643153a905428 = namespace_72d6e7b10fd15b09::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("threads", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest_all.gsc", 36);
  autotests::function_6bea76bb2060a98a("threads");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  waitframe();
  autotests::function_4ddb63d6ba60493b("patch");
  var_e0643153a905428 = namespace_51e6bfb4f7757ee::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("patch", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest_all.gsc", 38);
  autotests::function_6bea76bb2060a98a("patch");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  waitframe();
  autotests::function_4ddb63d6ba60493b("private");
  var_e0643153a905428 = namespace_44321d084ced26bb::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("private", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest_all.gsc", 40);
  autotests::function_6bea76bb2060a98a("private");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  waitframe();
  autotests::function_4ddb63d6ba60493b("undefined_struct_array_object");
  var_e0643153a905428 = namespace_685ac019b10c38ac::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("undefined_struct_array_object", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest_all.gsc", 42);
  autotests::function_6bea76bb2060a98a("undefined_struct_array_object");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  waitframe();
  autotests::function_4ddb63d6ba60493b("entity_field");
  var_e0643153a905428 = namespace_48dbd7be3ec37280::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("entity_field", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest_all.gsc", 44);
  autotests::function_6bea76bb2060a98a("entity_field");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  waitframe();
  autotests::function_4ddb63d6ba60493b("atomic");
  var_e0643153a905428 = namespace_224143cb18c5cca9::main() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("atomic", var_e0643153a905428, undefined, undefined, "scripts/autotests/gscunittest/test_gscunittest_all.gsc", 46);
  autotests::function_6bea76bb2060a98a("atomic");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  waitframe();

}

function error() {}

function main() {
  setdvarifuninitialized(@ "scr_unittest", 0);

  while(true) {
    wait 1;
    var_13f2548139a59a18 = getdvarint(@ "scr_unittest", 0);

    switch (var_13f2548139a59a18) {
      case 0:
        continue;
      case 1:
        test();
        break;
      case 2:
        error();
        break;
    }

    setDvar(@ "scr_unittest", 0);
  }
}