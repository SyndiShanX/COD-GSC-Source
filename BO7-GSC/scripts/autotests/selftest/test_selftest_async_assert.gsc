/*********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\selftest\test_selftest_async_assert.gsc
*********************************************************************/

#using scripts\autotests\autotests;

#namespace test_selftest_async_assert;

function event_handler[testautomation] main() {
  autotests::function_af110396fd3e2290(#"test_selftest_async_assert", #"test", &function_749fab9fb8e11de7);
}

function function_749fab9fb8e11de7() {
  subfunction();
  var_69231c3b36769e5c = autotests::function_47d83c11a21b624e();
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Only 1 failure?", var_69231c3b36769e5c.size, 1, "scripts/autotests/selftest/test_selftest_async_assert.gsc", 16);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function subfunction() {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Sub Assert", 0, "scripts/autotests/selftest/test_selftest_async_assert.gsc", 21);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_d84657f448aaeef6("Set test_fail should not run after assert", 0, "scripts/autotests/selftest/test_selftest_async_assert.gsc", 22);
}