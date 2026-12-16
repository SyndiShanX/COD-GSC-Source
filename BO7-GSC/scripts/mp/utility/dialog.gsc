/*****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\dialog.gsc
*****************************************/

#using scripts\mp\utility\dialog_utility.gsc;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\mp\operator;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\teams;

#namespace dialog;

function leaderdialog(dialog, team, group, excludelist, location, time) {
  assert(isDefined(level.players));

  if(!dialog_utility::function_43fdffbf2a27712c(dialog, team)) {
    println("<dev string:x24>" + getxhashsourcename(dialog) + "<dev string:x2c>");
    return;
  }

  if(level.teambased && !isDefined(team)) {
    return;
  }

  players = level.players;

  if(isDefined(team)) {
    players = teams::getteamdata(team, "players");
  }

  for(i = 0; i < players.size; i++) {
    player = players[i];

    if(isDefined(excludelist) && arraycontains(excludelist, player)) {
      continue;
    }

    if(player issplitscreenplayer() && !player issplitscreenplayerprimary()) {
      continue;
    }

    if(isDefined(level.var_20a88e26990ef70a) && arraycontains(level.var_20a88e26990ef70a, dialog)) {
      continue;
    }

    player leaderdialogonplayer_internal(dialog, group, undefined, location, time);
  }
}

function initstatusdialog() {
  foreach(entry in level.teamnamelist) {
    level.lastteamstatustime[entry][""] = 0;
  }
}

