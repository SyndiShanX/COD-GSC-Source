/*****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\spawnselection.gsc
*****************************************/

#using script_14d76aa023628152;
#using script_194f8050b4a6d3a1;
#using script_208a12cbcccbfa63;
#using script_353e34c229ca1589;
#using script_3af635ec59e4f533;
#using script_3c8ea7f78632414c;
#using script_3cb3908b3094b567;
#using script_49e4a4c208f44b76;
#using script_4ee44c794c53009e;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_596b87215f1ff115;
#using script_5b21ba28a2525703;
#using script_d661692006989e6;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_collision;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_spawn;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\class;
#using scripts\mp\flags;
#using scripts\mp\flashpoint;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;
#using scripts\mp\playerlogic;
#using scripts\mp\spawncamera;
#using scripts\mp\spawnlogic;
#using scripts\mp\spawnscoring;

#namespace spawnselection;

function init() {
  if(function_fc43ecf617088f49()) {
    level.disablespawncamera = 0;
  } else {
    return;
  }

  level.usec130spawn = getdvarint(@ "scr_game_c130_spawn", 0) == 1;
  level.usesquadspawn = getdvarint(@ "scr_game_squad_spawn", 0) == 1;
  level.usesquadspawnselection = getdvarint(@ "scr_game_spawnselection_squad", 0) == 1;
  level.spawnsquadleaderonly = getdvarint(@ "hash_fc11053944ab5f7e", 0) == 1;
  level.var_ca9cd60625bc5c46 = getdvarfloat(@ "hash_1f3313457835d6d4", 0) * 1000;
  var_54bb65bdf7ab915b = getdvarfloat(@ "hash_ac1ee8728b72ea17", 0);
  level.var_707d78245a70bb4b = var_54bb65bdf7ab915b * var_54bb65bdf7ab915b;

  if(level.usesquadspawn || level.usesquadspawnselection) {
    assert(level.disablebuddyspawn == 0, "<dev string:x24>");
  }

  level.var_c7ee15f38250df88 = getdvarint(@ "hash_ee75f0b9d9e03349", 1) == 1;
  level.var_b17e4d64b50fbb75 = getdvarint(@ "hash_ef54007b614237da", 0) == 1;
  level.var_59223059bc1245ed = getdvarint(@ "hash_8fe41b9ffb4e54aa", 1) == 1;
  level.var_3bc45e5a882b3afe = getdvarint(@ "hash_537448d6935dd02b", 1) == 1;
  level.var_bd3402b82093cbcb = &function_341fbb6914aa9273;
  level.var_755abfee30d6b33c = &function_6fbe1a9ef2181384;
  level.checkspawnselectionafk = game_utility_mp::matchmakinggame() && getdvarint(@ "scr_game_spawnselection_afk", 1) == 1;
  level.var_5910bcf721f1fb82 = getdvarint(@ "hash_6560b9b4c5fcbab", 1) == 1;
  level.var_30ef0c9dad3fee3f = getdvarint(@ "hash_9fe20711e5bcee42", 0) == 1;
  level.var_3c8ebf4a9cf1ce7 = getdvarint(@ "hash_a959156dff929a38", 1) == 1;
  level.var_1c6cad52ab5e029f = getdvarint(@ "hash_4ce0b40aac178e56", 0) == 1;
  level.var_3a7ca7dc68b5fd5 = getdvarfloat(@ "scr_spawnselection_obj_owned_partial_pct", 0);
  level.var_ebc62cab82a88b33 = getdvarint(@ "hash_8e9e98f013db1ac4", 1) == 1;
  level.var_f14d7a22b282f31e = getdvarint(@ "hash_78cc7f1b463b206c", 0) == 1;
  level.var_12b63dd9890dabcc = getdvarint(@ "hash_94be38a738c141bb", 1) == 1;
  level.availablespawnlocations = [];

  foreach(entry in level.teamnamelist) {
    level.availablespawnlocations[entry] = [];
  }

  if(!isDefined(level.var_e91f2ef9c58faa7c)) {
    level.var_e91f2ef9c58faa7c = &function_f0369cae5cd72ecc;
  }

  if(!isDefined(level.var_48c40996b7e17ec1)) {
    level.var_48c40996b7e17ec1 = &function_ab15caae87937031;
  }

  level thread initspawns();
  ui::lui_registercallback("tac_ops_spawn_focus_changed", &endcondition_focuschanged);
  callback::add(#"hash_672013bc979004c2", &function_af5de8f5798f9387);

  callback::add(#"player_spawned", &function_b32768f992d1c069);
}

function function_af5de8f5798f9387(params) {
  if(level.usespawnselection && isDefined(self.sessionteam) && flags::gameflag("prematch_done")) {
    if(self.sessionteam == "allies") {
      ref = "gw_fob_alliesHQ";
      spawncam = level.spawncameras[ref]["allies"];
      self function_eceef703be8d89c3(spawncam.origin);
      return;
    }

    if(self.sessionteam == "axis") {
      ref = "gw_fob_axisHQ";
      spawncam = level.spawncameras[ref]["axis"];
      self function_eceef703be8d89c3(spawncam.origin);
    }
  }
}

function function_2f5f4ceceab0f826(ref) {
  if(!isDefined(level.var_a0ffef9899ccddba)) {
    level.var_a0ffef9899ccddba = [];
  }

  if(isDefined(level.var_a0ffef9899ccddba[ref])) {
    return level.var_a0ffef9899ccddba[ref];
  }

  if(isDefined(level.localeid)) {
    var_f71ec8cd455c47bd = ref + "_" + level.localeid;
    index = function_43b5ed5a14a56573(#"hash_cb6f16d9beeda156", hashcat(%"hash_6285339188530bf9", var_f71ec8cd455c47bd));

    if(isDefined(index)) {
      level.var_a0ffef9899ccddba[ref] = index;
      return index;
    }
  }

  index = function_43b5ed5a14a56573(#"hash_cb6f16d9beeda156", hashcat(%"hash_6285339188530bf9", ref));

  if(isDefined(index)) {
    level.var_a0ffef9899ccddba[ref] = index;
    return index;
  }

  return -1;
}

function function_f0369cae5cd72ecc() {
  return true;
}

function function_ab15caae87937031(player) {
  return false;
}

function delayspawntoc130() {}

function churnareas() {
  lanenames = [];
  lanenames[0] = "lane01_";
  lanenames[1] = "lane02_";
  lanenames[2] = "lane03_";
  alliesareas = [];
  alliesareas[alliesareas.size] = lanenames[0] + randomint(3) + 1;
  alliesareas[alliesareas.size] = lanenames[1] + randomint(3) + 1;
  alliesareas[alliesareas.size] = lanenames[2] + randomint(3) + 1;
  setspawnlocations(alliesareas, "allies");
  axisareas = [];
  axisareas[alliesareas.size] = lanenames[0] + randomint(3) + 1;
  axisareas[alliesareas.size] = lanenames[1] + randomint(3) + 1;
  axisareas[alliesareas.size] = lanenames[2] + randomint(3) + 1;
  setspawnlocations(axisareas, "axis");
  updatespawnareas();

  while(true) {
    wait 10;
    alliesareas = [];
    alliesareas[alliesareas.size] = lanenames[0] + randomint(3) + 1;
    alliesareas[alliesareas.size] = lanenames[1] + randomint(3) + 1;
    alliesareas[alliesareas.size] = lanenames[2] + randomint(3) + 1;
    setspawnlocations(alliesareas, "allies");
    axisareas = [];
    axisareas[axisareas.size] = lanenames[0] + randomint(3) + 1;
    axisareas[axisareas.size] = lanenames[1] + randomint(3) + 1;
    axisareas[axisareas.size] = lanenames[2] + randomint(3) + 1;
    setspawnlocations(axisareas, "axis");
    updatespawnareas();
  }
}

function function_b1ab00964273cbbe(player) {
  var_a9dd546210fe9a6e = level.availablespawnlocations[player.team];

  if(level.var_945c61dea723591a && var_a9dd546210fe9a6e.size > 0) {
    var_6fa03c18cb46cdee = [[level.var_945c61dea723591a]](player);
    intersection = arrayintersection(var_6fa03c18cb46cdee, var_a9dd546210fe9a6e);
    assert(intersection.size > 0, "<dev string:x95>" + var_a9dd546210fe9a6e.size + "<dev string:xb1>");
    return intersection;
  }

  return var_a9dd546210fe9a6e;
}

function setspawnlocations(refarray, team) {
  dynamiclocations = [];

  foreach(loc in level.availablespawnlocations[team]) {
    if(issubstr(loc, "dynamic") || issubstr(loc, "vehicle") || issubstr(loc, "squad")) {
      dynamiclocations[dynamiclocations.size] = loc;
    }
  }

  level.availablespawnlocations[team] = [];

  foreach(ref in refarray) {
    if(!arraycontains(level.availablespawnlocations[team], ref)) {
      level.availablespawnlocations[team][level.availablespawnlocations[team].size] = ref;
    }
  }

  foreach(ref in dynamiclocations) {
    if(!arraycontains(level.availablespawnlocations[team], ref)) {
      level.availablespawnlocations[team][level.availablespawnlocations[team].size] = ref;
    }
  }
}

function allowspawnlocation(ref, team, validate = 0) {
  if(validate && !level.spawnselectionlocations[ref][team]) {
    return;
  }

  if(!arraycontains(level.availablespawnlocations[team], ref)) {
    level.availablespawnlocations[team][level.availablespawnlocations[team].size] = ref;
  }
}

function removespawnlocation(ref, team) {
  level.availablespawnlocations[team] = arrayremove(level.availablespawnlocations[team], ref);
}

function updatespawnareas() {
  level notify(#"tac_ops_map_changed");
}

function initspawns() {
  spawnlogic::function_6dbabb72223a4bca();

  if(!isDefined(level.var_66c9b0323a121db5)) {
    level.var_66c9b0323a121db5 = &setupspawnlocations;
  }

  [[level.var_66c9b0323a121db5]]();

  if(game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict" || game_utility::getgametype() == "bigctf") {
    setupspawninfluencezones();
  }
}

function function_a94137c3c19e4581(spawngroup, ref, objectivekey, team, origin, var_e64f7599f77bea6) {
  if(!isDefined(origin)) {
    return;
  }

  struct = spawnStruct();
  struct.spawngroup = spawngroup;
  struct.typeref = ref;
  struct.objectivekey = objectivekey;
  struct.team = team;
  struct.origin = origin;
  struct.var_e64f7599f77bea6 = var_e64f7599f77bea6;
  initspawnarea(struct);
}

function setupspawnlocations() {
  if(level.var_f688e0171c54795b) {
    return;
  }

  while(!isDefined(level.gamemodespawnpointnames)) {
    waitframe();
  }

  foreach(entry in level.teamnamelist) {
    spawns = spawnlogic::getspawnpointarray(level.gamemodespawnpointnames[entry]);
    spawnlogic::function_256bea3c722e022(entry, spawns);

    foreach(s in spawns) {
      if(!isDefined(s.target) || s.target == "") {
        continue;
      }

      targets = getEntArray(s.target, #targetname);

      if(!isDefined(targets) || targets.size == 0) {
        targets = utility::getStructArray(s.target, "targetname");
      }

      if(targets.size == 0) {
        continue;
      }

      target = undefined;

      if(targets.size == 1) {
        target = targets[0];
      } else if(isDefined(game_utility::getlocaleid())) {
        foreach(ent in targets) {
          if(ent.script_noteworthy == level.localeid) {
            target = ent;
            break;
          }
        }
      } else {
        closestdistsq = undefined;

        foreach(ent in targets) {
          distsq = distancesquared(s.origin, ent.origin);

          if(!isDefined(closestdistsq) || distsq < closestdistsq) {
            target = ent;
            closestdistsq = distsq;
          }
        }
      }

      if(!isDefined(target)) {
        continue;
      }

      ref = target.script_label;
      team = entry;

      if(isDefined(target.script_team) && team_utility::isgameplayteam(target.script_team)) {
        if(game_utility::getmapname() == "mp_quarry2" && target.targetname == "gw_fob_03_safe_axis") {
          team = "axis";
        } else if(team == "team_three" || team == "team_four") {} else {
          team = target.script_team;
        }
      }

      if(isDefined(level.spawnselectionlocations[ref]) && isDefined(level.spawnselectionlocations[ref][team])) {
        loc = level.spawnselectionlocations[ref][team];

        if(!arraycontains(loc.spawnpoints, s)) {
          loc.spawnpoints[loc.spawnpoints.size] = s;
        }

        continue;
      }

      struct = spawnStruct();
      struct.typeref = ref;
      struct.team = team;
      struct.origin = target.origin;
      struct.var_e64f7599f77bea6 = (0, 0, 100);
      struct.spawnpoints = [];
      struct.spawnpoints[0] = s;

      if(!issubstr(ref, "safe")) {
        initspawnarea(struct);
        continue;
      }

      level.spawnselectionlocations[ref][team] = struct;
    }

    foreach(key, teamarray in level.spawnselectionlocations) {
      if(isDefined(teamarray[entry])) {
        spawnlogic::registerspawnset(key + "_" + entry, teamarray[entry].spawnpoints);
      }
    }
  }
}

function initspawnarea(struct) {
  if(!isDefined(level.spawnselectionlocations)) {
    level.spawnselectionlocations = [];
  }

  var_6520b91ba02772ad = struct.typeref;
  typeid = function_2f5f4ceceab0f826(var_6520b91ba02772ad);
  assert(typeid >= 0, "<dev string:x103>" + var_6520b91ba02772ad + "<dev string:x133>");
  anchorent = spawn("script_model", struct.origin + struct.var_e64f7599f77bea6);
  anchorent setModel("tag_origin");
  struct.anchorentity = anchorent;
  struct.typeid = typeid;

  if(!issubstr(struct.typeref, "HQ") && !issubstr(struct.typeref, "vehicle")) {
    var_c35f0222eb6f7e23 = undefined;

    if(isDefined(level.localeid)) {
      var_c35f0222eb6f7e23 = getlabelid(struct.typeref + "_" + level.localeid);
    }

    if(!isDefined(var_c35f0222eb6f7e23) || var_c35f0222eb6f7e23 == -1) {
      struct.labelid = typeid;
    } else {
      struct.labelid = var_c35f0222eb6f7e23;
    }
  } else {
    struct.labelid = typeid;
  }

  if(isDefined(struct.dynamicent)) {
    anchorent linkTo(struct.dynamicent);
  }

  level.spawnselectionlocations[struct.typeref][struct.team] = struct;
  level.usespawnselection = function_fc43ecf617088f49() && level.spawnselectionlocations.size > 0;

  if(level.usespawnselection) {
    level.getspawnpoint = &getspawnpoint;
  }
}

function getlabelid(ref) {
  labelid = function_2f5f4ceceab0f826(ref);

  if(!isDefined(labelid)) {
    labelid = 0;
  }

  return labelid;
}

function setanchorent(ref, team, ent) {
  level.spawnselectionlocations[ref][team].anchorentity = ent;
}

function setupspawninfluencezones() {
  level.spawninfluencezones = [];

  for(i = 1; i <= 5; i++) {
    trigger = game_utility::getlocaleent("gw_fob_0" + i + "_spawnInfluenceZone");

    if(!isDefined(trigger)) {
      continue;
    }

    trigger::makeenterexittrigger(trigger, &spawninfluencezone_onusebegin, &spawninfluencezone_onuseend);
    trigger.touchlist = [];
    level.spawninfluencezones["gw_fob_0" + i] = trigger;
  }
}

function spawninfluencezone_onusebegin(ent, trigger) {
  if(ent.classname == "script_vehicle") {
    return;
  }

  trigger.touchlist[trigger.touchlist.size] = ent;
}

function spawninfluencezone_onuseend(ent, trigger) {
  if(ent.classname == "script_vehicle") {
    return;
  }

  trigger.touchlist = arrayremove(trigger.touchlist, ent);
}

function isteamtouching(team) {
  found = 0;
  validtouchlist = [];

  foreach(entry in self.touchlist) {
    if(!isDefined(entry)) {
      continue;
    }

    if(entry.team == team) {
      found = 1;
    }

    validtouchlist[validtouchlist.size] = entry;
  }

  self.touchlist = validtouchlist;
  return found;
}

function function_d3a9fc8fb733aee8(teams) {
  foreach(team in teams) {
    if(isteamtouching(team)) {
      return true;
    }
  }

  return false;
}

function getspawnpoint() {
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(!spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::deactivateallspawnsets();

    if(spawnlogic::shoulduseteamstartspawn()) {
      spawnpoints = spawnlogic::getspawnpointarray(level.gamemodestartspawnpointnames[self.team]);
      spawnpoint = spawnlogic::getspawnpoint_startspawn(spawnpoints);
      return spawnpoint;
    }
  } else if(spawnlogic::shoulduseteamstartspawn()) {
    return spawnlogic::function_3f9d5fcfb93d4190(self);
  }

  spawnpoint = undefined;
  self.wassquadspawned = 0;

  if(isDefined(self.selectedspawnarea)) {
    player::printspawnmessage("spawnSelection::getSpawnPoint() = " + self.selectedspawnarea);

    if(issubstr(self.selectedspawnarea, "squad")) {
      index = undefined;

      if(self.selectedspawnarea == "squad_leader") {
        index = level.squaddata[self.team][self.sessionsquadid].squadleader.sessionuimemberindex;
      } else {
        index = int(getsubstr(self.selectedspawnarea, self.selectedspawnarea.size - 1, self.selectedspawnarea.size));
      }

      teammate = level.squaddata[self.team][self.sessionsquadid].players[index];
      spawnpoint = spawnscoring::findteammatebuddyspawn(teammate);
      teammate thread points::doscoreevent(#"squad_spawn");
      thread points::doscoreevent(#"squad_spawn_self");
      self.wassquadspawned = 1;

      if(isDefined(teammate.vehicle)) {
        self.spawningintovehicle = 1;
        self.vehiclespawninginto = teammate.vehicle vehicle::get_ref();
      }

      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
        if(isDefined(self.leaderboarddata["spawnSelectSquad"])) {
          self.leaderboarddata["spawnSelectSquad"] = self.leaderboarddata["spawnSelectSquad"] + 1;
        }

        if(isDefined(level.leaderboardfunc["spawnSelectSquad"])) {
          [[level.leaderboardfunc["spawnSelectSquad"]]](self, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x135>");

        if(isDefined(self.pers["spawnSelectSquad"])) {
          self.pers["spawnSelectSquad"] = self.pers["spawnSelectSquad"] + 1;
        }
      }

      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(teammate))) {
        if(isDefined(teammate.leaderboarddata["timesSelectedAsSquadLeader"])) {
          teammate.leaderboarddata["timesSelectedAsSquadLeader"] = teammate.leaderboarddata["timesSelectedAsSquadLeader"] + 1;
        }

        if(isDefined(level.leaderboardfunc["timesSelectedAsSquadLeader"])) {
          [[level.leaderboardfunc["timesSelectedAsSquadLeader"]]](teammate, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x135>");

        if(isDefined(teammate.pers["timesSelectedAsSquadLeader"])) {
          teammate.pers["timesSelectedAsSquadLeader"] = teammate.pers["timesSelectedAsSquadLeader"] + 1;
        }
      }
    } else if(issubstr(self.selectedspawnarea, "dynamic")) {
      if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
        spawnpoint = spawnlogic::function_3f9d5fcfb93d4190(self);
      } else {
        spawnpoint = spawnlogic::getspawnpointlegacy(self, self.team, undefined, undefined, 2);
      }

      var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_fb347c5f16116383"][#"spawnPlayerToC130"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        self thread[[var_32dbca3143d9c4a5]]();
      }
    } else if(issubstr(self.selectedspawnarea, "vehicle")) {
      vehicleent = level.spawnselectionlocations[self.selectedspawnarea][self.team].dynamicent;
      forwardoffset = -200;
      heightoffset = 64;
      spawnpoint = spawnStruct();
      spawnpoint.origin = vehicleent.origin + anglesToForward(vehicleent.angles) * forwardoffset + (0, 0, heightoffset);
      spawnpoint.angles = (0, vehicleent.angles[1], 0);
      spawnpoint.index = -1;
      spawnpoint.isdynamicspawn = 1;
      spawnpoint spawnlogic::spawnpointinit();
      seat = vehicle_occupancy::function_495d488c998ad412(vehicleent);

      if(isDefined(seat) && vehicle_interact::function_ecedc4c793a25cb(vehicleent) && (vehicle_spawn::get_data(vehicleent vehicle::get_ref()).var_2a99601c04eec8f0 || seat == "driver")) {
        data = spawnStruct();
        data.useonspawn = 1;
        data.enterstartwaitmsg = "spawned_player";
        thread vehicle_occupancy::enter(vehicleent, seat, self, data);
      } else {
        exitboundinginfo = vehicle_occupancy::function_5bd5cec128647eac(vehicleent);
        var_adc992a4dd8a37cb = vehicle_occupancy::get_data(vehicleent vehicle::get_ref());
        var_9989cf5ea2dc4b23 = 0;

        foreach(ref, direction in var_adc992a4dd8a37cb.exitdirections) {
          if(direction == "top" || direction == "inside") {
            position = vehicle_occupancy::function_bba0fb218dac8c73(vehicleent, self, ref, exitboundinginfo, 1);
            exitoffset = var_adc992a4dd8a37cb.exitoffsets[ref];

            if(isDefined(position.origin)) {
              spawnpoint.origin = position.origin;
              self.var_52451a3506366553 = vehicleent;
              self.platformoffset = exitoffset;
              thread vehicle_collision::function_e3bc60c772acd609(vehicleent, self);
              break;
            }

            if(!var_9989cf5ea2dc4b23) {
              var_9989cf5ea2dc4b23 = 1;
              leveldataforvehicle = vehicle_occupancy::get_data(vehicleent vehicle::get_ref());
              exitoffset = leveldataforvehicle.exitoffsets[ref];
              spawnpoint.origin = vehicleent.origin + rotatevector(exitoffset, vehicleent.angles);
              self.var_52451a3506366553 = vehicleent;
              self.platformoffset = exitoffset;
              thread vehicle_collision::function_e3bc60c772acd609(vehicleent, self);
            }
          }
        }
      }

      driver = vehicle_occupancy::get_driver(vehicleent);
      vehicleref = vehicleent vehicle::get_ref();
      var_56f62125618a0d22 = vehicle_spawn::get_data(vehicleref).var_aedbe1cdb3788a8f;

      if(isDefined(driver) && isDefined(var_56f62125618a0d22) && var_56f62125618a0d22 != "") {
        driver thread points::doscoreevent(getxhash(var_56f62125618a0d22));
      }

      self.spawningintovehicle = 1;

      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
        if(isDefined(self.leaderboarddata["spawnSelectVehicle"])) {
          self.leaderboarddata["spawnSelectVehicle"] = self.leaderboarddata["spawnSelectVehicle"] + 1;
        }

        if(isDefined(level.leaderboardfunc["spawnSelectVehicle"])) {
          [[level.leaderboardfunc["spawnSelectVehicle"]]](self, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x135>");

        if(isDefined(self.pers["spawnSelectVehicle"])) {
          self.pers["spawnSelectVehicle"] = self.pers["spawnSelectVehicle"] + 1;
        }
      }
    } else if(self.selectedspawnarea == "tac_insert") {
      if(isDefined(self.setspawnpoint)) {
        self.ti_spawn = 1;
        spawnpoint = self.setspawnpoint;
      }
    } else if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
      if(isDefined(level.spawnselectionlocations[self.selectedspawnarea][self.team].spawngroup)) {
        spawngroup = level.spawnselectionlocations[self.selectedspawnarea][self.team].spawngroup;
      }

      spawnpoint = spawnlogic::function_3f9d5fcfb93d4190(self, undefined, spawngroup);
    } else {
      if(isDefined(level.spawninfluencezones)) {
        trigger = undefined;
        keys = getarraykeys(level.spawninfluencezones);

        foreach(key in keys) {
          if(key == self.selectedspawnarea) {
            trigger = level.spawninfluencezones[key];
          }
        }

        if(isDefined(trigger) && trigger function_d3a9fc8fb733aee8(team_utility::getenemyteams(self.team))) {
          ref = self.selectedspawnarea + "_safe_" + self.team;
          spawnset = level.spawnglobals.spawnsets[ref];

          if(!isDefined(spawnset)) {
            spawnset = self.selectedspawnarea + "_" + self.team;
          }
        } else {
          spawnset = self.selectedspawnarea + "_" + self.team;
        }
      } else {
        spawnset = self.selectedspawnarea + "_" + self.team;
      }

      spawnlogic::activatespawnset(spawnset, 1);
      spawnpoint = spawnlogic::getspawnpointlegacy(self, self.team, undefined, undefined, 2);

      if(issubstr(self.selectedspawnarea, "alliesHQ") || issubstr(self.selectedspawnarea, "axisHQ")) {
        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
          if(isDefined(self.leaderboarddata["spawnSelectBase"])) {
            self.leaderboarddata["spawnSelectBase"] = self.leaderboarddata["spawnSelectBase"] + 1;
          }

          if(isDefined(level.leaderboardfunc["spawnSelectBase"])) {
            [[level.leaderboardfunc["spawnSelectBase"]]](self, 1);
          }

          assert(isint(1) || isfloat(1), "<dev string:x135>");

          if(isDefined(self.pers["spawnSelectBase"])) {
            self.pers["spawnSelectBase"] = self.pers["spawnSelectBase"] + 1;
          }
        }
      } else if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
        if(isDefined(self.leaderboarddata["spawnSelectFlag"])) {
          self.leaderboarddata["spawnSelectFlag"] = self.leaderboarddata["spawnSelectFlag"] + 1;
        }

        if(isDefined(level.leaderboardfunc["spawnSelectFlag"])) {
          [[level.leaderboardfunc["spawnSelectFlag"]]](self, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x135>");

        if(isDefined(self.pers["spawnSelectFlag"])) {
          self.pers["spawnSelectFlag"] = self.pers["spawnSelectFlag"] + 1;
        }
      }
    }
  } else if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnpoint = spawnlogic::function_3f9d5fcfb93d4190(self);
  } else {
    spawnpoint = spawnlogic::getspawnpointlegacy(self, self.team, undefined, undefined, 2);
  }

  if(level.usesquadspawn && self.squadspawnconfirmed) {
    spectatingteammate = self getspectatingplayer();

    if(isDefined(spectatingteammate) && self.team == spectatingteammate.team && self.sessionsquadid == spectatingteammate.sessionsquadid) {
      spawnpoint = spawnscoring::findteammatebuddyspawn(spectatingteammate);
      spectatingteammate thread points::givexpwithtext(#"squad_spawn");
      thread points::givexpwithtext(#"squad_spawn_self");
      self.wassquadspawned = 1;
    }
  }

  return spawnpoint;
}

function refreshplayerspawnareaomnvars() {
  for(var_be4def0ffcb9d1e8 = 0; var_be4def0ffcb9d1e8 < 16; var_be4def0ffcb9d1e8++) {
    self setclientomnvar("ui_tom_spawn_entity_" + var_be4def0ffcb9d1e8, undefined);
    self setclientomnvar("ui_tom_spawn_id_" + var_be4def0ffcb9d1e8, -1);
  }

  thread evaluatefobspawns();

  if(level.usesquadspawnselection) {
    thread evaluatesquadspawn();
  }

  if(isDefined(self.setspawnpoint)) {
    thread function_e5dc4be25d30f851();
  }
}

function evaluatefobspawns() {
  self endon(#"disconnect");
  self endon(#"end_respawn");
  self notify(#"hash_35075eb7856601b5");
  self endon(#"hash_35075eb7856601b5");
  var_1d21c16618fdae1f = [];

  while(true) {
    var_6fa03c18cb46cdee = function_b1ab00964273cbbe(self);

    if(var_1d21c16618fdae1f.size > var_6fa03c18cb46cdee.size) {
      thread refreshplayerspawnareaomnvars();
      return;
    }

    index = 0;

    foreach(entry in var_6fa03c18cb46cdee) {
      if(!isDefined(var_1d21c16618fdae1f[index])) {
        break;
      }

      if(var_1d21c16618fdae1f[index].location != entry) {
        thread refreshplayerspawnareaomnvars();
        return;
      }

      index++;
    }

    index = 0;

    foreach(entry in var_6fa03c18cb46cdee) {
      selected = level.spawnselectionlocations[entry][self.team];

      if(index == var_1d21c16618fdae1f.size) {
        data = spawnStruct();
        data.location = undefined;
        data.entity = undefined;
        data.id = undefined;
        var_1d21c16618fdae1f[var_1d21c16618fdae1f.size] = data;
      }

      if(!isDefined(var_1d21c16618fdae1f[index].location)) {
        var_1d21c16618fdae1f[index].location = entry;
      }

      if(!isDefined(var_1d21c16618fdae1f[index].entity)) {
        var_1d21c16618fdae1f[index].entity = selected.anchorentity;
        self setclientomnvar("ui_tom_spawn_entity_" + index, selected.anchorentity);
      }

      indanger = 0;
      isowned = 0;
      var_dd258c612eeb87a3 = 0;
      var_f4e7ca081ec7b0cb = 0;

      if(isDefined(selected.objectivekey)) {
        indanger = istrue(selected.indanger);
        isowned = level.objectives[selected.objectivekey].ownerteam == self.team;
      } else if(issubstr(entry, "vehicle")) {
        vehent = selected.dynamicent;

        if(isDefined(vehent) && !vehent.isdestroyed) {
          indanger = istrue(vehent.indanger);
          var_dd258c612eeb87a3 = hassquadmatepassengers(vehent, self);

          if(vehicle_occupancy::function_41d81defa67de264(vehent).size == 0 || !vehicle_interact::function_ecedc4c793a25cb(vehent)) {
            var_f4e7ca081ec7b0cb = 1;
          }
        }
      }

      id = selected.labelid;
      assert(id < 128, "<dev string:x15b>" + entry + "<dev string:x171>" + id + "<dev string:x180>" + 128 + "<dev string:x19f>");

      if(indanger) {
        id += 128;
      }

      if(isowned) {
        id += 256;
      }

      if(var_f4e7ca081ec7b0cb) {
        id += 1024;
      }

      if(var_dd258c612eeb87a3) {
        id += 2048;
      }

      if(isDefined(selected.objectivekey) && !issubstr(selected.objectivekey, "HQ")) {
        id += 32768;
        objectiveindex = level.objectives[selected.objectivekey].objidnum;
        id += objectiveindex << 16;
      }

      if(var_1d21c16618fdae1f[index].id != id) {
        var_1d21c16618fdae1f[index].id = id;
        self setclientomnvar("ui_tom_spawn_id_" + index, id);
      }

      index++;
    }

    waitframe();
  }
}

function isobjectiveindanger(objectivekey, team) {
  obj = level.objectives[objectivekey];

  if(obj.id == "bomb_zone") {
    if(level.var_3416583522672ad3) {
      return (team != obj.ownerteam);
    } else {
      return false;
    }
  } else if(obj.id == "defuse_object") {
    if(!level.var_4ef3f193ae5be5d2) {
      return true;
    }

    if(level.var_ebc62cab82a88b33) {
      return (team != obj.ownerteam);
    }

    checkpct = level.var_3a7ca7dc68b5fd5 > 0;
    allowpercent = obj.var_76c0308f4e309c6 <= level.var_3a7ca7dc68b5fd5;

    if(checkpct) {
      return !allowpercent;
    } else {
      return false;
    }
  } else if(obj.id == "destroyed_site") {
    return false;
  } else {
    if(level.var_f14d7a22b282f31e) {
      return false;
    }

    claimteam = gameobjects_shared::function_d071a38f7d43555a(obj);
    var_edcf452f0e266383 = gameobjects_shared::function_623b07f4735aecb2(obj) != team;
    iscontested = !level.var_5910bcf721f1fb82 && gameobjects_shared::function_3d275bfdb7872815(obj);
    isbeingcaptured = !level.var_3c8ebf4a9cf1ce7 && claimteam != "none" && claimteam != team;
    var_f6cfc1a07020747b = !level.var_1c6cad52ab5e029f && obj.spawnpointdanger;
    var_8b2dcd1728fedba1 = level.var_3a7ca7dc68b5fd5 > 0 && gameobjects_shared::function_558c4b429ff652e4(obj) <= level.var_3a7ca7dc68b5fd5;
    ingraceperiod = level.ingraceperiod;

    if(var_8b2dcd1728fedba1) {
      iscontested = 0;
      isblocked = 0;
      isbeingcaptured = 0;
      isbeingcaptured = 0;
    }

    return (var_edcf452f0e266383 || iscontested || isblocked || isbeingcaptured || var_f6cfc1a07020747b || ingraceperiod);
  }

  return false;
}

function isvehicleindanger(vehent) {
  currenttime = gettime();
  tookdamage = isDefined(vehent) && isDefined(vehent.lasttimedamaged) && vehent.lasttimedamaged + 5000 > currenttime;
  oob = istrue(vehent outofbounds::istouchingoobtrigger());
  enemyinproximity = 0;

  if(isDefined(vehent.team)) {
    var_5e15774086898552 = utility::playersnear(vehent.origin, 384);

    foreach(player in var_5e15774086898552) {
      if(player.team != vehent.team && isalive(player) && !isDefined(player.fauxdead)) {
        if(abs(vehent.origin[2] - player.origin[2]) < 100) {
          enemyinproximity = 1;
          break;
        }
      }
    }
  }

  return tookdamage || oob || enemyinproximity;
}

function function_fc43ecf617088f49() {
  if(!isDefined(level.usespawnselection)) {
    level.usespawnselection = getdvarint(@ "scr_game_usespawnselection", 0) != 0;
  }

  return level.usespawnselection;
}

function vehicleindangertracking(vehent) {
  vehent endon(#"death");
  vehent.indanger = 0;
  ignoredamagethreshold = getdvarfloat(@ "hash_b5bc6252b2764d8c", 0.15);

  while(true) {
    currenttime = gettime();
    burningdown = istrue(vehent.burningdown);
    missilelocked = weapon_utility::islockedonto(vehent);
    var_413cec19245deb41 = vehicle_occupancy::function_36a2daf3189a957f(vehent);
    tookdamage = isDefined(vehent) && isDefined(vehent.lasttimedamaged) && vehent.lasttimedamaged + 5000 > currenttime;
    oob = istrue(vehent outofbounds::istouchingoobtrigger());
    isbeached = 0;
    enemyinproximity = 0;

    if(isDefined(vehent.team) && vehent vehicle::get_ref() != % "hash_5d0aabf994c1e2ac" && vehent vehicle::get_ref() != % "hash_79d97f9d1822b8fc" && vehent vehicle::get_ref() != % "hash_57d0b185054b4bd4") {
      var_5e15774086898552 = utility::playersnear(vehent.origin, 384);

      foreach(player in var_5e15774086898552) {
        if(player.team != vehent.team && isalive(player) && !isDefined(player.fauxdead)) {
          if(abs(vehent.origin[2] - player.origin[2]) < 100) {
            enemyinproximity = 1;
            break;
          }
        }
      }
    }

    if(vehent vehicle::get_ref() == % "hash_5d0aabf994c1e2ac" || vehent vehicle::get_ref() == % "hash_79d97f9d1822b8fc" || vehent vehicle::get_ref() == % "hash_1dd941f8f4026e3" || vehent vehicle::get_ref() == % "hash_57d0b185054b4bd4") {
      currenthealthpct = vehent.health / vehent.maxhealth;

      if(currenthealthpct > ignoredamagethreshold) {
        tookdamage = 0;
      }

      missilelocked = 0;
    } else if(vehent vehicle::get_ref() == % "hash_4c7e54cca5ad7fd8") {
      isbeached = vehent vehicle_isonground();
    }

    vehent.indanger = tookdamage || oob || enemyinproximity || burningdown || missilelocked || !var_413cec19245deb41 || isbeached;
    waitframe();
  }
}

function hassquadmatepassengers(vehicle, player) {
  if(!isDefined(level.squaddata)) {
    return false;
  }

  squadmates = level.squaddata[self.team][self.sessionsquadid].players;

  foreach(occupant in vehicle.occupants) {
    foreach(mate in squadmates) {
      if(mate == occupant) {
        return true;
      }
    }
  }

  return false;
}

function waitforspawnselection(timeuntilspawn, forcepick) {
  if(level.gameended || level.nukeinfo.detonated) {
    if(level.var_a8116f75bf63f6f4) {
      pickrandomspawn();
      return;
    }

    pickrandomnonvehiclespawn();
    return;
  }

  self endon(#"disconnect");
  self.selectedspawnarea = undefined;
  refreshplayerspawnareaomnvars();
  getclosestavailablespawnlocation();

  if(level.forcetopickafob) {
    timeuntilspawnmessaging(1, level.var_791076e7de107dc2);
    pickrandomnonvehiclespawn();
    return;
  }

  if(level.var_4a5acde527614160) {
    if([[level.var_4a5acde527614160]](self)) {
      forcepick = 1;
    }
  }

  if(isai(self) || istestclient(self) || self isplayerheadless() || isautopilot(self) || self.pers[#"hash_1d057e7863454d0e"]) {
    forcepick = 1;
  }

  if(forcepick) {
    if(timeuntilspawn > 0) {
      thread playerlogic::respawn_asspectator(self.origin + (0, 0, 60), self.angles);
    }

    timeuntilspawnmessaging(timeuntilspawn, level.var_791076e7de107dc2);

    if(spawnlogic::shoulduseteamstartspawn()) {
      return;
    }

    if(level.var_48c40996b7e17ec1 && [[level.var_48c40996b7e17ec1]](self)) {
      function_466fdbe72c636ea9();
    }

    if(!self.selectedspawnarea) {
      if(level.var_a8116f75bf63f6f4) {
        pickrandomspawn();
        return;
      }

      pickrandomnonvehiclespawn();
    }

    return;
  }

  while(!flags::gameflag("prematch_done")) {
    waitframe();
  }

  self lerpfovscalefactor(0, 0.2);
  spawnselectionthink(timeuntilspawn);
  self lerpfovscalefactor(1, 0.2);
}

function pickrandomnonvehiclespawn() {
  availablespawnlocations = function_b1ab00964273cbbe(self);
  var_6a592eedf11e13f9 = arrayrandomize(availablespawnlocations);

  foreach(area in var_6a592eedf11e13f9) {
    if(issubstr(area, "fob") || issubstr(area, "HQ")) {
      if(function_1a7699345629c241(area)) {
        self.selectedspawnarea = area;
        return;
      }
    }
  }
}

function pickrandomvehiclespawn(var_70c4f3ba479d9ee3 = "vehicle") {
  availablespawnlocations = function_b1ab00964273cbbe(self);
  var_6a592eedf11e13f9 = arrayrandomize(availablespawnlocations);

  foreach(area in var_6a592eedf11e13f9) {
    if(issubstr(area, "vehicle")) {
      if(function_1a7699345629c241(area)) {
        self.selectedspawnarea = area;
        return;
      }
    }
  }
}

function pickrandomspawn() {
  availablespawnlocations = function_b1ab00964273cbbe(self);
  var_6a592eedf11e13f9 = arrayrandomize(availablespawnlocations);

  foreach(area in var_6a592eedf11e13f9) {
    if(function_1a7699345629c241(area)) {
      self.selectedspawnarea = area;
      return;
    }
  }
}

function function_466fdbe72c636ea9() {
  var_1ff88300b89824ff = !isai(self);
  var_ec4ad3ebee3041a9 = getsquadspawnlocations(self.team, self.sessionsquadid);
  var_9ca1359308aa00e9 = arrayrandomize(var_ec4ad3ebee3041a9);

  foreach(loc in var_9ca1359308aa00e9) {
    if(!isDefined(loc.dynamicent)) {
      continue;
    }

    if(loc.dynamicent == self) {
      continue;
    }

    if(!var_1ff88300b89824ff && isai(loc.dynamicent)) {
      continue;
    }

    if(!function_e921803cdda9ac1a(loc)) {
      continue;
    }

    self.selectedspawnarea = loc.typeref;
    return;
  }
}

function function_f85e21b80c9d3532() {
  timeoutms = getdvarint(@ "hash_b7cddbc61e64ed", 2000);

  if(!self.var_1715b56cfb17fa3e && flags::gameflag("prematch_done")) {
    timeoutms = getdvarint(@ "hash_a06dc2c4de808757", 9000);
    self.var_1715b56cfb17fa3e = 1;
  }

  spawncamera = spawncamera::getspawncamera();
  streamorigin = streamhint::playerstreamhintlocation(spawncamera.origin, timeoutms);
  game_utility::fadetoblackforplayer(self, 1, 0);
  streamhint::playerwaittillstreamhintcomplete();
  game_utility::fadetoblackforplayer(self, 0, 0.5);
}

function spawnselectionthink(timeuntilspawn) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  thread checkformatchend();

  if(level.gameended) {
    return;
  }

  if(game_utility_mp::isteamreviveenabled()) {
    return;
  }

  if(level.nukeinfo.detonated) {
    return;
  }

  if(!self[[level.var_e91f2ef9c58faa7c]]()) {
    return;
  }

  class::loadout_clearperks();
  spawncamera::startspawncamera(0, 0, 0, 1);
  thread function_f85e21b80c9d3532();
  self.selectedspawnarea = undefined;
  self.inspawnselection = 1;
  self setclientomnvar("ui_hide_objectives", 1);
  thread selectiondelaymessaging(timeuntilspawn);

  if(level.spawnselectionshowfriendly || level.spawnselectionshowenemy) {
    thread flashpoint::flashpoint_spawnselectionvfx();
  }

  if(level.showteamtanks) {
    thread function_d39843733e6b342c();
  }

  wait 0.5;

  if(isDefined(level.var_bd3402b82093cbcb)) {
    self[[level.var_bd3402b82093cbcb]]();
  }

  self setclientomnvar("ui_hide_objectives", 0);
  self setclientomnvar("ui_tac_ops_map_open", 1);
  self.var_6adf2cb1ba606b3c = gettime();
  self cameralinkTo(self.spawncameraent, "tag_origin", 1);
  player::printspawnmessage("spawnselection::spawnSelectionThink() CameralinkTo()");
  thread timeuntilspawnmessaging(timeuntilspawn, level.var_791076e7de107dc2);
  thread selectionmade();
  self.var_22a0397528325404 = 0;

  while(true) {
    endcondition = watchendconditions();
    var_b152562d05857f12 = 1;

    switch (endcondition) {
      case #"hash_2400cb6252980d91":
        var_b152562d05857f12 = 1;
        break;
      case #"hash_eccbb0b46937db3a":
        var_b152562d05857f12 = 0;
        refreshplayerspawnareaomnvars();
        break;
      case #"hash_d79f98d6ba6dd9de":
        var_b152562d05857f12 = 1;
        spawncamera::deletespawncamera();
        break;
      case #"hash_315ca762a236ee4b":
        var_b152562d05857f12 = 1;
        spawncamera::deletespawncamera();
        break;
      case #"hash_e73d5cfa4614c287":
        var_b152562d05857f12 = 1;
        spawncamera::deletespawncamera();
        break;
      case #"hash_8bfb9f6e1ffad7f4":
        var_b152562d05857f12 = 0;
        break;
      case #"hash_af2638e19142720b":
        var_b152562d05857f12 = 0;
        self setclientomnvar("ui_hide_objectives", 1);
        self setclientomnvar("ui_tac_ops_map_open", 0);
        thread spawnselectionshutdown_nuke();
        break;
      case #"hash_e3e8e9e8b2bb7b82":
        var_b152562d05857f12 = 1;
        self.var_22a0397528325404 = 1;
        break;
      default:
        assertmsg("<dev string:x1b9>");
        break;
    }

    if(var_b152562d05857f12) {
      self notify(#"hash_bb960033f2d5e966");
      self setclientomnvar("ui_tac_ops_map_open", 0);
      self.inspawnselection = 0;

      if(isDefined(level.var_755abfee30d6b33c)) {
        self[[level.var_755abfee30d6b33c]]();
      }

      return;
    }
  }
}

function checkformatchend() {
  self endon(#"hash_bb960033f2d5e966");
  self endon(#"disconnect");

  while(!level.gameended) {
    waitframe();
  }

  self setclientomnvar("ui_tac_ops_map_open", 0);
}

function private watchforafk() {
  self notify(#"hash_b0634ddaebbe268c");
  self endon(#"hash_b0634ddaebbe268c");
  self endon(#"disconnect");
  self endon(#"hash_bb960033f2d5e966");

  if(isDefined(level.spawnselectionafktime)) {
    wait level.spawnselectionafktime;
  } else {
    wait 60;
  }

  var_db6c8fd1b019f9b9 = "spawnselection::watchForAFK() - " + self.name + ", Player detected as AFK during spawn selection";
  namespace_60583ab69efea94::function_a710eba86b2e3782(self, var_db6c8fd1b019f9b9, 2, 1);
}

function selectiondelaymessaging(timeuntilspawn) {
  self endon(#"disconnect");
  self.canprocessselection = 0;

  if(game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict" || game_utility::getgametype() == "gwbomb" || game_utility::getgametype() == "bigctf") {
    self setclientomnvar("ui_tom_respawnTimerActive", 1);
  }

  if(timeuntilspawn > 0) {
    wait timeuntilspawn;
  }

  if(game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict" || game_utility::getgametype() == "gwbomb" || game_utility::getgametype() == "bigctf") {
    self setclientomnvar("ui_tom_respawnTimerActive", 0);
  }

  self.canprocessselection = 1;

  if(isDefined(self.selectedspawnarea)) {
    validateselectedspawnarea();
  }
}

function validateselectedspawnarea() {
  availablespawnlocations = function_b1ab00964273cbbe(self);

  foreach(loc in availablespawnlocations) {
    if(loc == self.selectedspawnarea) {
      self notify(#"hash_fdf1a6a11d62ded8");
      return;
    }
  }

  self.selectedspawnarea = undefined;
}

function function_1a7699345629c241(typeref) {
  updatespecificfobindanger(typeref, self, self.team);
  objectivekey = function_ac7adb731194066d(typeref);

  if(isDefined(objectivekey) && isobjectiveindanger(objectivekey, self.team)) {
    return false;
  }

  if(isDefined(typeref) && issubstr(typeref, "vehicle")) {
    if(level.spawnselectionlocations[typeref][self.team].dynamicent.indanger) {
      return false;
    }

    if(isbot(self) && !level.spawnselectionlocations[typeref][self.team].dynamicent.var_3b6157742a9906a6) {
      return false;
    }
  }

  return true;
}

function function_e921803cdda9ac1a(var_9641c0b91aff73c6) {
  if(var_9641c0b91aff73c6.dynamicent.team != self.team || var_9641c0b91aff73c6.dynamicent.sessionsquadid != self.sessionsquadid) {
    thread refreshplayerspawnareaomnvars();
    assertmsg("<dev string:x1ed>" + "<dev string:x223>" + self.team + "<dev string:x245>" + self.sessionsquadid + "<dev string:x267>" + var_9641c0b91aff73c6.dynamicent.team + "<dev string:x289>" + var_9641c0b91aff73c6.dynamicent.sessionsquadid);
    return false;
  }

  if(!issquadspawnable(var_9641c0b91aff73c6.dynamicent)) {
    return false;
  }

  if(issquadmateindanger(var_9641c0b91aff73c6.dynamicent)) {
    return false;
  }

  vehicle = var_9641c0b91aff73c6.dynamicent.vehicle;

  if(isDefined(vehicle)) {
    if(vehicle_occupancy::function_41d81defa67de264(vehicle).size == 0 || !vehicle_interact::function_ecedc4c793a25cb(vehicle)) {
      return false;
    }

    if(isbot(self) && !vehicle.var_3b6157742a9906a6) {
      return false;
    }
  }

  spawninfo = spawnStruct();
  spawninfo = spawnscoring::capsulepass(spawninfo, var_9641c0b91aff73c6.dynamicent);

  if(!isDefined(spawninfo.spawnposition)) {
    var_9641c0b91aff73c6.dynamicent.nogroundfoundtime = gettime();
    return false;
  }

  if(level.var_ca9cd60625bc5c46 > 0) {
    currenttime = gettime();
    timeuntilspawn = self.var_6adf2cb1ba606b3c + level.var_ca9cd60625bc5c46 - currenttime;

    if(timeuntilspawn > 0) {
      return false;
    }
  }

  return true;
}

function selectionmade() {
  self endon(#"disconnect");
  self endon(#"tac_ops_map_selection_valid");

  while(true) {
    self waittill(#"luinotifyserver", message, var_17d511bf2c56473f);

    if(message == "tac_ops_spawn_area_selected") {
      var_17d511bf2c56473f = updateplayerspawninputtype(var_17d511bf2c56473f);
      player::printspawnmessage("spawnSelection::selectionMade() START");
      selectedspawnarea = undefined;

      foreach(loc in level.spawnselectionlocations) {
        if(isDefined(loc[self.team]) && isDefined(loc[self.team].anchorentity) && loc[self.team].anchorentity getentitynumber() == var_17d511bf2c56473f) {
          if(function_1a7699345629c241(loc[self.team].typeref)) {
            selectedspawnarea = loc[self.team].typeref;
            break;
          }
        }
      }

      if(!isDefined(selectedspawnarea)) {
        squadlocations = getsquadspawnlocations(self.team, self.sessionsquadid);

        foreach(loc in squadlocations) {
          if(isDefined(loc.dynamicent) && loc.dynamicent getentitynumber() == var_17d511bf2c56473f) {
            if(function_e921803cdda9ac1a(loc)) {
              selectedspawnarea = loc.typeref;
            }

            break;
          }
        }
      }

      if(!isDefined(selectedspawnarea)) {
        if(isDefined(self.setspawnpoint) && self.setspawnpoint getentitynumber() == var_17d511bf2c56473f) {
          selectedspawnarea = "tac_insert";
        } else {
          continue;
        }
      }

      var_2fe94c4746f9bad = issubstr(selectedspawnarea, "squad");
      var_c62c8ef6a3919835 = getdvarint(@ "hash_517d1754377878d8", 0) == 1;

      if(self.canprocessselection || var_2fe94c4746f9bad && var_c62c8ef6a3919835) {
        player::printspawnmessage("spawnSelection::selectionMade() = " + selectedspawnarea);
        self.selectedspawnarea = selectedspawnarea;
        self notify(#"hash_fdf1a6a11d62ded8");
        return;
      }
    }
  }
}

function updateplayerspawninputtype(var_17d511bf2c56473f) {
  if(!isDefined(self.gwinputtypesused)) {
    self.gwinputtypesused = [];
  }

  mask_rightmouseup = 65536;
  mask_leftmouseup = 131072;
  mask_activate = 262144;
  mask_gostand = 524288;
  self.gwinputtypesused["rightmouseup"] = self.gwinputtypesused["rightmouseup"] || (var_17d511bf2c56473f &mask_rightmouseup) > 0;
  self.gwinputtypesused["leftmouseup"] = self.gwinputtypesused["leftmouseup"] || (var_17d511bf2c56473f &mask_leftmouseup) > 0;
  self.gwinputtypesused["activate"] = self.gwinputtypesused["activate"] || (var_17d511bf2c56473f &mask_activate) > 0;
  self.gwinputtypesused["gostand"] = self.gwinputtypesused["gostand"] || (var_17d511bf2c56473f &mask_gostand) > 0;
  return var_17d511bf2c56473f &~(mask_rightmouseup | mask_leftmouseup | mask_activate | mask_gostand);
}

function private watchendconditions() {
  self endon(#"disconnect");

  if(level.checkspawnselectionafk) {
    thread watchforafk();
  }

  thread endconditionwatcher_gameended();
  thread endconditionwatcher_selectionmade();
  thread endconditionwatcher_mapcleared();
  thread endconditionwatcher_mapchanged();
  thread endconditionwatcher_nuke();
  thread function_17706791544761eb();
  result = utility::waittill_any_return_no_endon_death("tac_ops_map_selection_valid", "tac_ops_map_changed", "tac_ops_map_cleared", "spawned_player", "tac_ops_map_game_ended", "tac_ops_map_nuke", "tac_ops_map_no_valid_selections");
  self notify(#"hash_cd5d52713de758c5");
  return result;
}

function private endconditionwatcher_selectionmade() {
  self notify(#"hash_c9c17e4c3f687753");
  self endon(#"hash_c9c17e4c3f687753");
  self endon(#"disconnect");
  self endon(#"hash_cd5d52713de758c5");
  self waittill(#"hash_fdf1a6a11d62ded8");
  self notify(#"tac_ops_map_selection_valid");
}

function private endcondition_focuschanged(var_17d511bf2c56473f) {
  self notify(#"hash_22b55bcf0893f6c8");
  self endon(#"hash_22b55bcf0893f6c8");

  if(isDefined(self.selectedspawnarea)) {
    return;
  }

  self endon(#"disconnect");
  player::printspawnmessage("endCondition_FocusChanged() START");
  selectedspawnarea = undefined;

  foreach(loc in level.spawnselectionlocations) {
    if(isDefined(loc[self.team]) && isDefined(loc[self.team].anchorentity) && loc[self.team].anchorentity getentitynumber() == var_17d511bf2c56473f) {
      thread keepstreamposfresh(loc[self.team].anchorentity.origin);
      selectedspawnarea = loc[self.team].typeref;
      break;
    }
  }

  dynamicent = undefined;

  if(!isDefined(selectedspawnarea)) {
    squadlocations = getsquadspawnlocations(self.team, self.sessionsquadid);

    foreach(loc in squadlocations) {
      if(isDefined(loc.dynamicent) && loc.dynamicent getentitynumber() == var_17d511bf2c56473f) {
        thread keepstreamposfresh(loc.dynamicent.origin);
        dynamicent = loc.dynamicent;
        selectedspawnarea = loc.typeref;
        break;
      }
    }
  }

  if(!isDefined(selectedspawnarea)) {
    return;
  }

  if(selectedspawnarea == self.forcedspawncameraref) {
    return;
  }

  player::printspawnmessage("endCondition_FocusChanged() = " + selectedspawnarea);
  self setclientomnvar("ui_tom_veh_health_percent", 0);

  if(issubstr(selectedspawnarea, "squad")) {
    self.forcedspawncameraref = selectedspawnarea;
    id = function_2f5f4ceceab0f826(selectedspawnarea);
    self setclientomnvar("ui_tom_previous_selection", id);

    if(level.var_ca9cd60625bc5c46 > 0) {
      currenttime = gettime();
      var_636b1c2f822c8000 = self.var_6adf2cb1ba606b3c + level.var_ca9cd60625bc5c46 - currenttime;

      if(var_636b1c2f822c8000 > 0) {
        displaytime = int(gettime() + var_636b1c2f822c8000);
        var_486f2bd1613b44e = var_636b1c2f822c8000 / 1000;
        lower_message::setlowermessageomnvar("squad_spawn_delay", displaytime, var_486f2bd1613b44e);
        self setclientomnvar("ui_tom_respawnTimerActive", 1);
        self.var_dec7d15704538b14 = 1;
      }
    }

    thread function_420cf845661ed8d3();
    thread function_7d83478f3b710467(dynamicent);
  } else if(issubstr(selectedspawnarea, "vehicle")) {
    self.forcedspawncameraref = selectedspawnarea;
    thread managevehiclehealthui(selectedspawnarea);
    id = function_2f5f4ceceab0f826(selectedspawnarea);
    self setclientomnvar("ui_tom_previous_selection", id);
    thread function_420cf845661ed8d3();
  } else {
    id = function_2f5f4ceceab0f826(selectedspawnarea);
    self setclientomnvar("ui_tom_previous_selection", id);

    if(isDefined(level.spawncameras[selectedspawnarea][self.team])) {
      self.forcedspawncameraref = selectedspawnarea;
      thread function_420cf845661ed8d3();
    }
  }

  if(self.var_dec7d15704538b14 && !issubstr(selectedspawnarea, "squad")) {
    self setclientomnvar("ui_lower_message", 0);
    self setclientomnvar("ui_tom_respawnTimerActive", 0);
    self.var_dec7d15704538b14 = 0;
  }
}

function function_420cf845661ed8d3() {
  self notify(#"hash_87d54c8ad34d6dd8");
  self endon(#"hash_87d54c8ad34d6dd8");
  self endon(#"disconnect");
  self notify(#"hash_f540c8a93cb75761");

  if(issubstr(self.forcedspawncameraref, "squad")) {
    if(!level.var_3e7bd8426fc8f6e2) {
      thread managesquadcameraposition(self.forcedspawncameraref);
    }

    return;
  }

  if(issubstr(self.forcedspawncameraref, "vehicle")) {
    if(!level.var_e89897bcec981524) {
      thread managevehiclecameraposition(self.forcedspawncameraref);
    }

    return;
  }

  if(isDefined(level.spawncameras[self.forcedspawncameraref][self.team])) {
    while(!flags::gameflag("prematch_done")) {
      waitframe();
    }

    thread spawncamera::movetospawncamera(0);
  }
}

function function_7d83478f3b710467(var_620a3a715c02221d) {
  self notify(#"hash_17844cec6f77b8c0");
  self endon(#"hash_17844cec6f77b8c0");
  self endon(#"disconnect");
  self endon(#"hash_cd5d52713de758c5");
  self endon(#"hash_f540c8a93cb75761");
  var_620a3a715c02221d waittill(#"death_or_disconnect");
  refreshplayerspawnareaomnvars();
  getclosestavailablespawnlocation();
}

function keepstreamposfresh(origin) {
  self endon(#"disconnect");
  self endon(#"tac_ops_map_selection_valid");
  self endon(#"spawned_player");
  self notify(#"hash_1b82338eaf9b4546");
  self endon(#"hash_1b82338eaf9b4546");

  while(true) {
    self predictstreamposuntilcleared(origin, 1);
    wait 1;
  }
}

function private endconditionwatcher_gameended() {
  self notify(#"hash_863caa2a36215459");
  self endon(#"hash_863caa2a36215459");
  self endon(#"disconnect");
  self endon(#"hash_cd5d52713de758c5");
  level waittill(#"game_ended");
  self notify(#"tac_ops_map_game_ended");
}

function private endconditionwatcher_mapcleared() {
  self notify(#"hash_544dfa5d00943bc");
  self endon(#"hash_544dfa5d00943bc");
  self endon(#"disconnect");
  self endon(#"hash_cd5d52713de758c5");
  level waittill(#"tac_ops_map_cleared");
  self notify(#"tac_ops_map_cleared");
}

function private endconditionwatcher_mapchanged() {
  self notify(#"hash_9302f96de3b4d71a");
  self endon(#"hash_9302f96de3b4d71a");
  self endon(#"disconnect");
  self endon(#"hash_cd5d52713de758c5");
  level waittill(#"tac_ops_map_changed");
  self notify(#"tac_ops_map_changed");
}

function private endconditionwatcher_nuke() {
  self notify(#"hash_711295d9aec5dc28");
  self endon(#"hash_711295d9aec5dc28");
  self endon(#"disconnect");
  self endon(#"hash_cd5d52713de758c5");
  level waittill(#"nuke_detonated");
  self notify(#"tac_ops_map_nuke");
}

function private function_17706791544761eb() {
  self notify(#"hash_b0e7babf36f0e6aa");
  self endon(#"hash_b0e7babf36f0e6aa");
  self endon(#"disconnect");
  self endon(#"tac_ops_map_selection_valid");

  while(self[[level.var_e91f2ef9c58faa7c]]()) {
    waitframe();
  }

  self notify(#"tac_ops_map_no_valid_selections");
}

function spawnselectionshutdown_nuke() {
  if(!self.inspawnselection) {
    return;
  }

  self visionsetnakedforplayer("nuke_global_aftermath", 0.05);
  wait 2;

  if(!self.inspawnselection) {
    return;
  }

  self visionsetnakedforplayer("flir_0_black_to_white_heavy_damage", 0.05);
}

function adddynamicspawnarea(team, ent, ref, offset) {
  if(isDefined(level.spawnselectionlocations[ref][team])) {
    areastruct = level.spawnselectionlocations[ref][team];
    areastruct.origin = ent.origin + (offset ?? (0, 0, 0));
    areastruct.angles = ent.angles;
    return;
  }

  areastruct = spawnStruct();
  areastruct.team = team;
  areastruct.typeref = ref;
  areastruct.origin = ent.origin;
  areastruct.var_e64f7599f77bea6 = offset ?? (0, 0, 100);
  areastruct.dynamicent = ent;
  areastruct.script_noteworthy = ref;
  initspawnarea(areastruct);
  updatespawnareas();
}

function removedynamicspawnarea(team, ref) {
  if(isDefined(level.spawnselectionlocations[ref][team])) {
    level.spawnselectionlocations[ref][team] = undefined;

    if(level.spawnselectionlocations[ref].size == 0) {
      level.spawnselectionlocations[ref] = undefined;
    }
  }

  updatespawnareas();
}

function getsquadspawnlocations(team, squadindex) {
  locations = [];

  if(isDefined(level.squadspawnselectionlocations[team][squadindex])) {
    locations = level.squadspawnselectionlocations[team][squadindex];
  }

  return locations;
}

function updatesquadspawn(team, squad, ref, ent, issquadleader) {
  if(!isDefined(level.squadspawnselectionlocations)) {
    level.squadspawnselectionlocations = [];
  }

  if(!isDefined(level.squadspawnselectionlocations[team])) {
    level.squadspawnselectionlocations[team] = [];
  }

  if(!isDefined(level.squadspawnselectionlocations[team][squad])) {
    level.squadspawnselectionlocations[team][squad] = [];
  }

  var_311f91da363c7559 = issquadspawnable(ent) && (!level.spawnsquadleaderonly || issquadleader);

  if(isDefined(level.squadspawnselectionlocations[team][squad][ref])) {
    if(!var_311f91da363c7559) {
      level.squadspawnselectionlocations[team][squad][ref] = undefined;
      return;
    }

    areastruct = level.squadspawnselectionlocations[team][squad][ref];
    areastruct.typeref = ref;
    areastruct.origin = ent.origin;
    areastruct.angles = ent.angles;
    areastruct.dynamicent = ent;
    return;
  }

  if(!var_311f91da363c7559) {
    return;
  }

  areastruct = spawnStruct();
  areastruct.typeref = ref;
  areastruct.origin = ent.origin;
  areastruct.angles = ent.angles;
  areastruct.dynamicent = ent;
  level.squadspawnselectionlocations[team][squad][ref] = areastruct;
}

function removespawnareaondeathdisconnect(team, ref) {
  self endon(#"hash_cd5d52713de758c5");
  adddynamicspawnarea(team, self, ref);
  self waittill(#"death_or_disconnect");
  thread addspawnareaonspawn(team, ref);
}

function addspawnareaonspawn(team, ref) {
  self endon(#"hash_cd5d52713de758c5");
  removedynamicspawnarea(team, ref);
  self endon(#"disconnect");
  self waittill(#"spawned_player");
  thread removespawnareaondeathdisconnect(team, ref);
}

function function_53406cd7eebf8436() {
  self endon(#"disconnect");
  self endon(#"end_respawn");
  self endon(#"tacinsert_destroyed");
  self.var_ae9100af7ee2e95b = 1;
  var_b403eff47ee117a7 = int(level.tispawndelay);
  self setclientomnvar("ui_tom_ti_respawnTimer", gettime() + var_b403eff47ee117a7 * 1000);

  while(true) {
    var_b403eff47ee117a7 = clamp(var_b403eff47ee117a7, 0, level.tispawndelay);

    if(var_b403eff47ee117a7 == 0) {
      self setclientomnvar("ui_tom_ti_respawnTimer", 0);
      self.var_ae9100af7ee2e95b = 0;
      return;
    } else {
      var_b403eff47ee117a7 -= level.framedurationseconds;
    }

    waitframe();
  }
}

function function_e5dc4be25d30f851() {
  if(!isDefined(self.setspawnpoint)) {
    return;
  }

  self endon(#"disconnect");
  self endon(#"end_respawn");
  self notify(#"hash_5e675b57105d83c4");
  self endon(#"hash_5e675b57105d83c4");
  startindex = function_b1ab00964273cbbe(self).size;
  tiindex = startindex + 4;
  tidata = spawnStruct();
  tidata.entity = self.setspawnpoint;
  tidata.id = function_2f5f4ceceab0f826("tac_insert");

  if(!self.var_ae9100af7ee2e95b) {
    thread function_53406cd7eebf8436();
  }

  while(true) {
    if(!isDefined(self.setspawnpoint)) {
      self setclientomnvar("ui_tom_spawn_id_" + tiindex, -1);
      self setclientomnvar("ui_tom_spawn_entity_" + tiindex, undefined);
      refreshplayerspawnareaomnvars();
      return;
    }

    self setclientomnvar("ui_tom_spawn_id_" + tiindex, tidata.id);
    self setclientomnvar("ui_tom_spawn_entity_" + tiindex, tidata.entity);
    waitframe();
  }
}

function evaluatesquadspawn() {
  if(!isDefined(level.squaddata)) {
    return;
  }

  self endon(#"disconnect");
  self endon(#"end_respawn");
  self notify(#"hash_80caa55b44750bd3");
  self endon(#"hash_80caa55b44750bd3");
  startindex = function_b1ab00964273cbbe(self).size;
  typeid = [];
  typeid[0] = function_2f5f4ceceab0f826("squad_0");
  typeid[1] = function_2f5f4ceceab0f826("squad_1");
  typeid[2] = function_2f5f4ceceab0f826("squad_2");
  typeid[3] = function_2f5f4ceceab0f826("squad_3");
  var_6aaa4a288ed05fba = [];

  for(i = 0; i < 4; i++) {
    data = spawnStruct();
    data.guid = undefined;
    data.entity = undefined;
    data.idmask = undefined;
    var_6aaa4a288ed05fba[i] = data;
  }

  squadrefs = [];

  for(i = 0; i < 4; i++) {
    squadrefs[i] = "squad_" + i;
  }

  while(true) {
    squadleader = squad_utility::getsquadleader(self.team, self.sessionsquadid);
    players = level.squaddata[self.team][self.sessionsquadid].players;

    for(i = 0; i < 4; i++) {
      if(!isDefined(var_6aaa4a288ed05fba[i].guid)) {
        continue;
      }

      if(!isDefined(players[i]) || players[i].guid != var_6aaa4a288ed05fba[i].guid) {
        thread refreshplayerspawnareaomnvars();
        return;
      }
    }

    for(i = 0; i < 4; i++) {
      if(i < players.size) {
        player = players[i];
      } else {
        player = undefined;
      }

      if(player == self) {
        continue;
      }

      ref = squadrefs[i];
      issquadleader = player == squadleader;
      updatesquadspawn(self.team, self.sessionsquadid, ref, player, issquadleader);
    }

    locations = getsquadspawnlocations(self.team, self.sessionsquadid);

    for(i = 0; i < 4; i++) {
      if(i < players.size) {
        player = players[i];
      } else {
        player = undefined;
      }

      ref = squadrefs[i];
      selected = locations[ref];
      var_e610ad721edfd45 = isDefined(player) && isDefined(player.vehicle) && player.vehicle.israllypointvehicle;

      if(selected && self != player && !var_e610ad721edfd45) {
        indanger = function_842dc99860cc6c8f(player);
        idmask = typeid[i];
        assert(idmask < 128, "<dev string:x15b>" + ref + "<dev string:x2ab>" + idmask + "<dev string:x180>" + 128 + "<dev string:x19f>");

        if(indanger) {
          idmask += 128;
        }

        if(issquadleader) {
          idmask += 256;
        }

        if(isDefined(player.vehicle)) {
          idmask += 512;

          if(vehicle_occupancy::function_41d81defa67de264(player.vehicle).size == 0 || !vehicle_interact::function_ecedc4c793a25cb(player.vehicle)) {
            idmask += 1024;
          }

          if(player.vehicle vehicle::get_ref() == % "hash_49602cb7beee6fba") {
            idmask += 4096;
          }
        }

        idmask += player.sessionuimemberindex << 13;

        if(!isDefined(var_6aaa4a288ed05fba[i].guid)) {
          var_6aaa4a288ed05fba[i].guid = player.guid;
        }

        if(!isDefined(var_6aaa4a288ed05fba[i].entity) && isDefined(selected) && isDefined(selected.dynamicent)) {
          var_6aaa4a288ed05fba[i].entity = selected.dynamicent;
          self setclientomnvar("ui_tom_spawn_entity_" + startindex + i, selected.dynamicent);
        }

        if(var_6aaa4a288ed05fba[i].idmask != idmask) {
          var_6aaa4a288ed05fba[i].idmask = idmask;
          self setclientomnvar("ui_tom_spawn_id_" + startindex + i, idmask);
        }

        continue;
      }

      if(isDefined(var_6aaa4a288ed05fba[i].entity)) {
        var_6aaa4a288ed05fba[i].entity = undefined;
        self setclientomnvar("ui_tom_spawn_entity_" + startindex + i, undefined);
      }

      if(isDefined(var_6aaa4a288ed05fba[i].idmask) && var_6aaa4a288ed05fba[i].idmask != -1) {
        var_6aaa4a288ed05fba[i].idmask = -1;
        self setclientomnvar("ui_tom_spawn_id_" + startindex + i, -1);
      }
    }

    waitframe();
  }
}

function handlerespawnselection(spawnedasspectator, timeuntilspawn) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  respawntype = undefined;

  if(!isDefined(respawntype)) {
    if(level.usec130spawnfirstonly && level.usec130spawn && !self.spawnedusingc130 && isDefined(level.spawnc130[self.team])) {
      respawntype = 1;
    } else if(level.usesquadspawn) {
      respawntype = 0;
    } else if(level.usespawnselection) {
      respawntype = 2;
    } else if(level.usec130spawn) {
      respawntype = 1;
    } else {
      respawntype = 3;
    }
  }

  initialtime = gettime();
  selectionmade = 0;

  while(!selectionmade) {
    currenttime = gettime();
    spawndelay = (initialtime + timeuntilspawn * 1000 - currenttime) / 1000;

    switch (respawntype) {
      case 0:
        self.squadspawnconfirmed = 0;
        self.squadspawnaborted = 0;

        if(!isai(self)) {
          thread handlesquadspawnabort();
        }

        if(!spawnedasspectator) {
          thread playerlogic::respawn_asspectator(self.origin + (0, 0, 60), self.angles);
        }

        spawnedasspectator = 1;
        startindex = self.spawnselectedsquadmate ?? 0;

        if(thread cyclevalidsquadspectate(startindex, 1)) {
          if(!isai(self)) {
            result = handlesquadspawnconfirm(spawndelay);

            if(!result) {
              self.squadspawnaborted = 1;
            } else {
              self.squadspawnconfirmed = 1;
            }
          } else {
            timeuntilspawnmessaging(timeuntilspawn, "spawn_revive_wait");

            if(utility::cointoss()) {
              self.squadspawnconfirmed = 1;
            } else {
              self.squadspawnaborted = 1;
            }
          }
        } else {
          self.squadspawnaborted = 1;
        }

        if(self.squadspawnaborted) {
          self.forcespectatorclient = -1;

          if(level.usec130spawn) {
            respawntype = 1;
          } else if(level.usespawnselection) {
            respawntype = 2;
          } else {
            respawntype = 3;
          }
        } else {
          selectionmade = 1;
        }

        break;
      case 1:
        thread spawncamera::startspawncamera();
        cameradelay = spawncamera::getspawncamerawaittime();

        if(!isDefined(cameradelay)) {
          cameradelay = 0;
        }

        if(level.usec130spawnfirstonly) {
          self.spawnedusingc130 = 1;
        }

        spawntoc130();
        selectionmade = 1;
        break;
      case 2:
        caninfil = flags::gameflag("infil_will_run") && !istrue(flags::gameflag("infil_started"));

        if((game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict" || game_utility::getgametype() == "bigctf") && !caninfil && !flags::gameflag("prematch_done")) {
          camerapositions = [[level.var_5fb58f5bb9552416]](self.team);
          cament = spawn("script_model", camerapositions.startorigin);
          cament setModel("tag_origin");
          cament.angles = camerapositions.startangles;
          self cameralinkTo(cament, "tag_origin");
          cament moveTo(camerapositions.endorigin, 18);
          cament rotateTo(camerapositions.endangles, 18);
          flags::gameflagwait("prematch_done");
          self cameraunlink();
          self.spawncameratime = 0.5;
          thread spawncamera::startspawncamera(0, 0.5, 0.5);
        } else {
          self.spawncameratime = 0.5;
          thread spawncamera::startspawncamera(0, 0.5, 0.5);
        }

        cameradelay = spawncamera::getspawncamerawaittime();

        if(!isDefined(cameradelay)) {
          cameradelay = 0;
        }

        waitforspawnselection(spawndelay + cameradelay);

        if(isDefined(self.selectedspawnarea)) {
          selectionmade = 1;
        }

        break;
      case 3:
        thread spawncamera::startspawncamera();
        cameradelay = spawncamera::getspawncamerawaittime();

        if(!isDefined(cameradelay)) {
          cameradelay = 0;
        }

        timeuntilspawnmessaging(spawndelay + cameradelay, level.var_791076e7de107dc2);
        selectionmade = 1;
        break;
    }
  }

  if(needsbuttontorespawn()) {
    if(!self.waitingtoselectclass) {
      lower_message::setlowermessageomnvar("press_to_spawn");
    }

    if(!spawnedasspectator) {
      thread playerlogic::respawn_asspectator(self.origin + (0, 0, 60), self.angles);
    }

    spawnedasspectator = 1;
    waitrespawnbutton();
  }

  thread spawncamera::endspawncamera();
}

function handlesquadspawnabort() {
  self endon(#"disconnect");
  self notify(#"hash_6cbb7f09be21fc74");
  self endon(#"hash_6cbb7f09be21fc74");
  self notifyonplayercommand("switchSpawnMethod", "+stance");
  self waittill(#"switchSpawnMethod");
  self.forcespectatorclient = -1;
  self.squadspawnaborted = 1;
  self notify(#"hash_f67af4cdaf1c9e7c");
}

function handlesquadspawncycle() {
  self endon(#"disconnect");
  self endon(#"end_respawn");
  self endon(#"hash_f67af4cdaf1c9e7c");
  self notify(#"hash_d3b44b420522b35c");
  self endon(#"hash_d3b44b420522b35c");
  self notifyonplayercommand("cyclePos", "+gostand");

  while(true) {
    result = utility::waittill_any_return("cyclePos", "cycleNeg");

    if(isDefined(result)) {
      current = self getspectatingplayer();

      if(result == "cyclePos") {
        thread cyclevalidsquadspectate(current.sessionuimemberindex, 1);
        continue;
      }

      if(result == "cycleNeg") {
        thread cyclevalidsquadspectate(current.sessionuimemberindex, 0);
      }
    }
  }
}

function handlesquadspawnconfirm(timeuntilspawn) {
  self endon(#"disconnect");
  self endon(#"end_respawn");
  self endon(#"hash_f67af4cdaf1c9e7c");
  timeuntilspawnmessaging(timeuntilspawn, level.var_791076e7de107dc2);
  lower_message::setlowermessageomnvar("squad_spawn");
  self notifyonplayercommand("respawn_confirm", "+usereload");
  self waittill(#"respawn_confirm");
  return true;
}

function cyclevalidsquadspectate(startindex, positive) {
  self endon(#"disconnect");
  self endon(#"end_respawn");
  self endon(#"hash_f67af4cdaf1c9e7c");
  self notify(#"hash_c306feae2ef5bdce");
  self endon(#"hash_c306feae2ef5bdce");
  players = level.squaddata[self.team][self.sessionsquadid].players;
  checkindex = startindex;
  step = positive ? 1 : -1;

  for(i = 0; i < players.size; i++) {
    if(iscurrentspectatetarget(players[checkindex]) || !issquadspawnable(players[checkindex])) {
      checkindex += step;

      if(checkindex == players.size) {
        checkindex = 0;
      }

      if(checkindex == -1) {
        checkindex = players.size - 1;
      }

      continue;
    }

    thread monitorsquadspectator(players[checkindex]);
    return true;
  }

  return false;
}

function iscurrentspectatetarget(player) {
  if(!isDefined(self.forcespectatorclient)) {
    return false;
  }

  spectatingteammate = self getspectatingplayer();

  if(!isDefined(spectatingteammate)) {
    return false;
  }

  return player == spectatingteammate;
}

function issquadspawnable(player) {
  if(!isDefined(player)) {
    return false;
  }

  if(!player::isreallyalive(player)) {
    return false;
  }

  if(player.inspawncamera) {
    return false;
  }

  if(player isskydiving()) {
    return false;
  }

  if(player utility::isusingremote()) {
    return false;
  }

  return true;
}

function function_b32768f992d1c069(params) {
  if(getdvarint(@ "hash_99a922188ec4750f", 0) == 1) {
    thread spawnscoring::squadspawndebug();
  }
}

function function_842dc99860cc6c8f(player) {
  currenttime = gettime();

  if(player.var_f8405ef19479a67d == currenttime) {
    return player.indanger;
  }

  player.var_f8405ef19479a67d = currenttime;
  player.indanger = issquadspawnable(player) && issquadmateindanger(player);
  return player.indanger;
}

function issquadmateindanger(player) {
  currenttime = gettime();

  if(isDefined(player) && isDefined(player.pers["lastDamageTime"]) && player.pers["lastDamageTime"] + 5000 > currenttime || isDefined(player.lasttimedamaged) && player.lasttimedamaged + 5000 > currenttime) {
    return true;
  }

  if(player isonladder()) {
    return true;
  }

  player battlechatter_mp::validaterecentattackers();

  if(isDefined(player.recentattackers) && player.recentattackers.size > 0) {
    return true;
  }

  if(isDefined(player.lastweaponfiretimestart) && player.lastweaponfiretimestart + 3000 > currenttime) {
    return true;
  }

  if(player.lastweaponfiretimestart > player.lastweaponfiretimeend || isDefined(player.lastweaponfiretimestart) && !isDefined(player.lastweaponfiretimeend)) {
    return true;
  }

  var_9d0aa56dc9d441ba = player getclosestenemy(384, 100, 1);

  if(isDefined(var_9d0aa56dc9d441ba)) {
    return true;
  }

  if(isDefined(player.vehicle)) {
    if(player.vehicle.burningdown) {
      return true;
    }

    if(weapon_utility::islockedonto(player.vehicle)) {
      return true;
    }
  }

  if(outofbounds::isoob(player)) {
    return true;
  }

  if(getdvarint(@ "hash_3728c11e46ec4b26", 0) == 1) {
    bucket = player getspawnbucketforplayer(1, player.origin);
    bucket = spawnlogic::getspawnbucketfromstring(bucket);

    if(bucket >= 2) {
      return true;
    }
  }

  if(isDefined(player) && isDefined(player.nogroundfoundtime) && player.nogroundfoundtime + 1000 > currenttime) {
    return true;
  }

  if(level.var_707d78245a70bb4b > 0) {
    foreach(objective in level.objectives) {
      distsq = distancesquared(player.origin, gameobjects_common::get_origin(objective));

      if(distsq < level.var_707d78245a70bb4b) {
        return true;
      }
    }
  }

  return false;
}

function monitorsquadspectator(target) {
  self endon(#"disconnect");
  self endon(#"end_respawn");
  self endon(#"hash_f67af4cdaf1c9e7c");
  self notify(#"hash_6fdb97d8983a7d32");
  self endon(#"hash_6fdb97d8983a7d32");
  index = target.sessionuimemberindex;
  self.forcespectatorclient = target getentitynumber();
  self forcethirdpersonwhenspectating();
  thread handlesquadspawncycle();

  while(issquadspawnable(target)) {
    if(issquadmateindanger(target)) {
      self setclientomnvar("ui_squad_spawn_combat", 1);
    } else {
      self setclientomnvar("ui_squad_spawn_combat", 0);
    }

    self.squadspectatepos = target.origin + anglesToForward(target.angles) * -80 + (0, 0, 64);
    self.squadspectateang = target.angles;
    waitframe();
  }

  if(!thread cyclevalidsquadspectate(index, 1)) {
    self.squadspawnaborted = 0;
    self notify(#"hash_f67af4cdaf1c9e7c");
  }
}

function spawntoc130() {
  self endon(#"disconnect");

  while(level.usec130spawn && !isDefined(level.spawnc130)) {
    waitframe();
  }

  if(!level.usec130spawn || !isDefined(level.spawnc130[self.team])) {
    wait 1.5;
    return;
  }

  if(!level.usec130spawnfirstonly && isDefined(level.timeuntilnextc130) && level.timeuntilnextc130[self.team] - gettime() <= (level.flighttime + level.timebetweenc130passes) * 1000) {
    lower_message::setlowermessageomnvar("waiting_for_c130", int(level.timeuntilnextc130[self.team]));
  } else {
    lower_message::setlowermessageomnvar("clear_lower_msg");
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_fb347c5f16116383"][#"spawnPlayerToC130"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self thread[[var_32dbca3143d9c4a5]]();
  }

  if(isDefined(level.spawnc130[self.team])) {
    self waittill(#"hash_a3d0ae213d1bbc7e");
  }
}

function needsbuttontorespawn() {
  if(getmatchrulesdata("commonOption", "forceRespawn") != 0) {
    return false;
  }

  if(!self.hasspawned) {
    return false;
  }

  wavebased = getmatchrulesdata("commonOption", "waveRespawnDelay") > 0;

  if(wavebased) {
    return false;
  }

  if(self.wantsafespawn) {
    return false;
  }

  return true;
}

function waitrespawnbutton() {
  self endon(#"disconnect");
  self endon(#"end_respawn");

  while(true) {
    if(self useButtonPressed()) {
      break;
    }

    wait 0.05;
  }
}

function timeuntilspawnmessaging(timeuntilspawn, reason) {
  self endon(#"disconnect");

  if(timeuntilspawn > 0) {
    if(!isDefined(reason)) {
      reason = level.var_791076e7de107dc2;
    }

    lower_message::setlowermessageomnvar(reason, int(gettime() + timeuntilspawn * 1000));
    utility::waittill_any_timeout_no_endon_death(timeuntilspawn, "force_spawn");
  }
}

function managesquadcameraposition(ref) {
  self notify(#"hash_66b66b05c88c5d44");
  self endon(#"hash_66b66b05c88c5d44");
  self endon(#"disconnect");
  self endon(#"end_respawn");
  self endon(#"hash_f540c8a93cb75761");
  self endon(#"hash_cd5d52713de758c5");
  index = undefined;

  if(ref == "squad_leader") {
    index = level.squaddata[self.team][self.sessionsquadid].squadleader.sessionuimemberindex;
  } else {
    index = int(getsubstr(ref, ref.size - 1, ref.size));
  }

  goalplayer = undefined;

  if(isDefined(level.squaddata[self.team][self.sessionsquadid]) && isDefined(level.squaddata[self.team][self.sessionsquadid].players[index])) {
    goalplayer = level.squaddata[self.team][self.sessionsquadid].players[index];
  }

  forward = level.spawnselectionteamforward[self.team];

  while(isDefined(self.spawncameraent) && isDefined(goalplayer)) {
    goalposition = [];
    goalangles = [];

    if(level.usestaticspawnselectioncamera) {
      temp = getstaticcameraposition(self.team);
      goalposition = temp.origin;
      goalangles = temp.angles;
    } else {
      heightoffset = 7000;

      if(level.useunifiedspawnselectioncameraheight) {
        heightoffset = function_ceff7e3b58ecd747();
      }

      goalposition = goalplayer.origin + forward * -8500 + (0, 0, heightoffset);
      goalvector = vectorNormalize(goalplayer.origin - goalposition);
      goalangles = script::vectortoanglessafe(goalvector, (0, 0, 1));
      goalposition += [[level.var_81d027302ddd38f4]](self.team, goalplayer.origin);
    }

    self.spawncameratargetpos = goalposition;
    self.spawncameratargetang = goalangles;
    self.spawncameraent moveTo(goalposition, 0.25, 0.05, 0.2);
    self.spawncameraent rotateTo(goalangles, 0.25, 0.05, 0.2);
    waitframe();
  }
}

function managevehiclecameraposition(ref) {
  self notify(#"hash_53d964444a0b3b7f");
  self endon(#"hash_53d964444a0b3b7f");
  self endon(#"disconnect");
  self endon(#"end_respawn");
  self endon(#"hash_f540c8a93cb75761");
  self endon(#"hash_cd5d52713de758c5");
  vehicleent = level.spawnselectionlocations[ref][self.team].dynamicent;
  forward = level.spawnselectionteamforward[self.team];
  var_8fa90df34effad92 = 0;

  while(isDefined(self.spawncameraent) && isDefined(vehicleent) && !vehicleent.isdestroyed) {
    goalposition = [];
    goalangles = [];

    if(level.usestaticspawnselectioncamera) {
      temp = getstaticcameraposition(self.team);
      goalposition = temp.origin;
      goalangles = temp.angles;
    } else {
      heightoffset = 7000;

      if(level.useunifiedspawnselectioncameraheight) {
        heightoffset = function_ceff7e3b58ecd747();
      }

      goalposition = vehicleent.origin + forward * -8500 + (0, 0, heightoffset);
      groundpos = level.spawnselectionlocations[ref][self.team].anchorentity.origin;
      camerapos = groundpos + forward * -8500 + (0, 0, heightoffset);
      toground = vectorNormalize(groundpos - camerapos);
      goalangles = script::vectortoanglessafe(toground, (0, 0, 1));
      goalposition += [[level.var_81d027302ddd38f4]](self.team, groundpos);
    }

    self.spawncameratargetpos = goalposition;
    self.spawncameratargetang = goalangles;

    if(!isDefined(self.spawncameraendtime) || gettime() > self.spawncameraendtime) {
      self.spawncameraent moveTo(goalposition, 0.25, 0.05, 0.2);
      self.spawncameraent rotateTo(goalangles, 0.25, 0.05, 0.2);
    } else if(!var_8fa90df34effad92) {
      var_8fa90df34effad92 = 1;
      self.spawncameraent moveTo(goalposition, self.spawncameratime, self.spawncameratime * 0.3, self.spawncameratime * 0.4);
      self.spawncameraent rotateTo(goalangles, self.spawncameratime, self.spawncameratime * 0.3, self.spawncameratime * 0.4);
    }

    waitframe();
  }
}

function managevehiclehealthui(ref) {
  self endon(#"disconnect");
  self endon(#"end_respawn");
  self endon(#"tac_ops_spawn_focus_changed");
  self notify(#"hash_10d8ec26bd579ea2");
  self endon(#"hash_10d8ec26bd579ea2");
  vehicleent = level.spawnselectionlocations[ref][self.team].dynamicent;
  self setclientomnvar("ui_tom_veh_health_percent", 0);
  waitframe();
  var_2842c01eaabe998a = undefined;

  while(isDefined(vehicleent)) {
    healthpercent = int(clamp(vehicleent.health / vehicleent.maxhealth * 100, 0, 100));

    if(healthpercent < 0) {
      println("<dev string:x2b9>");
    }

    if(var_2842c01eaabe998a != healthpercent) {
      self setclientomnvar("ui_tom_veh_health_percent", int(healthpercent));
      var_2842c01eaabe998a = healthpercent;
    }

    waitframe();
  }
}

function getclosestavailablespawnlocation() {
  closestdistsq = undefined;
  closestref = undefined;

  if(!flags::gameflag("prematch_done") && (game_utility::getgametype() == "arm" || game_utility::getgametype() == "conflict" || game_utility::getgametype() == "bigctf") || !isDefined(self.hasvisitedgwspawnselection)) {
    if(self.team == "axis" || self.team == "team_three" || self.team == "team_four") {
      closestref = "gw_fob_axisHQ";
    } else {
      closestref = "gw_fob_alliesHQ";
    }

    self.hasvisitedgwspawnselection = 1;
  } else {
    availablespawnlocations = function_b1ab00964273cbbe(self);

    foreach(ref in availablespawnlocations) {
      obj = level.spawnselectionlocations[ref][self.team];
      distsq = distancesquared(self.origin, obj.anchorentity.origin);

      if(!isDefined(distsq)) {
        continue;
      }

      if(level.var_12b63dd9890dabcc && isDefined(level.objectives[obj.objectivekey]) && isobjectiveindanger(obj.objectivekey, self.team)) {
        continue;
      }

      if(issubstr(ref, "alliesHQ") || issubstr(ref, "axisHQ")) {
        if(distsq < 4194304) {
          closestdistsq = distsq;
          closestref = ref;
          break;
        }
      }

      if(!isDefined(closestdistsq) || distsq < closestdistsq) {
        closestdistsq = distsq;
        closestref = ref;
      }
    }

    if(isDefined(level.squadspawnselectionlocations[self.team][self.sessionsquadid])) {
      locations = getsquadspawnlocations(self.team, self.sessionsquadid);

      foreach(loc in locations) {
        if(!isDefined(loc.dynamicent.origin) || loc.dynamicent == self) {
          continue;
        }

        distsq = distancesquared(self.origin, loc.dynamicent.origin);

        if(distsq < closestdistsq) {
          closestdistsq = distsq;
          closestref = loc.typeref;
          dynamicent = loc.dynamicent;
        }
      }
    }
  }

  if(issubstr(closestref, "<dev string:x2be>")) {
    println("<dev string:x2c6>");
  }

  id = -1;

  if(isDefined(closestref)) {
    id = function_2f5f4ceceab0f826(closestref);
    self setclientomnvar("ui_tom_previous_selection", id);
    self.forcedspawncameraref = closestref;
    thread function_420cf845661ed8d3();

    if(issubstr(closestref, "squad") && dynamicent) {
      thread function_7d83478f3b710467(dynamicent);
    }

    return;
  }

  self setclientomnvar("ui_tom_previous_selection", -1);
  self.forcedspawncameraref = undefined;
}

function getstaticcameraposition(team) {
  var_2bc501c9ea30aef4 = spawnStruct();

  if(isDefined(level.var_df44da1a31f642fe) && isDefined(level.var_c5481112b07bd294)) {
    var_2bc501c9ea30aef4.origin = level.var_df44da1a31f642fe;
    var_2bc501c9ea30aef4.angles = level.var_c5481112b07bd294;
    return var_2bc501c9ea30aef4;
  }

  assert(isDefined(game_utility::getlocaleid()), "<dev string:x2fa>");

  if(level.mapname == "mp_locale_test") {
    switch (level.localeid) {
      case #"hash_369d96655b32d0ca":
        if(team == "axis") {
          var_2bc501c9ea30aef4.origin = (2094, -1804, 2763);
          var_2bc501c9ea30aef4.angles = (54, 40, 0);
        } else {
          var_2bc501c9ea30aef4.origin = (2315, 1956, 2763);
          var_2bc501c9ea30aef4.angles = (54, 296, 0);
        }

        break;
      case #"hash_369d97655b32d25d":
        if(team == "axis") {
          var_2bc501c9ea30aef4.origin = (5556, -1368, 2464);
          var_2bc501c9ea30aef4.angles = (56, 42, 0);
        } else {
          var_2bc501c9ea30aef4.origin = (5636, 1630, 2446);
          var_2bc501c9ea30aef4.angles = (56, 307, 0);
        }

        break;
      default:
        if(team == "axis") {
          var_2bc501c9ea30aef4.origin = (0, 0, 0);
          var_2bc501c9ea30aef4.angles = (0, 0, 0);
        } else {
          var_2bc501c9ea30aef4.origin = (0, 0, 0);
          var_2bc501c9ea30aef4.angles = (0, 0, 0);
        }

        break;
    }
  } else {
    switch (level.localeid) {
      case #"hash_369d95655b32cf37":
        if(team == "axis") {
          var_2bc501c9ea30aef4.origin = (30965, 28984, 12785);
          var_2bc501c9ea30aef4.angles = (53, 82, 0);
        } else {
          var_2bc501c9ea30aef4.origin = (35294, 53430, 12785);
          var_2bc501c9ea30aef4.angles = (50, 260, 0);
        }

        break;
      case #"hash_369d96655b32d0ca":
        if(team == "axis") {
          var_2bc501c9ea30aef4.origin = (35294, 53430, 12785);
          var_2bc501c9ea30aef4.angles = (50, 260, 0);
        } else {
          var_2bc501c9ea30aef4.origin = (30965, 28984, 12785);
          var_2bc501c9ea30aef4.angles = (53, 82, 0);
        }

        break;
      case #"hash_369d97655b32d25d":
        if(team == "axis") {
          var_2bc501c9ea30aef4.origin = (0, 0, 0);
          var_2bc501c9ea30aef4.angles = (0, 0, 0);
        } else {
          var_2bc501c9ea30aef4.origin = (0, 0, 0);
          var_2bc501c9ea30aef4.angles = (0, 0, 0);
        }

        break;
      case #"hash_2cd7bb8e90f46c32":
      case #"hash_2cdb2a8e90f75986":
      case #"hash_2cdb2d8e90f75e3f":
        var_2bc501c9ea30aef4.origin = (6000, -46000, 19500);
        var_2bc501c9ea30aef4.angles = (73, 130, 0);
        break;
      case #"hash_2ce1348e90fbe672":
      case #"hash_2ce1358e90fbe805":
        var_2bc501c9ea30aef4.origin = (-33000, -23775, 12650);
        var_2bc501c9ea30aef4.angles = (82, 111, 0);
        break;
      default:
        if(team == "axis") {
          var_2bc501c9ea30aef4.origin = (0, 0, 0);
          var_2bc501c9ea30aef4.angles = (0, 0, 0);
        } else {
          var_2bc501c9ea30aef4.origin = (0, 0, 0);
          var_2bc501c9ea30aef4.angles = (0, 0, 0);
        }

        break;
    }
  }

  return var_2bc501c9ea30aef4;
}

function function_ceff7e3b58ecd747() {
  if(getdvarint(@ "hash_9d53a38d10c6bbc5", 0) > 0) {
    return getdvarint(@ "hash_9d53a38d10c6bbc5", 0);
  }

  if(!isDefined(level.localeid)) {
    return 7000;
  }

  if(level.mapname == "mp_locale_test") {
    switch (level.localeid) {
      case #"hash_369d96655b32d0ca":
        return 7000;
      case #"hash_369d97655b32d25d":
        return 7000;
      case #"hash_369d88655b32bac0":
        return 7000;
      case #"hash_369d89655b32bc53":
        return 7000;
      case #"hash_2cd7bf8e90f4727e":
        return 12000;
      default:
        return 7000;
    }

    return;
  }

  switch (level.localeid) {
    case #"hash_369d95655b32cf37":
      return 7000;
    case #"hash_369d96655b32d0ca":
      return 8000;
    case #"hash_369d97655b32d25d":
      return 8000;
    case #"hash_369d88655b32bac0":
      return 8000;
    case #"hash_369d89655b32bc53":
      return 8000;
    case #"hash_2cd4bf8e90f233e7":
      return 7000;
    case #"hash_2cd4be8e90f23254":
      return 5000;
    case #"hash_2cd7bf8e90f4727e":
      return 12000;
    default:
      return 7000;
  }
}

function updatefobindanger() {
  if(!level.usespawnselection) {
    return;
  }

  level thread updatefobspawnsindanger();

  while(true) {
    foreach(team in level.teamnamelist) {
      foreach(entry in level.availablespawnlocations[team]) {
        selected = level.spawnselectionlocations[entry][team];

        if(isDefined(selected) && isDefined(selected.objectivekey)) {
          selected.indanger = isobjectiveindanger(selected.objectivekey, team);
        }
      }
    }

    waitframe();
  }
}

function updatefobspawnsindanger() {
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  while(!isDefined(level.spawnselectionlocations)) {
    waitframe();
  }

  while(true) {
    foreach(team in level.teamnamelist) {
      testplayer = teams::getteamdata(team, "players")[0];

      foreach(location in level.availablespawnlocations[team]) {
        if(!issubstr(location, "HQ") && issubstr(location, "fob")) {
          canuseprimary = 1;
          canusefallback = isDefined(level.spawnglobals.spawnsets[location + "_safe_" + team]);
          primaryset = location + "_" + team;
          fallbackset = undefined;

          if(canusefallback) {
            fallbackset = location + "_safe_" + team;
          }

          if(isDefined(level.spawninfluencezones)) {
            trigger = undefined;
            keys = getarraykeys(level.spawninfluencezones);

            foreach(key in keys) {
              if(key == location) {
                trigger = level.spawninfluencezones[key];
                break;
              }
            }

            if(isDefined(trigger) && trigger function_d3a9fc8fb733aee8(team_utility::getenemyteams(team))) {
              canuseprimary = 0;
            }
          }

          indanger = 0;

          if(isDefined(testplayer)) {
            var_caf46cea19cbbe1e = undefined;
            var_a244c8b5d8c617be = undefined;

            if(canuseprimary) {
              if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
                if(isDefined(level.spawnselectionlocations[location][team].spawngroup)) {
                  var_b2a4d126ec8dec3 = level.spawnselectionlocations[location][team].spawngroup;
                }

                var_caf46cea19cbbe1e = function_605cd231d4da14a7(testplayer, var_b2a4d126ec8dec3) ?? 1;
              } else {
                spawnlogic::activatespawnset(primaryset, 1);
                var_caf46cea19cbbe1e = testplayer getspawnbucketforplayer();
                var_caf46cea19cbbe1e = spawnlogic::getspawnbucketfromstring(var_caf46cea19cbbe1e);
              }
            }

            if(canusefallback) {
              if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
                if(isDefined(level.spawnselectionlocations[location][team].spawngroup)) {
                  var_b2a4d126ec8dec3 = level.spawnselectionlocations[location][team].spawngroup;
                }

                var_a244c8b5d8c617be = 1;
              } else {
                spawnlogic::activatespawnset(fallbackset, 1);
                var_a244c8b5d8c617be = testplayer getspawnbucketforplayer();
                var_a244c8b5d8c617be = spawnlogic::getspawnbucketfromstring(var_a244c8b5d8c617be);
              }
            }

            if(canuseprimary && canusefallback) {
              indanger = var_caf46cea19cbbe1e >= 2 && var_a244c8b5d8c617be >= 2;
            } else if(canuseprimary && !canusefallback) {
              indanger = var_caf46cea19cbbe1e >= 2;
            } else if(canusefallback) {
              indanger = var_a244c8b5d8c617be >= 2;
            }
          }

          objectivekey = level.spawnselectionlocations[location][team].objectivekey;
          level.objectives[objectivekey].spawnpointdanger = indanger;
          level.objectives[objectivekey].spawnpointdangertime = gettime();
        }
      }
    }

    wait 1;
  }
}

function updatespecificfobindanger(location, player, team) {
  spawnkey = spawnlogic::function_d5c160a4110b573e();
  objectivekey = level.spawnselectionlocations[location][team].objectivekey;

  if(!(isDefined(objectivekey) && isDefined(level.objectives[objectivekey]) && isDefined(level.objectives[objectivekey].spawnpointdangertime)) || level.objectives[objectivekey].spawnpointdangertime == gettime()) {
    return;
  }

  canuseprimary = 1;
  canusefallback = isDefined(level.spawnglobals.spawnsets[location + "_safe_" + team]);
  primaryset = location + "_" + team;
  fallbackset = undefined;

  if(canusefallback) {
    fallbackset = location + "_safe_" + team;
  }

  if(isDefined(level.spawninfluencezones)) {
    trigger = undefined;
    keys = getarraykeys(level.spawninfluencezones);

    foreach(key in keys) {
      if(key == location) {
        trigger = level.spawninfluencezones[key];
        break;
      }
    }

    if(isDefined(trigger) && trigger.numplayers[team_utility::getotherteam(team)] > 0) {
      canuseprimary = 0;
    }
  }

  indanger = 0;

  if(isDefined(player)) {
    var_caf46cea19cbbe1e = undefined;
    var_a244c8b5d8c617be = undefined;

    if(canuseprimary) {
      if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
        if(isDefined(level.spawnselectionlocations[location][team].spawngroup)) {
          var_b2a4d126ec8dec3 = level.spawnselectionlocations[location][team].spawngroup;
        }

        var_caf46cea19cbbe1e = function_605cd231d4da14a7(player, var_b2a4d126ec8dec3) ?? 1;
      } else {
        spawnlogic::activatespawnset(primaryset, 1);
        var_caf46cea19cbbe1e = player getspawnbucketforplayer();
        var_caf46cea19cbbe1e = spawnlogic::getspawnbucketfromstring(var_caf46cea19cbbe1e);
      }
    }

    if(canusefallback) {
      if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
        if(isDefined(level.spawnselectionlocations[location][team].spawngroup)) {
          var_b2a4d126ec8dec3 = level.spawnselectionlocations[location][team].spawngroup;
        }

        var_a244c8b5d8c617be = 1;
      } else {
        spawnlogic::activatespawnset(fallbackset, 1);
        var_a244c8b5d8c617be = player getspawnbucketforplayer();
        var_a244c8b5d8c617be = spawnlogic::getspawnbucketfromstring(var_a244c8b5d8c617be);
      }
    }

    if(canuseprimary && canusefallback) {
      indanger = var_caf46cea19cbbe1e >= 2 && var_a244c8b5d8c617be >= 2;
    } else if(canuseprimary && !canusefallback) {
      indanger = var_caf46cea19cbbe1e >= 2;
    } else if(canusefallback) {
      indanger = var_a244c8b5d8c617be >= 2;
    }
  }

  level.objectives[objectivekey].spawnpointdanger = indanger;
  level.objectives[objectivekey].spawnpointdangertime = gettime();
}

function function_d39843733e6b342c() {
  self endon(#"disconnect");
  flags::gameflagwait("prematch_done");

  if(isDefined(level.var_1313d7a16469ab73[self.team].marker.objidnum)) {
    objidpoolmanager::objective_playermask_addshowplayer(level.var_1313d7a16469ab73[self.team].marker.objidnum, self);
  }

  while(self.inspawnselection) {
    waitframe();
  }

  if(isDefined(level.var_1313d7a16469ab73["axis"].marker.objidnum)) {
    objidpoolmanager::objective_playermask_hidefrom(level.var_1313d7a16469ab73["axis"].marker.objidnum, self);
  }

  if(isDefined(level.var_1313d7a16469ab73["allies"].marker.objidnum)) {
    objidpoolmanager::objective_playermask_hidefrom(level.var_1313d7a16469ab73["allies"].marker.objidnum, self);
  }
}

function function_341fbb6914aa9273() {
  if(!(isDefined(level.gw_objstruct) && isDefined(level.gw_objstruct.allieshqloc) && isDefined(level.gw_objstruct.allieshqloc.marker))) {
    return;
  }

  if(self.team == "allies") {
    if(level.var_b17e4d64b50fbb75) {
      objidpoolmanager::objective_playermask_hidefrom(level.gw_objstruct.allieshqloc.marker.objidnum, self);
    } else {
      objidpoolmanager::objective_playermask_addshowplayer(level.gw_objstruct.allieshqloc.marker.objidnum, self);
    }

    return;
  }

  if(level.var_b17e4d64b50fbb75) {
    objidpoolmanager::objective_playermask_hidefrom(level.gw_objstruct.axishqloc.marker.objidnum, self);
    return;
  }

  objidpoolmanager::objective_playermask_addshowplayer(level.gw_objstruct.axishqloc.marker.objidnum, self);
}

function function_6fbe1a9ef2181384() {
  if(!(isDefined(level.gw_objstruct) && isDefined(level.gw_objstruct.allieshqloc) && isDefined(level.gw_objstruct.allieshqloc.marker))) {
    return;
  }

  if(self.team == "allies") {
    if(level.var_3bc45e5a882b3afe) {
      objidpoolmanager::objective_playermask_hidefrom(level.gw_objstruct.allieshqloc.marker.objidnum, self);
    } else {
      objidpoolmanager::objective_playermask_addshowplayer(level.gw_objstruct.allieshqloc.marker.objidnum, self);
    }

    return;
  }

  if(level.var_3bc45e5a882b3afe) {
    objidpoolmanager::objective_playermask_hidefrom(level.gw_objstruct.axishqloc.marker.objidnum, self);
    return;
  }

  objidpoolmanager::objective_playermask_addshowplayer(level.gw_objstruct.axishqloc.marker.objidnum, self);
}

function function_c85cca8934015666(spawnkey, spawnvalue, team, var_3b0b31029995bd64 = (0, 0, 0), var_20cfcdecc93556fa = undefined) {
  spawnset = team == game["attackers"] ? #"hq_attacker" : #"hq_defender";
  typeref = function_b23d8dc33da1012d(team);
  function_d953eb58d1a2b552(#"hq", spawnset, spawnkey, spawnvalue, team, typeref, undefined, var_3b0b31029995bd64, var_20cfcdecc93556fa);
  return typeref;
}

function function_7b975293307a51ea(spawnkey, var_a5d26aa00d7e25b5, var_84f507eff4cc97a1, objectivekey = undefined, var_3b0b31029995bd64 = (0, 0, 0), var_20cfcdecc93556fa = undefined) {
  typeref = function_cd2a2ce648fb8544();
  var_70894489aa5adaf2 = function_2a3fc78ad3e5e3b3(typeref);

  if(var_a5d26aa00d7e25b5) {
    var_8b531a3a07be354 = function_1d22a5b6bd75ceac(typeref, 1);
    function_d953eb58d1a2b552(var_70894489aa5adaf2, var_8b531a3a07be354, spawnkey, var_a5d26aa00d7e25b5, game["attackers"], typeref, objectivekey, var_3b0b31029995bd64, var_20cfcdecc93556fa);
  }

  if(var_84f507eff4cc97a1) {
    var_ad8a6cf10af68260 = function_1d22a5b6bd75ceac(typeref, 0);
    function_d953eb58d1a2b552(var_70894489aa5adaf2, var_ad8a6cf10af68260, spawnkey, var_84f507eff4cc97a1, game["defenders"], typeref, objectivekey, var_3b0b31029995bd64, var_20cfcdecc93556fa);
  }

  if(isDefined(objectivekey) && !isDefined(level.objectives[objectivekey].objidnum)) {
    level.objectives[objectivekey].objidnum = objectivekey;
  }

  return typeref;
}

function function_41267189197b18e5(var_c7f618e57f2b527 = 1.2, var_718e6b9e8471987c = 1000, var_374e1ba52c0ef743 = 90) {
  var_ffa2c126556d362e = function_b23d8dc33da1012d(game["attackers"]);
  var_e24536d1315029fa = function_b23d8dc33da1012d(game["defenders"]);
  var_e055fe43ccc77f93 = level.spawnselectionlocations[var_ffa2c126556d362e][game["attackers"]].origin;
  var_4e9283f3a185dfc7 = level.spawnselectionlocations[var_e24536d1315029fa][game["defenders"]].origin;
  attackerdirection = vectorNormalize(var_4e9283f3a185dfc7 - var_e055fe43ccc77f93);
  var_ab4dc21475f42af2 = attackerdirection * -1;
  midpoint = averagepoint([var_e055fe43ccc77f93, var_4e9283f3a185dfc7]);
  height = length(var_e055fe43ccc77f93 - var_4e9283f3a185dfc7) / 2 / tan(var_374e1ba52c0ef743 / 2) * var_c7f618e57f2b527 + var_718e6b9e8471987c;
  attackerangles = axistoangles((0, 0, 1) * -1, attackerdirection, vectorcross(attackerdirection, (0, 0, 1)));
  var_bc635793764f7969 = axistoangles((0, 0, 1) * -1, var_ab4dc21475f42af2, vectorcross(var_ab4dc21475f42af2, (0, 0, 1)));
  spawncamera::function_44b2ee31180f4f3e("override");
  spawncamera::function_a49a8c02c13be68b("override", game["attackers"], midpoint + (0, 0, height), attackerangles);
  spawncamera::function_a49a8c02c13be68b("override", game["defenders"], midpoint + (0, 0, height), var_bc635793764f7969);
}

function function_ce472062a1df5d9a(disabled) {
  level.var_3e7bd8426fc8f6e2 = disabled;
}

function function_448f0b8a570b10cb(var_399cc8b56e538131 = 0) {
  level.var_725fae12857bd120 = var_399cc8b56e538131;
  level thread updatefobindanger();
}

function function_d275ae53fcb5bb77(objectivekey) {
  foreach(value in level.spawnselectionlocations) {
    foreach(entry in value) {
      if(entry.objectivekey == objectivekey) {
        return entry.typeref;
      }
    }
  }
}

function function_ac7adb731194066d(typeref) {
  foreach(value in level.spawnselectionlocations) {
    foreach(entry in value) {
      if(entry.typeref == typeref) {
        return entry.objectivekey;
      }
    }
  }
}

function private function_605cd231d4da14a7(player, var_b2a4d126ec8dec3) {
  if(!level.var_725fae12857bd120 || !var_b2a4d126ec8dec3) {
    return;
  }

  spawnpoint = player spawnlogic::getspawnpoint(player, player.pers["team"], var_b2a4d126ec8dec3, var_b2a4d126ec8dec3);
  return spawnpoint ? spawnlogic::getspawnbucketfromstring(spawnpoint.score) : 5;
}

function private function_d953eb58d1a2b552(var_70894489aa5adaf2, spawnset, spawnkey, spawnvalue, team, typeref, objectivekey, var_3b0b31029995bd64, originoverride) {
  if(!typeref) {
    return;
  }

  spawnlogic::function_3a25709674572ad6(var_70894489aa5adaf2, spawnset, spawnkey, spawnvalue, team, 1);
  spawns = spawnlogic::function_491fcfcdc1232e11(spawnkey, spawnvalue);

  if(spawns.size == 0) {
    return;
  }

  if(!isDefined(originoverride)) {
    originoverride = function_cdb3e3c4e137d83f(spawns);
  }

  function_a94137c3c19e4581(var_70894489aa5adaf2, typeref, objectivekey, team, originoverride, var_3b0b31029995bd64);
  allowspawnlocation(typeref, team);
}

function private function_cdb3e3c4e137d83f(spawnpoints) {
  origins = [];

  foreach(spawnpoint in spawnpoints) {
    origins[origins.size] = spawnpoint.origin;
  }

  return averagepoint(origins);
}

function private function_b23d8dc33da1012d(team) {
  return team == "allies" ? "gw_fob_alliesHQ" : "gw_fob_axisHQ";
}

function private function_2a3fc78ad3e5e3b3(typeref) {
  data = function_31c64eb0381d7e19();

  foreach(entry in data) {
    if(entry[0] == typeref) {
      return entry[1];
    }
  }
}

function private function_1d22a5b6bd75ceac(typeref, isattacker) {
  data = function_31c64eb0381d7e19();

  foreach(entry in data) {
    if(entry[0] == typeref) {
      return entry[isattacker ? 2 : 3];
    }
  }
}

function private function_31c64eb0381d7e19() {
  data = [["gw_fob_01", #"hash_5b031caf63f2cdf4", #"hash_b1d5379091af3984", #"hash_fe0cd6af57f63c70"], ["gw_fob_02", #"hash_5b031faf63f2d30d", #"hash_e2ddeb514ddbf2db", #"hash_78fabe9d744550e3"], ["gw_fob_03", #"hash_5b031eaf63f2d15a", #"hash_e5ec9291a3dbcf7a", #"hash_8452261841db8836"], ["gw_fob_04", #"hash_5b0319af63f2c8db", #"hash_f3848d8a25812f19", #"hash_941e4f7dfd79dcd9"], ["gw_fob_05", #"hash_5b0318af63f2c728", #"hash_79c5b45e6623d8b0", #"hash_7d9ddaff715e44c"], ["gw_fob_06", #"hash_5b031baf63f2cc41", #"hash_4a45f96a51efeff7", #"hash_3cbba9083f93ae4f"]];
  return data;
}

function private function_cd2a2ce648fb8544() {
  var_d6877b5d0adcaa71 = function_31c64eb0381d7e19();
  var_7194143c0a3a697 = [];

  for(i = 0; i < var_d6877b5d0adcaa71.size; i++) {
    var_7194143c0a3a697[var_7194143c0a3a697.size] = var_d6877b5d0adcaa71[i][0];
  }

  var_aec32871b3c74325 = getarraykeys(level.spawnselectionlocations);

  foreach(typeref in var_7194143c0a3a697) {
    if(!arraycontains(var_aec32871b3c74325, typeref)) {
      return typeref;
    }
  }
}

function private function_ae91d2c57b3cff03() {
  level endon(#"game_ended");

  while(true) {
    if(level.players.size > 0) {
      player = level.players[0];
      teamhash = player.team == game["<dev string:x340>"] ? #"hash_7118f9343873352b" : #"hash_ce911e3bbe99421f";

      foreach(objective in level.objectives) {
        if(objective.var_7f4958ce4e4277c3 != teamhash) {
          continue;
        }

        typeref = function_d275ae53fcb5bb77(objective.objectiveid);
        var_f4b82b7477deeaef = level.spawnselectionlocations[typeref][player.team];

        if(var_f4b82b7477deeaef) {
          color = isobjectiveindanger(objective.objectiveid, player.team) ? (1, 0, 0) : (0, 1, 0);
          print3d(var_f4b82b7477deeaef.origin, var_f4b82b7477deeaef.typeref, color);
        }
      }
    }

    waitframe();
  }
}

# /