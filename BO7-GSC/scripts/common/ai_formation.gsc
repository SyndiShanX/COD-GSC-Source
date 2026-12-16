/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai_formation.gsc
*******************************************/

#using scripts\common\utility;

#namespace ai_formation;

function init_formations() {
  if(!isDefined(level.formationlist)) {
    level.formationlist = [];
  }
}

function function_ec5a9dc55a633e6c(formationid) {
  return isDefined(formationid) && formationid != -1 && function_fa1443329395568f(formationid);
}

function function_c37011dc917139e7(formationname, formationtype, columncount = 2, var_c2f7f6023c3ad01f = 40) {
  if(!isDefined(level.formationlist)) {
    init_formations();
  }

  if(function_ec5a9dc55a633e6c(level.formationlist[formationname])) {
    return level.formationlist[formationname];
  }

  assert(formationtype >= 0 && formationtype < 7, "<dev string:x24>" + formationtype);
  level.formationlist[formationname] = newaiformation(formationtype);
  formationid = level.formationlist[formationname];

  if(isDefined(level.var_845e167e54b7d89b) && function_ec5a9dc55a633e6c(formationid)) {
    switch (formationtype) {
      case 4:
        function_3a95bb1a6ebed8f6(formationid, columncount, var_c2f7f6023c3ad01f);
        break;
      case 6:
        function_69cbc799b37bc8f4(formationid, var_c2f7f6023c3ad01f);
        break;
      default:
        break;
    }
  }

  return level.formationlist[formationname];
}

function delete_formation(formationname) {
  if(!function_ec5a9dc55a633e6c(level.formationlist[formationname])) {
    return;
  }

  deleteaiformation(level.formationlist[formationname]);
  level.formationlist[formationname] = undefined;
}

function function_452107292f74bf20(formationname, aitoadd, formationtype = 3, columncount = 2, var_c2f7f6023c3ad01f = 40) {
  if(!isDefined(level.formationlist)) {
    init_formations();
  }

  if(!function_ec5a9dc55a633e6c(level.formationlist[formationname])) {
    function_c37011dc917139e7(formationname, formationtype, columncount, var_c2f7f6023c3ad01f);
  }

  if(!isarray(aitoadd)) {
    aitoadd = [aitoadd];
  }

  foreach(ai in aitoadd) {
    ai enter_formation(level.formationlist[formationname]);
    ai thread need_to_run(formationname);
  }
}

