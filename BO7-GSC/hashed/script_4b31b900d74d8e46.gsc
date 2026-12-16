/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4b31b900d74d8e46.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\common\vehicle_code;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_roads;

#namespace namespace_3fe1057f5d8d8c5b;

function function_4c4fe14972e5e7ef() {
  level notify(#"hash_be8e5afbb04ffcb4");
  level endon(#"hash_be8e5afbb04ffcb4");
  setdvarifuninitialized(@ "hash_22242920a0122649", 0);
  setdvarifuninitialized(@ "hash_c2abbfaf6092dd2e", 0);

  while(true) {
    wait 1;
    var_2549376966b90793 = getdvarint(@ "hash_22242920a0122649", 0);

    if(var_2549376966b90793 > 0) {
      function_94b31380eba1162c(var_2549376966b90793, 100);
      setDvar(@ "hash_22242920a0122649", 0);
    }

    var_268981267c2ce916 = getdvarint(@ "hash_c2abbfaf6092dd2e", 0);

    if(var_268981267c2ce916 > 0) {
      function_94b31380eba1162c(var_268981267c2ce916, 5);
    }
  }
}

function private function_a808414113110094() {
  validvehicles = [];

  if(isDefined(level.vehicle)) {
    foreach(vehicles in level.vehicle.instances) {
      foreach(vehicle in vehicles) {
        if(isDefined(vehicle) && vehicle_interact::function_ecedc4c793a25cb(vehicle) && !isDefined(vehicle_occupancy::get_driver(vehicle))) {
          validvehicles[validvehicles.size] = vehicle;
        }
      }
    }
  }

  return validvehicles;
}

function private function_94b31380eba1162c(var_d414a292d83e6c47, var_c57221150e78f57b) {
  if(!isDefined(level.players)) {
    return;
  }

  var_5e0fea13bf18adc8 = [];

  foreach(player in level.players) {
    if(!isbot(player) && isalive(player)) {
      var_5e0fea13bf18adc8[var_5e0fea13bf18adc8.size] = player;
    }
  }

  if(var_5e0fea13bf18adc8.size == 0) {
    return;
  }

  selectedplayer = var_5e0fea13bf18adc8[randomint(var_5e0fea13bf18adc8.size)];
  function_c1b8c0761ada67e3(selectedplayer.origin, 800, var_d414a292d83e6c47, var_c57221150e78f57b);
}

function private function_c1b8c0761ada67e3(position, radius, var_d414a292d83e6c47, var_c57221150e78f57b) {
  var_55bab21b6d3cec98 = function_a808414113110094();

  if(!isDefined(var_55bab21b6d3cec98) || var_55bab21b6d3cec98.size == 0) {
    return;
  }

  var_55bab21b6d3cec98 = utility::array_randomize(var_55bab21b6d3cec98);

  if(!isDefined(var_d414a292d83e6c47) || var_d414a292d83e6c47 > var_55bab21b6d3cec98.size) {
    var_d414a292d83e6c47 = var_55bab21b6d3cec98.size;
  }

  navpoints = getrandomnavpoints(position, radius, var_d414a292d83e6c47);

  if(!isDefined(navpoints) || navpoints.size <= 0) {
    navpoints = [position];
  }

  for(vehicleindex = 0; vehicleindex < var_d414a292d83e6c47; vehicleindex++) {
    var_55bab21b6d3cec98[vehicleindex] thread testbotvehicles_movetoposition(navpoints[randomint(navpoints.size)], var_c57221150e78f57b);
  }
}

function private testbotvehicles_movetoposition(position, var_c57221150e78f57b, debugdraw) {
  self notify(#"hash_9e0e844928071d23");
  self endon(#"hash_9e0e844928071d23");
  self endon(#"death_or_disconnect");
  self endon(#"near_goal");
  function_a1723a2086ec605b(self);

  for(var_d56521e62bf9fdf5 = 0; var_d56521e62bf9fdf5 < var_c57221150e78f57b; var_d56521e62bf9fdf5++) {
    var_9ed6c85de846a97c = isnavmeshloaded("vehicle_large");
    var_7f0e92a7d2b854b2 = isnavmeshloaded("zombie_large");
    navmeshlayer = var_9ed6c85de846a97c ? "vehicle_large" : var_7f0e92a7d2b854b2 ? "zombie_large" : undefined;
    splinepoints = self findsplinepath(self.origin, position, 150, 250, 100, anglesToForward(self.angles), (0, 0, 0), 300, 0.8, 0, 1, undefined, 0, 1);

    if(isDefined(splinepoints) && debugdraw) {
      thread vehicle_roads::function_2b723e6a5a86a006(splinepoints, isDefined(navmeshlayer) ? (1, 1, 1) : (1, 0, 0));
      thread vehicle_roads::function_8437fc8203abb755(navmeshlayer);
    }

    utility::waittill_any("navspline_interrupted", "path_blocked");
  }
}

function private function_a1723a2086ec605b(vehicle) {
  if(!vehicle hascomponent("p2p")) {
    vehicle addcomponent("p2p");
  }

  if(!vehicle hascomponent("path")) {
    vehicle addcomponent("path");
  }

  if(!vehicle hascomponent("animator")) {
    vehicle addcomponent("animator");
  }

  vehicle setconfigvalue("p2p", "checkStuck", 0);
  vehicle setconfigvalue("p2p", "brakeAtGoal", 1);
  vehicle setconfigvalue("p2p", "automaticNormal", 1);
  vehicle setconfigvalue("p2p", "brakeOnGoalGasbrake", 1);
  vehicle setconfigvalue("p2p", "goalPoint", vehicle.origin);
  vehicle setconfigvalue("p2p", "goalThreshold", 200);
  vehicle setconfigvalue("p2p", "throttleSpeedClose", 1);
  vehicle setconfigvalue("p2p", "throttleSpeedThreshold", 1);
  vehicle setconfigvalue("p2p", "automaticFastTopspeedFraction", 1);
  vehicle setconfigvalue("p2p", "throttleSpeedFarBelow", 1);
  vehicle setconfigvalue("p2p", "throttleSpeedFarAbove", 4);
  vehicle setconfigvalue("p2p", "throttleSpeedClose", 2);
  vehicle setconfigvalue("p2p", "gasToStopMovement", 0.9);
  vehicle setconfigvalue("p2p", "steeringMultiplier", 2);
  vehicle setconfigvalue("path", "radiusToStep", 300);
  vehicle.stopping = 0;
  vehicle vehicle_code::vehicle_disable_navobstacles();
  speedips = utility::mph_to_ips(vehicle vehicle_gettopspeedforward(1));
  vehicle setconfigvalue("p2p", "manualSpeed", speedips);
}