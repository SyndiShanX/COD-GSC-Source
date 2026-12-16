/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\test_vehicles_seats.gsc
*****************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_omnvar_utility;
#using scripts\common\vehicle_spawn;

#namespace test_vehicles_seats;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/test_vehicles_seats.gsc", #"hash_b8cdae606e5432fa", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function private setup() {
  autotests::function_5c8c87763724c132();
  utility::flag_wait("vehicle_init_done");
  return true;
}

function private cleanup() {
  function_15e328716acd61a3();
}

function function_15e328716acd61a3() {
  if(isDefined(level.autotests.spawnedvehicles)) {
    foreach(vehicle in level.autotests.spawnedvehicles) {
      autotests::function_9b1a7c6c9511053d("Cleaning up vehicle: " + vehicle.vehiclename);
      vehicle delete();
    }

    level.autotests.spawnedvehicles = undefined;
  }

  return true;
}

function private function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  test_vehicles(function_ecf7d6c5240effb2(), player);
  return false;
}

function test_vehicles(valid_vehicles, player) {
  autotests::function_9b1a7c6c9511053d("Vehicles to test " + valid_vehicles.size);

  foreach(vehicle in valid_vehicles) {
    var_63a718d91714219d = autotests::function_36ed835262a19e53("vehicle still exists in map?", vehicle, "scripts/autotests/test_vehicles_seats.gsc", 66);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    if(!isDefined(vehicle)) {
      continue;
    }

    autotests::function_9b1a7c6c9511053d("Test vehicle " + vehicle.vehiclename);

    if(vehicle_interact::get_data(vehicle vehicle::get_ref()).var_c3d9b257664dde2a) {
      autotests::function_9b1a7c6c9511053d("Vehicle " + vehicle.vehiclename + " can't be used. Skipping it.");
      continue;
    }

    autotests::function_6e935ecca01c86b3(vehicle.vehiclename);
    autotests::function_4ddb63d6ba60493b("Seat switch ok?");
    var_e0643153a905428 = function_ce350b3703f05e27(vehicle, player) ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("Seat switch ok?", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_vehicles_seats.gsc", 82);
    autotests::function_6bea76bb2060a98a("Seat switch ok?");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  autotests::function_6e935ecca01c86b3("");
}

function private function_ce350b3703f05e27(vehicle, player) {
  allvehicleseats = vehicle_occupancy::function_8a8e1601e7e6610(vehicle);
  var_26b824fa49f8ce0c = allvehicleseats.size;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("All seats available before?", allvehicleseats.size, vehicle_occupancy::function_41d81defa67de264(vehicle).size, "scripts/autotests/test_vehicles_seats.gsc", 92);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  if(!vehicle_interact::function_ecedc4c793a25cb(vehicle)) {
    return 0;
  }

  autotests::function_9b1a7c6c9511053d("Vehicles has " + allvehicleseats.size + " seats");
  var_72af543754eb6a47 = "driver";
  var_90a444a50e6e03df = var_72af543754eb6a47;

  for(i = 0; i < var_26b824fa49f8ce0c; i++) {
    if(!isDefined(var_72af543754eb6a47)) {
      break;
    }

    autotests::function_9b1a7c6c9511053d("Trying to sit in seat " + var_72af543754eb6a47);
    thread vehicle_occupancy::enter(vehicle, var_72af543754eb6a47, player);

    if(i == 0) {
      autotests::function_5a83667c07051e27("Entered First Seat?", player, ["vehicle_enter", "enter_vehicle"], 2, "scripts/autotests/test_vehicles_seats.gsc", 116);
      driver = vehicle_occupancy::get_driver(vehicle);
      var_63a718d91714219d = autotests::function_36ed835262a19e53("Vehicle has driver?", driver, "scripts/autotests/test_vehicles_seats.gsc", 119);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }

      var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Driver is player?", driver, player, "scripts/autotests/test_vehicles_seats.gsc", 120);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }
    } else {
      autotests::function_5a83667c07051e27("Switched seat?", player, ["vehicle_change_seat"], 1, "scripts/autotests/test_vehicles_seats.gsc", 125);
    }

    seats = vehicle_occupancy::function_41d81defa67de264(vehicle).size;
    var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Only seat occupied?", var_26b824fa49f8ce0c - vehicle_occupancy::function_41d81defa67de264(vehicle).size, 1, "scripts/autotests/test_vehicles_seats.gsc", 129);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    var_63a718d91714219d = autotests::function_36ed835262a19e53("vehicle still exists after wait in seat switch test?", vehicle, "scripts/autotests/test_vehicles_seats.gsc", 131);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }

    var_90a444a50e6e03df = var_72af543754eb6a47;
    var_72af543754eb6a47 = vehicle_occupancy::function_79f80964bb18e6c6(vehicle, player, var_90a444a50e6e03df);
  }

  thread vehicle_occupancy::exit(vehicle, var_90a444a50e6e03df, player);
  autotests::function_5a83667c07051e27("Exited vehicle?", player, ["vehicle_seat_exit", "vehicle_exit"], 2, "scripts/autotests/test_vehicles_seats.gsc", 138);
  wait 2;
  var_63a718d91714219d = autotests::function_36ed835262a19e53("vehicle still exists after final wait in seat switch test?", vehicle, "scripts/autotests/test_vehicles_seats.gsc", 142);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("All seats available after?", allvehicleseats.size, vehicle_occupancy::function_41d81defa67de264(vehicle).size, "scripts/autotests/test_vehicles_seats.gsc", 144);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function function_ecf7d6c5240effb2(var_82a686028727ab67 = 0) {
  valid_vehicles = [];
  var_69fc13cf74bc6a28 = [];
  level.autotests.spawnedvehicles = [];

  if(isDefined(level.vehicle)) {
    foreach(vehicles in level.vehicle.instances) {
      foreach(vehicle in vehicles) {
        if(!isDefined(vehicle) || !vehicle_interact::function_ecedc4c793a25cb(vehicle)) {
          continue;
        }

        if(var_82a686028727ab67) {
          id = vehicle_omnvar::get_data(vehicle vehicle::get_ref()).id;

          if(!id || var_69fc13cf74bc6a28[id]) {
            continue;
          }

          var_69fc13cf74bc6a28[id] = 1;
        }

        valid_vehicles[valid_vehicles.size] = vehicle;
      }
    }
  }

  corner = level.br_level.br_mapbounds[0] ?? level.mapcorners[0].origin;
  var_d5744289084f0a11 = level.br_level.br_mapbounds[1] ?? level.mapcorners[1].origin;
  var_233fe866a28a711 = utility::sign(var_d5744289084f0a11[0] - corner[0]);
  var_233fd866a28a4de = utility::sign(var_d5744289084f0a11[1] - corner[1]);
  corner += (var_233fe866a28a711 * 10, var_233fd866a28a4de * 10, 0);
  x = corner[0];
  y = corner[1];
  stepx = var_233fe866a28a711 * 700;
  stepy = var_233fd866a28a4de * 300;

  foreach(vehicleref in vehicle::function_75acd2d48a8f3605(1)) {
    if(!isDefined(vehicle_spawn::get_data(vehicleref))) {
      continue;
    }

    var_adc992a4dd8a37cb = vehicle_occupancy::get_data(vehicleref);

    if(!(isDefined(var_adc992a4dd8a37cb.exitextents["front"]) && isDefined(var_adc992a4dd8a37cb.exitextents["back"]) && isDefined(var_adc992a4dd8a37cb.exitextents["left"]) && isDefined(var_adc992a4dd8a37cb.exitextents["right"]) && isDefined(var_adc992a4dd8a37cb.exitextents["bottom"]) && isDefined(var_adc992a4dd8a37cb.seatdata)) || var_adc992a4dd8a37cb.seatdata.size == 0) {
      continue;
    }

    if(var_82a686028727ab67) {
      id = vehicle_omnvar::get_data(vehicleref).id;

      if(!id || var_69fc13cf74bc6a28[id]) {
        continue;
      }

      var_69fc13cf74bc6a28[id] = 1;
    }

    autotests::function_9b1a7c6c9511053d("Attempting to spawn: " + vehicle::get_data(vehicleref).ref);

    while(true) {
      origin = (x, y, 0);
      x += stepx;

      if(var_233fe866a28a711 > 0 && x > var_d5744289084f0a11[0] || var_233fe866a28a711 < 0 && x < var_d5744289084f0a11[0]) {
        x = corner[0] * -1;
        y += stepy;

        if(var_233fd866a28a4de > 0 && y > var_d5744289084f0a11[1] || var_233fd866a28a4de < 0 && y < var_d5744289084f0a11[1]) {
          break;
        }
      }

      origin = vehicle::function_37bfd4038858cd15(vehicleref, origin);

      if(!origin) {
        continue;
      }

      vehicle = vehicle::spawn(vehicleref, {
        #angles: (0, 0, 0), #origin: origin
      });
      var_63a718d91714219d = autotests::function_36ed835262a19e53("Vehicle can spawn?", vehicle, "scripts/autotests/test_vehicles_seats.gsc", 230);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }

      if(isDefined(vehicle)) {
        valid_vehicles[valid_vehicles.size] = vehicle;
        level.autotests.spawnedvehicles[level.autotests.spawnedvehicles.size] = vehicle;
      }

      break;
    }

    if(var_233fd866a28a4de > 0 && y > var_d5744289084f0a11[1] || var_233fd866a28a4de < 0 && y < var_d5744289084f0a11[1]) {
      autotests::function_9b1a7c6c9511053d("Ran out of flat space on the map to spawn vehicles");
      break;
    }
  }

  return valid_vehicles;
}