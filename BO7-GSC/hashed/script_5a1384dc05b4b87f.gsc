/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a1384dc05b4b87f.gsc
**********************************************/

#using scripts\asm\asm_bb;
#using scripts\common\system;
#using scripts\common\utility;

#namespace utility;

function private autoexec __init__system__() {
  system::register(#"smartobjects", undefined, &pre_main, undefined);
}

function private event_handler[spawnstruct] spawn_struct(struct) {
  if(struct.script_smartobject && isDefined(struct.script_linkto)) {
    if(!isDefined(level.var_a8f208801fe74297)) {
      level.var_a8f208801fe74297 = [];
    }

    level.var_a8f208801fe74297[level.var_a8f208801fe74297.size] = struct;
  }
}

function private pre_main() {
  foreach(struct in level.var_a8f208801fe74297) {
    structs = struct get_linked_structs();

    foreach(linkedstruct in structs) {
      if(linkedstruct == struct) {
        continue;
      }

      if(!isDefined(linkedstruct.script_smartobject)) {
        continue;
      }

      if(!isDefined(struct.linkedsmartobjects)) {
        struct.linkedsmartobjects = [];
      }

      struct.linkedsmartobjects[struct.linkedsmartobjects.size] = linkedstruct;
    }

    if(!isDefined(anim.smartobjectpoints)) {
      anim.smartobjectpoints = [];
    }

    anim.smartobjectpoints[anim.smartobjectpoints.size] = struct;
  }

  level.var_a8f208801fe74297 = undefined;
}

function validate() {
  if(!isDefined(anim.smartobjectpoints)) {
    return;
  }

  foreach(point in anim.smartobjectpoints) {
    assert(isDefined(anim.smartobjects[point.script_smartobject]), "<dev string:x24>" + point.script_smartobject + "<dev string:x32>" + point.origin + "<dev string:x38>");
  }
}

function add_smartobject_type(name, fngetinfo, fnusecondition) {
  if(!isDefined(anim.smartobjects)) {
    anim.smartobjects = [];
  }

  assert(!isDefined(anim.smartobjects[name]));
  anim.smartobjects[name] = {
    #fnusecondition: fnusecondition, #fngetinfo: fngetinfo
  };
}

function createsmartobjectinfo() {
  info = spawnStruct();
  info.animlist = [];
  return info;
}

function addsmartobjectanim_internal(statename, alias) {
  if(!isDefined(self.animlist[statename])) {
    self.animlist[statename] = [];
  }

  self.animlist[statename] = alias;
}

function addsmartobjectintroanim(alias) {
  addsmartobjectanim_internal("smartobject_intro", alias);
  self.hasintro = 1;
}

function addsmartobjectanim(alias) {
  addsmartobjectanim_internal("smartobject_logic", alias);
}

function addsmartobjectreactanim(alias) {
  if(isDefined(alias)) {
    addsmartobjectanim_internal("smartobject_react", alias);
  }

  self.hasreact = 1;
}

function addsmartobjectoutroanim(alias) {
  addsmartobjectanim_internal("smartobject_outro", alias);
  self.hasoutro = 1;
}

function addsmartobjectarrivalanims() {
  self.hasarrivals = 1;
}

function addsmartobjectexitanims() {
  self.hasexits = 1;
}

function addsmartobjectpainanim(alias) {
  if(isDefined(alias)) {
    addsmartobjectanim_internal("smartobject_pain", alias);
  }

  self.haspain = 1;
}

function addsmartobjectdeathanim(alias) {
  if(isDefined(alias)) {
    addsmartobjectanim_internal("smartobject_death", alias);
  }

  self.hasdeath = 1;
}

function getsmartobjecttype(name) {
  return anim.smartobjects[name];
}

function smartobject_setnextuse() {
  objtype = getsmartobjecttype(self.script_smartobject);
  info = self[[objtype.fngetinfo]]();

  if(isDefined(info.useonce)) {
    self.neveruseagain = 1;
    return;
  }

  nextusetime = gettime() + info.nextusetime * 1000;
  self.nextusetime = nextusetime;

  if(isDefined(self.linkedsmartobjects)) {
    foreach(obj in self.linkedsmartobjects) {
      if(isDefined(obj.nextusetime)) {
        obj.nextusetime = max(obj.nextusetime, nextusetime);
        continue;
      }

      obj.nextusetime = nextusetime;
    }
  }
}

function claimsmartobject(obj) {
  assert(!isDefined(obj.claimer) || obj.claimer == self, "<dev string:x4a>");
  obj.claimer = self;
}

function unclaimsmartobject(obj) {
  assert(!isDefined(obj.claimer) || obj.claimer == self, "<dev string:x77>");
  obj.claimer = undefined;
}

function canclaimsmartobject(obj) {
  return !isDefined(obj.claimer);
}

function canusesmartobject(obj) {
  if(obj.donotuse) {
    return 0;
  }

  if(isDefined(obj.neveruseagain)) {
    return 0;
  }

  if(gettime() < obj.nextusetime) {
    return 0;
  }

  objbp = getsmartobjecttype(obj.script_smartobject);
  result = [[objbp.fnusecondition]](obj);
  return result;
}

function getbestsmartobject(desiredpos, volume, var_aac03fbd5dcff647) {
  if(!isDefined(anim.smartobjectpoints)) {
    return;
  }

  var_c1f081ffb6ed7ef7 = var_aac03fbd5dcff647 * var_aac03fbd5dcff647;
  allsmartobjects = sortbydistance(anim.smartobjectpoints, desiredpos);
  numsmartobjects = allsmartobjects.size;

  for(iobj = 0; iobj < numsmartobjects; iobj++) {
    object = allsmartobjects[iobj];

    if(distancesquared(object.origin, desiredpos) > var_c1f081ffb6ed7ef7) {
      break;
    }

    if(!canclaimsmartobject(object)) {
      continue;
    }

    if(!canusesmartobject(object)) {
      continue;
    }

    if(!issmartobjectwithinrange(object, desiredpos, volume)) {
      continue;
    }

    objbp = getsmartobjecttype(object.script_smartobject);

    if([[objbp.fnusecondition]](object)) {
      return object;
    }
  }
}

function isplayernearsmartobject(obj) {
  radiussq = 1600;
  zdiffsq = 4096;

  foreach(player in level.players) {
    if(distance2dsquared(obj.origin, player.origin) < radiussq && squared(obj.origin[2] - player.origin[2]) < zdiffsq) {
      objtoplayeryaw = vectortoyaw(player.origin - obj.origin);

      if(abs(angleclamp180(objtoplayeryaw - obj.angles[1])) < 90) {
        return true;
      }
    }
  }

  return false;
}

function getbestsmartobjectalongline(startpos, endpos, region, volume, var_2c1fec3f1319ae6c, var_48f31087817969a9, var_21c04db07d15c1a9) {
  if(!isDefined(anim.smartobjectpoints)) {
    return;
  }

  var_cd43d2f6305a3dc4 = 60;
  clineheight = 60;
  var_d89601b7d992830d = 5184;
  var_84a9b9b2491a9182 = 48;

  if(isDefined(region.volume.script_radius)) {
    var_84a9b9b2491a9182 = region.volume.script_radius;
  }

  var_1d03c21a061a73a5 = 128;

  if(isDefined(region.volume.script_maxdist)) {
    var_1d03c21a061a73a5 = region.volume.script_maxdist;
  }

  starttoend = endpos - startpos;
  linelen = length(starttoend);
  starttoenddir = starttoend / linelen;
  starttoendnormal = vectorNormalize((starttoenddir[1], -1 * starttoenddir[0], 0));
  bdrawdebug = 0;
  drawtime = undefined;

  drawtime = 40;
  bdrawdebug = getdvarint(@ "hash_e24fb561372dfef1", -1) == self getentitynumber();

  if(bdrawdebug) {
    line(startpos + (0, 0, 6), endpos + (0, 0, 6), (0, 0.5, 0.7), 1, 0, drawtime);
  }

  var_b6a9de5d12e6ef29 = 60;
  var_31b94fe68a5005cc = 5;
  var_3e2a97f1632acece = 0.33;
  var_82c583b13dcc5561 = 1.5;
  var_a0e751101fb3727f = 300000;
  var_d5ed334f352d2e1c = 0.001;
  bestobj = undefined;
  bestobjscore = -9999;

  foreach(obj in region.smart_objects) {
    if(distancesquared(obj.origin, self.origin) < var_d89601b7d992830d) {
      if(bdrawdebug) {
        orientedbox(obj.origin + (0, 0, 32), (12, 12, 12), obj.angles, (0.9, 0.4, 0), 0, drawtime);
        print3d(obj.origin + (0, 0, 24), "<dev string:xa9>", (0.5, 0.5, 0.5), 1, 0.2, drawtime);
      }

      continue;
    }

    if(!canclaimsmartobject(obj)) {
      if(bdrawdebug) {
        orientedbox(obj.origin + (0, 0, 32), (12, 12, 12), obj.angles, (0.9, 0.4, 0), 0, drawtime);
        print3d(obj.origin + (0, 0, 24), "<dev string:xad>", (0.5, 0.5, 0.5), 1, 0.2, drawtime);
      }

      continue;
    }

    if(!var_21c04db07d15c1a9 && !canusesmartobject(obj)) {
      if(bdrawdebug) {
        orientedbox(obj.origin + (0, 0, 32), (12, 12, 12), obj.angles, (0.9, 0.4, 0), 0, drawtime);
        print3d(obj.origin + (0, 0, 24), "<dev string:xb1>", (0.5, 0.5, 0.5), 1, 0.2, drawtime);
      }

      continue;
    }

    var_491a91ba25cbaf88 = obj.origin - startpos;
    distdownline = vectordot(starttoenddir, var_491a91ba25cbaf88);

    if(distdownline < var_2c1fec3f1319ae6c) {
      if(bdrawdebug) {
        orientedbox(obj.origin + (0, 0, 32), (12, 12, 12), obj.angles, (0.9, 0.4, 0), 0, drawtime);
        print3d(obj.origin + (0, 0, 24), "<dev string:xb6>", (0.5, 0.5, 0.5), 1, 0.2, drawtime);
      }

      continue;
    }

    if(distdownline > linelen + var_cd43d2f6305a3dc4) {
      if(bdrawdebug) {
        orientedbox(obj.origin + (0, 0, 32), (12, 12, 12), obj.angles, (0.9, 0.4, 0), 0, drawtime);
        print3d(obj.origin + (0, 0, 24), "<dev string:xba>", (0.5, 0.5, 0.5), 1, 0.2, drawtime);
      }

      continue;
    }

    distfromline = abs(vectordot(starttoendnormal, var_491a91ba25cbaf88));
    objradiussq = getsmartobjectradiussq(obj);

    if(distfromline * distfromline > objradiussq) {
      if(bdrawdebug) {
        orientedbox(obj.origin + (0, 0, 32), (12, 12, 12), obj.angles, (0.9, 0.4, 0), 0, drawtime);
        print3d(obj.origin + (0, 0, 24), "<dev string:xbe>", (0.5, 0.5, 0.5), 1, 0.2, drawtime);
      }

      continue;
    }

    var_46dd2fe38cda1e3a = var_1d03c21a061a73a5;

    if(linelen - distfromline < 60) {
      var_46dd2fe38cda1e3a *= 0.5;
    }

    if(distfromline > var_46dd2fe38cda1e3a) {
      if(bdrawdebug) {
        orientedbox(obj.origin + (0, 0, 32), (12, 12, 12), obj.angles, (0.9, 0.4, 0), 0, drawtime);
        print3d(obj.origin + (0, 0, 24), "<dev string:xc0>", (0.5, 0.5, 0.5), 1, 0.2, drawtime);
      }

      continue;
    }

    if(isDefined(volume) && !ispointinvolume(obj.origin, volume)) {
      if(bdrawdebug) {
        orientedbox(obj.origin + (0, 0, 32), (12, 12, 12), obj.angles, (0.9, 0.4, 0), 0, drawtime);
        print3d(obj.origin + (0, 0, 24), "<dev string:xc4>", (0.5, 0.5, 0.5), 1, 0.2, drawtime);
      }

      continue;
    }

    objbp = getsmartobjecttype(obj.script_smartobject);
    adjustedlinelen = linelen - var_2c1fec3f1319ae6c;
    var_dd263590a88b77fe = distdownline - var_2c1fec3f1319ae6c;
    var_71b7a7f2973e46f3 = var_48f31087817969a9 - var_2c1fec3f1319ae6c;

    if(var_dd263590a88b77fe < var_71b7a7f2973e46f3) {
      score = var_31b94fe68a5005cc + var_b6a9de5d12e6ef29 * (1 - (var_71b7a7f2973e46f3 - var_dd263590a88b77fe) / var_71b7a7f2973e46f3);
    } else {
      adjustedlinelen = linelen - var_48f31087817969a9 + var_cd43d2f6305a3dc4;
      var_dd263590a88b77fe = distdownline - var_48f31087817969a9;
      score = var_31b94fe68a5005cc + var_b6a9de5d12e6ef29 * (adjustedlinelen - var_dd263590a88b77fe) / adjustedlinelen;
    }

    if(distfromline > var_84a9b9b2491a9182) {
      distfrompreferred = distfromline - var_84a9b9b2491a9182;
      score *= var_3e2a97f1632acece + (1 - distfrompreferred / (var_46dd2fe38cda1e3a - var_84a9b9b2491a9182)) * (1 - var_3e2a97f1632acece);
    }

    if(isplayernearsmartobject(obj)) {
      score *= var_82c583b13dcc5561;

      if(bdrawdebug) {
        print3d(obj.origin + (0, 0, 20), "<dev string:xc9>", (0.5, 0.5, 0.5), 1, 0.2, drawtime);
      }
    }

    objinfo = obj[[objbp.fngetinfo]]();

    if(isDefined(objinfo.fngetprioritymultiplier)) {
      score *= self[[objinfo.fngetprioritymultiplier]](obj);
    }

    if(isDefined(obj.lastusetime)) {
      if(gettime() - obj.lastusetime < var_a0e751101fb3727f) {
        score *= var_d5ed334f352d2e1c;
      } else {
        obj.lastusetime = undefined;
      }
    }

    if(score > bestobjscore) {
      bestobjscore = score;
      bestobj = obj;
    }

    if(bdrawdebug) {
      orientedbox(obj.origin + (0, 0, 32), (12, 12, 12), obj.angles, (0.8, 0.8, 0), 0, drawtime);
      print3d(obj.origin + (0, 0, 24), string(score), (0.5, 0.5, 0.5), 1, 0.2, drawtime);
    }
  }

  return bestobj;
}

function getsmartobjectradiussq(obj) {
  if(isDefined(obj.radius)) {
    return (obj.radius * obj.radius);
  }

  objtype = anim.smartobjects[obj.script_smartobject];
  objinfo = [[objtype.fngetinfo]]();

  if(isDefined(objinfo.radius)) {
    return (objinfo.radius * objinfo.radius);
  }

  assert(isDefined(objinfo.radiussqrd));
  return objinfo.radiussqrd;
}

function issmartobjectwithinrange(object, optorigin, volume) {
  if(isDefined(optorigin)) {
    pos = optorigin;
  } else {
    pos = self.origin;
  }

  distsqrd = distancesquared(pos, object.origin);

  if(isDefined(object.radius)) {
    if(distsqrd > squared(object.radius)) {
      return false;
    }
  } else {
    type = anim.smartobjects[object.script_smartobject];
    info = [[type.fngetinfo]]();

    if(distsqrd > info.radiussqrd) {
      return false;
    }
  }

  if(isDefined(volume) && !ispointinvolume(object.origin, volume)) {
    return false;
  }

  return true;
}

function setcustomsmartobjectarrivaldata(obj) {
  objbp = getsmartobjecttype(obj.script_smartobject);
  info = [[objbp.fngetinfo]]();

  if(!info.hasarrivals) {
    return;
  }

  self.customarrivalangles = obj.angles;
  self.customarrivalstate = info.animstatename;
  self.var_4568897d5b592329 = 1;
  self.customarrivaloptionalprefix = "arrival";
}

function setsmartobject(smartobj) {
  prevsmartobj = asm_bb::bb_getrequestedsmartobject();

  if(isDefined(prevsmartobj)) {
    clearsmartobject(prevsmartobj);
  }

  claimsmartobject(smartobj);
  asm_bb::bb_requestsmartobject(smartobj);
}

function clearsmartobject(smartobj) {
  if(isDefined(smartobj)) {
    unclaimsmartobject(smartobj);
  }

  asm_bb::bb_clearsmartobject();
}

function canusesmartobject_stealth(smartobj) {
  if(!isDefined(self.script_stealthgroup)) {
    return false;
  }

  if(![[self.fnisinstealthinvestigate]]() && ![[self.fnisinstealthhunt]]()) {
    return false;
  }

  if(isDefined(self.enemy)) {
    return false;
  }

  return true;
}

function canusesmartobject_nostrafenoturn(smartobj) {
  forward = anglesToForward(self.angles);
  normal = vectorNormalize(smartobj.origin - self.origin);

  if(vectordot(forward, normal) >= cos(60)) {
    strafedist = 64;
  } else {
    strafedist = 100;
  }

  if(distancesquared(self.origin, smartobj.origin) <= strafedist * strafedist) {
    return false;
  }

  forward = anglesToForward(smartobj.angles);

  if(vectordot(forward, normal) < cos(45)) {
    return false;
  }

  return true;
}