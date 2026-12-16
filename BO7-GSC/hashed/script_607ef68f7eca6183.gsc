/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_607ef68f7eca6183.gsc
**********************************************/

#using script_56e2519a4d33f9a2;
#using script_734dce84c468439b;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_2be4972bbff8c613;

function setkillcamkilledbyitemomnvars(type, itemid) {
  self setclientomnvar("ui_killcam_killedby_item_type", type);
  self setclientomnvar("ui_killcam_killedby_item_id", itemid);
}

function function_faad689abc10239e(masteryprogress, var_f43d4278b9b77a9d) {
  self setclientomnvar("ui_killcam_killedby_progress", masteryprogress);
  self setclientomnvar("ui_killcam_killedby_isdiamond", var_f43d4278b9b77a9d);
}

function function_a2554b36d79edd49() {
  self setclientomnvar("ui_killcam_killedby_progress", 0);
  self setclientomnvar("ui_killcam_killedby_isdiamond", 0);
}

function clearlootweaponomnvars() {
  self setclientomnvar("ui_killcam_killedby_loot_variant_id", -1);
  self setclientomnvar("ui_killcam_killedby_weapon_rarity", -1);
}

function clearkillcamattachmentomnvars() {
  for(attachindex = 0; attachindex < 9; attachindex++) {
    self setclientomnvar("ui_killcam_killedby_attachment" + attachindex + 1, -1);
  }
}

function function_9740a1c0ad1f3945(rootweaponname, objweapon) {
  if(rootweaponname != "iw8_knife") {
    attachments = getweaponattachments(objweapon);
    defaultattachments = [];

    if(!isDefined(attachments)) {
      attachments = [];
    } else {
      defaultattachments = getweapondefaultattachments(objweapon);
    }

    visibleattachments = 0;

    foreach(fullattachment in attachments) {
      if(arraycontains(defaultattachments, fullattachment)) {
        continue;
      }

      attachmentdata = function_333a08591af6b59(objweapon, fullattachment);

      if(attachmentdata) {
        var_4ac84104531b60f7 = getscriptbundle(attachmentdata);

        if(weapon::attachmentisselectablerootname(rootweaponname, fullattachment) && var_4ac84104531b60f7.category) {
          if(visibleattachments >= 9) {
            if(getdvarint(@ "hash_acc60eefe697543f", 0) == 0) {
              assertmsg("<dev string:x24>" + getcompleteweaponname(objweapon));
            }

            break;
          }

          attachmentlootid = level.weaponattachments[fullattachment];

          if(isDefined(attachmentlootid)) {
            self setclientomnvar("ui_killcam_killedby_attachment" + visibleattachments + 1, attachmentlootid);
            visibleattachments++;
          }
        }
      }
    }

    for(attachindex = visibleattachments; attachindex < 9; attachindex++) {
      self setclientomnvar("ui_killcam_killedby_attachment" + attachindex + 1, -1);
    }
  }
}

function setkillcamuitimer(killcamlengthsec) {
  self setclientomnvar("ui_killcam_end_milliseconds", int(killcamlengthsec * 1000) + gettime());
}

function setkillcamkillstreaktypeomnvars(objweapon) {
  killstreakindex = killstreak_utility::getkillstreakindex(level.killstreakweaponmap[objweapon.basename]);

  if(isDefined(self.scorestreakvariantattackerinfo)) {
    killstreakindex = self.scorestreakvariantattackerinfo.id;
    killstreakrarity = self.scorestreakvariantattackerinfo.rarity;
    self setclientomnvar("ui_killcam_killedby_item_type", 1);
    self setclientomnvar("ui_killcam_killedby_loot_variant_id", killstreakindex);
    self setclientomnvar("ui_killcam_killedby_weapon_rarity", killstreakrarity - 1);
  } else {
    setkillcamkilledbyitemomnvars(1, killstreakindex);
    clearlootweaponomnvars();
  }

  clearkillcamattachmentomnvars();
}