function function_d030b7dd67fd809f() {
  level callback::add(#"hash_1c82c96d0d334fcc", &function_b4a52fbc75585cc0);

  if(game[#"hash_b6cddb3c34ceda35"] == #"completed") {
    return;
  }

  game[#"hash_b6cddb3c34ceda35"] = #"started";

  if(!isDefined(var_65bc1b8a476302f5)) {
    var_65bc1b8a476302f5 = [];
  }

  if(isDefined(level.gametypebundle.announceroverrides[#"all"])) {
    var_80dd0077bf0b8b62 = getscriptbundle(level.gametypebundle.announceroverrides[#"all"].var_bf4ba82d34d86717);

    if(isDefined(var_80dd0077bf0b8b62)) {
      var_65bc1b8a476302f5 = function_25a6831ffb8fbe83(var_80dd0077bf0b8b62, undefined, var_65bc1b8a476302f5);
    }
  }

  teamnamelist = utility::callsharedfunc(#"game", #"hash_76ca91c8e20f1b72") ?? level.teamnamelist;

  foreach(team in teamnamelist) {
    if(!isDefined(game["dialog"][team])) {
      game["dialog"][team] = [];
    }

    var_7ed4390c967a86cf = getxhash(team);

    if(isDefined(level.gametypebundle.announceroverrides[var_7ed4390c967a86cf])) {
      var_80dd0077bf0b8b62 = getscriptbundle(level.gametypebundle.announceroverrides[var_7ed4390c967a86cf].var_bf4ba82d34d86717);

      if(isDefined(var_80dd0077bf0b8b62)) {
        var_65bc1b8a476302f5 = function_25a6831ffb8fbe83(var_80dd0077bf0b8b62, team, var_65bc1b8a476302f5);
      }
    }

    var_688af39f8b7e1d0c = teams::function_1f6fdae0bcdd5de1(team);

    if(isDefined(var_688af39f8b7e1d0c)) {
      var_65bc1b8a476302f5 = function_25a6831ffb8fbe83(var_688af39f8b7e1d0c, team, var_65bc1b8a476302f5);
    }
  }

  level.var_6149c575df2880e6 = undefined;
  game[#"hash_b6cddb3c34ceda35"] = #"completed";
}

function function_b4a52fbc75585cc0(params) {
  assert(isDefined(self.operatorcustomization));
  dialogset = self.operatorcustomization.dialogset;

  if(dialogset != #"" && !isDefined(game["dialog"][dialogset])) {
    if(!isDefined(game["dialog"][dialogset])) {
      game["dialog"][dialogset] = [];
    }

    var_7a5e5b9c59ed8562 = operator::function_82d89269854f2e0f(self.operatorcustomization.operatorref);

    if(isDefined(var_7a5e5b9c59ed8562)) {
      function_25a6831ffb8fbe83(var_7a5e5b9c59ed8562, dialogset);
    }
  }
}

function function_25a6831ffb8fbe83(bundle, dialogset, var_65bc1b8a476302f5 = []) {
  if(isDefined(level.gametypebundle.var_a4810c65f79ab156)) {
    gametypecategory = bundle.gametypecategories[level.gametypebundle.var_a4810c65f79ab156];

    if(isDefined(gametypecategory)) {
      var_65bc1b8a476302f5 = function_f79391b2728a65ba(gametypecategory.events, dialogset, undefined, undefined, var_65bc1b8a476302f5);
    }
  }

  foreach(category in bundle.sharedcategories) {
    var_65bc1b8a476302f5 = function_f79391b2728a65ba(category.events, dialogset, undefined, undefined, var_65bc1b8a476302f5);
  }

  foreach(killstreak in bundle.killstreaks) {
    function_f79391b2728a65ba(killstreak.events, dialogset, killstreak.killstreakref, #"events");
    function_f79391b2728a65ba(killstreak.pilotevents, dialogset, killstreak.killstreakref, #"pilots");
    function_209ef66952f70060(killstreak.var_6a12daf73cf5685e, dialogset, killstreak.killstreakref, #"pilots");
  }

  foreach(super in bundle.supers) {
    function_f79391b2728a65ba(super.events, dialogset, super.superref);
  }

  foreach(equipment in bundle.equipment) {
    function_f79391b2728a65ba(equipment.events, dialogset, equipment.equipmentref);
  }

  return var_65bc1b8a476302f5;
}

function function_d3745f8fad33529e(queue) {
  switch (tolower(queue)) {
    case #"hash_e0470877d31ceaa8":
      return #"queue1";
    case #"hash_8af104a09175887e":
      return #"queue2";
    case #"hash_298efc3980c8a32a":
      return #"queue3";
  }
}

function function_f79391b2728a65ba(events, dialogset, var_4145cce44b0de5d0, var_4145cfe44b0dec69, var_65bc1b8a476302f5 = []) {
  if(!isDefined(events)) {
    return var_65bc1b8a476302f5;
  }

  foreach(event in events) {
    if(event.var_27963e135e4f4631) {
      var_65bc1b8a476302f5[event.dialogref] = 1;
      continue;
    }

    if(isDefined(var_65bc1b8a476302f5[event.dialogref])) {
      continue;
    }

    if(!(isDefined(event.dialogref) && isDefined(event.aliases)) || event.aliases.size == 0) {
      continue;
    } else if(event.aliases.size > 0) {
      shouldskip = 0;

      foreach(aliasdata in event.aliases) {
        if(!isDefined(aliasdata.alias)) {
          shouldskip = 1;
          break;
        }
      }

      if(shouldskip) {
        continue;
      }
    }

    if(isDefined(event.queue)) {
      event.queue = function_d3745f8fad33529e(event.queue);
    }

    if(isDefined(var_4145cce44b0de5d0) && isDefined(var_4145cfe44b0dec69)) {
      assert(isDefined(dialogset));

      if(!isDefined(game["dialog"][dialogset][var_4145cce44b0de5d0])) {
        game["dialog"][dialogset][var_4145cce44b0de5d0] = [];
      }

      if(!isDefined(game["dialog"][dialogset][var_4145cce44b0de5d0][var_4145cfe44b0dec69])) {
        game["dialog"][dialogset][var_4145cce44b0de5d0][var_4145cfe44b0dec69] = [];
      }

      if(!isDefined(game["dialog"][dialogset][var_4145cce44b0de5d0][var_4145cfe44b0dec69][event.dialogref])) {
        game["dialog"][dialogset][var_4145cce44b0de5d0][var_4145cfe44b0dec69][event.dialogref] = event;
      }

      continue;
    }

    if(isDefined(var_4145cce44b0de5d0)) {
      assert(isDefined(dialogset));

      if(!isDefined(game["dialog"][dialogset][var_4145cce44b0de5d0])) {
        game["dialog"][dialogset][var_4145cce44b0de5d0] = [];
      }

      if(!isDefined(game["dialog"][dialogset][var_4145cce44b0de5d0][event.dialogref])) {
        game["dialog"][dialogset][var_4145cce44b0de5d0][event.dialogref] = event;
      }

      continue;
    }

    if(isDefined(dialogset)) {
      if(!isDefined(game["dialog"][dialogset])) {
        game["dialog"][dialogset] = [];
      }

      if(!isDefined(game["dialog"][dialogset][event.dialogref])) {
        game["dialog"][dialogset][event.dialogref] = event;
      }

      continue;
    }

    if(!isDefined(game["dialog"][event.dialogref])) {
      game["dialog"][event.dialogref] = event;
    }
  }

  return var_65bc1b8a476302f5;
}

function function_209ef66952f70060(events, dialogset, var_4145cce44b0de5d0, var_4145cfe44b0dec69) {
  if(!isDefined(events)) {
    return;
  }

  foreach(event in events) {
    if(!(isDefined(event.dialogref) && isDefined(event.aliases)) || event.aliases.size == 0) {
      continue;
    }

    var_be7e6f3beeb1948a = dialog_utility::function_51c8a1c4bba55ed2(event.dialogref, dialogset, var_4145cce44b0de5d0, var_4145cfe44b0dec69);

    if(isDefined(var_be7e6f3beeb1948a)) {
      var_be7e6f3beeb1948a.response = event;
    }
  }
}

function statusdialog(dialog, team, group, excludelist, location, time) {
  if(level.gameended) {
    return;
  }

  if(isDefined(team)) {
    if(!isDefined(level.lastteamstatustime[team][dialog])) {
      level.lastteamstatustime[team][dialog] = 0;
    }

    if(isDefined(time)) {
      if(gettime() < level.lastteamstatustime[team][dialog] + time) {
        return;
      }

      time = undefined;
    } else if(gettime() < level.lastteamstatustime[team][dialog] + getdialoguedebouncetime()) {
      return;
    }
  }

  thread delayedleaderdialog(dialog, team, group, excludelist, location, time);

  if(isDefined(team)) {
    level.lastteamstatustime[team][dialog] = gettime();
  }
}

function delayedleaderdialog(sound, team, group, excludelist, location, time) {
  level endon(#"game_ended");
  wait 0.1;
  script::waittillslowprocessallowed();
  leaderdialog(sound, team, group, excludelist, location, time);
}

function leaderdialogonplayers(dialog, players, group, location) {
  foreach(player in players) {
    player leaderdialogonplayer(dialog, group, undefined, location);
  }
}

function leaderdialogonplayer(dialog, group, groupoverride, location, time) {
  if(!dialog_utility::function_43fdffbf2a27712c(dialog, self.team)) {
    println("<dev string:x24>" + getxhashsourcename(dialog) + "<dev string:x2c>");
    return;
  }

  leaderdialogonplayer_internal(dialog, group, groupoverride, location, time);
}

function leaderdialogonplayer_internal(dialog, group, groupoverride, location, time) {
  if(level.disableannouncer) {
    return;
  }

  if(isDefined(level.modeplayerskipdialog) && self[[level.modeplayerskipdialog]](dialog)) {
    return;
  }

  if(isDefined(time)) {
    time *= 1000;

    if(!isDefined(self.playerlastdialogstatus)) {
      initstatusdialogonplayer();
    }

    if(gettime() < self.playerlastdialogstatus["time"] + time && self.playerlastdialogstatus["dialog"] == dialog) {
      return;
    }

    self.playerlastdialogstatus["time"] = gettime();
    self.playerlastdialogstatus["dialog"] = dialog;
  }

  team = self.pers["team"];

  if(isbrgamemode()) {
    utility::callsharedfunc(#"game", #"brgetoperatorteam", self);
  }

  dialogentry = dialog_utility::function_51c8a1c4bba55ed2(dialog, team);

  if(!isDefined(dialogentry)) {
    return;
  }

  dialog_utility::dialogonplayer(dialog, dialogentry, team, group, groupoverride, location);
}

function initstatusdialogonplayer() {
  self.playerlastdialogstatus["time"] = 0;
  self.playerlastdialogstatus["dialog"] = "";
}

function sitrepdialogonplayer(dialog, group, groupoverride, location, announceroverride) {
  if(!dialog_utility::function_43fdffbf2a27712c(dialog)) {
    println("<dev string:x24>" + dialog + "<dev string:x54>");
    return;
  }

  currenttime = gettime();

  if(!isDefined(self.lastsitreptime) || currenttime < self.lastsitreptime + 30000 || currenttime < level.lastteamstatustime[self.team][dialog] + 5000) {
    return;
  }

  if(isDefined(announceroverride)) {
    teamannouncer = announceroverride;
  } else {
    teamannouncer = teams::getteamvoiceinfix(self.team);
  }

  self.lastsitreptime = currenttime;
  soundname = "dx_mpa_" + teamannouncer + "tl_" + game["dialog"][dialog];
  self queuedialogforplayer(soundname, dialog, 2, group, groupoverride, location);
}

function getdialoguedebouncetime() {
  if(level.longdialoguecooldown) {
    return 15000;
  }

  return 5000;
}

function function_5d010d54a561f605() {
  switch (game_utility::getgametype()) {
    case #"hash_ec086b911c1011ec":
      game["dialog"][#"gametype"] = "iw9_mbtl_prmd_detl_name";
      break;
    case #"hash_fa50b0f6bd82e972":
      game["dialog"][#"gametype"] = "iw9_mbtl_mode_uktl_name";
      break;
    case #"hash_eb5e5f470e0c1dc2":
      game["dialog"][#"gametype"] = "iw9_cybr_mode_uktl_nam2";
      break;
  }
}