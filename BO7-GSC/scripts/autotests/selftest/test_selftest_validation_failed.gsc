/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\selftest\test_selftest_validation_failed.gsc
**************************************************************************/

#using scripts\autotests\autotests;

#namespace test_selftest_validation_failed;

function event_handler[testautomation] main() {
  autotests::function_af110396fd3e2290(#"test_selftest_validation_failed", #"test", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  println("<dev string:x24>" + getxhashsourcename(#"test_selftest_validation_failed"));
  return false;
}

function function_749fab9fb8e11de7() {
  bundle = autotests::function_7e5880a960bfb79c(#"test_selftest_validation_failed");
  println("<dev string:x2e>" + getxhashsourcename(#"test_selftest_validation_failed"));
  return false;
}