/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\targetmarkergroups.gsc
*************************************************/

#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;

#namespace targetmarkergroups;

function init() {
  level.activetargetmarkergroups = [];
  callback::add(#"player_spawned", &targetmarkergroup_clearcacheonspawn);
  utility::registersharedfunc(#"game", #"targetmarkergroup_off", &targetmarkergroup_off);
  utility::registersharedfunc(#"game", #"targetmarkergroup_on", &targetmarkergroup_on);
  level.var_c861e51c1a474637 = throttle::throttle_initialize("target_markers");
}

function targetmarkergroup_on(markerwidgetname, showto, tomark, groupowner, friendlymarker, markonspawn, var_52abf1a1f858871c, var_1e1ecace3b3c2a63, var_ee7bc8b53cebd37e, var_def1ff63d8a13201) {
  if(level.activetargetmarkergroups.size >= 50) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(targetmarkergroup_getownedgroups(groupowner) >= 3) {
    assertmsg("<dev string:x92>");
    return;
  }

  newtargetmarkergroupid = createtargetmarkergroup(markerwidgetname, var_1e1ecace3b3c2a63, var_ee7bc8b53cebd37e);

  if(!isDefined(newtargetmarkergroupid)) {
    assertmsg("<dev string:x104>");
    return;
  } else if(targetmarkergroupexists(newtargetmarkergroupid)) {
    assertmsg("<dev string:x156>" + newtargetmarkergroupid + "<dev string:x1a1>");
    return;
  }

  level thread addtargetmarkergroup(newtargetmarkergroupid, showto, tomark, groupowner, friendlymarker, markonspawn, var_52abf1a1f858871c, var_def1ff63d8a13201);
  return newtargetmarkergroupid;
}

function targetmarkergroup_off(targetmarkergroupid) {
  if(!targetmarkergroupexists(targetmarkergroupid)) {
    assertmsg("<dev string:x1b2>" + targetmarkergroupid + "<dev string:x1e4>");
    return;
  }

  removetargetmarkergroup(targetmarkergroupid);
  deletetargetmarkergroup(targetmarkergroupid);
}

function function_3c0f8d85f1f71d58(ent) {
  var_63134849bd846199 = 0;

  foreach(markergroup in level.activetargetmarkergroups) {
    if(arraycontains(markergroup.showntoents, ent)) {
      var_63134849bd846199++;
    }
  }

  return var_63134849bd846199;
}

function function_68c6f44397ca287e(targetmarkergroupid, showto) {
  markergroup = gettargetmarkergroup(targetmarkergroupid);
  assert(isDefined(markergroup), "<dev string:x1e6>");

  if(isDefined(showto)) {
    if(isPlayer(showto)) {
      if(arraycontains(markergroup.showntoents, showto)) {
        return;
      }

      if(function_3c0f8d85f1f71d58(showto) >= 3) {
        assertmsg("<dev string:x22a>");
        return;
      }

      markergroup.showntoents[markergroup.showntoents.size] = showto;
      addclienttotargetmarkergroupmask(targetmarkergroupid, showto);
    }
  }
}

function function_309d1a496a746c5a(targetmarkergroupid, showto) {
  markergroup = gettargetmarkergroup(targetmarkergroupid);
  assert(isDefined(markergroup), "<dev string:x1e6>");
  assert(isDefined(showto), "<dev string:x2a5>");
  assert(isarray(showto), "<dev string:x2e6>");

  foreach(showtoent in showto) {
    if(isPlayer(showtoent)) {
      if(arraycontains(markergroup.showntoents, showtoent)) {
        continue;
      }

      if(function_3c0f8d85f1f71d58(showtoent) >= 3) {
        assertmsg("<dev string:x22a>");
        continue;
      }

      markergroup.showntoents[markergroup.showntoents.size] = showtoent;
      addclienttotargetmarkergroupmask(targetmarkergroupid, showtoent);
    }
  }
}

function function_499a37cdb452fb02(targetmarkergroupid, showto) {
  markergroup = gettargetmarkergroup(targetmarkergroupid);
  assert(isDefined(markergroup), "<dev string:x1e6>");

  if(isDefined(showto)) {
    if(isteam(showto)) {
      if(arraycontains(markergroup.showntoteams, showto)) {
        return;
      }

      teaments = level.teamdata[showto]["players"];

      foreach(player in teaments) {
        if(function_3c0f8d85f1f71d58(player) >= 3) {
          assertmsg("<dev string:x22a>");
          return;
        }
      }

      markergroup.showntoteams[markergroup.showntoteams.size] = showto;
      addteamtotargetmarkergroupmask(targetmarkergroupid, showto);
    }
  }
}

function function_e3a7c9dbe1fe699e(targetmarkergroupid, showto) {
  markergroup = gettargetmarkergroup(targetmarkergroupid);
  assert(isDefined(markergroup), "<dev string:x1e6>");
  assert(isDefined(showto), "<dev string:x338>");
  assert(isarray(showto), "<dev string:x37d>");

  foreach(showtoent in showto) {
    if(isteam(showtoent)) {
      if(arraycontains(markergroup.showntoteams, showtoent)) {
        continue;
      }

      teaments = level.teamdata[showtoent]["players"];

      foreach(player in teaments) {
        if(function_3c0f8d85f1f71d58(player) >= 3) {
          assertmsg("<dev string:x22a>");
          break;
        }
      }

      markergroup.showntoteams[markergroup.showntoteams.size] = showtoent;
      addteamtotargetmarkergroupmask(targetmarkergroupid, showtoent);
    }
  }
}

function function_c67dee3040fbef65(targetmarkergroupid, var_c77011cbf926deac) {
  markergroup = gettargetmarkergroup(targetmarkergroupid);
  assert(isDefined(markergroup), "<dev string:x1e6>");

  if(isDefined(var_c77011cbf926deac)) {
    if(isarray(var_c77011cbf926deac)) {
      foreach(remove in var_c77011cbf926deac) {
        if(isPlayer(remove)) {
          if(arraycontains(markergroup.showntoents, remove)) {
            markergroup.showntoents = arrayremove(markergroup.showntoents, remove);
            removeclientfromtargetmarkergroupmask(targetmarkergroupid, remove);
          }

          continue;
        }

        if(isteam(remove)) {
          if(arraycontains(markergroup.showntoteams, remove)) {
            markergroup.showntoteams = arrayremove(markergroup.showntoteams, remove);
            removeteamfromtargetmarkergroupmask(targetmarkergroupid, remove);
          }
        }
      }

      return;
    }

    if(isPlayer(var_c77011cbf926deac)) {
      if(arraycontains(markergroup.showntoents, var_c77011cbf926deac)) {
        markergroup.showntoents = arrayremove(markergroup.showntoents, var_c77011cbf926deac);
        removeclientfromtargetmarkergroupmask(targetmarkergroupid, var_c77011cbf926deac);
      }

      return;
    }

    if(isteam(var_c77011cbf926deac)) {
      if(arraycontains(markergroup.showntoteams, var_c77011cbf926deac)) {
        markergroup.showntoteams = arrayremove(markergroup.showntoteams, var_c77011cbf926deac);
        removeteamfromtargetmarkergroupmask(targetmarkergroupid, var_c77011cbf926deac);
      }
    }
  }
}

function addtargetmarkergroup(targetmarkergroupid, showto, tomark, groupowner, friendlymarker, markonspawn, var_52abf1a1f858871c, var_def1ff63d8a13201) {
  markergroup = spawnStruct();
  markergroup.markerid = targetmarkergroupid;
  markergroup.markerowner = groupowner;
  markergroup.friendlymarker = friendlymarker;
  markergroup.var_def1ff63d8a13201 = var_def1ff63d8a13201;
  markergroup.showntoents = [];
  markergroup.showntoteams = [];
  markergroup.markedents = [];
  markergroup.markedentsinqueue = [];
  level.activetargetmarkergroups[level.activetargetmarkergroups.size] = markergroup;
  level thread targetmarkergroup_handlemarkingfromqueue(targetmarkergroupid);

  if(isDefined(showto)) {
    if(isarray(showto)) {
      foreach(showtoent in showto) {
        if(function_3c0f8d85f1f71d58(showtoent) >= 3) {
          assertmsg("<dev string:x22a>");
          continue;
        }

        if(isPlayer(showtoent)) {
          markergroup.showntoents[markergroup.showntoents.size] = showtoent;
          addclienttotargetmarkergroupmask(targetmarkergroupid, showtoent);
          continue;
        }

        if(isteam(showtoent)) {
          markergroup.showntoteams[markergroup.showntoteams.size] = showtoent;
          addteamtotargetmarkergroupmask(targetmarkergroupid, showtoent);
        }
      }
    } else if(isPlayer(showto)) {
      markergroup.showntoents[markergroup.showntoents.size] = showto;
      addclienttotargetmarkergroupmask(targetmarkergroupid, showto);
    } else if(isteam(showto)) {
      markergroup.showntoteams[markergroup.showntoteams.size] = showto;
      addteamtotargetmarkergroupmask(targetmarkergroupid, showto);
    }
  }

  if(isDefined(tomark)) {
    if(isarray(tomark)) {
      foreach(enttomark in tomark) {
        targetmarkergroup_markentity(enttomark, targetmarkergroupid, var_52abf1a1f858871c);
      }
    } else {
      targetmarkergroup_markentity(tomark, targetmarkergroupid, var_52abf1a1f858871c);
    }
  }

  if(markonspawn) {
    level thread targetmarkergroup_watchmarkonspawn(targetmarkergroupid, var_52abf1a1f858871c);
  }

  if(var_52abf1a1f858871c) {
    level thread targetmarkergroup_watchfornoscopeoutlineperkset(targetmarkergroupid);
    level thread targetmarkergroup_watchfornoscopeoutlineperkunset(targetmarkergroupid);
  }
}

function function_1442b6529e65b4d8(targetmarkergroupid) {
  level endon(#"game_ended");
  level endon("removed_targetMarkerGroup_" + targetmarkergroupid);

  while(targetmarkergroupexists(targetmarkergroupid)) {
    markergroup = gettargetmarkergroup(targetmarkergroupid);

    if(markergroup.markedentsinqueue.size > 0) {
      entnum = undefined;

      foreach(ent in markergroup.markedents) {
        entnum = ent getentitynumber();

        if(isDefined(entnum)) {
          ent function_5a317628d8bea4c(markergroup);
          wait randomfloatrange(0.1, 0.2);
          break;
        }
      }
    }

    waitframe();
  }
}

function setnewowner(targetmarkergroupid, newowner) {
  tmg = gettargetmarkergroup(targetmarkergroupid);
  tmg.markerowner = newowner;
}

function removetargetmarkergroup(targetmarkergroupid) {
  grouptoremove = undefined;
  var_7e2b24254c706c92 = [];

  foreach(markergroup in level.activetargetmarkergroups) {
    if(markergroup.markerid == targetmarkergroupid) {
      grouptoremove = markergroup;
      continue;
    }

    var_7e2b24254c706c92[var_7e2b24254c706c92.size] = markergroup;
  }

  if(isDefined(grouptoremove)) {
    grouptoremove = undefined;
  }

  level.activetargetmarkergroups = var_7e2b24254c706c92;
  level notify("removed_targetMarkerGroup_" + targetmarkergroupid);
}

function targetmarkergroupexists(targetmarkergroupid) {
  groupexists = 0;

  if(!isDefined(targetmarkergroupid)) {
    assertmsg("<dev string:x3c4>");
    return groupexists;
  }

  foreach(markergroup in level.activetargetmarkergroups) {
    if(markergroup.markerid == targetmarkergroupid) {
      groupexists = 1;
      break;
    }
  }

  return groupexists;
}

function gettargetmarkergroup(targetmarkergroupid) {
  if(!isDefined(targetmarkergroupid)) {
    assertmsg("<dev string:x3fc>");
    return;
  }

  foreach(markergroup in level.activetargetmarkergroups) {
    if(markergroup.markerid == targetmarkergroupid) {
      return markergroup;
    }
  }
}

function targetmarkergroup_watchmarkonspawn(targetmarkergroupid, var_52abf1a1f858871c) {
  level endon(#"hash_7ab028711a912edc");
  level endon("removed_targetMarkerGroup_" + targetmarkergroupid);

  while(true) {
    level waittill(#"player_spawned", player);

    if(canbemarkedingroup(targetmarkergroupid, player)) {
      targetmarkergroup_markentity(player, targetmarkergroupid, var_52abf1a1f858871c);
    }
  }
}

function targetmarkergroup_watchfornoscopeoutlineperkunset(targetmarkergroupid) {
  level endon(#"hash_7ab028711a912edc");
  level endon("removed_targetMarkerGroup_" + targetmarkergroupid);

  while(true) {
    level waittill(#"hash_a717a6f2ce656476", player);

    if(canbemarkedingroup(targetmarkergroupid, player)) {
      targetmarkergroup_markentity(player, targetmarkergroupid);
    }
  }
}

function targetmarkergroup_watchfornoscopeoutlineperkset(targetmarkergroupid) {
  level endon(#"hash_7ab028711a912edc");
  level endon("removed_targetMarkerGroup_" + targetmarkergroupid);

  while(true) {
    level waittill(#"hash_cbcf60ecdeec27a9", player);

    if(canbemarkedingroup(targetmarkergroupid, player)) {
      targetmarkergroup_unmarkentity(player, targetmarkergroupid);
    }
  }
}

function private function_e319583b038dc9eb() {
  outxuid = undefined;

  if(isent(self)) {
    if(isPlayer(self) && !isbot(self)) {
      outxuid = self getxuid();
    } else if(isDefined(self.owner) && !isbot(self.owner) && isPlayer(self.owner)) {
      outxuid = self.owner getxuid();
    } else {
      outxuid = self getentitynumber();
    }
  }

  return outxuid;
}

function targetmarkergroup_markentity(ent, targetmarkergroupid, var_52abf1a1f858871c) {
  throttle::throttle_wait_in_queue(level.var_c861e51c1a474637, ent);

  if(isDefined(ent)) {
    ent thread function_9097e536aa102c66(ent, targetmarkergroupid, var_52abf1a1f858871c);
  }
}

function function_9097e536aa102c66(ent, targetmarkergroupid, var_52abf1a1f858871c) {
  self notify(#"hash_ec57e425a4dc2faf");
  self endon(#"hash_ec57e425a4dc2faf");
  ent endon(#"death");
  ent endon(#"disconnect");

  if(!ent val::get("show_targetmarker")) {
    return;
  }

  while(true) {
    if(self.var_b4300d21ff2d6a8e) {
      ent waittill(#"hash_bfad9621a40b949");
    }

    if(self.var_c19506b543ae5021) {
      ent waittill(#"hash_d9461c8b3a52ccb0");
    }

    if(!self.var_b4300d21ff2d6a8e && !self.var_c19506b543ae5021) {
      break;
    }
  }

  markergroup = gettargetmarkergroup(targetmarkergroupid);

  if(!isDefined(markergroup)) {
    return;
  }

  if(!isent(self)) {
    return;
  }

  entnum = ent getentitynumber();

  if(!isDefined(entnum)) {
    return;
  }

  if(markergroup.markedents.size >= 20) {
    ent targetmarkergroup_addtomarkingqueue(markergroup);

    foreach(var_185ed2f305d1db52 in markergroup.markedents) {
      if(isDefined(var_185ed2f305d1db52) && markergroup.markedents.size > 20) {
        targetmarkergroup_unmarkentity(var_185ed2f305d1db52, targetmarkergroupid);
        var_185ed2f305d1db52 targetmarkergroup_addtomarkingqueue(markergroup);
        continue;
      }

      if(markergroup.markedents.size <= 20) {
        break;
      }
    }

    return;
  }

  if(isPlayer(ent)) {
    if(ent.liveragdoll) {
      return;
    }

    if(var_52abf1a1f858871c) {
      markerowner = markergroup.markerowner;
      checkteam = isDefined(markergroup.friendlymarker);
      isfriendlymarker = istrue(markergroup.friendlymarker);

      if(checkteam) {
        if(!isfriendlymarker) {
          if(isDefined(ent.perks["specialty_noscopeoutline"])) {
            return;
          }
        }
      } else if(isDefined(ent.perks["specialty_noscopeoutline"])) {
        return;
      }
    }
  }

  if(!arraycontains(markergroup.markedents, ent) && markergroup.markedents.size < 20) {
    markergroup.markedents[entnum] = ent;
    targetmarkergroupaddentity(targetmarkergroupid, ent);

    if(isPlayer(ent)) {
      ent thread targetmarkergroup_removefromgroupaction("death", markergroup);
      ent thread targetmarkergroup_removefromgroupaction("disconnect", markergroup);
      ent thread targetmarkergroup_removefromgroupaction("joined_team", markergroup);
      ent thread targetmarkergroup_removefromgroupaction("enter_live_ragdoll", markergroup);
      return;
    }

    ent thread targetmarkergroup_removefromgroupaction("death", markergroup);
  }
}

function function_5a317628d8bea4c(markergroup) {
  xuid = function_e319583b038dc9eb();
  entnum = self getentitynumber();
  markergroup endon("ent_removed_" + xuid);
  level endon("removed_targetMarkerGroup_" + markergroup.markerid);
  targetmarkergroup_addtomarkingqueue(markergroup);
  targetmarkergroup_unmarkentity(self, markergroup.markerid, xuid, entnum);
}

function targetmarkergroup_removefromgroupaction(action, markergroup) {
  xuid = function_e319583b038dc9eb();
  entnum = self getentitynumber();
  markergroup endon("ent_removed_" + xuid);
  level endon("removed_targetMarkerGroup_" + markergroup.markerid);
  self waittill(action);
  targetmarkergroup_unmarkentity(self, markergroup.markerid, xuid, entnum);
}

function targetmarkergroup_addtomarkingqueue(markergroup) {
  if(isDefined(self) && !arraycontains(markergroup.markedentsinqueue, self) && markergroup.markedentsinqueue.size < 20) {
    markergroup.markedentsinqueue[markergroup.markedentsinqueue.size] = self;

    if(isPlayer(self)) {
      thread function_2ea9d4723d980f66("disconnect", markergroup);
      return;
    }

    thread function_2ea9d4723d980f66("death", markergroup);
  }
}

function function_2ea9d4723d980f66(removenotify, markergroup) {
  level endon(#"game_ended");
  level endon("removed_targetMarkerGroup_" + markergroup.markerid);
  self waittill(removenotify);
  targetmarkergroup_removefrommarkingqueue(markergroup);
}

function targetmarkergroup_removefrommarkingqueue(markergroup) {
  if(!isDefined(markergroup)) {
    assertmsg("<dev string:x431>");
    return;
  }

  newlist = [];

  if(isDefined(self)) {
    newlist = arrayremove(markergroup.markedentsinqueue, self);
  } else {
    newlist = function_5713d46873b29625(markergroup.markedentsinqueue);
  }

  markergroup.markedentsinqueue = newlist;
}

function targetmarkergroup_handlemarkingfromqueue(markergroupid) {
  level endon(#"game_ended");
  level endon("removed_targetMarkerGroup_" + markergroupid);

  while(targetmarkergroupexists(markergroupid)) {
    level waittill(#"hash_3193262612319ec9", var_2215a31c8d05b139);
    markergroup = gettargetmarkergroup(markergroupid);

    if(!isDefined(markergroup)) {
      assertmsg("<dev string:x479>");
      break;
    }

    if(var_2215a31c8d05b139 != markergroup) {
      continue;
    }

    if(markergroup.markedentsinqueue.size == 0) {
      continue;
    }

    enttoadd = undefined;

    if(isDefined(markergroup.markedentsinqueue[0])) {
      enttoadd = markergroup.markedentsinqueue[0];
    }

    enttoadd targetmarkergroup_removefrommarkingqueue(markergroup);
    targetmarkergroup_markentity(enttoadd, markergroupid);
  }
}

function targetmarkergroup_unmarkentity(ent, targetmarkergroupid, xuid = ent function_e319583b038dc9eb(), entnum) {
  markergroup = gettargetmarkergroup(targetmarkergroupid);

  if(isDefined(markergroup) && isDefined(markergroup.markedents)) {
    markergroup.markedents = function_8aefef093c3b18a3(markergroup.markedents, ent);

    if(isDefined(ent)) {
      targetmarkergroupremoveentity(targetmarkergroupid, ent);
    } else if(isDefined(entnum)) {
      function_f41ce08b9c18176d(targetmarkergroupid, entnum);
    }

    level notify(#"hash_3193262612319ec9", markergroup);
    markergroup notify("ent_removed_" + xuid);
  }
}

function function_fb26696556bb5e3d(targetmarkergroupid) {
  markergroup = gettargetmarkergroup(targetmarkergroupid);

  if(isDefined(markergroup) && isDefined(markergroup.markedents)) {
    foreach(ent in markergroup.markedents) {
      xuid = ent function_e319583b038dc9eb();
      entnum = ent getentitynumber();

      if(isnumber(entnum)) {
        function_f41ce08b9c18176d(targetmarkergroupid, entnum);
      } else if(isDefined(ent)) {
        targetmarkergroupremoveentity(targetmarkergroupid, ent);
      }

      level notify(#"hash_3193262612319ec9", markergroup);
      markergroup notify("ent_removed_" + xuid);
    }

    markergroup.markedents = [];
  }
}

function function_8aefef093c3b18a3(markedents, enttoremove) {
  newarray = [];

  foreach(entnumindex, ent in markedents) {
    if(!isDefined(ent)) {
      continue;
    }

    if(enttoremove == ent) {
      continue;
    }

    newarray[entnumindex] = ent;
  }

  return newarray;
}

function function_8057fbde5c4ad4d2(target, targetmarkergroupid) {
  entnum = target getentitynumber();
  markergroup = gettargetmarkergroup(targetmarkergroupid);
  return isDefined(markergroup) && isDefined(entnum) && isDefined(markergroup.markedents[entnum]);
}

function targetmarkergroup_getownedgroups(groupowner) {
  groupcount = 0;

  foreach(markergroup in level.activetargetmarkergroups) {
    if(markergroup.markerowner == groupowner) {
      groupcount++;
    }
  }

  return groupcount;
}

function targetmarkergroup_clearcacheonspawn(params) {
  self setclientomnvar("ui_clear_target_markers", gettime());
}

function isteam(showto) {
  if(showto == "spectator") {
    return true;
  }

  foreach(teamname in level.teamnamelist) {
    if(showto == teamname) {
      return true;
    }
  }

  return false;
}

function canbemarkedingroup(targetmarkergroupid, ent) {
  canbemarked = 0;
  markergroup = gettargetmarkergroup(targetmarkergroupid);
  markergroupowner = markergroup.markerowner;
  checkteam = istrue(level.teambased);
  isfriendlymarker = istrue(markergroup.friendlymarker);

  if(!isDefined(markergroupowner)) {
    return canbemarked;
  }

  if(isfriendlymarker && markergroup.var_def1ff63d8a13201 && ent != markergroupowner) {
    return 0;
  }

  if(checkteam) {
    if(isfriendlymarker) {
      if(ent.team == markergroupowner.team) {
        canbemarked = 1;
      }
    } else if(ent.team != markergroupowner.team) {
      canbemarked = 1;
    }
  } else if(isfriendlymarker) {
    if(ent == markergroupowner) {
      canbemarked = 1;
    }
  } else if(ent != markergroupowner) {
    canbemarked = 1;
  }

  return canbemarked;
}