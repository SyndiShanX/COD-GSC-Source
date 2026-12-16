/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3953cae29477fdd4.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_assassination_quest.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\currency.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_4f9ce8d249a99f4a;
#using script_53d999e26576a580;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_quest_util.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using script_d661692006989e6;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;

#namespace namespace_2acee5c054dc328c;

function private autoexec __init__system__() {
  system::register(#"hash_e4dcf95ab693eab", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_CONTRACT_BOUNTY", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_BOUNTY", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_BOUNTY", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_BOUNTY", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_BOUNTY", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "BR_CONTRACT_BOUNTY");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_5c4d20478f7c27fb::function_d0dded8c467ac5dd, "BR_CONTRACT_BOUNTY");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerKilledMoment", &player_killed, "BR_CONTRACT_BOUNTY");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerEnterGulagMoment", &function_775aeca7bdad470a, "BR_CONTRACT_BOUNTY");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerRespawnedMoment", &function_290dc228bee9385c, "BR_CONTRACT_BOUNTY");
  activity_common::function_2dd4f07fa5c3e911("BRTimerExpired", &function_6ca2703d7c97d1d1, "BR_CONTRACT_BOUNTY");
  utility::registersharedfunc(#"challenges", #"hash_fe4251017975f1a4", &function_54071707336fc8a4);
}

function activity_setup() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  function_bc041d7a3efbfe87(self.varianttag, self.var_332f929de1894b2b);
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_bc041d7a3efbfe87(variantname, data) {
  assert(isDefined(game["<dev string:x24>"]));

  if(!isDefined(game["dialog"]["mission_" + variantname + "_accept"])) {
    game["dialog"]["mission_" + variantname + "_accept"] = data.var_35004c1bd1f599d7;
    game["dialog"]["mission_" + variantname + "_accept_first_person"] = data.var_fdf9ad0f5f57aece;
    game["dialog"]["mission_" + variantname + "_success"] = data.var_722663430868f18e;
    game["dialog"]["mission_" + variantname + "_fail"] = data.var_201f1e5780482f6f;
    game["dialog"]["mission_" + variantname + "_poached"] = data.var_74af3ab9b3e30843;
    game["dialog"]["mission_" + variantname + "_hunted"] = data.var_656d9951feac6e07;
    game["dialog"]["mission_" + variantname + "_hunted_team"] = data.var_81599b95f5f62096;
    game["dialog"]["mission_" + variantname + "_hunted_success"] = data.var_c7ba6aade39e1fba;
    game["dialog"]["mission_" + variantname + "_hunted_timed_out"] = data.var_66d7265d223cfcda;
    game["dialog"]["mission_" + variantname + "_hunted_fail"] = data.var_112606f36466b973;
  }
}

function activity_begin() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  function_be601bdeb9f9a4e7();

  if(self.cancelled) {
    return;
  }

  params = spawnStruct();
  params.distance = distance2d(self.var_441d26d05f86b224, self.targetplayer.origin);
  namespace_5c4d20478f7c27fb::function_7ffcc3c218aece5c(params);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  if(self.targetplayer) {
    self.targetplayer.var_5cb861c1a2f605e5[self.team] = gettime();
  }

  if(!self.cancelled) {
    activity_succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);
    function_2c06cff4e2d5980e(activity_succeeded);
  }

  function_8c03e0e2ad164b7a();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  if(!isDefined(activity_instance.cancelled)) {
    level.var_179b6c3280c0c8f8 = arrayremove(level.var_179b6c3280c0c8f8, teams::getteamdata(self.targetteam, "players"));
    function_41276a70e2083ce8();
  }
}

