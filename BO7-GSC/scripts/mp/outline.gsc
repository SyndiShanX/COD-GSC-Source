/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\outline.gsc
**************************************/

#using script_2b062cc62170d7a8;
#using script_44d041e3f6378fc4;
#using script_60e83c26eb0cc317;

#namespace outline;

function init() {
  level.outlineids = 0;
  level.outlineents = [];
  level.outlineidspending = [];
  disconnect_event_aggregator::registerondisconnecteventcallback(&outlineonplayerdisconnect);
  join_team_aggregator::registeronplayerjointeamcallback(&outlineonplayerjoinedteam);
  namespace_9fd3ecf626067599::registeronplayerjoinsquadcallback(&outlineonplayerjoinedsquad);
  level thread outlineidswatchpending();
}

function outlineenableinternal(var_72bacf1a84917ff4, playersvisibleto, hudoutlineassetname, prioritygroup, type, var_973dacb2daa897a3, squadindex, var_d478999d804948f6 = 0, var_dee59419df84c9c4 = 0, var_51b3f2faa57d7ee8 = 0) {
  assert(type != "<dev string:x24>" || isDefined(var_973dacb2daa897a3), "<dev string:x29>");
  assert(type != "<dev string:x7a>" || isDefined(var_973dacb2daa897a3) && isDefined(squadindex), "<dev string:x80>");

  if(!isDefined(var_72bacf1a84917ff4.outlines)) {
    var_72bacf1a84917ff4.outlines = [];
  }

  oinfo = spawnStruct();
  oinfo.isdisabled = 0;
  oinfo.priority = outlineprioritygroupmap(prioritygroup);
  oinfo.prioritygroup = prioritygroup;
  oinfo.playersvisibleto = arraycopy(playersvisibleto);
  oinfo.playersvisibletopending = [];
  oinfo.hudoutlineassetname = hudoutlineassetname;
  oinfo.type = type;
  oinfo.var_dee59419df84c9c4 = var_dee59419df84c9c4;

  if(!isarray(var_973dacb2daa897a3)) {
    oinfo.teams = [var_973dacb2daa897a3];
  } else {
    oinfo.teams = var_973dacb2daa897a3;
  }

  oinfo.sessionsquadid = squadindex;
  oinfo.var_b44e239c56601ac = var_d478999d804948f6;
  oinfo.var_51b3f2faa57d7ee8 = var_51b3f2faa57d7ee8;
  id = outlinegenerateuniqueid();
  var_72bacf1a84917ff4.outlines[id] = oinfo;
  outlineaddtogloballist(var_72bacf1a84917ff4);
  var_e9422b6288315136 = [];

  foreach(player in oinfo.playersvisibleto) {
    if(!canoutlineforplayer(player, oinfo)) {
      oinfo.playersvisibletopending[oinfo.playersvisibletopending.size] = player;
      level.outlineidspending[id] = var_72bacf1a84917ff4;
      continue;
    }

    var_af01cd69af2d6e5d = outlinegethighestinfoforplayer(var_72bacf1a84917ff4, player);

    if(!isDefined(var_af01cd69af2d6e5d) || var_af01cd69af2d6e5d == oinfo || var_af01cd69af2d6e5d.priority == oinfo.priority) {
      var_e9422b6288315136[var_e9422b6288315136.size] = player;
    }
  }

  if(var_e9422b6288315136.size > 0) {
    var_72bacf1a84917ff4 _hudoutlineenableforclients(var_e9422b6288315136, oinfo.hudoutlineassetname);
  }

  var_72bacf1a84917ff4 function_1b5ee52957258e00(1);
  return id;
}

function function_b8b81b3d2c58f000(var_72bacf1a84917ff4, hudoutlineassetname, prioritygroup) {
  if(!isDefined(var_72bacf1a84917ff4.var_716bb85de567f581)) {
    var_72bacf1a84917ff4.var_716bb85de567f581 = [];
  }

  oinfo = {
    #hudoutlineassetname: hudoutlineassetname, #prioritygroup: prioritygroup
  };
  oinfo.priority = outlineprioritygroupmap(prioritygroup);
  id = outlinegenerateuniqueid();
  var_72bacf1a84917ff4.var_716bb85de567f581[id] = oinfo;
  outlineaddtogloballist(var_72bacf1a84917ff4);
  var_72bacf1a84917ff4 hudoutlineviewmodelenable(hudoutlineassetname);
  return id;
}

