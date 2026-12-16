/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_rewards.gsc
***********************************************/

#using scripts\mp\killstreaks\airdrop.gsc;
#using scripts\mp\airdrop_loadout_crate.gsc;
#using scripts\common\utility;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\br;
#using scripts\mp\gametypes\br_analytics;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\gametypes\br_circle_util;
#using scripts\mp\gametypes\br_gametypes;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;

#namespace br_rewards;

function init_br_rewards() {
  processkillstreaksintotiers();
  level.tierrewardcounts = [];
  level.tierrewardcounts[3] = 0;
  level.tierrewardcounts[2] = 0;
  level.tierrewardcounts[1] = 0;
  level.tierrewardcounts[0] = 0;
}

function runmissionrewarddelivery(var_ffb51000588b3e32, creditplayer, streakname, streaktier) {
  droplocation = undefined;

  if(!isDefined(var_ffb51000588b3e32.rewardlocation)) {
    droplocation = findclosestdroplocation(var_ffb51000588b3e32);

    if(!isDefined(droplocation)) {
      droplocation = calculatedroplocationnearlocation(var_ffb51000588b3e32, 64, 2048);
    }
  } else {
    droplocation = var_ffb51000588b3e32.rewardlocation;
  }

  if(isDefined(streakname)) {
    thread runkillstreakreward(droplocation, creditplayer, streakname);
    return;
  }

  if(isDefined(streaktier)) {
    thread runkillstreakreward(droplocation, creditplayer, getkillstreak(streaktier));
    return;
  }

  thread runkillstreakreward(droplocation, creditplayer, getkillstreak(3));
}

