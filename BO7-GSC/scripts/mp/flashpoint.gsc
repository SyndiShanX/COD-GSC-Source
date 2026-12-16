/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\flashpoint.gsc
**************************************/

#using scripts\common\utility;
#using scripts\mp\gameobjects;
#using scripts\mp\objidpoolmanager;

#namespace flashpoint;

function init() {
  level._effect["flashpoint_kill_s2"] = loadfxasset("vfx_iw8_mp_flashpoint_fp_gunfight_s2");
  level._effect["flashpoint_pulse_friendly"] = loadfxasset("vfx_iw8_mp_flashpoint_fp_pulse_friendly");
  level._effect["flashpoint_pulse_squad"] = loadfxasset("vfx_iw8_mp_flashpoint_fp_pulse_squad");
  level._effect["flashpoint_pulse_enemy"] = loadfxasset("vfx_iw8_mp_flashpoint_fp_pulse_enemy");
  var_e8c3ccf63785f436 = getdvarint(@ "scr_flashpoint_toggle", 0);
  level.flashpoint_objectives = getdvarint(@ "scr_flashpoint_objectives", 0) == 1;
  level.iconflashpointfriendly = "icon_swords_friendly";
  level.iconflashpointenemy = "icon_swords_enemy";
  level.iconflashpointcontested = "icon_swords_contested";
  level.iconflashpointneutral = "icon_swords_neutral";
  level.flashpoint_struct = spawnStruct();
  level.flashpoint_struct.flashpoints = [];
  level.flashpointdebugactive = getdvarint(@ "scr_flashpointdebugactive", 0);

  if(level.flashpoint_usebigmapsettings) {
    level.flashpointmindist = 16777216;
  } else {
    level.flashpointmindist = 4194304;
  }

  if(0 || var_e8c3ccf63785f436 == 1) {
    thread flashpoint_systemthink();
    level.flashpointactive = 1;

    setdevdvar(@ "scr_flashpoint_toggle", 1);
  } else {
    setdevdvar(@ "scr_flashpoint_toggle", 0);

    level.flashpointactive = 0;
  }

  thread flashpoint_systemtoggle();

  if(level.flashpointdebugactive) {
    function_c73d0c9b27bf4f3();
  }
}

