/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\entityheadicons.gsc
******************************************/

#using script_49e4a4c208f44b76;
#using script_56e2519a4d33f9a2;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\hostmigration;
#using scripts\mp\supers;

#namespace entityheadicons;

function init() {
  utility::issharedfuncdefined(#"hostmigration", #"waitlongdurationwithpause", 1);

  level.var_3b337a79912ad5b2 = getdvarint(@ "hash_8ed0da01bb4e0c5f", 1);
  level.factionfriendlyheadicon = "hud_icon_head_friendly_sm";
  level.factionenemyheadicon = "hud_icon_head_enemy_sm";

  if(function_aeb3fc6af7792562()) {
    level.factionfriendlyheadicon = "hud_icon_head_equipment_friendly";
    level.factionenemyheadicon = "hud_icon_head_equipment_enemy";
  }

  level.activeheadicons = [];
  level.var_38884805d564da59 = ["hud_icon_death_spawn", "hud_icon_head_friendly_sm", "hud_icon_head_enemy_sm", "hud_icon_new_marked", "ui_hud_icon_streak", "ui_hud_icon_tactical", "ui_hud_icon_lethal", "ui_hud_icon_field_upgrade"];
}

function setheadicon_singleimage(showto, image, offset, drawthroughgeo, maxdrawdist, naturaldist, delaytime, var_c6bd58f878e4420a, var_6275850de36415ea, overrideorigin, showonminimap, iconsize, var_2647798941f03f3b, var_36f6867c83910042, var_ec2e1175c694fcf6) {
  if(!isDefined(self)) {
    return;
  }

  icon = setheadicon_createnewicon(undefined, overrideorigin);
  thread function_631939d23e8c979e(icon, showto, image, offset, drawthroughgeo, maxdrawdist, naturaldist, delaytime, var_c6bd58f878e4420a, var_6275850de36415ea, overrideorigin, showonminimap, iconsize, var_2647798941f03f3b, var_36f6867c83910042, var_ec2e1175c694fcf6);
  return icon;
}

function private function_631939d23e8c979e(icon, showto, image, offset, drawthroughgeo, maxdrawdist, naturaldist, delaytime, var_c6bd58f878e4420a, var_6275850de36415ea, overrideorigin, showonminimap, iconsize, var_2647798941f03f3b, var_36f6867c83910042, var_ec2e1175c694fcf6) {
  level endon(#"game_ended");

  if(isDefined(delaytime)) {
    hostmigration::function_e4966571d4968fe9(delaytime);
  }

  icondata = {
    #var_2647798941f03f3b: var_2647798941f03f3b ?? 0, #team: var_36f6867c83910042 ?? self.team, #image: image ?? level.gamemodebundle.var_251a2102c50e4fb6, #icon: icon
  };
  setheadiconimage(icon, icondata.image);
  setheadiconzoffset(icon, offset ?? 30);
  setheadicondrawthroughgeo(icon, istrue(drawthroughgeo));
  setheadiconmaxdistance(icon, maxdrawdist ?? 0);
  function_68a05eb0c1b31aae(icon, var_ec2e1175c694fcf6 ?? -1);
  setheadiconnaturaldistance(icon, naturaldist ?? 0);

  foreach(player in level.players) {
    removeclientfromheadiconmask(icon, player);
  }

  if(isarray(showto)) {
    foreach(showtoent in showto) {
      if(isPlayer(showtoent)) {
        addclienttoheadiconmask(icon, showtoent);
        continue;
      }

      if(isteam(showtoent)) {
        addteamtoheadiconmask(icon, showtoent);
      }
    }
  } else if(isPlayer(showto)) {
    addclienttoheadiconmask(icon, showto);
  } else if(isteam(showto)) {
    addteamtoheadiconmask(icon, showto);
  }

  if(!var_c6bd58f878e4420a) {
    thread setheadicon_watchdeath(icon);
  }

  if(var_6275850de36415ea) {
    setheadiconsnaptoedges(icon, 1);
  }

  if(showonminimap) {
    setheadicondrawinmap(icon, 1);
  }

  if(isPlayer(self)) {
    setheadiconowner(icon, self);
  }

  setheadiconteam(icon, icondata.team);

  if(function_198d256524325751(icondata)) {
    if(isDefined(var_36f6867c83910042)) {
      function_72d8dc3b096411e3(icon, 0);
    } else {
      function_72d8dc3b096411e3(icon, 1);
    }
  }

  if(isDefined(iconsize)) {
    function_65dd049ece71414(icon, iconsize);
  }
}

function setheadicon_multiimage(showto, friendlyimage, neutralimage, enemyimage, offset, drawthroughgeo, maxdrawdist, naturaldist, delaytime, var_c6bd58f878e4420a, var_6275850de36415ea, overrideorigin, showonminimap, var_ec2e1175c694fcf6) {
  level endon(#"game_ended");

  if(isDefined(delaytime)) {
    hostmigration::function_e4966571d4968fe9(delaytime);
  }

  if(!isDefined(self)) {
    return;
  }

  icon = setheadicon_createnewicon(undefined, overrideorigin);

  if(isDefined(friendlyimage)) {
    setheadiconfriendlyimage(icon, friendlyimage);
  }

  if(isDefined(neutralimage)) {
    setheadiconneutralimage(icon, neutralimage);
  }

  if(isDefined(enemyimage)) {
    setheadiconenemyimage(icon, enemyimage);
  }

  if(!isPlayer(self)) {
    if(!isDefined(self.owner) && !isDefined(self.team)) {
      assertmsg("<dev string:x24>");
      setheadicon_deleteicon(icon);
      return;
    }

    if(isDefined(self.owner)) {
      setheadiconowner(icon, self.owner);
    }

    if(level.teambased && isDefined(self.team)) {
      setheadiconteam(icon, self.team);
    }
  }

  setheadiconzoffset(icon, offset ?? 30);
  setheadicondrawthroughgeo(icon, istrue(drawthroughgeo));
  setheadiconmaxdistance(icon, maxdrawdist ?? 0);
  function_68a05eb0c1b31aae(icon, var_ec2e1175c694fcf6 ?? -1);
  setheadiconnaturaldistance(icon, naturaldist ?? 0);

  foreach(player in level.players) {
    removeclientfromheadiconmask(icon, player);
  }

  if(isarray(showto)) {
    foreach(showtoent in showto) {
      if(isPlayer(showtoent)) {
        addclienttoheadiconmask(icon, showtoent);
        continue;
      }

      if(isteam(showtoent)) {
        addteamtoheadiconmask(icon, showtoent);
      }
    }
  } else if(isPlayer(showto)) {
    addclienttoheadiconmask(icon, showto);
  } else if(isteam(showto)) {
    addteamtoheadiconmask(icon, showto);
  }

  if(!var_c6bd58f878e4420a) {
    thread setheadicon_watchdeath(icon);
  }

  if(var_6275850de36415ea) {
    setheadiconsnaptoedges(icon, 1);
  }

  if(showonminimap) {
    setheadicondrawinmap(icon, 1);
  }

  return icon;
}

function setheadicon_factionimage(showtoallfactions, offset, drawthroughgeo, maxdrawdist, naturaldist, delaytime, var_c6bd58f878e4420a, ownerinvisible, overrideorigin, showonminimap, image, iconsize, var_2647798941f03f3b, var_ec2e1175c694fcf6) {
  if(game_utility::function_d3f8957534dc62af()) {
    return;
  }

  level endon(#"game_ended");

  if(isDefined(delaytime)) {
    hostmigration::function_e4966571d4968fe9(delaytime);
  }

  if(!isDefined(self)) {
    return;
  }

  icon = setheadicon_createnewicon(undefined, overrideorigin);
  icondata = spawnStruct();
  icondata.icon = icon;
  icondata.image = image ?? level.gamemodebundle.var_251a2102c50e4fb6;
  icondata.team = self.team;
  icondata.entowner = self.owner;
  icondata.showtoallfactions = showtoallfactions ?? 0;
  icondata.ownerinvisible = ownerinvisible ?? 0;
  icondata.var_2647798941f03f3b = var_2647798941f03f3b ?? 1;

  if(!isDefined(offset)) {
    offset = 30;
  }

  setheadiconzoffset(icondata.icon, offset);

  if(!isDefined(drawthroughgeo)) {
    drawthroughgeo = 0;
  }

  setheadicondrawthroughgeo(icondata.icon, drawthroughgeo);

  if(!isDefined(maxdrawdist)) {
    maxdrawdist = 768;
  }

  setheadiconmaxdistance(icondata.icon, maxdrawdist);
  function_68a05eb0c1b31aae(icondata.icon, var_ec2e1175c694fcf6 ?? -1);

  if(!isDefined(naturaldist)) {
    naturaldist = 0;
  }

  setheadiconnaturaldistance(icondata.icon, naturaldist);

  if(isDefined(iconsize)) {
    function_65dd049ece71414(icon, iconsize);
  }

  if(!var_c6bd58f878e4420a) {
    thread setheadicon_watchdeath(icondata.icon);
  }

  if(showonminimap) {
    setheadicondrawinmap(icon, 1);
  }

  _updateiconowner(icondata);
  thread setheadicon_watchfornewowner(icondata);
  useteamswitch = getdvarint(@ "hash_264312901607c2ac", 1);

  if(useteamswitch) {
    thread setheadicon_watchforteamswitch(icondata);
  }

  return icondata.icon;
}

function _updateiconowner(icondata) {
  self notify(#"hash_548094e8ccdef0ae");

  if(icondata.showtoallfactions) {
    if(isDefined(icondata.image)) {
      setheadiconfriendlyimage(icondata.icon, icondata.image);
      setheadiconneutralimage(icondata.icon, icondata.image);
      setheadiconenemyimage(icondata.icon, icondata.image);
    } else {
      setheadiconfriendlyimage(icondata.icon, level.factionfriendlyheadicon);
      setheadiconneutralimage(icondata.icon, level.factionenemyheadicon);
      setheadiconenemyimage(icondata.icon, level.factionenemyheadicon);
    }

    if(!isPlayer(self)) {
      if(!isDefined(self.owner) && !isDefined(self.team)) {
        assertmsg("<dev string:x86>");
        setheadicon_deleteicon(icondata.icon);
        return;
      }

      if(isPlayer(self.owner)) {
        setheadiconowner(icondata.icon, self.owner);
      }

      if(level.teambased && isDefined(self.team)) {
        setheadiconteam(icondata.icon, self.team);
      }

      if(function_198d256524325751(icondata)) {
        function_72d8dc3b096411e3(icondata.icon, 1);
      }
    }
  } else {
    setheadiconimage(icondata.icon, icondata.image);

    if(self.owner && isPlayer(self.owner)) {
      setheadiconowner(icondata.icon, self.owner);
    }

    if(isDefined(self.team)) {
      setheadiconteam(icondata.icon, self.team);
    }

    if(function_198d256524325751(icondata)) {
      function_72d8dc3b096411e3(icondata.icon, 1);
    }
  }

  foreach(player in level.players) {
    removeclientfromheadiconmask(icondata.icon, player);
  }

  if(icondata.showtoallfactions) {
    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      if(icondata.ownerinvisible && player == self.owner) {
        continue;
      }

      addclienttoheadiconmask(icondata.icon, player);
    }

    thread setheadicon_watchforlateconnect(icondata.icon);
    return;
  }

  if(!isDefined(self.owner) && !isDefined(self.team)) {
    assertmsg("<dev string:xfc>");
    setheadicon_deleteicon(icondata.icon);
    return;
  }

  team = self.owner.team ? self.owner.team : self.team;

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(level.teambased && isDefined(team) && player.team != team) {
      continue;
    }

    if(!level.teambased && player != self.owner) {
      continue;
    }

    if(icondata.ownerinvisible && player == self.owner) {
      continue;
    }

    addclienttoheadiconmask(icondata.icon, player);
  }
}

function setheadicon_watchforlateconnect(icon) {
  self endon(#"death");
  self endon(#"hash_548094e8ccdef0ae");
  self endon(#"hash_f7d36d5ec6841d50");

  if(isPlayer(self)) {
    self endon(#"disconnect");
  }

  level endon(#"game_ended");

  while(true) {
    level waittill(#"connected", player);
    thread setheadicon_watchforlatespawn(icon, player);
  }
}

function setheadicon_watchforlatespawn(icon, player) {
  self endon(#"death");
  self endon(#"hash_548094e8ccdef0ae");
  self endon(#"hash_f7d36d5ec6841d50");

  if(isPlayer(self)) {
    self endon(#"disconnect");
  }

  level endon(#"game_ended");

  while(true) {
    player waittill(#"spawned_player");

    if(isDefined(player)) {
      addclienttoheadiconmask(icon, player);
    }
  }
}

function setheadicon_watchfornewowner(icondata) {
  self endon(#"death");
  self endon(#"hash_f7d36d5ec6841d50");

  if(isPlayer(self)) {
    self endon(#"disconnect");
  }

  level endon(#"game_ended");

  while(true) {
    if(isDefined(self.owner) && icondata.entowner != self.owner) {
      icondata.entowner = self.owner;
      _updateiconowner(icondata);
    }

    wait 0.1;
  }
}

function setheadicon_watchforteamswitch(icondata) {
  level endon(#"game_ended");
  self endon(#"hash_f7d36d5ec6841d50");
  self endon(#"death");

  while(true) {
    level waittill(#"hash_f952d7758a67e7f4", player);
    removeclientfromheadiconmask(icondata.icon, player);

    if(icondata.showtoallfactions) {
      addclienttoheadiconmask(icondata.icon, player);
      continue;
    }

    if(!isDefined(self.owner)) {
      setheadicon_deleteicon(icondata.icon);
      return;
    }

    if(player.team != self.owner.team) {
      continue;
    }

    addclienttoheadiconmask(icondata.icon, player);
  }
}

function setheadicon_watchdeath(icon) {
  level endon(#"game_ended");
  self endon(#"hash_f7d36d5ec6841d50");

  if(isPlayer(self) && !isbot(self)) {
    self waittill(#"death_or_disconnect");
  } else {
    self waittill(#"death");
  }

  thread setheadicon_deleteicon(icon);
}

function isteam(showto) {
  if(showto == "spectator" || showto == "codcaster") {
    return true;
  }

  foreach(teamname in level.teamnamelist) {
    if(showto == teamname) {
      return true;
    }
  }

  return false;
}

function setheadicon_createnewicon(prioritygroup = 0, overrideorigin) {
  if(!setheadicon_allowiconcreation()) {
    setheadicon_removeoldicon(prioritygroup);
  }

  newicon = undefined;

  if(isDefined(overrideorigin)) {
    newicon = createheadiconatorigin(overrideorigin);
  } else {
    newicon = createheadicon(self);
  }

  if(!isDefined(newicon) || newicon < 0) {
    var_33ba376a106491b7 = self;

    if(isDefined(self.owner)) {
      var_33ba376a106491b7 = self.owner;
    }

    var_33ba376a106491b7 iprintlnbold("<dev string:x172>");

    return;
  }

  iconinfo = {
    #timecreated: gettime(), #prioritygroup: prioritygroup, #entmarked: self, #icon: newicon
  };
  level.activeheadicons[iconinfo.icon] = iconinfo;
  return iconinfo.icon;
}

function setheadicon_deleteicon(icon) {
  iconinfo = setheadicon_getexistingiconinfo(icon);

  if(isDefined(iconinfo)) {
    if(isDefined(iconinfo.entmarked)) {
      iconinfo.entmarked notify(#"hash_f7d36d5ec6841d50");
    }

    deleteheadicon(iconinfo.icon);
    level.activeheadicons[iconinfo.icon] = undefined;
  }
}

function setheadicon_equipment(equipment, imageoverride, originoverride, var_2647798941f03f3b) {
  if(!(isDefined(equipment) && isDefined(equipment.weapon_name))) {
    return;
  }

  bundle = equipment.bundle ?? equipment_mp::getequipmentbundlefromweaponname(equipment.weapon_name);
  icondata = function_76fdf2d96729e6eb(bundle);

  if(!icondata.enable) {
    return;
  }

  equiptype = bundle.equipmenttype;
  image = undefined;

  if(equiptype == "lethal") {
    image = level.gamemodebundle.var_251a2102c50e4fb6 ?? "ui_hud_icon_lethal";
  } else if(equiptype == "tactical") {
    image = level.gamemodebundle.var_b96d2dfbabc4742d ?? "ui_hud_icon_tactical";
  } else {
    image = level.gamemodebundle.var_a43747faa623d1b0 ?? "ui_hud_icon_field_upgrade";
  }

  if(isDefined(imageoverride)) {
    image = imageoverride;
  }

  return equipment setheadicon_factionimage(icondata.showtoall, icondata.offset, icondata.drawthroughgeo, icondata.maxdrawdist, icondata.naturaldist, icondata.delaytime, icondata.var_c6bd58f878e4420a, icondata.var_ed3628d65eca3b3f, originoverride, icondata.var_68bcd4109b2d2f88, image, icondata.worldsize, var_2647798941f03f3b, icondata.var_ec2e1175c694fcf6);
}

function setheadicon_fieldupgrade(var_36b1322197cbf723, imageoverride, originoverride, var_2647798941f03f3b, var_5da2d67c0914101f) {
  if(!(isDefined(var_36b1322197cbf723) && isDefined(var_36b1322197cbf723.superref))) {
    return;
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de(var_36b1322197cbf723.superref);
  icondata = function_76fdf2d96729e6eb(bundle);

  if(isDefined(var_5da2d67c0914101f)) {
    icondata = var_5da2d67c0914101f;
  }

  if(!icondata.enable) {
    return;
  }

  image = level.gamemodebundle.var_a43747faa623d1b0 ?? "ui_hud_icon_field_upgrade";

  if(isDefined(imageoverride)) {
    image = imageoverride;
  }

  headicon = undefined;

  if(icondata.onlyowner) {
    headicon = var_36b1322197cbf723 setheadicon_singleimage(icondata.showto, image, icondata.offset, icondata.drawthroughgeo, icondata.maxdrawdist, icondata.naturaldist, icondata.delaytime, icondata.var_c6bd58f878e4420a, icondata.var_6275850de36415ea, originoverride, icondata.var_68bcd4109b2d2f88, icondata.worldsize, var_2647798941f03f3b, icondata.var_ec2e1175c694fcf6);
  } else {
    headicon = var_36b1322197cbf723 setheadicon_factionimage(icondata.showtoall, icondata.offset, icondata.drawthroughgeo, icondata.maxdrawdist, icondata.naturaldist, icondata.delaytime, icondata.var_c6bd58f878e4420a, icondata.var_ed3628d65eca3b3f, originoverride, icondata.var_68bcd4109b2d2f88, image, icondata.worldsize, var_2647798941f03f3b, icondata.var_ec2e1175c694fcf6);
  }

  return headicon;
}

function setheadicon_killstreak(streakent, imageoverride, originoverride, var_2647798941f03f3b) {
  streakname = streakent.streakinfo.streakname;

  if(!isDefined(streakname)) {
    return;
  }

  bundle = killstreak_utility::function_f943c0602acdc2af(streakname);
  icondata = function_76fdf2d96729e6eb(bundle);

  if(!icondata.enable) {
    return;
  }

  image = level.gamemodebundle.var_345ef9e4a8b98096 ?? "ui_hud_icon_streak";

  if(isDefined(imageoverride)) {
    image = imageoverride;
  }

  return streakent setheadicon_factionimage(icondata.showtoall, icondata.offset, icondata.drawthroughgeo, icondata.maxdrawdist, icondata.naturaldist, icondata.delaytime, icondata.var_c6bd58f878e4420a, icondata.var_ed3628d65eca3b3f, originoverride, icondata.var_68bcd4109b2d2f88, image, icondata.worldsize, var_2647798941f03f3b, icondata.var_ec2e1175c694fcf6);
}

function function_76fdf2d96729e6eb(bundle) {
  icondata = spawnStruct();
  icondata.enable = bundle.headicon_enable ?? 0;
  icondata.showtoall = bundle.headicon_showtoall ?? 0;
  icondata.drawthroughgeo = bundle.headicon_drawthroughgeo ?? 0;
  icondata.var_c6bd58f878e4420a = bundle.var_cf53a699bcb581fe ?? 0;
  icondata.var_ed3628d65eca3b3f = bundle.var_988bd648ece8d377 ?? 0;
  icondata.var_68bcd4109b2d2f88 = bundle.var_8d44d03cadd809dc ?? 0;
  icondata.offset = bundle.headicon_offset ?? 0;
  icondata.maxdrawdist = bundle.var_1ac222e0fc15d67a ?? 768;
  icondata.naturaldist = bundle.headicon_naturaldist ?? 0;
  icondata.delaytime = bundle.headicon_delaytime ?? 0;
  icondata.worldsize = bundle.var_a2132be96c43b09f ?? "icon_regular";
  icondata.var_ec2e1175c694fcf6 = bundle.var_cdb7d38b7c9e666 ?? -1;
  return icondata;
}

function setheadicon_allowiconcreation() {
  return level.activeheadicons.size < 1023;
}

function setheadicon_getexistingiconinfo(icon) {
  return level.activeheadicons[icon];
}

function setheadicon_removeoldicon(var_709dffc252bf05b6) {
  lowestpriority = setheadicon_findlowestprioritygroup(var_709dffc252bf05b6);
  oldestcreatedicon = setheadicon_findoldestcreatedicon(lowestpriority);
  setheadicon_deleteicon(oldestcreatedicon);
}

function setheadicon_findlowestprioritygroup(var_709dffc252bf05b6) {
  lowestpriority = var_709dffc252bf05b6;

  foreach(iconinfo in level.activeheadicons) {
    if(lowestpriority > iconinfo.prioritygroup) {
      lowestpriority = iconinfo.prioritygroup;
    }
  }

  return lowestpriority;
}

function setheadicon_findoldestcreatedicon(var_18390b6a1b1bdbcc) {
  var_b453acfc98582a04 = undefined;
  oldesticon = undefined;

  foreach(iconinfo in level.activeheadicons) {
    if(!isDefined(var_b453acfc98582a04) && !isDefined(oldesticon) || var_b453acfc98582a04.timecreated > iconinfo.timecreated) {
      var_b453acfc98582a04 = iconinfo;
      oldesticon = iconinfo.icon;
    }
  }

  return oldesticon;
}

function function_1efc2b37fd66cc90(headicon, teams) {
  if(!isarray(teams)) {
    teams = [teams];
  }

  foreach(team in teams) {
    addteamtoheadiconmask(headicon, team);
  }
}

function function_57b1edf6f2986e84(headicon, teams) {
  if(!isarray(teams)) {
    teams = [teams];
  }

  foreach(team in teams) {
    removeteamfromheadiconmask(headicon, team);
  }
}

function setheadicon_addclienttomask(headicon, client) {
  iconinfo = setheadicon_getexistingiconinfo(headicon);

  if(isDefined(iconinfo)) {
    addclienttoheadiconmask(headicon, client);
  }
}

function setheadicon_removeclientfrommask(headicon, client) {
  iconinfo = setheadicon_getexistingiconinfo(headicon);

  if(isDefined(iconinfo)) {
    removeclientfromheadiconmask(headicon, client);
  }
}

function function_198d256524325751(icondata) {
  if(icondata.var_2647798941f03f3b) {
    return true;
  }

  if(level.var_3b337a79912ad5b2) {
    if(level.teambased && !isDefined(icondata.team)) {
      return false;
    }

    foreach(name in level.var_38884805d564da59) {
      if(name == icondata.image) {
        return true;
      }
    }
  }

  return false;
}

function function_aeb3fc6af7792562() {
  return getdvarint(@ "hash_1d8c3eb547f8c176", 0);
}