function runkillstreakreward(location, creditplayer, streakname) {
  level endon(#"game_ended");
  crate = undefined;

  if(!location.isinside) {
    offset = 72;
  } else {
    offset = 40;
  }

  object = gameobjects::createobjidobject(location.origin, "neutral", (0, 0, offset), undefined, "any");
  maskobjectivetoplayerssquad(object, creditplayer);
  object.origin = location.origin;
  object.angles = location.angles;
  thread docratedropsmoke(undefined, location, 16);
  object.iconname = "_incoming";
  object.lockupdatingicons = 0;
  object gameobjects::setobjectivestatusicons(streakname);
  object.lockupdatingicons = 1;
  wait 3;
  wait 1;

  if(!location.isinside) {
    crate = airdrop::droparmcratefromscriptedheli(creditplayer.team, streakname, location.origin, (0, randomint(360), 0), undefined);
    crate.skipminimapicon = 1;
    crate.nevertimeout = 0;
    crate.waitforobjectiveactivate = 1;
    crate.killminimapicon = 0;
    crate.disallowheadiconid = 1;
    crate.isarmcrate = 1;
    crate waittill(#"crate_dropped");
    object.useobj = crate;
    object.origin = crate.origin;
  } else {
    object.useobj = spawn("script_model", object.origin);
    object.useobj.disallowheadiconid = 1;
    object.useobj.cratetype = "arm_no_owner";
    leveldata = airdrop::getleveldata(object.useobj.cratetype);
    object.useobj.minimapicon = leveldata.minimapicon;
    object.useobj.capturestring = leveldata.capturestring;
    object.useobj.rerollstring = leveldata.rerollstring;
    object.useobj.supportsreroll = leveldata.supportsreroll;
    object.useobj.isdummyarmcrate = 1;
    object.useobj.isarmcrate = 1;
    object.useobj.data = airdrop::getarmcratedatabystreakname(streakname);
    objidpoolmanager::update_objective_onentity(object.objidnum, object.useobj);
    objidpoolmanager::update_objective_setzoffset(object.objidnum, 40);
  }

  currentwait = 0;
  interval = 0.1;

  if(location.isinside) {
    waittime = 15;
  } else {
    waittime = 1;
  }

  wait waittime;

  if(!location.isinside) {
    crate notify(#"hash_d44c52ca7c602970");
    objidpoolmanager::update_objective_onentity(object.objidnum, crate);
    objidpoolmanager::update_objective_setzoffset(object.objidnum, 72);
  } else {
    object.useobj airdrop::makecrateusable();
    leveldata = airdrop::getleveldata(object.useobj.cratetype);
    objidpoolmanager::update_objective_setzoffset(object.objidnum, 40);
  }

  object.iconname = "";
  object.lockupdatingicons = 0;
  object gameobjects::setobjectivestatusicons(streakname);
  object.lockupdatingicons = 1;
  objective_setlabel(object.objidnum, "");

  if(isDefined(crate)) {
    crate waittill(#"death");
  } else {
    object.useobj waittill(#"death");
  }

  object gameobjects::setvisibleteam("none");
  object gameobjects::releaseid();
  object.visibleteam = "none";
}

function dropcrate(killstreakname, droplocation, team) {
  crate = airdrop::droparmcratefromscriptedheli(team, killstreakname, droplocation.origin, (0, randomint(360), 0), undefined);
  return crate;
}

function docratedropsmoke(crate, droplocation, duration) {
  var_281ff1613bb07988 = droplocation.origin + (0, 0, 2000);
  spawnpos = utility::groundpos(var_281ff1613bb07988, (0, 0, 1));
  droplocation.vfxent = spawn("script_model", spawnpos);
  droplocation.vfxent setModel("tag_origin");
  droplocation.vfxent.angles = (0, 0, 0);
  droplocation.vfxent playLoopSound("smoke_carepackage_smoke_lp");
  wait 1;
  playFXOnTag(utility::getfx("vfx_smk_signal_gr"), droplocation.vfxent, "tag_origin");

  if(isDefined(crate)) {
    crate utility::waittill_any_timeout(duration, "crate_dropped");
  } else {
    wait duration;
  }

  stopFXOnTag(utility::getfx("vfx_smk_signal_gr"), droplocation.vfxent, "tag_origin");
  droplocation.vfxent delete();
}

function getkillstreak(tier) {
  if(!isDefined(level.killstreaktierlist)) {
    processkillstreaksintotiers();
  }

  level.killstreaktierlist[tier] = utility::array_randomize(level.killstreaktierlist[tier]);
  return level.killstreaktierlist[tier][0];
}

function br_getrandomkillstreakreward() {
  totalchance = 0;
  rolloffset = 0;
  tier0_done = 0;
  tier1_done = 0;
  tier2_done = 0;
  tier3_done = 0;
  var_df73da9ad03448a2 = 10;
  var_df73db9ad0344ad5 = 35;
  var_df73d89ad034443c = 35;
  var_df73d99ad034466f = 20;

  if(level.tierrewardcounts[0] < 2 || 0) {
    totalchance += 10;
  } else {
    tier0_done = 1;
    var_df73da9ad03448a2 = 0;
  }

  if(level.tierrewardcounts[1] < -1 || -1) {
    totalchance += 35;

    if(!tier0_done) {
      var_df73db9ad0344ad5 += 10;
    }
  } else {
    tier1_done = 1;
    var_df73db9ad0344ad5 = 0;
  }

  if(level.tierrewardcounts[2] < -1 || -1) {
    totalchance += 35;

    if(!tier0_done) {
      var_df73d89ad034443c += 10;
    }

    if(!tier1_done) {
      var_df73d89ad034443c += 35;
    }
  } else {
    tier2_done = 1;
    var_df73d89ad034443c = 0;
  }

  if(level.tierrewardcounts[3] < 15 || 0) {
    totalchance += 20;

    if(!tier0_done) {
      var_df73d99ad034466f += 10;
    }

    if(!tier1_done) {
      var_df73d99ad034466f += 35;
    }

    if(!tier1_done) {
      var_df73d99ad034466f += 35;
    }
  } else {
    tier3_done = 1;
    var_df73d99ad034466f = 0;
  }

  diceroll = randomintrange(1, totalchance);

  if(diceroll <= var_df73da9ad03448a2) {
    level.tierrewardcounts[0]++;
    streaktierlist = utility::array_randomize(level.killstreaktierlist[0]);
    return streaktierlist[0];
  }

  if(diceroll <= var_df73db9ad0344ad5) {
    level.tierrewardcounts[1]++;
    streaktierlist = utility::array_randomize(level.killstreaktierlist[1]);
    return streaktierlist[0];
  }

  if(diceroll <= var_df73d89ad034443c) {
    level.tierrewardcounts[2]++;
    streaktierlist = utility::array_randomize(level.killstreaktierlist[2]);
    return streaktierlist[0];
  }

  level.tierrewardcounts[3]++;
  streaktierlist = utility::array_randomize(level.killstreaktierlist[3]);
  return streaktierlist[0];
}

function processkillstreaksintotiers() {
  level.killstreaktierlist = [];
  level.killstreaktierlist[3] = ["cruise_predator", "scrambler_drone_guard", "uav"];
  level.killstreaktierlist[2] = ["precision_airstrike", "multi_airstrike", "bradley"];
  level.killstreaktierlist[1] = ["toma_strike", "uav", "pac_sentry", "white_phosphorus"];
  level.killstreaktierlist[0] = ["uav"];
}

function br_getrewardicon(streakname) {
  bundle = level.streakglobals.streakbundles[streakname];

  if(isDefined(bundle) && isDefined(bundle.hudicon)) {
    return bundle.hudicon;
  }

  return "";
}

function dropweaponcarepackage(position) {
  level endon(#"game_ended");
  dropstruct = airdrop::dropcratefrommanualheli(undefined, undefined, "battle_royale", position, (0, randomfloat(360), 0), 3000, 3000, position, airdrop::getbrcratedatabytype("weapon"));

  if(!isDefined(dropstruct)) {
    return;
  } else if(!isDefined(dropstruct.crate)) {
    return;
  }

  return dropstruct.crate;
}

function initdropbagsystem() {
  br_circle::registercirclecallbacks(17, &dangercircletick_dropbag, &dangermulticircletick_dropbag);
  airdrop::initplundercratedata();
  level.waypointstring["icon_waypoint_marker"] = "DROP_BAG";
  function_88948c0a5828f873();
  initdropbagvo();
}

function function_88948c0a5828f873() {
  level.dropbagstruct = spawnStruct();
  level.dropbagstruct.clusters = utility::getStructArray("dropBagClusterNode", "script_noteworthy");
  var_3dc35a132b24568b = utility::getStructArray("dropBagLocation", "script_noteworthy");

  foreach(location in var_3dc35a132b24568b) {
    location.inuse = 0;

    foreach(cluster in level.dropbagstruct.clusters) {
      if(location.target == cluster.targetname) {
        if(!isDefined(cluster.droplocations)) {
          cluster.droplocations = [];
        }

        if(cluster.droplocations.size < 7) {
          cluster.droplocations[cluster.droplocations.size] = location;
        }
      }
    }
  }
}

function initdropbagvo() {
  game["dialog"]["dropbag_incoming"] = "drpb_wzan_gmst";
}

function precomputedropbagpositions(var_aad72fa8acfad968) {
  playerlist = [];
  positionlist = [];
  circleorigin = br_circle::getsafecircleorigin();
  circleradius = br_circle::getsafecircleradius();
  teamlist = getarraykeys(level.teamdata);

  foreach(team in teamlist) {
    if(level.teamdata[team]["teamCount"] > 0) {
      foundsquadleader = 0;
      fallbackplayer = undefined;

      foreach(player in level.teamdata[team]["alivePlayers"]) {
        if(!isDefined(fallbackplayer) && !player.gulag) {
          fallbackplayer = player;
        }

        if(player.issquadleader && !player.gulag) {
          foundsquadleader = 1;
          playerlist[playerlist.size] = player;

          if(var_aad72fa8acfad968 && isDefined(level.br_spawns[player.team].groundorigin)) {
            positionlist[positionlist.size] = level.br_spawns[player.team].groundorigin;
          } else {
            positionlist[positionlist.size] = player.origin;
          }

          break;
        }
      }

      if(!foundsquadleader) {
        if(isDefined(fallbackplayer)) {
          player = fallbackplayer;
          playerlist[playerlist.size] = player;

          if(var_aad72fa8acfad968 && isDefined(level.br_spawns[player.team].groundorigin)) {
            positionlist[positionlist.size] = level.br_spawns[player.team].groundorigin;
          } else {
            positionlist[positionlist.size] = player.origin;
          }

          continue;
        }

        if(level.teamdata[team]["aliveCount"] > 0) {
          player = level.teamdata[team]["alivePlayers"][0];
          playerlist[playerlist.size] = player;

          for(var_306abb78b5914040 = 0; var_306abb78b5914040 < 10; var_306abb78b5914040++) {
            randangle = randomfloat(360);
            randrange = randomfloat(circleradius);
            randorigin = circleorigin + (cos(randangle) * randrange, sin(randangle) * randrange, 0);

            if(!outofbounds::ispointinoutofbounds(randorigin, team)) {
              break;
            }
          }

          if(var_306abb78b5914040 >= 10) {
            randorigin = circleorigin;
          }

          positionlist[positionlist.size] = randorigin;
        }
      }
    }
  }

  assert(positionlist.size == playerlist.size);
  var_48fdc150f20aa1a0 = 5;

  if(isDefined(level.dropbagstruct.clusters[0].droplocations) && level.dropbagstruct.clusters.size) {
    var_48fdc150f20aa1a0 = level.dropbagstruct.clusters[0].droplocations.size;
  }

  var_f25c33b04ba4c529 = getdvarfloat(@ "scr_dropbag_mindist", 3000);
  var_838d6aab14481c7b = getdvarfloat(@ "scr_dropbag_maxdist", 7000);
  defaultpos = spawnStruct();
  defaultpos.origin = (0, 0, 0);
  positions = [defaultpos];
  i_spread = getdvarint(@ "hash_5a52e56ad2e6cdfb", 128);

  if(isDefined(level.br_level)) {
    if(circleradius > 0) {
      positions = computedropbagpositions(positionlist, level.dropbagstruct.clusters, level.br_level.br_mapbounds, var_f25c33b04ba4c529, var_838d6aab14481c7b, 2000, var_48fdc150f20aa1a0, i_spread, circleorigin, circleradius * 0.95);
    } else {
      positions = computedropbagpositions(positionlist, level.dropbagstruct.clusters, level.br_level.br_mapbounds, var_f25c33b04ba4c529, var_838d6aab14481c7b, 2000, var_48fdc150f20aa1a0, i_spread);
    }
  }

  if(isDefined(positions)) {
    assert(positions.size == playerlist.size);

    for(i = 0; i < positions.size; i++) {
      player = playerlist[i];

      if(isDefined(positions[i].node)) {
        assert(isDefined(positions[i].index));
        clusterindex = positions[i].node;
        assert(clusterindex < level.dropbagstruct.clusters.size);
        cluster = level.dropbagstruct.clusters[clusterindex];
        spotindex = positions[i].index;
        assert(spotindex < cluster.droplocations.size);
        player.precomputeddropbagpos = cluster.droplocations[spotindex].origin;
        continue;
      }

      player.precomputeddropbagpos = positions[i].origin;
    }

    level.precomputeddropbags = 1;
    level thread spawndropbagsovertime(playerlist);
  }

  level thread managedropbags();
}

function managedropbags() {
  level endon(#"game_ended");
  level notify(#"hash_b3578f4551fcbab8");
  level endon(#"hash_b3578f4551fcbab8");
  crateindex = -1;

  while(true) {
    if(!isDefined(level.br_crates) || !level.br_crates.size) {
      crateindex = -1;
      wait 1;
      continue;
    }

    crateindex = (crateindex + 1) % level.br_crates.size;
    crate = level.br_crates[crateindex];

    if(!isDefined(crate)) {
      level.br_crates = function_5713d46873b29625(level.br_crates);
      waitframe();
      continue;
    }

    if(isDefined(crate.team) && crate.team != "neutral") {
      numuses = 0;

      if(isDefined(crate.numuses)) {
        numuses = crate.numuses;
      }

      if(numuses >= level.teamdata[crate.team]["teamCount"]) {
        crate thread airdrop::destroycrate();
        waitframe();
        continue;
      }
    }

    waitframe();
  }
}

function dangercircletick_dropbag(dangercircleorigin, dangercircleradius, thresholdradius) {
  var_1bdc861911b3625e = dangercircleradius + thresholdradius;
  var_b37e42f15ca6902b = var_1bdc861911b3625e * var_1bdc861911b3625e;

  foreach(crate in level.br_crates) {
    if(!isDefined(crate)) {
      continue;
    }

    var_8b217f269a1d0c8d = distance2dsquared(crate.origin, dangercircleorigin) + level.var_ea96217a33eb6457 > var_b37e42f15ca6902b;

    if(var_8b217f269a1d0c8d) {
      crate thread airdrop::destroycrate();
    }
  }
}

function dangermulticircletick_dropbag(dangercircleorigin, dangercircleradius, thresholdradius) {
  foreach(crate in level.br_crates) {
    if(!isDefined(crate)) {
      continue;
    }

    var_8b217f269a1d0c8d = !br_circle_util::ispointinmulticircledanger(crate.origin, level.var_ea96217a33eb6457);
    var_58431a2e02d6358 = br_circle_util::function_3199bf5530fd0bc2(crate.origin);

    if(var_8b217f269a1d0c8d && !var_58431a2e02d6358) {
      crate thread airdrop::destroycrate();
    }
  }
}

function cleanupallbutxcratesforteam(team, cratecount) {
  var_7f53a90499df4e37 = [];

  foreach(crate in level.br_crates) {
    if(!(isDefined(crate) && isDefined(crate.team)) || crate.team != team) {
      continue;
    }

    var_7f53a90499df4e37[var_7f53a90499df4e37.size] = crate;
  }

  var_5385c6d46d9f3a6c = var_7f53a90499df4e37.size - cratecount;

  if(var_5385c6d46d9f3a6c <= 0) {
    return;
  }

  for(index = var_5385c6d46d9f3a6c - 1; index >= 0; index--) {
    var_ee043a83253b1f47 = var_7f53a90499df4e37[index];
    var_ee043a83253b1f47 thread airdrop::destroycrate();
  }
}

function spawndropbagatposition(pos, dropbagspawntypeenum, staticSpawn) {
  cleanupallbutxcratesforteam(self.team, 1);
  startpos = pos;
  endpos = pos;

  if(!staticSpawn) {
    startpos = pos + (0, 0, 4096);
    endpos = pos + (0, 0, 512);
  }

  crate = airdrop::dropbrloadoutcrate(self.team, startpos, endpos);
  assert(isDefined(crate));
  crate endon(#"death");
  movingplatformcheck = spawnStruct();
  movingplatformcheck.origin = pos;
  movingplatformcheck.angles = (0, 0, 0);
  movingplatforminfo = movingplatformcheck utility::function_7c45b71b8e0d3cff();
  movingplatformcheck = undefined;

  if(isDefined(movingplatforminfo) && isDefined(movingplatforminfo.groundent)) {
    crate thread function_340d642e069cfff3(pos, movingplatforminfo.groundent);
  }

  if(utility::issharedfuncdefined(#"redeploy_drone", #"hash_d49bf9dc6525ee12")) {
    crate thread[[utility::getsharedfunc(#"redeploy_drone", #"hash_d49bf9dc6525ee12")]]();
  }

  if(br::function_a0a90a9479ad06ce()) {
    crate setscriptablepartstate("objective_map", "custom");
    crate.scriptedobjid = objidpoolmanager::requestobjectiveid(1);

    if(crate.scriptedobjid > -1) {
      objidpoolmanager::objective_add_objective(crate.scriptedobjid, "current", crate.origin, "ui_map_icon_drop_loadout");

      if(isDefined(crate.team)) {
        objective_removeallfrommask(crate.scriptedobjid);
        objective_showtoplayersinmask(crate.scriptedobjid);
        objective_addteamtomask(crate.scriptedobjid, crate.team);
        objective_setbackground(crate.scriptedobjid, 1);
      }

      objective_onentity(crate.scriptedobjid, crate);
      objective_setzoffset(crate.scriptedobjid, 70);
      crate thread function_f6ea98c189131426();
    }
  } else {
    crate.dropbagspawntypeenum = dropbagspawntypeenum;
    enabledropbagobjective(crate, dropbagspawntypeenum);
  }

  choosedropbagmodel(crate);

  if(!staticSpawn) {
    voplayers = [];

    foreach(teammate in level.teamdata[self.team]["alivePlayers"]) {
      if(isDefined(teammate) && !teammate br_public::isplayeringulag()) {
        voplayers[voplayers.size] = teammate;

        if(dropbagspawntypeenum == 1) {
          teammate thread hud_message::showsplash("br_airdrop_incoming_squad");
          continue;
        }

        teammate thread hud_message::showsplash("br_airdrop_incoming");
      }
    }

    if(!br_public::istutorial()) {
      br_public::brleaderdialogteam("dropbag_incoming", self.team, 1, 2, undefined);
    }
  }

  if(isbrgamemode()) {
    assert(isnumber(dropbagspawntypeenum));
    br_analytics::branalytics_dropbagdeployed(self, pos, dropbagspawntypeenum, crate);
  }

  airdrop::function_93131a7c7bf0090e(crate, ["pos": pos, "func": "spawnDropBagAtPosition"]);
  return crate;
}

function function_340d642e069cfff3(pos, movingplatform) {
  self endon(#"collision");
  var_edac6269d79aec69 = rotatevector(pos - movingplatform.origin, -1 * movingplatform.angles);
  waitframe();

  while(isDefined(self) && isDefined(movingplatform)) {
    var_c45275327f14efbb = rotatevector(var_edac6269d79aec69, movingplatform.angles);
    self.origin = ((movingplatform.origin + var_c45275327f14efbb)[0], (movingplatform.origin + var_c45275327f14efbb)[1], self.origin[2]);
    waitframe();
  }
}

function function_f6ea98c189131426() {
  level endon(#"game_ended");
  self waittill(#"death");
  objidpoolmanager::returnobjectiveid(self.scriptedobjid);
}

function spawndropbagsovertime(playerlist) {
  foreach(player in playerlist) {
    if(!isDefined(player)) {
      continue;
    }

    position = player.precomputeddropbagpos;
    circleorigin = undefined;

    if(isDefined(level.br_circle.safecircleent)) {
      circleorigin = br_circle::getsafecircleorigin();
    }

    var_9eb42e67f47e21d5 = br_circle::function_7816347ed744dd74(position, circleorigin);
    var_92d3f4cecd957974 = 1;

    if(getdvarint(@ "hash_589c7488b192cb36", 0) == 1) {
      var_92d3f4cecd957974 = 0;
    }

    thread airdrop_loadout_crate::spawnLoadoutCrate(player, var_9eb42e67f47e21d5, var_92d3f4cecd957974);
    waitframe();
  }
}

function spawndropbagonlanding() {
  choosenlocation = undefined;
  choosenlocation = findunuseddropbaglocation(self);

  if(!isDefined(choosenlocation)) {
    var_f25c33b04ba4c529 = getdvarfloat(@ "scr_dropbag_mindist", 3000);
    var_838d6aab14481c7b = getdvarfloat(@ "scr_dropbag_maxdist", 7000);
    choosenlocation = calculatedroplocationnearlocation(self, var_f25c33b04ba4c529, var_838d6aab14481c7b);
  }

  if(isDefined(choosenlocation)) {
    thread airdrop_loadout_crate::spawnLoadoutCrate(self, choosenlocation.origin, 3);
    level thread managedropbags();
  }
}

function findunuseddropbaglocation(player) {
  var_cd202c5047678f = [];
  var_f25c33b04ba4c529 = getdvarfloat(@ "scr_dropbag_mindist", 3000);
  var_838d6aab14481c7b = getdvarfloat(@ "scr_dropbag_maxdist", 7000);
  mindistsq = var_f25c33b04ba4c529 * var_f25c33b04ba4c529;
  maxdistsq = var_838d6aab14481c7b * var_838d6aab14481c7b;

  foreach(cluster in level.dropbagstruct.clusters) {
    disttoplayer = distance2dsquared(player.origin, cluster.origin);

    if(disttoplayer >= mindistsq && disttoplayer <= maxdistsq) {
      var_cd202c5047678f[var_cd202c5047678f.size] = cluster;
    }
  }

  if(var_cd202c5047678f.size == 0) {
    return;
  }

  var_cd202c5047678f = utility::array_randomize(var_cd202c5047678f);
  var_96f74d0d7846f5a = 0;

  foreach(cluster in var_cd202c5047678f) {
    var_fa99ddd29deeab6f = utility::array_randomize(cluster.droplocations);

    foreach(location in var_fa99ddd29deeab6f) {
      if(!location.inuse) {
        location.inuse = 1;
        return location;
      }
    }
  }
}

function enabledropbagobjective(crate, spawntypeenum) {
  crate setotherent(self);

  if(spawntypeenum == 1) {
    crate setscriptablepartstate("objective", "active_squad");
  } else {
    crate setscriptablepartstate("objective", "active");
  }

  crate.objectivevisible = 1;
}

function function_cf65cd66f60f3e8(crate) {
  if(crate.dropbagspawntypeenum == 1) {
    crate setscriptablepartstate("objective", "active_squad");
  } else {
    crate setscriptablepartstate("objective", "active");
  }

  crate.objectivevisible = 1;
}

function disabledropbagobjective(crate) {
  crate setscriptablepartstate("objective", "inactive");
  crate.objectivevisible = 0;
}

function choosedropbagmodel(crate) {
  crate setotherent(self);
  crate setscriptablepartstate("model", "choose");
}

function delaydropbags(delayarray) {
  level endon(#"game_ended");
  delaytimeused = 0;

  foreach(delayseconds in delayarray) {
    waittime = delayseconds - delaytimeused;

    if(waittime > 0) {
      wait waittime;
    }

    delaytimeused = delayseconds;
    precomputedropbagpositions(0);
  }
}

function allowreuseofalldropbags() {
  if(br_gametypes::isfeaturedisabled(#"dropbag")) {
    return;
  }

  if(getdvarint(@ "hash_c6b2a81c842303b0", 0)) {
    return;
  }

  foreach(crate in level.br_crates) {
    if(!(isDefined(crate) && isDefined(crate.team)) || crate.team != self.team) {
      continue;
    }

    var_add663b7864d49e9 = isDefined(crate.playerscaptured) && isDefined(crate.playerscaptured[self getentitynumber()]);

    if(var_add663b7864d49e9) {
      crate.playerscaptured[self getentitynumber()] = undefined;

      for(index = 0; index < crate.playersused.size; index++) {
        if(crate.playersused[index] == self) {
          crate.playersused[index] = undefined;
        }
      }

      crate.playersused = function_5713d46873b29625(crate.playersused);
      crate.numuses--;
    }

    if(!crate.objectivevisible) {
      function_cf65cd66f60f3e8(crate);
    }
  }
}

function onplayerrespawn() {
  allowreuseofalldropbags();
}

function function_917052e8fdee7ef1() {
  if(!isDefined(self) || self.gulag) {
    return;
  }

  mindist = 120;
  maxdist = 360;
  var_71c10bd5e6bea477 = calculatedroplocationnearlocation(self, mindist, maxdist);

  if(isDefined(var_71c10bd5e6bea477)) {
    thread airdrop_loadout_crate::spawnLoadoutCrate(self, var_71c10bd5e6bea477.origin, 4);
    level thread managedropbags();
  }
}

function testmissionrewards() {
  runmissionrewarddelivery(level.players[0], level.players[0], undefined, 3);
}

function findclosestdroplocation(startlocation) {
  var_a81d35a55404701b = sortbydistance(level.dropbagstruct.clusters, startlocation.origin);

  foreach(cluster in var_a81d35a55404701b) {
    var_fa99ddd29deeab6f = utility::array_randomize(cluster.droplocations);

    foreach(location in var_fa99ddd29deeab6f) {
      if(!location.inuse) {
        location.inuse = 1;
        return location;
      }
    }
  }
}

function calculatedroplocationnearlocation(location, mindist, maxdist) {
  pos = location.origin;
  x = undefined;
  y = undefined;
  diceroll = randomint(2);
  direction = diceroll ? -1 : 1;

  if(direction > 0) {
    x = randomfloatrange(pos[0] + mindist * direction, pos[0] + maxdist * direction);

    if(x >= level.br_level.br_mapbounds[0][0]) {
      x = level.br_level.br_mapbounds[0][0] - 250;
    }
  } else {
    x = randomfloatrange(pos[0] + maxdist * direction, pos[0] + mindist * direction);

    if(x <= level.br_level.br_mapbounds[1][0]) {
      x = level.br_level.br_mapbounds[1][0] + 250;
    }
  }

  diceroll = randomint(2);
  direction = diceroll ? -1 : 1;

  if(direction > 0) {
    y = randomfloatrange(pos[1] + mindist * direction, pos[1] + maxdist * direction);

    if(y >= level.br_level.br_mapbounds[0][1]) {
      y = level.br_level.br_mapbounds[0][1] - 250;
    }
  } else {
    y = randomfloatrange(pos[1] + maxdist * direction, pos[1] + mindist * direction);

    if(y <= level.br_level.br_mapbounds[1][1]) {
      y = level.br_level.br_mapbounds[1][1] + 250;
    }
  }

  if(isnavmeshloaded()) {
    pointonnavmesh = getclosestpointonnavmesh((x, y, pos[2]));

    if(isDefined(pointonnavmesh)) {
      droplocation = spawnStruct();
      droplocation.origin = pointonnavmesh;
      return droplocation;
    }
  }

  droplocation = spawnStruct();
  droplocation.origin = (x, y, pos[2]);
  return droplocation;
}

function debugsphereonlocation(origin) {
  sphere(origin, 200, (1, 0, 0), 0, 5000);
}

function maskobjectivetoplayerssquad(objective, var_41dcfdcc56c5b9c6) {
  objective.visibilitymanuallycontrolled = 1;
  objective_removeallfrommask(objective.objidnum);

  foreach(player in level.squaddata[var_41dcfdcc56c5b9c6.team][var_41dcfdcc56c5b9c6.sessionsquadid].players) {
    objective_addclienttomask(objective.objidnum, player);
  }
}