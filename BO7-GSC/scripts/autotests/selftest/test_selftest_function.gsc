/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\selftest\test_selftest_function.gsc
*****************************************************************/

#using scripts\autotests\autotests;

#namespace test_selftest_function;

function event_handler[testautomation] main() {
  autotests::function_af110396fd3e2290(#"test_selftest_function", #"test", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  println("<dev string:x24>" + getxhashsourcename(#"test_selftest_function"));
  return true;
}

function function_c8b9f202245fee8() {
  assert(0, "<dev string:x2e>");
  return false;
}

function function_768831a7fc55c790() {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("testA - Should pass", 1, "scripts/autotests/selftest/test_selftest_function.gsc", 31);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("testB - Shouldn't pass", 0, "scripts/autotests/selftest/test_selftest_function.gsc", 32);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("testC - Should pass", 1, "scripts/autotests/selftest/test_selftest_function.gsc", 35);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function function_bae41287a0a25a() {
  return false;
}

function function_fb20b368517c9c85() {}

function function_18db028e555b0fa6() {
  autotests::function_4ddb63d6ba60493b("inner test function");
  var_e0643153a905428 = function_7b41da53d69f91d2() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("inner test function", var_e0643153a905428, undefined, undefined, "scripts/autotests/selftest/test_selftest_function.gsc", 50);
  autotests::function_6bea76bb2060a98a("inner test function");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("inner test function2");
  var_e0643153a905428 = function_b165066100edcfa0() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("inner test function2", var_e0643153a905428, undefined, undefined, "scripts/autotests/selftest/test_selftest_function.gsc", 51);
  autotests::function_6bea76bb2060a98a("inner test function2");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 2;
  return false;
}

function function_7b41da53d69f91d2() {
  wait 1;
  return false;
}

function function_b165066100edcfa0() {
  wait 0.5;
  return false;
}

function delay() {
  wait 1;
}

function function_749fab9fb8e11de7() {
  autotests::function_4ddb63d6ba60493b("test function should succeed");
  var_e0643153a905428 = function_bae41287a0a25a() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("test function should succeed", var_e0643153a905428, undefined, undefined, "scripts/autotests/selftest/test_selftest_function.gsc", 77);
  autotests::function_6bea76bb2060a98a("test function should succeed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("test nested functions");
  var_e0643153a905428 = function_18db028e555b0fa6() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("test nested functions", var_e0643153a905428, undefined, undefined, "scripts/autotests/selftest/test_selftest_function.gsc", 80);
  autotests::function_6bea76bb2060a98a("test nested functions");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("test delay");
  var_e0643153a905428 = delay() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("test delay", var_e0643153a905428, undefined, undefined, "scripts/autotests/selftest/test_selftest_function.gsc", 83);
  autotests::function_6bea76bb2060a98a("test delay");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("test function should sre");
  var_e0643153a905428 = function_c8b9f202245fee8() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("test function should sre", var_e0643153a905428, undefined, undefined, "scripts/autotests/selftest/test_selftest_function.gsc", 86);
  autotests::function_6bea76bb2060a98a("test function should sre");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("test function should return undefined");
  var_e0643153a905428 = function_fb20b368517c9c85() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("test function should return undefined", var_e0643153a905428, undefined, undefined, "scripts/autotests/selftest/test_selftest_function.gsc", 89);
  autotests::function_6bea76bb2060a98a("test function should return undefined");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("test function should fail and stop test");
  var_e0643153a905428 = function_768831a7fc55c790() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("test function should fail and stop test", var_e0643153a905428, undefined, undefined, "scripts/autotests/selftest/test_selftest_function.gsc", 92);
  autotests::function_6bea76bb2060a98a("test function should fail and stop test");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}