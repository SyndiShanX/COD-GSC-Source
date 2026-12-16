/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\selftest\test_selftest_jqprof.gsc
***************************************************************/

#using scripts\autotests\autotests;

#namespace test_selftest_jqprof;

function event_handler[testautomation] main() {
  autotests::function_af110396fd3e2290(#"test_selftest_jqprof", #"test", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  return true;
}

function function_749fab9fb8e11de7() {
  bundle = autotests::function_7e5880a960bfb79c(#"test_selftest_jqprof");
  setDvar(@ "sv_jqprof_enabled", 1);
  setDvar(@ "sv_jqprof_continuous", 1);
  waitframe();
  var_c71d7794c29a9ed6 = 1;
  runjqprofile(self.test.name, var_c71d7794c29a9ed6);
  wait var_c71d7794c29a9ed6;
  return false;
}