function function_4cb9d766794b2ad2(formationname, agents) {
  level endon(#"game_ended");
  level notify("single_delete_formation_when_ai_cleared_" + formationname);
  level endon("single_delete_formation_when_ai_cleared_" + formationname);
  var_1f39b9f062f5344f = 1;

  while(var_1f39b9f062f5344f) {
    var_1f39b9f062f5344f = 0;

    foreach(agent in level.patrolformations[formationname].members) {
      if(isalive(agent)) {
        var_1f39b9f062f5344f = 1;
      }
    }

    wait 2;
  }

  delete_formation(formationname);
  level.patrolformations[formationname] = undefined;
}

function function_173c203a2373914b(formationname, horizontalcount, verticalcount, horizontalseparation, verticalseparation, leaderinfront = 0) {
  if(!function_ec5a9dc55a633e6c(level.formationlist[formationname])) {
    return;
  }

  mid = floor(horizontalcount / 2);
  offsetcount = 1;

  for(verticalindex = 0; verticalindex < verticalcount; verticalindex++) {
    for(horizontalindex = 0; horizontalindex < horizontalcount; horizontalindex++) {
      if(!leaderinfront && verticalindex == 0 && horizontalindex == mid) {
        continue;
      }

      yoffset = horizontalseparation * -1 * (horizontalindex - mid);
      xoffset = verticalseparation * -1 * verticalindex;

      if(leaderinfront) {
        yoffset -= 0.5 * (horizontalcount - 1) % 2 * horizontalseparation;
        xoffset -= verticalseparation;
      }

      setaiformationcustomoffset(level.formationlist[formationname], offsetcount, (xoffset, yoffset, 0));
      offsetcount++;
    }
  }
}

function function_1fd64dcd55c92197(formationname, formationshape, numai, horizontalseparation, verticalseparation, leaderinfront = 0) {
  if(!function_ec5a9dc55a633e6c(level.formationlist[formationname])) {
    return 1;
  }

  if(numai <= 1) {
    return 1;
  }

  if(leaderinfront && formationshape != 1) {
    numai--;
  }

  switch (formationshape) {
    case 1:
      dimension = ceil((sqrt(8 * numai + 1) - 1) / 2);
      offsetcount = 1;

      for(verticalindex = 0; verticalindex < dimension; verticalindex++) {
        for(horizontalindex = 0; horizontalindex < verticalindex + 1; horizontalindex++) {
          if(verticalindex == 0 && horizontalindex == 0) {
            continue;
          }

          yoffset = horizontalseparation * (horizontalindex - verticalindex / 2);
          xoffset = verticalseparation * -1 * verticalindex;
          setaiformationcustomoffset(level.formationlist[formationname], offsetcount, (xoffset, yoffset, 0));
          offsetcount++;
        }
      }

      return ((dimension - 1) * horizontalseparation);
    case 2:
      mid = 0;
      horizontalcount = 1;
      verticalcount = numai;
      break;
    case 3:
      mid = 1;
      horizontalcount = 2;
      verticalcount = ceil(numai / horizontalcount);
      break;
    case 4:
      mid = 1;
      horizontalcount = 3;
      verticalcount = ceil(numai / horizontalcount);
      break;
    default:
      horizontalcount = ceil(sqrt(numai));
      verticalcount = ceil(numai / horizontalcount);
      mid = floor(horizontalcount / 2);
      break;
  }

  offsetcount = 1;

  for(verticalindex = 0; verticalindex < verticalcount; verticalindex++) {
    for(horizontalindex = 0; horizontalindex < horizontalcount; horizontalindex++) {
      if(!leaderinfront && verticalindex == 0 && horizontalindex == mid) {
        continue;
      }

      yoffset = horizontalseparation * -1 * (horizontalindex - mid);
      xoffset = verticalseparation * -1 * verticalindex;

      if(leaderinfront) {
        yoffset -= 0.5 * (horizontalcount - 1) % 2 * horizontalseparation;
        xoffset -= verticalseparation;
      }

      setaiformationcustomoffset(level.formationlist[formationname], offsetcount, (xoffset, yoffset, 0));
      offsetcount++;
    }
  }

  return (horizontalcount - 1) * horizontalseparation;
}

function function_4c4de030ada6ee42(formationname, customoffsetlist) {
  if(!function_ec5a9dc55a633e6c(level.formationlist[formationname])) {
    return;
  }

  assert(customoffsetlist.size < 31, "<dev string:x3f>" + string(31) + "<dev string:x6d>" + level.formationlist[formationname]);
  count = 1;

  foreach(offset in customoffsetlist) {
    setaiformationcustomoffset(level.formationlist[formationname], count, offset);
    count++;
  }
}

function function_48a197da910dcd4d(formationname, formationslot, customoffset) {
  if(!function_ec5a9dc55a633e6c(level.formationlist[formationname])) {
    return;
  }

  maxcount = 31;
  assert(formationslot < maxcount && formationslot > 0, "<dev string:x83>" + maxcount + "<dev string:xc0>" + level.formationlist[formationname]);
  setaiformationcustomoffset(level.formationlist[formationname], formationslot, customoffset);
}

function set_goal(formationname, goalposition) {
  if(!function_ec5a9dc55a633e6c(level.formationlist[formationname])) {
    return;
  }

  aiformationmoveTo(level.formationlist[formationname], goalposition);
}

function leave_formation(aitoremove) {
  if(!isarray(aitoremove)) {
    aitoremove = [aitoremove];
  }

  foreach(ai in aitoremove) {
    ai exit_formation();
  }
}

function follow_entity(formationname, ent, followdistance = 100, timestep) {
  if(!isDefined(ent)) {
    return false;
  }

  if(!function_ec5a9dc55a633e6c(level.formationlist[formationname])) {
    return false;
  }

  leader = get_leader(formationname);

  if(isDefined(leader)) {
    leader setgoalentity(ent);
    setaiformationleaderfollowdistance(level.formationlist[formationname], followdistance);
    return true;
  }

  return false;
}

function unfollow_entity(formationname) {
  if(!function_ec5a9dc55a633e6c(level.formationlist[formationname])) {
    return false;
  }

  leader = get_leader(formationname);

  if(isDefined(leader)) {
    leader cleargoalentity();
    return true;
  }

  return false;
}

function get_leader(formationname) {
  if(!function_ec5a9dc55a633e6c(level.formationlist[formationname])) {
    return;
  }

  return getaiformationleader(level.formationlist[formationname]);
}

function function_1efba135da929649(formationname) {
  formationid = level.formationlist[formationname];

  if(!isDefined(formationid)) {
    return;
  }

  self function_be3ca81961b87558(formationid);
}

function exit_formation() {
  if(isalive(self) && self.information) {
    self function_15d833edc621f776();
    self.information = 0;
    function_c08b93cc912e68a4();
  }
}

function private enter_formation(formationid) {
  if(!function_ec5a9dc55a633e6c(formationid)) {
    return;
  }

  exit_formation();
  self.information = 1;
  self function_f8d29c08efce8ec3(formationid);
}

function private need_to_run(formationname) {
  self endon(#"death");
  self endon(#"enemy");
  self endon(#"hash_fe32536d9f80529a");
  level endon(#"game_ended");
  self notify(#"hash_631e4bb00dba5706");
  self endon(#"hash_631e4bb00dba5706");
  var_a9fbfa112d6277c5 = 1000;
  var_8085a679c5743a9f = 250;

  while(true) {
    leader = get_leader(formationname);

    if(!isalive(leader)) {
      wait 1;
      continue;
    }

    disttogoal = self pathdisttogoal() - leader pathdisttogoal();

    if(getdvarint(@ "hash_96eb05fe9867a3a4", 0) == 1) {
      print3d(self.origin, self getdemeanor(), (1, 0, 0), 1, 1, 20);
      goal = self getgoalpos(3);
      utility::draw_circle(goal, var_a9fbfa112d6277c5, (1, 0, 0), 50);
      utility::draw_circle(goal, var_8085a679c5743a9f, (0, 1, 0), 50);
    }

    idledemeanoroverride = "sprint";

    if(self.stealth_idledemeanor != idledemeanoroverride && disttogoal > var_a9fbfa112d6277c5) {
      self enableavoidance(1);

      if(!(isDefined(self.var_855ef9b221f97305) && isDefined(self.var_b8378c0184179f4e))) {
        self.var_855ef9b221f97305 = self.stealth_idledemeanor;
        self.var_b8378c0184179f4e = self.var_b52fca22f7f1e144;
      }

      self.stealth_idledemeanor = idledemeanoroverride;
      self.var_b52fca22f7f1e144 = idledemeanoroverride;
    } else if(self.stealth_idledemeanor == idledemeanoroverride && disttogoal < var_8085a679c5743a9f) {
      self enableavoidance(0);
      self.stealth_idledemeanor = self.var_855ef9b221f97305;
      self.var_b52fca22f7f1e144 = self.var_b8378c0184179f4e;
    }

    wait 1;
  }
}

function private function_c08b93cc912e68a4() {
  if(isDefined(self.var_855ef9b221f97305)) {
    self.stealth_idledemeanor = self.var_855ef9b221f97305;
  }

  if(isDefined(self.var_b8378c0184179f4e)) {
    self.var_b52fca22f7f1e144 = self.var_b8378c0184179f4e;
  }
}

function function_e9aabb85b0d12949() {
  if(!isDefined(level.var_667882d5b5f3b9d3)) {
    level.var_667882d5b5f3b9d3 = 0;
  }

  returnname = "ai_formation_" + level.var_667882d5b5f3b9d3;
  level.var_667882d5b5f3b9d3++;

  if(level.var_667882d5b5f3b9d3 > 9999999) {
    level.var_667882d5b5f3b9d3 = 0;
  }

  return returnname;
}

function function_b9c3c25d5af126df(pathstruct) {
  if(isDefined(pathstruct) && isDefined(pathstruct.path[0]) && isDefined(pathstruct.path[0].script_formation_type)) {
    var_8fa73e234f8a7cc4 = pathstruct.path[0].script_formation_type;

    switch (var_8fa73e234f8a7cc4) {
      case #"hash_413c43425f1f3aca":
        return 1;
      case #"hash_a5f048ff68079067":
        return 2;
      case #"hash_4705851be63bb241":
        return 3;
      case #"hash_2a487f1c5f68914c":
        return 4;
      case #"hash_8613326cd6738ebb":
        return 5;
      case #"hash_83d576ad889124f0":
        return 6;
      default:
        return 3;
    }
  }

  return 3;
}

function function_93024c73fc4ba7e6(pathstruct) {
  if(isDefined(pathstruct) && isDefined(pathstruct.path[0]) && isDefined(pathstruct.path[0].var_a1d97aef7430ab74)) {
    var_d053f608d6b2dfb8 = tolower(pathstruct.path[0].var_a1d97aef7430ab74);

    switch (var_d053f608d6b2dfb8) {
      case #"hash_186d745a92c317d9":
      case #"hash_9e02cd4a0f3ca981":
        return var_d053f608d6b2dfb8;
      default:
        return "patrol";
    }
  }

  return "patrol";
}