function outlinedisableinternal(id, var_a180bd51b09ab4ad) {
  if(!isDefined(var_a180bd51b09ab4ad)) {
    level.outlineents = function_5713d46873b29625(level.outlineents);
    return;
  } else if(!isDefined(var_a180bd51b09ab4ad.outlines)) {
    outlineremovefromgloballist(var_a180bd51b09ab4ad);
    return;
  }

  var_a180bd51b09ab4ad function_1b5ee52957258e00(0);
  var_89c42f83c8b8382a = var_a180bd51b09ab4ad.outlines[id];

  if(!isDefined(var_89c42f83c8b8382a) || var_89c42f83c8b8382a.isdisabled) {
    return;
  }

  var_89c42f83c8b8382a.isdisabled = 1;
  var_38aba193e92da1b5 = [];

  foreach(player in var_89c42f83c8b8382a.playersvisibleto) {
    if(!isDefined(player)) {
      continue;
    }

    if(!canoutlineforplayer(player, var_89c42f83c8b8382a)) {
      var_89c42f83c8b8382a.playersvisibletopending[var_89c42f83c8b8382a.playersvisibletopending.size] = player;
      level.outlineidspending[id] = var_a180bd51b09ab4ad;
      continue;
    }

    var_af01cd69af2d6e5d = outlinegethighestinfoforplayer(var_a180bd51b09ab4ad, player);

    if(isDefined(var_af01cd69af2d6e5d)) {
      if(var_af01cd69af2d6e5d.priority <= var_89c42f83c8b8382a.priority) {
        var_a180bd51b09ab4ad _hudoutlineenableforclient(player, var_af01cd69af2d6e5d.hudoutlineassetname);
      }

      continue;
    }

    var_38aba193e92da1b5[var_38aba193e92da1b5.size] = player;
  }

  if(var_38aba193e92da1b5.size > 0) {
    var_a180bd51b09ab4ad hudoutlinedisableforclients(var_38aba193e92da1b5);
  }

  if(var_89c42f83c8b8382a.playersvisibletopending.size == 0) {
    var_a180bd51b09ab4ad.outlines[id] = undefined;

    if(var_a180bd51b09ab4ad.outlines.size == 0) {
      outlineremovefromgloballist(var_a180bd51b09ab4ad);
    }
  }
}

function function_e8a0016e4a4b5903(id, var_a180bd51b09ab4ad) {
  if(!isDefined(var_a180bd51b09ab4ad)) {
    level.outlineents = function_5713d46873b29625(level.outlineents);
    return;
  } else if(!isDefined(var_a180bd51b09ab4ad.var_716bb85de567f581)) {
    outlineremovefromgloballist(var_a180bd51b09ab4ad);
    return;
  }

  var_a180bd51b09ab4ad hudoutlineviewmodeldisable();
  var_89c42f83c8b8382a = var_a180bd51b09ab4ad.var_716bb85de567f581[id];

  if(!isDefined(var_89c42f83c8b8382a) || var_89c42f83c8b8382a.isdisabled) {
    return;
  }

  var_89c42f83c8b8382a.isdisabled = 1;
  var_af01cd69af2d6e5d = function_8574b381ed225072(var_a180bd51b09ab4ad);

  if(isDefined(var_af01cd69af2d6e5d)) {
    if(var_af01cd69af2d6e5d.priority <= var_89c42f83c8b8382a.priority) {
      var_a180bd51b09ab4ad hudoutlineviewmodelenable(var_af01cd69af2d6e5d.hudoutlineassetname);
    }
  }
}

function hudoutline_channels_init() {
  self.hudoutlinechannels = [];
  self.var_d28399809817431 = "outline_depth_white";
  hudoutline_add_channel_internal("default", 0, self.var_d28399809817431);
}

