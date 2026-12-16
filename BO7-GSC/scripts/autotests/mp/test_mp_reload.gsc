/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_reload.gsc
***************************************************/

#using script_117af1647d87ca8e;
#using script_2bf5529af94c9a0;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_ammo;

#namespace test_mp_reload;

function event_handler[testautomation] main() {
  autotests::function_af110396fd3e2290(#"test_mp_reload", #"GP", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function private setup() {
  autotests::function_5c8c87763724c132();
  player = autotests_utility_player::get_player();
  autotests_utility::setup();
  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 41);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  player function_ffb0711adb6d8d0d();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player is autopiloted?", isautopilot(player), "scripts/autotests/mp/test_mp_reload.gsc", 44);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  namespace_7f6baf0172616aef::function_b080c2f496933394(player, 0);
  function_27bd6ab981830536(player);
  player item_ammo::function_a530c73bf2e2b013(0, 0, 1);
  autotests::function_236bde2f214dc486(@ "hash_4c1997b229a0a01e", -1);
  botdata = namespace_7f6baf0172616aef::function_eff1eda5936d8d57(level.autotests.var_2d8db9854390eecd.standbyposition + (100, 0, 0), player.angles);
  friendlybot = namespace_7f6baf0172616aef::function_e4afe0f2cd6331a6(player.team, botdata);
  level.autotests.var_2d8db9854390eecd.friendlybot = friendlybot;
  function_f97bc34cedfc44e4(player.origin + (0, 500, 0), player.angles * (0, 1, 0));
  level autotests_utility::function_4104f641c0755805(#"reload", "reload_finished");
  level autotests_utility::function_4104f641c0755805(#"player_vehicle_enter", "vehicle_enter");
  level autotests_utility::function_4104f641c0755805(#"player_vehicle_seat_switch", "seat_switch");
  return 1;
}

function private function_f97bc34cedfc44e4(origin, angles) {
  foreach(ref in vehicle::function_75acd2d48a8f3605(1)) {
    vehicledata = vehicle::get_data(ref);

    if(vehicledata.isboat || vehicledata.canfly) {
      continue;
    }

    vehicleref = ref;

    if(vehicledata.occupancy.seatdata.size > 1) {
      foreach(seatref, seatdata in vehicledata.occupancy.seatdata) {
        if(vehicle_occupancy::get_driver_seat() != seatref) {
          var_4d441290407e0a2f = seatref;
          break;
        }
      }

      if(var_4d441290407e0a2f) {
        break;
      }
    }
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Found a valid vehicle ref?", vehicleref, "scripts/autotests/mp/test_mp_reload.gsc", 97);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Found a valid non-driver seat ref?", var_4d441290407e0a2f, "scripts/autotests/mp/test_mp_reload.gsc", 98);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  spawndata = {
    #angles: angles, #origin: origin
  };
  vehicle = vehicle::spawn(vehicleref, spawndata);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Vehicle spawned?", vehicle, "scripts/autotests/mp/test_mp_reload.gsc", 103);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  level.autotests.var_2d8db9854390eecd.vehicle = vehicle;
  level.autotests.var_2d8db9854390eecd.var_4d441290407e0a2f = var_4d441290407e0a2f;
}

function private cleanup() {
  player = autotests_utility_player::get_player();
  namespace_7f6baf0172616aef::function_b080c2f496933394(player, 1);
  player playerexitautopilotmode();
  level autotests_utility::function_d7024dbc3f1b86f5(#"reload", "reload_finished");
  level autotests_utility::function_d7024dbc3f1b86f5(#"player_vehicle_enter", "vehicle_enter");
  level autotests_utility::function_d7024dbc3f1b86f5(#"player_vehicle_seat_switch", "seat_switch");
  namespace_5f49e8ddde5637af::function_382210a9dfaa08ce();
  player takeweapon(level.autotests.var_2d8db9854390eecd.weapon);
  level.autotests.var_2d8db9854390eecd.weapon = undefined;
  vehicle = level.autotests.var_2d8db9854390eecd.vehicle;

  if(vehicle) {
    vehicle delete();
    level.autotests.var_2d8db9854390eecd.vehicle = undefined;
  }
}

function private function_84d270815fef3dc3(player) {
  namespace_5f49e8ddde5637af::function_382210a9dfaa08ce();

  while(player isreloading()) {
    waitframe();
  }
}

function private function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player Is Alive At Test Start?", isalive(player), "scripts/autotests/mp/test_mp_reload.gsc", 148);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_c3d4a6d37e69b04b = ["prioritizeReload": {
    #var_8b1e3724fd2348f0: 1, #tapToInteract: 0
  }, "prioritizeInteract": {
    #var_8b1e3724fd2348f0: 1, #tapToInteract: 1
  }, "tapToInteract": {
    #var_8b1e3724fd2348f0: 0, #tapToInteract: 1
  }, "tapToReload": {
    #var_8b1e3724fd2348f0: 0, #tapToInteract: 0
  }];
  friendlybot = level.autotests.var_2d8db9854390eecd.friendlybot;
  var_2b6e871fe08f93da = var_c3d4a6d37e69b04b["tapToReload"];
  autotests::function_4ddb63d6ba60493b("Does reload work with tap (DEFAULT_RELOAD_TAP)?");
  var_e0643153a905428 = function_e87b39c22a3d0f12(player, 0, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does reload work with tap (DEFAULT_RELOAD_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 166);
  autotests::function_6bea76bb2060a98a("Does reload work with tap (DEFAULT_RELOAD_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Does reload work with holding (DEFAULT_RELOAD_TAP)?");
  var_e0643153a905428 = function_e87b39c22a3d0f12(player, 1, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does reload work with holding (DEFAULT_RELOAD_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 167);
  autotests::function_6bea76bb2060a98a("Does reload work with holding (DEFAULT_RELOAD_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("ItemConflict: Does reload work with tap (DEFAULT_RELOAD_TAP)?");
  var_e0643153a905428 = function_b743f4c54874359f(player, 0, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("ItemConflict: Does reload work with tap (DEFAULT_RELOAD_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 168);
  autotests::function_6bea76bb2060a98a("ItemConflict: Does reload work with tap (DEFAULT_RELOAD_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("ItemConflict: Does reload NOT work with hold (DEFAULT_RELOAD_TAP)?");
  var_e0643153a905428 = function_b743f4c54874359f(player, 1, 0, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("ItemConflict: Does reload NOT work with hold (DEFAULT_RELOAD_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 169);
  autotests::function_6bea76bb2060a98a("ItemConflict: Does reload NOT work with hold (DEFAULT_RELOAD_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleInsideConflict: Does reload work with tap (DEFAULT_RELOAD_TAP)?");
  var_e0643153a905428 = function_ab375480415cba39(friendlybot, 0, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleInsideConflict: Does reload work with tap (DEFAULT_RELOAD_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 170);
  autotests::function_6bea76bb2060a98a("VehicleInsideConflict: Does reload work with tap (DEFAULT_RELOAD_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleInsideConflict: Does reload NOT work with hold (DEFAULT_RELOAD_TAP)?");
  var_e0643153a905428 = function_ab375480415cba39(friendlybot, 1, 0, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleInsideConflict: Does reload NOT work with hold (DEFAULT_RELOAD_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 171);
  autotests::function_6bea76bb2060a98a("VehicleInsideConflict: Does reload NOT work with hold (DEFAULT_RELOAD_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleOutsideConflict: Does reload work with tap (DEFAULT_RELOAD_TAP)?");
  var_e0643153a905428 = function_3a7a50f76d681ef2(player, 0, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleOutsideConflict: Does reload work with tap (DEFAULT_RELOAD_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 172);
  autotests::function_6bea76bb2060a98a("VehicleOutsideConflict: Does reload work with tap (DEFAULT_RELOAD_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleOutsideConflict: Does reload NOT work with hold (DEFAULT_RELOAD_TAP)?");
  var_e0643153a905428 = function_3a7a50f76d681ef2(player, 1, 0, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleOutsideConflict: Does reload NOT work with hold (DEFAULT_RELOAD_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 173);
  autotests::function_6bea76bb2060a98a("VehicleOutsideConflict: Does reload NOT work with hold (DEFAULT_RELOAD_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  var_2b6e871fe08f93da = var_c3d4a6d37e69b04b["tapToInteract"];
  autotests::function_4ddb63d6ba60493b("Does reload NOT work with tap (USE_TAP)?");
  var_e0643153a905428 = function_e87b39c22a3d0f12(player, 0, 0, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does reload NOT work with tap (USE_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 176);
  autotests::function_6bea76bb2060a98a("Does reload NOT work with tap (USE_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Does reload work with hold (USE_TAP)?");
  var_e0643153a905428 = function_e87b39c22a3d0f12(player, 1, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does reload work with hold (USE_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 177);
  autotests::function_6bea76bb2060a98a("Does reload work with hold (USE_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("ItemConflict: Does reload NOT work with tap (USE_TAP)?");
  var_e0643153a905428 = function_b743f4c54874359f(player, 0, 0, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("ItemConflict: Does reload NOT work with tap (USE_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 178);
  autotests::function_6bea76bb2060a98a("ItemConflict: Does reload NOT work with tap (USE_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("ItemConflict: Does reload work with hold (USE_TAP)?");
  var_e0643153a905428 = function_b743f4c54874359f(player, 1, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("ItemConflict: Does reload work with hold (USE_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 179);
  autotests::function_6bea76bb2060a98a("ItemConflict: Does reload work with hold (USE_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleInsideConflict: Does reload NOT work with tap (USE_TAP)?");
  var_e0643153a905428 = function_ab375480415cba39(friendlybot, 0, 0, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleInsideConflict: Does reload NOT work with tap (USE_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 180);
  autotests::function_6bea76bb2060a98a("VehicleInsideConflict: Does reload NOT work with tap (USE_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleInsideConflict: Does reload work with hold (USE_TAP)?");
  var_e0643153a905428 = function_ab375480415cba39(friendlybot, 1, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleInsideConflict: Does reload work with hold (USE_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 181);
  autotests::function_6bea76bb2060a98a("VehicleInsideConflict: Does reload work with hold (USE_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleOutsideConflict: Does reload NOT work with tap (USE_TAP)?");
  var_e0643153a905428 = function_3a7a50f76d681ef2(player, 0, 0, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleOutsideConflict: Does reload NOT work with tap (USE_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 182);
  autotests::function_6bea76bb2060a98a("VehicleOutsideConflict: Does reload NOT work with tap (USE_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleOutsideConflict: Does reload work with hold (USE_TAP)?");
  var_e0643153a905428 = function_3a7a50f76d681ef2(player, 1, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleOutsideConflict: Does reload work with hold (USE_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 183);
  autotests::function_6bea76bb2060a98a("VehicleOutsideConflict: Does reload work with hold (USE_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  var_2b6e871fe08f93da = var_c3d4a6d37e69b04b["prioritizeInteract"];
  autotests::function_4ddb63d6ba60493b("Does reload work with tap (CONTEXTUAL_TAP)?");
  var_e0643153a905428 = function_e87b39c22a3d0f12(player, 1, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does reload work with tap (CONTEXTUAL_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 186);
  autotests::function_6bea76bb2060a98a("Does reload work with tap (CONTEXTUAL_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Does reload work with hold (CONTEXTUAL_TAP)?");
  var_e0643153a905428 = function_e87b39c22a3d0f12(player, 1, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does reload work with hold (CONTEXTUAL_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 187);
  autotests::function_6bea76bb2060a98a("Does reload work with hold (CONTEXTUAL_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("ItemConflict: Does reload NOT work with tap (CONTEXTUAL_TAP)?");
  var_e0643153a905428 = function_b743f4c54874359f(player, 0, 0, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("ItemConflict: Does reload NOT work with tap (CONTEXTUAL_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 188);
  autotests::function_6bea76bb2060a98a("ItemConflict: Does reload NOT work with tap (CONTEXTUAL_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("ItemConflict: Does reload work with hold (CONTEXTUAL_TAP)?");
  var_e0643153a905428 = function_b743f4c54874359f(player, 1, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("ItemConflict: Does reload work with hold (CONTEXTUAL_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 189);
  autotests::function_6bea76bb2060a98a("ItemConflict: Does reload work with hold (CONTEXTUAL_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleInsideConflict: Does reload work with hold (CONTEXTUAL_TAP)?");
  var_e0643153a905428 = function_ab375480415cba39(friendlybot, 1, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleInsideConflict: Does reload work with hold (CONTEXTUAL_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 190);
  autotests::function_6bea76bb2060a98a("VehicleInsideConflict: Does reload work with hold (CONTEXTUAL_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleInsideConflict: Does reload work NOT with tap (CONTEXTUAL_TAP)?");
  var_e0643153a905428 = function_ab375480415cba39(friendlybot, 0, 0, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleInsideConflict: Does reload work NOT with tap (CONTEXTUAL_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 191);
  autotests::function_6bea76bb2060a98a("VehicleInsideConflict: Does reload work NOT with tap (CONTEXTUAL_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleOutsideConflict: Does reload work with hold (CONTEXTUAL_TAP)?");
  var_e0643153a905428 = function_3a7a50f76d681ef2(player, 1, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleOutsideConflict: Does reload work with hold (CONTEXTUAL_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 192);
  autotests::function_6bea76bb2060a98a("VehicleOutsideConflict: Does reload work with hold (CONTEXTUAL_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleOutsideConflict: Does reload work NOT work with tap (CONTEXTUAL_TAP)?");
  var_e0643153a905428 = function_3a7a50f76d681ef2(player, 0, 0, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleOutsideConflict: Does reload work NOT work with tap (CONTEXTUAL_TAP)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 193);
  autotests::function_6bea76bb2060a98a("VehicleOutsideConflict: Does reload work NOT work with tap (CONTEXTUAL_TAP)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  var_2b6e871fe08f93da = var_c3d4a6d37e69b04b["prioritizeReload"];
  autotests::function_4ddb63d6ba60493b("Does reload work with tap (CONTEXTUAL_RELOAD)?");
  var_e0643153a905428 = function_e87b39c22a3d0f12(player, 1, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does reload work with tap (CONTEXTUAL_RELOAD)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 196);
  autotests::function_6bea76bb2060a98a("Does reload work with tap (CONTEXTUAL_RELOAD)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Does reload work with hold (CONTEXTUAL_RELOAD)?");
  var_e0643153a905428 = function_e87b39c22a3d0f12(player, 1, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Does reload work with hold (CONTEXTUAL_RELOAD)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 197);
  autotests::function_6bea76bb2060a98a("Does reload work with hold (CONTEXTUAL_RELOAD)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("ItemConflict: Does reload work with tap (CONTEXTUAL_RELOAD)?");
  var_e0643153a905428 = function_b743f4c54874359f(player, 0, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("ItemConflict: Does reload work with tap (CONTEXTUAL_RELOAD)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 198);
  autotests::function_6bea76bb2060a98a("ItemConflict: Does reload work with tap (CONTEXTUAL_RELOAD)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("ItemConflict: Does reload NOT work with hold (CONTEXTUAL_RELOAD)?");
  var_e0643153a905428 = function_b743f4c54874359f(player, 1, 0, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("ItemConflict: Does reload NOT work with hold (CONTEXTUAL_RELOAD)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 199);
  autotests::function_6bea76bb2060a98a("ItemConflict: Does reload NOT work with hold (CONTEXTUAL_RELOAD)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleInsideConflict: Does reload work with tap (CONTEXTUAL_RELOAD)?");
  var_e0643153a905428 = function_ab375480415cba39(friendlybot, 0, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleInsideConflict: Does reload work with tap (CONTEXTUAL_RELOAD)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 200);
  autotests::function_6bea76bb2060a98a("VehicleInsideConflict: Does reload work with tap (CONTEXTUAL_RELOAD)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleInsideConflict: Does reload NOT work with hold (CONTEXTUAL_RELOAD)?");
  var_e0643153a905428 = function_ab375480415cba39(friendlybot, 1, 0, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleInsideConflict: Does reload NOT work with hold (CONTEXTUAL_RELOAD)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 201);
  autotests::function_6bea76bb2060a98a("VehicleInsideConflict: Does reload NOT work with hold (CONTEXTUAL_RELOAD)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleOutsideConflict: Does reload work with tap (CONTEXTUAL_RELOAD)?");
  var_e0643153a905428 = function_3a7a50f76d681ef2(player, 0, 1, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleOutsideConflict: Does reload work with tap (CONTEXTUAL_RELOAD)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 202);
  autotests::function_6bea76bb2060a98a("VehicleOutsideConflict: Does reload work with tap (CONTEXTUAL_RELOAD)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("VehicleOutsideConflict: Does reload NOT work with hold (CONTEXTUAL_RELOAD)?");
  var_e0643153a905428 = function_3a7a50f76d681ef2(player, 1, 0, var_2b6e871fe08f93da) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("VehicleOutsideConflict: Does reload NOT work with hold (CONTEXTUAL_RELOAD)?", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_reload.gsc", 203);
  autotests::function_6bea76bb2060a98a("VehicleOutsideConflict: Does reload NOT work with hold (CONTEXTUAL_RELOAD)?");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return 0;
}

function private function_e87b39c22a3d0f12(player, var_8efd3824e6dd9ffc, var_8d7b23d9053b2a9, settings) {
  player function_349ee393ea6dba7e("use_reload_cfg", settings.tapToInteract);
  player function_349ee393ea6dba7e("use_reload_contextual_cfg_disable", !settings.var_8b1e3724fd2348f0);
  waitframe();
  autotests_utility::flag_clear("reload_finished");
  weapon = player getcurrentweapon();
  ammoclip = player getweaponammoclip(weapon);
  player setweaponammoclip(weapon, ammoclip - 1);
  var_984b1e514b61cb = var_8efd3824e6dd9ffc ? 1 : 0;
  player botpressbutton("use", var_984b1e514b61cb);
  reloadstarted = player utility::waittill_any_in_array_or_timeout(["reload_start"], 1 + var_984b1e514b61cb) != "timeout";
  var_c827cc0689553b79 = 0;

  if(reloadstarted) {
    var_c827cc0689553b79 = autotests_utility::flag_wait_or_timeout("reload_finished", 4) != "timeout";
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6(var_8d7b23d9053b2a9 ? "Started reload?" : "Didn't start reload?", reloadstarted == var_8d7b23d9053b2a9, "scripts/autotests/mp/test_mp_reload.gsc", 246);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6(var_8d7b23d9053b2a9 ? "Finished reload?" : "Didn't finish reload?", var_c827cc0689553b79 == var_8d7b23d9053b2a9, "scripts/autotests/mp/test_mp_reload.gsc", 247);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_84d270815fef3dc3(player);
}

function private function_b743f4c54874359f(player, var_8efd3824e6dd9ffc, var_8d7b23d9053b2a9, settings) {
  player setOrigin(level.autotests.var_2d8db9854390eecd.testposition);

  if(!common_item::items_isenabled()) {
    return 5;
  }

  var_35a0d33d42f16f6d = namespace_5f49e8ddde5637af::function_923f6b80a7d17409("ar", 0);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("AR weapon item bundle found?", var_35a0d33d42f16f6d, "scripts/autotests/mp/test_mp_reload.gsc", 272);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  spawnposition = player.origin + vectornormalize2(anglesToForward(player.angles)) * 50;
  spawnoptions = common_item::function_bc5ff2958b71a708(spawnposition);
  item = common_item::function_61c2c0251e742ffd(var_35a0d33d42f16f6d, undefined, spawnoptions);
  player autotests_utility_player::function_81ff5eca0d622fb9(spawnposition);
  function_e87b39c22a3d0f12(player, var_8efd3824e6dd9ffc, var_8d7b23d9053b2a9, settings);
  player setOrigin(level.autotests.var_2d8db9854390eecd.standbyposition);
}

function private function_ab375480415cba39(bot, var_8efd3824e6dd9ffc, var_8d7b23d9053b2a9, settings) {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player is a bot?", isbot(bot), "scripts/autotests/mp/test_mp_reload.gsc", 301);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests_utility::flag_clear("vehicle_enter");
  autotests_utility::flag_clear("seat_switch");
  vehicle = level.autotests.var_2d8db9854390eecd.vehicle;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Vehicle still spawned?", vehicle, "scripts/autotests/mp/test_mp_reload.gsc", 307);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests_utility_player::get_player() autotests_utility_player::function_81ff5eca0d622fb9(vehicle.origin);
  thread vehicle_occupancy::enter(vehicle, vehicle_occupancy::get_driver_seat(), bot);
  var_2cb91e10a1f23349 = autotests_utility::flag_wait_or_timeout("vehicle_enter", 2) != "timeout";
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bot entered vehicle?", bot vehicle::is_in_vehicle() && var_2cb91e10a1f23349, "scripts/autotests/mp/test_mp_reload.gsc", 312);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_4d441290407e0a2f = level.autotests.var_2d8db9854390eecd.var_4d441290407e0a2f;
  thread vehicle_occupancy::enter(vehicle, var_4d441290407e0a2f, bot);
  var_342a2ce1e96775d2 = autotests_utility::flag_wait_or_timeout("seat_switch", 1) != "timeout";
  var_ca9acaf4ed3590a1 = vehicle_occupancy::function_604f6aa3a5ef5250(vehicle, var_4d441290407e0a2f);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bot switched seat?", var_ca9acaf4ed3590a1 == bot && var_342a2ce1e96775d2, "scripts/autotests/mp/test_mp_reload.gsc", 320);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_e87b39c22a3d0f12(bot, var_8efd3824e6dd9ffc, var_8d7b23d9053b2a9, settings);

  if(var_8d7b23d9053b2a9) {
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bot still in vehicle?", bot vehicle::is_in_vehicle(), "scripts/autotests/mp/test_mp_reload.gsc", 326);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  } else {
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bot NOT in vehicle?", !bot vehicle::is_in_vehicle(), "scripts/autotests/mp/test_mp_reload.gsc", 330);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  vehicle_occupancy::exit(vehicle, var_4d441290407e0a2f, bot, undefined, 1);

  if(var_8d7b23d9053b2a9) {
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bot exited vehicle?", !bot vehicle::is_in_vehicle(), "scripts/autotests/mp/test_mp_reload.gsc", 337);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }

  bot setOrigin(level.autotests.var_2d8db9854390eecd.standbyposition + (100, 0, 0));
}

function private function_3a7a50f76d681ef2(player, var_8efd3824e6dd9ffc, var_8d7b23d9053b2a9, settings) {
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Player isn't a bot?", isbot(player), "scripts/autotests/mp/test_mp_reload.gsc", 356);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests_utility::flag_clear("vehicle_enter");
  autotests_utility::flag_clear("seat_switch");
  vehicle = level.autotests.var_2d8db9854390eecd.vehicle;
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Vehicle still spawned?", vehicle, "scripts/autotests/mp/test_mp_reload.gsc", 362);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  exit = vehicle_occupancy::function_759b1ac7685fb992(vehicle, player, vehicle_occupancy::get_driver_seat());
  player setOrigin(exit.origin);
  player autotests_utility_player::function_81ff5eca0d622fb9(vehicle.origin);
  function_e87b39c22a3d0f12(player, var_8efd3824e6dd9ffc, var_8d7b23d9053b2a9, settings);

  if(var_8d7b23d9053b2a9) {
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player NOT in vehicle?", !player vehicle::is_in_vehicle(), "scripts/autotests/mp/test_mp_reload.gsc", 372);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  } else {
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player in vehicle?", player vehicle::is_in_vehicle(), "scripts/autotests/mp/test_mp_reload.gsc", 376);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    vehicle_occupancy::exit(vehicle, vehicle_occupancy::get_driver_seat(), player, undefined, 1);

    if(var_8d7b23d9053b2a9) {
      var_63a718d91714219d = autotests::function_d84657f448aaeef6("Bot exited vehicle?", !player vehicle::is_in_vehicle(), "scripts/autotests/mp/test_mp_reload.gsc", 382);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }
    }
  }

  player setOrigin(level.autotests.var_2d8db9854390eecd.standbyposition);
}

function private function_27bd6ab981830536(player) {
  if(common_item::items_isenabled()) {
    var_35a0d33d42f16f6d = namespace_5f49e8ddde5637af::function_923f6b80a7d17409("ar", 0);
    var_63a718d91714219d = autotests::function_d84657f448aaeef6("AR weapon item bundle found?", var_35a0d33d42f16f6d, "scripts/autotests/mp/test_mp_reload.gsc", 394);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    spawnoptions = common_item::function_65c7b093a7001815((0, 0, 0));
    item = common_item::function_61c2c0251e742ffd(var_35a0d33d42f16f6d, undefined, spawnoptions);
    player common_item::function_2b5e2ff57d5f392(item, 0);
    level.autotests.var_2d8db9854390eecd.weapon = item.weaponobj;
  } else {
    [weaponref, var_46d66dac8682e093] = autotests_utility::function_fc09add23c4398c1("ar", 0);
    weapon = weapon::buildweapon(weaponref);
    player giveweapon(weapon);
    player inventory_utility::domonitoredweaponswitch(weapon, 1, 1, 1);
  }

  player waittill(#"weapon_change");
  wait 1;
}