function function_be601bdeb9f9a4e7() {
  if(!isDefined(self.team)) {
    self.team = self.var_ca369031b554da2f.team;
  }

  self.var_2caf42ecba63b0b1 = !level.br_circle_disabled && level.br_multi_circle_enabled && level.br_multi_circle.issplit;

  switch (self.var_332f929de1894b2b.selectionmethod) {
    case #"hash_f81f6f6ee4ce49a2":
      self.targetteam = br_assassination_quest::determinetargetteam(self.var_ca369031b554da2f, self.var_2caf42ecba63b0b1, undefined, self.var_332f929de1894b2b);

      if(isDefined(self.targetteam)) {
        self.targetplayer = br_assassination_quest::determinetargetplayer(self.targetteam, self.var_ca369031b554da2f, self.var_2caf42ecba63b0b1);
      }

      if(isDefined(self.targetplayer)) {
        level.var_179b6c3280c0c8f8 = arraycombine(level.var_179b6c3280c0c8f8, teams::getteamdata(self.targetteam, "players"));
      }

      break;
    case #"hash_88e5a25c217b013a":
      self.targetteam = function_bc40a9ce9b6e1c57(self.var_ca369031b554da2f, self.var_2caf42ecba63b0b1);

      if(isDefined(self.targetteam)) {
        self.targetplayer = function_f332b156d97626f(self.targetteam, self.var_ca369031b554da2f, self.var_2caf42ecba63b0b1);
      }

      if(isDefined(self.targetplayer)) {
        level.var_179b6c3280c0c8f8 = arraycombine(level.var_179b6c3280c0c8f8, teams::getteamdata(self.targetteam, "players"));
      }

      break;
    case #"hash_cf3b79ccb49199e2":
      if(isDefined(self.targetteam)) {
        self.targetplayer = br_assassination_quest::determinetargetplayer(self.targetteam, self.var_ca369031b554da2f, self.var_2caf42ecba63b0b1);
      }

      if(isDefined(self.targetplayer)) {
        level.var_179b6c3280c0c8f8 = arraycombine(level.var_179b6c3280c0c8f8, teams::getteamdata(self.targetteam, "players"));
      }

      break;
    default:
      assertmsg("<dev string:x2b>");
      break;
  }

  if(!isDefined(self.targetplayer)) {
    self.var_ca369031b554da2f lower_message::setlowermessageomnvar("br_assassination_notargets", undefined, 5);

    if(common_item::items_isenabled()) {
      var_f67995529827f79 = common_cache::function_73fc13f2febd3a2(self.var_332f929de1894b2b.pityrewardcache);

      if(isDefined(var_f67995529827f79.spawnlistname) && isDefined(var_f67995529827f79.spawncount)) {
        var_172c0b3fd116d7df = var_f67995529827f79.spawnlistname;
        spawncount = var_f67995529827f79.spawncount;
        spawnoptions = common_item::function_65c7b093a7001815(self.var_ca369031b554da2f.origin, self.var_fe0156f1cf4e5f41.angles);
        common_item::function_38cde6a6acb68ea6(var_172c0b3fd116d7df, spawncount, spawnoptions);
      }
    }

    self.cancelled = 1;
    activity_instance_common::endactivity(self, 0);
    return;
  }

  foreach(player in function_e81b47418f8e5d47()) {
    if(player == self.var_ca369031b554da2f) {
      player thread hud_message::showsplash(self.var_332f929de1894b2b.var_8854615c68b94be9);
      continue;
    }

    player thread hud_message::showsplash(self.var_332f929de1894b2b.var_893fee996ae057c0);
  }

  if(isDefined(self.var_ca369031b554da2f)) {
    level thread br_public::brleaderdialogplayer("mission_" + self.varianttag + "_accept_first_person", self.var_ca369031b554da2f, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_e3ef2dac93f4bdcb, undefined, 1);
    level thread br_public::brleaderdialogteamexcludeplayer("mission_" + self.varianttag + "_accept", self.team, self.var_ca369031b554da2f, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_74c338def881a3c2, 1);
  } else {
    level thread br_public::brleaderdialogteam("mission_" + self.varianttag + "_accept", self.team, 1, 2, undefined, self.var_332f929de1894b2b.var_74c338def881a3c2, undefined, 1);
  }

  foreach(player in function_315692e8880af5d5()) {
    if(player == self.targetplayer) {
      if(self.var_332f929de1894b2b.var_4fc67133ff634208 != "") {
        player thread hud_message::showsplash(self.var_332f929de1894b2b.var_4fc67133ff634208);
      }

      continue;
    }

    if(self.var_332f929de1894b2b.var_7b8baa3cefff6404 != "") {
      player thread hud_message::showsplash(self.var_332f929de1894b2b.var_7b8baa3cefff6404);
    }
  }

  level thread br_public::brleaderdialogplayer("mission_" + self.varianttag + "_hunted", self.targetplayer, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_cf7393e19030a11b, undefined, 1);
  level thread br_public::brleaderdialogteamexcludeplayer("mission_" + self.varianttag + "_hunted_team", self.targetteam, self.targetplayer, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_41216185f5a650ea, 1);
  game_utility::questcircle_create("Assassination_Br");
  determinetrackingcircleposition(self.targetplayer);
  determinetrackingcirclesize();
  thread function_89de7b87ab0f8d41();
  thread function_1d87f84acac5f506();
  thread function_9097f4fee4aaa5c7();
  thread function_4c9bf3340f578b07();
  namespace_5c4d20478f7c27fb::function_3fbbc67df36be7bb(self.var_332f929de1894b2b.contracttime);
  namespace_9085ae059032a84f::updatetimer(self.var_332f929de1894b2b.contracttime, self);
  function_e5f1dfb8e79fa571();
}