function hudoutline_add_channel_internal(channelname, priority, outlineasset) {
  if(!isDefined(self.hudoutlinechannels)) {
    hudoutline_channels_init();
  }

  if(function_ae71e64ef30b2088(self.hudoutlinechannels, channelname) == -1) {
    channelsize = self.hudoutlinechannels.size;
    index = channelsize > 0 ? channelsize : 0;

    for(i = 0; i < channelsize; i++) {
      if(self.hudoutlinechannels[i].channelpriority >= priority) {
        index = i;
        break;
      }
    }

    channelstruct = spawnStruct();
    channelstruct.channelname = channelname;
    channelstruct.channelpriority = priority;
    channelstruct.outlineasset = outlineasset;
    channelstruct.var_c868a57c2268f960 = [];
    arrayinsert(self.hudoutlinechannels, channelstruct, index);
  }
}

function hudoutline_enable_internal(viewer, channelname = "default", hudoutlineasset) {
  if(!isDefined(self.hudoutlinechannels)) {
    hudoutline_channels_init();
  }

  channelindex = function_ae71e64ef30b2088(self.hudoutlinechannels, channelname);

  if(channelindex == -1) {
    if(!isDefined(hudoutlineasset)) {
      hudoutlineasset = self.var_d28399809817431;
    }

    hudoutline_add_channel_internal(channelname, self.hudoutlinechannels[0].channelpriority - 1, hudoutlineasset);
    channelindex = function_ae71e64ef30b2088(self.hudoutlinechannels, channelname);
  }

  if(channelname != "default" && isDefined(hudoutlineasset) && self.hudoutlinechannels[channelindex].outlineasset != hudoutlineasset && function_7d3a304550a0b976(channelname, self)) {
    self.hudoutlinechannels[channelindex].outlineasset = hudoutlineasset;
    function_8115319bb1ae7b36(channelname, self, hudoutlineasset);
  }

  if(!isDefined(self.hudoutlinecurchannel)) {
    hudoutline_activate_channel(channelname, viewer);
  }

  curchannelpriority = self.hudoutlinecurchannel.channelpriority;
  thischannelpriority = self.hudoutlinechannels[channelindex].channelpriority;
  self.hudoutlinechannels[channelindex].var_c868a57c2268f960 = arraycombineunique(self.hudoutlinechannels[channelindex].var_c868a57c2268f960, [viewer]);

  if(self.hudoutlinecurchannel.channelname != channelname && curchannelpriority < thischannelpriority) {
    hudoutline_activate_channel(channelname, viewer);
    return;
  }

  if(self.hudoutlinecurchannel.channelname == channelname) {
    function_ea8667c847036153(self, channelname, viewer);
    return;
  }

  if(self.hudoutlinecurchannel.channelname != channelname && curchannelpriority > thischannelpriority && !arraycontains(self.hudoutlinecurchannel.var_c868a57c2268f960, viewer)) {
    hudoutline_activate_channel(channelname, viewer);
  }
}

function function_ae71e64ef30b2088(channelarray, channelname) {
  for(i = 0; i < channelarray.size; i++) {
    if(channelarray[i].channelname == channelname) {
      return i;
    }
  }

  return -1;
}

function function_7d3a304550a0b976(channelname, ent) {
  channelindex = function_ae71e64ef30b2088(self.hudoutlinechannels, channelname);
  return channelindex >= 0 && self.hudoutlinechannels[channelindex].var_c868a57c2268f960.size > 0;
}

function function_ea8667c847036153(ent, channelname, viewer) {
  if(!function_69115bc8d45e8f1(ent, viewer)) {
    function_809185fc70accea3(ent, channelname, viewer);
    return;
  }

  foreach(outlinechannel in self.hudoutlinechannels) {
    channelindex = function_ae71e64ef30b2088(self.hudoutlinechannels, channelname);

    if(channelindex >= 0 && outlinechannel.channelpriority > self.hudoutlinechannels[channelindex].channelpriority && arraycontains(outlinechannel.var_c868a57c2268f960, viewer)) {
      return;
    }
  }

  function_809185fc70accea3(ent, channelname, viewer);
}

function function_69115bc8d45e8f1(ent, viewer) {
  foreach(channel in ent.hudoutlinechannels) {
    if(arraycontains(channel.var_c868a57c2268f960, viewer)) {
      return true;
    }
  }

  return false;
}

