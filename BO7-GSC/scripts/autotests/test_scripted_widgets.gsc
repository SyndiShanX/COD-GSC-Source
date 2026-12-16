/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\test_scripted_widgets.gsc
*******************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\scripted_widgets;

#namespace test_scripted_widgets;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/test_scripted_widgets.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function setup() {
  return autotests::function_5c8c87763724c132();
}

function cleanup() {
  player = autotests_utility_player::get_player();

  if(isDefined(player) && player scripted_widgets::is_active("autotest_scripted_widget")) {
    player scripted_widgets::destroy("autotest_scripted_widget");
  }

  if(isDefined(player)) {
    function_5c52aa04270396c5(player);
  }
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  autotests::function_36ed835262a19e53("Player found", player, "scripts/autotests/test_scripted_widgets.gsc", 43);

  if(!isDefined(player)) {
    return true;
  }

  if(player scripted_widgets::is_active("autotest_scripted_widget")) {
    player scripted_widgets::destroy("autotest_scripted_widget");
  }

  autotests::function_d84657f448aaeef6("Widget type available before create", player scripted_widgets::available("scripted_widget_golden_template"), "scripts/autotests/test_scripted_widgets.gsc", 55);
  autotests::function_ae5837f8e14d9b71("Widget inactive before create", player scripted_widgets::is_active("autotest_scripted_widget"), "scripts/autotests/test_scripted_widgets.gsc", 56);
  autotests::function_d84657f448aaeef6("Create scripted widget", player scripted_widgets::create("autotest_scripted_widget", "scripted_widget_golden_template"), "scripts/autotests/test_scripted_widgets.gsc", 57);
  autotests::function_d84657f448aaeef6("Widget active after create", player scripted_widgets::is_active("autotest_scripted_widget"), "scripts/autotests/test_scripted_widgets.gsc", 58);
  first_index = player scripted_widgets::function_36a0076d9df356fe("autotest_scripted_widget");
  autotests::function_36ed835262a19e53("Widget index assigned", first_index, "scripts/autotests/test_scripted_widgets.gsc", 61);
  autotests::function_ae5837f8e14d9b71("Duplicate widget_ref create fails", player scripted_widgets::create("autotest_scripted_widget", "scripted_widget_golden_template"), "scripts/autotests/test_scripted_widgets.gsc", 62);
  autotests::function_e50d1006e5d65c04("Widget index unchanged after duplicate create", player scripted_widgets::function_36a0076d9df356fe("autotest_scripted_widget"), first_index, "scripts/autotests/test_scripted_widgets.gsc", 63);
  player scripted_widgets::destroy("autotest_scripted_widget");
  autotests::function_ae5837f8e14d9b71("Widget inactive after destroy", player scripted_widgets::is_active("autotest_scripted_widget"), "scripts/autotests/test_scripted_widgets.gsc", 66);
  autotests::function_dbbd10e009ede41e("Widget index cleared after destroy", player scripted_widgets::function_36a0076d9df356fe("autotest_scripted_widget"), "scripts/autotests/test_scripted_widgets.gsc", 67);
  autotests::function_d84657f448aaeef6("Widget type available after destroy", player scripted_widgets::available("scripted_widget_golden_template"), "scripts/autotests/test_scripted_widgets.gsc", 68);
  autotests::function_d84657f448aaeef6("Create scripted widget after release", player scripted_widgets::create("autotest_scripted_widget", "scripted_widget_golden_template"), "scripts/autotests/test_scripted_widgets.gsc", 70);
  autotests::function_36ed835262a19e53("Widget index assigned after recreate", player scripted_widgets::function_36a0076d9df356fe("autotest_scripted_widget"), "scripts/autotests/test_scripted_widgets.gsc", 71);
  player scripted_widgets::destroy("autotest_scripted_widget");
  autotests::function_ae5837f8e14d9b71("Widget inactive after final destroy", player scripted_widgets::is_active("autotest_scripted_widget"), "scripts/autotests/test_scripted_widgets.gsc", 74);
  function_95a9aea4d8a3c275(player);
  return false;
}

function function_95a9aea4d8a3c275(player) {
  var_242f12e803090b09 = [];
  var_85fa59e5e2d9ddf6 = 0;

  for(i = 0; i < 128; i++) {
    ref = "autotest_scripted_widget_capacity_" + i;

    if(!player scripted_widgets::create(ref, "scripted_widget_golden_template")) {
      break;
    }

    var_242f12e803090b09[var_242f12e803090b09.size] = ref;
    var_85fa59e5e2d9ddf6++;
  }

  autotests::function_e5040106e5cc1c59("Created at least one capacity widget", var_85fa59e5e2d9ddf6, 0, "scripts/autotests/test_scripted_widgets.gsc", 99);
  autotests::function_e50d1006e5d65c04("Capacity loop filled to configured bound", var_85fa59e5e2d9ddf6, 128, "scripts/autotests/test_scripted_widgets.gsc", 100);
  var_200c30f5af30e49e = "autotest_scripted_widget_capacity_" + "overflow";
  var_fd7f886f72641c07 = player scripted_widgets::create(var_200c30f5af30e49e, "scripted_widget_golden_template");
  autotests::function_ae5837f8e14d9b71("Create fails when capacity exceeded", var_fd7f886f72641c07, "scripts/autotests/test_scripted_widgets.gsc", 103);

  if(var_fd7f886f72641c07) {
    var_242f12e803090b09[var_242f12e803090b09.size] = var_200c30f5af30e49e;
  }

  for(i = 0; i < var_242f12e803090b09.size; i++) {
    if(player scripted_widgets::is_active(var_242f12e803090b09[i])) {
      player scripted_widgets::destroy(var_242f12e803090b09[i]);
    }
  }

  autotests::function_d84657f448aaeef6("Can create again after capacity cleanup", player scripted_widgets::create("autotest_scripted_widget", "scripted_widget_golden_template"), "scripts/autotests/test_scripted_widgets.gsc", 118);
  player scripted_widgets::destroy("autotest_scripted_widget");
}

function function_5c52aa04270396c5(player) {
  for(i = 0; i < 128; i++) {
    ref = "autotest_scripted_widget_capacity_" + i;

    if(player scripted_widgets::is_active(ref)) {
      player scripted_widgets::destroy(ref);
    }
  }

  var_200c30f5af30e49e = "autotest_scripted_widget_capacity_" + "overflow";

  if(player scripted_widgets::is_active(var_200c30f5af30e49e)) {
    player scripted_widgets::destroy(var_200c30f5af30e49e);
  }
}