function function_2c06cff4e2d5980e(succeeded) {
  if(level.gameended) {
    assertmsg("<dev string:x5f>");
    return;
  }

  function_e394423d592489fc(succeeded);
  function_edd8d20240ab42a5(succeeded);
}

function function_e394423d592489fc(succeeded) {
  if(succeeded) {
    if(!self.Poached) {
      namespace_5c4d20478f7c27fb::displaysplashtoplayers(function_e81b47418f8e5d47(), self.var_332f929de1894b2b.splashsucess);
      level thread br_public::brleaderdialogteam("mission_" + self.varianttag + "_success", self.team, 1, 2, undefined, self.var_332f929de1894b2b.var_11f87a6ededa3182, undefined, 1);
    } else {
      namespace_5c4d20478f7c27fb::displaysplashtoplayers(function_e81b47418f8e5d47(), self.var_332f929de1894b2b.splashpoached);
      level thread br_public::brleaderdialogteam("mission_" + self.varianttag + "_poached", self.team, 1, 2, undefined, self.var_332f929de1894b2b.var_327b63da4f178f57, undefined, 1);
    }

    enemyplayers = function_315692e8880af5d5();

    if(self.var_332f929de1894b2b.var_593df5eff5f3ea35 != "") {
      namespace_5c4d20478f7c27fb::displaysplashtoplayers(enemyplayers, self.var_332f929de1894b2b.var_593df5eff5f3ea35);
    }

    level thread br_public::brleaderdialogteam("mission_" + self.varianttag + "_hunted_fail", self.targetteam, 1, 2, undefined, self.var_332f929de1894b2b.var_6027a2ad6ff0d367, undefined, 1);
    return;
  }

  namespace_5c4d20478f7c27fb::displaysplashtoplayers(function_e81b47418f8e5d47(), self.var_332f929de1894b2b.splashfail);
  enemyplayers = function_315692e8880af5d5();

  if(self.var_332f929de1894b2b.var_77975e33576cf148 != "") {
    namespace_5c4d20478f7c27fb::displaysplashtoplayers(enemyplayers, self.var_332f929de1894b2b.var_77975e33576cf148);
  }

  level thread br_public::brleaderdialogteam("mission_" + self.varianttag + "_fail", self.team, 1, 2, undefined, self.var_332f929de1894b2b.var_7a0b26b908419be3, undefined, 1);
  level thread br_public::brleaderdialogteam("mission_" + self.varianttag + "_hunted_success", self.targetteam, 1, 2, undefined, self.var_332f929de1894b2b.var_49da90b3c96729fe, undefined, 1);
}

function function_edd8d20240ab42a5(succeeded) {
  if(!flags::levelflag("game_over")) {}

  if(succeeded) {
    if(self.Poached) {
      rewards = br_contract_manager::function_83f627106ef43736(self.var_332f929de1894b2b.poachedrewardgroup, self.var_ca369031b554da2f);
    } else {
      rewards = br_contract_manager::function_83f627106ef43736(self.var_332f929de1894b2b.rewardgroup, self.var_ca369031b554da2f);

      if(self.var_332f929de1894b2b.pingreward) {
        thread br_assassination_quest::function_23eba376a9862a9c(self.targetplayer.lastkilledby, self.targetplayer, self.var_332f929de1894b2b);
      }
    }
  } else {
    rewards = br_contract_manager::function_83f627106ef43736(self.var_332f929de1894b2b.avertedrewardgroup, self.targetplayer, self.targetteam);
  }

  if(succeeded) {
    self.endstate = self.Poached ? "Vanished" : "Win";
  } else if(!isDefined(self.endstate)) {
    self.endstate = "Killed";
  }

  namespace_5c4d20478f7c27fb::endcontract(succeeded, rewards, self.endstate);

  if(isDefined(self.var_19d735a171153362) && isDefined(self.var_6df3e3150f039059)) {
    self.var_6df3e3150f039059 thread[[self.var_19d735a171153362]](self, succeeded, self.endstate);
  }
}

