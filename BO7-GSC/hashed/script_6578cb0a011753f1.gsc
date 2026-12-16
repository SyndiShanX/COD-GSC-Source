/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6578cb0a011753f1.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_26ccbfe3954cacf4;
#using script_2b062cc62170d7a8;
#using script_49e4a4c208f44b76;
#using script_6276e85e5a96fa38;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace squads;

function init() {
  level.maxsquadsize = getdvarint(@ "party_maxsquadsize", 1);

  if(level.maxsquadsize && squad_utility::function_1df8c3bebd512a8c()) {
    if(level.maxteamsize <= 0) {
      assertmsg("<dev string:x24>" + level.maxsquadsize + "<dev string:x4b>" + level.maxteamsize + "<dev string:x51>");
    }

    level.maxsquadsize = level.maxteamsize;
    setDvar(@ "party_maxsquadsize", level.maxsquadsize);
  }

  if(game_utility::function_36ce69a7be195555()) {
    level.maxsquadsize = 4;
    setDvar(@ "party_maxsquadsize", level.maxsquadsize);
  }

  level.var_5546a9560c56fa0a = getdvarint(@ "hash_588ca000194bdbe1", level.maxsquadsize);
  level.usesquadleader = getdvarint(@ "hash_56fe5e64db58eb48", 1);

  level.var_b99dac3912071e99 = getdvarint(@ "hash_6768193fa3f95ba5", 0) != 0 ? 1 : undefined;

  level.var_4b6819fa0e2f84d = squad_utility::function_9019b69d85af20ec();

  if(squad_utility::shouldmodesetsquads()) {
    initsquaddata();
  }

  if(bots_util::function_deef484b5b3a3977()) {
    function_53ad6e8a25bde280(level.maxsquadsize);
  }
}

function initsquaddata() {
  level.squaddata = [];

  foreach(entry in level.teamnamelist) {
    level.squaddata[entry] = [];
  }

  level thread debugprintsquads();
}

