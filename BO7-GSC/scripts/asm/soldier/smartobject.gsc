/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\soldier\smartobject.gsc
***********************************************/

#using script_5a1384dc05b4b87f;
#using scripts\anim\notetracks;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\asm\soldier\death;
#using scripts\asm\soldier\move;
#using scripts\asm\soldier\pain;
#using scripts\asm\soldier\patrol;

#namespace smartobject;

function smartobjectinit(asmname, startname, params) {
  assert(!isDefined(self.asm.smartobject));
  self.asm.smartobject = asm_bb::bb_getrequestedsmartobject();
  assert(isDefined(self.asm.smartobject));
}

function smartobjectcomplete(asmname, statename, params) {
  self.asm.smartobject.lastusetime = gettime();
  self.asm.smartobject utility::smartobject_setnextuse();
  self.asm.smartobject = undefined;
  asm_bb::bb_clearplaysmartobject();
  asm::asm_fireephemeralevent("smartobject", "finished");
}

function getsmartobjectinfo() {
  type = utility::getsmartobjecttype(self.asm.smartobject.script_smartobject);
  return [[type.fngetinfo]]();
}

function smartobjecthasintro(asmname, statename, tostatename, params) {
  info = getsmartobjectinfo();

  if(!isDefined(info.hasintro)) {
    return false;
  }

  return true;
}

function smartobjecthaslogic(asmname, statename, tostatename, params) {
  return true;
}

function smartobjecthasoutro(asmname, statename, tostatename, params) {
  info = getsmartobjectinfo();

  if(!isDefined(info.hasoutro)) {
    return false;
  }

  return true;
}

function smartobjecthasexits(asmname, statename, tostatename, params) {
  info = getsmartobjectinfo();
  return istrue(info.hasexits);
}

function shouldplaysmartobjectpain(asmname, statename, tostatename, params) {
  info = getsmartobjectinfo();
  return istrue(info.haspain);
}

function shouldplaysmartobjectdeath(asmname, statename, tostatename, params) {
  info = getsmartobjectinfo();
  return istrue(info.hasdeath);
}

function shouldplaysmartobjectreact(asmname, statename, tostatename, params) {
  info = getsmartobjectinfo();
  return istrue(info.hasreact);
}

function shouldsmartobjectreact(asmname, statename, tostatename, params) {
  info = getsmartobjectinfo();

  if(info.bdonotreact) {
    return false;
  }

  if(self function_e5f83bf33ca29242()) {
    return true;
  }

  if(isDefined(info.fninterrupt) && self[[info.fninterrupt]]()) {
    if(!isDefined(self.var_6002aa8166897fd7)) {
      self.var_6002aa8166897fd7 = "med";
    }

    self.var_ddfc4fd4a4d066b2 = gettime();
    return true;
  }

  return false;
}

function playsmartobjectintro(asmname, statename, params) {
  smartobject = self.asm.smartobject;

  if(isDefined(smartobject.angles)) {
    self orientmode("face angle", smartobject.angles[1]);
  }

  playsmartobjectanim(asmname, statename);
}

function playsmartobjectlogic(asmname, statename, params) {
  self endon(statename + "_finished");
  smartobject = self.asm.smartobject;

  if(isDefined(smartobject.angles)) {
    self orientmode("face angle", smartobject.angles[1]);
  }

  info = getsmartobjectinfo();

  if(isDefined(info.fnonuse)) {
    self[[info.fnonuse]](smartobject);
  }

  playsmartobjectanim(asmname, statename, 0.1, "finished");
  self asmfireevent(asmname, "smartobject_finished");
}

function choosesmartobjectanim(asmname, statename, params) {
  info = getsmartobjectinfo();

  if(info.var_8305aedf56bda069) {
    return;
  }

  animalias = info.animlist[statename];
  data = spawnStruct();
  data.animindex = asm::asm_lookupanimfromalias(info.animstatename, animalias);
  data.statename = info.animstatename;
  return data;
}