function function_8115319bb1ae7b36(channelname, ent, hudoutlineasset) {
  channelindex = function_ae71e64ef30b2088(self.hudoutlinechannels, channelname);

  if(channelindex >= 0) {
    foreach(viewer in self.hudoutlinechannels[channelindex].var_c868a57c2268f960) {
      ent hudoutlineenableforclient(viewer, hudoutlineasset);
    }
  }
}

function function_809185fc70accea3(ent, channelname, viewer) {
  channelindex = function_ae71e64ef30b2088(self.hudoutlinechannels, channelname);

  if(channelindex >= 0) {
    channel = self.hudoutlinechannels[channelindex];
    ent hudoutlineenableforclient(viewer, channel.outlineasset);

    if(!arraycontains(channel.var_c868a57c2268f960, viewer)) {
      self.hudoutlinechannels[channelindex].var_c868a57c2268f960 = arraycombine(channel.var_c868a57c2268f960, [viewer]);
    }
  }
}

function hudoutline_activate_channel(channelname, viewer) {
  if(isDefined(self.hudoutlinecurchannel) && self.hudoutlinecurchannel.channelname != channelname && arraycontains(self.hudoutlinecurchannel.var_c868a57c2268f960, viewer)) {
    function_a232cd494502454d(viewer, self.hudoutlinecurchannel.channelname, 0);
  }

  self.hudoutlinecurchannel = self.hudoutlinechannels[function_ae71e64ef30b2088(self.hudoutlinechannels, channelname)];
  function_ea8667c847036153(self, channelname, viewer);
}

function function_a232cd494502454d(var_23b1c9e1c62a77df, channelname, var_f9a54ea34bb3c6b3 = 0) {
  if(!isDefined(self.hudoutlinechannels)) {
    return;
  }

  channelindex = function_ae71e64ef30b2088(self.hudoutlinechannels, channelname);
  channel = self.hudoutlinechannels[channelindex];

  if(isDefined(channel)) {
    for(i = 0; i < channel.var_c868a57c2268f960.size; i++) {
      if(channel.var_c868a57c2268f960[i] == var_23b1c9e1c62a77df) {
        self hudoutlinedisableforclient(var_23b1c9e1c62a77df);

        if(var_f9a54ea34bb3c6b3) {
          self.hudoutlinechannels[channelindex].var_c868a57c2268f960 = arraycopy(channel.var_c868a57c2268f960);
          self.hudoutlinechannels[channelindex].var_c868a57c2268f960[i] = undefined;

          if(isint(i)) {
            function_cdc669dbc8ea2101(self.hudoutlinechannels[channelindex].var_c868a57c2268f960);
          }
        }

        break;
      }
    }

    for(i = self.hudoutlinechannels.size - 1; i >= 0; i--) {
      if(self.hudoutlinechannels[i].channelpriority > channel.channelpriority) {
        continue;
      }

      if(arraycontains(self.hudoutlinechannels[i].var_c868a57c2268f960, var_23b1c9e1c62a77df)) {
        hudoutline_activate_channel(self.hudoutlinechannels[i].channelname, var_23b1c9e1c62a77df);
        break;
      }
    }
  }
}

function outlinerefreshinternal(var_a180bd51b09ab4ad) {
  if(!isDefined(var_a180bd51b09ab4ad.outlines) || var_a180bd51b09ab4ad.outlines.size == 0) {
    return;
  }

  foreach(oinfo in var_a180bd51b09ab4ad.outlines) {
    if(!isDefined(oinfo) || oinfo.isdisabled) {
      continue;
    }

    foreach(player in oinfo.playersvisibleto) {
      if(!isDefined(player)) {
        continue;
      }

      var_af01cd69af2d6e5d = outlinegethighestinfoforplayer(var_a180bd51b09ab4ad, player);

      if(isDefined(var_af01cd69af2d6e5d)) {
        var_a180bd51b09ab4ad _hudoutlineenableforclient(player, var_af01cd69af2d6e5d.hudoutlineassetname);
      }
    }
  }
}

