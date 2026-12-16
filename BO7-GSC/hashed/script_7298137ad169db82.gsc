/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7298137ad169db82.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using script_7b1e082b2533e255;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\parachute;

#namespace br_convoy;

function unimogtest(c130pathstruct) {
  level thread spawntestconvoy(c130pathstruct);
}

function unimogsnatch(c130pathstruct) {
  level thread spawnspreadconvoy(c130pathstruct);
}

function spawntestconvoy(c130pathstruct) {
  level.br_convoytrucks = [];
  paths = getvehiclenodearray("br_convoy", #targetname);
  var_40ced5b9197b06b9 = [];

  for(i = 0; i < paths.size; i++) {
    var_40ced5b9197b06b9[i] = paths[i];
  }

  mapcenter = (level.br_level.br_mapbounds[0] + level.br_level.br_mapbounds[1]) * 0.5;
  var_62b80fac03733ac9 = c130pathstruct.startpt - mapcenter;
  var_ffbb62be24d39d94 = vectortoangles(var_62b80fac03733ac9)[1];
  var_5fc50ee230fbc57d = [];

  for(i = 0; i < paths.size; i++) {
    tostartnode = var_40ced5b9197b06b9[i].origin - mapcenter;
    var_5fc50ee230fbc57d[i] = vectortoangles(tostartnode)[1];
  }

  var_5aafe80737d71a45 = -1;
  var_542ac948a81d801e = -1;

  for(i = 0; i < paths.size; i++) {
    if(var_ffbb62be24d39d94 < var_5fc50ee230fbc57d[i]) {
      var_542ac948a81d801e = i;
      continue;
    }

    if(var_542ac948a81d801e != -1) {
      break;
    }
  }

  for(i = 0; i < paths.size; i++) {
    if(var_ffbb62be24d39d94 > var_5fc50ee230fbc57d[i]) {
      var_5aafe80737d71a45 = i;
      continue;
    }

    if(var_5aafe80737d71a45 != -1) {
      break;
    }
  }

  if(var_5aafe80737d71a45 == -1) {
    var_5aafe80737d71a45 = paths.size - 1;
  }

  if(var_542ac948a81d801e == -1) {
    var_542ac948a81d801e = 0;
  }

  println("<dev string:x24>" + var_5aafe80737d71a45 + "<dev string:x59>" + var_542ac948a81d801e);
  println("<dev string:x60>" + var_5fc50ee230fbc57d[var_5aafe80737d71a45] + "<dev string:x6c>" + var_5fc50ee230fbc57d[var_542ac948a81d801e]);

  for(i = 0; i < var_5fc50ee230fbc57d.size; i++) {
    println("<dev string:x72>" + i + "<dev string:x7a>" + var_5fc50ee230fbc57d[i]);
  }

  var_ef42ac4f1e6905eb = 1;
  pathindices = [var_5aafe80737d71a45, var_542ac948a81d801e];

  for(i = 0; i < var_ef42ac4f1e6905eb; i++) {
    if(var_5aafe80737d71a45 - 1 - i <= 0) {
      pathindices[pathindices.size] = paths.size - 1 - i;
    } else {
      pathindices[pathindices.size] = var_5aafe80737d71a45 - 1 - i;
    }

    if(var_542ac948a81d801e + 1 + i >= paths.size) {
      pathindices[pathindices.size] = 0;
    } else {
      pathindices[pathindices.size] = var_542ac948a81d801e + 1 + i;
    }

    println("<dev string:x7c>" + pathindices[pathindices.size - 1] + "<dev string:x91>" + var_5fc50ee230fbc57d[pathindices[pathindices.size - 1]]);
  }

  for(i = 0; i < pathindices.size; i++) {
    println("<dev string:x99>" + i + "<dev string:x7a>" + pathindices[i]);
  }

  for(i = 0; i < pathindices.size; i++) {
    thread spawnconvoyatpath(paths[pathindices[i]]);
  }
}

function spawnspreadconvoy(c130pathstruct) {
  level.br_convoytrucks = [];
  paths = getvehiclenodearray("br_convoy", #targetname);
  removelist = [];

  foreach(var_5def180ab696a7ec in paths) {
    if(distancesquared(var_5def180ab696a7ec.origin, (19328, 2944, 512)) < 40000) {
      removelist[removelist.size] = var_5def180ab696a7ec;
    }
  }

  paths = arrayremove(paths, removelist);
  var_40ced5b9197b06b9 = [];

  for(i = 0; i < paths.size; i++) {
    var_40ced5b9197b06b9[i] = paths[i];
  }

  mapcenter = (level.br_level.br_mapbounds[0] + level.br_level.br_mapbounds[1]) * 0.5;
  var_62b80fac03733ac9 = c130pathstruct.startpt - mapcenter;
  var_ffbb62be24d39d94 = vectortoangles(var_62b80fac03733ac9)[1];
  var_5fc50ee230fbc57d = [];

  for(i = 0; i < paths.size; i++) {
    tostartnode = var_40ced5b9197b06b9[i].origin - mapcenter;
    var_5fc50ee230fbc57d[i] = vectortoangles(tostartnode)[1];
  }

  var_5aafe80737d71a45 = -1;
  var_542ac948a81d801e = -1;

  for(i = 0; i < paths.size; i++) {
    if(var_ffbb62be24d39d94 < var_5fc50ee230fbc57d[i]) {
      var_542ac948a81d801e = i;
      continue;
    }

    if(var_542ac948a81d801e != -1) {
      break;
    }
  }

  for(i = 0; i < paths.size; i++) {
    if(var_ffbb62be24d39d94 > var_5fc50ee230fbc57d[i]) {
      var_5aafe80737d71a45 = i;
      continue;
    }

    if(var_5aafe80737d71a45 != -1) {
      break;
    }
  }

  if(var_5aafe80737d71a45 == -1) {
    var_5aafe80737d71a45 = paths.size - 1;
  }

  if(var_542ac948a81d801e == -1) {
    var_542ac948a81d801e = 0;
  }

  println("<dev string:x24>" + var_5aafe80737d71a45 + "<dev string:x59>" + var_542ac948a81d801e);
  println("<dev string:x60>" + var_5fc50ee230fbc57d[var_5aafe80737d71a45] + "<dev string:x6c>" + var_5fc50ee230fbc57d[var_542ac948a81d801e]);

  for(i = 0; i < var_5fc50ee230fbc57d.size; i++) {
    println("<dev string:x72>" + i + "<dev string:x7a>" + var_5fc50ee230fbc57d[i]);
  }

  var_ef42ac4f1e6905eb = 4;
  pathindices = [var_5aafe80737d71a45, var_542ac948a81d801e];

  for(i = 0; i < var_ef42ac4f1e6905eb; i++) {
    if(var_5aafe80737d71a45 - 1 - i <= 0) {
      pathindices[pathindices.size] = paths.size - 1 - i;
    } else {
      pathindices[pathindices.size] = var_5aafe80737d71a45 - 1 - i;
    }

    if(var_542ac948a81d801e + 1 + i >= paths.size) {
      pathindices[pathindices.size] = 0;
    } else {
      pathindices[pathindices.size] = var_542ac948a81d801e + 1 + i;
    }

    println("<dev string:x7c>" + pathindices[pathindices.size - 1] + "<dev string:x91>" + var_5fc50ee230fbc57d[pathindices[pathindices.size - 1]]);
  }

  for(i = 0; i < pathindices.size; i++) {
    println("<dev string:x99>" + i + "<dev string:x7a>" + pathindices[i]);
  }

  for(i = 0; i < pathindices.size; i++) {
    thread spawnhalfconvoyatpath(paths[pathindices[i]]);
  }
}

function spawnhalfconvoyatpath(path) {
  level endon(#"game_ended");
  goleft = 0;

  if(isDefined(path.script_noteworthy)) {
    if(path.script_noteworthy == "left") {
      goleft = 1;
    }
  }

  trucks = [];

  for(j = 0; j < 2; j++) {
    truck = spawntruck(path, path.angles, goleft);
    trucks[trucks.size] = truck;
    wait 1.333;
  }

  if(level.mapname == "mp_torez") {
    var_a2af0ac61e3134ee = 3;
    truckspeed = 17;
  } else {
    var_a2af0ac61e3134ee = 15;
    truckspeed = 25;
  }

  for(j = 0; j < trucks.size; j++) {
    trucks[j] vehicle_setspeedimmediate(var_a2af0ac61e3134ee, 30, 30);
  }

  wait 10;

  for(j = 0; j < trucks.size; j++) {
    trucks[j] vehicle_setspeedimmediate(var_a2af0ac61e3134ee * 2, 30, 30);
  }

  wait 4;

  for(j = 0; j < trucks.size; j++) {
    trucks[j] vehicle_setspeedimmediate(truckspeed, 30, 30);
  }
}

function spawnconvoyatpath(path) {
  level endon(#"game_ended");
  goleft = 0;

  if(isDefined(path.script_noteworthy)) {
    if(path.script_noteworthy == "left") {
      goleft = 1;
    }
  }

  trucks = [];

  for(j = 0; j < 4; j++) {
    trucks[trucks.size] = spawntruck(path, path.angles, goleft);
    wait 1.333;
  }

  for(j = 0; j < trucks.size; j++) {
    trucks[j] vehicle_setspeedimmediate(15, 30, 30);
  }

  wait 12;

  for(j = 0; j < trucks.size; j++) {
    trucks[j] vehicle_setspeedimmediate(25, 30, 30);
  }
}

function spawntruck(path, spawnori, left) {
  vehicle = spawnVehicle("veh8_mil_lnd_umike", "umike", "umike", path.origin, spawnori);
  vehicle.animname = "umikeVeh";
  vehicle vehicle_setspeedimmediate(25, 30, 30);
  vehicle thread vehiclefollowpath(path);
  vehicle setscriptablepartstate("dustFX", "normal");
  vehicle setscriptablepartstate("exhaustFX", "active");
  level.br_convoytrucks[level.br_convoytrucks.size] = vehicle;
  vehicle.playerslots = [];
  vehicle.br_leftspawn = left;
  return vehicle;
}

function vehiclefollowpath(path_node) {
  self endon(#"death");
  self endon(#"hash_84f48d41465ac70b");
  self startpath(path_node);
  self playLoopSound("iw8_mp_snatch_convoy_lp");

  for(next_node = getvehiclenode(path_node.target, #targetname); isDefined(next_node); next_node = getvehiclenode(next_node.target, #targetname)) {
    next_node waittill(#"trigger");

    if(!isDefined(next_node.target)) {
      break;
    }
  }

  self vehicle_setspeed(0, 30, 30);

  for(vel = self vehicle_getspeed(); vel > 1; vel = self vehicle_getspeed()) {
    wait 0.1;
  }

  self stoploopsound("iw8_mp_snatch_convoy_lp");
  self stoploopsound("veh_technical_temp_surface");
  level notify(#"infil_locked");
  thread kickanyremainingplayers();
  wait 3;
  staticmodel = spawn("script_model", self.origin);
  staticmodel setModel("veh8_mil_lnd_umike_static_allied");
  staticmodel.angles = self.angles;
  objidpoolmanager::returnobjectiveid(self.objid);
  self delete();
}

function spawnplayertoconvoy() {
  if(isalive(self)) {
    if(!isDefined(self.didnotselectclassintime)) {
      if(!br_public::isplayerbrsquadleader()) {
        return;
      }
    }

    if(level.teambased) {
      playerteam = teams::getteamdata(self.team, "players");
    } else {
      playerteam = [self];
    }

    foreach(player in playerteam) {
      player notify(#"hash_b6accb860df79b5f");
      player notify(#"cancel_heli");
      player unlink();

      if(!isDefined(player.br_truck)) {
        player.br_truck = getnexttruckwithroom(player.team);
        player.br_truck.playerslots[player.br_truck.playerslots.size] = player;
      }

      truck = player.br_truck;
      player.angles = truck.angles;

      if(!isDefined(truck.showonminimap)) {
        truck showicon();
        truck.showonminimap = 1;
      }

      player thread jumplistener(truck);
    }
  }
}

function jumplistener(truck) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_fc5a37c544c6e2a2");
  self endon(#"br_jump");
  self.br_infil_type = "convoy";
  thread orbitcam(truck);
  thread listenjump(truck);
  thread listenkick(truck);
}

function kickanyremainingplayers() {
  foreach(p in self.playerslots) {
    if(isDefined(p) && p.br_infil_type == "convoy") {
      p cameradefault();
      p unlink();
      p thread jumpout(self);
      p notify(#"br_jump");
    }
  }
}

function listenkick(truck) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_b6accb860df79b5f");
  self endon(#"cancel_heli");
  self endon(#"br_jump");
  self waittill(#"halo_kick_c130");
  truck thread kickanyremainingplayers();
}

function listenjump(truck) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_fc5a37c544c6e2a2");
  self endon(#"br_jump");

  while(true) {
    self waittill(#"halo_jump_c130");

    if(!br_public::isplayerbrsquadleader()) {
      continue;
    }

    if(br_c130::ispointinbounds(truck.origin)) {
      if(br_public::isplayerbrsquadleader()) {
        teammates = teams::getteamdata(self.team, "players");

        foreach(p in teammates) {
          if(p != self) {
            p notify(#"halo_kick_c130");
          }
        }

        break;
      }
    } else {
      self iprintlnbold(&"mp_br_ingame/not_playable");
    }

    waitframe();
  }

  self cameradefault();
  thread jumpout(truck);
  self notify(#"br_jump");
}

function jumpout(truck) {
  self setclientomnvar("ui_br_infiled", 1);
  println("<dev string:xa1>");
  self.br_infil_type = undefined;
  lookangles = self getplayerangles();
  self unlink();

  if(truck.br_leftspawn) {
    offset = anglestoleft(truck.angles) * 180;
  } else {
    offset = anglestoright(truck.angles) * 180;
  }

  fwd = anglesToForward(truck.angles);

  if(!isDefined(truck.offloaded)) {
    truck.offloaded = 0;
  } else {
    truck.offloaded++;
  }

  if(truck.offloaded == 0) {
    offset += fwd * 36;
  } else if(truck.offloaded == 1) {
    offset -= fwd * 36;
  } else if(truck.offloaded == 2) {
    offset += fwd * 72;
  } else {
    offset -= fwd * 72;
  }

  var_75a668e52554375 = truck.origin + offset + (0, 0, 18000);
  contents = physics_createcontents(["physicscontents_glass", "physicscontents_water", "physicscontents_playerclip", "physicscontents_vehicleclip"]);
  castresults = physics_raycast(var_75a668e52554375, var_75a668e52554375 + (0, 0, -1) * 20000, contents, undefined, 0, "physicsquery_closest", 1);

  if(isDefined(castresults) && castresults.size > 0) {
    castend = castresults[0]["position"];
    self setOrigin(castend, 1, 1);
  } else {
    self setOrigin(truck.origin + offset, 1, 1);
  }

  waitframe();
  var_51836eb91ec1676b = game["music"]["snatch_spawn"].size;
  level.cur_infil_track = randomint(var_51836eb91ec1676b);
  self setplayermusicstate(game["music"]["snatch_spawn"][level.cur_infil_track]);
  player_utility::function_b54a1e23734ef07();
  player_utility::function_4688d689820ff1ed("br_convoy::jumpOut()");
  self setplayerangles(lookangles);
  self notify(#"hash_959dab1dd313c290");
  parachute::parachutecompletedefault();
}

function orbitcam(truck) {
  self.angles = truck.angles;
  self playerlinkTo(truck, "tag_origin");
  player_utility::function_dbe5a52a6654a982();
  player_utility::function_9d378d725bb4831e("br_convoy::orbitCam()");

  if(!isai(self)) {
    self visionsetnakedforplayer("", 0);
  }

  self cameraset("camera_custom_orbit_1");
}

function aretrucksvalid() {
  foreach(truck in level.br_convoytrucks) {
    if(!(isDefined(truck) && isDefined(truck.playerslots))) {
      return false;
    }
  }

  return true;
}

function getnexttruckwithroom(team) {
  if(level.teambased) {
    foreach(truck in level.br_convoytrucks) {
      if(truck.spawnteam == team && !istruckfull(truck)) {
        return truck;
      }
    }

    foreach(truck in level.br_convoytrucks) {
      if(!isDefined(truck.spawnteam)) {
        truck.spawnteam = team;
        return truck;
      }
    }

    return;
  }

  var_9ccae0326fde10db = arraysort(level.br_convoytrucks, undefined, &sorttrucksize);

  foreach(truck in var_9ccae0326fde10db) {
    if(!istruckfull(truck)) {
      return truck;
    }
  }
}

function istruckfull(truck) {
  return truck.playerslots.size == 8;
}

function sorttrucksize(a, b) {
  return a.playerslots.size < b.playerslots.size;
}

function showicon() {
  curobjid = objidpoolmanager::requestobjectiveid(10);

  if(curobjid == -1) {
    return -1;
  }

  objidpoolmanager::objective_add_objective(curobjid, "invisible", (0, 0, 0));
  objidpoolmanager::update_objective_onentitywithrotation(curobjid, self);
  objidpoolmanager::update_objective_state(curobjid, "active");
  iconshader = "icon_minimap_bradley";
  objidpoolmanager::update_objective_icon(curobjid, iconshader);
  objidpoolmanager::update_objective_setbackground(curobjid, 1);
  objidpoolmanager::objective_playermask_showtoall(curobjid);
  self.objid = curobjid;
}