function playsmartobjectanim(asmname, statename, earlytime, earlynotify) {
  self endon(statename + "_finished");
  animdata = asm::asm_getanim(asmname, statename);

  if(!isDefined(animdata)) {
    self waittill(#"forever");
  }

  self aisetanim(animdata.statename, animdata.animindex);
  asm::asm_playfacialanim(asmname, animdata.statename, asm::asm_getxanim(animdata.statename, animdata.animindex));

  if(isDefined(earlytime) && isDefined(earlynotify)) {
    xanim = asm::asm_getxanim(animdata.statename, animdata.animindex);
    waittime = getanimlength(xanim) - earlytime;
    childthread smartobject_earlynotifier(waittime, earlynotify);
  }

  endnote = asm::asm_donotetracks(asmname, statename, asm::asm_getnotehandler(asmname, statename), undefined, animdata.statename);

  if(endnote == "code_move") {
    endnote = asm::asm_donotetracks(asmname, statename, undefined, undefined, animdata.statename);
  }
}

function smartobject_earlynotifier(waittime, earlynotify) {
  wait waittime;
  asm::asm_fireephemeralevent("smartobject", earlynotify);
}

function smartobject_notetrackhandler(note) {
  if(notetracks::notetrack_prefix_handler(note)) {
    return;
  }

  info = getsmartobjectinfo();

  if(isDefined(info.fnnotetrackhandle)) {
    return self[[info.fnnotetrackhandle]](note);
  }
}

function smartobject_shouldexitintomove(asmname, statename, tostatename, params) {
  return isDefined(self.pathgoalpos) && length2dsquared(self.velocity) > 1;
}

function playsmartobjectexit(asmname, statename, params) {
  info = getsmartobjectinfo();
  exitanim = asm::asm_getanim(asmname, statename);

  if(!isDefined(exitanim)) {
    asm::asm_fireevent(asmname, "abort");
    return;
  }

  move::playstartanim(asmname, info.animstatename, exitanim, 0);
}

function choosesmartobjectexitanim(asmname, statename, params) {
  info = getsmartobjectinfo();
  return move::chooseanim_exit(asmname, info.animstatename, params);
}

function playsmartobjectreactanim(asmname, statename, params) {
  info = getsmartobjectinfo();
  patrol::playanim_patrolreact_internal(asmname, statename, info.animstatename);
}

function choosesmartobjectreactanim(asmname, statename, params) {
  info = getsmartobjectinfo();

  if(isDefined(info.animlist[statename])) {
    assert(asm::asm_hasalias(info.animstatename, info.animlist[statename]));
    return asm::asm_lookupanimfromalias(info.animstatename, info.animlist[statename]);
  }

  directionindex = patrol::getpatrolreactdirindex();
  alias = "react_med_" + directionindex;
  assert(asm::asm_hasalias(info.animstatename, alias), "<dev string:x24>" + info.animstatename + "<dev string:x47>" + alias);
  return asm::asm_lookupanimfromalias(info.animstatename, alias);
}

function playsmartobjectpainanim(asmname, statename, params) {
  info = getsmartobjectinfo();
  pain::playpainaniminternal(asmname, statename, params, 0, 1, info.animstatename);
}

function playsmartobjectdeathanim(asmname, statename, params) {
  info = getsmartobjectinfo();
  self.deathstate = info.animstatename;
  self.deathalias = choosesmartobjectdeathalias(statename);
  death::playdeathanim(asmname, statename);
}

function choosesmartobjectpainanim(asmname, statename, params) {
  info = getsmartobjectinfo();

  if(isDefined(info.animlist[statename])) {
    assert(asm::asm_hasalias(info.animstatename, info.animlist[statename]));
    return asm::asm_lookupanimfromalias(info.animstatename, info.animlist[statename]);
  }

  painalias = "pain_" + smtobjgetdamagedir();
  assert(asm::asm_hasalias(info.animstatename, painalias), "<dev string:x73>" + info.animstatename + "<dev string:x47>" + painalias);
  return asm::asm_lookupanimfromalias(info.animstatename, painalias);
}

function smtobjgetdamagedir() {
  anglediff = angleclamp180(self.damageyaw - self.angles[1]);

  if(anglediff < -135) {
    return "2";
  }

  if(anglediff < -45) {
    return "4";
  }

  if(anglediff > 135) {
    return "2";
  }

  if(anglediff > 45) {
    return "6";
  }

  return "8";
}

function choosesmartobjectdeathanim(asmname, statename, params) {
  info = getsmartobjectinfo();
  deathalias = choosesmartobjectdeathalias(statename);
  return asm::asm_lookupanimfromalias(info.animstatename, deathalias);
}

function choosesmartobjectdeathalias(statename) {
  info = getsmartobjectinfo();

  if(isDefined(info.animlist[statename])) {
    assert(asm::asm_hasalias(info.animstatename, info.animlist[statename]));
    return info.animlist[statename];
  }

  deathalias = "death_" + smtobjgetdamagedir();
  assert(asm::asm_hasalias(info.animstatename, deathalias), "<dev string:x92>" + info.animstatename + "<dev string:xb2>" + deathalias);
  return deathalias;
}

function needtoturntosmartobject(asmname, statename, params) {
  smartobj = asm_bb::bb_getrequestedsmartobject();

  if(!isDefined(smartobj)) {
    return false;
  }

  if(!isDefined(smartobj.angles)) {
    return false;
  }

  anglediff = angleclamp180(smartobj.angles[1] - self.angles[1]);

  if(-45 < anglediff && anglediff < 45) {
    return false;
  }

  self.desiredturnyaw = anglediff;
  return true;
}