function function_ba84a9360f330de9(objweapon) {
  var_b2456c0003969c32 = 0;

  switch (objweapon.basenamehash) {
    case % "airdrop_escort_turret_ballistics_mp":
    case % "chopper_support_turret_mp":
    case % "hover_jet_turret_mp":
    case % "hover_jet_turret_ballistics_mp":
    case % "airdrop_escort_turret_mp":
      var_b2456c0003969c32 = 1;
      break;
  }

  return var_b2456c0003969c32;
}

function function_2b22128f01edca04(weaponname, functionpointer) {
  if(!isDefined(level.var_434562e911536bba)) {
    level.var_434562e911536bba = [];
  }

  level.var_434562e911536bba[weaponname] = functionpointer;
}

function function_739f75dbc29564c4(weaponname) {
  return level.var_434562e911536bba[weaponname];
}

function trimkillcamtime(inflictoragentinfo, attacker, camtime, postdelay, predelay, maxtime, attackerlastspawntime) {
  killcamlength = camtime + postdelay;

  if(killcamlength > maxtime) {
    if(maxtime < 2) {
      return;
    }

    if(maxtime - camtime >= 1) {
      postdelay = maxtime - camtime;
    } else {
      postdelay = 1;
      camtime = maxtime - 1;
    }

    killcamlength = camtime + postdelay;
  }

  killcamoffset = camtime + predelay;
  currenttime = gettime();
  lastattackerspawntime = currenttime;

  if(isDefined(inflictoragentinfo) && isDefined(inflictoragentinfo.lastspawntime)) {
    lastattackerspawntime = inflictoragentinfo.lastspawntime;
  } else {
    if(isDefined(attackerlastspawntime)) {
      lastattackerspawntime = attackerlastspawntime;
    } else if(isDefined(attacker.lastspawntime)) {
      lastattackerspawntime = attacker.lastspawntime;
    }

    if(isDefined(attacker.deathtime)) {
      if(currenttime - attacker.deathtime < postdelay * 1000) {
        postdelay = 1;
        postdelay -= level.framedurationseconds;
        killcamlength = camtime + postdelay;
      }
    }
  }

  if(isDefined(lastattackerspawntime)) {
    alivetime = (currenttime - lastattackerspawntime) / 1000;
  } else {
    alivetime = currenttime - 10000;
  }

  if(killcamoffset > alivetime && alivetime > predelay) {
    var_c39e13b4dbb919ee = alivetime - predelay;

    if(camtime > var_c39e13b4dbb919ee) {
      camtime = var_c39e13b4dbb919ee;
      killcamlength = camtime + postdelay;
      killcamoffset = camtime + predelay;
    }
  }

  result = spawnStruct();
  result.camtime = camtime;
  result.postdelay = postdelay;
  result.killcamlength = killcamlength;
  result.killcamoffset = killcamoffset;
  return result;
}

function function_520f48ae7cc39a2d() {
  wait 0.1;
  self stoplocalsound(level.var_4c05236cc4daf4b1);
}

function setcinematiccamerastyle(camerastyle, var_4819967de29114c8, var_398d04049d711d25) {
  self setclientomnvar("cam_scene_name", camerastyle);
  self setclientomnvar("cam_scene_lead", var_4819967de29114c8);
  self setclientomnvar("cam_scene_support", var_398d04049d711d25);
}

function clearkillcamkilledbyitemomnvars() {
  self setclientomnvar("ui_killcam_killedby_item_type", -1);
  self setclientomnvar("ui_killcam_killedby_item_id", -1);
}

function function_f927db33929b39fc() {
  self setclientomnvar("ui_killstreak_controls", 0);
  self setclientomnvar("ui_using_killstreak_remote", 0);
  self setclientomnvar("ui_killstreak_index", 0);
}

