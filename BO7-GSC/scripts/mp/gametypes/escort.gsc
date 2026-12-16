/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\escort.gsc
*******************************************/

#using script_11083f13727030d8;
#using script_16ea1b94f0f381b3;
#using script_26f5997b01261edd;
#using script_353e34c229ca1589;
#using script_3c8ea7f78632414c;
#using script_400030cfadc03f31;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_596b87215f1ff115;
#using script_7c5632db7555b4f5;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle_tracking;
#using scripts\common\weapon;
#using scripts\mp\events;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\persistence;
#using scripts\mp\rank;
#using scripts\mp\spawnlogic;

#namespace escort;

function main() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  globallogic::init();
  globallogic::setupcallbacks();
  allowed[0] = game_utility::getgametype();
  gameobjects::main(allowed);
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();
  callback::add(#"player_spawned", &onspawnplayer);
  callback::add(#"hash_44831cd44167723d", &function_1c7063b35ca44873);
  callback::add(#"hash_244314ef9125e636", &function_8314535b81f548e);
  level.teambased = 1;
  level.onstartgametype = &onstartgametype;
  level.onplayerconnect = &onplayerconnect;
  level.getspawnpoint = &getspawnpoint;
  level.ontimelimit = &ontimelimit;
  level.var_40cd999d911308e0 = &game_utility_mp::function_24298f56712800ff;
  level.var_e16ef107a3dd572b = &game_utility_mp::function_84968d430abf1672;
  level.var_34db6683265d4f7d = 0;
  level.var_1bd10eaa1dd9259e = 0;
  level.var_1986243d14bbbca6 = 0;
  level.var_dbeaf99627787f48 = 0;
  level.override_unresolved_collision = &override_unresolved_collision;
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  level.var_344d08786e6b5b2a = getmatchrulesdata("escortData", "robotCaptureRadius");
  level.var_291f3c19f5fae0ee = getmatchrulesdata("escortData", "robotMoveSpeed");
  level.var_1d6217b3b4dbb341 = getmatchrulesdata("escortData", "robotMoveCheckpointScalar");
  level.var_595af9da9052a32c = getmatchrulesdata("escortData", "robotMoveOTScalar");
  level.var_15e64db4b0aeb596 = getmatchrulesdata("escortData", "robotRebootTime");
  level.blockcapdisabled = getmatchrulesdata("domData", "flagblockcapdisabled");
}

function updategametypedvars() {
  common::updatecommongametypedvars();
  level.overtime = dvars::dvarfloatvalue("overtimeLimit", 60, 0, 180);
}

function onstartgametype() {
  setclientnamemode("auto_change");

  if(!isDefined(game["switchedsides"])) {
    game["switchedsides"] = 0;
  }

  if(game["switchedsides"]) {
    oldattackers = game["attackers"];
    olddefenders = game["defenders"];
    game["attackers"] = olddefenders;
    game["defenders"] = oldattackers;
  }

  foreach(entry in level.teamnamelist) {
    game_utility_mp::setobjectivetext(entry, &"objectives/escort");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/escort");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/escort_score");
    }

    game_utility_mp::setobjectivehinttext(entry, &"objectives/escort_hint");
  }

  initspawns();
  level.escortroute = function_f2efd6bd1de96d8b();
  function_cd6bf34ba99ab3ae();
  seticonnames();
  function_20623c564a4cf882();
  thread function_6ae239c60ef3be05();
  function_26397c6ee431d817();
  function_91c104451e6cff86();

  thread function_7337d4d409cea654();

  level.timelimit = function_d1945197493201a6();
}

function function_d1945197493201a6() {
  if(!isDefined(game["safeguard_data"])) {
    return level.timelimit;
  }

  defenders = game["defenders"];
  data = game["safeguard_data"];
  assert(isDefined(data[defenders]), "<dev string:x24>");
  timelimit = data[defenders].time * 0.001;
  return timelimit;
}

function override_unresolved_collision(player, var_cd23ffceb48dc4b) {}

function spawnescortvehicle(startnode) {
  spawndata = spawnStruct();
  spawndata.angles = (0, 0, 0);
  spawndata.origin = level.escortroute[startnode];
  spawndata.targetname = "tank_drone";
  spawndata.vehicletype = "veh_cer_escort_tank_drone";
  escortent = vehicle_tracking::spawn_vehicle(spawndata);
  escortent addcomponent("c2p");
  escortent addcomponent("path");
  var_c39e2db90533cbff = 10;
  level.var_3bc2123299ba4b0b = [];

  foreach(point in level.escortroute) {
    level.var_3bc2123299ba4b0b[level.var_3bc2123299ba4b0b.size] = var_c39e2db90533cbff;
  }

  var_edc33deb7dbc3af = function_53253e8ea222ed60(level.escortroute, level.var_3bc2123299ba4b0b, 0, 0.23);
  escortent function_eb88c4e66edbc855("path", "catmullRomId", var_edc33deb7dbc3af);
  escortent function_eb88c4e66edbc855("path", "yawHelper", 0);
  escortent function_eb88c4e66edbc855("path", "instantaneousTime", function_c9565056ec6a55d5() * var_c39e2db90533cbff + 0.1);
  escortent function_eb88c4e66edbc855("path", "useManualSpeed", 1);
  return escortent;
}