function outlineonplayerdisconnect(player) {
  outlineremoveplayerfromvisibletoarrays(player);
  outlinedisableinternalall(player);
}

function outlineonplayerjoinedteam(player) {
  if(!isDefined(player.team) || player.team == "spectator" || player.team == "codcaster") {
    return;
  }

  thread outlineonplayerjoinedteam_onfirstspawn(player);
}

function outlineonplayerjoinedteam_onfirstspawn(player) {
  player notify(#"hash_ad8ea7501002cf12");
  player endon(#"hash_ad8ea7501002cf12");
  player endon(#"disconnect");
  player waittill(#"spawned_player");
  outlineremoveplayerfromvisibletoarrays(player);
  outlinedisableinternalall(player);
  outlineaddplayertoexistingallandteamoutlines(player);
}

function outlineonplayerjoinedsquad(player) {
  assert(isDefined(player.team) && player.team != "<dev string:xe3>", "<dev string:xed>");
  thread outlineonplayerjoinedsquad_onfirstspawn(player);
}

function outlineonplayerjoinedsquad_onfirstspawn(player) {
  player notify(#"hash_5a3ab8738d4fcd0f");
  player endon(#"hash_5a3ab8738d4fcd0f");
  player endon(#"disconnect");
  player waittill(#"spawned_player");
  outlineremoveplayerfromvisibletoarrays(player, 1);
  outlineaddplayertoexistingsquadoutlines(player);
}

function outlineremoveplayerfromvisibletoarrays(player, var_f20ab43441f25125) {
  level.outlineents = function_5713d46873b29625(level.outlineents);

  foreach(var_a180bd51b09ab4ad in level.outlineents) {
    var_410974a6546360d2 = 0;

    if(!(isDefined(var_a180bd51b09ab4ad) && isDefined(var_a180bd51b09ab4ad.outlines))) {
      continue;
    }

    foreach(oinfo in var_a180bd51b09ab4ad.outlines) {
      if(!isDefined(oinfo.playersvisibleto)) {
        continue;
      }

      if(var_f20ab43441f25125) {
        if(oinfo.type != "SQUAD") {
          continue;
        }
      }

      oinfo.playersvisibleto = function_5713d46873b29625(oinfo.playersvisibleto);

      if(isDefined(player) && arraycontains(oinfo.playersvisibleto, player)) {
        oinfo.playersvisibleto = arrayremove(oinfo.playersvisibleto, player);
        var_410974a6546360d2 = 1;
      }
    }

    if(var_410974a6546360d2 && isDefined(var_a180bd51b09ab4ad) && isDefined(player)) {
      var_a180bd51b09ab4ad hudoutlinedisableforclient(player);
    }
  }
}

function outlineaddplayertoexistingallandteamoutlines(player) {
  foreach(var_a180bd51b09ab4ad in level.outlineents) {
    if(!isDefined(var_a180bd51b09ab4ad.outlines)) {
      continue;
    }

    var_af01cd69af2d6e5d = undefined;

    foreach(oinfo in var_a180bd51b09ab4ad.outlines) {
      if(oinfo.var_51b3f2faa57d7ee8) {
        continue;
      }

      if(oinfo.type == "ALL" || oinfo.type == "TEAM" && arraycontains(oinfo.teams, player.team)) {
        if(!arraycontains(oinfo.playersvisibleto, player)) {
          oinfo.playersvisibleto[oinfo.playersvisibleto.size] = player;
        } else {
          assertmsg("<dev string:x12e>");
        }

        if(!isDefined(var_af01cd69af2d6e5d) || oinfo.priority > var_af01cd69af2d6e5d.priority) {
          var_af01cd69af2d6e5d = oinfo;
        }
      }
    }

    if(isDefined(var_af01cd69af2d6e5d)) {
      var_a180bd51b09ab4ad _hudoutlineenableforclient(player, var_af01cd69af2d6e5d.hudoutlineassetname);
    }
  }
}

function outlineaddplayertoexistingsquadoutlines(player) {
  if(!isDefined(player.sessionsquadid)) {
    assertmsg("<dev string:x1d4>");
  }

  foreach(var_a180bd51b09ab4ad in level.outlineents) {
    if(!isDefined(var_a180bd51b09ab4ad.outlines)) {
      continue;
    }

    var_af01cd69af2d6e5d = undefined;

    foreach(oinfo in var_a180bd51b09ab4ad.outlines) {
      if(oinfo.type == "SQUAD" && arraycontains(oinfo.teams, player.team) && isDefined(oinfo.sessionsquadid) && oinfo.sessionsquadid == player.sessionsquadid) {
        if(!arraycontains(oinfo.playersvisibleto, player)) {
          oinfo.playersvisibleto[oinfo.playersvisibleto.size] = player;
        } else {
          assertmsg("<dev string:x236>");
        }

        if(!isDefined(var_af01cd69af2d6e5d) || oinfo.priority > var_af01cd69af2d6e5d.priority) {
          var_af01cd69af2d6e5d = oinfo;
        }
      }
    }

    if(isDefined(var_af01cd69af2d6e5d)) {
      var_a180bd51b09ab4ad _hudoutlineenableforclient(player, var_af01cd69af2d6e5d.hudoutlineassetname);
    }
  }
}

function outlinedisableinternalall(var_a180bd51b09ab4ad) {
  if(!(isDefined(var_a180bd51b09ab4ad) && isDefined(var_a180bd51b09ab4ad.outlines)) || var_a180bd51b09ab4ad.outlines.size == 0) {
    return;
  }

  foreach(id, _ in var_a180bd51b09ab4ad.outlines) {
    if(!var_a180bd51b09ab4ad.outlines[id].var_b44e239c56601ac) {
      outlinedisableinternal(id, var_a180bd51b09ab4ad);
    }
  }
}

function outlineaddtogloballist(var_a180bd51b09ab4ad) {
  if(!arraycontains(level.outlineents, var_a180bd51b09ab4ad)) {
    level.outlineents[level.outlineents.size] = var_a180bd51b09ab4ad;
  }
}

function outlineremovefromgloballist(var_a180bd51b09ab4ad) {
  level.outlineents = arrayremove(level.outlineents, var_a180bd51b09ab4ad);
}

function outlinegethighestpriorityid(var_a180bd51b09ab4ad) {
  result = -1;

  if(!isDefined(var_a180bd51b09ab4ad.outlines) || var_a180bd51b09ab4ad.size == 0) {
    return result;
  }

  var_af01cd69af2d6e5d = undefined;

  foreach(id, oinfo in var_a180bd51b09ab4ad.outlines) {
    if(!isDefined(oinfo) || oinfo.isdisabled) {
      continue;
    }

    if(!isDefined(var_af01cd69af2d6e5d) || oinfo.priority > var_af01cd69af2d6e5d.priority) {
      var_af01cd69af2d6e5d = oinfo;
      result = id;
    }
  }

  return result;
}

function function_8574b381ed225072(var_a180bd51b09ab4ad) {
  if(!(var_a180bd51b09ab4ad.var_716bb85de567f581.size > 0)) {
    return;
  }

  var_af01cd69af2d6e5d = undefined;

  foreach(oinfo in var_a180bd51b09ab4ad.var_716bb85de567f581) {
    if(!isDefined(oinfo) || oinfo.isdisabled) {
      continue;
    }

    if(!isDefined(var_af01cd69af2d6e5d) || oinfo.priority > var_af01cd69af2d6e5d.priority) {
      var_af01cd69af2d6e5d = oinfo;
    }
  }

  return var_af01cd69af2d6e5d;
}

function outlinegethighestinfoforplayer(var_a180bd51b09ab4ad, player) {
  var_af01cd69af2d6e5d = undefined;

  if(!isDefined(var_a180bd51b09ab4ad.outlines) || var_a180bd51b09ab4ad.outlines.size == 0) {
    return var_af01cd69af2d6e5d;
  }

  foreach(oinfo in var_a180bd51b09ab4ad.outlines) {
    if(!isDefined(oinfo) || oinfo.isdisabled) {
      continue;
    }

    if(arraycontains(oinfo.playersvisibleto, player) && (!isDefined(var_af01cd69af2d6e5d) || oinfo.priority > var_af01cd69af2d6e5d.priority)) {
      var_af01cd69af2d6e5d = oinfo;
    }
  }

  return var_af01cd69af2d6e5d;
}

function outlinegenerateuniqueid() {
  assert(isDefined(level.outlineids), "<dev string:x2e0>");
  level.outlineids++;
  return level.outlineids;
}

function outlineprioritygroupmap(prioritygroup) {
  if(!isxhash(prioritygroup)) {
    assert(0, prioritygroup);
    prioritygroup = getxhash(prioritygroup);
  }

  priority = undefined;

  switch (prioritygroup) {
    case #"lowest":
      priority = 0;
      break;
    case #"level_script":
      priority = 1;
      break;
    case #"equipment_lesser":
      priority = 2;
      break;
    case #"perk_lesser":
      priority = 3;
      break;
    case #"equipment":
      priority = 4;
      break;
    case #"perk":
      priority = 5;
      break;
    case #"perk_superior":
      priority = 6;
      break;
    case #"killstreak":
      priority = 7;
      break;
    case #"killstreak_personal":
      priority = 8;
      break;
    case #"laststand":
      priority = 9;
      break;
    case #"top":
      priority = 10;
      break;
    default:
      assertmsg("<dev string:x332>" + getxhashsourcename(prioritygroup));
      priority = 0;
      break;
  }

  return priority;
}

function outlineiddowatch() {
  foreach(index, ent in level.outlineidspending) {
    if(!isDefined(ent)) {
      level.outlineidspending[index] = undefined;
      continue;
    }

    oinfo = ent.outlines[index];

    if(!isDefined(oinfo)) {
      continue;
    }

    if(oinfo.playersvisibletopending.size > 0) {
      if(outlinerefreshpending(ent, index)) {
        level.outlineidspending[index] = undefined;
      }
    }
  }
}

function outlineidswatchpending() {
  while(true) {
    waittillframeend();
    outlineiddowatch();
    waitframe();
  }
}

function outlinerefreshpending(var_a180bd51b09ab4ad, id) {
  oinfo = var_a180bd51b09ab4ad.outlines[id];

  foreach(index, player in oinfo.playersvisibletopending) {
    if(!isDefined(player)) {
      continue;
    }

    if(canoutlineforplayer(player, oinfo)) {
      var_af01cd69af2d6e5d = outlinegethighestinfoforplayer(var_a180bd51b09ab4ad, player);

      if(isDefined(var_af01cd69af2d6e5d) && var_af01cd69af2d6e5d.hudoutlineassetname != "invisible") {
        var_a180bd51b09ab4ad hudoutlineenableforclient(player, var_af01cd69af2d6e5d.hudoutlineassetname);
      } else {
        var_a180bd51b09ab4ad hudoutlinedisableforclient(player);
      }

      oinfo.playersvisibletopending[index] = undefined;
    }
  }

  oinfo.playersvisibletopending = function_5713d46873b29625(oinfo.playersvisibletopending);

  if(oinfo.playersvisibletopending.size == 0) {
    if(oinfo.isdisabled) {
      var_a180bd51b09ab4ad.outlines[id] = undefined;
    }

    if(var_a180bd51b09ab4ad.outlines.size == 0) {
      outlineremovefromgloballist(var_a180bd51b09ab4ad);
    }

    return true;
  }

  return false;
}

function canoutlineforplayer(player, oinfo) {
  return player.sessionstate != "spectator" || oinfo.var_dee59419df84c9c4;
}

function function_26073654bc62492c(var_e9422b6288315136, prioritygroup) {
  foreach(operator in var_e9422b6288315136) {
    hudoutline_enable_internal(operator, prioritygroup);
  }
}

function _hudoutlineenableforclient(client, hudoutlineassetname) {
  if(hudoutlineassetname == "invisible") {
    self hudoutlinedisableforclient(client);
    return;
  }

  self hudoutlineenableforclient(client, hudoutlineassetname);
}

function _hudoutlineenableforclients(clientarray, hudoutlineassetname) {
  if(hudoutlineassetname == "invisible") {
    self hudoutlinedisableforclients(clientarray);
    return;
  }

  self hudoutlineenableforclients(clientarray, hudoutlineassetname);
}