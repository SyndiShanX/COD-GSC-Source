/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_infils_legacy.gsc
********************************************************/

#using scripts\mp\br\gametypes\br_gulag.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_vehicles.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_utility.gsc;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using script_4ee44c794c53009e;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\common\equipment\throwing_knife.gsc;
#using scripts\mp\br\gametypes\br_infils_util.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using script_76a9469bdb2c8bb1;
#using script_7b1e082b2533e255;
#using scripts\common\damage_effects;
#using scripts\common\utility;
#using scripts\mp\deathicons;
#using scripts\mp\flags;
#using scripts\mp\music_and_dialog;
#using scripts\mp\playerlogic;

#namespace br_infils_legacy;

function init() {
  var_cf5e8d9c0f9209e9 = utility::issharedfuncdefined(#"gametype", #"infilsequence");
  level.var_bb14cfd60cc8058 = getdvarint(@ "hash_c4a4576c5ca4960", 0) || var_cf5e8d9c0f9209e9;

  if(!isDefined(level.var_b1379eb981109690)) {
    level.var_b1379eb981109690 = spawnStruct();
  }
}

function function_bb14cfd60cc8058() {
  return level.var_bb14cfd60cc8058;
}

function main() {
  if(getdvarint(@ "hash_e6afce2cf5cf7515") != 0) {
    return;
  }

  init();

  if(!function_bb14cfd60cc8058()) {
    return;
  }

  var_4f36a20c84898388 = getEnt("infil_plane", #script_noteworthy);

  if(isDefined(var_4f36a20c84898388)) {
    var_4f36a20c84898388 hide();
  }

  level.brlatespawnplayer = &latespawnplayer;
  setdvarifuninitialized(@ "hash_4265a52f9f8a703", 1);
  setdvarifuninitialized(@ "hash_8be4acc5eebb19ca", 1);
  setdvarifuninitialized(@ "hash_e65dc975d6fcfca0", 0);
  level._effect["vfx_br_ac130_clouds"] = loadfxasset("vfx_iw8_br_gameplay_infil_ac130_clouds");
  level._effect["vfx_br_infil_cloud_anim"] = loadfxasset("vfx_iw8_br_gameplay_infil_cloud_anim");
}

function function_48b822fa69cfe126() {
  if(!function_bb14cfd60cc8058()) {
    return;
  }

  c130pathstruct = undefined;

  if(!level.br_infils_disabled && !level.var_32cd3f9427fdc5d9) {
    if(utility::issharedfuncdefined(#"gametype", #"createc130pathstruct")) {
      c130pathstruct = utility::callsharedfunc(#"gametype", #"createc130pathstruct");
    } else {
      c130pathstruct = br_c130::createtestc130path();
    }
  }

  level.var_b1379eb981109690.c130pathstruct = c130pathstruct;
}

function postprematch() {
  if(!function_bb14cfd60cc8058()) {
    return;
  }

  level.br_c130spawndone = 0;
  level.br_latejoininfilready = 0;

  if(!level.br_infils_disabled) {
    setdvarifuninitialized(@ "hash_fc6ebbeb3426b854", 0);

    if(utility::issharedfuncdefined(#"gametype", #"infilsequence")) {
      utility::callsharedfunc(#"gametype", #"infilsequence");
    } else {
      players = utility::callsharedfunc(#"gametype", #"hash_d157d0fecf23e86b");
      assert(isDefined(level.var_b1379eb981109690.c130pathstruct));

      if(!getdvarint(@ "hash_fc6ebbeb3426b854", 0)) {
        beginbrc130playeraniminfilsequence(level.var_b1379eb981109690.c130pathstruct, "player", players);
      } else {
        beginbrc130playeraniminfilsequence(level.var_b1379eb981109690.c130pathstruct, "script_model");
      }

      level thread br_c130::waittoplayinfildialog();
    }

    return;
  }

  flags::gameflagset("prematch_fade_done");
  waitframe();
  level.allowprematchdamage = 0;
  players = utility::callsharedfunc(#"gametype", #"hash_d157d0fecf23e86b");

  if(!isDefined(players) || players.size > 0) {
    waitforc130andforcespawnallplayers(players);
  }

  foreach(player in level.players) {
    player.plotarmor = undefined;
  }

  flags::gameflagset("br_ready_to_jump");
}

function latespawnplayer() {
  self endon(#"disconnect");

  if(!function_bb14cfd60cc8058()) {
    return;
  }

  player = self;
  istutorial = br_public::istutorial() || br_public::function_379fb7b09f4ef13e();

  if(getDvar(@ "hash_215446c7a0657e95", "") != "" || istutorial) {
    oldlatespawnplayer();
  } else if(!isalive(player)) {
    infilskipped = istrue(level.br_infils_disabled);
    latejoininfil = !level.br_c130spawndone || !isDefined(level.latejoinersanimstruct);

    if(!infilskipped && latejoininfil) {
      var_860ed27128ac7df2 = isbot(player) && br_public::isbrpracticemode();

      while(!level.br_latejoininfilready && !var_860ed27128ac7df2) {
        if(!var_860ed27128ac7df2) {
          player br::function_db10c8f42ea08ad5();
          player setclientomnvar("ui_br_transition_type", 4);
        }

        wait 0.3;
      }

      player thread latespawnsnatchtoc130();
    } else {
      player.br_isininfil = 0;
      player.br_infilstarted = 1;
      isuibot = player br::function_a29e5f57c1ef9e35();

      if(infilskipped && isbot(player) && !isuibot) {
        player.jumped = 1;
        player playerlogic::addtoalivecount();
      }

      if(!player.alreadyaddedtoalivecount && game_utility::getgametype() == "playground" && !isbot(player)) {
        teams::addtoteamlives(player, player.team);
      }

      if(!br_gametypes::isfeaturedisabled(#"squadleader")) {
        teamplayers = teams::function_d032b36d01bbbab3(player.team, player.sessionsquadid);

        if(!isDefined(teamplayers) || teamplayers.size == 0) {
          teamplayers = [self];
        }

        br_infils_util::setupbrsquadleader(teamplayers);
      }

      if(isuibot) {
        player thread playerlogic::spawnplayer(undefined, 0);
      } else {
        player thread missedinfilplayerhandler();
      }
    }
  } else {
    assertmsg("<dev string:x24>");
  }

  player setclientomnvar("ui_br_transition_type", 0);
  player setclientomnvar("ui_br_extended_load_screen", 0);
}

function oldlatespawnplayer() {
  self endon(#"disconnect");

  if(!function_bb14cfd60cc8058()) {
    return;
  }

  player = self;
  println("<dev string:x6e>");

  if(!isalive(player)) {
    player playerlogic::spawnplayer(0);
  }

  if(!br_gametypes::isfeaturedisabled(#"squadleader")) {
    if(level.teambased) {
      teamplayers = teams::function_d032b36d01bbbab3(player.team, player.sessionsquadid);

      if(!isDefined(teamplayers) || teamplayers.size == 0) {
        teamplayers = [self];
      }

      brsquadleader = br_infils_util::setupbrsquadleader(teamplayers);

      if(isDefined(brsquadleader)) {
        println("<dev string:x8f>");
        br_infils_util::registerbrsquadleaderjumpcommands(brsquadleader);
      } else {
        println("<dev string:xca>");
      }
    } else {
      player br_public::updatebrscoreboardstat("jumpMasterState", 2);
      br_infils_util::registerbrsquadleaderjumpcommands(player);
    }
  }

  player.br_infilstarted = 1;
}

function latespawnsnatchtoc130() {
  player = self;
  player endon(#"disconnect");

  if(!isalive(player)) {
    player.latetoinfil = 1;
    player playerlogic::spawnplayer(0);
  }

  player player_utility::function_dbe5a52a6654a982();
  player player_utility::function_9d378d725bb4831e("br_infils_legacy::lateSpawnSnatchToC130()");
  player.latetoinfil = undefined;
  player freezecontrols(1);

  if(player br_public::isplayerbrsquadleader()) {
    player.infilanimindex = 1;
  }

  if(!isDefined(player.infilanimindex) && level.teambased) {
    teamplayers = teams::function_d032b36d01bbbab3(player.team, player.sessionsquadid);
    possibleindices = [];

    for(i = 0; i < teamplayers.size - 1; i++) {
      possibleindices[i] = i + 2;
    }

    for(i = 0; i < possibleindices.size; i++) {
      used = 0;

      foreach(teamplayer in teamplayers) {
        if(teamplayer != player && teamplayer br_public::isplayerbrsquadleader()) {
          continue;
        }

        if(isDefined(teamplayer.infilanimindex) && isDefined(possibleindices[i]) && teamplayer.infilanimindex == possibleindices[i]) {
          used = 1;
          break;
        }
      }

      if(!used) {
        player.infilanimindex = possibleindices[i];
        break;
      }
    }
  }

  player playerjoininfil();
  player playerlinktopositionent(level.latejoinersanimstruct);
  player.c130 = level.latejoinersanimstruct.movingc130;
  player setOrigin(level.latejoinersanimstruct.movingc130.origin);
  player playerplayinfilloopanim(level.latejoinersanimstruct);
  waitframe();

  if(isDefined(player.team) && level.teambased) {
    teamplayers = teams::function_d032b36d01bbbab3(player.team, player.sessionsquadid);

    foreach(otherplayer in teamplayers) {
      player showtoplayer(otherplayer);
      otherplayer showtoplayer(player);
    }
  }

  if(!isbot(player)) {
    br_c130::orbitcam(level.br_ac130);
  }

  wait 0.5;
  player freezecontrols(0);
  player setclientomnvar("ui_br_transition_type", 0);
  player.br_infilstarted = 1;
}

function playerlinktopositionent(animstruct) {
  if(isai(self) && !self.hasspawned) {
    return;
  }

  if(!isDefined(self.infilanimindex)) {
    self.infilanimindex = 1;
  }

  var_6c53fff8fbaa5143 = "j_prop_" + self.infilanimindex;

  if(isent(animstruct.playerpositionents[var_6c53fff8fbaa5143])) {
    self playerlinkTo(animstruct.playerpositionents[var_6c53fff8fbaa5143], "tag_player");
  }
}

function function_433498e67930440d() {
  return getdvarint(@ "hash_9cea5b03e26fe23", 0);
}

function playinfilplayeranims(animstruct, players) {
  startanimlength = getanimlength(level.br_anim["sdr_mp_infil_ac130_redux_player1"]);

  if(function_433498e67930440d()) {
    startanimlength = 0;
  }

  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    player thread[[level.parachutetakeweaponscb]]();
    player br::playerexecutionsdisable();
    player.c130 = animstruct.movingc130;
    player.plotarmor = 1;
    player playerlinktopositionent(animstruct);
    var_bfab414ffba7d13c = "sdr_mp_infil_ac130_redux_player" + player.infilanimindex;
    player playanimscriptsceneevent("scripted_scene", var_bfab414ffba7d13c);
  }

  wait startanimlength;
  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    player thread playerplayinfilloopanim(animstruct);
  }
}

function playerplayinfilloopanim(animstruct) {
  if(!isDefined(self.infilanimindex)) {
    self.infilanimindex = 1;
  }

  var_bfab414ffba7d13c = "sdr_mp_infil_ac130_loop_pl0" + self.infilanimindex;
  self playanimscriptsceneevent("scripted_scene", var_bfab414ffba7d13c);
  thread watchinfiljumpanim(animstruct);
}

function watchinfiljumpanim(animstruct) {
  self endon(#"death_or_disconnect");

  if(!isDefined(level.infiljumpentsspawned)) {
    level.infiljumpentsspawned = 0;
  }

  self.hasspawnweapons = 0;
  self waittill(#"br_jump");
  teamplayers = teams::function_d032b36d01bbbab3(self.team, self.sessionsquadid);
  jumpplayers = [];

  if(self.jumptype == "leader") {
    foreach(player in teamplayers) {
      if(isDefined(player.infilanimindex)) {
        jumpplayers[jumpplayers.size] = player;
      }
    }
  } else if(self.jumptype == "solo" || self.jumptype == "outOfBounds") {
    jumpplayers = [self];
  }

  var_290547d422ff84bc = jumpplayers.size > 0;

  if(var_290547d422ff84bc) {
    var_d1f48918cfe61df0 = getdvarint(@ "hash_8be4acc5eebb19ca", 1) != 0;

    if(level.infiljumpentsspawned >= 100) {
      var_d1f48918cfe61df0 = 0;
    }

    shouldteleport = undefined;

    if(var_d1f48918cfe61df0) {
      shouldteleport = 0;
      [propanimname, var_1a748d2d620d47, playeranimname] = getanimsforplanefacing(animstruct);
      var_ff1429cfdb4e629a["parent"] = spawn("script_model", animstruct.movingc130.origin);
      level.infiljumpentsspawned++;
      var_ff1429cfdb4e629a["parent"] setModel("generic_prop_x10");
      var_ff1429cfdb4e629a["parent"] linkTo(animstruct.movingc130, "tag_body", (0, 0, 0), (0, 0, 0));

      foreach(player in jumpplayers) {
        if(!isDefined(player.infilanimindex)) {
          player.infilanimindex = 1;
        }

        var_6c53fff8fbaa5143 = "j_prop_" + player.infilanimindex + 2;
        var_ff1429cfdb4e629a[var_6c53fff8fbaa5143] = spawn("script_model", var_ff1429cfdb4e629a["parent"] gettagorigin(var_6c53fff8fbaa5143));
        level.infiljumpentsspawned++;
        var_ff1429cfdb4e629a[var_6c53fff8fbaa5143] setModel("tag_player");
        var_ff1429cfdb4e629a[var_6c53fff8fbaa5143] linkTo(var_ff1429cfdb4e629a["parent"], var_6c53fff8fbaa5143, (0, 0, 0), (0, 0, 0));
        player playerlinkTo(var_ff1429cfdb4e629a[var_6c53fff8fbaa5143], "tag_player");
        player player_utility::function_b54a1e23734ef07(1);
        player playanimscriptsceneevent("scripted_scene", playeranimname);
        player.infilanimindex = undefined;
        player.var_edbda953d7469bd7 = undefined;
        player playlocalsound("evt_br_infil_jump_stinger");
        player setplayermusicstate("mx_br_infil_jump");
        player clearsoundsubmix("mp_br_infil_music", 2);
        level thread playjumpsoundtosquad(player);
      }

      var_ff1429cfdb4e629a["parent"] scriptmodelplayanim(propanimname, "prop");
      jumpanimlength = getanimlength(var_1a748d2d620d47);
      var_7c1475d50024c7ab = 1;
      jumpanimlength = max(jumpanimlength, var_7c1475d50024c7ab + 0.1);
      wait jumpanimlength - var_7c1475d50024c7ab;

      foreach(player in jumpplayers) {
        player cameradefault();
      }

      wait var_7c1475d50024c7ab;

      foreach(ent in var_ff1429cfdb4e629a) {
        ent delete();
        level.infiljumpentsspawned--;
      }
    } else {
      shouldteleport = 1;
      waittillframeend();
    }

    foreach(player in jumpplayers) {
      player.infilanimindex = undefined;
      player.var_edbda953d7469bd7 = undefined;
      player stopanimscriptsceneevent();
      player notify(#"infil_jump_done");
      player br::playerexecutionsenable();
      player utility::callsharedfunc(#"gametype", #"hash_b3f0e56e2062b3db");
    }

    if(shouldteleport) {
      waitframe();

      if(isDefined(animstruct.movingc130)) {
        if(isDefined(animstruct.movingc130.playeroffsets) && isDefined(animstruct.movingc130.currentplayeroffset)) {
          foreach(player in jumpplayers) {
            offset = animstruct.movingc130.playeroffsets[animstruct.movingc130.currentplayeroffset];
            player setOrigin(animstruct.movingc130.origin + offset, 1, 1);
            animstruct.movingc130.currentplayeroffset++;

            if(animstruct.movingc130.currentplayeroffset == animstruct.movingc130.playeroffsets.size) {
              animstruct.movingc130.currentplayeroffset = 0;
            }

            player player_utility::function_b54a1e23734ef07(1);
            level thread playjumpsoundtosquad(player);
          }
        }
      }
    }
  }
}

function getanimsforplanefacing(animstruct) {
  var_7ac18a39f81dd485 = self getplayerangles(1);
  playerforward = anglesToForward(var_7ac18a39f81dd485);
  planeforward = anglesToForward(animstruct.movingc130.angles);
  planeright = anglestoright(animstruct.movingc130.angles);
  dotforward = vectordot(playerforward, planeforward);
  dotright = vectordot(playerforward, planeright);
  cos45 = cos(45);

  if(dotforward < -1 * cos45) {
    return ["sdr_mp_infil_ac130_jump_genpropx10", level.br_anim["sdr_mp_infil_ac130_jump_genpropx10"], "sdr_mp_infil_ac130_jump"];
  }

  if(dotright > cos45) {
    return ["sdr_mp_infil_ac130_jump_genpropx10_90_l", level.br_anim["sdr_mp_infil_ac130_jump_genpropx10_90_l"], "sdr_mp_infil_ac130_jump_90_l"];
  }

  if(dotright < -1 * cos45) {
    return ["sdr_mp_infil_ac130_jump_genpropx10_90_r", level.br_anim["sdr_mp_infil_ac130_jump_genpropx10_90_r"], "sdr_mp_infil_ac130_jump_90_r"];
  }

  if(dotright > 0) {
    return ["sdr_mp_infil_ac130_jump_genpropx10_180_l", level.br_anim["sdr_mp_infil_ac130_jump_genpropx10_180_l"], "sdr_mp_infil_ac130_jump_180_l"];
  }

  return ["sdr_mp_infil_ac130_jump_genpropx10_180_r", level.br_anim["sdr_mp_infil_ac130_jump_genpropx10_180_r"], "sdr_mp_infil_ac130_jump_180_r"];
}

function playjumpsoundtosquad(player) {
  aliasname = "evt_br_infil_squadmate_jump";

  if(player br_public::isplayerbrsquadleader()) {
    aliasname = "evt_br_infil_squad_leader_jump";
  }

  player playsoundtoteam(aliasname, player.team, player);
}

function missedinfilplayerhandler() {
  player = self;
  player.br_infilstarted = 1;
  player br_pickups::addrespawntoken(1);
  player br_gulag::playergulagautowin("missedInfil", undefined, undefined, 1);
}

function playerjoininfil() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self notify(#"joining_infil");
  player = self;
  player.br_infilstarted = 1;

  if(!level.c130inbounds) {
    self setclientomnvar("ui_hide_minimap", 1);
  }

  player.health = player.maxhealth;
  player br_c130::spawnplayertoc130();
  player playersetupcontrolsforinfil();
  player br_public::updatebrscoreboardstat("isInInfilPlane", 1);
  level.infilstruct.playersinc130++;
  player br_public::function_c61dc6b780cede50();
  player thread playercleanupinfilondisconnect();
}

function playersetupcontrolsforinfil(soloonly = 0) {
  self setclientomnvar("ui_br_infil_started", 1);
  self setclientomnvar("ui_br_infiled", 0);

  if(!soloonly) {
    self notifyonplayercommand("halo_jump_c130", "+gostand");
  } else {
    self notifyonplayercommand("halo_jump_solo_c130", "+gostand");
  }

  self notifyonplayercommand("br_pass_squad_leader", "+usereload");
  self notifyonplayercommand("br_pass_squad_leader", "+activate");
}

function playercleanupinfilondisconnect() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"cancel_c130");
  self endon(#"br_jump");
  self waittill(#"disconnect");

  if(isDefined(level.infilstruct) && level.infilstruct.playersinc130 > 0) {
    level.infilstruct.playersinc130--;
  }
}

function beginbrc130playeraniminfilsequence(c130pathstruct, infil_anim_type, players) {
  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    player setallstreamloaddist(-1);
  }

  level.infilstruct = spawnStruct();
  level.infilstruct.playersinc130 = 0;

  if(!isDefined(c130pathstruct)) {
    c130pathstruct = br_c130::createtestc130path();
  }

  level.infilstruct.c130pathstruct = c130pathstruct;
  br_c130::spawnc130(undefined, undefined, undefined, undefined, level.infilstruct.c130pathstruct);
  animstruct = buildac130infilanimstruct(level.br_ac130, infil_anim_type);
  level.latejoinersanimstruct = animstruct;
  infilvideopreload(players);

  if(isDefined(level.preinfilstreamfunc)) {
    [[level.preinfilstreamfunc]](animstruct);
  }

  level.infilcinematicactive = 1;
  level.allowprematchdamage = 0;
  level.br_ac130 thread gunship_updateplayercount();
  infilplayers = players ?? level.players;
  transitionplayerstoac130cinematic(infilplayers, infil_anim_type, animstruct.staticc130);

  if(br_public::isbrpracticemode() || br_public::isdmzbotpracticematch()) {
    infilplayers = players ?? level.players;

    foreach(player in infilplayers) {
      if(isPlayer(player)) {
        player notify(#"play_intro");
      }
    }
  }

  infilvideoplay(players);
  infilvideowaituntilcomplete(players);
  level thread infilallfadetoblack(0, 3.45, 0.6, undefined, players);
  playac130infilanim(animstruct, players);
  infilplayers = players ?? level.players;
  transitionplayersoutofac130cinematic(infilplayers, infil_anim_type);
  level.infilcinematicactive = 0;
  level.infilstruct.infil_anim_type = infil_anim_type;
  thread utility::callsharedfunc(#"gametype", #"hash_a79c043d2c0be05c", players);
  br_public::brleaderdialog("match_start", 0, players);
  istutorial = br_public::istutorial() || br_public::function_379fb7b09f4ef13e();

  if(!istutorial) {
    var_b2685b6bd9f8ebec = getDvar(@ "hash_215446c7a0657e95", "") == "";
    infilplayers = players ?? level.players;

    foreach(player in infilplayers) {
      if(!isDefined(player)) {
        continue;
      }

      if(!player.br_isininfil && var_b2685b6bd9f8ebec) {
        continue;
      }

      player thread playerjoininfil();

      if(player isplayerheadless()) {
        registerheadlessinfil(player);
      }
    }

    level.br_ac130 utility::callsharedfunc(#"gametype", #"addtoc130infil");
  }

  if(isDefined(level.headlessinfilplayers)) {
    level thread headlessinfils();
  }
}

function infilvideopreload(players) {
  videoname = "mp_donetsk_c130_intro";

  if(!isDefined(players)) {
    preloadcinematicforall(videoname);
    return;
  }

  foreach(player in players) {
    if(isDefined(player)) {
      player preloadcinematicforplayer(videoname);
    }
  }
}

function function_6eb530979b936b3(waittime) {
  wait waittime;
  self stopsounds();
}

function infilvideoplay(players) {
  infilplayers = players ?? level.players;
  allplayers = level.players.size == infilplayers.size;
  thread music_and_dialog::stopsuspensemusic();

  if(allplayers) {
    setglobalsoundcontext("lobby_fade", "", 2);
  }

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    if(!allplayers) {
      player setentitysoundcontext("lobby_fade", "", 2);
    }

    player playlocalsound("br_infil_part1_lr");

    if(function_433498e67930440d()) {
      player thread function_6eb530979b936b3(7);
    }

    player clearsoundsubmix("mp_br_lobby_fade", 1.5);
    player setsoundsubmix("solo_cin_igc_music_br_hack", 0.5);
    player setplayermusicstate("mx_br_infil_loop");
  }

  videoname = "mp_donetsk_c130_intro";

  if(allplayers) {
    playcinematicforall(videoname);
  } else {
    foreach(player in infilplayers) {
      if(!isDefined(player)) {
        continue;
      }

      player playcinematicforplayer(videoname);
    }
  }

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    if(!player.latetoinfil) {
      player setclientomnvar("ui_br_bink_overlay_state", 3);
    }
  }
}

function infilvideocompletecallback(channel, val) {
  if(channel == "bink_complete") {
    self setclientomnvar("ui_br_bink_overlay_state", 0);
    self stopcinematicforplayer();
  }
}

function infilvideowaituntilcomplete(players) {
  lui_game_event_aggregator::registeronluieventcallback(&infilvideocompletecallback);
  time = 3.2;
  wait time;
  infilplayers = players ?? level.players;

  if(isDefined(level.skip_death_vo)) {
    level.skip_death_vo = undefined;
  }

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    player notify(#"beginC130");
  }

  if(isDefined(level.throwingknives)) {
    foreach(throwingknife in level.throwingknives) {
      if(isDefined(throwingknife)) {
        throwingknife thread throwing_knife::throwing_knife_deletepickup();
      }
    }
  }
}

function gunship_updateplayercount() {
  level endon(#"game_ended");
  self notify(#"hash_dfb177465a3238bd");
  self endon(#"hash_dfb177465a3238bd");
  var_7f6139c8274970fb = getdvarint(@ "hash_57377f405b99ecd2", 0);

  if(var_7f6139c8274970fb) {
    level.infilstruct.var_8d204c31b1b2bdde = level.players.size;

    if(isDefined(level.uibotmanager) && isDefined(level.uibotmanager.uibots)) {
      level.infilstruct.var_8d204c31b1b2bdde += level.uibotmanager.uibots.size;
    }
  }

  while(true) {
    if(var_7f6139c8274970fb) {
      setomnvar("ui_br_players_left_in_plane", level.infilstruct.var_8d204c31b1b2bdde);
    } else {
      setomnvar("ui_br_players_left_in_plane", level.infilstruct.playersinc130);
    }

    if(!isDefined(self)) {
      break;
    }

    wait 0.5;
  }
}

function spawnplayerpositionparentent(animstruct, ac130) {
  animstruct.playerpositionents["parent"] = spawn("script_model", ac130.origin);
  animstruct.playerpositionents["parent"] setModel("generic_prop_x5");
  animstruct.playerpositionents["parent"] linkTo(ac130, "", (0, 0, 0), (0, 0, 0));
}

function spawnplayerpositionent(animstruct, prop_tag) {
  animstruct.playerpositionents[prop_tag] = spawn("script_model", animstruct.playerpositionents["parent"] gettagorigin(prop_tag));
  animstruct.playerpositionents[prop_tag] setModel("tag_player");
  animstruct.playerpositionents[prop_tag] linkTo(animstruct.playerpositionents["parent"], prop_tag, (0, 0, 0), (0, 0, 0));
}

function buildac130infilanimstruct(movingc130, infil_anim_type) {
  animstruct = spawnStruct();

  if(isDefined(movingc130)) {
    movingc130.animstruct = animstruct;
    animstruct.movingc130 = movingc130;
  }

  animstruct.staticc130 = getEnt("infil_plane", #script_noteworthy);

  if(isDefined(animstruct.staticc130)) {
    animstruct.staticc130 show();
  } else {
    animstruct.staticc130 = spawn("script_model", getdvarvector(@ "br_infil_anim_pos", (0, 0, 0)));
    animstruct.staticc130 setModel("veh8_mil_air_acharlie130_magma_animated");
    animstruct.staticc130.cleanme = 1;
  }

  animstruct.cameraent = spawn("script_model", animstruct.staticc130.origin);
  animstruct.cameraent setModel("generic_prop_x5");

  if(isDefined(movingc130)) {
    animstruct.cameraentmoving = spawn("script_model", animstruct.movingc130.origin);
    animstruct.cameraentmoving setModel("generic_prop_x5");
    animstruct.cameraentmoving linkTo(animstruct.movingc130, "tag_origin", (0, 0, 0), (0, 0, 0));
    animstruct.cameraentmoving forcenetfieldhighlod(1);
  }

  spawnplayerpositionparentent(animstruct, animstruct.staticc130);

  if(infil_anim_type == "script_model") {
    animstruct.playerslot1 = spawn("script_model", animstruct.staticc130.origin);
    animstruct.playerslot1 setModel("fullbody_usmc_ar_br_infil");
    animstruct.playerslot2 = spawn("script_model", animstruct.staticc130.origin);
    animstruct.playerslot2 setModel("fullbody_usmc_ar_br_infil");
    animstruct.playerslot3 = spawn("script_model", animstruct.staticc130.origin);
    animstruct.playerslot3 setModel("fullbody_usmc_ar_br_infil");
    animstruct.playerslot4 = spawn("script_model", animstruct.staticc130.origin);
    animstruct.playerslot4 setModel("fullbody_usmc_ar_br_infil");
    animstruct.playerslot1 linkTo(animstruct.playerpositionents["parent"], "j_prop_1", (0, 0, 0), (0, 0, 0));
    animstruct.playerslot2 linkTo(animstruct.playerpositionents["parent"], "j_prop_2", (0, 0, 0), (0, 0, 0));
    animstruct.playerslot3 linkTo(animstruct.playerpositionents["parent"], "j_prop_3", (0, 0, 0), (0, 0, 0));
    animstruct.playerslot4 linkTo(animstruct.playerpositionents["parent"], "j_prop_4", (0, 0, 0), (0, 0, 0));
    animstruct.infil_anim_type = "script_model";
  } else {
    var_b6f53b24b3b2fdb0 = ["j_prop_1", "j_prop_2", "j_prop_3", "j_prop_4"];

    foreach(prop_tag in var_b6f53b24b3b2fdb0) {
      spawnplayerpositionent(animstruct, prop_tag);
    }

    animstruct.infil_anim_type = "player";
  }

  animstruct.aidoorchief = spawn("script_model", animstruct.staticc130.origin);
  animstruct.aidoorchief setModel("fullbody_usmc_ar_br_infil");

  if(isDefined(movingc130)) {
    animstruct.movingc130.innards linkTo(animstruct.movingc130, "", (0, 0, 0), (0, 0, 0));
  }

  animstruct.aidoorchief linkTo(animstruct.playerpositionents["parent"], "j_prop_5", (0, 0, 0), (0, 0, 0));
  animstruct.cameraent linkTo(animstruct.staticc130, "", (0, 0, 0), (0, 0, 0));
  animstruct.cloudanimfx = spawnfx(level._effect["vfx_br_infil_cloud_anim"], animstruct.staticc130.origin);
  return animstruct;
}

function setuphudelemninfilblack(hudelem) {
  hudelem.x = 0;
  hudelem.y = 0;
  hudelem setshader("black", 640, 480);
  hudelem.alignx = "left";
  hudelem.aligny = "top";
  hudelem.horzalign = "fullscreen";
  hudelem.vertalign = "fullscreen";
  hudelem.sort = -1;
  hudelem setshowinrealism(1);
}

function infilallfadetoblack(fadeintime, timeblack, fadeouttime, var_4a1ed931b2d48b58, players, skipaudio = 0) {
  infilplayers = players ?? level.players;
  allplayers = level.players.size == infilplayers.size;

  if(allplayers && !isDefined(level.infilblackoverlay)) {
    level.infilblackoverlay = newhudelem();
    setuphudelemninfilblack(level.infilblackoverlay);
  } else if(!allplayers) {
    foreach(player in infilplayers) {
      if(!isDefined(player)) {
        continue;
      }

      player.infilblackoverlay = newclienthudelem(player);
      setuphudelemninfilblack(player.infilblackoverlay);
    }
  }

  if(fadeintime > 0) {
    infilplayers = players ?? level.players;

    foreach(player in infilplayers) {
      if(!isDefined(player)) {
        continue;
      }

      if(!skipaudio) {
        player setsoundsubmix("iw8_br_infil_fadeout", 0);
        player setsoundsubmix("mp_br_infil_music", 0);
      }

      if(!allplayers) {
        player.infilblackoverlay.alpha = 0;
        player.infilblackoverlay fadeovertime(fadeintime);
        player.infilblackoverlay.alpha = 1;
      }
    }

    if(allplayers) {
      level.infilblackoverlay.alpha = 0;
      level.infilblackoverlay fadeovertime(fadeouttime);
      level.infilblackoverlay.alpha = 1;
    }

    wait fadeintime;
  }

  if(allplayers) {
    level.infilblackoverlay.alpha = 1;
  }

  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    if(!skipaudio) {
      player setsoundsubmix("mp_br_infil_anim", 0);
      player setsoundsubmix("mp_br_infil_ac130", 0);
    }

    if(!allplayers) {
      player.infilblackoverlay.alpha = 1;
    }
  }

  if(isDefined(var_4a1ed931b2d48b58)) {
    level waittill(var_4a1ed931b2d48b58);
  }

  if(timeblack > 0) {
    wait timeblack;
  }

  if(fadeouttime > 0) {
    if(allplayers) {
      level.infilblackoverlay.alpha = 1;
      level.infilblackoverlay fadeovertime(fadeouttime);
      level.infilblackoverlay.alpha = 0;
    }

    infilplayers = players ?? level.players;

    foreach(player in infilplayers) {
      if(!isDefined(player)) {
        continue;
      }

      if(!skipaudio) {
        player setclienttriggeraudiozone("mp_br_c130_infil_int", fadeouttime);
        player clearsoundsubmix("iw8_br_infil_fadeout", 2);
        player notify(#"deaths_door_exit");
        player damage_effects::function_e8cba6f10a4635e9();
      }

      if(!allplayers) {
        player.infilblackoverlay.alpha = 1;
        player.infilblackoverlay fadeovertime(fadeouttime);
        player.infilblackoverlay.alpha = 0;
      }
    }

    wait fadeouttime;
  }

  if(allplayers) {
    level.infilblackoverlay.alpha = 0;
    return;
  }

  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    if(isDefined(player.infilblackoverlay)) {
      player.infilblackoverlay destroy();
    }

    player.infilblackoverlay = undefined;
  }
}

function transitionplayerstoac130cinematic(players, infil_anim_type, c130) {
  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    if(isDefined(c130)) {
      player.c130 = level.br_ac130;
    }

    player utility::hidehudenable();

    if(player isnoclip()) {
      player noclip();
    }

    if(player isufo()) {
      player ufo();
    }
  }

  deathicons::removealldeathicons();
  setomnvar("ui_hide_player_icons", 1);
  setomnvar("ui_infil_hide_ui", 1);
  thread infilallfadetoblack(1, 1.5, 1, "prematch_respawn_finished", players);

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player predictstreamposuntilcleared(c130.origin);
  }

  level.infiltransistioning = 1;
  br_infils_util::waitandpause(1);
  waitframe();
  br_vehicles::emptyallvehicles();
  setomnvar("ui_in_infil", 1);
  flags::gameflagset("prematch_fade_done");
  waitforc130andforcespawnallplayers(players);
  level notify(#"prematch_respawn_finished");

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!isDefined(player.sessionstate) || player.sessionstate == "spectator") {
      continue;
    }

    utility::callsharedfunc(#"gametype", #"onplayerteleport", player, player.origin, c130.origin, "c130");
    player setOrigin(c130.origin);
  }

  br_infils_util::waitandpause(1.5);

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player clearpredictedstreampos();
    player br_infils_util::endprematchskydiving();
    player.br_isininfil = 1;
  }

  setomnvar("ui_infil_hide_ui", 0);

  if(infil_anim_type == "script_model") {
    foreach(player in players) {
      if(!isDefined(player)) {
        continue;
      }

      player player_utility::function_dbe5a52a6654a982();
      player player_utility::function_9d378d725bb4831e("br_infils_legacy::transitionPlayersToAC130Cinematic()");
    }
  }
}

function waitforc130andforcespawnallplayers(players) {
  println("<dev string:x107>");
  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    player br_infils_util::endprematchskydiving();

    if(!isalive(player)) {
      player c130forcespawnplayer();
    } else {
      player.br_infilstarted = 1;
    }

    if(!isDefined(player)) {
      continue;
    }

    if(player.br_iseliminated) {
      br_utility::unmarkplayeraseliminated(player);
    }

    player notify(#"beginC130");
  }

  if(!br_gametypes::isfeaturedisabled(#"squadleader")) {
    if(level.teambased) {
      foreach(team in level.teamnamelist) {
        squadindices = br_public::function_ec36cf40e2b38aa6(team);

        for(i = 0; i < squadindices.size; i++) {
          squadindex = squadindices[i];
          teamplayers = teams::function_d032b36d01bbbab3(team, squadindex);
          brsquadleader = br_infils_util::setupbrsquadleader(teamplayers);

          if(isDefined(brsquadleader)) {
            br_infils_util::registerbrsquadleaderjumpcommands(brsquadleader);
            brsquadleader thread br_infils_util::watchbrsquadleaderdisconnect(team, squadindex);
          }

          br::updatesquadleaderpassstateforteam(team, squadindex);
        }
      }
    } else {
      infilplayers = players ?? level.players;

      foreach(player in infilplayers) {
        if(isDefined(player)) {
          br_infils_util::registerbrsquadleaderjumpcommands(player);
        }
      }
    }
  }

  if(!br_gametypes::isfeaturedisabled(#"onelife")) {
    level.disablespawning = 1;
    level.numlives = 1;
  }

  level.snatchspawnalltoc130done = 1;
}

function c130forcespawnplayer() {
  self endon(#"disconnect");

  if(self.team == "codcaster") {
    return;
  }

  if(self.class == "") {
    self.class = "custom1";
    self.pers["class"] = "custom1";
  }

  println("<dev string:x13b>");
  playerlogic::spawnplayer(0);
  self.br_infilstarted = 1;
  self notify(#"brwaitandspawnclientcomplete");
  self setclientomnvar("ui_br_transition_type", 0);
  self setclientomnvar("ui_br_extended_load_screen", 0);
}

function transitionplayersoutofac130cinematic(players, infil_anim_type) {
  scriptmodeltype = infil_anim_type == "script_model";

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player.instantclassswapallowed = 1;

    if(utility::get_int_or_0(player.hidehudenabled) > 0) {
      player utility::hidehuddisable();
    }

    player visionsetfadetoblackforplayer("", 1);

    if(scriptmodeltype) {
      player player_utility::function_b54a1e23734ef07();
      player player_utility::function_4688d689820ff1ed("br_infils_legacy::transitionPlayersOutOfAC130Cinematic()");
    }
  }

  setomnvar("ui_in_infil", -1);
  level.infiltransistioning = undefined;
}

function clearsoundsubmixmpbrinfilac130(players) {
  br_infils_util::waitandpause(7.7);
  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    player clearsoundsubmix("mp_br_infil_ac130", 30);
  }
}

function clearsoundsubmixmpbrinfilanim(players) {
  br_infils_util::waitandpause(0.65);
  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    player clearsoundsubmix("mp_br_infil_anim", 3);
  }
}

function clearsoundsubmixfadetoblackamb(players) {
  br_infils_util::waitandpause(0.5);
  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    player clearsoundsubmix("fade_to_black_all_except_music_scripted5_and_amb_br_hack", 1);
  }
}

function setsoundsubmixfadetoblackamb(players) {
  br_infils_util::waitandpause(2);
  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    player clearsoundsubmix("solo_cin_igc_music_br_hack", 0.5);
    player setsoundsubmix("fade_to_black_all_except_music_scripted5_and_amb_br_hack", 2);
  }
}

function playac130infilanim(animstruct, players) {
  thread setsoundsubmixfadetoblackamb(players);
  playac130animinternal(animstruct, players);
  transitionac130tomovinganim(animstruct, players);
  endac130infilanimsinternal(animstruct, players);
}

function playac130animinternal(animstruct, players) {
  animstruct endon(#"stopScene");
  forceindex = undefined;

  forceindex = getdvarint(@ "hash_441165c7b355dd1b", -1);

  if(animstruct.infil_anim_type == "player") {
    if(!isDefined(players)) {
      foreach(team in level.teamnamelist) {
        squadindices = br_public::function_ec36cf40e2b38aa6(team);

        for(i = 0; i < squadindices.size; i++) {
          squadindex = squadindices[i];
          teamplayers = teams::function_d032b36d01bbbab3(team, squadindex);
          possibleindices = [1, 2, 3, 4];

          foreach(index, player in teamplayers) {
            player player_utility::function_dbe5a52a6654a982();
            player player_utility::function_9d378d725bb4831e("br_infils_legacy::playAC130AnimInternal() - if");
            player.infilanimindex = possibleindices[index % possibleindices.size];

            if(forceindex != -1) {
              player.infilanimindex = forceindex;
            }

            foreach(otherplayer in teamplayers) {
              player showtoplayer(otherplayer);
            }
          }
        }
      }
    } else {
      foreach(player in players) {
        if(!isDefined(player)) {
          continue;
        }

        player player_utility::function_dbe5a52a6654a982();
        player player_utility::function_9d378d725bb4831e("br_infils_legacy::playAC130AnimInternal() - else");
        player showtoplayer(player);
        player.infilanimindex = 1;
      }
    }
  } else {
    animindex = forceindex;

    if(animindex < 0) {
      animindex = 1;
    }

    infilplayers = players ?? level.players;

    foreach(player in infilplayers) {
      if(!isDefined(player)) {
        continue;
      }

      player.infilanimindex = animindex;
    }
  }

  var_622106951674a651 = 34;
  var_b665895fd3e1d0e = 5.6;
  var_bff7fddebc5d279a = 50.7;
  var_bbd5243e132f9459 = 2;
  var_a56a973b3b27ad02 = 4;

  var_622106951674a651 = getdvarfloat(@ "hash_3f7dc593f9b4e95c", var_622106951674a651);
  var_b665895fd3e1d0e = getdvarfloat(@ "hash_679c9529942a3229", var_b665895fd3e1d0e);
  var_bff7fddebc5d279a = getdvarfloat(@ "hash_601d2c6b86673b4", var_bff7fddebc5d279a);
  var_bbd5243e132f9459 = getdvarfloat(@ "hash_dda086f6c3d3840f", var_bbd5243e132f9459);
  var_a56a973b3b27ad02 = getdvarfloat(@ "hash_e3dc33638e3c4ed4", var_a56a973b3b27ad02);

  starttimesec = function_433498e67930440d() ? 12.5 : 0;
  animstruct.cameraent scriptmodelplayanim("sdr_mp_infil_ac130_redux_players_cam", "camera", starttimesec);

  if(isDefined(animstruct.cameraentmoving)) {
    animstruct.cameraentmoving scriptmodelplayanim("sdr_mp_infil_ac130_redux_players_cam", "camera", starttimesec);
  }

  if(isDefined(animstruct.movingc130)) {
    animstruct.movingc130 stoploopsound();
  }

  animstruct.aidoorchief hide();
  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    player setsoundsubmix("mp_br_infil_anim", 0);
    player setsoundsubmix("mp_br_infil_music", 0);
    player setsoundsubmix("mp_br_infil_ac130", 0);
    player setclienttriggeraudiozone("mp_br_c130_infil_int", 1);
    animstruct.cameraentlinktag = "j_prop_" + player.infilanimindex;
    player cameraunlink();
    player cameralinkTo(animstruct.cameraent, animstruct.cameraentlinktag, 1, 1);
    player setclientdvar(@ "cg_fov", var_622106951674a651);
    player enablephysicaldepthoffieldscripting();
    player setphysicaldepthoffield(var_b665895fd3e1d0e, var_bff7fddebc5d279a, var_bbd5243e132f9459, var_a56a973b3b27ad02);
    player player::_freezelookcontrols(1);
    animstruct.aidoorchief showtoplayer(player);
  }

  thread clearsoundsubmixmpbrinfilanim(players);
  thread getlightingvalues();
  playFXOnTag(level._effect["vfx_br_ac130_clouds"], animstruct.staticc130, "tag_body");
  animstruct.staticc130 scriptmodelplayanim("sdr_mp_infil_ac130_redux_players_ac130", "plane");

  if(isDefined(animstruct.movingc130)) {
    animstruct.movingc130 scriptmodelplayanim("sdr_mp_infil_ac130_redux_players_ac130", "plane");
    animstruct.movingc130.innards scriptmodelplayanim("sdr_mp_infil_ac130_redux_players_ac130", "planeInnards");
  }

  animstruct.playerpositionents["parent"] scriptmodelplayanim("sdr_mp_infil_ac130_redux_character_link", "prop");

  if(animstruct.infil_anim_type == "script_model") {
    animstruct.playerslot1 scriptmodelplayanim("sdr_mp_infil_ac130_redux_player1", "p1");
    animstruct.playerslot2 scriptmodelplayanim("sdr_mp_infil_ac130_redux_player2", "p2");
    animstruct.playerslot3 scriptmodelplayanim("sdr_mp_infil_ac130_redux_player3", "p3");
    animstruct.playerslot4 scriptmodelplayanim("sdr_mp_infil_ac130_redux_player4", "p4");
  } else if(animstruct.infil_anim_type == "player") {
    thread playinfilplayeranims(animstruct, players);
  }

  animstruct.aidoorchief scriptmodelplayanim("sdr_mp_infil_ac130_redux_doorchief", "doorchief");
  level thread offlight(animstruct);
  level thread redlight(animstruct);
  level thread greenlight(animstruct);
  level thread playerwind(animstruct, players);
  level thread cloud_cover(animstruct);
  level thread fade_cover(animstruct);
  level thread infil_light_dvars(animstruct);
  level thread delaystreamtomovingplane(animstruct, players);
  level thread function_8a90765dc89e17cf(animstruct);

  if(function_433498e67930440d()) {
    animstruct.cameraent waittillmatch(#"camera", #"transition");
  } else {
    animstruct.cameraent utility::waittill_match_or_timeout("camera", "transition", 30);
  }

  animstruct notify(#"infil_reset_light_dvars");
  level clearplayerwind(animstruct, players);
}

function function_8a90765dc89e17cf(animstruct) {
  animstruct endon(#"stopScene");
  animstruct.cameraent waittillmatch(#"camera", #"nameplateon");
  ui_hide_player_icons = getomnvar("ui_hide_player_icons");
  setomnvar("ui_hide_player_icons", 0);
  animstruct.cameraent utility::waittill_match_or_timeout("camera", "nameplateoff", 15);
  setomnvar("ui_hide_player_icons", ui_hide_player_icons);
}

function transitionac130tomovinganim(animstruct, players) {
  var_d7f4f66ec4f5b723 = 65;
  var_7c4200010b100ec = 14;
  var_1d4a14e742bd0714 = 35;
  var_681d9487003a2cef = 2;
  var_7eed1f6046466fe4 = 4;

  var_d7f4f66ec4f5b723 = getdvarfloat(@ "hash_f80d61afa659d962", var_d7f4f66ec4f5b723);
  var_7c4200010b100ec = getdvarfloat(@ "hash_91844e25654ff137", var_7c4200010b100ec);
  var_1d4a14e742bd0714 = getdvarfloat(@ "hash_12df3e4329486542", var_1d4a14e742bd0714);
  var_681d9487003a2cef = getdvarfloat(@ "hash_a5fccaf38e6c6141", var_681d9487003a2cef);
  var_7eed1f6046466fe4 = getdvarfloat(@ "hash_78941d68c2877ae6", var_7eed1f6046466fe4);

  if(isDefined(animstruct.cameraentmoving)) {
    infilplayers = players ?? level.players;

    foreach(player in infilplayers) {
      if(!isDefined(player)) {
        continue;
      }

      player setallstreamloaddist(0);

      if(!isDefined(player.infilanimindex)) {
        player.infilanimindex = 1;
      }

      animstruct.cameraentlinktag = "j_prop_" + player.infilanimindex;
      player cameraunlink();
      player cameralinkTo(animstruct.cameraentmoving, animstruct.cameraentlinktag, 1, 1);
      player setclientdvar(@ "cg_fov", var_d7f4f66ec4f5b723);
      player setphysicaldepthoffield(var_7c4200010b100ec, var_1d4a14e742bd0714, var_681d9487003a2cef, var_7eed1f6046466fe4);
      player notify(#"hash_77f1ced27b500dc3");
    }

    thread clearsoundsubmixfadetoblackamb(players);
  } else {
    infilplayers = players ?? level.players;

    foreach(player in infilplayers) {
      if(!isDefined(player)) {
        continue;
      }

      player setallstreamloaddist(0);
    }
  }

  if(isDefined(animstruct.cloudanimfx)) {
    if(isDefined(animstruct.movingc130)) {
      animstruct.cloudanimfx.origin = animstruct.movingc130.origin;
    }
  }

  animstruct.staticc130 hide();
  animstruct.cameraent unlink();
  animstruct.playerpositionents["parent"] unlink();

  if(isDefined(animstruct.movingc130)) {
    animstruct.playerpositionents["parent"] linkTo(animstruct.movingc130, "", (0, 0, 0), (0, 0, 0));
    animstruct.cameraent linkTo(animstruct.movingc130, "", (0, 0, 0), (0, 0, 0));
    animstruct.movingc130 notify(#"start_moving");
  }

  setomnvar("ui_hide_player_icons", 0);
  setomnvar("ui_in_infil", 2);
  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    player setclienttriggeraudiozone("mp_br_c130_infil_ext", 2);
  }

  thread clearsoundsubmixmpbrinfilac130(players);

  if(animstruct.infil_anim_type == "script_model") {
    animstruct.playerslot1 scriptmodelplayanim("sdr_mp_infil_ac130_loop_pl01", "p1");
    animstruct.playerslot2 scriptmodelplayanim("sdr_mp_infil_ac130_loop_pl02", "p2");
    animstruct.playerslot3 scriptmodelplayanim("sdr_mp_infil_ac130_loop_pl03", "p3");
    animstruct.playerslot4 scriptmodelplayanim("sdr_mp_infil_ac130_loop_pl04", "p4");
  }

  animstruct.aidoorchief scriptmodelplayanim("sdr_mp_infil_ac130_loop_doorchief", "doorchief");
  level thread playac130infilloopanims(animstruct);

  if(isDefined(animstruct.cameraentmoving)) {
    animstruct.cameraentmoving waittillmatch(#"camera", #"end");
  }

  thread unfreezeplayercontrols(1.2, players);
}

function unfreezeplayercontrols(delaytime, players) {
  wait delaytime;
  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    player player::_freezelookcontrols(0);
  }
}

function endac130infilanimsinternal(animstruct, players) {
  thread lightsreset();
  stopFXOnTag(level._effect["vfx_br_ac130_clouds"], animstruct.staticc130, "tag_body");
  animstruct.staticc130 stoploopsound();

  if(isDefined(animstruct.movingc130)) {
    animstruct.movingc130 playLoopSound("br_ac130_lp");
  }

  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    player setallstreamloaddist(0);
    player cameraunlink();
    player setclientdvar(@ "cg_fov", 65);
    player disablephysicaldepthoffieldscripting();
    player player::setdof_default();
  }

  level thread stopstreamtomovingplane(animstruct, players);
}

function playac130infilloopanims(animstruct) {
  if(isDefined(animstruct.movingc130)) {
    animstruct.movingc130 scriptmodelplayanim("sdr_mp_infil_ac130_loop2_plane", "plane");
    animstruct.movingc130.innards scriptmodelplayanim("sdr_mp_infil_ac130_loop2_plane", "planeInnards");
  }

  animstruct.playerpositionents["parent"] scriptmodelplayanim("sdr_mp_infil_ac130_loop_genpropx10", "prop");
}

function offlight(animstruct) {
  var_863e9828b6a3c16b = getentitylessscriptablearray("infil_blinking_light", #script_noteworthy);

  foreach(lightcontroller in var_863e9828b6a3c16b) {
    lightcontroller setscriptablepartstate("light_blinking_slow", "light_off_hold", 1);
  }
}

function redlight(animstruct) {
  animstruct endon(#"stopScene");
  animstruct.staticc130 waittillmatch(#"plane", #"gored");
  var_863e9828b6a3c16b = getentitylessscriptablearray("infil_blinking_light", #script_noteworthy);

  foreach(lightcontroller in var_863e9828b6a3c16b) {
    lightcontroller setscriptablepartstate("light_blinking_slow", "light_on", 1);
  }
}

function greenlight(animstruct) {
  animstruct endon(#"stopScene");
  animstruct.staticc130 waittillmatch(#"plane", #"gogreen");
  var_863e9828b6a3c16b = getentitylessscriptablearray("infil_blinking_light", #script_noteworthy);

  foreach(lightcontroller in var_863e9828b6a3c16b) {
    lightcontroller setscriptablepartstate("light_blinking_slow", "light_jump", 1);
  }
}

function playerwind(animstruct, players) {
  if(function_433498e67930440d()) {
    return;
  }

  animstruct endon(#"stopScene");
  animstruct.staticc130 utility::waittill_match_or_timeout("plane", "opendoor", 30);
  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player) || isbot(player)) {
      continue;
    }

    player player::setwind("100", 1);
  }

  animstruct.aidoorchief player::setwind("100");
}

function clearplayerwind(animstruct, players) {
  infilplayers = players ?? level.players;

  foreach(player in infilplayers) {
    if(!isDefined(player)) {
      continue;
    }

    player player::setwind("1");
    player.manualoverridewindmaterial = undefined;
  }

  animstruct.aidoorchief player::setwind("0");
}

function cloud_cover(animstruct) {
  animstruct endon(#"stopScene");
  animstruct.staticc130 waittillmatch(#"plane", #"transitionstart");
  triggerfx(animstruct.cloudanimfx);
}

function fade_cover(animstruct) {
  level endon(#"game_ended");

  if(!isDefined(animstruct.cameraentmoving)) {
    return;
  }

  overlay = newhudelem();
  overlay.x = 0;
  overlay.y = 0;
  overlay setshader("white", 640, 480);
  overlay.alignx = "left";
  overlay.aligny = "top";
  overlay.horzalign = "fullscreen";
  overlay.vertalign = "fullscreen";
  overlay.sort = -1;
  overlay.color = (0.5, 0.5, 0.5);
  overlay.alpha = 0;
  fadeintime = 0.16;
  fadeouttime = 0.5;
  animstruct.cameraentmoving waittillmatch(#"camera", #"fadeinstart");
  overlay fadeovertime(fadeintime);
  overlay.alpha = 0.8;
  animstruct.cameraentmoving waittillmatch(#"camera", #"fadeoutstart");
  overlay fadeovertime(fadeouttime);
  overlay.alpha = 0;
  br_infils_util::waitandpause(fadeouttime + 0.1);
  overlay destroy();
}

function infil_light_dvars(animstruct) {
  animstruct utility::waittill_any("infil_reset_light_dvars", "stopScene");
}

function delaystreamtomovingplane(animstruct, players) {
  if(isDefined(animstruct.movingc130) && getdvarint(@ "hash_eb8a05afa7735e5f", 1) == 1) {
    delaytime = getdvarint(@ "hash_d01d0472d843d39e", 8);
    wait delaytime;
    streamorigin = animstruct.movingc130.origin;
    forward = getdvarint(@ "hash_7abcda2d7aabbe4c", 0);

    if(forward > 0) {
      dir = anglesToForward(animstruct.movingc130.angles);
      streamorigin = animstruct.movingc130.origin + dir * forward;
    }

    infilplayers = players ?? level.players;

    foreach(player in infilplayers) {
      if(!isDefined(player)) {
        continue;
      }

      player setpredictedstreamloaddist(0);
      player streamhint::playerstreamhintlocation(streamorigin);
    }
  }
}

function stopstreamtomovingplane(animstruct, players) {
  if(isDefined(animstruct.movingc130) && getdvarint(@ "hash_eb8a05afa7735e5f", 1) == 1) {
    delaytime = getdvarint(@ "hash_b7c6d487b0f5506b", 5);
    wait delaytime;
    infilplayers = players ?? level.players;

    foreach(player in infilplayers) {
      if(!isDefined(player)) {
        continue;
      }

      player thread br_public::playerclearstreamhintorigin();
    }
  }
}

function getlightingvalues() {}

function lightsreset() {}

function function_c6060a10501b41d5(infil_anim_type) {
  level.infil_vignette_anim_type = infil_anim_type;
  var_cd57efba29852a12 = spawn("<dev string:x161>", getdvarvector(@ "br_infil_anim_pos", (0, 0, 0)));
  var_cd57efba29852a12 setModel("<dev string:x16e>");
  var_cd57efba29852a12.cleanme = 1;
  var_cd57efba29852a12.innards = spawn("<dev string:x161>", getdvarvector(@ "br_infil_anim_pos", (0, 0, 0)));
  var_cd57efba29852a12.innards setModel("<dev string:x196>");
  var_cd57efba29852a12.innards linkTo(var_cd57efba29852a12, "<dev string:x1bb>");
  var_cd57efba29852a12.innards.cleanme = 1;
  planestruct = buildac130infilanimstruct(var_cd57efba29852a12, infil_anim_type);
  transitionplayerstoac130cinematic(level.players, infil_anim_type, var_cd57efba29852a12);
  playac130infilanim(planestruct);
  transitionplayersoutofac130cinematic(level.players, infil_anim_type);
  br_public::cleanac130struct(planestruct);
  return planestruct;
}

function movetowithpause(point, time, accel, decel) {
  if(br_infils_util::function_6f01e2b77b9b7e5c()) {
    thread movetopause(point, time, accel, decel);
    return;
  }

  self moveTo(point, time, accel, decel);
}

function rotatetowithpause(angles, time, accel, decel) {
  if(br_infils_util::function_6f01e2b77b9b7e5c()) {
    thread rotatetopause(angles, time, accel, decel);
    return;
  }

  self rotateTo(angles, time, accel, decel);
}

function function_777f6ef596fa01bf(host) {
  animstruct = buildac130infilanimstruct(undefined, "<dev string:x161>");
  models = [animstruct.cameraent, animstruct.staticc130, animstruct.playerpositionents["<dev string:x1bc>"], animstruct.playerslot1, animstruct.playerslot2, animstruct.playerslot3, animstruct.playerslot4, animstruct.aidoorchief];
  models = function_5713d46873b29625(models);

  while(br_infils_util::function_6f01e2b77b9b7e5c()) {
    function_279bb000a13d6ee6(host, "<dev string:x1c3>");

    if(!br_infils_util::function_6f01e2b77b9b7e5c()) {
      break;
    }

    startorigin = host.origin;
    startangles = host getplayerangles();
    animstruct.staticc130 show();
    animstruct.cameraentlinktag = undefined;
    function_7669a9e026d5c51e(host, animstruct, models);
    transitionplayerstoac130cinematic([host], "<dev string:x161>", animstruct.staticc130);
    thread playac130animinternal(animstruct);
    function_279bb000a13d6ee6(host, "<dev string:x1ce>");
    endanimsequence(host, animstruct, models);
    endac130infilanimsinternal(animstruct);
    transitionplayersoutofac130cinematic([host], "<dev string:x161>");
    host setOrigin(startorigin);
    host setplayerangles(startangles);
    wait 0.5;
  }

  br_public::cleanac130struct(animstruct);
}

function function_7669a9e026d5c51e(player, animstruct, models) {
  level.var_e9752d5557df31ee = 0;
  thread pauseanims(player, models, animstruct);
  thread function_e1fea13d32d736ec(player, animstruct);
}

function endanimsequence(player, animstruct, models) {
  level.var_e9752d5557df31ee = undefined;
  animstruct notify(#"stopScene");

  foreach(model in models) {
    model scriptmodelclearanim();
  }
}

function function_279bb000a13d6ee6(player, buttonstring) {
  while(player buttonPressed(buttonstring) && br_infils_util::function_6f01e2b77b9b7e5c()) {
    waitframe();
  }

  while(!player buttonPressed(buttonstring) && br_infils_util::function_6f01e2b77b9b7e5c()) {
    waitframe();
  }
}

function pauseanims(player, models, animstruct) {
  animstruct endon(#"stopScene");

  while(true) {
    level.var_e9752d5557df31ee = 0;

    while(player buttonPressed("<dev string:x1c3>")) {
      waitframe();
    }

    while(!player buttonPressed("<dev string:x1c3>")) {
      waitframe();
    }

    foreach(model in models) {
      model scriptmodelpauseanim(1);
    }

    level.var_e9752d5557df31ee = 1;

    while(player buttonPressed("<dev string:x1c3>")) {
      waitframe();
    }

    while(!player buttonPressed("<dev string:x1c3>")) {
      waitframe();
    }

    foreach(model in models) {
      model scriptmodelpauseanim(0);
    }
  }
}

function function_e1fea13d32d736ec(player, animstruct) {
  animstruct endon(#"stopScene");
  assert(isDefined(animstruct.cameraent));

  while(true) {
    while(!player buttonPressed("<dev string:x1d8>") || !isDefined(animstruct.cameraentlinktag)) {
      waitframe();
    }

    player player_utility::function_b54a1e23734ef07();
    player player_utility::function_4688d689820ff1ed("<dev string:x1e0>");
    player cameraunlink();
    player disablephysicaldepthoffieldscripting();
    player player::_freezelookcontrols(0);
    org = animstruct.cameraent gettagorigin(animstruct.cameraentlinktag) + (0, 0, -60);
    angles = animstruct.cameraent gettagangles(animstruct.cameraentlinktag);
    player setOrigin(org);
    player setplayerangles(angles);

    if(!player isufo()) {
      player ufo();
    }

    while(player buttonPressed("<dev string:x1d8>")) {
      waitframe();
    }

    while(!player buttonPressed("<dev string:x1d8>")) {
      waitframe();
    }

    if(player isufo()) {
      player ufo();
    }

    player cameralinkTo(animstruct.cameraent, animstruct.cameraentlinktag, 1, 1);
    player player_utility::function_dbe5a52a6654a982();
    player player_utility::function_9d378d725bb4831e("<dev string:x1e0>");
    player enablephysicaldepthoffieldscripting();

    while(player buttonPressed("<dev string:x1d8>")) {
      waitframe();
    }
  }
}

function function_3fba43cde63bae3a(func, timer, ...) {
  self endon(#"disconnect");
  self endon(#"death");
  function_ef2a2e2a241e22a4(func, timer, flat_args(vararg, varargcount));
}

function function_ef2a2e2a241e22a4(func, timer, ...) {
  br_infils_util::waitandpause(timer);
  self builtin[[func]](flat_args(vararg, varargcount));
}

function movetopause(point, timesec, accel, decel) {
  self moveTo(point, timesec, accel, decel);

  while(timesec > 0) {
    waitframe();

    if(level.var_e9752d5557df31ee) {
      self moveTo(self.origin, timesec, accel, decel);

      while(level.var_e9752d5557df31ee) {
        waitframe();
      }

      self moveTo(point, timesec, accel, decel);
    }

    timesec -= level.framedurationseconds;
  }
}

function rotatetopause(angles, timesec, accel, decel) {
  self rotateTo(angles, timesec, accel, decel);

  while(timesec > 0) {
    waitframe();

    if(level.var_e9752d5557df31ee) {
      self rotateTo(self.angles, timesec, accel, decel);

      while(level.var_e9752d5557df31ee) {
        waitframe();
      }

      self rotateTo(angles, timesec, accel, decel);
    }

    timesec -= level.framedurationseconds;
  }
}

function function_b1d6c2f045a7a342(animstruct) {
  entaxis = anglestoaxis(animstruct.movingc130.angles);
  entright = -1 * entaxis["<dev string:x202>"];
  entup = entaxis["<dev string:x208>"];

  foreach(player in level.players) {
    slotnumber = player.infilanimindex - 1;
    prop_name = "<dev string:x20b>" + player.infilanimindex;
    cameraorigin = animstruct.cameraentmoving gettagorigin(prop_name);
    cameraangles = animstruct.cameraentmoving gettagangles(prop_name);
    baseorigin = player getvieworigin();
    rayorigin = cameraorigin;
    raydir = anglesToForward(cameraangles);
    planenormal = (raydir[0] * -1, raydir[1] * -1, 0);
    planenormal = vectorNormalize(planenormal);
    denominator = vectordot(planenormal, raydir);
    difference = baseorigin - rayorigin;
    t = vectordot(difference, planenormal) / denominator;
    result = rayorigin + t * raydir;
    offset = result - baseorigin;
    println("<dev string:x213>" + slotnumber + "<dev string:x22d>" + offset[0] + "<dev string:x230>" + offset[1] + "<dev string:x230>" + offset[2] + "<dev string:x232>");
    entorigin = baseorigin + entright * offset[0] + entup * offset[2];
    cameradistance = distance(cameraorigin, entorigin);
    var_a2b8bd65a8f16f39 = entorigin - cameraorigin;
    var_a2b8bd65a8f16f39 = vectorNormalize(var_a2b8bd65a8f16f39);
    var_ee5bfd5117ac7406 = vectordot(raydir, var_a2b8bd65a8f16f39);
    println("<dev string:x234>" + slotnumber + "<dev string:x24d>" + cameradistance + "<dev string:x25a>" + var_ee5bfd5117ac7406 + "<dev string:x232>");
    var_124e75d9a55f7416 = cameraorigin - entorigin;
    var_cb9911ecd63f33a6 = length(var_124e75d9a55f7416);
    var_a12f6f2f2ef29484 = acos(var_124e75d9a55f7416[2] / var_cb9911ecd63f33a6);
    println("<dev string:x262>" + slotnumber + "<dev string:x27e>" + var_cb9911ecd63f33a6 + "<dev string:x288>" + var_a12f6f2f2ef29484 + "<dev string:x232>");
  }
}

function headlessinfils() {
  dist = distance(level.br_ac130.pathstruct.startpt, level.br_ac130.pathstruct.endpt);
  time = dist / br_c130::getc130speed() / level.headlessinfilplayers.size;

  for(i = 0; i < level.headlessinfilplayers.size; i++) {
    wait time;
    level.headlessinfilplayers[i] notify(#"halo_jump_c130");
  }

  level.headlessinfilplayers = undefined;
}

function registerheadlessinfil(player) {
  if(!isDefined(level.headlessinfilplayers)) {
    level.headlessinfilplayers = [];
  }

  level.headlessinfilplayers[level.headlessinfilplayers.size] = player;
}