function function_99019d9221f37ff8() {
  level endon(#"game_ended");
  level endon(#"round_end");

  while(isDefined(self)) {
    if(self vehicle_getspeed() > 1) {
      vel = self vehicle_getvelocity();
      velnormal = vectorNormalize(vel);
      frontpos = self.origin + velnormal * 30;
      frontleft = frontpos + anglestoleft(self.angles) * 25;
      frontright = frontpos + anglestoright(self.angles) * 25;
      door = function_6cf720856f2ecd74(frontleft, 50);

      if(isDefined(door) && door isscriptableinstance()) {
        if(door scriptabledoorisclosed()) {
          door scriptabledooropen("away", self.origin);
        }
      }

      door = function_6cf720856f2ecd74(frontright, 50);

      if(isDefined(door) && door isscriptableinstance()) {
        if(door scriptabledoorisclosed()) {
          door scriptabledooropen("away", self.origin);
        }
      }
    }

    waitframe();
  }
}

function function_cd2315b04f99e681() {
  level endon(#"game_ended");
  level endon(#"round_end");
  self.var_f03d631526199714 = 1;
  self.var_f8f3389a826c5d19 = 1;
  self.allowfriendlyfire = 1;

  while(isDefined(self)) {
    if(level.gametypebundle.var_595376917423a9af) {
      if(!level.zone.isunoccupied && !level.zone.stalemate) {
        if(utility::issharedfuncdefined(#"escort", #"hash_b26b29f31e71b27a")) {
          var_fc0855fa2437a745 = level.escortent utility::callsharedfunc(#"escort", #"hash_b26b29f31e71b27a");
          targetnode = level.escortroute[var_fc0855fa2437a745];

          if(targetnode) {
            forward = vectorNormalize(targetnode - self.origin);
            frontpos = self.origin + forward * 25;
            function_11791b121923c99e(frontpos, 40, 65, 40);
            function_8d233018eebb800e(self.origin, 40, 65, 40);
          }
        }
      }
    } else if(self vehicle_getspeed() > 1) {
      var_abd6abd665e3228a = vectorNormalize(self vehicle_getvelocity());
      frontpos = self.origin + var_abd6abd665e3228a * 25;
      function_11791b121923c99e(frontpos, 40, 65, 40);
      function_8d233018eebb800e(self.origin, 40, 65, 40);
    }

    waitframe();
  }
}

function function_11791b121923c99e(pos, radius, height, depth) {
  Equipments = [[level.getactiveequipmentarray]]();

  foreach(ent in Equipments) {
    if(utility::function_148a680721859842(ent.origin, pos, radius, height, depth)) {
      ent dodamage(10000, ent.origin, self, self, "MOD_CRUSH");
    }
  }

  vehicles = vehicle_tracking::function_5820a38c9873992e();

  foreach(ent in vehicles) {
    if(utility::function_148a680721859842(ent.origin, pos, radius, height, depth)) {
      ent dodamage(10000, ent.origin, self, self, "MOD_CRUSH");
    }
  }

  killstreaks = level.activekillstreaks;

  foreach(ent in killstreaks) {
    var_fadad56ce2662034 = function_b018fce38e7508aa(ent);

    foreach(corner in var_fadad56ce2662034) {
      if(utility::function_148a680721859842(corner, pos, radius, height, depth)) {
        ent dodamage(10000, ent.origin, self, self, "MOD_CRUSH");
        break;
      }
    }
  }

  function_8d233018eebb800e(pos, radius, height, depth);
}

function function_8d233018eebb800e(pos, radius, height, depth) {
  crates = level.cratedata.crates;

  foreach(ent in crates) {
    var_fadad56ce2662034 = function_b018fce38e7508aa(ent.mountmantlemodel ?? ent);
    var_fadad56ce2662034[var_fadad56ce2662034.size] = ent.origin;

    foreach(corner in var_fadad56ce2662034) {
      if(utility::function_148a680721859842(corner, pos, radius, height, depth)) {
        ent thread airdrop::destroycrate();
        break;
      }
    }
  }
}

function function_b018fce38e7508aa(ent) {
  var_bffde89c0f05f4f8 = ent getboundscorners();

  if(!var_bffde89c0f05f4f8.size || var_bffde89c0f05f4f8.size < 2) {
    return;
  }

  var_fadad56ce2662034 = [(var_bffde89c0f05f4f8[0][0], var_bffde89c0f05f4f8[0][1], var_bffde89c0f05f4f8[1][2]), (var_bffde89c0f05f4f8[0][0], var_bffde89c0f05f4f8[1][1], var_bffde89c0f05f4f8[1][2]), (var_bffde89c0f05f4f8[1][0], var_bffde89c0f05f4f8[0][1], var_bffde89c0f05f4f8[1][2]), (var_bffde89c0f05f4f8[1][0], var_bffde89c0f05f4f8[1][1], var_bffde89c0f05f4f8[1][2])];
  return var_fadad56ce2662034;
}

function function_37e38958e141f5fd() {
  level endon(#"game_ended");
  level endon(#"round_end");
  self endon(#"death");

  while(self) {
    self waittill(#"hash_9c6510e06841e8b6", attackerlist);
    thread function_4c4f4c85610f6e22();

    foreach(attacker in attackerlist) {
      if(isPlayer(attacker)) {
        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
          if(isDefined(attacker.leaderboarddata["escortEnt_kills"])) {
            attacker.leaderboarddata["escortEnt_kills"] = attacker.leaderboarddata["escortEnt_kills"] + 1;
          }

          if(isDefined(level.leaderboardfunc["escortEnt_kills"])) {
            [[level.leaderboardfunc["escortEnt_kills"]]](attacker, 1);
          }

          assert(isint(1) || isfloat(1), "<dev string:x4e>");

          if(isDefined(attacker.pers["escortEnt_kills"])) {
            attacker.pers["escortEnt_kills"] = attacker.pers["escortEnt_kills"] + 1;
          }
        }

        attacker stats::setextrascore3(attacker.pers["escortEnt_kills"], "escortEnt_kills");
        attacker thread points::doscoreevent(#"hash_f6acb31ccca94261");
      }
    }

    dialog::statusdialog(#"hash_f7d88730fbfe319e", game["attackers"]);
    dialog::statusdialog(#"hash_2e04971626c7f10a", game["defenders"]);
    self waittill(#"hash_56275139c1eb29ea");
  }
}

function function_4c4f4c85610f6e22() {
  utility::flag_set("rebooting");
  var_58bb57686628e39c = level.escortent.zone;
  objidpoolmanager::objective_set_progress_team(var_58bb57686628e39c.objidnum, "neutral");
  objidpoolmanager::function_84651f3f2873ee19(var_58bb57686628e39c.objidnum, "neutral");
  var_58bb57686628e39c gameobjects::setownerteam(level.var_a4df5143a0aad1bf);
  var_58bb57686628e39c gameobjects::setobjectivestatusicons(level.var_5160b107823f7779, level.var_65ff2e433d96c4da);
  var_16e3cfc31bafda69 = level.var_15e64db4b0aeb596;
  var_fd115eee849b42fe = gettime() * 0.001;

  while(var_16e3cfc31bafda69 > 0) {
    var_fd115eee849b42fe += 0.1;
    var_3c1a754ee4aa37ba = var_fd115eee849b42fe - gettime() * 0.001;
    wait var_3c1a754ee4aa37ba;
    var_a6ddf6d8942bfc8a = max(var_16e3cfc31bafda69 - 0.1, 0);
    function_f3f4a0777d548508(var_a6ddf6d8942bfc8a / level.var_15e64db4b0aeb596);
    var_16e3cfc31bafda69 -= 0.1;
  }

  utility::flag_clear("rebooting");
  var_58bb57686628e39c resetzone();

  if(var_58bb57686628e39c.stalemate) {
    var_58bb57686628e39c gameobjects::setownerteam("neutral");
    var_58bb57686628e39c zoneoncontested();
  } else if(function_8ea371dae66464a8()) {
    var_58bb57686628e39c capturezone(level.var_a4df5143a0aad1bf);
  }

  level.escortent function_3527f662c0f4d682();
  self notify(#"hash_56275139c1eb29ea");
}

function function_f54b61ac445b15d7(startnode) {
  aitype = "sat_dawg_safeguard";
  nextnode = startnode == 0 ? startnode + 1 : startnode - 1;
  origin = level.escortroute[startnode];
  angles = level.gametypebundle.var_d2fca88d4aa40040 ? vectortoangles(level.escortroute[nextnode] - level.escortroute[startnode]) : (0, 0, 0);
  team = level.gametypebundle.var_d2fca88d4aa40040 ? game["attackers"] : undefined;

  if(utility::issharedfuncdefined(#"escort", #"hash_f9d8201518da76c4")) {
    var_30f1e47bbcbb1fd0 = utility::callsharedfunc(#"escort", #"hash_f9d8201518da76c4", origin, angles, team);
  } else {
    var_30f1e47bbcbb1fd0 = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitype, origin, angles, team);
  }

  if(utility::issharedfuncdefined(#"escort", #"hash_1416e3f64b880e8d")) {
    var_30f1e47bbcbb1fd0 utility::callsharedfunc(#"escort", #"hash_1416e3f64b880e8d", level.escortroute, startnode, 0);
  }

  if(utility::issharedfuncdefined(#"escort", #"hash_20041b95f95e7b68")) {
    var_30f1e47bbcbb1fd0 utility::callsharedfunc(#"escort", #"hash_20041b95f95e7b68", level.var_15e64db4b0aeb596);
  }

  return var_30f1e47bbcbb1fd0;
}

function function_52fbc842641bb63(centerpoint, radius, numflares) {
  var_f11c5bad479221e7 = {};
  var_f11c5bad479221e7.list = [];
  angleincrement = 360 / numflares;

  for(i = 0; i < numflares; i++) {
    angle = i * angleincrement;
    flarepos = (centerpoint[0] + cos(angle) * radius, centerpoint[1] + sin(angle) * radius, centerpoint[2]);
    randomrotation = (0, randomint(360), 0);
    var_f11c5bad479221e7.list[i] = spawnscriptable("cer_gamemode_chevron", utility::drop_to_ground(flarepos, 32, -32) + (0, 0, 0), randomrotation);
  }

  return var_f11c5bad479221e7;
}

function function_26397c6ee431d817() {
  if(level.gametypebundle.var_11545e7601780f3d) {
    return;
  }

  pathstartteam = level.var_b8d670531a345f93["start"];
  pathendteam = level.var_b8d670531a345f93["end"];
  pathindex25 = level.var_b8d670531a345f93[pathstartteam + "Half"];
  pathindex75 = level.var_b8d670531a345f93[pathendteam + "Half"];
  var_18d412bdb56b4ea7 = level.escortroute[pathindex25];
  var_18ea06bdb5836776 = level.escortroute[pathindex75];
  level.var_7afe14c349d25596 = function_52fbc842641bb63(var_18d412bdb56b4ea7, 50, 8);
  level.var_7225fdc5578bc9f5 = function_52fbc842641bb63(var_18ea06bdb5836776, 50, 8);

  if(level.gametypebundle.var_d2fca88d4aa40040) {
    level.var_7afe14c349d25596.team = game["attackers"];
    level.var_7225fdc5578bc9f5.team = game["attackers"];
    function_86dc6b7976de0998(level.var_7afe14c349d25596, game["attackers"]);
    function_86dc6b7976de0998(level.var_7225fdc5578bc9f5, game["attackers"]);
    return;
  }

  level.var_7afe14c349d25596.team = game[pathstartteam];
  level.var_7225fdc5578bc9f5.team = game[pathendteam];
  function_86dc6b7976de0998(level.var_7afe14c349d25596, game[pathstartteam]);
  function_86dc6b7976de0998(level.var_7225fdc5578bc9f5, game[pathendteam]);
}

function function_91c104451e6cff86() {
  if(!level.gametypebundle.var_944ed38eaad7d37b) {
    return;
  }

  var_95d4b9e72801b56c = level.escortroute[level.var_b8d670531a345f93["attackersEnd"]];
  level.var_6cd17e473c254f77 = spawn("script_model", var_95d4b9e72801b56c);
  level.var_6cd17e473c254f77.team = game["attackers"];
  level.var_6cd17e473c254f77 setModel("sabattack_zone_script_fx_origin");
  level.var_6cd17e473c254f77 setscriptablepartstate(#"main", game["attackers"]);

  if(!level.gametypebundle.var_d2fca88d4aa40040) {
    var_90581e3c04efdb18 = level.escortroute[level.var_b8d670531a345f93["defendersEnd"]];
    level.var_46588aa888a9a64b = spawn("script_model", var_90581e3c04efdb18);
    level.var_46588aa888a9a64b.team = game["defenders"];
    level.var_46588aa888a9a64b setModel("sabattack_zone_script_fx_origin");
    level.var_46588aa888a9a64b setscriptablepartstate(#"main", game["defenders"]);
  }
}

function function_6ae239c60ef3be05() {
  level endon(#"game_ended");
  startnode = function_c9565056ec6a55d5();
  var_d2fca88d4aa40040 = level.gametypebundle.var_d2fca88d4aa40040;

  if(level.gametypebundle.var_595376917423a9af) {
    while(!level.var_f334a2aa4deb0aeb) {
      waitframe();
    }

    escortent = function_f54b61ac445b15d7(startnode);
    escortent.var_69b04c32b196fa43 = startnode;
  } else {
    escortent = spawnescortvehicle(startnode);
    escortent.var_69b04c32b196fa43 = startnode;
  }

  if(var_d2fca88d4aa40040) {
    escortent.var_2e49280c75a5326e = level.var_b8d670531a345f93["start"] == "attackers" ? 1 : 0;
    escortent.smallcheckpoint = startnode;
    escortent.largecheckpoint = level.var_b8d670531a345f93["defendersHalf"];
  } else {
    escortent.var_2e49280c75a5326e = 0.5;
    escortent.smallcheckpoint = startnode;
    escortent.largecheckpoint = level.var_b8d670531a345f93[level.var_b8d670531a345f93["end"] + "Half"];
  }

  setomnvar("ui_escort_goal_percent", escortent.var_2e49280c75a5326e);
  escortent.speedmultiplier = 1;
  level.var_a4df5143a0aad1bf = game[level.var_b8d670531a345f93["start"]];
  level.var_86160ef3c94b42ab = game[level.var_b8d670531a345f93["end"]];
  var_6cc21092c30fa9a5 = "neutral";
  var_9eebec6dac41b758 = "enemy";

  if(var_d2fca88d4aa40040) {
    escortent.var_ab177ee3be93b505 = namespace_9d8e359c3b1041e5::addspawninfluencersharedfunc(#"hash_3a7187cdb4df8a34", escortent.origin, game["attackers"], undefined, escortent);
    escortent.var_1c3be0271eb66a3c = namespace_9d8e359c3b1041e5::addspawninfluencersharedfunc(#"hash_38eeb73d2058de71", escortent.origin, undefined, undefined, escortent);
    var_6cc21092c30fa9a5 = level.var_a4df5143a0aad1bf;
    var_9583a57394c260e4 = "any";
  }

  trigger = spawn("trigger_radius", level.escortroute[startnode], 0, level.var_344d08786e6b5b2a, 96);
  zone = gameobjects::createuseobject(var_6cc21092c30fa9a5, trigger, [], (0, 0, 70), 0, 0, 1);
  zone gameobjects::allowuse(var_9583a57394c260e4);
  zone gameobjects::setvisibleteam("any");

  if(!var_d2fca88d4aa40040) {
    zone gameobjects::setobjectivestatusicons(level.iconneutral);
  }

  zone gameobjects::cancontestclaim(1);
  zone gameobjects::pinobjiconontriggertouch();
  zone gameobjects::setusetime(0);
  objidpoolmanager::objective_set_show_progress(zone.objidnum, 1);
  objidpoolmanager::update_objective_onentity(zone.objidnum, escortent);
  objidpoolmanager::update_objective_setzoffset(zone.objidnum, 70);
  objidpoolmanager::function_b1d5cb1069461e4f(zone.objidnum, 0);
  setomnvar("ui_wm_escort_objective_id", zone.objidnum);
  zone.var_e83b66c96cc29c17 = &"mp_ingame_only/obj_escorting_caps";
  zone.var_dca8426b95acfcc0 = 1;
  zone.alwaysstalemate = 0;
  zone.id = "hardpoint";
  zone.checkuseconditioninthink = 1;
  zone.onplayerenter = &function_af81e135ffb1b37e;
  zone.onplayerexit = &function_ae39f76007065ca8;
  zone.usecondition = &function_d05084819d71308;

  if(!var_d2fca88d4aa40040) {
    zone.onuse = &zoneonuse;
  }

  zone.oncontested = &zoneoncontested;
  zone.onuncontested = &zoneonuncontested;
  zone.onunoccupied = &zoneonunoccupied;
  tracestart = level.escortroute[startnode] + (0, 0, 32);
  traceend = level.escortroute[startnode] + (0, 0, -32);
  contentoverride = trace::create_contents(1, 1, 1, 1, 0, 1, 1);
  ignoreents = [];
  trace = trace::ray_trace(tracestart, traceend, ignoreents, contentoverride);
  zone.trigger enablelinkTo();
  zone.trigger linkTo(escortent);
  zone.escortent = escortent;
  escortent.zone = zone;
  level.zone = zone;
  level.escortent = escortent;
  escortent function_3527f662c0f4d682();
  zone thread function_99e81ba4fffe0c4d();
  zone thread function_c2d9708abb5f0706();

  if(!level.gametypebundle.var_595376917423a9af) {
    escortent thread function_99019d9221f37ff8();
  }

  escortent thread function_cd2315b04f99e681();
  escortent thread function_37e38958e141f5fd();
  utility::flag_init("rebooting");
}

function function_c9565056ec6a55d5() {
  if(level.gametypebundle.var_d2fca88d4aa40040) {
    return level.var_b8d670531a345f93["defendersEnd"];
  }

  return level.var_b8d670531a345f93["escortStart"];
}

function function_99e81ba4fffe0c4d() {
  level endon(#"game_ended");
  level endon(#"round_end");
  level.escortent utility::waittill_any("reached_end_node", "escort_ai_reached_end_node");
  winningteam = game[level.var_b8d670531a345f93["end"]];
  gamescore::giveteamscoreforobjective(winningteam, level.gametypebundle.var_22d6a8c3e407eb14 ?? 0);
  function_90091f45f4039638(winningteam, level.gametypebundle.var_22d6a8c3e407eb14 ?? 0);
  thread endgame(winningteam, game["end_reason"]["objective_completed"]);
}

function function_c2d9708abb5f0706() {
  level endon(#"game_ended");
  level endon(#"round_end");
  level.escortent utility::waittill_any("reached_start_node", "escort_ai_reached_start_node");
  winningteam = game[level.var_b8d670531a345f93["start"]];
  gamescore::giveteamscoreforobjective(winningteam, level.gametypebundle.var_22d6a8c3e407eb14 ?? 0);
  function_90091f45f4039638(winningteam, level.gametypebundle.var_22d6a8c3e407eb14 ?? 0);
  thread endgame(winningteam, game["end_reason"]["objective_completed"]);
}

function endgame(winner, endreasontext) {
  attackers = game["attackers"];
  defenders = game["defenders"];

  if(level.gametypebundle.var_d2fca88d4aa40040) {
    if(!isDefined(game["safeguard_data"])) {
      game["safeguard_data"] = [];
    }

    data = game["safeguard_data"];

    if(!isDefined(data[attackers])) {
      data[attackers] = {};
    }

    data[attackers].progress = function_5a45289f7329a7da();
    data[attackers].time = gettime() - level.starttime;

    if(!isDefined(data[attackers].var_3102c17bbcccdd33)) {
      data[attackers].var_3102c17bbcccdd33 = 0;
    }

    var_372f2fff63b83545 = endreasontext == game["end_reason"]["objective_completed"] || endreasontext == game["end_reason"]["score_limit_reached"];

    if(var_372f2fff63b83545) {
      data[attackers].var_3102c17bbcccdd33++;
      endreasontext = game["end_reason"]["escort_entity_delivered_in"];
      setomnvar("ui_escort_ent_delivered_time", int(data[attackers].time * 0.001));
    }

    if(game["finalRound"] == 1 && gamescore::gethighestscoringteam() == "tie") {
      if(data[attackers].var_3102c17bbcccdd33 > 0) {
        if(data[attackers].time < data[defenders].time) {
          winner = attackers;
        } else {
          winner = defenders;
        }

        endreasontext = game["end_reason"]["escort_add_point_fastest_win"];
      } else if(data[attackers].var_3102c17bbcccdd33 == 0) {
        pathdirection = level.var_b8d670531a345f93["attackersEnd"] == 0 ? -1 : 1;
        endreasontext = game["end_reason"]["escort_add_point_distance_win"];

        if(pathdirection == -1) {
          winner = data[attackers].progress < data[defenders].progress ? attackers : defenders;
        } else if(pathdirection == 1) {
          winner = data[attackers].progress > data[defenders].progress ? attackers : defenders;
        }
      }

      gamescore::giveteamscoreforobjective(winner, 1);
    }
  }

  gamelogic_mp::endgame(winner, endreasontext);
}

function seticonnames() {
  if(!level.gametypebundle.var_d2fca88d4aa40040) {
    level.iconneutral = "waypoint_captureneutral";
  }

  level.var_ac02a3888d916189 = "waypoint_friendlyEnd";
  level.var_336ca0b5dd20a02a = "waypoint_enemyEnd";
  level.iconcontested = "waypoint_contested";
  level.var_3321fde719805e13 = "waypoint_friendlyEscortStill";
  level.var_27eb3ae8eb35c539 = "waypoint_friendlyEscortMoving";
  level.var_b39fe8507db94767 = "waypoint_enemyDestroy";
  level.var_5160b107823f7779 = "waypoint_friendlyRebooting";
  level.var_65ff2e433d96c4da = "waypoint_enemyRebooting";
}

function function_20623c564a4cf882() {
  var_d2fca88d4aa40040 = level.gametypebundle.var_d2fca88d4aa40040;

  if(!var_d2fca88d4aa40040) {
    gamelogic_mp::setwaypointiconinfo(level.iconneutral, 0, "neutral", &"mp_ingame_only/obj_escort_caps", "ui_icon_waypoint_safeguard", 0, undefined);
  }

  gamelogic_mp::setwaypointiconinfo(level.var_336ca0b5dd20a02a, 0, "enemy", &"mp_ingame_only/obj_goal_caps", "ui_icon_waypoint_goal", 0, undefined);
  gamelogic_mp::setwaypointiconinfo(level.var_ac02a3888d916189, 0, "friendly", &"mp_ingame_only/obj_defend_caps", "ui_icon_waypoint_goal", 0, undefined);
  gamelogic_mp::setwaypointiconinfo(level.iconcontested, 0, "contest", &"mp_ingame_only/obj_contested_caps", "ui_icon_waypoint_safeguard", 1, undefined);
  gamelogic_mp::setwaypointiconinfo(level.var_3321fde719805e13, 0, "friendly", &"mp_ingame_only/obj_escort_caps", "ui_icon_waypoint_safeguard", 0, undefined);
  gamelogic_mp::setwaypointiconinfo(level.var_27eb3ae8eb35c539, 0, "friendly", &"mp_ingame_only/obj_escorting_caps", "ui_icon_waypoint_safeguard", 0, undefined);
  gamelogic_mp::setwaypointiconinfo(level.var_b39fe8507db94767, 0, "enemy", &"mp_ingame_only/obj_attack_caps", "ui_icon_waypoint_safeguard", 0, undefined);
  gamelogic_mp::setwaypointiconinfo(level.var_5160b107823f7779, 0, "friendly", &"mp_ingame_only/obj_escort_rebooting_caps", "ui_icon_waypoint_safeguard", 0, undefined);
  gamelogic_mp::setwaypointiconinfo(level.var_65ff2e433d96c4da, 0, "enemy", &"mp_ingame_only/obj_escort_rebooting_caps", "ui_icon_waypoint_safeguard", 0, undefined);
  gamelogic_mp::function_e2716c6f000db813(level.var_5160b107823f7779, 1);
  gamelogic_mp::function_e2716c6f000db813(level.var_65ff2e433d96c4da, 1);
  setomnvar("ui_escort_goal_percent", 0.5);
  setomnvar("ui_escort_ent_speed", 0);
  setomnvar("ui_escort_owner_team", 0);
  function_611ae85ab7bafad2("defenders", 1, "attackersEnd");

  if(!var_d2fca88d4aa40040) {
    function_611ae85ab7bafad2("defenders", 2, "defendersEnd");
  }
}

function function_611ae85ab7bafad2(team, objid, nodename) {
  teamowner = game[team];
  origin = level.escortroute[level.var_b8d670531a345f93[nodename]];
  trigger = spawn("trigger_radius", origin, 0, 128, 128);
  zone = gameobjects::createuseobject(teamowner, trigger, [], (0, 0, 70), objid, 0, 1);
  zone gameobjects::allowuse("none");
  zone gameobjects::setvisibleteam("any");
  objidpoolmanager::update_objective_state(objid, "current");
  zone gameobjects::setobjectivestatusicons(level.var_ac02a3888d916189, level.var_336ca0b5dd20a02a);
}

function function_f2efd6bd1de96d8b() {
  if(isDefined(level.escortroute)) {
    return level.escortroute;
  }

  patharray = [];
  level.var_b8d670531a345f93 = [];
  currnode = getvehiclenode("attackersEnd", #targetname);

  if(!isDefined(currnode.target)) {
    currnode = getvehiclenode("defendersEnd", #targetname);
    level.var_b8d670531a345f93["defendersEnd"] = 0;
    level.var_b8d670531a345f93["start"] = "defenders";
    level.var_b8d670531a345f93["end"] = "attackers";
  } else {
    level.var_b8d670531a345f93["attackersEnd"] = 0;
    level.var_b8d670531a345f93["start"] = "attackers";
    level.var_b8d670531a345f93["end"] = "defenders";
  }

  patharray[patharray.size] = currnode.origin;

  while(isDefined(currnode.target)) {
    currnode = getvehiclenode(currnode.target, #targetname);

    if(isDefined(currnode.script_noteworthy)) {
      switch (currnode.script_noteworthy) {
        case #"hash_be0e5b930f64d78a":

          if(isDefined(level.var_b8d670531a345f93["<dev string:x74>"])) {
            assertmsg("<dev string:x82>");
          }

          level.var_b8d670531a345f93["attackersHalf"] = patharray.size;
          break;
        case #"hash_fa039494e8eed1fe":

          if(isDefined(level.var_b8d670531a345f93["<dev string:xd8>"])) {
            assertmsg("<dev string:xe6>");
          }

          level.var_b8d670531a345f93["defendersHalf"] = patharray.size;
          break;
        case #"hash_7641f1d29b2dccef":

          if(isDefined(level.var_b8d670531a345f93["<dev string:x13d>"])) {
            assertmsg("<dev string:x149>");
          }

          level.var_b8d670531a345f93["escortStart"] = patharray.size;
          break;
        default:
          assertmsg("<dev string:x199>" + currnode.script_noteworthy);
          break;
      }
    }

    patharray[patharray.size] = currnode.origin;
  }

  if(!isDefined(level.var_b8d670531a345f93["defendersEnd"])) {
    level.var_b8d670531a345f93["defendersEnd"] = patharray.size - 1;
  } else {
    level.var_b8d670531a345f93["attackersEnd"] = patharray.size - 1;
  }

  if(isDefined(level.var_af100497a2e0fe56)) {
    patharray = [[level.var_af100497a2e0fe56]](patharray, level.var_b8d670531a345f93);
  }

  assert(isDefined(level.var_b8d670531a345f93["<dev string:x74>"]), "<dev string:x1c3>");
  assert(isDefined(level.var_b8d670531a345f93["<dev string:x13d>"]), "<dev string:x214>");
  assert(isDefined(level.var_b8d670531a345f93["<dev string:xd8>"]), "<dev string:x261>");

  return patharray;
}

function function_cd6bf34ba99ab3ae() {
  exclusionzones = getEntArray("escortExclusionZone", #targetname);

  if(isDefined(level.var_ac49c2aa55733b91)) {
    exclusionzones = [[level.var_ac49c2aa55733b91]](exclusionzones);
  }

  level.var_24798a15671dc5d = exclusionzones;
}

function function_aa4be300cce9f75e(ownerteam) {
  zone = self;

  if(game_utility_mp::inovertime() || level.var_dbeaf99627787f48) {
    return level.var_595af9da9052a32c;
  }

  if(level.gametypebundle.var_bf5b84fd214e71d1) {
    return round(level.escortent.speedmultiplier, 0.1);
  }

  playerspeedmultiplier = 0;
  enemyteam = team_utility::getotherteam(ownerteam);
  enemyteamsize = zone.touchlist[enemyteam].size;
  ownerteamsize = zone.touchlist[ownerteam].size;

  switch (ownerteamsize - enemyteamsize) {
    case 4:
    case 5:
    case 6:
      playerspeedmultiplier += 0.3;
      break;
    case 3:
      playerspeedmultiplier += 0.2;
      break;
    case 2:
      playerspeedmultiplier += 0.1;
      break;
    default:
      break;
  }

  return round(level.escortent.speedmultiplier + playerspeedmultiplier, 0.1);
}

function getteamside(team) {
  teamside = "attackers";

  if(team != game["attackers"]) {
    teamside = "defenders";
  }

  return teamside;
}

function function_1bdc342f243cba64(var_668a7cfd4cf262d2, nextnodebenchmark) {
  previouspoint = level.escortroute[var_668a7cfd4cf262d2];
  endpoint = level.escortroute[nextnodebenchmark];
  var_9545a1ad00e8e3ea = distance(level.escortent.origin, previouspoint);
  var_53f8cd224b9a1bbe = distance(level.escortent.origin, endpoint);
  totaldistance = var_9545a1ad00e8e3ea + var_53f8cd224b9a1bbe;
  var_a18cfa2b1efde9ce = var_9545a1ad00e8e3ea / totaldistance;
  var_ca22fc88934a87ed = var_a18cfa2b1efde9ce / 4;
  var_17346e32abcdf635 = (1 - var_53f8cd224b9a1bbe / totaldistance) / 4;
  goalupdate = math::lerp(var_ca22fc88934a87ed, var_17346e32abcdf635, var_a18cfa2b1efde9ce);
  return goalupdate;
}

function function_92cdd513175967e2(var_87a792e86514f6b3, pathdirection, captureteam) {
  pathstartteam = level.var_b8d670531a345f93["start"];
  pathendteam = level.var_b8d670531a345f93["end"];
  pathindex25 = level.var_b8d670531a345f93[pathstartteam + "Half"];
  pathindexhalf = level.var_b8d670531a345f93["escortStart"];
  pathindex75 = level.var_b8d670531a345f93[pathendteam + "Half"];
  pathindexend = level.var_b8d670531a345f93[pathendteam + "End"];
  var_69b04c32b196fa43 = level.escortent.var_69b04c32b196fa43;

  if(var_87a792e86514f6b3) {
    if(var_69b04c32b196fa43 < pathindex25) {
      var_2e49280c75a5326e = 0;
      smallcheckpoint = 0;
      largecheckpoint = pathindex25;
    } else if(var_69b04c32b196fa43 < pathindexhalf) {
      var_2e49280c75a5326e = 0.25;
      smallcheckpoint = pathindex25;
      largecheckpoint = pathindexhalf;
    } else if(var_69b04c32b196fa43 < pathindex75) {
      var_2e49280c75a5326e = 0.5;
      smallcheckpoint = pathindexhalf;
      largecheckpoint = pathindex75;
    } else {
      var_2e49280c75a5326e = 0.75;
      smallcheckpoint = pathindex75;
      largecheckpoint = pathindexend;
    }
  } else if(var_69b04c32b196fa43 >= pathindex75) {
    var_2e49280c75a5326e = 0.75;
    smallcheckpoint = pathindex75;
    largecheckpoint = pathindexend;
  } else if(var_69b04c32b196fa43 >= pathindexhalf) {
    var_2e49280c75a5326e = 0.5;
    smallcheckpoint = pathindexhalf;
    largecheckpoint = pathindex75;
  } else if(var_69b04c32b196fa43 >= pathindex25) {
    var_2e49280c75a5326e = 0.25;
    smallcheckpoint = pathindex25;
    largecheckpoint = pathindexhalf;
  } else {
    var_2e49280c75a5326e = 0;
    smallcheckpoint = 0;
    largecheckpoint = pathindex25;
  }

  function_95252b07fe39560e(var_87a792e86514f6b3, smallcheckpoint, largecheckpoint, var_2e49280c75a5326e);

  if(level.var_7afe14c349d25596.team == captureteam) {
    var_517fa77fbd32a0c6 = pathdirection > 0 && var_69b04c32b196fa43 >= pathindex25 || pathdirection < 0 && var_69b04c32b196fa43 <= pathindex25;

    if(var_517fa77fbd32a0c6) {
      level.escortent.speedmultiplier = level.var_1d6217b3b4dbb341;

      if(!level.var_34db6683265d4f7d) {
        gamescore::giveteamscoreforobjective(captureteam, 1);
        function_7267092caedb2e06(captureteam, 1);
        level.var_34db6683265d4f7d = 1;
        function_86dc6b7976de0998(level.var_7afe14c349d25596, "idle");

        if(game_utility_mp::inovertime()) {
          thread endgame(captureteam, game["end_reason"]["score_limit_reached"]);
        }
      }
    }
  }

  if(level.var_7225fdc5578bc9f5.team == captureteam) {
    var_517fa77fbd32a0c6 = pathdirection > 0 && var_69b04c32b196fa43 >= pathindex75 || pathdirection < 0 && var_69b04c32b196fa43 <= pathindex75;

    if(var_517fa77fbd32a0c6) {
      level.escortent.speedmultiplier = level.var_1d6217b3b4dbb341;

      if(!level.var_1bd10eaa1dd9259e) {
        gamescore::giveteamscoreforobjective(captureteam, 1);
        function_7267092caedb2e06(captureteam, 1);
        level.var_1bd10eaa1dd9259e = 1;
        function_86dc6b7976de0998(level.var_7225fdc5578bc9f5, "idle");
      }

      if(game_utility_mp::inovertime()) {
        thread endgame(captureteam, game["end_reason"]["score_limit_reached"]);
      }
    }
  }

  if(!level.var_1986243d14bbbca6) {
    var_434d8b6c109c4f80 = pathdirection > 0 ? function_5a45289f7329a7da() > 0.75 : function_5a45289f7329a7da() < 0.25;

    if(var_434d8b6c109c4f80) {
      level musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_bbff9ad7333cc150");
      level.var_1986243d14bbbca6 = 1;
      dialog::statusdialog(#"hash_9d3f6a888be0c6b", game["attackers"]);
      dialog::statusdialog(#"hash_3f06b4b27720bb33", game["defenders"]);
    }
  }

  if(!level.gametypebundle.var_d2fca88d4aa40040) {
    var_82418972f5c59e50 = var_87a792e86514f6b3 && var_69b04c32b196fa43 < pathindexhalf || !var_87a792e86514f6b3 && var_69b04c32b196fa43 >= pathindexhalf;

    if(var_82418972f5c59e50) {
      level.escortent.speedmultiplier = 1;
    }
  }

  level.escortent.var_2e49280c75a5326e = var_2e49280c75a5326e;
  level.escortent.smallcheckpoint = smallcheckpoint;
  level.escortent.largecheckpoint = largecheckpoint;
  escortspeed = function_aa4be300cce9f75e(captureteam);
  function_44dd5386d3fed7bc(escortspeed, pathdirection);
}

function function_86dc6b7976de0998(var_f11c5bad479221e7, state) {
  foreach(flare in var_f11c5bad479221e7.list) {
    flare setscriptablepartstate("chevron_0", state);
  }
}

function updateescortgoalprogress(var_87a792e86514f6b3) {
  level endon(#"game_ended");
  level endon(#"round_end");
  level.escortent notify(#"hash_3c72b3387b40ab58");
  level.escortent endon(#"hash_3c72b3387b40ab58");
  zone = self;
  zone endon(#"zone_unoccupied");
  zone endon(#"zone_contested");
  ownerteam = zone gameobjects::getownerteam();
  var_11056bf4d550899a = 0;
  waitduration = 0.1;

  while(!level.gameended) {
    function_95252b07fe39560e(var_87a792e86514f6b3, level.escortent.smallcheckpoint, level.escortent.largecheckpoint, level.escortent.var_2e49280c75a5326e);

    foreach(object in zone.touchlist[ownerteam]) {
      currplayer = object.player;

      if(!isDefined(currplayer)) {
        continue;
      }

      if(var_11056bf4d550899a >= 1) {
        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(currplayer))) {
          if(isDefined(currplayer.leaderboarddata["objTime"])) {
            currplayer.leaderboarddata["objTime"] = currplayer.leaderboarddata["objTime"] + 1;
          }

          if(isDefined(level.leaderboardfunc["objTime"])) {
            [[level.leaderboardfunc["objTime"]]](currplayer, 1);
          }

          assert(isint(1) || isfloat(1), "<dev string:x4e>");

          if(isDefined(currplayer.pers["objTime"])) {
            currplayer.pers["objTime"] = currplayer.pers["objTime"] + 1;
          }
        }

        currplayer stats::setextrascore0(currplayer.pers["objTime"], "objTime");
      }

      if(!isDefined(currplayer.var_14cec456f2366e06)) {
        currplayer.var_14cec456f2366e06 = 0;
      }

      if(currplayer.var_14cec456f2366e06 >= 3) {
        currplayer thread points::doscoreevent(#"hash_4245a8ac196b8094");
        currplayer.var_14cec456f2366e06 = 0;
      }

      currplayer.var_14cec456f2366e06 += waitduration;
    }

    if(var_11056bf4d550899a >= 1) {
      var_11056bf4d550899a = 0;
    }

    var_11056bf4d550899a += waitduration;
    wait waitduration;
  }
}

function function_1c7063b35ca44873(data) {
  if(data.escortent) {
    data.escortent function_3527f662c0f4d682();
  }
}

function function_3527f662c0f4d682() {
  healthpercent = self.health / self.maxhealth;
  function_f3f4a0777d548508(1 - healthpercent);
}

function function_f3f4a0777d548508(progress) {
  objectiveprogress = level.var_b8d670531a345f93["attackersEnd"] == 0 ? 1 - progress : progress;
  objidpoolmanager::objective_set_progress(level.escortent.zone.objidnum, clamp(objectiveprogress, 0, 1));
}

function function_95252b07fe39560e(var_87a792e86514f6b3, smallcheckpoint, largecheckpoint, var_2e49280c75a5326e) {
  if(utility::flag("rebooting")) {
    return;
  }

  var_f7b6bfaeb75291e8 = function_1bdc342f243cba64(smallcheckpoint, largecheckpoint);
  progress = var_2e49280c75a5326e + var_f7b6bfaeb75291e8;
  setomnvar("ui_escort_goal_percent", progress);
}

function function_5a45289f7329a7da() {
  return getomnvar("ui_escort_goal_percent");
}

function function_af81e135ffb1b37e(player) {
  if(!isDefined(player)) {
    return;
  }

  player.var_53f7b0aaa96112e7 = 0;
  player.var_c36e159445e2a48b = 0;

  if(level.gametypebundle.var_d2fca88d4aa40040 && isDefined(player.team)) {
    zone = self;

    if(player.team != level.var_a4df5143a0aad1bf) {
      return;
    }

    if(!zone.isunoccupied) {
      return;
    }

    zone capturezone(player.team);
    player notify(#"hash_e5641a09b9886df2", 0);
    function_c18eb83275e643e7();
  }
}

function function_ae39f76007065ca8(player) {
  player.var_c36e159445e2a48b = undefined;
}

function function_d05084819d71308(player) {
  foreach(zone in level.var_24798a15671dc5d) {
    if(player istouching(zone)) {
      return false;
    }
  }

  return true;
}

function zoneonuse(creditplayer) {
  zone = self;

  if(!(isDefined(creditplayer) && isDefined(creditplayer.team))) {
    return;
  }

  zone capturezone(creditplayer.team);
  creditplayer notify(#"hash_e5641a09b9886df2", 0);
  function_c18eb83275e643e7();
}

function function_a14da9e898ddc07d() {
  zone = self;
  axiscount = zone.touchlist["axis"].size;
  alliescount = zone.touchlist["allies"].size;
  var_1425be620949e0cb = abs(axiscount - alliescount);
  return int(var_1425be620949e0cb);
}

function function_c18eb83275e643e7() {
  zone = self;
  luaindex = zone.objidnum + 1;
  setomnvar("ui_axis_player_count_zone_" + luaindex, zone.numtouching["axis"]);
  setomnvar("ui_allies_player_count_zone_" + luaindex, zone.numtouching["allies"]);
  var_1425be620949e0cb = function_a14da9e898ddc07d();
  setomnvar("ui_escort_zone_net_player_count", var_1425be620949e0cb);
}

function function_8ea371dae66464a8() {
  return function_e15d026d85905b40() > function_ca0fc731363474e0();
}

function capturezone(captureteam) {
  level endon(#"REBOOTING");

  if(utility::flag("rebooting")) {
    return;
  }

  zone = self;
  zone objidpoolmanager::objective_set_progress_team(zone.objidnum, captureteam);
  zone objidpoolmanager::function_84651f3f2873ee19(zone.objidnum, captureteam);
  zone gameobjects::setownerteam(captureteam);
  zone gameobjects::setobjectivestatusicons(level.var_3321fde719805e13, level.var_b39fe8507db94767);
  claimteamside = getteamside(captureteam);
  var_87a792e86514f6b3 = claimteamside == level.var_b8d670531a345f93["start"];

  if(var_87a792e86514f6b3) {
    pathdirection = -1;
  } else {
    pathdirection = 1;
  }

  setomnvar("ui_escort_owner_team", pathdirection);

  if(var_87a792e86514f6b3) {
    zone function_6605fc88a45f2844(var_87a792e86514f6b3, pathdirection, captureteam);
    dialog::statusdialog(#"advance_attacker", captureteam);
    dialog::statusdialog(#"advance_defender", game["defenders"]);
  }

  zone thread updateescortgoalprogress(var_87a792e86514f6b3);
  function_c18eb83275e643e7();
}

function function_6605fc88a45f2844(var_87a792e86514f6b3, pathdirection, captureteam) {
  zone = self;

  if(level.gametypebundle.var_595376917423a9af) {
    zone thread function_682cc48adeff663(var_87a792e86514f6b3, pathdirection, captureteam);
  } else {
    zone thread function_830150bf772392f9(var_87a792e86514f6b3, pathdirection, captureteam);
  }

  zone gameobjects::setobjectivestatusicons(level.var_27eb3ae8eb35c539, level.var_b39fe8507db94767);

  if(function_ca0fc731363474e0() > 0) {
    objidpoolmanager::function_3fe36cbe084664b7(level.escortent.zone.objidnum, 1);
  }

  setomnvar("ui_escort_ent_moving", 1);
}

function function_793fada9eb60733d(speedmulti, pathdirection) {
  movespeed = level.var_291f3c19f5fae0ee * speedmulti;
  level.escortent function_eb88c4e66edbc855("path", "instantaneousSpeed", utility::mph_to_ips(movespeed * pathdirection));
  setomnvar("ui_escort_ent_speed", level.escortent.speedmultiplier);
}

function function_830150bf772392f9(var_87a792e86514f6b3, pathdirection, captureteam) {
  self notify(#"hash_84df099c0d78de25");
  self endon(#"hash_84df099c0d78de25");
  level endon(#"game_ended");
  level endon(#"round_end");
  zone = self;
  zone endon(#"zone_unoccupied");
  zone endon(#"zone_contested");
  currspeed = zone function_aa4be300cce9f75e(captureteam);
  var_c595edb900349847 = zone function_a14da9e898ddc07d();
  function_793fada9eb60733d(currspeed, pathdirection);
  function_c18eb83275e643e7();
  function_92cdd513175967e2(var_87a792e86514f6b3, pathdirection, captureteam);
  childthread function_b983b92361131aec(var_87a792e86514f6b3, captureteam, pathdirection);

  while(true) {
    movespeedupdate = zone function_aa4be300cce9f75e(captureteam);

    if(movespeedupdate != currspeed) {
      function_793fada9eb60733d(movespeedupdate, pathdirection);
      currspeed = movespeedupdate;
    }

    netplayercount = zone function_a14da9e898ddc07d();

    if(netplayercount != var_c595edb900349847) {
      function_c18eb83275e643e7();
      var_c595edb900349847 = netplayercount;
    }

    wait 0.15;
  }
}

function function_b983b92361131aec(var_87a792e86514f6b3, captureteam, pathdirection) {
  while(true) {
    level.escortent waittill(#"hash_5aca04b88d8292d5", curveindex);
    level.escortent.var_69b04c32b196fa43 = curveindex;
    thread function_92cdd513175967e2(var_87a792e86514f6b3, pathdirection, captureteam);
  }
}

function function_682cc48adeff663(var_87a792e86514f6b3, pathdirection, captureteam) {
  self notify(#"hash_b387dd81832497fa");
  self endon(#"hash_b387dd81832497fa");
  level endon(#"game_ended");
  level endon(#"round_end");
  zone = self;
  zone endon(#"zone_unoccupied");
  zone endon(#"zone_contested");
  currspeed = zone function_aa4be300cce9f75e(captureteam);
  var_c595edb900349847 = zone function_a14da9e898ddc07d();
  function_1fc68c2637545de1(pathdirection);
  function_c18eb83275e643e7();
  function_92cdd513175967e2(var_87a792e86514f6b3, pathdirection, captureteam);
  childthread function_f4c533e64d28bc02(var_87a792e86514f6b3, captureteam, pathdirection);

  while(true) {
    movespeedupdate = zone function_aa4be300cce9f75e(captureteam);

    if(movespeedupdate != currspeed) {
      function_de3fdde26f3a299(movespeedupdate, pathdirection);
      currspeed = movespeedupdate;
    }

    netplayercount = zone function_a14da9e898ddc07d();

    if(netplayercount != var_c595edb900349847) {
      function_c18eb83275e643e7();
      var_c595edb900349847 = netplayercount;
    }

    wait 0.15;
  }
}

function function_f4c533e64d28bc02(var_87a792e86514f6b3, captureteam, pathdirection) {
  if(level.escortent utility::issharedfuncdefined(#"escort", #"hash_6edd39baefe275f9")) {
    currnode = level.escortent utility::callsharedfunc(#"escort", #"hash_6edd39baefe275f9");
  }

  while(true) {
    if(level.escortent utility::issharedfuncdefined(#"escort", #"hash_6edd39baefe275f9")) {
      var_76abbb912018c105 = level.escortent utility::callsharedfunc(#"escort", #"hash_6edd39baefe275f9");

      if(currnode && currnode != var_76abbb912018c105) {
        currnode = var_76abbb912018c105;
        level.escortent.var_69b04c32b196fa43 = currnode;
        thread function_92cdd513175967e2(var_87a792e86514f6b3, pathdirection, captureteam);
      }
    }

    if(level.escortent utility::issharedfuncdefined(#"escort", #"hash_b33c46a72a3bd370")) {
      if(level.escortent utility::callsharedfunc(#"escort", #"hash_b33c46a72a3bd370")) {
        message = pathdirection > 0 ? "escort_ai_reached_end_node" : "escort_ai_reached_start_node";
        level.escortent notify(message);
      }
    }

    waitframe();
  }
}

function function_1fc68c2637545de1(pathdirection) {
  var_30f1e47bbcbb1fd0 = level.escortent;

  if(!var_30f1e47bbcbb1fd0 || !pathdirection) {
    return;
  }

  if(utility::issharedfuncdefined(#"escort", #"hash_1416e3f64b880e8d")) {
    var_30f1e47bbcbb1fd0 utility::callsharedfunc(#"escort", #"hash_1416e3f64b880e8d", level.escortroute, undefined, pathdirection);
  }
}

function function_de3fdde26f3a299(movespeedmultiplier, pathdirection) {
  var_30f1e47bbcbb1fd0 = level.escortent;

  if(!var_30f1e47bbcbb1fd0) {
    return;
  }

  if(utility::issharedfuncdefined(#"escort", #"hash_b2d41febe9815cd5")) {
    var_30f1e47bbcbb1fd0 utility::callsharedfunc(#"escort", #"hash_b2d41febe9815cd5", movespeedmultiplier, pathdirection);
  }

  setomnvar("ui_escort_ent_speed", movespeedmultiplier);
}

function function_d5a83a356ea1c1fd() {
  var_30f1e47bbcbb1fd0 = level.escortent;

  if(!var_30f1e47bbcbb1fd0) {
    return;
  }

  if(utility::issharedfuncdefined(#"escort", #"hash_b501f4d1d15bdf75")) {
    var_30f1e47bbcbb1fd0 utility::callsharedfunc(#"escort", #"hash_b501f4d1d15bdf75");
  }
}

function function_60d711f07d57bbc1() {
  level.escortent.zone gameobjects::setobjectivestatusicons(level.var_3321fde719805e13, level.var_b39fe8507db94767);
  objidpoolmanager::function_3fe36cbe084664b7(level.escortent.zone.objidnum, 0);
  setomnvar("ui_escort_ent_moving", 0);
}

function function_44dd5386d3fed7bc(movespeedmultiplier, pathdirection) {
  if(level.gametypebundle.var_595376917423a9af) {
    function_de3fdde26f3a299(movespeedmultiplier);
    return;
  }

  function_793fada9eb60733d(movespeedmultiplier, pathdirection);
}

function function_e15d026d85905b40() {
  if(!isDefined(level.escortent.zone.numtouching)) {
    return;
  }

  return level.escortent.zone.numtouching[level.var_a4df5143a0aad1bf];
}

function function_ca0fc731363474e0() {
  if(!isDefined(level.escortent.zone.numtouching)) {
    return;
  }

  return level.escortent.zone.numtouching[level.var_86160ef3c94b42ab];
}

function zoneoncontested() {
  level endon(#"REBOOTING");

  if(utility::flag("rebooting")) {
    return;
  }

  zone = self;
  zone notify(#"zone_contested");

  if(level.gametypebundle.var_595376917423a9af) {
    function_d5a83a356ea1c1fd();
    function_60d711f07d57bbc1();
  } else {
    function_793fada9eb60733d(0, 0);
  }

  dialog::statusdialog(#"contested_attacker", game["attackers"]);
  dialog::statusdialog(#"contested_defender", game["defenders"]);
  setomnvar("ui_escort_owner_team", 5);
  zone gameobjects::setobjectivestatusicons(level.iconcontested);
  zone objidpoolmanager::objective_set_progress_team(zone.objidnum, "neutral");
  zone objidpoolmanager::function_84651f3f2873ee19(zone.objidnum, "neutral");
  function_c18eb83275e643e7();
}

function zoneonuncontested(lastclaimteam) {
  zone = self;
  ownerteam = zone gameobjects::getownerteam();
  var_d2fca88d4aa40040 = level.gametypebundle.var_d2fca88d4aa40040;

  if(lastclaimteam == "none" || ownerteam == "neutral" || var_d2fca88d4aa40040) {
    zone resetzone();
  } else {
    zone capturezone(lastclaimteam);
  }

  if(var_d2fca88d4aa40040) {
    if(function_8ea371dae66464a8()) {
      zone capturezone(level.var_a4df5143a0aad1bf);
    } else if(level.var_dbeaf99627787f48) {
      endgameontimelimit();
    }
  }

  function_c18eb83275e643e7();
}

function zoneonunoccupied() {
  zone = self;
  zone notify(#"zone_unoccupied");
  zone resetzone();

  if(level.var_dbeaf99627787f48) {
    endgameontimelimit();
  }
}

function resetzone() {
  level endon(#"REBOOTING");

  if(utility::flag("rebooting")) {
    return;
  }

  zone = self;
  zone.lastclaimteam = "none";
  zone.lastprogressteam = "none";

  if(level.gametypebundle.var_595376917423a9af) {
    function_d5a83a356ea1c1fd();
    function_60d711f07d57bbc1();
  } else {
    function_793fada9eb60733d(0, 0);
  }

  if(level.gametypebundle.var_d2fca88d4aa40040) {
    zone objidpoolmanager::objective_set_progress_team(zone.objidnum, level.var_a4df5143a0aad1bf);
    zone gameobjects::setownerteam(level.var_a4df5143a0aad1bf);
    zone gameobjects::setobjectivestatusicons(level.var_3321fde719805e13, level.var_b39fe8507db94767);
    zone gameobjects::setclaimteam(level.var_a4df5143a0aad1bf);
  } else {
    zone gameobjects::setownerteam("neutral");
    zone gameobjects::setobjectivestatusicons(level.iconneutral);
    zone objidpoolmanager::function_84651f3f2873ee19(zone.objidnum, "neutral");
  }

  setomnvar("ui_escort_owner_team", 0);
  setomnvar("ui_escort_zone_net_player_count", 0);
  function_c18eb83275e643e7();
}

function initspawns() {
  spawnlogic::function_6dbabb72223a4bca();
  spawnlogic::setactivespawnlogic(#"default");
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::function_c87bd865d7b44cd0(spawnkey);
  } else {
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_attackers", "mp_ctf_spawn_allies_start", game["defenders"], 1);
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_defenders", "mp_ctf_spawn_axis_start", game["attackers"], 1);
    spawnlogic::function_9bd2654564d3372d(#"primary", #"primary_attackers", "mp_ctf_spawn_allies", game["defenders"]);
    spawnlogic::function_9bd2654564d3372d(#"primary", #"primary_defenders", "mp_ctf_spawn_axis", game["attackers"]);
  }

  spawnlogic::finalizemap();
}

function getspawnpoint() {
  return spawnlogic::function_3f9d5fcfb93d4190(self);
}

function onplayerconnect(player) {
  player thread function_dfdfbb2c06e3d5a5();
  player stats::setextrascore0(player.pers["objTime"] ?? 0, "objTime");
  player stats::setextrascore1(player.pers["defends"] ?? 0, "defends");
  player stats::setextrascore2(0, "objectivekills");
  player stats::setextrascore3(player.pers["escortEnt_kills"] ?? 0, "escortEnt_kills");
}

function function_dfdfbb2c06e3d5a5() {
  player = self;

  if(!isDefined(player.team)) {
    player waittill(#"joined_team");
  }

  teamside = getteamside(player.team);

  if(teamside == level.var_b8d670531a345f93["start"]) {
    player setclientomnvar("ui_escort_player_team", -1);
    return;
  }

  player setclientomnvar("ui_escort_player_team", 1);
}

function onspawnplayer(spawndata) {
  hud_message::function_ef4318a0090caa0f(#"kill");
  stats::setextrascore0(self.pers["objTime"] ?? 0, "objTime");
  stats::setextrascore1(self.pers["defends"] ?? 0, "defends");
  stats::setextrascore2(self.pers["extrascore2"] ?? 0, "objectivekills");
  stats::setextrascore3(self.pers["escortEnt_kills"] ?? 0, "escortEnt_kills");
}

function function_8314535b81f548e(deathdata) {
  attacker = deathdata.attacker;
  victim = deathdata.victim;

  if(!isPlayer(attacker) || !isPlayer(victim) || attacker.team == victim.team) {
    return;
  }

  if(isDefined(deathdata.objweapon) && weapon::iskillstreakweapon(deathdata.objweapon.basename)) {
    return;
  }

  zone = level.zone;
  ownerteam = zone gameobjects::getownerteam();

  if(!isDefined(ownerteam)) {
    return;
  }

  var_a844077fc818e557 = 0;
  attackerteam = attacker.team;

  if(attackerteam != ownerteam) {
    if(victim istouching(zone.trigger)) {
      attacker thread rank::function_d2aa8986c506e985(#"assault");
      attacker events::function_58da673c1c3fc9f2();
      attacker stats::setextrascore2(attacker.pers["extrascore2"] + 1);
      attacker thread events::function_f3b6ddfecdb144fa(0);
    }

    return;
  }

  if(attacker istouching(zone.trigger)) {
    attacker thread rank::function_d2aa8986c506e985(#"defend");
    attacker events::function_20a5f572df6afd43();

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
      if(isDefined(attacker.leaderboarddata["defends"])) {
        attacker.leaderboarddata["defends"] = attacker.leaderboarddata["defends"] + 1;
      }

      if(isDefined(level.leaderboardfunc["defends"])) {
        [[level.leaderboardfunc["defends"]]](attacker, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x4e>");

      if(isDefined(attacker.pers["defends"])) {
        attacker.pers["defends"] = attacker.pers["defends"] + 1;
      }
    }

    attacker persistence::statsetchild("round", "defends", attacker.pers["defends"]);
    attacker stats::setextrascore1(attacker.pers["defends"]);
    attacker stats::setextrascore2(attacker.pers["extrascore2"] + 1);

    if(isDefined(attacker.var_c36e159445e2a48b)) {
      attacker.var_c36e159445e2a48b++;

      if(attacker.var_c36e159445e2a48b == 5) {
        attacker thread events::function_d4fd7d540188e407();
      }
    }
  }
}

function ontimelimit() {
  var_a20f6b304357f1c1 = !level.zone.isunoccupied && (!level.gametypebundle.var_d2fca88d4aa40040 || function_8ea371dae66464a8() || level.zone.stalemate);

  if(!level.var_dbeaf99627787f48 && var_a20f6b304357f1c1) {
    level.extratime = level.overtime;
    level.var_dbeaf99627787f48 = 1;
    function_49311a96c6612b89(level.extratime);
    return;
  }

  endgameontimelimit();
}

function endgameontimelimit() {
  winner = gamescore::gethighestscoringteam();

  if(game["status"] == "overtime") {
    winner = "forfeit";
  } else if(game["status"] == "tie" && level.roundlimit == level.currentround) {
    winner = "overtime";
  } else if(level.gametypebundle.var_d2fca88d4aa40040) {
    winner = game["defenders"];
    gamescore::giveteamscoreforobjective(winner, level.gametypebundle.var_22d6a8c3e407eb14 ?? 0, 0);
  }

  thread endgame(winner, game["end_reason"]["time_limit_reached"]);
}

function function_90091f45f4039638(teamname, points) {
  foreach(player in level.players) {
    if(player.team == teamname) {
      player hud_message::function_78fedf6f526825f4(#"hash_123217a9498fbdf", level.gametypebundle.var_e662dd7f27d462eb, points);
    }
  }
}

function function_7267092caedb2e06(teamname, points) {
  foreach(player in level.players) {
    if(player.team == teamname) {
      player hud_message::function_78fedf6f526825f4(#"hash_17b49658886fdb91", level.gametypebundle.var_e662dd7f27d462eb);
      waitframe();
      player hud_message::function_78fedf6f526825f4(#"hash_123217a9498fbdf", level.gametypebundle.var_e662dd7f27d462eb, points);
    }
  }
}

function function_49311a96c6612b89(extratime) {
  var_9e796424bdf8bde6 = level.gametypebundle.var_9e796424bdf8bde6 ?? 0;

  foreach(player in level.players) {
    player hud_message::function_78fedf6f526825f4(#"hash_51ae1a1bc4b82802", level.gametypebundle.var_e662dd7f27d462eb);
    waitframe();

    if(!var_9e796424bdf8bde6) {
      player hud_message::function_78fedf6f526825f4(#"hash_46bef68dcc5aa8e4", level.gametypebundle.var_e662dd7f27d462eb, extratime);
    }
  }
}

function function_7337d4d409cea654() {
  level endon(#"game_ended");
  level notify(#"hash_913fbe08657ceeaf");
  level endon(#"hash_913fbe08657ceeaf");

  while(true) {
    if(getdvarint(@ "hash_46a6b424af6acbc2") != 0) {
      points = getdvarint(@ "hash_46a6b424af6acbc2");

      if(points == -1) {
        points = getdvarint(@ "hash_47ffa661178edb25") - 1;
      }

      gamescore::giveteamscoreforobjective("<dev string:x2b1>", points, 0);
      function_90091f45f4039638("<dev string:x2b1>", points);
      break;
    } else if(getdvarint(@ "hash_86e14326e43c0115") != 0) {
      points = getdvarint(@ "hash_86e14326e43c0115");

      if(points == -1) {
        points = getdvarint(@ "hash_47ffa661178edb25") - 1;
      }

      gamescore::giveteamscoreforobjective("<dev string:x2b8>", points, 0);
      function_90091f45f4039638("<dev string:x2b8>", points);
      break;
    }

    wait 1;
  }

  setdevdvar(@ "hash_46a6b424af6acbc2", 0);
  setdevdvar(@ "hash_86e14326e43c0115", 0);
  thread function_7337d4d409cea654();
}

# /