function clearkillcamomnvars() {
  clearkillcamkilledbyitemomnvars();
  self setclientomnvar("ui_killcam_end_milliseconds", 0);
  self setclientomnvar("ui_killcam_killedby_id", -1);
  self setclientomnvar("ui_killcam_victim_id", -1);
  self setclientomnvar("ui_killcam_killedby_loot_variant_id", -1);
  self setclientomnvar("ui_killcam_killedby_weapon_rarity", -1);
  clearkillcamattachmentomnvars();
  function_f927db33929b39fc();

  for(perkindex = 0; perkindex < 6; perkindex++) {
    self setclientomnvar("ui_killcam_killedby_perk" + perkindex, "none");
  }
}

function beginarchiveplayback(var_a7446692f5fc38c2, rewindtime, playbackduration, psoffsettime) {
  player_utility::updatesessionstate("spectator");
  self.spectatekillcam = 1;
  self.forcespectatorclient = var_a7446692f5fc38c2;
  self.killcamentity = -1;
  self.archivetime = rewindtime;
  self.killcamlength = playbackduration;
  self.psoffsettime = psoffsettime ?? 0;
  self allowspectateteam("freelook", 1);
  self allowspectateteam("none", 1);

  foreach(teamname in level.teamnamelist) {
    self allowspectateteam(teamname, 1);
  }
}

function setkillcamerastyle(einflictor, inflictoragentinfo, attackernum, evictim, killcamentityindex, killcaminfo, objweapon) {
  killcaminfo.camerastyle = "unknown";

  if(isDefined(inflictoragentinfo) && isDefined(inflictoragentinfo.agent_type)) {
    setcinematiccamerastyle("killcam_agent", einflictor getentitynumber(), evictim getentitynumber());
    killcaminfo.camerastyle = "killcam_agent";
    return true;
  } else if(isDefined(einflictor) && einflictor.var_70dc877886369033) {
    if(getdvarint(@ "hash_1a5e4af153d0e5bb", 1) == 0) {
      setcinematiccamerastyle("killcam_racecar", einflictor.var_53dd64fa8ee11de2 getentitynumber(), evictim getentitynumber());
      killcaminfo.camerastyle = "killcam_racecar";
      return true;
    }
  } else if(isDefined(objweapon.basenamehash)) {
    if(objweapon.basenamehash == % "manual_turret_mp" || objweapon.basenamehash == % "manual_turret_jup_mp") {
      return true;
    }
  } else if(killcamentityindex > 0) {
    setcinematiccamerastyle("unknown", -1, -1);
    return false;
  } else {
    setcinematiccamerastyle("unknown", -1, -1);
    return false;
  }

  return false;
}

