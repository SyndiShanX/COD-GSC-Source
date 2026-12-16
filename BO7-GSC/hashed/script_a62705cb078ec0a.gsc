/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_a62705cb078ec0a.gsc
*********************************************/

#using script_2f2628d802eb2807;
#using script_440a6f7f2d90cc3c;
#using script_772861646614d63a;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_fortress;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\gametypes\activity_manager;
#using scripts\mp\gametypes\br_contract_manager;
#using scripts\mp\gametypes\br_dmz_radiation;
#using scripts\mp\gametypes\dmz_audio;
#using scripts\mp\gametypes\dmz_task_utils;
#using scripts\mp\utility\teams;

#namespace namespace_b0d5e7f43c6af238;

function dmztask_getspawndata(data) {
  spawnpoints = utility::getStructArray("dmz_vehicledrive_start", "targetname");
  destinations = utility::getStructArray("dmz_vehicledrive_end", "targetname");
  level.var_e40c20196da44a3 = [];

  foreach(node in destinations) {
    if(!br_dmz_radiation::function_704454416dce7454(node.origin)) {
      level.var_e40c20196da44a3[level.var_e40c20196da44a3.size] = node;
    }
  }

  scriptable::scriptable_addusedcallbackbypart("dmz_sliding_barn_door", &function_daa980c34a5280f3);
  namespace_ae33899132c54ba6::function_4357964a6b7684ca();
  level.var_209035fc1e63a988 = utility::getStructArray("heli_reinforceNode", "script_noteworthy");
  thread debug_spawnVehicle();
  activity_manager::function_f61a1f535aab4194(data, &function_9af23dc37200bdfd, spawnpoints);
}

function function_746bdfc760ec9b18() {
  return utility::getStructArray("<dev string:x24>", "<dev string:x3b>");
}

function function_9af23dc37200bdfd(activity, node) {
  task = dmz_task_utils::task_create(activity);
  task.funcs["onInit"] = &function_c0464a717224b8d2;
  task.funcs["onPlayerJoined"] = &function_1333983a5c3e60f0;
  task.funcs["onPlayerRemoved"] = &function_9db258077dfde1db;
  task.funcs["onTeamAssigned"] = &function_bb05c033d9b1cce1;
  task.funcs["onForceEnd"] = &function_6c2cab40244a08f0;
  task.funcs["onTeamStart"] = &function_d4a13d97c3baae0b;
  task.funcs["onCancel"] = &function_e928b1812cb2ba2a;
  task.ref = "dmz_vehicledrive_explore";
  task.refindex = br_contract_manager::getquesttableindex(task.ref);
  task.node = node;

  if(!isDefined(level.var_cf3c1e8f77d1ee3d)) {
    level.var_cf3c1e8f77d1ee3d = 0;
  }

  task.assignmentname = "vehicleDriveMission" + level.var_cf3c1e8f77d1ee3d;
  level.var_cf3c1e8f77d1ee3d++;
  task.numagents = 0;
  mindist = getdvarint(@ "hash_f6f97c5aeaf073ca", 30000);
  maxdist = getdvarint(@ "hash_b8ec1183dfc532cc", 60000);
  destinations = utility::array_randomize(utility::get_array_of_closest(task.node.origin, level.var_e40c20196da44a3, undefined, undefined, maxdist, mindist));

  foreach(dest in destinations) {
    if(!dest.inuse) {
      task.end = dest;
      dest.inuse = 1;
      break;
    }
  }

  return task;
}

function function_c0464a717224b8d2() {
  if(!isDefined(self.node)) {
    return;
  }

  dmz_task_utils::function_b3476f99a8e21fa2(self.node.origin + (0, 0, 60));

  if(!isDefined(self.end) || !vehicle::is_loaded(%"hash_406987d5bb9cf080")) {
    dmz_task_utils::task_ended();
    return;
  }

  self.activity.origin = self.node.origin;
  self.techo = function_a0d4d8c69e61721c(self.node);
  self.techo vehicleshowonminimap(0);
  self.techo.godmode = 1;
  self.vehicle = self.techo;
  ai_fortress::function_e71f78419c88477e(self.techo.origin, "vehicle_forts", 0, 1, 0, 0, 0);
  vehicle_interact::allow_use(self.techo, 0);
  function_b135c8c4417e3a26();
  garagedoors = getentitylessscriptablearray(undefined, undefined, self.node.origin, 1024, "dmz_sliding_barn_door");

  if(garagedoors.size > 0) {
    self.garagedoor = garagedoors[0];
    self.garagedoor.track = spawnscriptable("door_metal_barn_02_track", self.garagedoor.origin, self.garagedoor.angles);
    self.garagedoor setscriptablepartstate("dmz_sliding_barn_door", "locked_unusable");
    self.garagedoor.navblocker = createnavobstaclebybounds(self.garagedoor.origin + anglestoright(self.garagedoor.angles) * -125, (10, 125, 10), self.garagedoor.angles);
  } else {
    assertmsg("<dev string:x46>" + self.node.origin);
  }

  ai_mp_controller::function_2b1cc53b284373(&function_e9b0ab51e0750639, self);
  self.techo vehicle_settopspeedforward(30);
  self.techo vehicle_settopspeedreverse(30);
  var_805b6c95abf49bc5 = 1;

  if(var_805b6c95abf49bc5) {
    self.helidata = namespace_abdf64fc596be565::function_7d86b1d8eb835027();
    return;
  }

  self.helidata = namespace_112e5e9b0fbdf8a::function_7d86b1d8eb835027();
}