function flashpoint_systemtoggle() {
  while(true) {
    if(getdvarint(@ "scr_flashpoint_toggle", 0) != 0) {
      if(level.flashpoint_objectives) {
        thread flashpoint_systemthink();
      }

      level.flashpointactive = 1;

      foreach(player in level.players) {
        if(!isDefined(player.flashpoint_trackingevents)) {
          flashpoint_trackplayerevents(player);
        }
      }
    } else if(level.flashpointactive) {
      level notify(#"hash_e0c1cc7dbe8a5f38");
      level.flashpointactive = 0;

      if(level.flashpoint_objectives) {
        foreach(flashpoint in level.flashpoint_struct.flashpoints) {
          flashpoint_shutdown(flashpoint);
        }
      }
    }

    wait 1;
  }
}

function flashpoint_systemthink() {
  level endon(#"hash_e0c1cc7dbe8a5f38");

  while(true) {
    foreach(flashpoint in level.flashpoint_struct.flashpoints) {
      timenow = gettime();

      if(timenow - flashpoint.lasteventtime > 12500) {
        flashpoint_shutdown(flashpoint);
        continue;
      }

      if(isDefined(flashpoint.objective) && timenow - flashpoint.lasteventtime >= 7500 && !flashpoint.endingsoon) {
        flashpoint_endingsoon(flashpoint);
      }

      keys = getarraykeys(flashpoint.events);

      foreach(key in keys) {
        if(timenow - key > 12500) {
          flashpoint.events[key] = undefined;
        }
      }
    }

    foreach(player in level.players) {
      if(!isDefined(player.flashpoint_trackingevents)) {
        thread flashpoint_trackplayerevents(player);
      }
    }

    wait 1;
  }
}

function flashpoint_processnewevent(attacker, victim, time, eventtype) {
  if(!level.flashpointactive) {
    return;
  }

  var_f5a0680521efe56c = (0, 0, 0);

  if(false) {
    var_f5a0680521efe56c = (randomfloatrange(-1000, 1000), randomfloatrange(-1000, 1000), 0);
  }

  if(eventtype == "gunfire") {
    origin = attacker.origin + (0, 0, 32);

    if(false) {
      origin += var_f5a0680521efe56c;
    }

    thread playvfx(origin, "flashpoint_kill_s2");
    return;
  }

  origin = (0, 0, 0);

  if(level.flashpoint_objectives) {
    origin = vectorlerp(attacker.origin + (0, 0, 48), victim.origin + (0, 0, 48), 0.25);
  } else {
    origin = victim.origin + (0, 0, 48);
  }

  if(false) {
    origin += var_f5a0680521efe56c;
  }

  if(level.flashpoint_objectives) {
    var_1ccb1c171b6705fc = sortbydistance(level.flashpoint_struct.flashpoints, origin);

    foreach(flashpoint in var_1ccb1c171b6705fc) {
      if(distancesquared(flashpoint.curorigin, origin) < level.flashpointmindist) {
        flashpoint_updatepoint(flashpoint, origin, time, eventtype);
        return;
      }
    }

    if(level.flashpoint_struct.flashpoints.size >= 2) {
      flashpoint_clearoldestpoint();
    }

    flashpoint_createnew(origin, time, eventtype);
  }

  thread playvfx(origin, "flashpoint_kill_s2");
}

function flashpoint_createnew(origin, time, eventtype) {
  flashpoint = spawnStruct();
  flashpoint.curorigin = origin;
  flashpoint.lasteventtime = time;
  flashpoint.team = "";
  flashpoint_addeventtoqueue(flashpoint, time, eventtype);
  level.flashpoint_struct.flashpoints[level.flashpoint_struct.flashpoints.size] = flashpoint;
}

function flashpoint_createmarker(flashpoint) {
  flashpoint.objective = gameobjects::createobjidobject(flashpoint.curorigin, "neutral", (0, 0, 0), undefined, "any");
  objidpoolmanager::objective_set_play_intro(flashpoint.objective.objidnum, 0);
  flashpoint.objective.lockupdatingicons = 0;
  objidpoolmanager::update_objective_icon(flashpoint.objective.objidnum, level.iconflashpointneutral);
  objidpoolmanager::update_objective_setbackground(flashpoint.objective.objidnum, 2);
  flashpoint.objective.lockupdatingicons = 1;
}

function flashpoint_updatepoint(flashpoint, var_2de9efacc7e92090, time, eventtype) {
  flashpoint notify(#"hash_90d6639d49e3657e");
  flashpoint endon(#"hash_90d6639d49e3657e");
  level endon(#"hash_e0c1cc7dbe8a5f38");

  if(!isDefined(flashpoint.objective) && flashpoint.events.size >= 5) {
    flashpoint_createmarker(flashpoint);
  }

  flashpoint.endingsoon = 0;
  flashpoint.lasteventtime = gettime();

  if(isDefined(flashpoint.objective) && level.flashpoint_objectives) {
    objidpoolmanager::objective_set_pulsate(flashpoint.objective.objidnum, 0);
  } else {
    flashpoint.curorigin = vectorlerp(flashpoint.curorigin, var_2de9efacc7e92090, 0.75);
  }

  thread playvfx(var_2de9efacc7e92090, "flashpoint_kill_s2");
  flashpoint_addeventtoqueue(flashpoint, time, eventtype);
}

function flashpoint_addeventtoqueue(flashpoint, time, eventtype) {
  if(!isDefined(flashpoint.events)) {
    flashpoint.events = [];
  }

  flashpoint.events[time] = eventtype;

  if(flashpoint.events.size > 8) {
    var_18f9818fd4ea46ec = [];
    i = 0;

    foreach(index, event in flashpoint.events) {
      if(i > flashpoint.events.size - 8) {
        var_18f9818fd4ea46ec[index] = event;
      }

      i++;
    }

    flashpoint.events = var_18f9818fd4ea46ec;
  }
}

function flashpoint_shutdown(flashpoint) {
  flashpoint notify(#"hash_90d6639d49e3657e");

  if(isDefined(flashpoint.objective) && level.flashpoint_objectives) {
    flashpoint.objective gameobjects::setvisibleteam("none");
    flashpoint.objective gameobjects::releaseid();
    flashpoint.objective.visibleteam = "none";
    flashpoint.objective = undefined;
  }

  level.flashpoint_struct.flashpoints = arrayremove(level.flashpoint_struct.flashpoints, flashpoint);
}

function flashpoint_endingsoon(flashpoint) {
  flashpoint.endingsoon = 1;

  if(level.flashpoint_objectives) {
    objidpoolmanager::objective_set_pulsate(flashpoint.objective.objidnum, 1);
  }
}

function flashpoint_checkforownerupdate(flashpoint) {
  axiskills = 0;
  allieskills = 0;

  switchstring = "<dev string:x24>";
  startingowner = flashpoint.team;

  foreach(event in flashpoint.events) {
    if(event == "kill_by_axis") {
      axiskills++;
      continue;
    }

    if(event == "kill_by_allies") {
      allieskills++;
    }
  }

  if((axiskills - 1 > allieskills || allieskills == 0) && flashpoint.team != "axis" && axiskills != 0) {
    if(level.flashpoint_objectives) {
      objidpoolmanager::update_objective_ownerteam(flashpoint.objidnum, "axis");
      objidpoolmanager::update_objective_sethot(flashpoint.objidnum, 0);
    }

    flashpoint.team = "axis";

    switchstring = "<dev string:x2e>";
  } else if((allieskills - 1 > axiskills || axiskills == 0) && flashpoint.team != "allies" && allieskills != 0) {
    if(level.flashpoint_objectives) {
      objidpoolmanager::update_objective_ownerteam(flashpoint.objidnum, "allies");
      objidpoolmanager::update_objective_sethot(flashpoint.objidnum, 0);
    }

    flashpoint.team = "allies";

    switchstring = "<dev string:x43>";
  } else if(flashpoint.team != "neutral" && allieskills != 0 && axiskills != 0) {
    if(level.flashpoint_objectives) {
      objidpoolmanager::update_objective_ownerteam(flashpoint.objidnum, undefined);
      objidpoolmanager::update_objective_sethot(flashpoint.objidnum, 1);
    }

    flashpoint.team = "neutral";

    switchstring = "<dev string:x5a>";
  }

  if(false) {
    println("<dev string:x6e>");
    println("<dev string:x95>");
    println("<dev string:xb0>" + startingowner);
    println("<dev string:xc0>" + switchstring);
    println("<dev string:xcb>" + axiskills);
    println("<dev string:xda>" + allieskills);
    println("<dev string:x6e>");
  }
}

function flashpoint_clearoldestpoint() {
  oldestpoint = undefined;

  foreach(flashpoint in level.flashpoint_struct.flashpoints) {
    if(!isDefined(oldestpoint)) {
      oldestpoint = flashpoint;
      continue;
    }

    if(flashpoint.lasteventtime > oldestpoint.lasteventtime) {
      oldestpoint = flashpoint;
    }
  }

  if(false) {
    println("<dev string:xeb>");
    println("<dev string:x11e>");
    println("<dev string:xeb>");
  }

  flashpoint_shutdown(oldestpoint);
}

function function_c73d0c9b27bf4f3() {
  while(true) {
    if(level.flashpointdebugactive == 1) {
      origin = (randomfloatrange(0, 7000), randomfloatrange(0, 7000), randomfloatrange(100, 500));
      thread playvfx(origin, "<dev string:x14f>");

      for(i = 0; i < 10; i++) {
        thread playvfx((47318 + randomfloatrange(-1024, 1024), -10783 + randomfloatrange(-1024, 1024), 160 + randomfloatrange(-100, 100)), "<dev string:x14f>");
        wait randomfloatrange(0.01, 0.05);
      }
    } else if(level.flashpointdebugactive == 2) {
      thread playvfx((7000, 7000, 100), "<dev string:x14f>");
      thread playvfx((-7000, 7000, 100), "<dev string:x14f>");
      thread playvfx((7000, -7000, 100), "<dev string:x14f>");
      thread playvfx((-7000, -7000, 100), "<dev string:x14f>");
    }

    origin = (0, 0, 100);
    thread playvfx(origin, "<dev string:x14f>");
    waittime = 1.1;
    wait waittime;
  }
}

function playvfx(origin, effect) {
  playFX(utility::getfx(effect), origin);
}

function flashpoint_trackplayerevents(player) {
  player endon(#"disconnect");
  level endon(#"hash_e0c1cc7dbe8a5f38");
  player.flashpoint_trackingevents = 1;

  while(true) {
    player waittill(#"begin_firing");
    wait 1;
    flashpoint_processnewevent(player, undefined, gettime(), "gunfire");
    wait 0.25;
  }
}

function flashpoint_spawnselectionvfx() {
  self endon(#"disconnect");
  self notify(#"hash_ae1e6bae6e73d06d");
  self endon(#"hash_ae1e6bae6e73d06d");

  while(self.inspawnselection) {
    foreach(player in level.players) {
      if(!isalive(player)) {
        continue;
      }

      if(self.team != player.team) {
        if(level.spawnselectionshowenemy) {
          playfxontagforclients(level._effect["flashpoint_pulse_enemy"], player, "tag_eye", self);
        }

        continue;
      }

      if(level.spawnselectionshowfriendly) {
        if(self.sessionsquadid == player.sessionsquadid) {
          playfxontagforclients(level._effect["flashpoint_pulse_squad"], player, "tag_eye", self);
          continue;
        }

        playfxontagforclients(level._effect["flashpoint_pulse_friendly"], player, "tag_eye", self);
      }
    }

    wait 1.1;
  }
}