function function_8c03e0e2ad164b7a() {}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function player_killed(params) {
  attacker = params.attacker;
  victim = params.victim;

  if(victim == self.targetplayer) {
    victim.var_5cb861c1a2f605e5[self.team] = gettime();

    if(!activity_participation::function_e7fc1202ac164928(self, attacker)) {
      self.Poached = 1;
    }

    activity_instance_common::endactivity(self, 1);
    return;
  }

  if(activity_participation::function_e7fc1202ac164928(self, victim)) {
    if(!namespace_5c4d20478f7c27fb::function_79f1eba39959ffed(self)) {
      activity_instance_common::endactivity(self, 0);
    }
  }
}

function function_775aeca7bdad470a(params) {
  player = params.player;

  if(activity_participation::function_e7fc1202ac164928(self, player)) {
    game_utility::questcircle_hidefromplayer(player);
    return;
  }

  if(player.team == self.targetteam) {
    player function_ca67d15b266a8999();
  }
}

function function_290dc228bee9385c(params) {
  player = params.player;

  if(activity_instance_common::getactivitystate(self) != "Active" && !getdvarint(@ "hash_783b1293901654d6", 0)) {
    return;
  }

  if(activity_participation::function_e7fc1202ac164928(self, player)) {
    game_utility::questcircle_showtoplayer(player);
    return;
  }

  if(player.team == self.targetteam) {
    player function_85c402ca21b97aa2(self.targetplayer, self.threat_level);
  }
}

function function_6ca2703d7c97d1d1(params) {
  self.endstate = "Time";
  activity_instance_common::endactivity(self, 0);
}

function function_54071707336fc8a4(victim, attacker) {
  if(!isDefined(attacker) || !isDefined(victim)) {
    return false;
  }

  attackerteam = attacker.team;
  var_aecc96ba19b0e317 = activity_participation::function_e8eabd79cc49540e(attacker, "BR_CONTRACT_BOUNTY");

  foreach(var_2f4dd6c2e5b887d8 in var_aecc96ba19b0e317) {
    activityinstance = level.activities.instances[var_2f4dd6c2e5b887d8.instanceid];

    if(activityinstance.targetplayer == victim) {
      return true;
    }
  }

  return false;
}