function function_bb05c033d9b1cce1(teamname) {
  players = teams::getteamdata(teamname, "players");
  dmz_task_utils::task_showsplashtoteam("dmz_vehicledrive_assigned", teamname);
  utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_e5913d65c1192dee", teamname, 2);
  dmz_audio::function_32ff837bc21a4833(teamname, "dmz_activity_start", 1.5, "dmz_activity_start_classic");
  self.garagedoor setscriptablepartstate("dmz_sliding_barn_door", "locked");

  foreach(player in level.players) {
    self.garagedoor disablescriptableplayeruse(player);
  }

  foreach(player in players) {
    self.garagedoor enablescriptableplayeruse(player);
  }

  thread function_79e291d7254dca7c();
  thread function_e56c1997dd37a2df();
  thread function_66413b8318f9f9a1();
}

function function_d4a13d97c3baae0b(teamname) {
  level endon(#"game_ended");
  self.techo endon(#"death");
  self endon(#"task_ended");
  utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_2144497131996147", teamname);
  dmz_audio::function_32ff837bc21a4833(teamname, "dmz_activity_tension", 0, "dmz_activity_tension_classic");
  areaorigin = self.techo.origin;
  var_44d2029c678f0425 = undefined;

  while(!isDefined(var_44d2029c678f0425) || isDefined(var_44d2029c678f0425) && isDefined(var_44d2029c678f0425.team) && var_44d2029c678f0425.team != self.teams[0]) {
    var_44d2029c678f0425 = vehicle_occupancy::get_driver(self.techo, 1);
    wait 0.1;
  }

  dmz_task_utils::function_844c661c74b52ce3("dmz_vehicledrive");
  utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_3fe273145ddbf202", teamname, 3);
  self thread[[self.helidata.var_b1b3897987cfbae3]]();
  dmz_task_utils::function_c74c010e593f5ea5(self.end.origin + (0, 0, 50));

  while(isDefined(self.techo) && distance2dsquared(self.techo.origin, areaorigin) < 9000000) {
    wait 0.1;
  }

  self.c4heli = self[[self.helidata.spawnheli]](self.techo);
  self.techo.var_2e2ed02cfb0c625d = var_44d2029c678f0425.team;
  self.techo makeentitysentient(self.techo.var_2e2ed02cfb0c625d);
  self.techo makeentitynomeleetarget();
  thread function_c568ca5af2f388c(teamname);
  wait 5;
  utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_37106d556711819b", teamname);
  dmz_audio::function_32ff837bc21a4833(teamname, "dmz_boss_chopper_combat", 1.5);
}

function function_1333983a5c3e60f0(player) {
  self.garagedoor enablescriptablepartplayeruse("dmz_sliding_barn_door", player);
}

function function_9db258077dfde1db(player) {
  self.garagedoor disablescriptablepartplayeruse("dmz_sliding_barn_door", player);
}

function function_6c2cab40244a08f0() {
  function_868fe24d51273c53();
}

function function_e928b1812cb2ba2a(teamname) {
  players = teams::getteamdata(teamname, "players");

  foreach(player in players) {
    self.garagedoor disablescriptablepartplayeruse("dmz_sliding_barn_door", player);
    player setplayermusicstate("");
  }

  function_2e3d50e4be2cc535();
}

function private function_868fe24d51273c53() {
  ai_mp_controller::function_52ec288d11c14408(&function_e9b0ab51e0750639, self);
  dmz_task_utils::function_3ff46488beb193c7();

  if(isDefined(self.c4heli)) {
    self.c4heli thread[[self.helidata.flyaway]]();
  }

  if(isDefined(self.extractheli)) {
    self.extractheli.readytoleave = 1;
  }
}

function private function_2e3d50e4be2cc535(teamname) {
  self endon(#"task_ended");
  function_868fe24d51273c53();

  if(isDefined(teamname)) {
    utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_68bd21215205183", teamname);
    dmz_audio::function_32ff837bc21a4833(teamname, "dmz_activity_win", 1.5, "dmz_activity_win_classic");
    wait 5;
    dmz_task_utils::function_c64a66646904bc1("dmz_vehicledrive_complete", "vehicledrive", self.activity.cashreward, teamname);
    dmz_task_utils::function_e533421ccebd7d79(teamname);
  }

  dmz_task_utils::task_ended(teamname);
}

function function_a0d4d8c69e61721c(node) {
  jltv = undefined;

  if(getdvarint(@ "hash_973bce2266588096")) {
    jltv = vehicle::spawn(%"hash_18c6740da7976e74", node);
    jltv.dontspawnhusk = 1;
  } else {
    node.script_modelname = "veh9_mil_lnd_jltv_turret_cargo_vehphys_mp";
    jltv = vehicle::spawn(%"hash_406987d5bb9cf080", node);
    jltv.dontspawnhusk = 1;
    jltv.var_1f4f9d64c04f05db = 1;
  }

  jltv.damageableparts["tag_bumper_front_damaged"].healthvalue = 0;
  jltv.damageableparts["tag_bumper_back_damaged"].healthvalue = 0;
  payload = spawn("script_model", jltv.origin + (0, 0, 4) + anglesToForward(jltv.angles) * -84);
  payload.angles = jltv.angles;
  payload setModel("cargo_pallet_02_dmz_script");
  payload linkTo(jltv);
  jltv.payload = payload;
  thread function_9c477a2f0682d800(jltv);
  return jltv;
}

function function_9c477a2f0682d800(vehicle) {
  payload = vehicle.payload;
  vehicle waittill(#"death");

  if(isDefined(payload)) {
    effect = "cargo_pallet_destruction";
    explosionpos = payload.origin;
    explosioneffect = spawnfx(level._effect[effect], explosionpos);
    triggerfx(explosioneffect);
    thread utility::play_sound_in_space("mp_dmz_cargo_destroyed", explosionpos);
    payload delete();
    explosioneffect thread utility::function_439f7faeb95d2028(10);
  }
}

function private function_b135c8c4417e3a26() {
  var_4dc19f4427afee = utility::getStructArray("vehicledrive_guard", "targetname");
  initiallocations = utility::get_array_of_closest(self.node.origin, var_4dc19f4427afee, undefined, undefined, 2000);
  agents = [];

  for(i = 0; i < initiallocations.size; i++) {
    angles = initiallocations[i].angles;
    origin = initiallocations[i].origin;
    aitype = ai_mp_controller::function_f7aef6871cda828("ar");
    agent = ai_mp_controller::ai_mp_requestspawnagent(aitype, origin, angles, "high", "mission", "vehicleDriveGuards", undefined, undefined, undefined, self.node.script_poi);

    if(isDefined(agent)) {
      agents[i] = agent;
      thread ai_behavior::behavior_GuardStationary(agent);
    }
  }

  self.numagents += agents.size;
}

function private function_e9b0ab51e0750639(params, task) {
  agent = self;
  assignment = agent.assignment;

  if(assignment == task.assignmentname) {
    task.numagents--;
  }
}

function private function_daa980c34a5280f3(instance, part, state, player, bautouse, usestring) {
  instance setscriptablepartstate("dmz_sliding_barn_door", "opening");
  destroynavobstacle(instance.navblocker);
  instance.open = 1;
  instance notify(#"hash_58d3caf1c1f01bcb");
}

function function_79e291d7254dca7c() {
  level endon(#"game_ended");
  self.techo endon(#"death");
  self endon(#"task_ended");

  if(self.garagedoor.open) {
    vehicle_interact::allow_use(self.techo, 1);
  }

  self.garagedoor waittill(#"hash_58d3caf1c1f01bcb");
  vehicle_interact::allow_use(self.techo, 1);
  thread function_72f868a57bafa9b9();
  self.techo vehicleshowonminimap(1);
  self.techo.godmode = 0;
}

function private function_c568ca5af2f388c(teamname) {
  self.techo endon(#"death");
  self endon(#"task_ended");
  var_edd52247474c7dab = 0;
  sqdist = squared(int(100));
  heliflyaway = 0;

  while(true) {
    wait 0.1;

    if(!(isDefined(self.techo) && isDefined(self.techo.payload))) {
      if(isDefined(self.extractheli)) {
        self.extractheli.readytoleave = 1;
        self.extractheli notify(#"hash_8182ff35fd9e24b8");
      }

      if(isDefined(self.c4heli)) {
        self.c4heli thread[[self.helidata.flyaway]]();
        heliflyaway = 1;
      }

      return;
    }

    curdist = distancesquared(self.techo.payload.origin, self.end.origin);

    if(curdist <= sqdist) {
      break;
    }

    if(isDefined(self.c4heli) && !heliflyaway && distancesquared(self.techo.origin, self.end.origin) <= 20250000) {
      self.c4heli thread[[self.helidata.flyaway]]();
      heliflyaway = 1;
    }

    if(!var_edd52247474c7dab && curdist <= 256000000) {
      players = teams::getteamdata(self.techo.var_2e2ed02cfb0c625d, "players");

      if(isDefined(players) && players.size) {
        self.extractheli = players[0] namespace_ae33899132c54ba6::function_bd1f657f7943610d(self.end.origin, (0, 0, 80));
      }

      utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_4f3fb65b893870a8", self.techo.var_2e2ed02cfb0c625d);
      var_edd52247474c7dab = 1;
    }
  }

  self.techo.payload notsolid();
  waitframe();
  self.techo.payload unlink();
  self.techo.payload linkTo(self.extractheli.crate, "tag_origin", (0, 0, -110), (0, 0, 0));
  self notify(#"payload_delivered");
  self.extractheli.readytoleave = 1;
  self.extractheli notify(#"hash_8182ff35fd9e24b8");
  thread function_2e3d50e4be2cc535(self.teams[0]);
  self.extractheli.crate playsoundonmovingent("mp_dmz_cargo_delivery_hook");
}

function function_72f868a57bafa9b9() {
  level endon(#"game_ended");
  self endon(#"payload_delivered");
  self endon(#"task_ended");
  self.techo endon(#"death");

  while(true) {
    if(isDefined(self.techo) && isDefined(self.techo.occupants)) {
      driver = vehicle_occupancy::get_driver(self.techo, 1);

      if(isDefined(driver) && isDefined(driver.team) && driver.team != self.teams[0]) {
        utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"activity_failed", self.teams[0], 2);
        dmz_task_utils::task_showsplashtoteam("dmz_vehicledrive_fail_stolen", self.teams[0]);
        dmz_audio::function_32ff837bc21a4833(self.teams[0], "dmz_activity_lose", 1, "dmz_activity_lose_classic");
        function_2e3d50e4be2cc535();
        return;
      }
    }

    wait 1;
  }
}

function private function_e56c1997dd37a2df() {
  level endon(#"game_ended");
  self endon(#"payload_delivered");
  self endon(#"task_ended");
  self.techo waittill(#"death");
  utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"activity_failed", self.teams[0], 2);
  dmz_task_utils::task_showsplashtoteam("dmz_vehicledrive_fail_destroyed", self.teams[0]);
  dmz_audio::function_32ff837bc21a4833(self.teams[0], "dmz_activity_lose", 1, "dmz_activity_lose_classic");
  function_2e3d50e4be2cc535();
}

function function_66413b8318f9f9a1() {
  level endon(#"game_ended");
  self endon(#"task_ended");

  while(true) {
    players = teams::getteamdata(self.teams[0], "players");

    foreach(player in players) {
      dist = distance2dsquared(player.origin, self.garagedoor.origin);

      if(dist < 562500) {
        utility::callsharedfunc(#"Overlord", #"hash_82f680233629c231", #"hash_37d0a0ba54d19538", players);
        return;
      }
    }

    wait 1;
  }
}

function debug_spawnVehicle() {
  while(true) {
    if(getdvarint(@ "hash_361e499f400fee2a", 0)) {
      setDvar(@ "hash_361e499f400fee2a", 0);
      node = spawnStruct();
      node.origin = level.players[0].origin + anglesToForward(level.players[0].angles) * 500 + (0, 0, 200);
      node.angles = level.players[0].angles;
      function_a0d4d8c69e61721c(node);
    }

    if(getdvarint(@ "hash_e04153469eda5d1d", 0)) {
      setDvar(@ "hash_e04153469eda5d1d", 0);
      node = spawnStruct();
      node.origin = level.players[0].origin + anglesToForward(level.players[0].angles) * 500 + (0, 0, 200);
      node.angles = level.players[0].angles;
      node namespace_ae33899132c54ba6::function_bd1f657f7943610d(node.origin, (0, 0, 20));
    }

    wait 1;
  }
}