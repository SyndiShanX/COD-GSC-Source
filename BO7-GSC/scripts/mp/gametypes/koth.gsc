/*****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\koth.gsc
*****************************************/

#using script_11083f13727030d8;
#using script_194f8050b4a6d3a1;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using script_382bf8d77c4fd348;
#using script_39ecc21922ab862e;
#using script_3af635ec59e4f533;
#using script_3c8ea7f78632414c;
#using script_405f357b051e0bc8;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using scripts\mp\common\equipment\smoke_grenade.gsc;
#using script_596b87215f1ff115;
#using script_5b21ba28a2525703;
#using script_5b78ae7272e25970;
#using script_5c71abbf7c9f54bc;
#using script_6995a3eb7d571a9f;
#using script_d661692006989e6;
#using script_df8c162c8d4de02;
#using scripts\common\callback_sequence;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\telemetry_utils;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\callouts;
#using scripts\mp\challenges;
#using scripts\mp\codcaster_utils;
#using scripts\mp\codcasterclientmatchdata;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\common;
#using scripts\mp\gametypes\grnd;
#using scripts\mp\gametypes\obj_zonecapture;
#using scripts\mp\globallogic;
#using scripts\mp\hostmigration;
#using scripts\mp\hud_message;
#using scripts\mp\matchdata;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\persistence;
#using scripts\mp\rank;
#using scripts\mp\spawnfactor;
#using scripts\mp\spawnlogic;

#namespace koth;