function function_bc40a9ce9b6e1c57(player, var_2caf42ecba63b0b1) {
  hunterteam = player.team;
  bestteam = undefined;
  potentialtargets = level.players;
  list1 = level.var_179b6c3280c0c8f8;
  list2 = teams::getteamdata(hunterteam, "players");
  excludedteams = arraycombineunique(list1, list2);
  search_bounds = 0;
  searchminradius = self.var_332f929de1894b2b.minsearchradius;
  var_cbbb9e520c58a2a8 = self.var_332f929de1894b2b.var_bb48e4be7d9b68b3;
  searchlimit = self.var_332f929de1894b2b.searchlimit;

  while(!isDefined(bestteam)) {
    playerlist = [];
    potentiallist = utility::get_array_of_closest(player.origin, potentialtargets, excludedteams, undefined, undefined, undefined);

    foreach(potentialtarget in potentiallist) {
      if(var_2caf42ecba63b0b1 && !br_circle_util::function_554002773c2c21f7(player.origin, potentialtarget.origin)) {
        continue;
      }

      if(!potentialtarget.var_cd87014e0137fe98 && !potentialtarget br_public::isplayerinorgoingtogulag() && player::isreallyalive(potentialtarget)) {
        playerlist[playerlist.size] = potentialtarget;
      }
    }

    if(playerlist.size == 0) {
      foreach(potentialtarget in potentiallist) {
        if(var_2caf42ecba63b0b1 && !br_circle_util::function_554002773c2c21f7(player.origin, potentialtarget.origin)) {
          continue;
        }

        if(!potentialtarget br_public::isplayerinorgoingtogulag() && player::isreallyalive(potentialtarget)) {
          playerlist[playerlist.size] = potentialtarget;
        }
      }

      if(playerlist.size == 0) {
        return;
      }
    }

    targetteams = [];

    foreach(targetplayer in playerlist) {
      targetteams[targetplayer.team] = br_quest_util::getvalidplayersinteam(targetplayer.team, level.contractmanager.defaultfilter).size;
    }

    bestteam = undefined;
    bestteamkills = -1;
    var_2cac96b092182b7c = -1;
    bestteamscore = -1;
    var_f7fd89704d030575 = -1;
    var_3bd3ee5127a97999 = undefined;

    foreach(team, teamsize in targetteams) {
      if(!isDefined(bestteam)) {
        bestteam = team;
        bestteamkills = gettargetteamkills(team);
        var_2cac96b092182b7c = function_e82828f32f2a14cf(team);
        bestteamscore = gettargetteamscore(team);
        var_f7fd89704d030575 = function_4ac9543d7a2863b8(team);
      }

      currentteamkills = gettargetteamkills(team);
      currentteamdamage = function_e82828f32f2a14cf(team);
      currentteamscore = gettargetteamscore(team);
      var_23542beff0c4034c = function_4ac9543d7a2863b8(team);

      if(currentteamkills < bestteamkills) {
        continue;
      } else if(currentteamkills > bestteamkills) {
        bestteam = team;
        bestteamkills = currentteamkills;
        var_2cac96b092182b7c = currentteamdamage;
        bestteamscore = currentteamscore;
        var_f7fd89704d030575 = var_23542beff0c4034c;
        continue;
      }

      if(currentteamdamage < var_2cac96b092182b7c) {
        continue;
      } else if(currentteamdamage > var_2cac96b092182b7c) {
        bestteam = team;
        bestteamkills = currentteamkills;
        var_2cac96b092182b7c = currentteamdamage;
        bestteamscore = currentteamscore;
        var_f7fd89704d030575 = var_23542beff0c4034c;
        continue;
      }

      if(currentteamscore < bestteamscore) {
        continue;
      } else if(currentteamscore > bestteamscore) {
        bestteam = team;
        bestteamkills = currentteamkills;
        var_2cac96b092182b7c = currentteamdamage;
        bestteamscore = currentteamscore;
        var_f7fd89704d030575 = var_23542beff0c4034c;
        continue;
      }

      if(var_23542beff0c4034c < var_f7fd89704d030575) {
        continue;
      }

      if(var_23542beff0c4034c > var_f7fd89704d030575) {
        bestteam = team;
        bestteamkills = currentteamkills;
        var_2cac96b092182b7c = currentteamdamage;
        bestteamscore = currentteamscore;
        var_f7fd89704d030575 = var_23542beff0c4034c;
        continue;
      }

      if(!isDefined(var_3bd3ee5127a97999)) {
        var_3bd3ee5127a97999 = randomintrange(1, 3);
      }

      if(var_3bd3ee5127a97999 == 1) {
        bestteam = team;
        bestteamkills = currentteamkills;
        var_2cac96b092182b7c = currentteamdamage;
        bestteamscore = currentteamscore;
        var_f7fd89704d030575 = var_23542beff0c4034c;
        var_3bd3ee5127a97999 = undefined;
        continue;
      }

      var_3bd3ee5127a97999 = undefined;
    }

    return bestteam;
  }
}

function function_f332b156d97626f(targetteam, hunter, var_2caf42ecba63b0b1) {
  var_a6c00c02e94db8ea = -1;
  bestscore = -1;
  bestdamage = -1;
  bestkills = -1;
  targetplayer = undefined;
  var_8560ccdcd576dea9 = undefined;
  var_358f271df10023ff = 0;

  foreach(teammate in teams::getteamdata(targetteam, "players")) {
    if(!teammate br_public::isplayerinorgoingtogulag() && player::isreallyalive(teammate)) {
      if(!teammate function_72f666fd14cbc49c()) {
        var_358f271df10023ff++;
      }
    }
  }

  foreach(player in teams::getteamdata(targetteam, "players")) {
    if(var_2caf42ecba63b0b1 && !br_circle_util::function_554002773c2c21f7(player.origin, hunter.origin)) {
      continue;
    }

    if(player br_public::isplayerinorgoingtogulag() || !player::isreallyalive(player)) {
      continue;
    }

    if(var_358f271df10023ff > 0 && player function_72f666fd14cbc49c()) {
      continue;
    }

    if(!isDefined(targetplayer)) {
      targetplayer = player;
      var_a6c00c02e94db8ea = player currency::get_currency_amount("cash");
      bestscore = player.score;
      bestdamage = player.extrascore3;
      bestkills = player.kills;
    }

    if(player.kills > bestkills) {
      targetplayer = player;
      continue;
    }

    if(player.extrascore3 > bestdamage) {
      targetplayer = player;
      continue;
    }

    if(player.score > bestscore) {
      targetplayer = player;
      continue;
    }

    if(player currency::get_currency_amount("cash") > var_a6c00c02e94db8ea) {
      targetplayer = player;
      continue;
    }

    if(!isDefined(var_8560ccdcd576dea9)) {
      var_8560ccdcd576dea9 = randomintrange(1, 3);
    }

    if(var_8560ccdcd576dea9 == 1) {
      targetplayer = player;
      var_8560ccdcd576dea9 = undefined;
      continue;
    }

    var_8560ccdcd576dea9 = undefined;
  }

  assert(isDefined(targetplayer));

  foreach(player in teams::getteamdata(targetteam, "players")) {
    player.var_cd87014e0137fe98 = 1;
  }

  return targetplayer;
}

