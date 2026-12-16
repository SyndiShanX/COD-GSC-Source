/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\selftest\test_selftest_crash.gsc
**************************************************************/

#using scripts\autotests\autotests;

#namespace test_selftest_crash;

function event_handler[testautomation] main() {
  autotests::function_af110396fd3e2290(#"test_selftest_crash", #"test", &function_749fab9fb8e11de7);
}

function function_749fab9fb8e11de7() {
  adddebugcommand("<dev string:x24>");

  wait 1;
  return false;
}