function setkillcamentity(killcamentityindex, killcamoffset, starttime, killcamlookatentityindex, killcamentstickstolookatent, var_c9f36c9b6da231a2) {
  self endon(#"disconnect");
  self endon(#"killcam_ended");
  killcamtime = gettime() - killcamoffset * 1000;

  if(starttime > killcamtime) {
    waitframe();
    killcamoffset = self.archivetime;
    killcamtime = gettime() - killcamoffset * 1000;

    if(starttime > killcamtime) {
      wait(starttime - killcamtime) / 1000;
    }
  }

  self.killcamentity = killcamentityindex;

  if(isDefined(killcamlookatentityindex)) {
    self.killcamentitylookat = killcamlookatentityindex;
  }

  if(isDefined(killcamentstickstolookatent)) {
    self setkillcamentstickstolookatent(killcamentstickstolookatent);
  }

  if(isDefined(var_c9f36c9b6da231a2)) {
    self function_e277518068267b6c(var_c9f36c9b6da231a2);
  }
}

function checkkillcamtruncation(killcamoffset) {
  if(!isDefined(killcamoffset)) {
    return;
  }

  assert(self.archivetime <= killcamoffset + 0.0001, "<dev string:x59>" + self.archivetime + "<dev string:x67>" + killcamoffset);

  if(self.archivetime + 0.015 < killcamoffset) {
    var_4def2e6b544115de = killcamoffset - self.archivetime;

    if(game["truncated_killcams"] < 32) {
      println("<dev string:x86>" + game["<dev string:xb4>"]);
      game["truncated_killcams"]++;
    }

    println("<dev string:xc7>" + var_4def2e6b544115de + "<dev string:xee>");

    if(getdvarint(@ "hash_d82edd92078136c7", 0) == 1) {
      assertmsg("<dev string:x12a>" + var_4def2e6b544115de + "<dev string:x144>");
    }

    if(getdvarint(@ "hash_ab82f2876dcac200", 0)) {
      logstring("[KILLCAM DEBUG] [" + (self ? self.name : "undefined") + "] " + "killcam - Truncated killcam - " + killcamoffset - self.archivetime);
    }

    self dlog_recordplayerevent("dlog_event_killcam_truncated", ["archive_requested", int(killcamoffset / level.framedurationseconds), "archive_available", int((self.archivetime ?? 0) / level.framedurationseconds), "game_time", gettime() / (1000 ?? 0), "map_name", level.mapname ?? "", "playlist_name", getplaylistname() ?? "", "playlist_id", getplaylistid() ?? 0, "br_circle_index", level.br_circle.circleindex ?? 0, "alive_player_count", level.var_fc71e82557e9a9c2 ?? 0]);
  }
}

function dokillcamslowmo(camtime, isfinalkillcam) {
  self endon(#"disconnect");
  self endon(#"killcam_ended");

  if(isDefined(level.doingkillcamslowmo)) {
    return;
  }

  level.doingkillcamslowmo = 1;
  accumtime = 0;
  var_94e6bc93ed828d48 = camtime;

  if(var_94e6bc93ed828d48 > 1) {
    var_94e6bc93ed828d48 = 1;
    accumtime += 1;
    wait camtime - accumtime;
  }

  if(!isDefined(level.killcam_timescalefactor)) {
    soundsettimescalefactorfromtable("killcam");
    level.killcam_timescalefactor = 1;
  }

  if(isfinalkillcam) {
    self playlocalsound("uin_finalkillcam_slowmo_enter");
  }

  level.doingkillcamslowmo = 1;
  callback::callback(#"hash_2b0737f47cfada7e");
  setslowmotion(1, 0.25, var_94e6bc93ed828d48);
  wait var_94e6bc93ed828d48 + 0.5;

  if(isfinalkillcam && isDefined(self)) {
    self playlocalsound("uin_finalkillcam_slowmo_exit");
  }

  setslowmotion(0.25, 1, 1);
  level.doingkillcamslowmo = undefined;
}

function endkillcamifnothingtoshow() {
  self endon(#"disconnect");
  self endon(#"killcam_ended");

  while(true) {
    if(self.archivetime <= 0) {
      break;
    }

    waitframe();
  }

  player_utility::printspawnmessage("killcam::endKillcamIfNothingToShow() Killcam SKIPPED");
  self notify(#"abort_killcam");

  if(getdvarint(@ "hash_ab82f2876dcac200", 0)) {
    logstring("[KILLCAM DEBUG] [" + (self ? self.name : "undefined") + "] " + "endKillcamIfNothingToShow - abort_killcam");
  }
}

function waittillkillcamover() {
  self endon(#"abort_killcam");
  player_utility::printspawnmessage("killcam::waittillKillcamOver() START");
  waittime = self.killcamlength - level.frameduration / 1000;

  if(waittime > 0) {
    wait waittime;
  }

  player_utility::printspawnmessage("killcam::waittillKillcamOver() COMPLETE");
}

function function_f1bdd64504937120() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"spawned");

  if(level.killcam) {
    while(!isDefined(self.var_193ef53f6ce54cf2)) {
      waitframe();
    }

    if(level.killcam && self.killcam) {
      utility::waittill_any("killcam_ended", "killcam_canceled", "abort_killcam");
    }
  }
}