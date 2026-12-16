/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\soldier\throwgrenade.gsc
************************************************/

#using scripts\anim\battlechatter_events;
#using scripts\anim\combat_utility;
#using scripts\anim\utility;
#using scripts\anim\utility_common;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;

#namespace throwgrenade;

function playanim_throwgrenade(asmname, statename, params) {
  throwdata = spawnStruct();
  throwdata.xanim = self.throwdata_animindex;
  throwdata.vel = self.throwdata_throwvelocity;
  throwdata.target = self._blackboard.throwgrenadetarget;
  throwdata.targetpos = self._blackboard.var_ceec650495a39401;
  throwdata.fastthrow = self.throwdata_fastthrow;
  throwdata.withbounce = self.throwdata_withbounce;
  throwdata.time = self.throwdata_time;
  assert(isDefined(throwdata));
  assert(gettime() - throwdata.time <= 100);
  self.ispreppinggrenade = 1;
  bthrew = trygrenadethrow(asmname, statename, throwdata);

  if(!bthrew) {
    self endon(statename + "_finished");
    wait 0.2;
    asm::asm_fireevent(asmname, "end");
  }
}

function playcoveranim_throwgrenade(asmname, statename, params) {
  if(isDefined(self.node)) {
    self.keepclaimednodeifvalid = 1;
  }

  playanim_throwgrenade(asmname, statename, params);
}

function detachgrenade(model, tag) {
  if(!isDefined(self)) {
    return;
  }

  if(!self.isholdinggrenade) {
    return;
  }

  if(isDefined(self.oldgrenawareness)) {
    self.grenadeawareness = self.oldgrenawareness;
    self.oldgrenawareness = undefined;
  }

  self detach(model, tag);
}

function playcoveranim_throwgrenade_cleanup(asmname, statename, params) {
  self function_b389a72141b859b0();
  playanim_throwgrenade_cleanup(asmname, statename, params);
  self function_cb0500ce4e3a2b70();
}

function playanim_throwgrenade_cleanup(asmname, statename, params) {
  self._blackboard.throwdata = undefined;
  asm::asm_fireephemeralevent("throwgrenade", "end");
  self function_cb0500ce4e3a2b70();
  model = utility_common::getgrenademodel();

  if(isDefined(self.grenadeattachtag)) {
    detachgrenade(model, self.grenadeattachtag);
    self.grenadeattachtag = undefined;
  }

  if(isDefined(self.isholdinggrenade) && !self._blackboard.var_161790e3e0d95f07) {
    combat_utility::dropgrenade();
    self.isholdinggrenade = undefined;
  }

  self.ispreppinggrenade = undefined;
}

function function_50e75dbd500bde3f(note) {
  statename = self asmgetcurrentstate(self.asmname);

  if(note == "grenade_primed") {
    asm::asm_fireephemeralevent("throwgrenade", "start");
  }
}

function shouldbounce(objgrenadeweapon) {
  grenadetype = objgrenadeweapon.basename;
  return grenadetype != "antigrav" && grenadetype != "emp" && grenadetype != "c8_grenade";
}

