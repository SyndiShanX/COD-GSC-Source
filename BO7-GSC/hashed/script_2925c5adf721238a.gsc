/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2925c5adf721238a.gsc
**********************************************/

#using scripts\common\anim;
#using scripts\common\utility;

#namespace namespace_696721c2f805479c;

function initelevators(prioritytable) {
  level.elevators = [];
  level.elevatorsfuncs = [];
  level.elevatorstops = [];
  level.var_7daa2f8007cbb7a7 = 0;
  scriptmodelanims();
  elevatorstops = getentitylessscriptablearray("elevator_stop", #script_noteworthy);
  var_5f42e679da0bb041 = [];

  foreach(stop in elevatorstops) {
    posstring = stop.origin[0] + "," + stop.origin[1];

    if(!isDefined(var_5f42e679da0bb041[posstring])) {
      var_5f42e679da0bb041[posstring] = [];
    }

    var_5f42e679da0bb041[posstring][var_5f42e679da0bb041[posstring].size] = stop;
    stop.open = 0;
    [stop.indicator] = getentitylessscriptablearray(stop.target, #targetname);
    frontposition = utility::getStruct(stop.indicator.target, "targetname");
    stop.frontposition = frontposition.origin;
    stop.doors = getentitylessscriptablearray(stop.indicator.target, #targetname);
    stop.var_f9192a59c6b1857a = getEnt(stop.target, #targetname);

    if(level.mapname == "mp_biobunker" && isDefined(stop.script_linkname) && isendstr(stop.script_linkname, "elevator_50")) {
      stop.frontposition = (-15049, 7096, 1660);
    }

    var_65a32e99ba834bcd = getEntArray(stop.indicator.target, #targetname);

    foreach(targetent in var_65a32e99ba834bcd) {
      if(targetent.classname == "script_brushmodel") {
        stop.aiclip = targetent;
        continue;
      }

      if(targetent.classname == "info_volume") {
        stop.var_37f6674910345671 = targetent;
      }
    }

    foreach(door in stop.doors) {
      door.open = 0;
      door.clip = getEnt(door.target, #targetname);
      door.clip.initialorigin = door.clip.origin;
      openstruct = utility::getStruct(door.clip.target, "targetname");
      door.clip.openposition = openstruct.origin;

      if(openstruct.target) {
        bulletclip = getEnt(openstruct.target, #targetname);
        door.bulletclip = bulletclip;
      }
    }

    stop.waypointposition = utility::getStruct(stop.target, "targetname");
  }

  elevatorcars = utility::getStructArray("elevator_car", "script_noteworthy");

  foreach(elevatorset in var_5f42e679da0bb041) {
    elevator = spawnStruct();
    elevator.parts = [];
    elevator.floors = [];
    group = "elevator_group_free";
    elevator.group = group;
    groundfloorindex = 0;

    foreach(stop in elevatorset) {
      stop.elevator = elevator;
    }

    checkorigin = elevatorset[groundfloorindex].origin;
    mindist = undefined;
    targetcar = undefined;

    foreach(car in elevatorcars) {
      dist = distancesquared(car.origin, checkorigin);

      if(!isDefined(mindist) || mindist > dist) {
        mindist = dist;
        targetcar = car;
      }
    }

    car = spawn("script_model", targetcar.origin);
    car.angles = targetcar.angles;

    switch (level.mapname) {
      case #"hash_721bd15904e6ff51":
        car setModel("building_biolabs_elevator_set_int");
        break;
      case #"hash_5d52d1f62d321d14":
        car setModel("building_biobunker_elevator_car_frame_one_way");
        break;
      default:
        car setModel("building_biolabs_elevator_set_int");
        break;
    }

    car.animname = "elevator";
    car animation::setanimtree();
    car.elevator = elevator;
    car.moverdoesnotkill = 1;
    elevator.car = car;
    var_3a10b17fc3cd2ceb = arraysort(elevatorset, undefined, &heightcompare);

    for(i = 0; i < var_3a10b17fc3cd2ceb.size; i++) {
      elevator.floors[i] = var_3a10b17fc3cd2ceb[i];
      elevator.floors[i].floornum = i;

      if(i > 0) {
        elevator.floors[i].targetheight = elevator.floors[i].origin[2] - elevator.floors[i - 1].origin[2] + elevator.floors[i - 1].targetheight;
      } else {
        elevator.floors[i].targetheight = elevator.car.origin[2];
      }

      elevator.floors[i].elevator = elevator;
      elevator.floors[i].floor = i;
      floororigin = (elevator.car.origin[0], elevator.car.origin[1], elevator.floors[i].targetheight);
      worldfloor = function_b55f83eeeea55c19(floororigin);
      elevator.floors[i].worldfloor = worldfloor ?? i;
      stopid = function_6aba58f20b4f79e2(elevatorset[i]);

      if(!isDefined(stopid)) {
        level.var_7daa2f8007cbb7a7++;
        stopid = "unAuthorized_stop_" + level.var_7daa2f8007cbb7a7;
      }

      elevator.floors[i].stopid = stopid;
      level.elevatorstops[stopid] = elevator.floors[i];
    }

    elevator.id = elevator.floors[0].stopid;
    elevator.currentfloor = 0;
    elevator.targetfloor = 0;

    if(!isDefined(level.elevators[group])) {
      level.elevators[group] = [];
    }

    level.elevators[group][level.elevators[group].size] = elevator;
  }

  level.var_8099ceeba888661b = [];
  level.var_b3e81e5e012c0764 = [];
  level.var_71333742db993dac = [];
  level thread function_d5c8244b25054a87();
  level thread function_4c7684ffbff52684();
  level.var_99b3ff6b099dcb03 = 1;

  if(isDefined(prioritytable)) {
    function_b0b82122afca887d(prioritytable);
  }

  level thread function_7d4c29e3e8666e2f();
}

function heightcompare(target1, target2) {
  return target1.origin[2] < target2.origin[2];
}

function function_69f73863cbbba98b(group, state, func) {
  if(!isDefined(level.elevatorsfuncs[group])) {
    level.elevatorsfuncs[group] = [];
  }

  level.elevatorsfuncs[group][state] = func;
}

function callelevator(owner, group, state, callorigin, pickrule, floors, assignedcallback, var_7d52ce2ab49c1dc3) {
  var_135eb1bbb709a2c9 = spawnStruct();
  var_135eb1bbb709a2c9.owner = owner;
  var_135eb1bbb709a2c9.group = group;
  var_135eb1bbb709a2c9.state = state;
  var_135eb1bbb709a2c9.callorigin = callorigin;
  var_135eb1bbb709a2c9.pickrule = pickrule;
  var_135eb1bbb709a2c9.idealfloors = floors;
  var_135eb1bbb709a2c9.assignedcallback = assignedcallback;
  var_135eb1bbb709a2c9.var_7d52ce2ab49c1dc3 = var_7d52ce2ab49c1dc3;
  level.var_b3e81e5e012c0764[level.var_b3e81e5e012c0764.size] = var_135eb1bbb709a2c9;
}

function function_7fddc8beb0a0d8d0(owner, group, state, id, assignedcallback, var_7d52ce2ab49c1dc3) {
  var_135eb1bbb709a2c9 = spawnStruct();
  var_135eb1bbb709a2c9.owner = owner;
  var_135eb1bbb709a2c9.group = group;
  var_135eb1bbb709a2c9.state = state;
  var_135eb1bbb709a2c9.pickrule = "elevator_pick_rule_id";
  var_135eb1bbb709a2c9.id = id;
  var_135eb1bbb709a2c9.assignedcallback = assignedcallback;
  var_135eb1bbb709a2c9.var_7d52ce2ab49c1dc3 = var_7d52ce2ab49c1dc3;
  level.var_b3e81e5e012c0764[level.var_b3e81e5e012c0764.size] = var_135eb1bbb709a2c9;
}

function function_ea3d16b9ac19d351(owner, group, state, callorigin, pickrule) {
  elevator = undefined;

  switch (pickrule) {
    case #"hash_a30cdbeb79218fc6":
      elevator = function_1e488729224edcd1(callorigin);
      break;
  }

  if(isDefined(elevator)) {
    elevator startelevator(group, state);
  }

  return elevator;
}

function activatefloor(floornum) {
  if(!arraycontains(level.var_71333742db993dac, floornum)) {
    level.var_71333742db993dac[level.var_71333742db993dac.size] = floornum;
  }
}

function function_4f5765fce5345e3b(floornum) {
  if(!isDefined(floornum)) {
    return 0;
  }

  return arraycontains(level.var_71333742db993dac, floornum);
}

function function_b55f83eeeea55c19(origin) {
  if(isDefined(level.var_7d492e50761ed689)) {
    return [[level.var_7d492e50761ed689]](origin);
  }
}

function function_6aba58f20b4f79e2(var_5f106b372b1cf8e) {
  if(isDefined(var_5f106b372b1cf8e.script_linkname)) {
    groupstr = strtok(var_5f106b372b1cf8e.script_linkname, "_");

    if(groupstr.size > 0) {
      stopid = groupstr[1];

      for(i = 2; i < groupstr.size; i++) {
        stopid = stopid + "_" + groupstr[i];
      }

      return stopid;
    }
  }
}

function function_4c7684ffbff52684() {
  level endon(#"game_ended");
  level waittill(#"matchStartTimer_done");

  foreach(elevator in level.elevators["elevator_group_free"]) {
    elevatorextbutton = elevator.floors[elevator.currentfloor];
    elevatorextbutton.aiclip disconnectPaths();
  }
}

function function_d5c8244b25054a87() {
  level endon(#"game_ended");
  var_a6942d08b63bb4b8 = 0;

  while(true) {
    for(i = 0; i < level.var_b3e81e5e012c0764.size; i++) {
      if(level.elevators["elevator_group_free"].size > 0) {
        elevator = undefined;
        request = level.var_b3e81e5e012c0764[i];

        switch (request.pickrule) {
          case #"hash_fba835080c4a6b66":
            elevator = function_686951b492e3d074();
            break;
          case #"hash_597ee058566f8b00":
            assert(isDefined(request.owner), "<dev string:x24>" + "<dev string:x4d>");
            elevator = function_f4a5b8d27540a1a5(request.owner);
            break;
          case #"hash_a510ae28921a5f2":
            assert(isDefined(request.owner) && isarray(request.idealfloors), "<dev string:x71>" + "<dev string:xac>");
            elevator = function_f4a5b8d27540a1a5(request.owner, request.idealfloors);
            break;
          case #"hash_a30cdbeb79218fc6":
            assert(isDefined(request.callorigin), "<dev string:xe0>" + "<dev string:xf9>");
            elevator = function_1e488729224edcd1(request.callorigin);
            break;
          case #"hash_db4c90c3bb8c6cbc":
            assert(isDefined(request.id), "<dev string:x11f>" + "<dev string:x135>");
            elevator = function_b50e7f9178b49c77(request.id);
            break;
        }

        if(isDefined(elevator)) {
          if(isDefined(request.assignedcallback)) {
            level thread[[request.assignedcallback]](elevator, request.var_7d52ce2ab49c1dc3);
          }

          elevator startelevator(request.group, request.state);
          level.var_b3e81e5e012c0764[i] = undefined;
          var_a6942d08b63bb4b8 = 1;
        }
      }
    }

    if(var_a6942d08b63bb4b8) {
      level.var_b3e81e5e012c0764 = function_5713d46873b29625(level.var_b3e81e5e012c0764);
      var_a6942d08b63bb4b8 = 0;
    }

    waitframe();
  }
}

function function_b0b82122afca887d(table) {
  var_440eed6a54f4a027 = 0;
  var_484162a26998facb = 1;
  numrows = 0;

  if(tableexists(table)) {
    numrows = tablelookupgetnumrows(table);
  } else {
    assertmsg(table + "<dev string:x153>");
    return;
  }

  level.var_f1252bbeb6fa49bd = [];

  for(i = 0; i < numrows; i++) {
    prioritynode = spawnStruct();
    csvorigin = tablelookupbyrow(table, i, var_440eed6a54f4a027);
    tmporigin = strtok(csvorigin, ", ");
    checkorigin = (float(tmporigin[0]), float(tmporigin[1]), float(tmporigin[2]));
    prioritynode.origin = checkorigin;
    prioritynode.enable = 1;
    var_a5feefe713cbe13b = tablelookupbyrow(table, i, var_484162a26998facb);
    var_97e69230470f8e32 = strtok(var_a5feefe713cbe13b, ", ");
    prioritynode.elevatorids = var_97e69230470f8e32;
    level.var_f1252bbeb6fa49bd[i] = prioritynode;
  }
}

function function_686951b492e3d074() {
  elevator = utility::array_random(level.elevators["elevator_group_free"]);

  if(isDefined(elevator)) {
    if(elevator.floors.size > 1) {
      elevator.targetfloor = utility::array_random(elevator.floors);
    }

    return elevator;
  }
}

function function_1e488729224edcd1(callorigin) {
  if(!isDefined(level.var_f1252bbeb6fa49bd) || level.var_f1252bbeb6fa49bd.size == 0) {
    assertmsg("<dev string:x162>");
    return;
  }

  var_ce8c2311ead06faa = sortbydistance(level.var_f1252bbeb6fa49bd, callorigin);
  var_d6e48a01151e0f02 = [];

  foreach(node in var_ce8c2311ead06faa) {
    if(node.enable) {
      var_d6e48a01151e0f02 = node.elevatorids;
      break;
    }
  }

  foreach(stopid in var_d6e48a01151e0f02) {
    stop = level.elevatorstops[stopid];
    elevator = function_b50e7f9178b49c77(stopid);

    if(isDefined(elevator)) {
      reachable = 1;

      if(isDefined(level.var_a00ad87f50516998)) {
        reachable = [[level.var_a00ad87f50516998]](stop, callorigin);
      }

      if(reachable) {
        return elevator;
      }
    }
  }
}

function function_b50e7f9178b49c77(stopid) {
  stop = level.elevatorstops[stopid];

  if(stop.elevator.group == "elevator_group_free") {
    stop.elevator.targetfloor = stop.floor;
    return stop.elevator;
  }
}

function function_8233c454135b2c48(stopid) {
  return level.elevatorstops[stopid].elevator;
}

function function_ab18dd55b23e35eb(group) {
  return level.elevators[group];
}

function function_a6eca4ffc8470660(stopid) {
  return level.elevatorstops[stopid];
}

function function_5c9ef2502bfa6a6e(owner, worldfloors) {
  foreach(worldfloor in worldfloors) {
    foreach(stop in level.elevatorstops) {
      if(worldfloor == stop.worldfloor) {
        var_749f7849a939606c = stop.elevator;
        pickedinfo = level.var_8099ceeba888661b[owner][var_749f7849a939606c.id];

        if(!isDefined(pickedinfo) || arraycontains(pickedinfo.availablefloors, stop.floor)) {
          return true;
        }
      }
    }
  }

  return false;
}

function function_f4a5b8d27540a1a5(owner, worldfloors) {
  assert(isDefined(owner), "<dev string:x1be>");

  if(!isDefined(level.var_8099ceeba888661b[owner])) {
    level.var_8099ceeba888661b[owner] = [];
  }

  var_5025d2ccfd8e7976 = [];

  if(!isDefined(worldfloors)) {
    var_5025d2ccfd8e7976 = level.var_71333742db993dac;
  } else if(isarray(worldfloors)) {
    foreach(worldfloor in worldfloors) {
      if(function_4f5765fce5345e3b(worldfloor)) {
        var_5025d2ccfd8e7976[var_5025d2ccfd8e7976.size] = worldfloor;
      }
    }
  } else {
    assert("<dev string:x1ed>");
    return;
  }

  if(var_5025d2ccfd8e7976.size == 0) {
    return;
  }

  availableelevators = [];

  foreach(elevator in level.elevators["elevator_group_free"]) {
    availableelevator = undefined;
    pickedinfo = level.var_8099ceeba888661b[owner][elevator.id];

    if(!isDefined(pickedinfo)) {
      for(i = 0; i < elevator.floors.size; i++) {
        worldfloor = elevator.floors[i].worldfloor;

        if(arraycontains(var_5025d2ccfd8e7976, worldfloor)) {
          if(!isDefined(availableelevator)) {
            availableelevator = spawnStruct();
            availableelevator.var_bdb98f8c4ecc439b = [];
            availableelevator.elevator = elevator;
            availableelevators[availableelevators.size] = availableelevator;
          }

          availableelevator.var_bdb98f8c4ecc439b[availableelevator.var_bdb98f8c4ecc439b.size] = i;
        }
      }

      continue;
    }

    if(pickedinfo.availablefloors.size > 0) {
      for(i = 0; i < pickedinfo.availablefloors.size; i++) {
        worldfloor = elevator.floors[pickedinfo.availablefloors[i]].worldfloor;

        if(arraycontains(var_5025d2ccfd8e7976, worldfloor)) {
          if(!isDefined(availableelevator)) {
            availableelevator = spawnStruct();
            availableelevator.var_bdb98f8c4ecc439b = [];
            availableelevator.elevator = elevator;
            availableelevators[availableelevators.size] = availableelevator;
          }

          availableelevator.var_bdb98f8c4ecc439b[availableelevator.var_bdb98f8c4ecc439b.size] = pickedinfo.availablefloors[i];
        }
      }
    }
  }

  if(availableelevators.size == 0) {
    return;
  }

  var_682d2537c75165b2 = availableelevators[randomint(availableelevators.size)];
  elevator = var_682d2537c75165b2.elevator;
  var_bdb98f8c4ecc439b = var_682d2537c75165b2.var_bdb98f8c4ecc439b;
  pickedinfo = level.var_8099ceeba888661b[owner][elevator.id];

  if(!isDefined(pickedinfo)) {
    pickedinfo = spawnStruct();
    pickedinfo.availablefloors = [];

    for(i = 0; i < elevator.floors.size; i++) {
      pickedinfo.availablefloors[i] = i;
    }
  }

  elevator.targetfloor = utility::array_random(var_bdb98f8c4ecc439b);
  pickedinfo.availablefloors = arrayremove(pickedinfo.availablefloors, elevator.targetfloor);
  level.var_8099ceeba888661b[owner][elevator.id] = pickedinfo;
  return elevator;
}

function startelevator(group, state) {
  assert(group != "<dev string:x208>" && group != self.group, "<dev string:x21c>");
  level.elevators[self.group] = arrayremove(level.elevators[self.group], self);
  self.group = group;
  self.state = state;

  if(!isDefined(level.elevators[group])) {
    level.elevators[group] = [];
  }

  level.elevators[group][level.elevators[group].size] = self;
  waitframe();
  thread function_138839dad5d52039();
}

function releaseelevator() {
  level.elevators[self.group] = arrayremove(level.elevators[self.group], self);
  self.group = "elevator_group_free";
  self.state = "";
  level.elevators["elevator_group_free"][level.elevators["elevator_group_free"].size] = self;
  self notify(#"hash_3fafcd3b07607615");
}

function function_138839dad5d52039() {
  level endon(#"game_ended");
  self endon(#"hash_3fafcd3b07607615");

  while(true) {
    keepprint = 1;

    if(!isDefined(self.group)) {
      keepprint = 0;
      logstring(self.id + " Group is undefined for this elevator");
    }

    if(keepprint && !isDefined(level.elevatorsfuncs[self.group])) {
      keepprint = 0;
      logstring(self.id + " Group " + self.group + " has not registered FSM yet");
    }

    if(keepprint && !isDefined(self.state)) {
      keepprint = 0;
      logstring(self.id + " State is undefined for this elevator in Group: " + self.group);
    }

    if(keepprint && !isDefined(level.elevatorsfuncs[self.group][self.state])) {
      keepprint = 0;
      logstring(self.id + " State " + self.state + " has not been registered FSM to Group: " + self.group);
    }

    if(keepprint) {
      logstring("===============Elevator FSM Log===============");
      logstring("Elevator Id: " + self.id);
      logstring("Group: " + self.group);
      logstring("State: " + self.state);
      logstring("===============Elevator FSM Log End===============");
    }

    self[[level.elevatorsfuncs[self.group][self.state]]]();
  }
}

function elevatormove() {
  duration = self.targetfloor - self.currentfloor;
  duration = duration >= 0 ? duration : self.currentfloor - self.targetfloor;

  if(duration != 0) {
    function_d13265114e773ac6("reinforcement_closed");
    self.car moveTo((self.car.origin[0], self.car.origin[1], self.floors[self.targetfloor].targetheight), duration);
    wait duration;
    waitframe();
  }

  self.currentfloor = self.targetfloor;
}

function elevatordooropen() {
  foreach(door in self.doors) {
    door setscriptablepartstate("door", "open", 0);
  }

  wait 2;

  foreach(door in self.doors) {
    door.state = door getscriptablepartstate("door");
  }

  println("<dev string:x23c>" + self.elevator.id + "<dev string:x254>" + self.elevator.currentfloor + "<dev string:x264>" + self.elevator.targetfloor + "<dev string:x273>" + self.doors[0].state + "<dev string:x27c>" + self.doors[1].state);
}

function elevatordoorclose() {
  foreach(door in self.doors) {
    door setscriptablepartstate("door", "closed", 0);
  }

  wait 2;

  foreach(door in self.doors) {
    door.state = door getscriptablepartstate("door");
  }

  println("<dev string:x27e>" + self.elevator.id + "<dev string:x254>" + self.elevator.currentfloor + "<dev string:x264>" + self.elevator.targetfloor + "<dev string:x273>" + self.doors[0].state + "<dev string:x27c>" + self.doors[1].state);
}

function function_50dd027d9d8adf91() {
  foreach(door in self.doors) {
    door setscriptablepartstate("door", "reinforcement_open", 0);
  }

  if(self.navobstacle) {
    destroynavobstacle(self.navobstacle);
    self.navobstacle = undefined;
  }

  wait 2;

  foreach(door in self.doors) {
    door.state = door getscriptablepartstate("door");
  }

  println("<dev string:x297>" + self.elevator.id + "<dev string:x254>" + self.elevator.currentfloor + "<dev string:x264>" + self.elevator.targetfloor + "<dev string:x273>" + self.doors[0].state + "<dev string:x27c>" + self.doors[1].state);
}

function function_8734cd9afdd343db() {
  foreach(door in self.doors) {
    door setscriptablepartstate("door", "reinforcement_closed", 0);
  }

  midpoint = (self.doors[0].origin + self.doors[1].origin) / 2;

  if(!isDefined(self.navobstacle)) {
    self.navobstacle = createnavobstaclebybounds(midpoint, (5, 86, 10), self.angles);
  }

  wait 2;

  foreach(door in self.doors) {
    door.state = door getscriptablepartstate("door");
  }

  println("<dev string:x2b9>" + self.elevator.id + "<dev string:x254>" + self.elevator.currentfloor + "<dev string:x264>" + self.elevator.targetfloor + "<dev string:x273>" + self.doors[0].state + "<dev string:x27c>" + self.doors[1].state);
}

function function_d13265114e773ac6(closestate) {
  foreach(floor in self.floors) {
    foreach(door in floor.doors) {
      door setscriptablepartstate("door", closestate, 0);
    }
  }
}

#using_animtree("script_model");

function scriptmodelanims() {
  level.scr_animtree["elevator"] = #animtree;
  level.scr_anim["elevator"]["close"] = % iw9_elevator_int_door_close;
  level.scr_eventanim["elevator"]["close"] = % "iw9_elevator_int_door_close";
  level.scr_animtree["elevator"] = #animtree;
  level.scr_anim["elevator"]["open"] = % iw9_elevator_int_door_open;
  level.scr_eventanim["elevator"]["open"] = % "iw9_elevator_int_door_open";
}

function function_7d4c29e3e8666e2f() {
  level waittill(#"player_spawned");
  level thread function_551c50899ddf7017(@ "hash_b4957f27fef0ad51");
  level thread function_94c34470c2302e71(@ "hash_7f3c55bc1b0ba1dd");
}

function function_551c50899ddf7017(dvarname) {
  level endon(#"game_ended");
  setdevdvarifuninitialized(dvarname, 0);
  var_5b016312a58b05b7 = ["<dev string:x208>", "<dev string:x2dc>", "<dev string:x2f9>", "<dev string:x31a>"];
  var_909223bc0d1b4b94 = [];
  var_909223bc0d1b4b94["<dev string:x208>"] = (0, 1, 0);
  var_909223bc0d1b4b94["<dev string:x2dc>"] = (1, 0, 0);
  var_909223bc0d1b4b94["<dev string:x2f9>"] = (1, 1, 0);
  var_909223bc0d1b4b94["<dev string:x31a>"] = (0, 0, 1);
  var_61bfba8d81263580 = 64;

  while(true) {
    shoulddraw = getdvarint(dvarname);

    if(shoulddraw == 1) {
      foreach(group in var_5b016312a58b05b7) {
        if(isDefined(level.elevators[group])) {
          foreach(elevator in level.elevators[group]) {
            foreach(floor in elevator.floors) {
              sphere(floor.origin, var_61bfba8d81263580, var_909223bc0d1b4b94[group]);
            }

            sphere(elevator.car.origin, 16, (1, 0, 1));
            debugstar(elevator.car.origin, (1, 0, 1), 1, elevator.id, 0.8);
          }
        }
      }
    }

    waitframe();
  }
}

function function_94c34470c2302e71(dvarname) {
  level endon(#"game_ended");
  setdevdvarifuninitialized(dvarname, 0);
  var_61bfba8d81263580 = 32;
  var_b12af8e99b1f949e = (1, 1, 1);

  while(true) {
    shoulddraw = getdvarint(dvarname);

    if(shoulddraw == 1) {
      foreach(list in level.var_f1252bbeb6fa49bd) {
        sphere(list.origin, var_61bfba8d81263580, var_b12af8e99b1f949e);
      }
    }

    waitframe();
  }
}

# /