function gettargetteamkills(targetteam) {
  targetteamkills = 0;

  foreach(targetplayer in level.teamdata[targetteam]["players"]) {
    targetteamkills += targetplayer.kills;
  }

  return targetteamkills;
}

function gettargetteamscore(targetteam) {
  targetteamscore = 0;

  foreach(targetplayer in level.teamdata[targetteam]["players"]) {
    targetteamscore += targetplayer.score;
  }

  return targetteamscore;
}

function function_e82828f32f2a14cf(targetteam) {
  var_e51fd20ee42a7f6b = 0;

  foreach(targetplayer in level.teamdata[targetteam]["players"]) {
    var_e51fd20ee42a7f6b += targetplayer.extrascore3;
  }

  return var_e51fd20ee42a7f6b;
}

function function_4ac9543d7a2863b8(targetteam) {
  var_3d4e35dca090e644 = 0;

  foreach(targetplayer in level.teamdata[targetteam]["players"]) {
    var_6355b03aa74e720b = targetplayer currency::get_currency_amount("cash");

    if(!isDefined(var_6355b03aa74e720b)) {
      plunder = 0;
      var_3d4e35dca090e644 += plunder;
      continue;
    }

    var_3d4e35dca090e644 += var_6355b03aa74e720b;
  }

  return var_3d4e35dca090e644;
}

function function_72f666fd14cbc49c(var_fae14c6e8eb49130) {
  if(var_fae14c6e8eb49130.var_343aa7caf2fec1a3 == 0) {
    return false;
  }

  return istrue(self.var_8946ce0ae9eb0955);
}

function determinetrackingcircleposition(targetplayer) {
  self.var_622ce15ad843d0c8 = targetplayer.origin;
  search_location = (targetplayer.origin[0], targetplayer.origin[1], self.var_332f929de1894b2b.var_5955ab4680412425);

  if(!br_public::function_379fb7b09f4ef13e()) {
    search_location += math::random_vector_2d() * randomfloatrange(self.var_332f929de1894b2b.circlerangemin, self.var_332f929de1894b2b.circlerangemax);
  }

  game_utility::questcircle_move(search_location);
}

function determinetrackingcirclesize() {
  var_beebb530012ad0bb = self.threat_level ?? -1;

  if(br_public::function_379fb7b09f4ef13e()) {
    game_utility::function_d46d8731ed9d281(level.lootleadermarksize);
    self.threat_level = 2;
    function_9db1f5842978a32a(var_beebb530012ad0bb);
    return;
  }

  var_118a3444f7925a7f = function_c71712c8f5fe5acc([self.team]);
  var_ef50830a32323e2 = function_e93b6d9bda2355d8(self.targetteam);

  if(var_ef50830a32323e2.size > 1) {
    var_c42d54a81a80a4e8 = function_c71712c8f5fe5acc(var_ef50830a32323e2);
  } else {
    var_c42d54a81a80a4e8 = var_118a3444f7925a7f;
  }

  if(level.gametype == "bongo") {
    distancetotarget = function_8bf5fc2c811d4c6e(var_ef50830a32323e2);

    if(distancetotarget <= self.var_332f929de1894b2b.var_ab5ff59e33caef13) {
      self.threat_level = 4;
    } else if(distancetotarget <= self.var_332f929de1894b2b.var_ab5ffa9e33cafa12) {
      self.threat_level = 3;
    } else if(distancetotarget <= self.var_332f929de1894b2b.var_ab5ffb9e33cafc45) {
      self.threat_level = 2;
    } else if(distancetotarget <= self.var_332f929de1894b2b.var_ab5ff89e33caf5ac) {
      self.threat_level = 1;
    } else {
      self.threat_level = 0;
    }
  } else {
    switch (var_c42d54a81a80a4e8) {
      case 0:
        self.threat_level = 2;
        break;
      case 1:
        self.threat_level = 1;
        break;
      case 2:
        self.threat_level = 0;
        break;
      default:
        break;
    }
  }

  function_9db1f5842978a32a(var_beebb530012ad0bb);

  switch (var_118a3444f7925a7f) {
    case 0:
      game_utility::function_d46d8731ed9d281(self.var_332f929de1894b2b.var_2d361e591980c9ed);
      break;
    case 1:
      game_utility::function_d46d8731ed9d281(self.var_332f929de1894b2b.var_5955ab4680412425);
      break;
    case 2:
      game_utility::function_d46d8731ed9d281(self.var_332f929de1894b2b.var_120d0e4c404bb3e9);
      break;
  }
}

