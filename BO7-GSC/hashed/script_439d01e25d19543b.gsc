/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_439d01e25d19543b.gsc
**********************************************/

#using script_3ceee332bf1eaf4b;
#using script_5c65d346ac65390c;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_paths;
#using scripts\common\vehicle_spawn;
#using scripts\mp\gametypes\br_dmz_extract;
#using scripts\mp\loot\common_item;
#using scripts\mp\outofbounds;
#using scripts\mp\utility\debug;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\player;

#namespace namespace_6fe0f1cba107e99;

function init() {
  if(getdvarint(@ "hash_81e631c248118cd6", 1) != 1) {
    return;
  }

  level.var_1597e9e336c903e4 = getdvarint(@ "hash_62ff9f6d45bb6187", 1);
  level.palfaspawns = vehicle_spawn::function_8edce56318b85be7(%"hash_1dd941f8f4026e3");
  level.var_e7f9fdc95f1c95b6 = utility::getStructArray("palfa_fuel_spawn", "targetname");
}

function spawnpalfa() {
  if(getdvarint(@ "hash_81e631c248118cd6", 1) != 1) {
    return;
  }

  if(!isDefined(level.palfaspawns) || level.palfaspawns.size == 0 || !isDefined(level.var_e7f9fdc95f1c95b6) || level.var_e7f9fdc95f1c95b6.size == 0) {
    return;
  }

  utility::registersharedfunc(23395, #"pickedUp", &function_cddaabe218774dfa);
  palfa = vehicle::spawn(%"hash_1dd941f8f4026e3", utility::array_random(level.palfaspawns));
  palfa.fuel = 0;
  palfa.var_1f4f9d64c04f05db = 1;
  level.var_4d2e7ed6fabb4149 = palfa;

  if(game_utility::getgametype() == "dmz") {
    outofbounds::enableoobimmunity(palfa);
    palfa.onstartriding = &function_22092af35f9a6070;
    palfa.onendriding = &function_43f304a28e771643;
    palfa.ontouchoob = &function_53517169b97c148d;
  }

  if(false) {
    foreach(fuelloc in level.var_e7f9fdc95f1c95b6) {
      level thread debug::drawsphere(fuelloc.origin, 300, 10000, (1, 0, 0));
    }
  }

  level.var_e7f9fdc95f1c95b6 = utility::array_slice(sortbydistance(level.var_e7f9fdc95f1c95b6, palfa.origin), level.var_e7f9fdc95f1c95b6.size - 3);

  if(isDefined(level.wztrain_info) && isDefined(level.wztrain_info.trains["cargo_train"][4]) && isDefined(level.var_acb300d2dc16529f)) {
    struct = level.var_acb300d2dc16529f;
    level.var_e7f9fdc95f1c95b6[randomint(level.var_e7f9fdc95f1c95b6.size)] = struct;
    struct.var_6fa75f5b8ee58f35 = 1;
  }

  tospawn = getdvarint(@ "scr_emptypalfa_numgascans", 1);

  foreach(chosen in utility::array_randomize(level.var_e7f9fdc95f1c95b6)) {
    if(false) {
      level thread debug::drawsphere(chosen.origin, 100, 10000, (0, 1, 0));
    }

    if(common_item::items_isenabled()) {
      spawnoptions = common_item::function_65c7b093a7001815(chosen.origin);
      dropcount = 1;
      fuel = common_item::items_spawnitemfromscriptable("brloot_gascan_palfa", dropcount, spawnoptions);

      if(isDefined(chosen.traincar)) {
        fuel utility::scriptable_setparententity(chosen.traincar, chosen.origin, chosen.angles);
      }
    } else {
      fuel = spawnscriptable("brloot_gascan_palfa", chosen.origin, chosen.angles);

      if(isDefined(chosen.traincar)) {
        fuel utility::scriptable_setparententity(chosen.traincar, chosen.origin, chosen.angles);
      }

      pickups::registerscriptableinstance(fuel);
    }

    fuel.count = 1;
    fuel.criticalitem = 1;
    fuel.var_6fa75f5b8ee58f35 = chosen.var_6fa75f5b8ee58f35;
    tospawn -= 1;

    if(tospawn <= 0) {
      return;
    }
  }
}

function private function_22092af35f9a6070(player) {
  outofbounds::enableoobimmunity(player);
  player.ontouchoob = &function_a1bcc8acfa2996d1;
  thread function_4b71daba517300af(player.team);
}

function private function_4b71daba517300af(team) {
  wait 4;

  if(isDefined(self) && self.fuel <= 0) {
    utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_1c0eaf6c8dfc1387", team);
  }
}

function private function_43f304a28e771643(player) {
  if(isDefined(player)) {
    player.ontouchoob = undefined;

    if(!player.extracted) {
      outofbounds::disableoobimmunity(player);
    }
  }
}

function private function_cddaabe218774dfa(scriptable, player) {
  utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_5ad74ebeaa721150", player.team);
}

function function_e7ea7e530ea2a2e0() {
  if(level.var_16c2259e068dc98) {
    return;
  }

  level.var_16c2259e068dc98 = 1;

  if(!isDefined(level.var_4d2e7ed6fabb4149) || level.var_4d2e7ed6fabb4149.fuel <= 0) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(game_utility::getgametype() == "dmz") {
    utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_e823a1e335f8260", self.team);
    level.var_4d2e7ed6fabb4149 thread function_542cb9d104240798();
  }

  mtx = vehicle::function_a634e7859d837381(self, %"hash_1dd941f8f4026e3");
  vehicle::set_mtx(level.var_4d2e7ed6fabb4149, mtx);
  level.var_4d2e7ed6fabb4149.var_1f4f9d64c04f05db = undefined;
}

function private function_542cb9d104240798() {
  self endon(#"death");
  wait 60;
  occupants = vehicle_occupancy::function_8ed9bcd8e9ea74f5(self);
  utility::callsharedfunc(#"Overlord", #"hash_82f680233629c231", #"hash_5cc496b15b663886", occupants);
}

function private function_a1bcc8acfa2996d1(occupant) {
  function_53517169b97c148d(level.var_4d2e7ed6fabb4149);
}

function private function_53517169b97c148d(heli) {
  if(level.var_6c5e6fa6f9176ebe) {
    return;
  }

  level.var_6c5e6fa6f9176ebe = 1;
  exfilplayers = vehicle_occupancy::function_8ed9bcd8e9ea74f5(heli);
  br_dmz_extract::function_af200e33d843d3a2(exfilplayers);
  heli.endingvehicle = 1;
  vehicles = vehicle_getarrayinradius(heli.origin, 500, 500);

  foreach(vehicle in vehicles) {
    foreach(occupant in vehicle.occupants) {
      if(isPlayer(occupant) && player::isreallyalive(occupant)) {
        exfilplayers = arraycombineunique(exfilplayers, [occupant]);
      }
    }

    if(!vehicle.endingvehicle) {
      level thread vehicle::death(vehicle);
    }
  }

  heli.exfilpathstarted = 1;
  heli notify(#"hash_cb066c5579020915");
  info = namespace_258bbdad74becc8::function_2656673ab5dbdb77(exfilplayers, 0, 0, 0, 1);
  utility::callsharedfunc("chopper_exfil", "exfil_players", exfilplayers, info);
  vehicle_occupancy::eject_all_occupants(heli);
  waitframe();
  struct = spawnStruct();
  struct.origin = heli.origin;
  struct.angles = heli.angles;
  mtx = heli.mtx;
  vehicle::death(heli);
  newheli = vehicle::spawn(%"hash_1dd941f8f4026e3", struct);
  vehicle_interact::allow_use(newheli, 0);
  newheli vehicle_damage::set_can_damage(0);
  newheli function_d2b8ee2e1275daaf(1);
  vehicle::set_mtx(newheli, mtx);
  path = namespace_258bbdad74becc8::function_e49a3b32812fb5f4(newheli, newheli.origin + (0, 0, 1000) + 5000 * anglesToForward(newheli.angles), level.chopperexfil.heliheight, 0);
  path.origin = struct.origin;
  path.angles = struct.angles;
  newheli thread vehicle_paths::vehicle_paths_helicopter(path);

  if(false) {
    pathnode = path;

    while(isDefined(pathnode)) {
      prev = pathnode.origin;
      sphere(pathnode.origin, 200, (0, 0, 1), 0, 10000);
      pathnode = pathnode.target;

      if(isDefined(pathnode)) {
        line(pathnode.origin, prev, (0, 0, 1), 1, 0, 10000);
      }
    }
  }

  newheli.var_9dcda86f922283e3 = 1;
  newheli endon(#"death");
  wait 15;
  level thread vehicle::death(newheli);
}