function private autoexec function_7ccdb82a7dde8fc() {
  system::register(#"koth", #"hash_14422d680476f578", &function_a53b566f98941da2, undefined, 1);
}

function private function_a53b566f98941da2() {
  if(namespace_6c750c29e7368686::is_enabled() && level.gametype == "koth") {
    script_label = 1;

    foreach(var_1d3cc8802c46b60a in utility::getStructArray("gameobject")) {
      var_f7f9c74e4638fb4 = string(script_label);

      foreach(var_9c6dcbb5ff904e2f in utility::function_b7f3d374aa10aa51("mp_chevron", "targetname", var_1d3cc8802c46b60a.origin, 700)) {
        if(var_1d3cc8802c46b60a.chevrons == var_9c6dcbb5ff904e2f.script_label) {
          var_9c6dcbb5ff904e2f.script_label = var_f7f9c74e4638fb4;
        }
      }

      var_1d3cc8802c46b60a.script_label = var_f7f9c74e4638fb4;
      var_1d3cc8802c46b60a.chevrons = var_f7f9c74e4638fb4;
      script_label++;
    }
  }
}

function main() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  globallogic::init();
  globallogic::setupcallbacks();

  if(isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    gameobjects_common::function_22117b1fd559026f("hardpoint", {
      #manual_drop: 1, #var_7f4958ce4e4277c3: #"hash_bb332da19f9944df", #var_ff4d17b64b5b06ae: 1, #var_333d3689d793bcc7: 0, #var_6d80c124ced63cd5: 0, #var_c68e9f43ed9cc918: #"hash_a1360b18943e920", #var_d7c90dc73c1dcba8: (0, 0, 0), #objective_icon_offset: (0, 0, 0), #angles: (0, 0, 0), #origin: (0, 0, 0)
    }, &function_51483b09a1807cd7);
  } else {
    allowed[0] = game_utility::getgametype();
    allowed[1] = "hardpoint";
    allowed[2] = "tdm";

    if(game_utility::function_ae97372c83da7acc() || level.leagueplaymatch) {
      allowed[0] = game_utility_mp::getbasegametype();
    }

    gameobjects::main(allowed);
  }

  if(getgametypenamekey() == "koth_sg") {
    level thread function_5b9514e060bb4725();
  }

  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();
  callback::add(#"player_spawned", &onspawnplayer);
  callback::add(#"hash_244314ef9125e636", &function_8314535b81f548e);
  level.hpstarttime = 0;
  level.scoreperplayer = undefined;
  level.teambased = 1;
  level.onstartgametype = &onstartgametype;
  level.onplayerconnect = &onplayerconnect;
  level.getspawnpoint = &getspawnpoint;
  level.onrespawndelay = &getrespawndelay;
  level.lastcaptime = gettime();
  level.usezonecapture = 1;
  level.getkothzonedeadzonedist = &getkothzonedeadzonedist;
  level.onplayerjoinedteam = &obj_zonecapture::onplayerjoinedteam;
  level.disablebuddyspawn = 1;
  level.var_40cd999d911308e0 = &game_utility_mp::function_24298f56712800ff;
  level.var_e16ef107a3dd572b = &game_utility_mp::function_84968d430abf1672;
  level.ontimelimit = &ontimelimit;
  level.var_813f2ea1f9452bdb = &function_54cc863ef55e7de4;
  level.lastcaptureteam = undefined;
  level.previousclosespawnent = undefined;
  level.var_cf6229770b047f38 = [];
  setomnvar("ui_hq_num_alive", 0);
  setomnvar("ui_hq_ownerteam", -1);
  level.nosuspensemusic = 1;
  thread writeplayerrotationscoretomatchdataongameend();
  utility::registersharedfunc(#"hash_509257e4c480c6b9", #"hash_cda4308a680a661b", &function_aa8f15d9f14b98cc);
  utility::registersharedfunc(#"hash_509257e4c480c6b9", #"hash_fe4eaea2df7a50a0", &function_537d9824316d5d99);
  utility::registersharedfunc(#"hash_509257e4c480c6b9", #"hash_78baf065cea30b57", &function_8e962c96d8c8c798);
  utility::registersharedfunc(#"hash_509257e4c480c6b9", #"hash_c12aeffe513b639b", &function_b290f77c226a8e24);
  utility::registersharedfunc(#"hash_509257e4c480c6b9", #"hash_4356b4516dc478f2", &function_25234f064d30984b);
  namespace_3414fea804a39748::initialize();

  if(getdvarint(@ "hash_3288df25c3558e8d", 0)) {
    level thread function_37f2fbfcbc315f3a();
  }
}

function function_5b9514e060bb4725() {
  level endon(#"game_ended");
  waittillframeend();
  audio_utility::snd_transient_load("mp_gametype_stopgo_t10");
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  level.zoneduration = getmatchrulesdata("kothData", "zoneLifetime") ?? 60;
  level.zonecapturetime = getmatchrulesdata("kothData", "zoneCaptureTime") ?? 0;
  level.firstzoneactivationdelay = getmatchrulesdata("kothData", "firstZoneActivationDelay") ?? 30;
  level.zoneactivationdelay = getmatchrulesdata("kothData", "zoneActivationDelay") ?? 0;
  level.nextzonerevealtime = getmatchrulesdata("kothData", "nextZoneRevealTime") ?? 12;
  level.zonemajoritycapture = getmatchrulesdata("kothData", "zoneMajorityCapture") ?? 0;
  level.zonerandomlocationorder = getmatchrulesdata("kothData", "randomLocationOrder") ?? 0;
  level.zoneadditivescoring = getmatchrulesdata("kothData", "additiveScoring") ?? 0;
  level.pausemodetimer = getmatchrulesdata("kothData", "pauseTime") ?? 1;
  level.spawndelay = getmatchrulesdata("kothData", "spawnDelay") ?? 0;
  level.disableOverTime = getmatchrulesdata("kothData", "disableOverTime") ?? 0;
  level.useFrontlineSpawns = getmatchrulesdata("kothData", "useFrontlineSpawns") ?? 0;
  assert(level.zoneduration >= level.nextzonerevealtime, "<dev string:x24>");

  if(level.zoneduration < level.nextzonerevealtime) {
    level.nextzonerevealtime = level.zoneduration;
  }
}

function onstartgametype() {
  foreach(entry in level.teamnamelist) {
    game_utility_mp::setobjectivetext(entry, level.gametypebundle.var_2f7685bc356f2177 ?? &"objectives/koth");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, level.gametypebundle.var_b960727c135905a5 ?? &"objectives/koth");
    } else {
      game_utility_mp::setobjectivescoretext(entry, level.gametypebundle.var_2e18572f0c5ef5ab ?? &"objectives/koth_score");
    }

    game_utility_mp::setobjectivehinttext(entry, level.gametypebundle.var_2e18572f0c5ef5ab ?? &"objectives/koth_hint");
  }

  setclientnamemode("auto_change");

  if(isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    game[#"hardpoint"] = {};
    game[#"hardpoint"].var_e730497c0c111e6c = [];
    callback::function_dc654a4d4126a928(#"hash_92c01688276809dc", #"hash_6947ec89a1af6d69", &function_2b3b81181607daf4);
    callback::function_dc654a4d4126a928(#"hash_89cf712b23a4d7b5", #"hash_6947ec89a1af6d69", &function_83c3ac8632599103);
    callback::function_dc654a4d4126a928(#"hash_3c955b1e6fcd76eb", #"hash_6947ec89a1af6d69", &function_94a6de4e2d6c3b57);
    callback::function_dc654a4d4126a928(#"hash_45277be78cb54c51", #"hash_6947ec89a1af6d69", &function_80569e83bd3abfbf);
    callback::function_dc654a4d4126a928(#"hash_3aba7df6443df11d", #"hash_6947ec89a1af6d69", &function_aaa1ceb9e48346dc);
    callback::function_dc654a4d4126a928(#"hash_2e3e0663aecb6f19", #"hash_6947ec89a1af6d69", &function_ceadb54c29c1a81a);
    callback::function_dc654a4d4126a928(#"hash_29eede2365f9349a", #"hash_6947ec89a1af6d69", &function_5a35159676e6e80d);
    callback::function_dc654a4d4126a928(#"hash_a836ce9ab43d9e2", #"hash_6947ec89a1af6d69", &function_7cdc324e89ab9447);
    callback::function_dc654a4d4126a928(#"hash_e3206e8d5d3df1e3", #"hash_6947ec89a1af6d69", &function_af7aa9229b9eb5e8);
    callback::function_dc654a4d4126a928(#"hash_300ad54dcc9beab1", #"hash_6947ec89a1af6d69", &function_d3f276c6e626d80);
    callback::function_dc654a4d4126a928(#"hash_629949853fbabab8", #"hash_6947ec89a1af6d69", &function_7deb426f5232fa5f);

    if(istrue(level.var_93538358e814c907.var_5f329cd264226f08)) {
      utility::flag_wait("cs_gameobjects_constructed");
    } else {
      utility::flag_wait("gameobject_system_post_init");
      function_bf70e8e73e6ea0dc();
      waitframe();
    }
  } else {
    level thread setupzones();
    setkothwaypoints();
    seticonnames();
  }

  initspawns();

  if(!namespace_3414fea804a39748::is_enabled()) {
    if(!level.zonerandomlocationorder) {
      remaphardpointorder();
    }

    level thread function_c9f2bf077a1911b2();
    level thread hardpointmainloop();

    if(level.useFrontlineSpawns) {
      if(!function_9340dd398350d3d0(#"hash_a46e50dfb2accb0d")) {
        level thread function_7c65112bbbcce351();
      }
    }

    level thread function_c44cad38144a7e70();
    level thread function_72b77b174bc3e293();
    level thread function_2a38489a87451203();
    level thread function_deb3339bd967f61e();
    level thread function_e943dce050e3f40d();

    return;
  }

  level thread function_e943dce050e3f40d();

  thread function_a2e128cd11f503ce();
}

function function_7c65112bbbcce351() {
  level endon(#"game_ended");

  while(true) {
    if(isDefined(level.zone)) {
      zone = level.zone;
      info = zone.trigger.script_noteworthy;

      if(getdvarint(@ "hash_71e755c6249ab661", 0)) {
        select = getdvarint(@ "hash_71e755c6249ab661", 0);

        if(select == 1) {
          info = "<dev string:x71>";
        }

        if(select == 2) {
          info = "<dev string:x72>";
        }

        if(select == 3) {
          info = "<dev string:x7e>";
        }
      }

      if(info) {
        origin = zone.curorigin;

        sphere(origin, 16, (1, 1, 1), 0, 10);

        if(info == "free_rotate") {
          function_3a3922697553fbc2();
          enablefrontlinecriticalfactor(origin);
        } else {
          angles = int(info);
          dir = anglesToForward((0, angles, 0));
          enablefrontlinecriticalfactor(origin, dir);
        }
      } else {
        function_3a3922697553fbc2();
      }
    }

    wait 0.5;
  }
}

function updategametypedvars() {
  common::updatecommongametypedvars();

  if(game_utility_mp::matchmakinggame() && !game_utility_mp::isanymlgmatch() && getdvarint(@ "hash_56937a1bd450393d", 15) != 0) {
    level.zoneactivationdelay = adjustzoneactivationdelayforlargemaps();
  }
}

function function_54cc863ef55e7de4() {
  if(level.scoremod["kill"] > 0 && dialog_utility::function_43fdffbf2a27712c(#"boost_groundwar", self.team)) {
    dialog::leaderdialogonplayer(#"boost_groundwar", "introboost");
    return true;
  }

  return false;
}

function adjustzoneactivationdelayforlargemaps() {
  mapname = game_utility::getmapname();

  switch (mapname) {
    case #"hash_62c07791a2eda185":
    case #"hash_f09747c9feb47eb1":
    case #"hash_fcab5810ee4c6dc2":
      return getdvarint(@ "hash_56937a1bd450393d", 15);
    case #"hash_a8b272dba33a4aed":
      return (getdvarint(@ "hash_56937a1bd450393d", 15) + 15);
    default:
      return level.zoneactivationdelay;
  }
}

function seticonnames() {
  level.icontarget = "koth_target";
  level.iconneutral = "koth_neutral";
  level.iconcapture = "koth_destroy";
  level.icondefend = "koth_defend";
  level.iconcontested = "koth_contested";
  level.icontaking = "koth_taking";
  level.iconlosing = "koth_losing";
  level.icondefending = "koth_defending";
  level.iconnext = "koth_next";
}

function hardpointmainloop() {
  level endon(#"game_ended");
  setomnvar("ui_objective_timer_stopped", 1);
  setomnvar("ui_hardpoint_timer", 0);
  level.zone = getfirstzone();
  firstzone = 1;
  level.var_be2c827a0dff398b = 1;
  level.kothhillrotation = 0;

  if(!flags::gameflag("prematch_done")) {
    level utility::waittill_any("prematch_done", "start_mode_setup");
  }

  level.favorclosespawnent = level.zone;
  telemetry_data = spawnStruct();
  telemetry_data.player = level.zone;
  telemetry_data.eventname = "hill_moved";
  telemetry_data.position = level.zone.trigger.origin;
  telemetry_utils::function_af2d366f9522f76f("callback_on_game_event", telemetry_data);
  namespace_26d230c726563961::function_28103d3430792dce(level.zone.trigger.origin, #"hash_a042f821efa3155c");
  flags::gameflagwait("prematch_done");

  if(level.pausemodetimer) {
    level gamelogic_mp::pausetimer();
  }

  setomnvar("ui_objective_timer_stopped", 0);
  level.zone obj_zonecapture::activatezone();
  level.zone gameobjects::setvisibleteam("any");
  level.zone gameobjects::setobjectivestatusicons(level.icontarget);
  level.zone.active = 1;
  var_3cfcfd857dedb22b = 0;

  if(level.firstzoneactivationdelay) {
    var_3cfcfd857dedb22b = 1;
    level.zoneendtime = int(gettime() + level.firstzoneactivationdelay * 1000);
    level.var_bb021b9622bb5bba = int(gettime() + (level.firstzoneactivationdelay + level.zoneduration) * 1000);
    setomnvar("ui_hardpoint_timer", level.zoneendtime);
    setomnvar("ui_hq_status", 12);
    level.zoneislocked = 1;

    if(isDefined(level.zone.objidnum)) {
      objective_lock(level.zone.objidnum, 1);
    }

    level thread hud_message::updatematchstatushintforallplayers(undefined, #"hash_3a0601d819e75e10", #"hash_3a0601d819e75e10");
    namespace_26d230c726563961::function_28103d3430792dce(level.zone.curorigin, #"hash_44446e4b71cd388b");
    level thread waitthenplaynewobj();

    if(level.gametypebundle.var_cfbfe6e7f54445d4) {
      level.zone thread gameobjects::function_d7321ef757ecefd7(level.firstzoneactivationdelay);
    }

    wait level.firstzoneactivationdelay;
    level.zoneislocked = 0;

    if(isDefined(level.zone.objidnum)) {
      objective_lock(level.zone.objidnum, 0);
    }

    level thread hud_message::updatematchstatushintforallplayers(undefined, #"koth_zone_capture", #"koth_zone_capture");
    namespace_26d230c726563961::function_28103d3430792dce(level.zone.curorigin, #"hash_a042f821efa3155c");
    codcaster_utils::function_3038b6eafc46c037(5, "free");
  }

  level.zone notify(#"hash_63d009bc3c724a01");

  while(true) {
    if(!isDefined(level.mapcalloutsready)) {
      level thread setupzonecallouts(firstzone);
    }

    level.objectivesetorder = 1;

    if(level.pausemodetimer) {
      level gamelogic_mp::resumetimer();
    }

    waittillframeend();
    level.zone gameobjects::enableobject();
    level.zone.capturecount = 0;

    if(level.codcasterenabled) {
      level.zone thread obj_zonecapture::trackgametypevips();
    }

    spawnlogic::clearlastteamspawns();
    function_bfc094fab36905d8(var_3cfcfd857dedb22b, firstzone);
    firstzone = 0;
    var_3cfcfd857dedb22b = 0;
    level.var_be2c827a0dff398b = 0;
    setomnvar("ui_hq_status", 10);
    spawnlogic::clearlastteamspawns();
    hpcaptureloop();
    ownerteam = level.zone gameobjects::getownerteam();

    if(level.pausemodetimer) {
      level gamelogic_mp::resumetimer();
    }

    level.lastcaptureteam = undefined;
    level.zone killhardpointvfx();
    level.zone.active = 0;

    if(level.usehpzonebrushes) {
      foreach(player in level.players) {
        level.zone obj_zonecapture::hideplayerspecificbrushes(player);
      }
    }

    if(level.objectives.size > 1) {
      level.zone gameobjects::disableobject();
      level.zone gameobjects::allowuse("none");
      level.zone gameobjects::setownerteam("neutral");
      updateservericons("zone_shift", 0);
      level notify(#"zone_reset");
      setomnvar("ui_hq_status", -1);
      spawn_next_zone();
    }

    wait 1;
  }
}

function waitthenplaynewobj() {
  if(level.infilvotiming) {
    wait 9.5;
  } else {
    wait 7;
  }

  foreach(entry in level.teamnamelist) {
    dialog::statusdialog(#"hp_first", entry);
  }
}

function killhardpointvfx() {
  foreach(player in level.players) {
    foreach(hpvfx in player._hardpointeffect) {
      player._hardpointeffect = arrayremove(player._hardpointeffect, hpvfx);

      if(isDefined(hpvfx)) {
        hpvfx delete();
      }
    }
  }

  if(isDefined(self.neutralhardpointfx) && self.neutralhardpointfx.size > 0) {
    foreach(hpvfx in self.neutralhardpointfx) {
      hpvfx delete();
    }
  }

  self.neutralhardpointfx = [];
}

function remaphardpointorder() {}

function getfirstzone() {
  if(isDefined(level.remappedhpzoneorder)) {
    zone = level.objectives[level.remappedhpzoneorder[0]];
    level.prevzoneindex = 0;
    level.futurezone = level.objectives[level.remappedhpzoneorder[1]];
  } else {
    zone = level.objectives["1"];
    level.prevzoneindex = 1;
    level.activezone = zone;

    if(level.objectives.size == 1) {
      level.nextzone = zone;
    } else {
      level.nextzone = level.objectives["2"];
    }

    level.futurezone = level.nextzone;
  }

  if(isDefined(zone.trigger)) {
    zone.trigger utility::trigger_on();
  }

  return zone;
}

function getnextzone() {
  level notify(#"hash_1b5bbffaef456a28");

  if(level.zonerandomlocationorder) {
    var_8493e175a66447ea = [];

    foreach(entry in level.teamnamelist) {
      var_8493e175a66447ea[entry] = (0, 0, 0);
    }

    livingplayers = game_utility_mp::getpotentiallivingplayers();

    foreach(player in livingplayers) {
      if(player.team == "spectator") {
        continue;
      }

      var_8493e175a66447ea[player.team] += player.origin;
    }

    avgpos = [];

    foreach(entry in level.teamnamelist) {
      players = teams::getteamdata(entry, "players");
      teamsize = max(players.size, 1);
      avgpos[entry] = var_8493e175a66447ea[entry] / teamsize;
    }

    if(!isDefined(level.prevzonelist) || isDefined(level.prevzonelist) && level.prevzonelist.size == level.objectives.size - 1) {
      level.prevzonelist = [];
    }

    level.prevzonelist[level.prevzonelist.size] = level.prevzoneindex;
    playerweight = 0.7;
    zoneweight = 0.3;
    bestzoneindex = undefined;
    bestcost = undefined;

    foreach(objective in level.objectives) {
      skip = 0;

      foreach(zoneindex in level.prevzonelist) {
        if(objective.objectivekey == string(zoneindex)) {
          skip = 1;
          break;
        }
      }

      if(skip) {
        continue;
      }

      zone = objective;
      playercost = 0;

      foreach(entry in level.teamnamelist) {
        playercost += distance2dsquared(zone.curorigin, avgpos[entry]);
      }

      zonecost = distance2dsquared(zone.curorigin, level.zone.curorigin);
      totalcost = playercost * playerweight + zonecost * zoneweight;

      if(!isDefined(bestcost) || totalcost > bestcost) {
        bestcost = totalcost;
        bestzoneindex = objective.objectivekey;
      }
    }

    zone = level.objectives[bestzoneindex];
    level.prevzoneindex = bestzoneindex;
  } else if(isDefined(level.remappedhpzoneorder)) {
    level.prevzoneindex++;

    if(level.prevzoneindex > level.remappedhpzoneorder.size - 1) {
      level.prevzoneindex = 0;
    }

    zone = level.objectives[level.remappedhpzoneorder[level.prevzoneindex]];
    futurezone = level.prevzoneindex + 1;

    if(futurezone > level.remappedhpzoneorder.size - 1) {
      futurezone = 0;
    }

    level.futurezone = level.objectives[level.remappedhpzoneorder[futurezone]];
  } else {
    level.prevzoneindex++;

    if(level.prevzoneindex > level.objectives.size) {
      level.prevzoneindex = 1;
    }

    zone = level.objectives[string(level.prevzoneindex)];
    futurezone = level.prevzoneindex + 1;

    if(futurezone > level.objectives.size) {
      futurezone = 1;
    }

    level.futurezone = level.objectives[string(futurezone)];
  }

  return zone;
}

function activatezone(firstactivation) {
  zone = self;
  zone callback::add("zone_unoccupied", &onunoccupied);
  zone callback::add("zone_captured", &oncaptured);

  if(!isDefined(zone.onplayerenter)) {
    zone.onplayerenter = &onplayerenter;
  }

  if(!isDefined(zone.onplayerexit)) {
    zone.onplayerexit = &onplayerexit;
  }

  zone obj_zonecapture::activatezone();
  zone function_895b8e3d587396fa();
  zone function_d49fd1c2d04de373();
  function_89b712a46e53a1cf();
  matchtimems = matchdata::function_47550968a937b67e(gettime());
  dlog_recordevent("dlog_event_mp_objective_status", ["key", zone.objectivekey, "match_time_ms", matchtimems, "is_active", 1]);
  dlog_recordevent("dlog_event_mp_objective_ownership_changed", ["key", zone.objectivekey, "team", "neutral", "match_time_ms", matchtimems]);
  dlog_recordevent("dlog_event_mp_objective_move", ["pos_x", zone.curorigin[0], "pos_y", zone.curorigin[1], "key", zone.objectivekey, "match_time_ms", matchtimems]);
}

function deactivatezone() {
  dlog_recordevent("dlog_event_mp_objective_status", ["key", self.objectivekey, "match_time_ms", matchdata::function_47550968a937b67e(gettime()), "is_active", 0]);
  callback::remove("zone_unoccupied", &onunoccupied);
  callback::remove("zone_captured", &oncaptured);
  function_895b8e3d587396fa();
  obj_zonecapture::deactivatezone();
}

function spawn_next_zone() {
  writecurrentrotationteamscore();
  level.var_dc73e2973c494042 = level.zone.lastclaimteam;
  level.zone deactivatezone();
  level.zone = getnextzone();
  level.kothhillrotation++;
  level.zone obj_zonecapture::activatezone();
  level.favorclosespawnent = level.zone;
  level.zone.active = 1;
  level.zone.lastactivatetime = gettime();

  if(level.zoneactivationdelay > 0) {
    level.zone gameobjects::setobjectivestatusicons(level.icontarget);
  } else {
    level.zone gameobjects::setobjectivestatusicons(level.iconneutral);
  }

  telemetry_data = spawnStruct();
  telemetry_data.player = level.zone;
  telemetry_data.eventname = "hill_moved";
  telemetry_data.position = level.zone.trigger.origin;
  telemetry_utils::function_af2d366f9522f76f("callback_on_game_event", telemetry_data);
  namespace_26d230c726563961::function_28103d3430792dce(level.zone.trigger.origin, #"hash_53dc3d826609139a");
}

function function_d49fd1c2d04de373() {
  self.spawninfluencers = [];
  origin = level.zone.trigger.origin;

  if(spawnlogic::function_a61d7f2f7cf23a88(self.var_38071741325f3547)) {
    self.spawninfluencers[#"hash_7cebf9e340111eb7"] = spawnlogic::addspawninfluencer(#"hash_7cebf9e340111eb7", origin);
    spawnlogic::influencersetspawnpointlist(self.spawninfluencers[#"hash_7cebf9e340111eb7"], self.var_38071741325f3547);
  }

  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    self.spawninfluencers[#"hash_11bd259a34aadffc"] = spawnlogic::addspawninfluencer(#"hash_11bd259a34aadffc", origin);

    if(spawnlogic::function_a61d7f2f7cf23a88(self.spawnset)) {
      self.spawninfluencers[#"hash_78d68ca5b33f3f12"] = spawnlogic::addspawninfluencer(#"hash_78d68ca5b33f3f12", origin);
      spawnlogic::influencersetspawnpointlist(self.spawninfluencers[#"hash_78d68ca5b33f3f12"], self.spawnset);
    }

    function_6231e013f2407802();
  }
}

function function_6231e013f2407802(team = undefined) {
  if(isDefined(self.spawninfluencers[#"hash_2592d46fa8cdaed3"])) {
    spawnlogic::removespawninfluencer(self.spawninfluencers[#"hash_2592d46fa8cdaed3"]);
    self.spawninfluencers[#"hash_2592d46fa8cdaed3"] = undefined;
  }

  if(isDefined(self.spawninfluencers[#"hash_1c79f4698d55c968"])) {
    spawnlogic::removespawninfluencer(self.spawninfluencers[#"hash_1c79f4698d55c968"]);
    self.spawninfluencers[#"hash_1c79f4698d55c968"] = undefined;
  }

  if(!spawnlogic::function_a61d7f2f7cf23a88(self.var_6c887d7c1e15adc2)) {
    return;
  }

  origin = level.zone.trigger.origin;

  if(!isDefined(team)) {
    self.spawninfluencers[#"hash_1c79f4698d55c968"] = spawnlogic::addspawninfluencer(#"hash_1c79f4698d55c968", origin);
    spawnlogic::influencersetspawnpointlist(self.spawninfluencers[#"hash_1c79f4698d55c968"], self.var_6c887d7c1e15adc2);
    return;
  }

  self.spawninfluencers[#"hash_2592d46fa8cdaed3"] = spawnlogic::addspawninfluencer(#"hash_2592d46fa8cdaed3", origin, team);
  spawnlogic::influencersetspawnpointlist(self.spawninfluencers[#"hash_2592d46fa8cdaed3"], self.var_6c887d7c1e15adc2);
  self.spawninfluencers[#"hash_1c79f4698d55c968"] = spawnlogic::addspawninfluencer(#"hash_1c79f4698d55c968", origin, team);
  spawnlogic::influencersetspawnpointlist(self.spawninfluencers[#"hash_1c79f4698d55c968"], self.var_6c887d7c1e15adc2);
}

function function_895b8e3d587396fa() {
  if(isDefined(self.spawninfluencers)) {
    foreach(influencer in self.spawninfluencers) {
      spawnlogic::removespawninfluencer(influencer);
    }

    self.spawninfluencers = undefined;
  }
}

function function_89b712a46e53a1cf(zones = 1) {
  activesets = [];
  colors = [];

  if(zones) {
    if(spawnlogic::function_a61d7f2f7cf23a88(level.zone.spawnset)) {
      activesets[activesets.size] = spawnlogic::function_d60214213fe813d(level.zone.spawnset);
      colors[colors.size] = (0, 0.75, 0);
    }

    if(spawnlogic::function_a61d7f2f7cf23a88(level.zone.var_6c887d7c1e15adc2)) {
      activesets[activesets.size] = spawnlogic::function_d60214213fe813d(level.zone.var_6c887d7c1e15adc2);
      colors[colors.size] = (1, 1, 0);
    }

    if(level.zone.var_38071741325f3547 != level.zone.spawnset && spawnlogic::function_a61d7f2f7cf23a88(level.zone.var_38071741325f3547)) {
      activesets[activesets.size] = spawnlogic::function_d60214213fe813d(level.zone.var_38071741325f3547);
      colors[colors.size] = (0.5, 0.5, 1);
    }
  } else {
    activesets[activesets.size] = spawnlogic::function_d60214213fe813d(#"primary");
    colors[colors.size] = (0, 0.75, 0);
  }

  if(activesets.size > 0) {
    function_b5d53613b3891230(activesets, colors);
  }
}

function function_bfc094fab36905d8(var_3cfcfd857dedb22b, firstzone) {
  if(firstzone) {
    foreach(entry in level.teamnamelist) {
      dialog::statusdialog(#"obj_generic_capture", entry);
    }
  } else {
    foreach(entry in level.teamnamelist) {
      dialog::statusdialog(#"hp_new_location", entry);
    }
  }

  if(!isDefined(level.zone)) {
    assertmsg("<dev string:x81>");
    level waittill(#"forever");
  }

  if(isDefined(level.zone.curorigin)) {
    namespace_26d230c726563961::function_28103d3430792dce(level.zone.curorigin, #"hash_98349fc495d7c67e");
  }

  level callback::callback(#"music_event", {
    #event_type: #"hq_new"});
  level.zone thread obj_zonecapture::hardpoint_setneutral();
  level.zone gameobjects::allowuse("none");
  level.zone activatezone();

  if(level.scoreeventglobals.var_a63e82103d31ac67) {
    foreach(player in level.players) {
      player.var_1f0eae9ac93b88db = 0;
    }
  }

  if(var_3cfcfd857dedb22b) {} else if(level.zoneactivationdelay) {
    level.zone gameobjects::setobjectivestatusicons(level.icontarget);
    updateservericons("zone_activation_delay", 0);
    level.zoneendtime = int(gettime() + 1000 * level.zoneactivationdelay);
    setomnvar("ui_hardpoint_timer", level.zoneendtime);
    setomnvar("ui_hq_status", 12);
    objidpoolmanager::function_cb0a84ff942b7af4(level.zone.objectiveid, 1);

    if(level.pausemodetimer) {
      level gamelogic_mp::pausetimer();
    }

    level.zoneislocked = 1;

    if(isDefined(level.zone.objidnum)) {
      objective_lock(level.zone.objidnum, 1);
    }

    level thread hud_message::updatematchstatushintforallplayers(undefined, #"hash_3a0601d819e75e10", #"hash_3a0601d819e75e10");

    if(level.gametypebundle.var_cfbfe6e7f54445d4) {
      level.zone thread gameobjects::function_d7321ef757ecefd7(level.zoneactivationdelay);
    }

    wait level.zoneactivationdelay;
    level.zoneislocked = 0;

    if(isDefined(level.zone.objidnum)) {
      objective_lock(level.zone.objidnum, 0);
    }

    level thread hud_message::updatematchstatushintforallplayers(undefined, #"koth_zone_capture", #"koth_zone_capture");
    namespace_26d230c726563961::function_28103d3430792dce(level.zone.trigger.origin, #"hash_98349fc495d7c67e");
    codcaster_utils::function_3038b6eafc46c037(5, "free");
  }

  objid = 1;
  level.futurezone gameobjects::setvisibleteam("none", objid);
  level.zone gameobjects::setobjectivestatusicons(level.iconneutral);
  updateservericons("neutral", 0);

  if(level.zoneduration) {
    updateservericons("neutral", 0);
    thread movezoneaftertime(level.zoneduration);
    level.zoneendtime = int(gettime() + 1000 * level.zoneduration);
    setomnvar("ui_hardpoint_timer", level.zoneendtime);
    level.var_bb021b9622bb5bba = int(gettime() + (level.zoneactivationdelay + level.zoneduration) * 1000);
    return;
  }

  level.zonedestroyedbytimer = 0;
}

function hpcaptureloop() {
  level endon(#"game_ended");
  level endon(#"zone_moved");
  level.hpstarttime = gettime();

  while(true) {
    level.zone gameobjects::allowuse("enemy");
    level.zone gameobjects::setvisibleteam("any");
    level.zone gameobjects::setusetext(&"mp/securing_position");
    level.zone thread obj_zonecapture::hardpoint_setneutral();
    level.zone gameobjects::cancontestclaim(1);

    if(isDefined(level.matchrules_droptime) && level.matchrules_droptime) {
      level thread grnd::randomdrops();
    }

    msg = level utility::waittill_any_return("zone_captured", "zone_destroyed");

    if(msg == "zone_destroyed") {
      continue;
    }

    ownerteam = level.zone gameobjects::getownerteam();
    level childthread function_354e40f7cdc6b5c4(ownerteam);
    otherteam = team_utility::getotherteam(ownerteam);

    if(getprojectname() == "ZUL") {
      level.zone.trigger thread namespace_26d230c726563961::function_6dac8db778849e61(#"hash_d60bbf59cbc390b9", ownerteam);
      level.zone.trigger thread namespace_26d230c726563961::function_6dac8db778849e61(#"hash_3f815ce3540d8525", otherteam);
    } else {
      namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hash_d60bbf59cbc390b9", teams::getteamdata(ownerteam, "players"));
      namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hash_3f815ce3540d8525", teams::getteamdata(otherteam, "players"));
    }

    level waittill(#"zone_destroyed", destroy_team);

    if(isDefined(destroy_team)) {
      level.zone gameobjects::setownerteam(destroy_team);
      continue;
    }

    level.zone gameobjects::setownerteam("none");
    namespace_26d230c726563961::function_28103d3430792dce(level.zone.trigger.origin, #"koth_neutral_ping");
  }
}

function addzonespawns(zone, spawnkey) {
  spawnpoints = spawnlogic::getspawnpointarray("mp_spawn_point", spawnkey, "spawn");
}

function initspawns() {
  spawnlogic::function_6dbabb72223a4bca();
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::function_3cdbb94b81729d5f(spawnkey, 1);
  } else {
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_attackers", "mp_koth_spawn_allies_start", game["attackers"]);
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_defenders", "mp_koth_spawn_axis_start", game["defenders"]);
    spawnlogic::function_17e08e497a9b4136(#"primary", #"primary", "mp_koth_spawn");
    spawnlogic::function_17e08e497a9b4136(#"fallback", #"fallback", "mp_koth_spawn_secondary", 1);
  }

  spawnlogic::finalizemap();
  obj_zonecapture::function_c563aafed90e555e(level.objectives, spawnkey, "zone1");
  mapinfo = getmapscriptbundle();
  level.var_9395f2a91234ced8 = mapinfo.playerspawn.var_b1b86dda63b48ce2;
}

function comparezoneindexes(zone_a, zone_b) {
  script_index_a = int(zone_a.objectivekey);
  script_index_b = int(zone_b.objectivekey);

  if(!isDefined(script_index_a) && !isDefined(script_index_b)) {
    println("<dev string:xe8>" + zone_a.origin + "<dev string:x115>" + zone_b.origin);
    return false;
  }

  if(!isDefined(script_index_a) && isDefined(script_index_b)) {
    println("<dev string:xe8>" + zone_a.origin);
    return true;
  }

  if(isDefined(script_index_a) && !isDefined(script_index_b)) {
    println("<dev string:xe8>" + zone_b.origin);
    return false;
  }

  if(script_index_a > script_index_b) {
    return true;
  }

  return false;
}

function getzonearray(targetname) {
  zones = getEntArray(targetname, #targetname);

  foreach(z in zones) {
    z.objectivekey = z.script_label;
  }

  if(!isDefined(zones) || zones.size == 0) {
    return;
  }

  return arraysort(zones, undefined, &comparezoneindexes);
}

function setupzones() {
  primaryzones = getzonearray("hardpoint_zone");

  if(primaryzones.size >= 3 && getprojectname() == "ZUL") {
    var_51f8c44a7cbe111f = getzonearray("hardpoint");
    primaryzones = arraycombine(primaryzones, var_51f8c44a7cbe111f);
  }

  assert(isDefined(primaryzones) && primaryzones.size >= 3, "<dev string:x117>");
  triggers = [];

  for(index = 0; index < primaryzones.size; index++) {
    triggers[triggers.size] = primaryzones[index];
  }

  level.objectives = [];

  foreach(trigger in triggers) {
    zone = obj_zonecapture::setupobjective(trigger, undefined, undefined, 1);

    if(isDefined(trigger.iconname)) {
      zone.iconname = trigger.iconname;
    } else {
      zone.iconname = zone gameobjects::getlabel();
    }

    level.objectives[zone.objectivekey] = zone;
  }

  objid = objidpoolmanager::requestreservedid(1);
  objidpoolmanager::objective_set_play_intro(objid, 0);
  objidpoolmanager::objective_set_play_outro(objid, 0);
  objidpoolmanager::objective_playermask_showtoall(objid);
  setomnvar("ui_hardpoint_active_zone_count", 2);
  return true;
}

function setupzonecallouts(firstzone) {
  areaid = undefined;
  zonetrigger = level.zone.visuals[0];

  if(!isDefined(zonetrigger)) {
    return;
  }

  if(isDefined(zonetrigger.script_noteworthy)) {
    areaid = level.calloutglobals.areaidmap[zonetrigger.script_noteworthy];
  }

  if(!isDefined(areaid)) {
    areaid = callouts::function_69298682a76ef6c5(zonetrigger);
  }

  if(isDefined(areaid)) {
    foreach(player in level.players) {
      player setclientomnvar("ui_hp_callout_id", areaid);
    }
  }

  if(!firstzone) {
    codcaster_utils::function_3038b6eafc46c037(4, "free");
  }

  assert(isDefined(areaid), "<dev string:x145>" + zonetrigger.script_label + "<dev string:x150>");
}

function onunoccupied(params) {
  function_6231e013f2407802();
  dlog_recordevent("dlog_event_mp_objective_ownership_changed", ["key", self.objectivekey, "team", "neutral", "match_time_ms", matchdata::function_47550968a937b67e(gettime())]);
}

function oncaptured(params) {
  function_6231e013f2407802(params.team);
  dlog_recordevent("dlog_event_mp_objective_ownership_changed", ["key", self.objectivekey, "team", params.team, "match_time_ms", matchdata::function_47550968a937b67e(gettime())]);
}

function onplayerenter(player) {
  player.var_c36e159445e2a48b = 0;
  player.var_b87cafbca06df20f = 1;

  if(isDefined(self.callbacks[#"hash_af5376dd4fc03b8f"]) || isDefined(level.callbacks[#"hash_af5376dd4fc03b8f"])) {
    callback::callback(#"hash_af5376dd4fc03b8f", {
      #zone: self, #var_a39190ea1b187bd9: player
    });
  }
}

function onplayerexit(player) {
  player.var_c36e159445e2a48b = undefined;
  level.var_cf6229770b047f38[player.guid] = undefined;
  player.var_b87cafbca06df20f = undefined;

  if(isDefined(self.callbacks[#"hash_dcaaf3c8d874eeab"]) || isDefined(level.callbacks[#"hash_dcaaf3c8d874eeab"])) {
    callback::callback(#"hash_dcaaf3c8d874eeab", {
      #var_dc957d5b5ea6ee83: player
    });
  }
}

function getspawnpoint() {
  var_ebfc366885697c15 = getkothzonedeadzonedist();
  var_1db36f52276b333e = gameobjects_shared::function_ec6a6f9ce27e00d6(level.zone);
  spawnparams = spawnfactor::function_daea503b73d07eed(var_1db36f52276b333e, level.zone.furthestspawndistsq, var_ebfc366885697c15 * var_ebfc366885697c15, 12250000);
  spawnpoint = spawnlogic::function_3f9d5fcfb93d4190(self, spawnparams, level.zone.spawngroup, #"fallback", #"default", 2);

  if(isnavmeshloaded() && !spawnlogic::shoulduseteamstartspawn() && (level.spawnglobals.var_38c36eed84b18b8c.var_b1b86dda63b48ce2 || level.var_9395f2a91234ced8)) {
    path = self findpath(spawnpoint.origin, level.zone.trigger.origin, 1);

    if(isDefined(path) && path.size > 2) {
      fwd = vectorNormalize(path[1] - path[0]);
      spawnpoint.angles = vectortoangles(fwd);
    }
  }

  return spawnpoint;
}

function getkothzonedeadzonedist() {
  return 1000;
}

function onspawnplayer(spawndata) {
  lower_message::setlowermessageomnvar("clear_lower_msg");
  self.forcespawnnearteammates = undefined;
  thread updatematchstatushintonspawn();
}

function onplayerdisconnect(params) {
  level.var_cf6229770b047f38[self.guid] = undefined;
}

function movezoneaftertime(time) {
  level endon(#"game_ended");
  level endon(#"zone_reset");
  level endon(#"hash_a5281c9480b32767");
  level.zonemovetime = time;
  level.zonedestroyedbytimer = 0;
  obj_zonecapture::zonetimerwait();
  objid = 1;
  level objidpoolmanager::returnreservedobjectiveid(objid, 0);
  level objidpoolmanager::update_objective_state(objid, "done");
  level objidpoolmanager::update_objective_position(objid, level.futurezone.visuals[0].origin + level.futurezone.offset3d);

  foreach(var_bdac79500cb4bb60 in level.var_cf6229770b047f38) {
    var_bdac79500cb4bb60.player points::doscoreevent(#"koth_60");
  }

  level.var_cf6229770b047f38 = [];
  level.zonedestroyedbytimer = 1;
  level notify(#"zone_moved");
  level notify(#"zone_destroyed");
}

function function_8314535b81f548e(deathdata) {
  attacker = deathdata.attacker;
  victim = deathdata.victim;
  objweapon = deathdata.objweapon;
  killid = deathdata.lifeid;

  if(!isPlayer(victim)) {
    return;
  }

  if(level.scoreeventglobals.var_78e819588dff740b) {
    victim.var_1f0eae9ac93b88db = 0;
  }

  if(!isPlayer(attacker) || attacker.team == victim.team) {
    return;
  }

  if(!attacker istouching(level.zone.trigger) && !victim istouching(level.zone.trigger)) {
    return;
  }

  var_2d8ceea01f49ef75 = (level.zone.ownerteam == "all" || level.zone.ownerteam == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(level.zone.ownerteam) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(level.zone.ownerteam) ? #"hash_ce911e3bbe99421f" : level.zone.ownerteam == "none" || level.zone.ownerteam == "neutral" ? #"hash_bb332da19f9944df" : undefined) ?? namespace_277c922f0d0dc523::function_9b71aa2788e21706(level.zone);
  attackerteam = attacker.team == "all" || attacker.team == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(attacker.team) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(attacker.team) ? #"hash_ce911e3bbe99421f" : attacker.team == "none" || attacker.team == "neutral" ? #"hash_bb332da19f9944df" : undefined;

  if(isDefined(objweapon) && weapon::iskillstreakweapon(objweapon.basename)) {
    return;
  }

  if(!isDefined(var_2d8ceea01f49ef75)) {
    return;
  }

  if(var_2d8ceea01f49ef75 != attackerteam) {
    if(!level.scoreeventglobals.var_d25fb6c0265395c5 && level.zonecapturetime > 0 && attacker istouching(level.zone.trigger)) {
      if(isDefined(attacker.perks["specialty_interceptor"])) {
        if(!isDefined(attacker.perks["specialty_killstreak_to_scorestreak"])) {
          attacker thread points::givestreakpointswithtext(#"hash_e733034cdf7033e8", attacker.objweapon, attacker.var_76edfa1de0ff242e);
          attacker thread points::doscoreevent(#"hash_e733034cdf7033e8", attacker.objweapon);
        }
      }

      attacker thread points::function_aa3f27bc29d005fc(#"capture_kill");
      attacker stats::setextrascore1(attacker.pers["extrascore1"] + 1);
      attacker codcasterclientmatchdata::function_8ecc753b54a5740f(11, 1);
    } else if(victim istouching(level.zone.trigger)) {
      attacker thread rank::function_d2aa8986c506e985(#"assault");
      attacker events::function_58da673c1c3fc9f2();
      attacker codcasterclientmatchdata::function_8ecc753b54a5740f(11, 1);
      attacker stats::setextrascore1(attacker.pers["extrascore1"] + 1);
      victim thread utility::trycall(level.matchdata_logvictimkillevent, killid, "defending");
      attacker thread events::function_f3b6ddfecdb144fa(level.zone.objectivekey);
    }

    return;
  }

  if(attacker istouching(level.zone.trigger)) {
    value = level.zone.objectivekey;
    var_6e96ef3a633c62f3 = ["_a", "_b", "_c", "_d", "_e", "_f", "_g", "_h", "_i"];

    if(!arraycontains(var_6e96ef3a633c62f3, value)) {
      value = var_6e96ef3a633c62f3[int(value)];
    }

    attacker thread rank::function_d2aa8986c506e985(#"defend", value);
    attacker events::function_20a5f572df6afd43({
      #extraparam: level.zone.objectivekey
    });
    attacker stats::setextrascore1(attacker.pers["extrascore1"] + 1);

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
      if(isDefined(attacker.leaderboarddata["defends"])) {
        attacker.leaderboarddata["defends"] = attacker.leaderboarddata["defends"] + 1;
      }

      if(isDefined(level.leaderboardfunc["defends"])) {
        [[level.leaderboardfunc["defends"]]](attacker, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x1c2>");

      if(isDefined(attacker.pers["defends"])) {
        attacker.pers["defends"] = attacker.pers["defends"] + 1;
      }
    }

    attacker codcasterclientmatchdata::function_8ecc753b54a5740f(11, 1);
    attacker persistence::statsetchild("round", "defends", attacker.pers["defends"]);
    attacker stats::setextrascore1(attacker.pers["defends"]);

    if(isDefined(attacker.perks["specialty_interceptor"])) {
      if(!isDefined(attacker.perks["specialty_killstreak_to_scorestreak"])) {
        attacker killstreaks::givestreakpoints(#"hash_e733034cdf7033e8", 1);
        attacker thread points::doscoreevent(#"hash_e733034cdf7033e8");
      }
    }

    if(!isDefined(attacker.var_c36e159445e2a48b)) {
      attacker.var_c36e159445e2a48b = 0;
    }

    attacker.var_c36e159445e2a48b++;

    if(attacker.var_c36e159445e2a48b == 5) {
      attacker thread events::function_d4fd7d540188e407();
    }
  }
}

function private function_354e40f7cdc6b5c4(ownerteam) {
  self notify(#"hash_1f22d49bf189667b");
  self endon(#"hash_1f22d49bf189667b");
  graceperiod = gettime() - level.hpstarttime;

  if(graceperiod > 2100) {
    return;
  }

  if(!isDefined(level.zone.touchlist)) {
    return;
  }

  if(graceperiod > 0) {
    wait graceperiod * 0.001;
  }

  level.var_cf6229770b047f38 = arraycopy(level.zone.touchlist[ownerteam]);
}

function give_capture_credit(touchlist, capturetime, capture_team, lastcaptureteam, credit_player, gameobject) {
  level endon(#"game_ended");

  if(namespace_3414fea804a39748::is_enabled()) {
    return;
  }

  level.lastcaptime = gettime();

  if(isDefined(lastcaptureteam) && lastcaptureteam != capture_team) {
    if(level.scoreeventglobals.var_4a79312b90f5d2d4) {
      foreach(player in teams::getteamdata(lastcaptureteam, "players")) {
        player.var_1f0eae9ac93b88db = 0;
      }
    }
  }

  first_player = credit_player;
  var_cca651fd3375b9c2 = credit_player;

  if(!isDefined(first_player.lastcaptime)) {
    timesincelastcap = 10000;
  } else {
    timesincelastcap = gettime() - first_player.lastcaptime;
  }

  first_player.lastcaptime = gettime();

  if(gameobjects::function_e17a356e69f57699(first_player) && first_player.owner && !arraycontains(touchlist, first_player.owner)) {
    first_player callback::callback(#"hash_a4b2d4dcbb4cda95", {
      #capturebot: first_player
    });
  }

  first_player = gameobjects::function_96e1d4c0c873649(first_player);

  if(isPlayer(first_player)) {
    first_player stats::setextrascore2(first_player.pers["extrascore2"] + 1);
    telemetry_data = {};
    telemetry_data.player = first_player;
    telemetry_data.eventname = "capture";
    telemetry_data.position = first_player.origin;
    telemetry_utils::function_af2d366f9522f76f("callback_on_game_event", telemetry_data);
    var_ba2253fbfbdf9ee5 = level.var_65de76cd5bea6b26 == level.zone.objectivekey;

    if(!var_ba2253fbfbdf9ee5) {
      first_player thread points::doscoreevent(#"koth_first_cap");
      level.var_65de76cd5bea6b26 = level.zone.objectivekey;
    }

    first_player notify(#"hash_e5641a09b9886df2", level.zone.objectivekey);

    if(isexcessivescoreboosting(first_player) && !game_utility_mp::isanymlgmatch()) {} else if(timesincelastcap < 2100 && gettime() - first_player.lastkilltime > 2100) {
      if(var_cca651fd3375b9c2 != first_player) {
        first_player thread points::doscoreevent(#"hash_527aee59bf6f0079");
      } else {
        first_player thread rank::scoreeventpopup(#"hp_secure");
        first_player thread points::doscoreevent(#"mode_hp_secure_tiny");
      }
    } else if(!isscoreboosting(first_player)) {
      if(var_cca651fd3375b9c2 != first_player) {
        first_player thread points::doscoreevent(#"hp_secure_capture_bot");
      } else {
        first_player thread rank::function_d2aa8986c506e985(#"hp_secure");
        first_player thread smoke_grenade::function_99543ad5d551cdb5();

        if(var_ba2253fbfbdf9ee5) {
          first_player thread points::doscoreevent(#"mode_hp_secure_reduced");
        } else {
          first_player thread points::doscoreevent(#"mode_hp_secure");
        }
      }
    } else if(var_cca651fd3375b9c2 != first_player) {
      first_player thread points::doscoreevent(#"hash_527aee59bf6f0079");
    } else {
      first_player thread rank::function_d2aa8986c506e985(#"hp_secure");
      first_player thread points::doscoreevent(#"mode_hp_secure_reduced");
    }

    if(isDefined(level.zone.lastactivatetime) && gettime() - level.zone.lastactivatetime <= 2100) {
      if(var_cca651fd3375b9c2 != first_player) {
        first_player thread points::doscoreevent(#"hp_quick_cap_capture_bot");
      } else {
        if(level.var_dc73e2973c494042 === first_player.team) {
          first_player thread points::doscoreevent(#"koth_quick_cap");
          first_player challenges::function_24c3c132db024c21();
        }

        first_player thread rank::scoreeventpopup(#"hp_quick_cap");
        first_player thread points::doscoreevent(#"mode_hp_quick_cap");
      }
    }

    if(first_player.lastkilltime + 500 <= gettime()) {
      if(isDefined(level.var_f0e13be5ddad6cd1)) {
        first_player[[level.var_f0e13be5ddad6cd1]](first_player);
      }
    }
  }

  players = [];
  playerskeys = getarraykeys(touchlist);

  for(i = 0; i < playerskeys.size; i++) {
    players[i] = touchlist[playerskeys[i]].player;
  }

  foreach(player in players) {
    var_a1e1f51d44e98f43 = player;
    player = gameobjects::function_96e1d4c0c873649(player);
    player updatecapsperminute(lastcaptureteam);

    if(!isscoreboosting(player)) {
      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
        if(isDefined(player.leaderboarddata["captures"])) {
          player.leaderboarddata["captures"] = player.leaderboarddata["captures"] + 1;
        }

        if(isDefined(level.leaderboardfunc["captures"])) {
          [[level.leaderboardfunc["captures"]]](player, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x1c2>");

        if(isDefined(player.pers["captures"])) {
          player.pers["captures"] = player.pers["captures"] + 1;
        }
      }

      player persistence::statsetchild("round", "captures", player.pers["captures"]);
    } else {
      player iprintlnbold("<dev string:x1e8>");
    }

    if(first_player != player) {
      if(var_a1e1f51d44e98f43 != player) {
        player thread points::doscoreevent(#"capture_assist_capture_bot");
      } else {
        player thread rank::function_d2aa8986c506e985(#"capture_assist");
        player thread points::doscoreevent(#"mode_dom_secure_assist");
      }

      if(isDefined(level.var_f0e13be5ddad6cd1)) {
        player[[level.var_f0e13be5ddad6cd1]](player);
      }
    }

    wait 0.05;
  }

  if(isDefined(gameobject.assisttouchlist)) {
    if(gameobject.assisttouchlist[capture_team].size > 0) {
      foreach(player in players) {
        gameobject.assisttouchlist[capture_team][player.guid] = undefined;
      }
    }

    if(gameobject.assisttouchlist[capture_team].size > 0) {
      gameobject thread function_c44fa6c6495cc10c(capture_team);
    }
  }
}

function function_c44fa6c6495cc10c(team) {
  level endon(#"game_ended");
  var_e1fea56171575e06 = getarraykeys(self.assisttouchlist[team]);

  if(var_e1fea56171575e06.size > 0) {
    for(index = 0; index < var_e1fea56171575e06.size; index++) {
      player = self.assisttouchlist[team][var_e1fea56171575e06[index]].player;
      var_a1e1f51d44e98f43 = player;

      if(!isPlayer(player)) {
        if(isDefined(player.owner)) {
          if(gameobjects::function_e17a356e69f57699(player) && isPlayer(player.owner)) {
            var_a1e1f51d44e98f43 = player;
            player = player.owner;
          } else {
            continue;
          }
        } else {
          continue;
        }
      }

      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
        if(isDefined(player.leaderboarddata["captures"])) {
          player.leaderboarddata["captures"] = player.leaderboarddata["captures"] + 1;
        }

        if(isDefined(level.leaderboardfunc["captures"])) {
          [[level.leaderboardfunc["captures"]]](player, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x1c2>");

        if(isDefined(player.pers["captures"])) {
          player.pers["captures"] = player.pers["captures"] + 1;
        }
      }

      player persistence::statsetchild("round", "captures", player.pers["captures"]);

      if(var_a1e1f51d44e98f43 != player) {
        player thread points::doscoreevent(#"capture_assist_capture_bot");
      } else {
        player thread rank::function_d2aa8986c506e985(#"capture_assist");
        player thread points::doscoreevent(#"mode_dom_secure_assist");
      }

      if(isDefined(level.var_f0e13be5ddad6cd1)) {
        player[[level.var_f0e13be5ddad6cd1]](player);
      }

      self.assisttouchlist[team][var_e1fea56171575e06[index]] = undefined;
      wait 0.05;
    }
  }
}

function awardcapturepoints() {
  self notify(#"hash_c1937d1f0315584e");
  self endon(#"hash_c1937d1f0315584e");
  level endon(#"game_ended");
  level endon(#"zone_reset");
  level endon(#"zone_moved");
  level endon(#"zone_unoccupied");
  level endon(#"zone_contested");

  if(namespace_3414fea804a39748::is_enabled()) {
    return;
  }

  seconds = 1;
  score = 1;

  while(!level.gameended) {
    for(waittime = 0; waittime < seconds && !level.gameended; waittime = 0) {
      wait level.framedurationseconds;
      hostmigration::waittillhostmigrationdone();
      waittime += level.framedurationseconds;

      if(level.zone.stalemate) {}
    }

    team = gameobjects_shared::function_623b07f4735aecb2(level.zone);

    if(team == "neutral" || team == "none") {
      continue;
    }

    if(level.gameended) {
      break;
    }

    if(!level.zone.stalemate && !level.gameended) {
      if(level.zoneadditivescoring) {
        score = level.zone.touchlist[team].size;
      }

      gamescore::giveteamscoreforobjective(team, score, 0);
      players = gameobjects_shared::function_de2f4638a165d21c(level.zone, team);

      foreach(player in players) {
        currplayer = player;
        var_a1e1f51d44e98f43 = player;
        currplayer = gameobjects::function_96e1d4c0c873649(currplayer);

        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(currplayer))) {
          if(isDefined(currplayer.leaderboarddata["objTime"])) {
            currplayer.leaderboarddata["objTime"] = currplayer.leaderboarddata["objTime"] + 1;
          }

          if(isDefined(level.leaderboardfunc["objTime"])) {
            [[level.leaderboardfunc["objTime"]]](currplayer, 1);
          }

          assert(isint(1) || isfloat(1), "<dev string:x1c2>");

          if(isDefined(currplayer.pers["objTime"])) {
            currplayer.pers["objTime"] = currplayer.pers["objTime"] + 1;
          }
        }

        currplayer codcasterclientmatchdata::function_8ecc753b54a5740f(0, 1);
        var_52effe84a620f8dc = "obj" + level.zone.trigger.script_label + "Time";

        if(isDefined(currplayer.pers[var_52effe84a620f8dc])) {
          if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(currplayer))) {
            if(isDefined(currplayer.leaderboarddata[var_52effe84a620f8dc])) {
              currplayer.leaderboarddata[var_52effe84a620f8dc] += 1;
            }

            if(isDefined(level.leaderboardfunc[var_52effe84a620f8dc])) {
              [[level.leaderboardfunc[var_52effe84a620f8dc]]](currplayer, 1);
            }

            assert(isint(1) || isfloat(1), "<dev string:x1c2>");

            if(isDefined(currplayer.pers[var_52effe84a620f8dc])) {
              currplayer.pers[var_52effe84a620f8dc] += 1;
            }
          }
        }

        if(isDefined(currplayer.timebyrotation[level.kothhillrotation])) {
          currplayer.timebyrotation[level.kothhillrotation]++;
        } else {
          currplayer.timebyrotation[level.kothhillrotation] = 1;
        }

        currplayer persistence::statsetchild("round", "objTime", currplayer.pers["objTime"]);
        currplayer stats::setextrascore0(currplayer.pers["objTime"]);
        scoreeventinterval = level.scoreeventglobals.var_f244d41a6bc4a67d ?? 4;

        if(currplayer.var_1f0eae9ac93b88db >= scoreeventinterval) {
          currplayer.var_1f0eae9ac93b88db = 0;

          if(game_utility_mp::getbasegametype() == "koth") {
            if(var_a1e1f51d44e98f43 != currplayer) {
              currplayer thread points::doscoreevent(#"hash_fa8cc32ce86849b6");
            } else {
              currplayer thread points::doscoreevent(#"koth_in_obj");
            }
          } else if(game_utility::getgametype() == "grnd") {
            currplayer thread points::doscoreevent(#"grnd_in_obj", undefined, 15);
          }

          continue;
        }

        if(!isDefined(currplayer.var_1f0eae9ac93b88db)) {
          currplayer.var_1f0eae9ac93b88db = 0;
        }

        currplayer.var_1f0eae9ac93b88db++;

        if(!level.scoreeventglobals.var_c21da95c189c7f73) {
          if(var_a1e1f51d44e98f43 != currplayer) {
            currplayer gamescore::giveplayerscore(#"hash_fa8cc32ce86849b6", 3);
            continue;
          }

          currplayer gamescore::giveplayerscore(#"koth_in_obj", 10);
        }
      }
    }

    if(level.var_17e49e99dd8e9feb) {
      gamelogic_mp::default_ontimelimit();
    }
  }
}

function updatecapsperminute(lastownerteam) {
  if(!isDefined(self.capsperminute)) {
    self.numcaps = 0;
    self.capsperminute = 0;
  }

  if(!isDefined(lastownerteam) || lastownerteam == "neutral") {
    return;
  }

  self.numcaps++;
  minutespassed = game_utility::gettimepassed() / 60000;

  if(isPlayer(self) && isDefined(self.timeplayed["total"])) {
    minutespassed = self.timeplayed["total"] / 60;
  }

  if(minutespassed > 0) {
    self.capsperminute = self.numcaps / minutespassed;
  }

  if(self.capsperminute > self.numcaps) {
    self.capsperminute = self.numcaps;
  }
}

function isscoreboosting(player) {
  return player.capsperminute > 3;
}

function isexcessivescoreboosting(player) {
  return player.capsperminute > 5;
}

function onplayerconnect(player) {
  player._hardpointeffect = [];
  player.numcaps = 0;
  player.capsperminute = 0;
  player.timebyrotation = [];
  player stats::setextrascore0(player.pers["objTime"] ?? 0, "objTime");
  player stats::setextrascore1(player.pers["defends"] ?? 0, "defends");
  thread onplayerspawned(player);

  foreach(zone in level.objectives) {
    if(level.usehpzonebrushes) {
      zone obj_zonecapture::hideplayerspecificbrushes(player);
    }
  }

  player thread refreshfreecamhardpointfx();
  player callback::add(#"player_disconnect", &onplayerdisconnect);
}

function onplayerspawned(params) {
  while(true) {
    self waittill(#"spawned");

    foreach(zone in level.objectives) {
      if(zone.active) {
        if(zone.ownerteam == "neutral") {
          zone obj_zonecapture::playhardpointneutralfx();
          continue;
        }

        zone obj_zonecapture::showcapturedhardpointeffecttoplayer(zone.ownerteam, self);
      }
    }
  }
}

function updateservericons(state, contested) {
  omnvarval = -1;

  if(contested) {
    omnvarval = -2;
  } else if(team_utility::isgameplayteam(state)) {
    player = getownerteamplayer(state);

    if(isDefined(player)) {
      omnvarval = player getentitynumber();
    }
  } else {
    switch (state) {
      case #"hash_3bf8ec5fe1d42da8":
        omnvarval = -3;
        break;
      case #"hash_c312107e6bce703c":
      default:
        break;
    }
  }

  setomnvar("ui_hardpoint", omnvarval);
}

function getownerteamplayer(ownerteam) {
  ownerplayer = undefined;

  foreach(player in level.players) {
    if(player.team == ownerteam) {
      ownerplayer = player;
      break;
    }
  }

  return ownerplayer;
}

function refreshfreecamhardpointfx() {
  self endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"luinotifyserver", channel, view);

    if(channel == "mlg_view_change") {
      foreach(zone in level.objectives) {
        if(zone.ownerteam != "neutral") {
          zone obj_zonecapture::showcapturedhardpointeffecttoplayer(zone.ownerteam, self);
        }
      }
    }
  }
}

function getrespawndelay() {
  if(!level.delayplayer) {
    return;
  }

  if(level.spawndelay > 0) {
    if(self.pers["team"] == level.zone.ownerteam) {
      return level.spawndelay;
    }
  }
}

function writeplayerrotationscoretomatchdataongameend() {
  level waittill(#"game_ended");
  writecurrentrotationteamscore();
}

function writecurrentrotationteamscore() {
  if(level.kothhillrotation < 24) {
    setmatchdata("alliesRoundScore", level.kothhillrotation, getteamscore("allies"));
    setmatchdata("axisRoundScore", level.kothhillrotation, getteamscore("axis"));
  }
}

function setkothwaypoints() {
  foreach(obj in level.objectives) {
    iconimage = "icon_waypoint_koth";

    if(isDefined(level.gametypebundle) && isDefined(level.gametypebundle.var_f4393a5b1d902a05) && isDefined(level.gametypebundle.var_f4393a5b1d902a05[int(obj.objectivekey) - 1].objectiveicon) && level.gametypebundle.var_f4393a5b1d902a05[int(obj.objectivekey) - 1].objectiveicon != % "") {
      iconimage = level.gametypebundle.var_f4393a5b1d902a05[int(obj.objectivekey) - 1].objectiveicon;
    }

    gamelogic_mp::setwaypointiconinfo("koth_neutral" + obj.objectivekey, 0, "neutral", &"mp_ingame_only/obj_capture_caps", iconimage, 0, 1);
    gamelogic_mp::setwaypointiconinfo("koth_target" + obj.objectivekey, 0, "neutral", &"mp_ingame_only/obj_target_caps", "icon_waypoint_locked", 0, 2);
    gamelogic_mp::setwaypointiconinfo("koth_next" + obj.objectivekey, 0, "neutral", &"mp_ingame_only/obj_next_caps", "icon_waypoint_locked", 0, 2);
    gamelogic_mp::setwaypointiconinfo("koth_taking" + obj.objectivekey, 0, "friendly", &"mp_ingame_only/obj_destroying_caps", iconimage, 1, 1);
    gamelogic_mp::setwaypointiconinfo("koth_defend" + obj.objectivekey, 0, "friendly", &"mp_ingame_only/obj_defend_caps", iconimage, 0, 1);
    gamelogic_mp::setwaypointiconinfo("koth_defending" + obj.objectivekey, 0, "friendly", &"mp_ingame_only/obj_defending_caps", iconimage, 0, 1);
    gamelogic_mp::setwaypointiconinfo("koth_destroy" + obj.objectivekey, 0, "enemy", &"mp_ingame_only/obj_reclaim", iconimage, 0, 1);
    gamelogic_mp::setwaypointiconinfo("koth_losing" + obj.objectivekey, 0, "enemy", &"mp_ingame_only/obj_reclaim", iconimage, 0, 1);
    gamelogic_mp::setwaypointiconinfo("koth_contested" + obj.objectivekey, 0, "contest", &"mp_ingame_only/obj_contested_caps", iconimage, 0, 1);
  }
}

function updatematchstatushintonspawn() {
  level endon(#"game_ended");

  if(level.zoneislocked) {
    hud_message::function_ef4318a0090caa0f(#"hash_3a0601d819e75e10");
    return;
  }

  hud_message::function_ef4318a0090caa0f(#"koth_zone_capture");
}

function function_c9f2bf077a1911b2() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"zone_moved");
    function_4fe9d676b66d3330();
  }
}

function function_4fe9d676b66d3330() {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    player codcasterclientmatchdata::function_35da766061f19c58(3, 1);
  }
}

function function_7c13860f63af063f() {
  level endon(#"game_ended");
  level endon(#"hash_cbc7e4fe8790aa90");
  level endon(#"zone_moved");
  level endon(#"zone_destroyed");
  timeincrement = level.framedurationseconds;
  zone = self;

  while(true) {
    waitframe();

    foreach(team in level.teamnamelist) {
      foreach(object in zone.touchlist[team]) {
        player = object.player;

        if(isDefined(player.owner)) {
          player = player.owner;
        }

        if(!isDefined(player)) {
          continue;
        }

        player codcasterclientmatchdata::function_35da766061f19c58(5, timeincrement);
      }
    }
  }
}

function ontimelimit() {
  winner = gamescore::gethighestscoringteam();

  if(winner != "tie" || level.disableOverTime) {
    gamelogic_mp::default_ontimelimit();
    return;
  }

  if(!level.var_17e49e99dd8e9feb) {
    hud_message::showerrormessagetoallplayers(%"mp_ingame_only/koth_overtime_warning");
    level.var_17e49e99dd8e9feb = 1;
  }
}

function drawpoint(org, size, color) {
  for(i = 0; i < 10; i++) {
    a1 = i / 10 * 360;
    a2 = (i + 1) / 10 * 360;
    pt1 = org + (cos(a1), sin(a1), 0) * size;
    pt2 = org + (cos(a2), sin(a2), 0) * size;
    line(pt1, pt2, color);
  }
}

function kothdebug() {
  while(true) {
    if(getdvarint(@ "scr_kothdebug") != 1) {
      wait 2;
      continue;
    }

    while(true) {
      if(getdvarint(@ "scr_kothdebug") != 1) {
        break;
      }

      if(!isDefined(level.players) || level.players.size <= 0) {
        wait 0.05;
        continue;
      }

      bestdistsq = 999999999;
      bestradio = level.radios[0];

      foreach(radio in level.radios) {
        distsq = distancesquared(radio.origin, level.players[0].origin);

        if(distsq < bestdistsq) {
          bestdistsq = distsq;
          bestradio = radio;
        }
      }

      foreach(radio in level.radios) {
        if(radio != bestradio) {
          drawpoint(radio.origin, 50, (0.5, 0.5, 0.5));
        }
      }

      radio = bestradio;
      drawpoint(radio.origin, 100, (1, 1, 1));

      foreach(spawnpoint in radio.outerspawns) {
        line(radio.origin, spawnpoint.origin, (1, 0.5, 0.5));
        drawpoint(spawnpoint.origin, 20, (1, 0.5, 0.5));
      }

      foreach(spawnpoint in radio.nearspawns) {
        line(radio.origin + (0, 0, 10), spawnpoint.origin + (0, 0, 10), (0.5, 1, 0.5));
        drawpoint(spawnpoint.origin, 30, (0.5, 1, 0.5));
      }

      wait 0.05;
    }
  }
}

function function_c44cad38144a7e70() {
  self endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_4806172df45de691") != 0) {
      level notify(#"hash_a5281c9480b32767");
      level.zoneduration = 10000;
      break;
    }

    wait 1;
  }

  thread movezoneaftertime(level.zoneduration);
  level.var_9e6909b34421b063 = 1;
  setdevdvar(@ "hash_4806172df45de691", 0);
  thread function_c44cad38144a7e70();
}

function function_72b77b174bc3e293() {
  self endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_796deaab0da995a1") != 0) {
      level notify(#"hash_a5281c9480b32767");
      level.zoneduration = 1;
      level.nextzonerevealtime = 1;
      break;
    }

    wait 1;
  }

  thread movezoneaftertime(level.zoneduration);
  setdevdvar(@ "hash_796deaab0da995a1", 0);

  if(isDefined(level.var_9e6909b34421b063) && level.var_9e6909b34421b063) {
    level.zoneduration = 10000;
  } else {
    level.zoneduration = getdvarint(@ "scr_koth_zonelifetime");
  }

  thread function_72b77b174bc3e293();
  self notify(#"hash_6e4a7f22a3ba828e");
}

function function_2a38489a87451203() {
  self endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_4c260c16d548430f") != 0) {
      level notify(#"hash_a5281c9480b32767");
      level.zoneduration = getdvarint(@ "scr_koth_zonelifetime");
      break;
    }

    wait 1;
  }

  thread movezoneaftertime(level.zoneduration);
  level.var_9e6909b34421b063 = 0;
  setdevdvar(@ "hash_4c260c16d548430f", 0);
  thread function_2a38489a87451203();
}

function function_deb3339bd967f61e() {
  self endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_c000ec9a5a2f4b6c") != 0) {
      setdevdvar(@ "hash_4806172df45de691", 1);
      level.zoneduration = 10000;
      level.var_9e6909b34421b063 = 1;
      thread movezoneaftertime(level.zoneduration);
      level notify(#"hash_2a5edfd5a8eef3d3");

      foreach(zone in level.objectives) {
        if(isDefined(zone.neutralhardpointfx) && zone.neutralhardpointfx.size > 0) {
          foreach(hpvfx in zone.neutralhardpointfx) {
            zone.neutralhardpointfx = arrayremove(zone.neutralhardpointfx, hpvfx);

            if(isDefined(hpvfx)) {
              hpvfx delete();
            }
          }
        }

        zone.neutralhardpointfx = [];

        for(i = 1; i < zone.visuals.size; i++) {
          fxfwd = anglesToForward(zone.visuals[i].angles);
          zone.neutralhardpointfx[zone.neutralhardpointfx.size] = spawnfx(level.hardpointfxid["<dev string:x22d>"], zone.visuals[i].baseorigin, fxfwd);
          zone.neutralhardpointfx[zone.neutralhardpointfx.size - 1] setfxkilldefondelete();
          triggerfx(zone.neutralhardpointfx[zone.neutralhardpointfx.size - 1]);
        }

        zone gameobjects::setobjectivestatusicons(level.iconneutral);
        zone gameobjects::setvisibleteam("<dev string:x235>");
      }
    }

    setdevdvar(@ "hash_c000ec9a5a2f4b6c", 0);
    wait 1;
  }
}

function function_e943dce050e3f40d() {
  self endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_46a6b424af6acbc2") != 0) {
      gamescore::giveteamscoreforobjective("<dev string:x239>", getdvarint(@ "hash_46a6b424af6acbc2"), 0);
      break;
    } else if(getdvarint(@ "hash_86e14326e43c0115") != 0) {
      gamescore::giveteamscoreforobjective("<dev string:x240>", getdvarint(@ "hash_86e14326e43c0115"), 0);
      break;
    }

    wait 1;
  }

  setdevdvar(@ "hash_46a6b424af6acbc2", 0);
  setdevdvar(@ "hash_86e14326e43c0115", 0);
  thread function_e943dce050e3f40d();
}

function function_37f2fbfcbc315f3a() {
  while(true) {
    if(!isDefined(level.players)) {
      waitframe();
      continue;
    }

    if(isDefined(level.players) && level.players.size == 0) {
      waitframe();
      continue;
    }

    if(!isDefined(level.var_ec12535604a5e547)) {
      foreach(player in level.players) {
        if(!player isplayerheadless()) {
          level.var_ec12535604a5e547 = player;
          break;
        }
      }
    }

    if(!isDefined(level.var_d59000ae3c128f79) && isDefined(level.var_ec12535604a5e547)) {
      foreach(player in level.players) {
        if(player isplayerheadless() && isalive(player) && player.hasspawned && player.pers["<dev string:x245>"] != level.var_ec12535604a5e547.pers["<dev string:x245>"]) {
          wait 1;
          level.var_d59000ae3c128f79 = player;
          break;
        }
      }
    }

    if(isalive(level.var_d59000ae3c128f79)) {
      level.var_d59000ae3c128f79 setOrigin((2556.19, 5259.61, 192));
    }

    wait 0.25;

    if(isalive(level.var_d59000ae3c128f79)) {
      level.var_d59000ae3c128f79 setOrigin((2581.96, 5046.65, 192));
    }

    wait 0.25;
  }
}

function private function_fbc1c7f8eef77b55(game_object) {
  game_object.spawninfluencers = [];
  zone_origin = gameobjects_common::get_origin(game_object);

  if(spawnlogic::function_a61d7f2f7cf23a88(game_object.var_38071741325f3547)) {
    game_object.spawninfluencers[#"hash_7cebf9e340111eb7"] = spawnlogic::addspawninfluencer(#"hash_7cebf9e340111eb7", zone_origin);
    spawnlogic::influencersetspawnpointlist(game_object.spawninfluencers[#"hash_7cebf9e340111eb7"], game_object.var_38071741325f3547);
  }

  var_6141c41df6ce8f6d = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(var_6141c41df6ce8f6d)) {
    game_object.spawninfluencers[#"hash_11bd259a34aadffc"] = spawnlogic::addspawninfluencer(#"hash_11bd259a34aadffc", zone_origin);

    if(spawnlogic::function_a61d7f2f7cf23a88(game_object.spawnset)) {
      game_object.spawninfluencers[#"hash_78d68ca5b33f3f12"] = spawnlogic::addspawninfluencer(#"hash_78d68ca5b33f3f12", zone_origin);
      spawnlogic::influencersetspawnpointlist(game_object.spawninfluencers[#"hash_78d68ca5b33f3f12"], game_object.spawnset);
    }

    function_13a9c1011e9f54e1(game_object);
  }
}

function private function_13a9c1011e9f54e1(game_object, team_name) {
  if(isDefined(game_object.spawninfluencers[#"hash_2592d46fa8cdaed3"])) {
    spawnlogic::removespawninfluencer(game_object.spawninfluencers[#"hash_2592d46fa8cdaed3"]);
    game_object.spawninfluencers[#"hash_2592d46fa8cdaed3"] = undefined;
  }

  if(isDefined(game_object.spawninfluencers[#"hash_1c79f4698d55c968"])) {
    spawnlogic::removespawninfluencer(game_object.spawninfluencers[#"hash_1c79f4698d55c968"]);
    game_object.spawninfluencers[#"hash_1c79f4698d55c968"] = undefined;
  }

  if(spawnlogic::function_a61d7f2f7cf23a88(game_object.var_6c887d7c1e15adc2)) {
    zone_origin = gameobjects_common::get_origin(game_object);

    if(!isDefined(team_name)) {
      game_object.spawninfluencers[#"hash_1c79f4698d55c968"] = spawnlogic::addspawninfluencer(#"hash_1c79f4698d55c968", zone_origin);
      spawnlogic::influencersetspawnpointlist(game_object.spawninfluencers[#"hash_1c79f4698d55c968"], game_object.var_6c887d7c1e15adc2);
      return;
    }

    game_object.spawninfluencers[#"hash_2592d46fa8cdaed3"] = spawnlogic::addspawninfluencer(#"hash_2592d46fa8cdaed3", zone_origin, team_name);
    game_object.spawninfluencers[#"hash_1c79f4698d55c968"] = spawnlogic::addspawninfluencer(#"hash_1c79f4698d55c968", zone_origin, team_name);
    spawnlogic::influencersetspawnpointlist(game_object.spawninfluencers[#"hash_2592d46fa8cdaed3"], game_object.var_6c887d7c1e15adc2);
    spawnlogic::influencersetspawnpointlist(game_object.spawninfluencers[#"hash_1c79f4698d55c968"], game_object.var_6c887d7c1e15adc2);
  }
}

function private function_fd022c4bb6ed6f48(game_object) {
  if(isDefined(game_object.spawninfluencers)) {
    foreach(influencer in game_object.spawninfluencers) {
      spawnlogic::removespawninfluencer(influencer);
    }

    game_object.spawninfluencers = undefined;
  }
}

function private function_a2e128cd11f503ce() {
  self notify(#"hash_1035a2124f087970");
  self endon(#"hash_1035a2124f087970");
  level endon(#"game_ended");

  if(level.pausemodetimer) {
    flags::function_2f3408423ccc9b2e("prematch_done");
    level gamelogic_mp::pausetimer();
  }
}

function private function_678188255118ee7f(game_object, is_locked) {
  if(is_locked) {
    namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, #"hash_897dfa48433d9619");
    return;
  }

  var_536395db3d80fedb = namespace_277c922f0d0dc523::function_4843a86fffa3a5ac(game_object);
  var_7f4958ce4e4277c3 = namespace_277c922f0d0dc523::function_9b71aa2788e21706(game_object);
  var_d07b2b95cdf20f0c = namespace_277c922f0d0dc523::function_a33241bbed7a745d(game_object);

  if(namespace_277c922f0d0dc523::is_contested(game_object)) {
    namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, #"hash_49606c5dd8885104");
    return;
  }

  if(var_7f4958ce4e4277c3 == #"hash_bb332da19f9944df" || var_536395db3d80fedb == #"hash_bb332da19f9944df") {
    namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, #"hash_3f855b38f6fcfccd");
    return;
  }

  if(var_7f4958ce4e4277c3 != var_536395db3d80fedb) {
    namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, #"hash_ed1768c55b513e05");
    return;
  }

  if(var_d07b2b95cdf20f0c == #"hash_bb332da19f9944df") {
    namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, #"hash_2eddd14fc4fa6d3d");
    return;
  }

  namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, #"hash_3c1f0d997659b798");
}

function private function_59a93ce19fa7eabc(game_object, state) {
  if(!isDefined(game_object.var_189d2e7eed3cb956)) {
    return;
  }

  foreach(chevron in game_object.var_189d2e7eed3cb956) {
    for(i = 0; i < chevron.var_dcea444b7e482c1; i++) {
      chevron setscriptablepartstate("chevron_" + i + (level.gametypebundle.var_45b9f58d54501ba6 ?? ""), state);
    }
  }
}

function private function_5ca98c75d64756c5(objective_id, time_ms) {
  self notify(#"hash_d8318f1f5921f638");
  self endon(#"hash_d8318f1f5921f638");
  level endon(#"game_ended");
  var_c910bf3474005992 = 0;
  var_5cfdc51756a8db0 = 1 / time_ms;
  objidpoolmanager::objective_show_progress(objective_id, 1);

  while(var_c910bf3474005992 < time_ms) {
    var_c910bf3474005992 += level.frameduration;
    var_b5ded9fb9a82eb80 = var_c910bf3474005992 * var_5cfdc51756a8db0;
    objidpoolmanager::objective_set_progress(objective_id, 1 - min(var_b5ded9fb9a82eb80, 1));
    waitframe();
  }

  objidpoolmanager::objective_show_progress(objective_id, 0);
}

function private function_25234f064d30984b(params) {
  player = params.player;
  var_9be0918c8230e308 = params.var_9be0918c8230e308;
  var_736c938f167ec33a = params.var_736c938f167ec33a;
  var_76e9eb89ea7138e3 = params.var_76e9eb89ea7138e3;
  var_97930f935e09ee73 = params.var_97930f935e09ee73;

  if(var_76e9eb89ea7138e3) {
    player iprintlnbold("<dev string:x1e8>");

    return;
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
    if(isDefined(player.leaderboarddata["captures"])) {
      player.leaderboarddata["captures"] = player.leaderboarddata["captures"] + 1;
    }

    if(isDefined(level.leaderboardfunc["captures"])) {
      [[level.leaderboardfunc["captures"]]](player, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x1c2>");

    if(isDefined(player.pers["captures"])) {
      player.pers["captures"] = player.pers["captures"] + 1;
    }
  }

  player persistence::statsetchild("round", "captures", player.pers["captures"]);

  if(!var_9be0918c8230e308) {
    player stats::setextrascore2(player.pers["extrascore2"] + 1);
    telemetry_data = {};
    telemetry_data.player = player;
    telemetry_data.eventname = "capture";
    telemetry_data.position = player.origin;
    telemetry_utils::function_af2d366f9522f76f("callback_on_game_event", telemetry_data);

    if(var_736c938f167ec33a) {
      player thread points::doscoreevent(#"koth_first_cap");
    }

    if(var_97930f935e09ee73) {
      player thread points::doscoreevent(#"hp_quick_cap");
    }

    player thread points::doscoreevent(#"hp_secure");
    return;
  }

  player thread points::doscoreevent(#"capture_assist");
}

function private function_8e962c96d8c8c798(params) {
  game_object = params.game_object;
  var_37224fffbf2ae428 = params.var_37224fffbf2ae428;
  var_7f4958ce4e4277c3 = params.var_7f4958ce4e4277c3;

  if(level.zoneadditivescoring) {
    var_5e1116b38518519b = gameobjects_common::function_de2f4638a165d21c(game_object, var_7f4958ce4e4277c3);
    gamescore::giveteamscoreforobjective(var_37224fffbf2ae428, var_5e1116b38518519b.size, 0);
    return;
  }

  gamescore::giveteamscoreforobjective(var_37224fffbf2ae428, 1, 0);
}

function private function_b290f77c226a8e24(params) {
  player = params.player;
  var_db2b1dde1497a248 = params.var_db2b1dde1497a248;
  var_9aa71cc84cb70251 = var_db2b1dde1497a248 == 1;
  var_5737c1c33e675415 = var_db2b1dde1497a248 % (level.scoreeventglobals.var_f244d41a6bc4a67d ?? 4) == 0;
  var_82c95291975778fe = var_9aa71cc84cb70251 || var_5737c1c33e675415;

  if(var_5737c1c33e675415) {
    player points::doscoreevent(#"koth_in_obj");
  } else if(!level.scoreeventglobals.var_c21da95c189c7f73) {
    points = rank::getscoreinfovalue(#"koth_in_obj");
    player gamescore::giveplayerscore(#"koth_in_obj", points);
  }

  if(var_82c95291975778fe) {
    player setclientomnvar("ui_score_chunking_notify", 1);
    player thread utility::function_c2dfd06e2639cc7e(&setclientomnvar, "ui_score_chunking_notify", 0);
  }

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
    if(isDefined(player.leaderboarddata["objTime"])) {
      player.leaderboarddata["objTime"] = player.leaderboarddata["objTime"] + 1;
    }

    if(isDefined(level.leaderboardfunc["objTime"])) {
      [[level.leaderboardfunc["objTime"]]](player, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x1c2>");

    if(isDefined(player.pers["objTime"])) {
      player.pers["objTime"] = player.pers["objTime"] + 1;
    }
  }

  player persistence::statsetchild("round", "objTime", player.pers["objTime"]);
  player stats::setextrascore0(player.pers["objTime"]);
  player codcasterclientmatchdata::function_8ecc753b54a5740f(0, 1);
}

function private function_aa8f15d9f14b98cc(params) {
  game_object = params.game_object;
  var_16e67f1b43f06d48 = params.var_16e67f1b43f06d48;
  instance_id = params.instance_id;
  zone_origin = gameobjects_common::get_origin(game_object);
  var_9636987934d8031b = zone_origin + gameobjects_common::function_10569d34241784a0(game_object);
  game_object.objective_id = objidpoolmanager::requestobjectiveid();
  objidpoolmanager::objective_set_play_intro(game_object.objective_id, 1);
  objidpoolmanager::objective_set_play_outro(game_object.objective_id, 0);
  objidpoolmanager::objective_playermask_showtoall(game_object.objective_id);
  objidpoolmanager::update_objective_position(game_object.objective_id, var_9636987934d8031b);
  objidpoolmanager::update_objective_state(game_object.objective_id, "current");
  is_locked = var_16e67f1b43f06d48 > 0;
  function_678188255118ee7f(game_object, is_locked);
  hud_message::updatematchstatushintforallplayers(undefined, #"hash_3a0601d819e75e10", #"hash_3a0601d819e75e10");
  namespace_26d230c726563961::function_28103d3430792dce(zone_origin, #"hash_44446e4b71cd388b");
  var_8ec2fb780e77b9e = namespace_3414fea804a39748::function_8ec2fb780e77b9e(game_object);

  if(is_locked) {
    if(!var_8ec2fb780e77b9e) {
      dialog::statusdialog(#"hash_c17090a9aef4a510", game_utility_mp::function_6b1e94809b3989c8(instance_id));
      dialog::statusdialog(#"hash_c17090a9aef4a510", game_utility_mp::function_d403f266405b49dc(instance_id));
      callback::callback(#"music_event", {
        #event_type: #"hq_new"});
    }

    game_object thread function_5ca98c75d64756c5(game_object.objective_id, var_16e67f1b43f06d48);
    setomnvar("ui_hardpoint_timer", int(gettime() + var_16e67f1b43f06d48));
    setomnvar("ui_hq_status", 12);
  }

  if(var_8ec2fb780e77b9e) {
    codcaster_utils::function_3038b6eafc46c037(4, "free");
  }
}

function private function_537d9824316d5d99(params) {
  game_object = params.game_object;
  objidpoolmanager::objective_playermask_hidefromall(game_object.objective_id);
  objidpoolmanager::returnobjectiveid(game_object.objective_id);
}

function private function_bf70e8e73e6ea0dc() {
  game_utility_mp::function_7191a52d5619ccd5([#"hardpoint"]);
  primaryzones = getzonearray("hardpoint");

  foreach(zone in primaryzones) {
    temp = strtok(zone.script_label, "_")[0];
    zone.objectivekey = temp;
    zone.script_label = zone.objectivekey;
  }

  assert(isDefined(primaryzones) && primaryzones.size >= 3, "<dev string:x117>");
  triggers = [];

  for(index = 0; index < primaryzones.size; index++) {
    triggers[triggers.size] = primaryzones[index];
  }

  foreach(trigger in triggers) {
    var_24290c36e2cab388 = {
      #manual_drop: 1, #var_7f4958ce4e4277c3: #"hash_bb332da19f9944df", #var_ff4d17b64b5b06ae: 1, #var_333d3689d793bcc7: 0, #var_6d80c124ced63cd5: 0, #var_c68e9f43ed9cc918: #"hash_a1360b18943e920", #var_d7c90dc73c1dcba8: (0, 0, 0), #objective_icon_offset: (0, 0, 0), #angles: (0, 0, 0), #origin: (0, 0, 0)
    };
    var_24290c36e2cab388.origin = trigger.origin;
    var_24290c36e2cab388.angles = trigger.angles;
    gameobjects_common::function_6936f35cb75b97c7(trigger.targetname, var_24290c36e2cab388, trigger, &function_51483b09a1807cd7);
  }

  setomnvar("ui_hardpoint_active_zone_count", 2);
}

function private function_51483b09a1807cd7(game_object) {
  game_utility_mp::function_134923da824ee150(game_object);
  trigger = gameobjects_common::function_66b85bbb5fcd2fb1(game_object);

  if(isDefined(trigger) && isDefined(trigger.target)) {
    var_189d2e7eed3cb956 = getentitylessscriptablearray(trigger.target, #targetname);
    game_object.var_189d2e7eed3cb956 = [];

    foreach(scriptable in var_189d2e7eed3cb956) {
      if(!isDefined(scriptable.script_noteworthy)) {
        continue;
      }

      if(scriptable.script_noteworthy == "2" || scriptable.script_noteworthy == "3" || scriptable.script_noteworthy == "4") {
        scriptable.var_dcea444b7e482c1 = int(scriptable.script_noteworthy);
      } else {
        scriptable.var_dcea444b7e482c1 = 1;
      }

      game_object.var_189d2e7eed3cb956[game_object.var_189d2e7eed3cb956.size] = scriptable;
    }
  }
}

function private function_2b3b81181607daf4(params) {
  game_object = params.game_object;
  instance_id = params.instance_id;

  if(level.pausemodetimer) {
    gamelogic_mp::resumetimer();
  }

  game_object.didstatusnotify = 0;
  function_fd022c4bb6ed6f48(game_object);
  function_fbc1c7f8eef77b55(game_object);
  function_678188255118ee7f(game_object);
  function_59a93ce19fa7eabc(game_object, "idle");
  match_time_ms = matchdata::function_47550968a937b67e(gettime());
  zone_origin = gameobjects_common::get_origin(game_object);
  var_d4feb2286f1bb128 = gameobjects_common::function_ec6a6f9ce27e00d6(game_object);
  var_c07207c892d68de5 = namespace_3414fea804a39748::function_8ec2fb780e77b9e(game_object) ? #"hash_144c522c990ae2a5" : #"hash_e45a927e3b781bfd";
  dialog::statusdialog(var_c07207c892d68de5, game_utility_mp::function_6b1e94809b3989c8(instance_id));
  dialog::statusdialog(var_c07207c892d68de5, game_utility_mp::function_d403f266405b49dc(instance_id));
  hud_message::updatematchstatushintforallplayers(undefined, #"koth_zone_capture", #"koth_zone_capture");
  namespace_26d230c726563961::function_28103d3430792dce(zone_origin, #"hash_53dc3d826609139a");
  codcaster_utils::function_3038b6eafc46c037(5);
  setomnvar("ui_hardpoint_timer", int(gettime() + 1000 * level.zoneduration));
  setomnvar("ui_hq_status", 10);
  dlog_recordevent("dlog_event_mp_objective_status", ["key", var_d4feb2286f1bb128, "match_time_ms", match_time_ms, "is_active", 1]);
  dlog_recordevent("dlog_event_mp_objective_ownership_changed", ["key", var_d4feb2286f1bb128, "team", "neutral", "match_time_ms", match_time_ms]);
  dlog_recordevent("dlog_event_mp_objective_move", ["pos_x", zone_origin[0], "pos_y", zone_origin[1], "key", var_d4feb2286f1bb128, "match_time_ms", match_time_ms]);
}

function private function_83c3ac8632599103(params) {
  game_object = params.game_object;

  if(level.pausemodetimer) {
    gamelogic_mp::pausetimer();
  }

  function_fd022c4bb6ed6f48(game_object);
  function_59a93ce19fa7eabc(game_object, "off");
  dlog_recordevent("dlog_event_mp_objective_status", ["key", gameobjects_common::function_ec6a6f9ce27e00d6(game_object), "match_time_ms", matchdata::function_47550968a937b67e(gettime()), "is_active", 0]);
}

function private function_94a6de4e2d6c3b57(params) {
  game_object = params.game_object;
  player = params.player;

  if(level.pausemodetimer) {
    gamelogic_mp::pausetimer();
  }

  objidpoolmanager::objective_pin_player(game_object.objective_id, player);
  objidpoolmanager::function_b3b969f2930890eb(2, player);
}

function private function_80569e83bd3abfbf(params) {
  game_object = params.game_object;
  player = params.player;
  objidpoolmanager::objective_unpin_player(game_object.objective_id, player);
  objidpoolmanager::function_b3b969f2930890eb(0, player);
}

function private function_7cdc324e89ab9447(params) {
  game_object = params.game_object;
  team_name = params.team_name;
  var_207f97a6f73056a6 = team_utility::getotherteam(team_name);
  dialog::statusdialog(#"hash_a1115bee74e2b24d", team_name);
  dialog::statusdialog(#"hash_caead70546a31d0e", var_207f97a6f73056a6);
  var_23d60706f16414d7 = gameobjects_common::function_66b85bbb5fcd2fb1(game_object);

  if(gameobjects_common::function_7301aa88d8833299(game_object) || !isent(var_23d60706f16414d7)) {
    namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hash_d60bbf59cbc390b9", teams::getteamdata(team_name, "players"));
    namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hash_3f815ce3540d8525", teams::getteamdata(var_207f97a6f73056a6, "players"));
  } else {
    var_23d60706f16414d7 namespace_26d230c726563961::function_6dac8db778849e61(#"hash_d60bbf59cbc390b9", team_name, undefined, var_23d60706f16414d7);
    var_23d60706f16414d7 namespace_26d230c726563961::function_6dac8db778849e61(#"hash_3f815ce3540d8525", var_207f97a6f73056a6, undefined, var_23d60706f16414d7);
  }

  if(gameobjects_common::function_e858bc2478d0444(game_object) == 0) {
    if(!isDefined(params.var_d5d1baab32eedb10)) {
      params.var_d5d1baab32eedb10 = {};
    }

    params.var_d5d1baab32eedb10.var_a476179a56c73c96 = 1;

    if(level.var_d5d1baab32eedb10.var_f6ff35f521b62b1b == team_name && level.var_d5d1baab32eedb10.var_76cc85bad806c828 - 2100 <= gettime()) {
      params.var_d5d1baab32eedb10.var_2858ab6b89f74fb6 = 1;
    }
  }

  dlog_recordevent("dlog_event_mp_objective_ownership_changed", ["key", gameobjects_common::function_ec6a6f9ce27e00d6(game_object), "team", team_name, "match_time_ms", matchdata::function_47550968a937b67e(gettime())]);
}

function private function_aaa1ceb9e48346dc(params) {
  game_object = params.game_object;
  team_name = params.team_name;

  if(game_utility_mp::function_32934fa4d14cb6bc(team_name) || game_utility_mp::function_a872fb59987d1e0(team_name)) {
    objidpoolmanager::function_84651f3f2873ee19(game_object.objective_id, team_name);
  } else {
    objidpoolmanager::function_84651f3f2873ee19(game_object.objective_id, undefined);
    team_name = "idle";
  }

  if(!namespace_277c922f0d0dc523::is_contested(game_object)) {
    function_59a93ce19fa7eabc(game_object, team_name);
  }

  function_678188255118ee7f(game_object);
}

function private function_ceadb54c29c1a81a(params) {
  game_object = params.game_object;
  team_name = params.team_name;

  if(game_utility_mp::function_32934fa4d14cb6bc(team_name) || game_utility_mp::function_a872fb59987d1e0(team_name)) {
    objidpoolmanager::update_objective_ownerteam(game_object.objective_id, team_name);
  } else {
    objidpoolmanager::update_objective_ownerteam(game_object.objective_id, undefined);
  }

  function_678188255118ee7f(game_object);
}

function private function_5a35159676e6e80d(params) {
  game_object = params.game_object;
  team_name = params.team_name;

  if(game_utility_mp::function_32934fa4d14cb6bc(team_name) || game_utility_mp::function_a872fb59987d1e0(team_name)) {
    objidpoolmanager::objective_set_progress_team(game_object.objective_id, team_name);
  } else {
    objidpoolmanager::objective_set_progress_team(game_object.objective_id, undefined);
  }

  function_678188255118ee7f(game_object);
}

function private function_d3f276c6e626d80(params) {
  game_object = params.game_object;

  if(level.pausemodetimer) {
    gamelogic_mp::resumetimer();
  }

  objidpoolmanager::update_objective_sethot(game_object.objective_id, 1);
  function_59a93ce19fa7eabc(game_object, "contested");
  function_678188255118ee7f(game_object);
  level notify(#"zone_contested");
}

function private function_7deb426f5232fa5f(params) {
  game_object = params.game_object;

  if(level.pausemodetimer) {
    gamelogic_mp::pausetimer();
  }

  objidpoolmanager::update_objective_sethot(game_object.objective_id, 0);

  if(namespace_277c922f0d0dc523::function_79ed8dd2c414e8ed(game_object)) {
    var_37224fffbf2ae428 = namespace_277c922f0d0dc523::function_52e09358f9555a79(game_object);
    function_59a93ce19fa7eabc(game_object, var_37224fffbf2ae428);
  } else {
    function_59a93ce19fa7eabc(game_object, "idle");
  }

  function_678188255118ee7f(game_object);
}

function private function_af7aa9229b9eb5e8(params) {
  game_object = params.game_object;

  if(level.pausemodetimer) {
    gamelogic_mp::resumetimer();
  }

  function_13a9c1011e9f54e1(game_object);
  dlog_recordevent("dlog_event_mp_objective_ownership_changed", ["key", gameobjects_common::function_ec6a6f9ce27e00d6(game_object), "team", "neutral", "match_time_ms", matchdata::function_47550968a937b67e(gettime())]);
  level notify(#"zone_unoccupied");
}