function function_9db1f5842978a32a(var_beebb530012ad0bb) {
  if(var_beebb530012ad0bb < 0 || self.threat_level == var_beebb530012ad0bb || !isDefined(self.targetteam)) {
    return;
  }

  soundalias = "uin_wz2_bounty_threat_down";

  if(self.threat_level > var_beebb530012ad0bb) {
    soundalias = "uin_wz2_bounty_threat_up";
  }

  foreach(player in level.teamdata[self.targetteam]["alivePlayers"]) {
    if(!isDefined(player) || player br_public::isplayerinorgoingtogulag()) {
      continue;
    }

    player playsoundtoplayer(soundalias, player);
  }
}

function function_d23d643f29b17249(activity_instance) {
  self.aq_hudenabled = 1;
  activity_instance game_utility::questcircle_showtoplayer(self);
}

function function_1156fafae10204ee(activity_instance) {
  self.aq_hudenabled = 0;
  br_contract_manager::uiobjectivehide();
  activity_instance game_utility::questcircle_hidefromplayer(self);
}

function function_5d75b7850e103e0e(targetteam) {
  foreach(player in teams::getteamdata(self.targetteam, "players")) {
    player br_contract_manager::function_173bf8dac654a1e1(self.targetplayer, self.threat_level);
  }
}

function function_85c402ca21b97aa2(targetplayer, threatlevel) {
  self.aq_targethudenabled = 1;
  br_contract_manager::function_173bf8dac654a1e1(targetplayer, threatlevel);
}

function function_ca67d15b266a8999() {
  self.aq_targethudenabled = 0;
  self setclientomnvar("ui_br_assassination_target", 0);
}

function function_e5f1dfb8e79fa571() {
  foreach(player in teams::getteamdata(self.team, "players")) {
    player function_d23d643f29b17249(self);
  }

  foreach(player in function_d7d4f7004916305()) {
    if(level.gametype == "bongo" || getprojectname() == "REW") {
      player namespace_9085ae059032a84f::function_63ba9cba37249190(self.targetplayer getentitynumber(), self);
      continue;
    }

    player br_contract_manager::uiobjectivesetparameter(self.targetplayer getentitynumber());
  }

  foreach(player in function_ff4a3eabfee809e7()) {
    player function_85c402ca21b97aa2(self.targetplayer, self.threat_level);
    player setclientomnvar("ui_br_assassination_target_timer", self.missiontime);
    player setclientomnvar("ui_br_assassination_target_timer_progress_bar", self.totaltime * 1000);
  }
}

function function_41276a70e2083ce8() {
  foreach(player in teams::getteamdata(self.team, "players")) {
    player function_1156fafae10204ee(self);
  }

  var_ef50830a32323e2 = function_e93b6d9bda2355d8(self.targetteam);

  if(var_ef50830a32323e2.size <= 1) {
    foreach(player in teams::getteamdata(self.targetteam, "players")) {
      player function_ca67d15b266a8999();
    }
  }

  game_utility::questcircle_delete();
}

function private function_e81b47418f8e5d47() {
  if(self.var_332f929de1894b2b.var_d8afb0382ebbfee9 == "None") {
    return [];
  }

  if(self.var_332f929de1894b2b.var_d8afb0382ebbfee9 == "PickupPlayerOnly" && self.var_ca369031b554da2f) {
    return [self.var_ca369031b554da2f];
  }

  return teams::getteamdata(self.team, "players");
}

function private function_315692e8880af5d5() {
  if(self.var_332f929de1894b2b.var_6aa6f0ca5fe1d93b == "None") {
    return [];
  }

  if(self.var_332f929de1894b2b.var_6aa6f0ca5fe1d93b == "TargetPlayerOnly" && self.targetplayer) {
    return [self.targetplayer];
  }

  return teams::getteamdata(self.targetteam, "players");
}

function private function_d7d4f7004916305() {
  if(self.var_332f929de1894b2b.var_e0adf56423969483 == "PickupPlayerOnly" && self.var_ca369031b554da2f) {
    return [self.var_ca369031b554da2f];
  }

  return teams::getteamdata(self.team, "players");
}

