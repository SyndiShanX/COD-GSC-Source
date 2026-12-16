/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_72d1ece3cbd0884a.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\loot\common_item;

#namespace namespace_4bd17a2ee56036fa;

function private autoexec __init__system__() {
  system::register(#"hash_8a037cde6809e34c", #"common_item", &function_ec0d4ae21fd84a0d, undefined);
}

function function_5cfef02beb796343(var_ed6776268b85883e) {
  if(!var_ed6776268b85883e || !common_item::items_isenabled()) {
    return;
  }

  if(!isDefined(level.commonitem.var_d477430b22cb1a46)) {
    level.commonitem.var_d477430b22cb1a46 = [];
  }

  level.commonitem.var_d477430b22cb1a46[level.commonitem.var_d477430b22cb1a46.size] = var_ed6776268b85883e;
}

function private function_ec0d4ae21fd84a0d() {
  if(!common_item::items_isenabled()) {
    return;
  }

  level.commonitem.var_7eb2e960f9f5eb33 = [];
  level.commonitem.var_fe191256b91b933b = [];
  callback::add(#"player_vehicle_enter", &function_1becb8455ab9713);
  callback::add(#"player_vehicle_exit", &function_548698841741aeda);
  callback::add(#"player_disconnect", &onplayerdisconnect);
  utility::registersharedfunc(#"hash_8a037cde6809e34c", #"hash_d0eb6ec4fdca3ecc", &function_8dfc5cb021d86355);
}

function private function_8dfc5cb021d86355(itembundlename) {
  itembundle = getscriptbundlefieldvalues(itembundlename, [#"subtype", #"scriptable", #"hash_8efed935bb4161a"]);

  if(!isDefined(level.commonitem.var_d477430b22cb1a46) || !arraycontains(level.commonitem.var_d477430b22cb1a46, itembundle.subtype)) {
    return;
  }

  if(itembundle.scriptable && !arraycontains(level.commonitem.var_7eb2e960f9f5eb33, itembundle.scriptable)) {
    level.commonitem.var_7eb2e960f9f5eb33[level.commonitem.var_7eb2e960f9f5eb33.size] = itembundle.scriptable;
  }

  if(itembundle.perplayerscriptable && !arraycontains(level.commonitem.var_7eb2e960f9f5eb33, itembundle.perplayerscriptable)) {
    level.commonitem.var_7eb2e960f9f5eb33[level.commonitem.var_7eb2e960f9f5eb33.size] = itembundle.perplayerscriptable;
  }
}

function private onplayerdisconnect(params) {
  if(!isPlayer(self)) {
    return;
  }

  playerent = self getentitynumber();

  foreach(key in getarraykeys(level.commonitem.var_fe191256b91b933b)) {
    if(level.commonitem.var_fe191256b91b933b[key][playerent]) {
      function_953bf97e4969ad89(playerent, key);
      break;
    }
  }
}

function private function_1becb8455ab9713(params) {
  vehicle = params.vehicle;

  if(!vehicle) {
    return;
  }

  vehicleent = vehicle getentitynumber();

  if(level.commonitem.var_fe191256b91b933b[vehicleent]) {
    return;
  }

  player = params.player;

  if(!isPlayer(player)) {
    return;
  }

  level.commonitem.var_fe191256b91b933b[vehicleent] = [];
  level thread function_a9c970fc8b0fe599(vehicle);
  level.commonitem.var_fe191256b91b933b[vehicleent][player getentitynumber()] = gettime();
}

function private function_548698841741aeda(params) {
  vehicle = params.vehicle;

  if(!vehicle) {
    return;
  }

  vehicleent = vehicle getentitynumber();

  if(!level.commonitem.var_fe191256b91b933b[vehicleent]) {
    return;
  }

  player = params.player;

  if(!isPlayer(player)) {
    return;
  }

  playerent = player getentitynumber();
  function_953bf97e4969ad89(playerent, vehicleent);
}

function private function_953bf97e4969ad89(playerent, vehicleent) {
  if(!isDefined(playerent)) {
    return;
  }

  if(!isDefined(vehicleent)) {
    return;
  }

  level.commonitem.var_fe191256b91b933b[vehicleent][playerent] = undefined;

  if(level.commonitem.var_fe191256b91b933b[vehicleent].size == 0) {
    level.commonitem.var_fe191256b91b933b[vehicleent] = undefined;
    vehicle = level.vehicle.all[vehicleent];

    if(!vehicle) {
      return;
    }

    vehicle notify(#"hash_665660bf33e23ad5");
  }
}

function private function_a9c970fc8b0fe599(vehicle) {
  vehicle endon(#"death");
  vehicle endon(#"hash_665660bf33e23ad5");
  var_d2d755f88b7f7a7a = function_decb653c5689e4ca(vehicle.model);
  var_d2d755f88b7f7a7a += (15, 15, 25);

  while(true) {
    wait 0.25;

    if(!isDefined(vehicle)) {
      return;
    }

    driver = vehicle_occupancy::get_driver(vehicle);

    if(!isPlayer(driver)) {
      continue;
    }

    var_9b8039cbd7c4dfd5 = vehicle function_48cbebbf2007bfd1();
    var_29fc63bf79c91d2f = vectorlerp(var_9b8039cbd7c4dfd5["min"], var_9b8039cbd7c4dfd5["max"], 0.5);
    var_33116650bb8f92fd = length((var_9b8039cbd7c4dfd5["max"] - var_9b8039cbd7c4dfd5["min"]) * 0.5);
    var_274250e263da3fe8 = anglestoaxis(vehicle.angles);
    var_3fb094d2203f83cc = [var_274250e263da3fe8["forward"], var_274250e263da3fe8["right"], var_274250e263da3fe8["up"]];
    scriptables = getlootscriptablearrayinradius(undefined, undefined, var_29fc63bf79c91d2f, var_33116650bb8f92fd);

    foreach(scriptable in scriptables) {
      if(!scriptable getscriptableisusableonanypart() || !arraycontains(level.commonitem.var_7eb2e960f9f5eb33, getxhashasset(scriptable.type))) {
        continue;
      }

      collision = 1;
      var_c503eb263a92acdc = scriptable.origin - var_29fc63bf79c91d2f;

      for(i = 0; i <= 2; i++) {
        var_d56a855b177e74b7 = abs(vectordot(var_3fb094d2203f83cc[i], var_c503eb263a92acdc));

        if(var_d56a855b177e74b7 > var_d2d755f88b7f7a7a[i]) {
          collision = 0;
          break;
        }
      }

      if(!collision) {
        continue;
      }

      if(scriptable.var_7a65426f252841e7) {
        foreach(player in vehicle.occupants) {
          if(scriptable.owningplayer == player) {
            common_item::function_22b9c8f7c5be4264(scriptable, undefined, undefined, player, 1);
            break;
          }
        }

        if(!isDefined(scriptable)) {
          continue;
        }

        foreach(player in level.players) {
          if(player getmovingplatformparent() == vehicle && scriptable.owningplayer == player) {
            common_item::function_22b9c8f7c5be4264(scriptable, undefined, undefined, player, 1);
            break;
          }
        }

        continue;
      }

      common_item::function_22b9c8f7c5be4264(scriptable, undefined, undefined, driver, 1);
    }
  }
}