function setsquad(team, index) {
  if(!squad_utility::shouldmodesetsquads()) {
    return;
  }

  if(!isDefined(team) || team == "spectator" || team == "codcaster") {
    return;
  }

  if(level.var_b99dac3912071e99 && !level.gametypebundle.var_4cb896e680dd00d3) {
    requestnewsquad(team, 0, 0);
    return;
  }

  if(level.gametypebundle.var_8d10b76ca727a4f7 || getdvarint(@ "scr_assign_squad_from_team", 0)) {
    teamindex = 0;

    foreach(index, name in level.teamnamelist) {
      if(name == team) {
        teamindex = index;
        break;
      }
    }

    joinsquad(team, teamindex);
    return;
  }

  if(utility::issharedfuncdefined(#"hash_d93593ad5fed1f13", #"hash_53643456c5b72b8f")) {
    if(utility::callsharedfunc(#"hash_d93593ad5fed1f13", #"hash_53643456c5b72b8f", team, index)) {
      return;
    } else {
      assertmsg("<dev string:x69>");
    }
  }

  if(isbot(self) && isDefined(self.bot_squad)) {
    var_50e1551de4e653d2 = self.bot_squad != -1;
  } else {
    var_50e1551de4e653d2 = self.sessionsquadid != -1;
  }

  if(level.matchmakingmatch && var_50e1551de4e653d2 && getdvarint(@ "hash_6595c001520e3eec", 0) != 1) {
    if(!isDefined(index)) {
      if(isbot(self) && isDefined(self.bot_squad)) {
        index = self.bot_squad;
      } else {
        index = self.sessionsquadid;
      }
    }

    self.squadassignedfromlobby = 1;
    joinsquad(team, index);
    return;
  }

  allowsquadfill = 1;

  if(isDefined(level.var_1435a39bf6ab2566)) {
    allowsquadfill = [[level.var_1435a39bf6ab2566]](self);
  }

  if(level.matchmakingmatch && getdvarint(@ "scr_bypass_fireteam_squads", 0) != 1) {
    var_e4e53ce53e45ade5 = istrue(level.var_6788c60cdda51416);
    fireteammembers = self getfireteammembers();

    if(fireteammembers.size > 0) {
      squadindex = undefined;

      foreach(member in fireteammembers) {
        if(isDefined(member) && member.sessionsquadid != -1) {
          squadindex = member.sessionsquadid;
          break;
        }
      }

      if(isDefined(squadindex)) {
        joinsquad(team, squadindex);

        if(self isfireteamleader() && var_e4e53ce53e45ade5) {
          data = level.squaddata[team][squadindex];
          data.allowfill = allowsquadfill;
        }

        return;
      }
    }

    if(self getprivatepartysize() > 1) {
      requestnewsquad(team, 1, var_e4e53ce53e45ade5);
      return;
    }
  }

  foreach(squad in level.squaddata[team]) {
    if(!squad.allowfill) {
      continue;
    }

    if(squad.players.size >= level.var_5546a9560c56fa0a) {
      continue;
    }

    if(level.matchmakingmatch) {
      if(squad.isfireteam && squad.players[0] getprivatepartysize() > squad.players.size) {
        continue;
      }
    }

    joinsquad(team, squad.index);
    return;
  }

  requestnewsquad(team, 0, allowsquadfill);
}

function createsquad(team, index) {
  if(!isDefined(level.uniquesquadid)) {
    level.uniquesquadid = 0;
  }

  if(!isDefined(index)) {
    index = level.uniquesquadid;
  }

  data = spawnStruct();
  data.index = index;
  data.team = team;
  data.isfireteam = 0;
  data.allowfill = 1;
  data.players = [];
  data.squadleader = undefined;
  data.skydivezoneindex = undefined;
  data.properties = [];

  if(!isDefined(level.squaddata[team])) {
    level.squaddata[team] = [];
  }

  level.squaddata[team][index] = data;

  if(index >= level.uniquesquadid) {
    level.uniquesquadid = index + 1;
  }

  if(getdvarint(@ "hash_e1cce0c7778e6dd3", 0)) {
    logstring("[SQUAD DEBUG] Squad created. team: " + team + ", Session Squad ID: " + index);
  }

  callback::callback(#"squad_created", data);
  return index;
}

function freesquadindex(team, index) {
  level.squaddata[team][index] = undefined;

  if(bots_util::function_deef484b5b3a3977()) {
    function_28a2dfb42f7f365d(team, index);
  }

  if(getdvarint(@ "hash_e1cce0c7778e6dd3", 0)) {
    logstring("[SQUAD DEBUG] Squad freed. team: " + team + ", Session Squad ID: " + index);
  }
}

function requestnewsquad(team, isfireteam, allowfill) {
  index = createsquad(team);
  data = level.squaddata[team][index];
  data.infil = undefined;

  if(isDefined(isfireteam)) {
    data.isfireteam = isfireteam;
  }

  if(isDefined(allowfill)) {
    data.allowfill = allowfill;
  }

  if(bots_util::function_deef484b5b3a3977()) {
    botcreatesquad(team, index, data.isfireteam, data.allowfill);
  }

  joinsquad(team, index);
}

function joinsquad(team, index, var_2f082644759b1a3a = undefined) {
  assert(isDefined(team), "<dev string:x117>");
  assert(isDefined(index), "<dev string:x132>");

  if(!isDefined(level.squaddata[team][index])) {
    createsquad(team, index);
  }

  squad = level.squaddata[team][index];
  self.sessionsquadid = index;
  self.sessionuimemberindex = function_c67622f2aedab761(team, index, var_2f082644759b1a3a);

  if(!isDefined(squad.players)) {
    squad.players = [];
  }

  squad.players[squad.players.size] = self;

  if(isDefined(self.sessionuimemberindex) && bots_util::function_deef484b5b3a3977()) {
    function_113d685974b8b7f7(team, index, self);
  }

  choosesquadleader(team, index);

  if(getdvarint(@ "hash_e1cce0c7778e6dd3", 0)) {
    logstring("[SQUAD DEBUG] Player joined squad. Player: " + self.name + ", Session Squad ID: " + self.sessionsquadid + ", Session UI Member Index: " + self.sessionuimemberindex);
  }

  namespace_9fd3ecf626067599::onplayerjoinsquad(self);
  callback::callback(#"hash_cc06eb1d45f33a0c", {
    #memberindex: self.sessionuimemberindex, #index: self.sessionsquadid, #team: team, #squad: squad
  });
  self notify(#"hash_fff41076fbf31219");
}

function leavesquad(team, index) {
  if(!squad_utility::shouldmodesetsquads()) {
    return;
  }

  if(!isDefined(team) || team == "spectator" || team == "codcaster" || !(isDefined(index) && isDefined(level.squaddata))) {
    return;
  }

  assert(isDefined(level.squaddata[team][index]), "<dev string:x14e>");

  if(!isDefined(level.squaddata[team][index])) {
    return;
  }

  if(!arraycontains(level.squaddata[team][index].players, self)) {
    return;
  }

  if(bots_util::function_deef484b5b3a3977()) {
    function_3201b14d5a99ab30(team, index, self);
  }

  self notify(#"hash_15c5862c51fba0f9");

  if(level.squaddata[team][index].players.size == 1 && !manager::function_4dfbc17508653434(team, index)) {
    freesquadindex(team, index);
    callback::callback(#"hash_cef9136f9b434dc1", {
      #memberindex: self.sessionuimemberindex, #index: index, #team: team
    });
    return;
  }

  if(getdvarint(@ "hash_e1cce0c7778e6dd3", 0)) {
    logstring("[SQUAD DEBUG] PLayer leaving squad. Player: " + self.name + ", Session Squad ID: " + index + ", Session UI Member Index: " + self.sessionuimemberindex);
  }

  self.var_64f4581741c21af7 = self.sessionuimemberindex;
  self.sessionuimemberindex = -1;
  var_c2355e23a8e977cc = 0;
  squadleader = squad_utility::getsquadleader(team, index);

  if(level.usesquadleader && squadleader == self) {
    level.squaddata[team][index].squadleader = undefined;
    var_c2355e23a8e977cc = 1;

    foreach(player in level.squaddata[team][index].players) {
      player setclientomnvar("ui_squad_leader", undefined);
    }
  }

  namespace_9fd3ecf626067599::function_3efb30390246d5d1(self);
  callback::callback(#"hash_cef9136f9b434dc1", {
    #memberindex: self.var_64f4581741c21af7, #index: index, #team: team
  });
  level.squaddata[team][index].players = arrayremove(level.squaddata[team][index].players, self);

  if(var_c2355e23a8e977cc) {
    squadmembers = arrayrandomize(level.squaddata[team][index].players);

    foreach(player in squadmembers) {
      if(isDefined(player)) {
        player choosesquadleader(team, index);
        break;
      }
    }
  }
}

function function_bbd7c5f24d46f0c4() {
  if(utility::issharedfuncdefined(#"hash_d93593ad5fed1f13", #"isenabled") && [[utility::getsharedfunc(#"hash_d93593ad5fed1f13", #"isenabled")]]()) {
    if(utility::issharedfuncdefined(#"hash_d93593ad5fed1f13", #"getmaxassimilationteamsize")) {
      return [[utility::getsharedfunc(#"hash_d93593ad5fed1f13", #"getmaxassimilationteamsize")]]();
    }

    return;
  }

  return level.maxsquadsize;
}

function function_c67622f2aedab761(team, index, var_2f082644759b1a3a = undefined) {
  availableindices = [];

  for(i = 0; i < function_bbd7c5f24d46f0c4(); i++) {
    availableindices[i] = 1;
  }

  var_a804d1ae567d34c9 = 0;

  foreach(player in level.squaddata[team][index].players) {
    if(player.sessionuimemberindex >= 0) {
      availableindices[player.sessionuimemberindex] = 0;
      var_a804d1ae567d34c9++;
    }
  }

  if(availableindices[var_2f082644759b1a3a]) {
    return var_2f082644759b1a3a;
  }

  foreach(index, isavailable in availableindices) {
    if(isavailable) {
      return index;
    }
  }

  assertmsg("<dev string:x171>" + availableindices.size + "<dev string:x1c0>" + var_a804d1ae567d34c9);
}

function changesquad(team, oldteam, index) {
  if(self.sessionsquadid == index) {
    return;
  }

  leavesquad(oldteam, self.sessionsquadid);
  joinsquad(team, index);
}

function updatesquadomnvars(team, squadindex) {
  if(!squad_utility::shouldmodesetsquads() || !isDefined(level.squaddata)) {
    return;
  }

  squadleader = squad_utility::getsquadleader(team, squadindex);

  foreach(player in level.squaddata[team][squadindex].players) {
    var_f3c45eaf798c26a8 = squadindex;
    var_f3c45eaf798c26a8 += level.squaddata[team][squadindex].players.size << 5;

    if(squadleader == player) {
      var_f3c45eaf798c26a8 += 256;
    }

    if(level.var_4e89c723992b4c6a) {
      continue;
    }

    player setclientomnvar("ui_squad_data", var_f3c45eaf798c26a8);

    if(level.gametype == "arm" || level.gametype == "conflict" || level.gametype == "arena" || level.gametype == "brtdm" || level.gametype == "fireteam") {
      var_741da53773cce663 = player.game_extrainfo & 65528;
      player.game_extrainfo = var_741da53773cce663 | player.sessionuimemberindex + 1;

      if(squadleader == player) {
        player.game_extrainfo |= 16384;
      } else {
        player.game_extrainfo &= ~16384;
      }

      var_7537c026e38eaac1 = player getentitynumber();

      if(squadleader == player) {
        var_7537c026e38eaac1 += 2048;
      }

      if(isalive(player)) {
        var_7537c026e38eaac1 += 4096;
      }

      player setclientomnvar("ui_arm_squadmember_0", var_7537c026e38eaac1);
      mates = arrayremove(level.squaddata[team][squadindex].players, player);

      for(i = 0; i < 3; i++) {
        mate = mates[i];

        if(isDefined(mate)) {
          var_7537c026e38eaac1 = mate getentitynumber();

          if(squadleader == mate) {
            var_7537c026e38eaac1 += 2048;
          }

          if(isalive(mate)) {
            var_7537c026e38eaac1 += 4096;
          }
        } else {
          var_7537c026e38eaac1 = -1;
        }

        player setclientomnvar("ui_arm_squadmember_" + i + 1, var_7537c026e38eaac1);
      }
    }
  }
}

function function_69cf2efe88610e4f() {
  return isbrgamemode() || game_utility::function_ece5a05594bcd651();
}

function isvalidplayer(player) {
  if(game_utility::function_ece5a05594bcd651()) {
    return (player && (!flags::gameflag("prematch_done") || isalive(player)));
  }

  return isDefined(player);
}

function choosesquadleader(team, index) {
  if(!level.usesquadleader) {
    return;
  }

  var_5543c29439cfbd9f = 0;

  if(level.matchmakingmatch) {
    fireteammembers = self getfireteammembers();

    if(fireteammembers.size > 0) {
      var_5543c29439cfbd9f = self isfireteamleader();
    }
  }

  candidate = self;
  currentleader = squad_utility::getsquadleader(team, index);

  if(!var_5543c29439cfbd9f) {
    if(function_69cf2efe88610e4f()) {
      if(isvalidplayer(currentleader) && !isai(currentleader)) {
        return;
      }

      if(isai(candidate)) {
        var_7229579e321d0c56 = 0;

        foreach(player in level.squaddata[team][index].players) {
          if(!isvalidplayer(player)) {
            continue;
          }

          if(!isai(player) || game_utility::function_ece5a05594bcd651() && isautopilot(player)) {
            candidate = player;
            var_7229579e321d0c56 = 1;

            if(!isai(player)) {
              break;
            }
          }
        }

        if(!var_7229579e321d0c56 && isvalidplayer(currentleader)) {
          return;
        }
      }
    } else if(isvalidplayer(currentleader)) {
      return;
    }
  }

  level.squaddata[team][index].squadleader = candidate;

  if(bots_util::function_deef484b5b3a3977()) {
    function_1ed30c5a51142384(team, index, candidate);
  }

  foreach(player in level.squaddata[team][index].players) {
    player setclientomnvar("ui_squad_leader", candidate);
  }
}

function debugprintsquads() {
  stepy = 25;

  while(true) {
    if(getdvarint(@ "scr_debug_squads", 0) == 1 && isDefined(level.squaddata)) {
      startx = 800;
      starty = 25;
      linecount = 1;
      printtoscreen2d(startx, starty, "<dev string:x1d3>", (1, 1, 1), 1);

      foreach(team, squadarray in level.squaddata) {
        linecount = 1;
        printtoscreen2d(startx, starty + stepy * linecount, "<dev string:x1de>" + team, (1, 1, 1), 1);
        linecount++;

        foreach(squad in squadarray) {
          color = (1, 1, 1);

          if(isDefined(squad.activemission)) {
            color = (1, 1, 0);
          }

          printtoscreen2d(startx + 25, starty + stepy * linecount, "<dev string:x1e5>" + squad.index, color, 1);
          linecount++;

          foreach(player in squad.players) {
            color = (1, 1, 1);

            if(player.squadassignedfromlobby) {
              color = (0, 1, 0);
            }

            printtoscreen2d(startx + 50, starty + stepy * linecount, player.name, color, 1);
            linecount++;
          }
        }

        startx += 200;
      }
    }

    waitframe();
  }
}

function getsquaddata(team, sessionsquadid, property) {
  assert(isDefined(level.squaddata[team][sessionsquadid]), "<dev string:x1ed>" + team + "<dev string:x208>" + sessionsquadid + "<dev string:x20b>");
  assert(function_eee6396d37a87f96(team, sessionsquadid, property), "<dev string:x1ed>" + team + "<dev string:x208>" + sessionsquadid + "<dev string:x208>" + property + "<dev string:x20b>");

  if(isDefined(level.squaddata[team][sessionsquadid]) && isDefined(level.squaddata[team][sessionsquadid].properties[property])) {
    return level.squaddata[team][sessionsquadid].properties[property];
  }

  return;
}

function function_9f63a83550fcfd48(team, sessionsquadid, property, value) {
  assert(isDefined(level.squaddata[team][sessionsquadid]), "<dev string:x1ed>" + team + "<dev string:x208>" + sessionsquadid + "<dev string:x20b>");
  assert(isDefined(value), "<dev string:x20d>");
  level.squaddata[team][sessionsquadid].properties[property] = value;
}

function function_eee6396d37a87f96(team, sessionsquadid, property) {
  assert(isDefined(level.squaddata[team][sessionsquadid]), "<dev string:x1ed>" + team + "<dev string:x208>" + sessionsquadid + "<dev string:x20b>");

  if(!isDefined(level.squaddata[team][sessionsquadid].properties)) {
    return false;
  }

  return isDefined(level.squaddata[team][sessionsquadid].properties[property]);
}

function function_53d0f06555f0036b() {
  squadmemberindex = self.sessionuimemberindex;

  if(!(isDefined(squadmemberindex) && isDefined(self.team)) || self.isdisconnecting || squadmemberindex >= level.maxsquadsize) {
    squadmemberindex = undefined;
  }

  squadmates = level.teamdata[self.team]["players"];

  if(isDefined(level.squaddata[self.team][self.sessionsquadid])) {
    squadmates = level.squaddata[self.team][self.sessionsquadid].players;
  }

  return [squadmemberindex, squadmates];
}