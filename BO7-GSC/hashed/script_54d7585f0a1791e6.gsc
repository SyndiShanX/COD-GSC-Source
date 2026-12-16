/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54d7585f0a1791e6.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_9154afce9aa785d8;

function function_43afee96b40257ac(vehicle, var_b9afd546643c3860, var_422df52d9ccf0272 = 0) {
  if(var_b9afd546643c3860 && vehicle.var_7493baa2cd62443 != 83) {
    if(vehicle utility::function_9f2c41c1dcc8c94("single", "vehicle_unusable") && vehicle.health > 50) {
      if(var_422df52d9ccf0272) {
        vehicle.var_e80954486df087be = gettime();
      }

      vehicle utility::function_7c10ea82c1e305b8("single", "vehicle_use");
      function_2d7ec1832d72a38f(vehicle, 0);
      vehicle notify(#"hash_8c5d9655be6145c9");

      foreach(player in level.players) {
        player notify(#"exit_pluto_repair_hud");
      }
    }

    return;
  }

  if(vehicle utility::function_9f2c41c1dcc8c94("single", "vehicle_use")) {
    vehicle utility::function_7c10ea82c1e305b8("single", "vehicle_unusable");

    if(vehicle.currentstate > 0) {
      function_2d7ec1832d72a38f(vehicle, 1);
    }
  }
}

function function_2d7ec1832d72a38f(vehicle, damaged) {
  if(damaged) {
    if(vehicle utility::function_9f2c41c1dcc8c94("plutoDamage", "disabled")) {
      vehicle utility::function_7c10ea82c1e305b8("plutoDamage", "enabled");
    }

    return;
  }

  if(vehicle utility::function_9f2c41c1dcc8c94("plutoDamage", "enabled")) {
    vehicle utility::function_7c10ea82c1e305b8("plutoDamage", "disabled");
  }
}

function private function_d5ded137742206c3() {
  return self.health == 50;
}