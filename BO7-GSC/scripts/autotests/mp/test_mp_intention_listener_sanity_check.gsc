/****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_intention_listener_sanity_check.gsc
****************************************************************************/

#using script_21fd72fd1659366b;
#using scripts\autotests\autotests;

#namespace test_mp_intention_listener_sanity_check;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_intention_listener_sanity_check.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function function_749fab9fb8e11de7() {
  autotests::function_236bde2f214dc486(@ "hash_545c71bca6539094", 0);
  namespace_77a7a114795997f2::function_7f8af51956e115("ExampleEmptyIntention", [], "test skipped when wait disabled?", 5, 30, "scripts/autotests/mp/test_mp_intention_listener_sanity_check.gsc", 16);
  setDvar(@ "hash_545c71bca6539094", 1);
  args = [];
  args["destination"] = "ingame_pause_menu";
  namespace_77a7a114795997f2::function_7f8af51956e115("NavigateTo", args, "NavigateTo Success?", 11, 30, "scripts/autotests/mp/test_mp_intention_listener_sanity_check.gsc", 22);
  namespace_77a7a114795997f2::function_7f8af51956e115("NavigateTo", [], "test with bad args not found?", 4, 30, "scripts/autotests/mp/test_mp_intention_listener_sanity_check.gsc", 24);
  namespace_77a7a114795997f2::function_7f8af51956e115("ExampleEmptyIntention", args, "ExampleEmptyIntention Success?", 0, 30, "scripts/autotests/mp/test_mp_intention_listener_sanity_check.gsc", 26);
  namespace_77a7a114795997f2::function_7f8af51956e115("FakeIntention", [], "FakeIntention not found?", 4, 30, "scripts/autotests/mp/test_mp_intention_listener_sanity_check.gsc", 28);
  args = [];
  args["wait_time"] = 5;
  namespace_77a7a114795997f2::function_7f8af51956e115("Wait", args, "test timed out?", 8, 1, "scripts/autotests/mp/test_mp_intention_listener_sanity_check.gsc", 32);
  args = [];
  args["group"] = "example";
  args["name"] = "ingame_pause_menu";
  namespace_77a7a114795997f2::function_7f8af51956e115("Screenshot", args, "Screenshot Success?", 11, 30, "scripts/autotests/mp/test_mp_intention_listener_sanity_check.gsc", 37);
}

function private setup() {
  autotests::function_5c8c87763724c132();
  return true;
}

function private cleanup() {}