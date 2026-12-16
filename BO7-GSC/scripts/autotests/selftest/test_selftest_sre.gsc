/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\selftest\test_selftest_sre.gsc
************************************************************/

#using scripts\autotests\autotests;

#namespace test_selftest_sre;

function event_handler[testautomation] main() {
  autotests::function_af110396fd3e2290(#"test_selftest_sre", #"test", &function_749fab9fb8e11de7);
}

function function_749fab9fb8e11de7() {
  println("<dev string:x24>" + getxhashsourcename(#"test_selftest_sre"));
  println("<dev string:x30>");

  if(undefined.size > 0) {
    println("<dev string:x5c>");
  }
}