/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\spectating.gsc
**************************************/

#using script_194f8050b4a6d3a1;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_60e83c26eb0cc317;
#using script_76a9469bdb2c8bb1;
#using script_96c87e3da36868b;
#using scripts\common\utility;
#using scripts\mp\codcaster_utils;
#using scripts\mp\flags;
#using scripts\mp\playerlogic;

#namespace spectating;

function init() {
  foreach(entry in level.teamnamelist) {
    level.spectateoverride[entry] = spawnStruct();
  }

  lui_game_event_aggregator::registeronluieventcallback(&freecamcallback);
  join_team_aggregator::registeronplayerjointeamcallback(&onjoinedteam);

  if(getdvarint(@ "hash_242c4deac00b8e5b", 0) != 0) {
    level thread getlevelmlgcams();
  }
}

function createmlgcamobject(icon, followrotation) {
  precacheshader(icon);
  camera = spawn("script_model", (0, 0, 0));
  camera setModel("tag_origin");
  camera.angles = (0, 0, 0);
  return camera;
}

function setlevelmlgcam(index, csvfile) {
  tableindex = index;

  if(tableindex >= 4) {
    tableindex -= 4;
  }

  mapname = tolower(getDvar(@ "g_mapname"));
  var_a735afa97861decd = tablelookup(csvfile, 0, mapname, tableindex * 2 + 1);

  if(var_a735afa97861decd != "") {
    var_5ba913b0e8f027c3 = index + 1;

    if(index >= 5) {
      var_5ba913b0e8f027c3 -= 4;
    }

    level.cameramapobjs[index] = createmlgcamobject("compass_icon_codcaster_cam", 1);
    level.numbermapobjs[index] = createmlgcamobject("compass_icon_codcaster_num" + var_5ba913b0e8f027c3, 0);
    var_80f012aa18050aaf = tablelookup(csvfile, 0, mapname, tableindex * 2 + 2);
    level.camerapos[index] = getcameravecorang(var_a735afa97861decd);
    level.cameraang[index] = getcameravecorang(var_80f012aa18050aaf);
    level.camerahighestindex = index;
  }
}

function getlevelmlgcams() {
  while(!isDefined(level.objectiveidpool)) {
    waitframe();
  }

  csvfile = "mp/CameraPositions";
  var_9badc4593d1a11b2 = csvfile + "_" + game_utility::getgametype() + ".csv";
  csvfile += ".csv";
  level.cameramapobjs = [];
  level.numbermapobjs = [];

  for(index = 0; index < 4; index++) {
    setlevelmlgcam(index, csvfile);
  }

  for(index = 4; index < 8; index++) {
    setlevelmlgcam(index, var_9badc4593d1a11b2);
  }
}

function getcameravecorang(elementstring) {
  var_33965ef43072da7d = strtok(elementstring, " ");
  var_62cf2b97bbce5e06 = (0, 0, 0);

  if(isDefined(var_33965ef43072da7d[0]) && isDefined(var_33965ef43072da7d[1]) && isDefined(var_33965ef43072da7d[2])) {
    var_62cf2b97bbce5e06 = (int(var_33965ef43072da7d[0]), int(var_33965ef43072da7d[1]), int(var_33965ef43072da7d[2]));
  }

  return var_62cf2b97bbce5e06;
}

function onjoinedteam(player) {
  player setspectatepermissions();
}

function onjoinedspectators(player) {
  if(!isDefined(player)) {
    return;
  }

  player thread onspectatingclient();
  player thread onspectatingmlgcamera();
  player setspectatepermissions();
  player setclientomnvar("ui_callout_area_id", -1);

  if(player iscodcaster() || player.pers["codcaster"]) {
    player setcodcaster(1);
    player thread function_750d4ae5d7cf730b();
    player thread autoattachtoplayer();
    player thread saveendgamelocals();
  }
}

