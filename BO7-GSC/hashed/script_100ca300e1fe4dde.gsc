/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_100ca300e1fe4dde.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\parachute;
#using scripts\mp\utility\player;

#namespace turret;

function function_537d073bfb1366da(bundle, owner) {
  if(isDefined(bundle.var_8dec6bdc3a708bc6)) {
    self.var_7e833ce89ba46839 = [];
  }

  if(isDefined(bundle.var_4cd82218d59d492a)) {
    self.var_c1832d5edbcefa3c = [];

    if(isDefined(owner)) {
      self.var_b0a0f8d2fdc2409 = {
        #turretparent: self
      };
      owner callback::add(#"player_death", &function_880cc87a06ca99ae, self.var_b0a0f8d2fdc2409);
    }
  }
}

function function_2ef86cb867c53ac1(owner) {
  if(isDefined(self.var_b0a0f8d2fdc2409) && isDefined(owner)) {
    owner callback::remove(#"player_death", &function_880cc87a06ca99ae, self.var_b0a0f8d2fdc2409);
  }
}

function function_30f0556937d7a664(turret, bundle, var_6ba2083bab22fff2, var_4ec56492318cf21c, var_e8f0a43d6ec17254, var_3b13f6a44b83d17f, var_2ed5030087deb90f, var_dda8afbd724672cd, var_1a666f31388d53fb, var_ed01e7f61132fd88, ignoreplayerteam, var_1f4b702d01f0df0c) {
  if(!isDefined(turret)) {
    assertmsg("<dev string:x24>");
    return;
  }

  validtargetsdata = function_d598d19fc388ec1b(turret, bundle, var_6ba2083bab22fff2, var_4ec56492318cf21c, var_e8f0a43d6ec17254, var_3b13f6a44b83d17f, var_dda8afbd724672cd, var_1a666f31388d53fb, ignoreplayerteam, var_1f4b702d01f0df0c);
  bestyaw = 99999;
  besttargetdata = undefined;
  now = gettime();
  var_f12fea9107651f4a = isDefined(turret.owner) ? turret.owner.guid : "";
  sourceent = turret;
  var_7182eed8003e6900 = turret getlinkedparent();

  if(isDefined(var_7182eed8003e6900)) {
    sourceent = var_7182eed8003e6900;
  }

  sourceangle = angleclamp180(sourceent gettagangles("tag_origin")[1]);

  foreach(targetdata in validtargetsdata) {
    targetplayer = function_93d9d997ab45c443(targetdata);

    if(!turret_isvalidtarget(turret, bundle, targetplayer, var_6ba2083bab22fff2, var_4ec56492318cf21c, var_e8f0a43d6ec17254, var_3b13f6a44b83d17f, var_dda8afbd724672cd, var_1a666f31388d53fb, ignoreplayerteam, var_1f4b702d01f0df0c)) {
      continue;
    }

    targetvehicle = function_9d37296f838c74c6(targetdata);
    angle = angleclamp180(vectortoangles(targetplayer.origin - sourceent.origin)[1]);
    angle = abs(angle - sourceangle);

    if(!var_ed01e7f61132fd88) {
      weaponsarray = targetplayer getweaponslistitems();

      foreach(weapon in weaponsarray) {
        weaponclassname = weaponclass(weapon);

        if(weaponclassname == "rocketlauncher") {
          angle -= 40;
        }
      }
    }

    if(isDefined(targetvehicle)) {
      angle += 20;
    } else if(isDefined(bundle)) {
      priorityapplied = 0;
      targetplayerguid = targetplayer.guid;

      if(isDefined(sourceent.var_c1832d5edbcefa3c) && isDefined(targetplayerguid)) {
        if(!isDefined(sourceent.var_c1832d5edbcefa3c[targetplayerguid]) ? 0 : now - sourceent.var_c1832d5edbcefa3c[targetplayerguid] < 3000) {
          angle += bundle.var_4cd82218d59d492a ?? 0;
          priorityapplied = 1;
        }
      }

      if(!priorityapplied && isDefined(targetplayer.damagedplayers)) {
        if(!isDefined(targetplayer.damagedplayers[var_f12fea9107651f4a]) ? 0 : now - targetplayer.damagedplayers[var_f12fea9107651f4a] < 7000) {
          angle += bundle.var_ecfc2ed5e0a5c44a ?? 0;
          priorityapplied = 1;
        }
      }

      if(!priorityapplied && isDefined(sourceent.var_7e833ce89ba46839) && isDefined(targetplayerguid)) {
        if(!isDefined(sourceent.var_7e833ce89ba46839[targetplayerguid]) ? 0 : now - sourceent.var_7e833ce89ba46839[targetplayerguid] < 8000) {
          angle += bundle.var_8dec6bdc3a708bc6 ?? 0;
          priorityapplied = 1;
        }
      }
    }

    if(bestyaw > angle) {
      bestyaw = angle;
      besttargetdata = targetdata;
    }
  }

  if(isDefined(besttargetdata) && isDefined(var_2ed5030087deb90f)) {
    turret thread function_dd9bac00c9444681(besttargetdata, var_2ed5030087deb90f);
  }

  return besttargetdata;
}

function turret_settarget(turret, targetdata) {
  if(!isDefined(turret)) {
    assertmsg("<dev string:x5e>");
    return;
  }

  turret.currenttarget = function_93d9d997ab45c443(targetdata);

  if(isDefined(turret.var_9cc64b926699342e) && !turret.var_9cc64b926699342e) {
    turret setturrettargetEnt(turret.currenttarget, undefined, 0);
  }
}

function turret_cleartarget(turret) {
  if(!isDefined(turret)) {
    assertmsg("<dev string:x94>");
    return;
  }

  turret.currenttarget = undefined;
}

function turret_settargetstate(turret, targetstate) {
  if(!isDefined(turret)) {
    assertmsg("<dev string:xce>");
    return;
  }

  turret.targetstate = targetstate;
}

function function_e26a8e0a98e84a3f(turret) {
  if(!isDefined(turret)) {
    assertmsg("<dev string:x10f>");
    return;
  }

  if(!isDefined(turret.targetstate)) {
    assertmsg("<dev string:x150>");
  }

  return turret.targetstate;
}

function turret_hastarget(turret) {
  return isDefined(turret) && isDefined(turret.currenttarget);
}

function function_8202b7c43f73cc3b(turret, target) {
  activetarget = 0;

  if(!isDefined(target)) {
    return 0;
  }

  currenttarget = function_f459998ab742b981(turret);

  if(currenttarget == target) {
    activetarget = 1;
  }

  return activetarget;
}

function function_f459998ab742b981(turret) {
  return turret_hastarget(turret) ? turret.currenttarget : undefined;
}

function function_93d9d997ab45c443(targetdata) {
  if(!isDefined(targetdata)) {
    assertmsg("<dev string:x1e9>");
    return;
  }

  return targetdata.targetplayer;
}

function function_9d37296f838c74c6(targetdata) {
  if(!isDefined(targetdata)) {
    assertmsg("<dev string:x266>");
    return;
  }

  return targetdata.targetvehicle;
}

function turret_canseetarget(turret, potentialtarget, var_4b3d856fb1fd4317) {
  contentsoverride = function_ff4fa477bcdf5f49();
  var_847f780b10d918e5 = [turret];
  var_cff7c82b0208a00c = 0;

  if(var_4b3d856fb1fd4317) {
    var_cff7c82b0208a00c = potentialtarget vehicle::is_in_vehicle();

    if(var_cff7c82b0208a00c) {
      occupiedvehicle = potentialtarget vehicle::get_vehicle();
      var_847f780b10d918e5[var_847f780b10d918e5.size] = occupiedvehicle;
      linkedmodels = occupiedvehicle getlinkedchildren();

      if(linkedmodels.size > 0) {
        var_847f780b10d918e5 = arraycombine(var_847f780b10d918e5, linkedmodels);
      }
    }
  }

  tracelist = [];

  if(isPlayer(potentialtarget) || isagent(potentialtarget)) {
    headpos = potentialtarget gettagorigin("j_head", 1);

    if(isDefined(headpos)) {
      tracelist[tracelist.size] = headpos;
    }

    midpos = potentialtarget gettagorigin("j_mainroot", 1);

    if(isDefined(midpos)) {
      tracelist[tracelist.size] = midpos;
    }
  }

  tracelist[tracelist.size] = potentialtarget.origin;
  canseetarget = 0;
  tracestartpos = turret gettagorigin("tag_barrel");

  foreach(traceendpos in tracelist) {
    canseetarget = trace::ray_trace_passed(tracestartpos, traceendpos, var_847f780b10d918e5, contentsoverride);

    if(canseetarget) {
      break;
    }

    wait 0.05;
  }

  return canseetarget;
}

function function_5edb4fdb2e9ab457(targetdata) {
  return istrue(targetdata.attackvehicle);
}

function function_c711ec5bf4080c5f(targetdata) {
  return istrue(targetdata.attacklaststand);
}

function function_e75ca8dfc13b45c4(targetdata) {
  return istrue(targetdata.attackparachute);
}

function function_460c373aa20e69b2(turret, target, var_18fb6f40b3170c8b, attackanglethreshold) {
  if(!turret_hastarget(turret) && !isDefined(target)) {
    return false;
  }

  currenttarget = function_f459998ab742b981(turret);

  if(isDefined(target)) {
    currenttarget = target;
  }

  targetlocation = currenttarget.origin;

  if(isDefined(var_18fb6f40b3170c8b)) {
    targetlocation = currenttarget gettagorigin(var_18fb6f40b3170c8b);
  }

  if(!isDefined(attackanglethreshold)) {
    attackanglethreshold = 10;
  }

  turretforward = anglesToForward(turret gettagangles("tag_flash"));
  targetdisplace = targetlocation - turret gettagorigin("tag_flash");
  anglediff = math::anglebetweenvectors(turretforward, targetdisplace);

  if(anglediff <= attackanglethreshold) {
    return true;
  }

  return false;
}

function private function_d598d19fc388ec1b(turret, bundle, var_6ba2083bab22fff2, var_4ec56492318cf21c, var_e8f0a43d6ec17254, var_3b13f6a44b83d17f, var_dda8afbd724672cd, var_1a666f31388d53fb, ignoreplayerteam, var_1f4b702d01f0df0c) {
  turret endon(#"death");
  level endon(#"game_ended");

  if(!isDefined(var_6ba2083bab22fff2)) {
    var_6ba2083bab22fff2 = 5000;
  }

  alltargets = function_4bee827f125e4dba(turret, var_6ba2083bab22fff2);
  finaltargets = [];

  for(i = 0; i < alltargets.size; i++) {
    targetdata = function_6ed47afa7c978ae6(turret, bundle, alltargets[i], var_6ba2083bab22fff2, var_4ec56492318cf21c, var_e8f0a43d6ec17254, var_3b13f6a44b83d17f, var_dda8afbd724672cd, var_1a666f31388d53fb, ignoreplayerteam, var_1f4b702d01f0df0c);

    if(isDefined(targetdata)) {
      finaltargets[finaltargets.size] = targetdata;
    } else {
      continue;
    }

    wait 0.05;
  }

  return finaltargets;
}

function private function_4bee827f125e4dba(turret, var_6ba2083bab22fff2) {
  allpotentialtargets = [];
  allpotentialtargets = utility::function_1b1340a94b43b874(turret.origin, var_6ba2083bab22fff2);
  return allpotentialtargets;
}

function private function_ff4fa477bcdf5f49() {
  character = 0;
  _world = 1;
  glass = 0;
  shotclip = 1;
  item = 0;
  vehicle = 1;
  playerclip = 0;
  ainosight = 1;
  itemclip = 1;
  return trace::create_contents(character, _world, glass, shotclip, item, vehicle, playerclip, ainosight, itemclip);
}

function private function_6ed47afa7c978ae6(turret, bundle, potentialtarget, var_6ba2083bab22fff2, var_4ec56492318cf21c, var_e8f0a43d6ec17254, var_3b13f6a44b83d17f, var_dda8afbd724672cd, var_1a666f31388d53fb, ignoreplayerteam, var_1f4b702d01f0df0c) {
  turret endon(#"death");

  if(!turret_isvalidtarget(turret, bundle, potentialtarget, var_6ba2083bab22fff2, var_4ec56492318cf21c, var_e8f0a43d6ec17254, var_3b13f6a44b83d17f, var_dda8afbd724672cd, var_1a666f31388d53fb, ignoreplayerteam, var_1f4b702d01f0df0c)) {
    return;
  }

  targetdata = function_59225b6e048280cb();
  canseetarget = turret_canseetarget(turret, potentialtarget, var_4ec56492318cf21c);
  var_cff7c82b0208a00c = undefined;
  occupiedvehicle = undefined;

  if(var_4ec56492318cf21c) {
    var_cff7c82b0208a00c = potentialtarget vehicle::is_in_vehicle();

    if(var_cff7c82b0208a00c) {
      occupiedvehicle = potentialtarget vehicle::get_vehicle();
    }
  }

  if(canseetarget) {
    targetdata.targetplayer = potentialtarget;
    targetdata.targetvehicle = occupiedvehicle ?? undefined;
    targetdata.attackvehicle = var_4ec56492318cf21c && var_cff7c82b0208a00c && isDefined(occupiedvehicle);
    targetdata.attacklaststand = istrue(var_e8f0a43d6ec17254);
    targetdata.attackparachute = istrue(var_3b13f6a44b83d17f);
  }

  return targetdata;
}

function private turret_isvalidtarget(turret, bundle, potentialtarget, var_6ba2083bab22fff2, var_4ec56492318cf21c, var_e8f0a43d6ec17254, var_3b13f6a44b83d17f, var_dda8afbd724672cd, var_1a666f31388d53fb, ignoreplayerteam, var_1f4b702d01f0df0c) {
  if(!isDefined(potentialtarget)) {
    return false;
  }

  turretteam = turret.team;

  if(isDefined(var_1a666f31388d53fb)) {
    turretteam = var_1a666f31388d53fb;
  }

  if(potentialtarget.isjuggernaut && bundle.var_dd97fcfa65dac01a) {
    return false;
  }

  if(isPlayer(potentialtarget)) {
    if(!function_a32f2feaa8c03c0a(potentialtarget)) {
      return false;
    }

    if(potentialtarget == self.owner) {
      if(isDefined(var_dda8afbd724672cd) && getdvarint(var_dda8afbd724672cd, 0)) {
        return true;
      }

      return false;
    }

    teamtocheck = potentialtarget.pers["team"];

    if(teamtocheck == "spectator") {
      return false;
    }

    if(isDefined(level.teambased)) {
      if(!isDefined(teamtocheck)) {
        return false;
      }

      if(isDefined(turretteam) && !ignoreplayerteam) {
        if(level.teambased && teamtocheck == turretteam) {
          return false;
        }
      }
    }
  }

  if(isagent(potentialtarget)) {
    if(bundle.var_95c03ad691939ed9) {
      return false;
    }

    if(!isalive(potentialtarget)) {
      return false;
    }

    if(isDefined(potentialtarget.agent_type) && issubstr(potentialtarget.agent_type, "civilian")) {
      return false;
    }

    teamtocheck = potentialtarget.team;

    if(isDefined(turretteam) && !var_1f4b702d01f0df0c) {
      if(teamtocheck == turretteam) {
        return false;
      }
    }
  }

  if(isDefined(potentialtarget.perks["specialty_blindeye"])) {
    return false;
  }

  if(isDefined(var_6ba2083bab22fff2)) {
    if(distancesquared(turret.origin, potentialtarget.origin) > var_6ba2083bab22fff2 * var_6ba2083bab22fff2) {
      return false;
    }
  }

  if(potentialtarget vehicle::is_in_vehicle() && !var_4ec56492318cf21c) {
    return false;
  }

  if(potentialtarget.inlaststand && !var_e8f0a43d6ec17254) {
    return false;
  }

  if(parachute::isparachutegametype() && (potentialtarget isparachuting() || potentialtarget isskydiving()) && !var_3b13f6a44b83d17f) {
    return false;
  }

  if(potentialtarget.notarget) {
    return false;
  }

  if(potentialtarget ismeatshieldvictim()) {
    return false;
  }

  return true;
}

function private function_a32f2feaa8c03c0a(player) {
  return isDefined(player) && player player::isreallyalive() && player.sessionstate == "playing";
}

function private function_59225b6e048280cb() {
  targetdata = spawnStruct();
  targetdata.targetplayer = undefined;
  targetdata.targetvehicle = undefined;
  targetdata.attackvehicle = 0;
  targetdata.attacklaststand = 0;
  targetdata.attackparachute = 0;
  return targetdata;
}

function private function_dd9bac00c9444681(targetdata, var_2ed5030087deb90f) {
  self endon(#"death");
  turret_settarget(self, targetdata);
  thread function_aed128710452e6b1(function_93d9d997ab45c443(targetdata), "death_or_disconnect");

  if(isDefined(var_2ed5030087deb90f)) {
    thread function_aed128710452e6b1(self, var_2ed5030087deb90f);
  }

  self waittill(#"hash_e01ecd074d64222b");
  turret_cleartarget(self);
}

function private function_aed128710452e6b1(ent, notifymsg) {
  self endon(#"death");
  self endon(#"hash_e01ecd074d64222b");
  ent waittill(notifymsg);
  self notify(#"hash_e01ecd074d64222b");
}

function private function_880cc87a06ca99ae(params, additionalparams) {
  if(!isDefined(params.victim)) {
    return;
  }

  if(!isDefined(params.attacker)) {
    return;
  }

  if(!isDefined(additionalparams)) {
    return;
  }

  turretparent = additionalparams.turretparent;

  if(!isDefined(turretparent)) {
    return;
  }

  turretowner = turretparent.owner;

  if(!isDefined(turretowner)) {
    return;
  }

  if(turretowner != params.victim) {
    return;
  }

  attackerguid = params.attacker.guid;

  if(!isDefined(attackerguid)) {
    return;
  }

  if(!isDefined(turretparent.var_c1832d5edbcefa3c)) {
    return;
  }

  turretparent.var_c1832d5edbcefa3c[attackerguid] = params.deathtime;
}