function trygrenadethrow(asmname, statename, throwdata, throwinthread) {
  destination = throwdata.targetpos;
  throwingat = throwdata.target;
  withbounce = throwdata.withbounce;

  if(!isDefined(withbounce)) {
    withbounce = 1;
  }

  assert(isDefined(throwdata.xanim));

  if(isDefined(destination)) {
    armoffset = getgrenadethrowoffset(statename, throwdata.xanim, self.animsetname);

    if(!isDefined(throwdata.fastthrow)) {
      throwvel = self checkgrenadethrowpos(armoffset, destination, withbounce, "min energy", "min time", "max time");
    } else {
      throwvel = self checkgrenadethrowpos(armoffset, destination, withbounce, "min time", "min energy");
    }
  } else {
    throwvel = throwdata.vel;
    assert(isDefined(throwvel));
  }

  throwingat = throwdata.target;

  if(isDefined(throwvel)) {
    if(!isDefined(self.oldgrenawareness)) {
      self.oldgrenawareness = self.grenadeawareness;
    }

    self.grenadeawareness = 0;

    if(self.var_21fe256899fee00 && self.var_4168ba7f5b3299f3) {
      self.grenadeweapon = makeweapon(self.var_4168ba7f5b3299f3);
    }

    if(getdvarint(@ "anim_debug") == 1) {
      thread utility::debugpos(destination, "<dev string:x24>");
    }

    var_6f0d3134570347c2 = getdesiredgrenadetimervalue();
    setgrenadetimer(min(gettime() + 3000, var_6f0d3134570347c2));
    var_61d34ec07184901c = 0;

    if(isDefined(throwingat) && usingplayergrenadetimer()) {
      assert(throwingat == self.var_62cab1d078e4afb);
      throwingat function_884711fc94b10261();
      thread reducegiptponkillanimscript(statename, throwingat);

      if(throwingat function_ea1c30d42bd9c659() > 1) {
        var_61d34ec07184901c = 1;
      }

      if(self.var_a0c0473ec3dea373 == "lethal") {
        if(throwingat function_ea1c30d42bd9c659() <= 1) {
          throwingat function_e45b1e2106a2e439(gettime());
        }
      }
    }

    if(getDvar(@ "grenade_spam") == "<dev string:x26>") {
      var_6f0d3134570347c2 = 0;
    }

    if(isDefined(throwinthread)) {
      thread dogrenadethrow(asmname, statename, throwdata.xanim, throwvel, var_6f0d3134570347c2, var_61d34ec07184901c);
    } else {
      dogrenadethrow(asmname, statename, throwdata.xanim, throwvel, var_6f0d3134570347c2, var_61d34ec07184901c);
    }

    return true;
  } else {
    function_be4ee37be09a7c20("<dev string:x29>");

    if(getDvar(@ "hash_4f3a4c91fee3cc20") == "<dev string:x26>" && isDefined(throwdata.destination)) {
      armoffset = getgrenadethrowoffset(statename, throwdata.xanim, self.animsetname);
      thread grenadeline(armoffset, destination);
    }
  }

  return false;
}

function getdesiredgrenadetimervalue() {
  var_6f0d3134570347c2 = undefined;

  if(usingplayergrenadetimer()) {
    player = self.var_62cab1d078e4afb;
    var_6f0d3134570347c2 = gettime() + player.gs.playergrenadebasetime + randomint(player.gs.playergrenaderangetime);
  } else {
    var_6f0d3134570347c2 = gettime() + 30000 + randomint(30000);
  }

  return var_6f0d3134570347c2;
}

function usingplayergrenadetimer() {
  if(self.var_a5d92eb2b87789c9) {
    return false;
  }

  assert(self.var_dad32d6fd4d3eb0d);
  return self.var_7d2e49f72fa1942b && isDefined(self.var_62cab1d078e4afb);
}