function onspectatingclient() {
  self endon(#"disconnect");
  self endon(#"joined_team");

  for(;;) {
    self waittill(#"spectating_cycle");
    player = self getspectatingplayer();

    if(isDefined(player)) {
      if(isDefined(player.calloutarea)) {
        areaid = level.calloutglobals.areaidmap[player.calloutarea];
        self setclientomnvar("ui_callout_area_id", areaid);
      }
    }
  }
}

function onspectatingmlgcamera() {
  self endon(#"disconnect");
  self endon(#"joined_team");

  for(;;) {
    self waittill(#"spectating_mlg_camera");
    selectedcamera = self getmlgselectedcamera();

    if(self iscodcaster() || self.pers["codcaster"]) {
      if(isDefined(selectedcamera)) {
        self setclientomnvar("ui_callout_area_id", -1);
      }
    }
  }
}

function freecamcallback(channel, view) {
  if(channel == "mlg_view_change") {
    playerlogic::resetuidvarsonspectate();
  }
}

function updatespectatesettings(instanceid) {
  level endon(#"game_ended");

  for(index = 0; index < level.players.size; index++) {
    level.players[index] setspectatepermissions(undefined, instanceid);
  }
}

function autoattachtoplayer() {
  self endon(#"disconnect");
  self endon(#"game_ended");
  self endon(#"spectating_mlg_camera");
  level utility::waittill_any("prematch_started", "prematch_done", "start_mode_setup", "infil_started");
  level.lastspectatedplayer = game["lastSpectatedPlayer"];

  for(;;) {
    selectedclientnum = undefined;

    if(!self iscodcaster() || self isspectatingplayer() || self ismlgfreecamenabled() || self ismlgaerialcamenabled()) {
      break;
    }

    if(level.players.size > 1) {
      if(level.currentround > 1 && isDefined(level.lastspectatedplayer)) {
        selectedclientnum = level.lastspectatedplayer;
      } else {
        foreach(entry in level.teamnamelist) {
          aliveplayers = teams::getfriendlyplayers(entry, 1);

          if(aliveplayers.size > 0) {
            selectedclientnum = player::getlowestclientnum(aliveplayers, 1);
          }
        }
      }

      if(isDefined(selectedclientnum)) {
        self spectateclientnum(selectedclientnum);
        break;
      }
    }

    wait 1;
  }
}

function function_750d4ae5d7cf730b() {
  self endon(#"joined_team");
  self endon(#"disconnect");
  self.iswatchingcodcasterball = 0;
  self.codcasterballcamfollow = undefined;
  self.spectatingplayerbeforeballcam = undefined;

  for(;;) {
    if(self iscodcaster() && self isspectatingplayer()) {
      player = self getspectatingplayer();

      if(isDefined(player)) {
        level.lastspectatedplayer = player.clientid;
      }

      player codcaster_utils::function_ba4d0515f8c36de2(self);
    }

    wait 0.05;
  }
}

function saveendgamelocals() {
  level waittill(#"game_ended");
  game["lastSpectatedPlayer"] = level.lastspectatedplayer;
}

function setspectatepermissions(gameended, var_9ce2956d554dac7a) {
  if(level.var_37f76e0d23d783e4 ?? namespace_21da256f336c698f::is_enabled()) {
    var_e8b77a42a12f4bfc = var_9ce2956d554dac7a == self.instanceid;

    if(!var_e8b77a42a12f4bfc && (namespace_21da256f336c698f::function_f0d5c9bf7a35bc2a(self.instanceid) || game["eliminated"][self.team])) {
      if(level.teambased) {
        self allowspectateteam(self.team, 0);
        self allowspectateteam("freelook", 0);
        self allowspectateteam("none", 0);
        var_e6b6bccb6c42c2af = namespace_21da256f336c698f::function_d0272ccf0c914931(self.instanceid);

        foreach(entry in level.teamnamelist) {
          instanceid = namespace_21da256f336c698f::function_48809435535d9dec(entry);

          if(namespace_21da256f336c698f::function_f0d5c9bf7a35bc2a(instanceid)) {
            self allowspectateteam(entry, 0);
            continue;
          }

          self allowspectateteam(entry, 1);
        }
      }

      player::updatesessionstate("spectator");
      return;
    }
  }

  if(level.gameended && gettime() - level.gameendtime >= 2000 && !level.postgameexfil) {
    if(level.teambased) {
      foreach(entry in level.teamnamelist) {
        self allowspectateteam(entry, 0);
      }
    }

    self allowspectateteam("freelook", 0);
    self allowspectateteam("none", 1);
    return;
  }

  spectatetype = getmatchrulesdata("commonOption", "spectateModeAllowed");

  if(getdvarint(@ "hash_e32ebdbb97a1ec4e", 0) == 1) {
    spectatetype = 2;
  }

  if(self iscodcaster()) {
    spectatetype = 2;
  }

  if(self.inspawncamera || isDefined(self.setspawnpoint) && playerlogic::mayspawn()) {
    spectatetype = 0;
  }

  if(gameended) {
    spectatetype = 2;
  }

  if(level.disablespectate) {
    spectatetype = 0;
  }

  team = self.sessionteam;

  switch (spectatetype) {
    case 0:
      setdisabled();
      break;
    case 1:
      self notify(#"hash_ac2c85ed6cf507ac");

      if(team != "spectator" && team != "codcaster") {
        if(level.gametype == "sd" || level.gametype == "arena") {
          if(team == "allies") {
            self setclientomnvar("ui_team_before_spectating", 1);
          } else if(team == "axis") {
            self setclientomnvar("ui_team_before_spectating", 2);
          }
        }

        setteamorplayeronly(team);
      } else if(isDefined(self.pers["last_team"])) {
        if(level.gametype == "sd" || level.gametype == "arena") {
          if(self.pers["last_team"] == "allies") {
            self setclientomnvar("ui_team_before_spectating", 1);
          } else if(self.pers["last_team"] == "axis") {
            self setclientomnvar("ui_team_before_spectating", 2);
          }
        }

        team = self.pers["last_team"];
        setteamorplayeronly(team);
      } else if(level.prematchstarted) {
        randidx = randomint(level.teamnamelist.size);
        setteamorplayeronly(level.teamnamelist[randidx]);

        if(level.gametype == "sd" || level.gametype == "arena") {
          self setclientomnvar("ui_team_before_spectating", randidx);
        }
      } else {
        setteamorplayeronly("allies");

        if(level.gametype == "sd" || level.gametype == "arena") {
          self setclientomnvar("ui_team_before_spectating", 1);
        }

        thread waitforgamestartspectate();
        return;
      }

      break;
    case 2:
      setfreelook(gameended);
      break;
    case 3:
      if(team == "spectator" || team == "codcaster") {
        setfreelook();
      } else {
        setteamorplayeronly(team);
      }

      break;
  }

  if(team_utility::isgameplayteam(team)) {
    if(level.spectateoverride[team].allowfreespectate) {
      self allowspectateteam("freelook", 1);
    }

    if(level.spectateoverride[team].allowenemyspectate) {
      enemyteams = team_utility::getenemyteams(team);

      foreach(entry in enemyteams) {
        self allowspectateteam(entry, 1);
      }
    }
  }

  var_3b8df423e0822a90 = game_utility_mp::privatematch() && isbrgamemode();

  if(getdvarint(@ "hash_f7fccc8ff6925d24", 0) != 0) {
    var_3b8df423e0822a90 = 1;
  }

  if(var_3b8df423e0822a90 && (self.sessionteam == "spectator" || self.sessionteam == "codcaster")) {
    foreach(entry in level.teamnamelist) {
      if(!team_utility::isgameplayteam(entry)) {
        continue;
      }

      self allowspectateteam(entry, 1);
    }

    player::updatesessionstate("spectator");
  }
}

function waitforgamestartspectate() {
  self endon(#"hash_ac2c85ed6cf507ac");
  self endon(#"disconnect");
  level waittill(#"prematch_started");
  thread setspectatepermissions();
}

function setdisabled() {
  self allowspectateteam("freelook", 0);
  self allowspectateteam("none", 0);

  foreach(entry in level.teamnamelist) {
    self allowspectateteam(entry, 0);
  }
}

function setteamorplayeronly(team) {
  self allowspectateteam("freelook", 0);

  if(level.teambased) {
    self allowspectateteam("none", 0);

    foreach(entry in level.teamnamelist) {
      if(team == entry) {
        self allowspectateteam(entry, 1);
        continue;
      }

      self allowspectateteam(entry, 0);
    }

    return;
  }

  self allowspectateteam("none", 1);

  foreach(entry in level.teamnamelist) {
    self allowspectateteam(entry, 1);
  }
}

function setfreelook(gameended) {
  self allowspectateteam("freelook", 1);
  self allowspectateteam("none", 1);

  if(flags::gameflag("prematch_done")) {
    foreach(entry in level.teamnamelist) {
      self allowspectateteam(entry, 1);
    }

    if(gameended) {
      thread playerlogic::spawnspectator(undefined, undefined, 1);
    }

    return;
  }

  if(self iscodcaster()) {
    self allowspectateteam("allies", 1);
    self allowspectateteam("axis", 1);
    thread waitforgamestartspectate();
    return;
  }

  team = self.sessionteam;

  if(self == level.players[0] || team == "spectator" || team == "codcaster") {
    self allowspectateteam("allies", 1);
    self allowspectateteam("axis", 0);
    thread waitforgamestartspectate();
  }
}