/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31480815cca1abbb.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_26f5997b01261edd;
#using script_30a611dc97bb45c;
#using script_353e34c229ca1589;
#using script_49e4a4c208f44b76;
#using script_4cd18ca9a7233a86;
#using script_6578cb0a011753f1;
#using scripts\common\callbacks;
#using scripts\common\dev;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\arena;
#using scripts\mp\gametypes\bradley_spawner;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\spawnlogic;
#using scripts\mp\teams;

#namespace fireteam;

function main() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  function_afee02ea1bf7faf4();
  globallogic::init();
  globallogic::setupcallbacks();
  allowed[0] = game_utility::getgametype();
  possiblespawns = getEntArray("cyber_emp_pickup_trig", #targetname);
  level.var_f2bf8feb7a3fcb59 = [];

  if(possiblespawns.size == 0) {
    possiblespawns = getEntArray("flag_primary", #targetname);

    foreach(spawnpoint in possiblespawns) {
      if(spawnpoint.script_label == "_b") {
        possiblespawns = [spawnpoint];
        break;
      }
    }
  }

  foreach(loc in possiblespawns) {
    index = level.var_f2bf8feb7a3fcb59.size;
    level.var_f2bf8feb7a3fcb59[index] = spawnStruct();
    level.var_f2bf8feb7a3fcb59[index].origin = utility::drop_to_ground(loc.origin);
    level.var_f2bf8feb7a3fcb59[index].script_index = index;
  }

  restocklocs = getEntArray("ammo_restock_location", #targetname);
  level.var_19ece2592f02a8d = [];

  foreach(loc in restocklocs) {
    level.var_19ece2592f02a8d[level.var_19ece2592f02a8d.size] = utility::drop_to_ground(loc.origin);
  }

  function_deaf0b53e4aaff96();
  level.gamemanager = spawnStruct();
  level.var_f5f810e5ea804904 = &function_1cfec6a66be7a620;
  gameobjects::main(allowed);
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();
  callback::add(#"player_spawned", &onspawnplayer);
  level.teambased = 1;
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &getspawnpoint;
  level.onnormaldeath = &onnormaldeath;
  level.modeonspawnplayer = &onspawnplayer;
  level.ondeadevent = &ondeadevent;
  level.ontimelimit = &ontimelimit;

  if(game_utility_mp::matchmakinggame()) {
    level.shouldgamelobbyremainintact = &shouldgamelobbyremainintact;
  }

  hud_message::function_e369cd82a03687e0();
  uav_tower::function_710d24ec8ce5c43b("capture");
  thread function_362ae4e678c1b95f();
  setDvar(@ "bg_piggybackarmoronnvg", 1);
  setomnvar("ui_wincondition", 1);
  setomnvar("ui_single_flag_loc", -3);
  callback::add(#"player_disconnect", &onplayerdisconnect);
  callback::add(#"player_death", &onplayerkilled);
  callback::add(#"player_connect", &onplayerconnect);
  callback::add(#"uav_tower_used", &onuavtowerused);
  callback::add(#"uav_tower_spawned", &function_a22c64a49cd0f804);
  callback::add(#"hash_8a9074faaf7b732f", &onplayerrevived);
  callback::add(#"hash_b3506c95e28fc6c9", &onplayerrevived);

  dev::devcommandwatcher(@ "fireteam", &function_e06f4fd9bdc6ffe4);
}

function private function_deaf0b53e4aaff96() {
  level.var_16c581308c3dfb52 = game_utility_mp::function_4b7180ed8c2e9742("gametypebundle_fireteam");

  if(!isDefined(level.var_16c581308c3dfb52)) {
    level.var_16c581308c3dfb52 = spawnStruct();
  }

  var_18030c8f3bf03d9a = level.var_16c581308c3dfb52.var_18030c8f3bf03d9a ?? 0;
  level.var_16c581308c3dfb52.var_18030c8f3bf03d9a = getdvarfloat(@ "hash_b9e00b8bca72d4ed", var_18030c8f3bf03d9a);
}

function function_afee02ea1bf7faf4() {
  system::ignore(#"item_weapon");
  system::ignore(#"item_killstreak");
  system::ignore(#"item_generic");
  system::ignore(#"item_equipment");
  system::ignore(#"item_inventory");
  system::ignore(#"item_currency");
  system::ignore(#"item_revive");
  system::ignore(#"item_super");
  system::ignore(#"item_perk");
  system::ignore(#"item_upgrade");
  system::ignore(#"item_gasmask");
  system::ignore(#"item_backpack");
  system::ignore(#"item_ammo");
  system::ignore(#"common_cache");
  system::ignore(#"common_kiosk");
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  setdynamicdvar(@ "scr_war_promode", 0);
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
    game_utility_mp::setobjectivetext(entry, &"objectives/war");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/war");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/war_score");
    }

    game_utility_mp::setobjectivehinttext(entry, &"objectives/war_hint");
  }

  if(isDefined(level.initspawnsoverridefunc)) {
    [[level.initspawnsoverridefunc]]();
  } else {
    initspawns();
  }

  bradley_spawner::inittankspawns();

  if(false) {
    function_3d2f6adc4704da26();
  }
}

function updategametypedvars() {
  common::updatecommongametypedvars();
  level.wincondition = dvars::dvarintvalue("winCondition", 0, 0, 2);
  level.uavtowercapturebehaviour = dvars::dvarintvalue("uavTowerCaptureBehaviour", 4, 0, 4);
  level.thresholdtimeratio = dvars::dvarintvalue("thresholdTimeRatio", 2, 1, 5000);
  level.usetimeincreaselimit = dvars::dvarintvalue("useTimeIncreaseLimit", 10, 1, 5000);
  level.timelimitincreaseamount = dvars::dvarintvalue("timeLimitIncreaseAmount", 10, 1, 5000);
}

function initspawns() {
  if(getdvarint(@ "hash_742caa13b3c2e685")) {
    return;
  }

  spawnlogic::function_6dbabb72223a4bca();
  spawnlogic::setactivespawnlogic(#"default");
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::function_3cdbb94b81729d5f(spawnkey);
  } else {
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_attackers", "mp_tdm_spawn_allies_start", game["attackers"]);
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_defenders", "mp_tdm_spawn_axis_start", game["defenders"]);
    spawnlogic::function_17e08e497a9b4136(#"primary", #"primary", "mp_tdm_spawn");
    spawnlogic::function_17e08e497a9b4136(#"fallback", #"fallback", "mp_tdm_spawn_secondary", 1);
  }

  spawnlogic::finalizemap();
}

function getspawnpoint() {
  return spawnlogic::function_3f9d5fcfb93d4190(self);
}

function onspawnplayer(spawndata) {
  hud_message::function_ef4318a0090caa0f(#"kill");
  squads::updatesquadomnvars(self.team, self.sessionsquadid);
  thread arena::damagewatcher();
}

function onplayerrevived(params) {
  if(!isPlayer(self)) {
    return;
  }

  self.var_640934ba73e304d6 = 1;
}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {}

function ontimelimit() {
  if(level.gameended) {
    return;
  }

  switch (level.wincondition) {
    case 0:
      function_1901a06ba9dc6610();
      break;
    case 1:
      checkliveswinner();
      break;
    default:
      function_1901a06ba9dc6610();
      break;
  }
}

function function_1901a06ba9dc6610() {
  if(!isDefined(level.uavtowers)) {
    checkliveswinner();
    return;
  }

  var_21003b441285664b = [];
  currentbest = -1;
  winningteam = undefined;

  foreach(uavtower in level.uavtowers) {
    activeteam = uavtower.uav_station.var_2c096d7520fb291a;

    if(!isDefined(activeteam)) {
      continue;
    }

    if(!isDefined(var_21003b441285664b[activeteam])) {
      var_21003b441285664b[activeteam] = 0;
    }

    var_21003b441285664b[activeteam]++;

    if(var_21003b441285664b[activeteam] > currentbest) {
      currentbest = var_21003b441285664b[activeteam];
      winningteam = activeteam;
    }
  }

  if(!isDefined(winningteam)) {
    checkliveswinner();
    return;
  }

  thread arena_endgame(winningteam, game["end_reason"]["ko_flag_hold_win"], game["end_reason"]["ko_flag_hold_loss"]);
}

function checkliveswinner() {
  if(teams::getteamdata("allies", "aliveCount") > teams::getteamdata("axis", "aliveCount")) {
    game["dialog"]["round_success"] = "gamestate_win_health";
    game["dialog"]["round_failure"] = "gamestate_lost_health";
    thread arena_endgame("allies", game["end_reason"]["arena_time_lives_win"], game["end_reason"]["arena_time_lives_loss"]);
    return;
  }

  if(teams::getteamdata("axis", "aliveCount") > teams::getteamdata("allies", "aliveCount")) {
    game["dialog"]["round_success"] = "gamestate_win_health";
    game["dialog"]["round_failure"] = "gamestate_lost_health";
    thread arena_endgame("axis", game["end_reason"]["arena_time_lives_win"], game["end_reason"]["arena_time_lives_loss"]);
    return;
  }

  checkhealthwinner();
}

function checkhealthwinner() {
  axishealth = teams::function_ca2fe741546df07d("axis");
  allieshealth = teams::function_ca2fe741546df07d("allies");

  if(axishealth < allieshealth) {
    game["dialog"]["round_success"] = "gamestate_win_health";
    game["dialog"]["round_failure"] = "gamestate_lost_health";
    thread arena_endgame("allies", game["end_reason"]["arena_time_health_win"], game["end_reason"]["arena_time_health_loss"]);
    return;
  }

  if(allieshealth < axishealth) {
    game["dialog"]["round_success"] = "gamestate_win_health";
    game["dialog"]["round_failure"] = "gamestate_lost_health";
    thread arena_endgame("axis", game["end_reason"]["arena_time_health_win"], game["end_reason"]["arena_time_health_loss"]);
    return;
  }

  if(game_utility_mp::matchmakinggame()) {
    if(isintournament()) {
      game["canScoreOnTie"] = 1;

      if(game["finalRound"] == 1) {
        game["canScoreOnTie"] = 0;

        if(!isDefined(game["roundsTied"])) {
          game["roundsTied"] = 1;
        } else {
          game["roundsTied"]++;
        }

        if(game["roundsTied"] >= 2) {
          betterteam = gamelogic_mp::getbetterteam();
          thread gamelogic_mp::endgame(betterteam, game["end_reason"]["arena_tournament_tie_win"], game["end_reason"]["arena_tournament_tie_loss"]);
        } else {
          thread arena_endgame("tie", game["end_reason"]["time_limit_reached"]);
        }
      } else {
        thread arena_endgame("tie", game["end_reason"]["cyber_tie"]);
      }
    } else {
      if(!isDefined(game["roundsTied"])) {
        game["roundsTied"] = 1;
      } else {
        game["roundsTied"]++;
      }

      game["canScoreOnTie"] = game["roundsTied"] >= 2;

      if(game["canScoreOnTie"]) {
        thread arena_endgame("tie", game["end_reason"]["cyber_tie"]);
      } else {
        thread arena_endgame("tie", game["end_reason"]["time_limit_reached"]);
      }
    }

    return;
  }

  thread arena_endgame("tie", game["end_reason"]["time_limit_reached"]);
}

function onplayerconnect(params) {}

function onplayerdisconnect(params) {}

function onplayerkilled(deathdata) {}

function ondeadevent(team) {
  if(level.ingraceperiod) {
    return;
  }

  if(team == game["attackers"]) {
    level thread arena_endgame(game["defenders"], game["end_reason"]["mp_faction_eliminated"]);
    return;
  }

  if(team == game["defenders"]) {
    level thread arena_endgame(game["attackers"], game["end_reason"]["mp_faction_eliminated"]);
  }
}

function arena_endgame(winningteam, endreasontext, endreasontextloss, nukedetonated, var_de9b655923cddf60) {
  if(winningteam != "tie") {
    if(level.nukeinfo.incoming) {
      return;
    }

    waittillframeend();
    winningteam = arena::checkshouldallowtradekilltie(winningteam);
  }

  if(winningteam != "tie") {
    game["roundsTied"] = 0;
    gamescore::giveteamscoreforobjective(winningteam, 1, 1, undefined, 1);
  }

  thread gamelogic_mp::endgame(winningteam, endreasontext, endreasontextloss, nukedetonated, var_de9b655923cddf60);
}

function function_3d2f6adc4704da26() {
  wait 5;
  ents = getEntArray("<dev string:x24>", #script_noteworthy);

  foreach(ent in ents) {
    thread debug::drawsphere(ent.origin, 64, 1000, (0, 1, 0));
  }

  ents = getEntArray("<dev string:x2f>", #script_noteworthy);

  foreach(ent in ents) {
    thread debug::drawsphere(ent.origin, 64, 1000, (0, 1, 0));
  }

  structs = utility::getStructArray("<dev string:x24>", "<dev string:x42>");

  foreach(struct in structs) {
    thread debug::drawsphere(struct.origin, 64, 1000, (0, 1, 0));
  }

  structs = utility::getStructArray("<dev string:x2f>", "<dev string:x42>");

  foreach(struct in structs) {
    thread debug::drawsphere(struct.origin, 64, 1000, (0, 1, 0));
  }
}

function shouldgamelobbyremainintact() {
  axisscore = int(game["teamScores"]["axis"]);
  alliesscore = int(game["teamScores"]["allies"]);
  differential = axisscore - alliesscore;
  return differential < 10;
}

function function_1cfec6a66be7a620() {
  return level.var_f2bf8feb7a3fcb59;
}

function function_a22c64a49cd0f804(params) {
  instance = params.instance;

  if(!isDefined(instance)) {
    return;
  }

  instance thread function_3d754ee8a66b92f2();
}

function private function_3d754ee8a66b92f2() {
  self notify(#"hash_4ae20aed0249e7ae");
  self endon(#"hash_4ae20aed0249e7ae");
  self endon(#"death");
  level endon(#"game_ended");

  if(!isDefined(level.var_16c581308c3dfb52.var_18030c8f3bf03d9a) || level.var_16c581308c3dfb52.var_18030c8f3bf03d9a <= 0) {
    return;
  }

  uav_tower::function_59ad13ac6dc2a221(self, "none");
  level waittill(#"matchStartTimer_done");
  hud_message::function_caacf001c8e4e6e7(1, level.var_16c581308c3dfb52.var_18030c8f3bf03d9a);
  lockedtime = level.var_16c581308c3dfb52.var_18030c8f3bf03d9a;
  var_399ab9e5681a034b = getdvarfloat(@ "hash_3779c9723b0a4962", 10);

  if(level.var_16c581308c3dfb52.var_18030c8f3bf03d9a > var_399ab9e5681a034b) {
    lockedtime = var_399ab9e5681a034b;
    wait level.var_16c581308c3dfb52.var_18030c8f3bf03d9a - var_399ab9e5681a034b;
  }

  self.capturezone gameobjects::setobjectivestatusicons(level.iconlocked);
  capturestring = gameobjects::getwaypointstring(level.iconlocked + self.capturezone.trigger.objectivekey);
  objective_setlabel(self.capturezone.objidnum, capturestring);
  self.capturezone gameobjects::setvisibleteam("any");
  self.capturezone.lockupdatingicons = 1;
  self.capturezone thread gameobjects::function_d7321ef757ecefd7(lockedtime);
  wait lockedtime;
  self.capturezone.lockupdatingicons = undefined;
  uav_tower::function_59ad13ac6dc2a221(self, "inactive");
  objidpoolmanager::objective_show_progress(self.capturezone.objidnum, 0);
  hud_message::function_caacf001c8e4e6e7(0, 0);
}

function onuavtowerused(params) {
  player = params.player;
  instance = params.instance;

  if(!isDefined(instance)) {
    return;
  }

  if(level.wincondition == 0) {
    hud_message::function_fc3ef76206896f0e(player.team);
  }

  level thread hud_message::notifyteam("fireteam_uav_captured_friendly", "fireteam_uav_captured_enemy", player.team);
  setremainingtime(player, instance);

  if(!isDefined(instance.usecount)) {
    instance.usecount = 0;
  }

  instance.usecount++;
  instance.var_2c096d7520fb291a = player.team;
}

function private setremainingtime(player, instance) {
  timepassed = game_utility::gettimepassed() / 1000;
  currenttimeremaining = gamelogic_mp::gettimeremaining() / 1000;

  switch (level.uavtowercapturebehaviour) {
    case 0:
      timeremaining = instance.uptime ?? level.toweruptime;
      break;
    case 1:
      if(!instance.usecount) {
        timeremaining = instance.uptime ?? level.toweruptime;
      } else {
        timeremaining = int((instance.uptime ?? level.toweruptime) / level.thresholdtimeratio);

        if(currenttimeremaining >= timeremaining) {
          return;
        }
      }

      break;
    case 2:
      if(instance.usecount) {
        return;
      }

      timeremaining = instance.uptime ?? level.toweruptime;
      break;
    case 3:
      if(!instance.usecount) {
        timeremaining = instance.uptime ?? level.toweruptime;
      } else if(instance.usecount < 10) {
        timeremaining = (instance.uptime ?? level.toweruptime) + 10;
        timeremaining = int(clamp(timeremaining, 0, instance.uptime));
      }

      break;
    case 4:
      return;
    default:
      timeremaining = instance.uptime ?? level.toweruptime;
      break;
  }

  level.timelimit = timeremaining + timepassed;
}

function function_362ae4e678c1b95f() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");

  if(level.var_19ece2592f02a8d.size >= 2) {
    for(i = 0; i < 2; i++) {
      var_e5509e8e023c1cc1 = spawnscriptable("military_ammo_restock_noent", level.var_19ece2592f02a8d[i]);
      var_e5509e8e023c1cc1 setscriptablepartstate("military_ammo_restock", "useable_on_armor");
    }

    return;
  }

  utility::flag_wait("uav_towers_created");

  if(!isDefined(level.uavtowers)) {
    return;
  }

  var_a441491413250691 = function_1cfec6a66be7a620();

  foreach(uavtower in level.uavtowers) {
    var_6be3a9165d5d72cc = undefined;

    foreach(index, spawnloc in var_a441491413250691) {
      if(distance2d(spawnloc.origin, uavtower.uav_station.origin) < 1) {
        var_6be3a9165d5d72cc = index;
        break;
      }
    }

    if(isDefined(var_6be3a9165d5d72cc)) {
      var_a441491413250691[var_6be3a9165d5d72cc] = undefined;
    }
  }

  if(var_a441491413250691.size <= 1) {
    spawnpos = level.uavtowers[0].origin;
    var_5da2cdd978f31be3 = (700, 0, 0);
    box1 = {
      #origin: getclosestpointonnavmesh(spawnpos + var_5da2cdd978f31be3)
    };
    box2 = {
      #origin: getclosestpointonnavmesh(spawnpos + var_5da2cdd978f31be3 * -1)
    };
    var_a441491413250691 = [box1, box2];
  } else {
    foreach(loc in var_a441491413250691) {
      loc.origin = utility::drop_to_ground(loc.origin);
    }
  }

  numboxes = 0;

  foreach(loc in var_a441491413250691) {
    if(numboxes >= 2) {
      break;
    }

    var_e5509e8e023c1cc1 = spawnscriptable("military_ammo_restock_noent", loc.origin);
    var_e5509e8e023c1cc1 setscriptablepartstate("military_ammo_restock", "useable_on_armor");
  }
}

function private function_e06f4fd9bdc6ffe4(command, args) {
  host = level.players[0];

  if(!isDefined(host)) {
    return;
  }

  switch (command) {
    case #"hash_4c53c7fb0dd13246":
    case #"hash_9fde433d266b157d":
      friendly = command == "<dev string:x54>";

      foreach(player in level.players) {
        if(friendly && player.team == host.team) {
          player dodamage(10000, player.origin, host, host);
          continue;
        }

        if(!friendly && player.team != host.team) {
          player dodamage(10000, player.origin, host, host);
        }
      }

      break;
    case #"hash_19b3821587336857":
      level.wincondition = int(args[0]);
      break;
    case #"hash_c3b92ce9cb338ec5":
      level.uavtowercapturebehaviour = int(args[0]);
      break;
    default:
      iprintlnbold("<dev string:x8d>" + command);
      break;
  }
}

# /