function reducegiptponkillanimscript(statename, throwingat) {
  self endon(#"dont_reduce_giptp_on_killanimscript");
  self waittill(statename + "_finished");

  if(isDefined(throwingat)) {
    throwingat function_88a6736ac53d2a25();
  }
}

function function_e964a57e3c2b3dd3(throwngrenade) {
  self notify(#"hash_cc37e8ec79b66866");
  self endon(#"hash_cc37e8ec79b66866");
  self endon(#"death");

  if(throwngrenade && self.var_21fe256899fee00) {
    throwngrenade endon(#"death");
    throwngrenade waittill(#"explode");

    if(self.var_40c1cc0dd2dd839c >= 0) {
      self.var_b0948ce568464c51 = 0;
    }
  }
}

function dogrenadethrow(asmname, statename, throw_anim, throwvel, var_6f0d3134570347c2, var_61d34ec07184901c) {
  self endon(#"killanimscript");
  self endon(statename + "_finished");

  thread grenadedebug(statename, "<dev string:x42>", 3);

  covernode = asm_bb::bb_getcovernode();

  if(!isDefined(covernode) || covernode.type == "Exposed" || covernode.type == "Path") {
    self orientmode("face direction", throwvel);
  }

  bodyknob = asm::asm_getbodyknob();
  assert(isDefined(bodyknob));
  throw_xanim = asm::asm_getxanim(statename, throw_anim);

  if(isDefined(level.battlechatter)) {
    addbattlechatternotify(self, undefined, "grenade_throw", battlechatter_events::function_e08b029c30762ab3(self.grenadeweapon));
  }

  self setbattlechatterflag("grenade_throw", 1, 2);
  asm::asm_playfacialanim(asmname, statename, throw_xanim);
  throwanimrate = fasteranimspeed();
  self aisetanim(statename, throw_anim, throwanimrate);
  thread asm::asm_donotetracks(asmname, statename);
  model = utility_common::getgrenademodel();
  attachside = "none";
  var_f60f7eb779f3f5f0 = 0;

  while(!var_f60f7eb779f3f5f0) {
    self waittill(statename, notes);

    if(!isarray(notes)) {
      notes = [notes];
    }

    foreach(notetrack in notes) {
      if(notetrack == "grenade_right") {
        attachside = attachgrenademodel(statename, model, "tag_accessory_right");
        self.isholdinggrenade = 1;
        self.grenadeattachtag = "tag_accessory_right";
      } else if(notetrack == "grenade_left") {
        attachside = attachgrenademodel(statename, model, "tag_accessory_left");
        self.isholdinggrenade = 1;
        self.grenadeattachtag = "tag_accessory_left";
      }

      if(notetrack == "grenade_throw" || notetrack == "grenade throw") {
        var_f60f7eb779f3f5f0 = 1;
        continue;
      }

      assert(notetrack != "<dev string:x51>");

      if(notetrack == "end") {
        self.var_62cab1d078e4afb function_88a6736ac53d2a25();
        self notify(#"dont_reduce_giptp_on_killanimscript");
        return 0;
      }
    }
  }

  if(getDvar(@ "hash_27494f1d75fc0809") == "<dev string:x26>") {
    tags = [];
    numtags = self getattachsize();
    emptyslot = [];

    for(i = 0; i < numtags; i++) {
      name = self getattachmodelname(i);

      if(issubstr(name, "<dev string:x55>")) {
        tagname = self getattachtagname(i);
        emptyslot[tagname] = 0;
        tags[tags.size] = tagname;
      }
    }

    for(i = 0; i < tags.size; i++) {
      emptyslot[tags[i]]++;

      if(emptyslot[tags[i]] < 2) {
        continue;
      }

      iprintlnbold("<dev string:x5c>");
      println("<dev string:x87>", throw_xanim, "<dev string:xa0>", tags[i]);
      break;
    }
  }

  thread grenadedebug(statename, "<dev string:xc3>", 5);

  self notify(#"dont_reduce_giptp_on_killanimscript");
  var_281ae97a459abcee = usingplayergrenadetimer();

  if(var_281ae97a459abcee) {
    thread watchgrenadetowardsplayer(statename, self.var_62cab1d078e4afb, var_6f0d3134570347c2);
  } else {
    thread function_2524efb153ffdcd1(statename);
    setgrenadetimer(var_6f0d3134570347c2);
  }

  grenadetag = undefined;

  if(getdvarint(@ "hash_e4a1f0f8938917ac", 0)) {
    grenadetag = self.grenadeattachtag;
  }

  var_133be109c44aa43a = !self.var_a5d92eb2b87789c9 || self.var_a5d92eb2b87789c9 && self.var_48621f5ca56d64e1;
  throwngrenade = undefined;

  if(var_133be109c44aa43a) {
    throwngrenade = self throwgrenade(grenadetag);
    self.var_c4c535d1f47c26f2 = throwngrenade;
  }

  if(var_61d34ec07184901c && var_281ae97a459abcee) {
    player = self.var_62cab1d078e4afb;
    assert(isPlayer(player));

    if(player function_ea1c30d42bd9c659() > 1 || gettime() - player function_a5d42feda6699278() < 2000) {
      function_3a069799911ffb2a(player, gettime() + min(5000, player.gs.playerdoublegrenadetime));
    }
  }

  thread function_e964a57e3c2b3dd3(throwngrenade);
  self notify(#"hash_c5477af52e60c91f");

  if(attachside != "none") {
    self detach(model, attachside);
  }

  self.isholdinggrenade = undefined;
  self.ispreppinggrenade = undefined;
  self.grenadeawareness = self.oldgrenawareness;
  self.oldgrenawareness = undefined;
  self.throwgrenadeatenemyasap = 0;

  if(isDefined(throwngrenade) && self.team == "axis") {
    level notify(#"enemy_grenade_fire", throwngrenade);
  }

  self waittillmatch(statename, #"end");
  self notify(#"hash_afa74b53d8e36277");
  self notify(#"weapon_switch_done");
}

function fasteranimspeed() {
  var_7237854e3be197ca = self.grenadethrowanimrate;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return 1.5;
}

function attachgrenademodel(statename, model, tag) {
  self attach(model, tag);
  return tag;
}

function waittillscriptchange(statename) {
  self endon(statename + "_finished");
  self waittill(#"killanimscript");
}

function detachgrenadeonscriptchange(statename, model, tag) {
  self endon(#"hash_c5477af52e60c91f");
  waittillscriptchange(statename);

  if(!isDefined(self)) {
    return;
  }

  if(isDefined(self.oldgrenawareness)) {
    self.grenadeawareness = self.oldgrenawareness;
    self.oldgrenawareness = undefined;
  }

  self detach(model, tag);
}

function function_2524efb153ffdcd1(statename) {
  timeoutobj = spawnStruct();
  timeoutobj thread watchgrenadetowardstargettimeout(5);
  timeoutobj endon(#"hash_aa10eef70bc3a862");
  grenade = getgrenadeithrew(statename);

  if(!isDefined(grenade)) {
    return;
  }

  grenade thread grenadedebug(statename, "<dev string:xc9>", 5);

  for(prevorigin = grenade.origin; true; prevorigin = grenade.origin) {
    wait 0.1;

    if(!isDefined(grenade)) {
      break;
    }

    if(distancesquared(grenade.origin, prevorigin) < 400) {
      grenade thread grenadedebug(statename, "<dev string:xd2>", 5);

      function_168fdeae018c7954(grenade.origin);
      break;
    }
  }
}

function watchgrenadetowardsplayer(statename, player, var_6f0d3134570347c2) {
  player endon(#"death");
  watchgrenadetowardsplayerinternal(statename, var_6f0d3134570347c2);

  if(isDefined(player)) {
    player function_88a6736ac53d2a25();
  }
}

function watchgrenadetowardsplayerinternal(statename, var_6f0d3134570347c2) {
  var_a0c0473ec3dea373 = self.var_a0c0473ec3dea373;
  timeoutobj = spawnStruct();
  timeoutobj thread watchgrenadetowardstargettimeout(5);
  timeoutobj endon(#"hash_aa10eef70bc3a862");
  type = self.grenadeweapon.basename;
  grenade = getgrenadeithrew(statename);

  if(!isDefined(grenade)) {
    return;
  }

  setgrenadetimer(min(gettime() + 5000, var_6f0d3134570347c2));

  grenade thread grenadedebug(statename, "<dev string:xc9>", 5);

  goodradiussqrd = 62500;
  giveupradiussqrd = 160000;

  if(type == "flash_grenade") {
    goodradiussqrd = 810000;
    giveupradiussqrd = 1690000;
  }

  playerstocheck = level.players;
  prevorigin = grenade.origin;
  haslanded = 0;

  while(true) {
    wait 0.1;

    if(!isDefined(grenade)) {
      break;
    }

    if(distancesquared(grenade.origin, prevorigin) < 400) {
      grenade thread grenadedebug(statename, "<dev string:xd2>", 5);

      if(!haslanded) {
        function_168fdeae018c7954(grenade.origin);
        haslanded = 1;
      }

      newplayerstocheck = [];

      for(i = 0; i < playerstocheck.size; i++) {
        player = playerstocheck[i];

        if(!isalive(player)) {
          continue;
        }

        distsqrd = distancesquared(grenade.origin, player.origin);

        if(distsqrd < goodradiussqrd) {
          grenade thread grenadedebug(statename, "<dev string:xd9>", 5);

          player grenadelandednearplayer(var_a0c0473ec3dea373, var_6f0d3134570347c2);
          continue;
        }

        if(distsqrd < giveupradiussqrd) {
          newplayerstocheck[newplayerstocheck.size] = player;
        }
      }

      playerstocheck = newplayerstocheck;

      if(playerstocheck.size == 0) {
        break;
      }
    }

    prevorigin = grenade.origin;
  }
}

function grenadelandednearplayer(var_a0c0473ec3dea373, var_6f0d3134570347c2) {
  player = self;
  function_bee5df22fff6b7cc(0);
  curtime = gettime();

  if(curtime - player function_a5d42feda6699278() < 3000) {
    function_3a069799911ffb2a(player, curtime + player.gs.playerdoublegrenadetime);
  }

  player function_951cc2faa0f3007c(curtime);
  oldvalue = function_df78c5e9af5755b3(player, var_a0c0473ec3dea373);
  aisetgrenadetimer(player, var_a0c0473ec3dea373, max(var_6f0d3134570347c2, oldvalue));
}

function setgrenadetimer(newvalue) {
  weapontype = self.var_a0c0473ec3dea373;

  if(!isDefined(weapontype)) {
    return;
  }

  if(usingplayergrenadetimer() && isalive(self.var_62cab1d078e4afb)) {
    player = self.var_62cab1d078e4afb;
    oldvalue = function_df78c5e9af5755b3(player, weapontype);
    aisetgrenadetimer(player, weapontype, max(newvalue, oldvalue));
    return;
  }

  oldvalue = function_df78c5e9af5755b3(undefined, weapontype);
  aisetgrenadetimer(undefined, weapontype, max(newvalue, oldvalue));
}

function getgrenadeithrew(statename) {
  self endon(#"killanimscript");
  self endon(statename + "_finished");
  self waittill(#"grenade_fire", grenade);
  return grenade;
}

function watchgrenadetowardstargettimeout(timerlength) {
  wait timerlength;
  self notify(#"hash_aa10eef70bc3a862");
}

function offsettoorigin(start) {
  forward = anglesToForward(self.angles);
  right = anglestoright(self.angles);
  up = anglestoup(self.angles);
  forward *= start[0];
  right *= start[1];
  up *= start[2];
  return forward + right + up;
}

function grenadeline(start, end) {
  level notify(#"armoffset");
  level endon(#"armoffset");
  start = self.origin + offsettoorigin(start);

  for(;;) {
    line(start, end, (1, 0, 1));
    print3d(start, start, (0.2, 0.5, 1), 1, 1);
    print3d(end, end, (0.2, 0.5, 1), 1, 1);
    wait 0.05;
  }
}

function function_be4ee37be09a7c20(reason) {
  if(getdvarint(@ "hash_2f0d3d5b9e9dbd3") != 1) {
    return;
  }

  self.var_6bced4b5bf1fe908 = reason;
}

function grenadedebug(statename, state, duration, var_3a025eb656c860d3) {
  if(getdvarint(@ "hash_2f0d3d5b9e9dbd3") != 1) {
    return;
  }

  self notify(#"hash_dede93f62c0075a1");
  self endon(#"hash_dede93f62c0075a1");
  self endon(#"killanimscript");
  self endon(statename + "<dev string:xec>");
  self endon(#"death");
  endtime = gettime() + 1000 * duration;

  while(gettime() < endtime) {
    print3d(self getshootatpos() + (0, 0, 10), state);

    if(isDefined(var_3a025eb656c860d3) && isDefined(self.var_6bced4b5bf1fe908)) {
      print3d(self getshootatpos() + (0, 0, 0), "<dev string:xf6>" + self.var_6bced4b5bf1fe908);
    } else if(self.var_dad32d6fd4d3eb0d) {
      print3d(self getshootatpos() + (0, 0, 0), "<dev string:xff>" + function_6b6f2fb367e67c7());
    }

    wait 0.05;
  }
}

function function_6b6f2fb367e67c7() {
  if(usingplayergrenadetimer()) {
    for(i = 0; i < level.players.size; i++) {
      if(level.players[i] == self.var_62cab1d078e4afb) {
        break;
      }
    }

    return ("<dev string:x107>" + i + 1 + "<dev string:x10f>" + self.var_a0c0473ec3dea373);
  }

  return "<dev string:x111>" + self.var_a0c0473ec3dea373;
}

function function_a8e75202e39429d7(asmname, archetypename) {
  assert(self.animsetname == asmname, "<dev string:x115>");
  rootknob = archetypegetalias(archetypename, "<dev string:x16a>", "<dev string:x170>");
  rootknob = rootknob.anims;
  animarray = "<dev string:x175>" + archetypename + "<dev string:x18f>";
  offsetarray = "<dev string:x193>" + archetypename + "<dev string:x18f>";
  println("<dev string:x1af>");
  println("<dev string:x1fc>" + archetypename + "<dev string:x227>");
  println("<dev string:x23a>" + animarray + "<dev string:x23c>");
  println("<dev string:x23a>" + offsetarray + "<dev string:x23c>");
  allstates = asmdevgetallstates(asmname);

  foreach(statename in allstates) {
    aliases = archetypegetaliases(archetypename, statename);

    if(isDefined(aliases)) {
      foreach(alias in aliases) {
        if(issubstr(statename, "<dev string:x243>") || issubstr(statename, "<dev string:x24b>")) {
          throwanims = asm::asm_getallanimindicesforalias(statename, alias);
          throwxanim0 = asm::asm_getxanim(statename, throwanims[0]);
          assert(!animhasnotetrack(throwxanim0, "<dev string:x251>"));

          if(animhasnotetrack(throwxanim0, "<dev string:x25f>")) {
            foreach(animidx in throwanims) {
              xanim = asm::asm_getxanim(statename, animidx);
              assert(animhasnotetrack(xanim, "<dev string:x25f>") && !animhasnotetrack(xanim, "<dev string:x251>"));
            }

            println("<dev string:x23a>" + animarray + "<dev string:x26d>" + statename + "<dev string:x271>" + alias + "<dev string:x278>" + statename + "<dev string:x2a4>" + alias + "<dev string:x2a9>");
            println("<dev string:x23a>" + offsetarray + "<dev string:x26d>" + statename + "<dev string:x271>" + alias + "<dev string:x2ae>");

            foreach(ianim, animidx in throwanims) {
              xanim = asm::asm_getxanim(statename, animidx);
              notetracktimes = getnotetracktimes(xanim, "<dev string:x25f>");
              self clearanim(rootknob, 0);
              self setanimrestart(xanim, 1, 0, 0);
              wait 0.05;
              startpos = self.origin;
              startangles = self.angles;
              self setanimtime(xanim, notetracktimes[0]);
              wait 0.05;
              animdelta = getmovedelta(xanim, 0, notetracktimes[0]);
              startpos -= rotatevector(animdelta, startangles);
              handpos = self gettagorigin("<dev string:x2b8>");
              handangles = self gettagangles("<dev string:x2b8>");
              localhandpos = rotatevectorinverted(handpos - startpos, startangles);
              line(handpos, handpos + anglesToForward(handangles) * 12, (0, 0, 1), 1, 0, 5);
              line(handpos, handpos + anglestoleft(handangles) * 12, (1, 0, 0), 1, 0, 5);
              line(handpos, handpos + anglestoup(handangles) * 12, (0, 1, 0), 1, 0, 5);
              wait 0.25;
              println("<dev string:x23a>" + offsetarray + "<dev string:x26d>" + statename + "<dev string:x271>" + alias + "<dev string:x2cc>" + ianim + "<dev string:x2d2>" + localhandpos + "<dev string:x2d8>");
            }

            println("<dev string:x2da>" + animarray + "<dev string:x26d>" + statename + "<dev string:x271>" + alias + "<dev string:x2e4>" + offsetarray + "<dev string:x26d>" + statename + "<dev string:x271>" + alias + "<dev string:x2f1>");
          }
        }
      }
    }
  }
}

function function_c5b529be9707e285() {
  function_a8e75202e39429d7("<dev string:x2fd>", "<dev string:x2fd>");
}

# /