function private function_ff4a3eabfee809e7() {
  if(self.var_332f929de1894b2b.var_a340ec75037b0aa1 == "TargetPlayerOnly" && self.targetplayer) {
    return [self.targetplayer];
  }

  return teams::getteamdata(self.targetteam, "players");
}

function function_e93b6d9bda2355d8(targetteam) {
  if(br_publicevents::ispubliceventoftypeactive(%"bountyroyale")) {
    if(isDefined(level.var_fdca07a6f0bda1df) && isDefined(level.var_fdca07a6f0bda1df.var_ed5d663c78f22b15)) {
      var_57ee2d1096b1e3de = level.var_fdca07a6f0bda1df.var_ed5d663c78f22b15[targetteam];

      if(isDefined(var_57ee2d1096b1e3de) && isDefined(var_57ee2d1096b1e3de.var_6ff8379e9568d24f)) {
        return var_57ee2d1096b1e3de.var_6ff8379e9568d24f;
      }
    }
  }

  return [self.team];
}

function function_8bf5fc2c811d4c6e(var_ef50830a32323e2) {
  hunterplayers = [];

  foreach(team in var_ef50830a32323e2) {
    foreach(player in teams::getteamdata(team, "players")) {
      if(!player br_public::isplayerinorgoingtogulag() && player::isreallyalive(player)) {
        hunterplayers[hunterplayers.size] = player;
      }
    }
  }

  if(hunterplayers.size == 0) {
    return 2147483647;
  }

  closestdist = undefined;

  foreach(player in hunterplayers) {
    dist = distance2d(player.origin, self.targetplayer.origin);

    if(!isDefined(closestdist) || dist < closestdist) {
      closestdist = dist;
    }
  }

  return closestdist;
}

function function_c71712c8f5fe5acc(var_ef50830a32323e2) {
  closestdist = function_8bf5fc2c811d4c6e(var_ef50830a32323e2);
  return function_5ffc150243fe9719(closestdist);
}

function function_5ffc150243fe9719(dist) {
  if(dist > self.var_332f929de1894b2b.var_9045e77431206ed2) {
    return 2;
  }

  if(dist > self.var_332f929de1894b2b.var_c661aaa2338138ba) {
    return 1;
  }

  return 0;
}

function function_6a015dc94c111927(hunterteam, targetteam, var_19d735a171153362, var_6df3e3150f039059) {
  activitystate = activity_instance_common::getactivitystate(self);

  if(activitystate != "Idle") {
    return false;
  }

  self.var_332f929de1894b2b.selectionmethod = "ScriptOverride";
  self.team = hunterteam;
  self.hunterteam = hunterteam;
  self.targetteam = targetteam;
  self.var_19d735a171153362 = var_19d735a171153362;
  self.var_6df3e3150f039059 = var_6df3e3150f039059;
  hunterplayers = teams::getteamdata(hunterteam, "alivePlayers");
  activity_participation::function_fb0ec90aaf6d4c61(self, hunterplayers);
  return true;
}

function function_1d87f84acac5f506() {
  self endon(#"instance_destroyed");
  level waittill(#"game_ended");
  waitframe();
  activity_instance_common::endactivity(self, 0);
}

function function_89de7b87ab0f8d41() {
  self endon(#"instance_destroyed");
  level endon(#"game_ended");

  while(true) {
    determinetrackingcircleposition(self.targetplayer);
    determinetrackingcirclesize();
    function_5d75b7850e103e0e(self.targetteam);
    wait self.var_332f929de1894b2b.var_f3294a70aa4f0b9f;
  }
}

function function_9097f4fee4aaa5c7() {
  activity = self;
  activity endon(#"instance_destroyed");
  level endon(#"game_ended");
  activity.targetplayer waittill(#"disconnect");
  activity_instance_common::endactivity(self, 1);
}

function function_4c9bf3340f578b07() {
  activity = self;
  activity endon(#"instance_destroyed");
  level endon(#"game_ended");

  while(true) {
    var_88b519152b97f56a = undefined;
    playerlist = activity_instance_common::function_4225efca86f0dea9(activity);

    foreach(player in playerlist) {
      if(!isDefined(var_88b519152b97f56a)) {
        var_88b519152b97f56a = player;
      }
    }

    if(!var_88b519152b97f56a) {
      break;
    }

    var_88b519152b97f56a waittill(#"disconnect");
  }

  activity_instance_common::endactivity(self, 0);
}