/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58b4700241e5cea2.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_4f9ce8d249a99f4a;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using script_60cd1c57e94be8d7;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\ai_behavior;
#using scripts\mp\equipment;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;

#namespace namespace_4f259bbcb32691fa;

function private autoexec __init__system__() {
  system::register(#"hash_ab6110d479d832c7", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_HUNT_SQUAD", &function_ccd531ef29344a76);
}

function function_ccd531ef29344a76() {
  activity_common::function_944074f3079c1d4e("REV_OB_HUNT_SQUAD", 0, &function_c8385dbd0831432c);
  activity_common::function_944074f3079c1d4e("REV_OB_HUNT_SQUAD", 1, &function_8a6509f71838ad6c);
  activity_common::function_944074f3079c1d4e("REV_OB_HUNT_SQUAD", 2, &function_8c0c185d004101bd);
  activity_common::function_944074f3079c1d4e("REV_OB_HUNT_SQUAD", 3, &function_8884072ca5f58463);
  activity_common::function_944074f3079c1d4e("REV_OB_HUNT_SQUAD", 4, &function_1306012c3b2aff86);
  activity_common::function_944074f3079c1d4e("REV_OB_HUNT_SQUAD", 5, &function_c8f446591d6b9c0b);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_53998edc182313ce, "REV_OB_HUNT_SQUAD");
  level.var_38c264b1a4626619 = throttle::throttle_initialize("ob_hunt_squad_spawn", 10, level.framedurationseconds);
}

function function_c8385dbd0831432c() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  logstring("HUNT SQUAD ACTIVITY IS ACTIVATED");
  self.difficulty_region = function_6df649bfde4cbef8();
  thread function_b6cb9e106e349c1e();
}

function function_8a6509f71838ad6c() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_1a119998172aa8a0 = 0;
  hunterdef = self.var_91c91f4a631c481d.hunterdef;
  victim = self.var_e09fb868f1eaf438[0];
  radiusmin = self.var_91c91f4a631c481d.var_1ca58a63d88f0d47;
  radiusmax = self.var_91c91f4a631c481d.var_1cc97863d8b76069;

  foreach(def in hunterdef) {
    radiusmin = min(radiusmin, def.var_1b5180042e5cfe2d ?? radiusmin);
    radiusmax = min(radiusmax, def.var_1b2e6a042e368613 ?? radiusmax);
  }

  assert(radiusmin < radiusmax);
  playerlist = level.players;
  playerlist = arrayremove(playerlist, self.var_e09fb868f1eaf438);
  self.var_dcfc1eadd1e86272 = undefined;
  namespace_3192fb6d0258167::function_cb4750c84882dd07("hunt_squad_started", playerlist);
  namespace_3192fb6d0258167::function_cb4750c84882dd07("hunt_squad_started_warn_targeted", self.var_e09fb868f1eaf438);
  namespace_3192fb6d0258167::function_cb4750c84882dd07("wcahuntbrief", self.playerparticipants);
  level thread function_45d1f879fcf29f59(self);
  thread function_29357ecfb245d347();
  thread function_f67111613ec2690a(victim);
  thread function_710f0a9a49728d51();
  thread function_5cbb75887a45e42c();
  thread function_f34c19c78edf7a4e();
}

function function_8c0c185d004101bd() {
  function_c9720a9f4c135332();
}

function function_8884072ca5f58463() {}

function init() {
  level endon(#"game_ended");

  if(!getdvarint(@ "hash_14ee10b0999c1267", 1)) {
    return;
  }

  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  level.var_4b2393962da9d19c = {
    #var_97bec25a190e1e14: [], #var_9e9a016aa4ca19be: 0, #var_87449c973343263: 0, #var_4f375b9455cb841: 0, #enabled: 0, #var_90afe28c5dc51d7: 0, #var_fa06a5ae63b9b375: % "hash_1068e56cdddad891", #var_784e036b356329cd: getdvarint(@ "hash_9d7e3ea1b00412fe", 15), #var_315868abc72ccc5: getdvarint(@ "hash_feac0d047bb7ac18", 1), #var_8aa6be9e14ba0614: [], #var_e3af1c9ba0bdba05: [], #var_cc0e4315eede2fec: []
  };
  level callback::add(#"player_death", &function_9b68cee1bb4b2727);

  if(!function_94795680491a2202()) {
    return;
  }

  level.var_4b2393962da9d19c.var_90afe28c5dc51d7 = function_dcb76b068a4df653();
  level.var_4b2393962da9d19c.enabled = level.var_4b2393962da9d19c.var_90afe28c5dc51d7;

  function_f3de6cf0e9472371();
}

function private function_9b68cee1bb4b2727(deathdata) {
  if(!level.var_4b2393962da9d19c || !level.var_4b2393962da9d19c.enabled) {
    return;
  }

  attacker = deathdata.attacker;
  victim = self;
  function_349fc9ab5337db6d(victim);

  if(!attacker || !isPlayer(attacker)) {
    return;
  }

  if(attacker == victim || attacker.team == victim.team) {
    return;
  }

  function_449d40709b5f1a8c(attacker, 1);
}

function private function_449d40709b5f1a8c(player, amount) {
  if(!player || !isalive(player)) {
    return;
  }

  squadid = player.sessionsquadid;

  if(!isDefined(squadid)) {
    return;
  }

  playerentnum = player getentitynumber();

  if(!isDefined(playerentnum)) {
    return;
  }

  if(!isDefined(level.var_4b2393962da9d19c.var_8aa6be9e14ba0614[playerentnum])) {
    level.var_4b2393962da9d19c.var_8aa6be9e14ba0614[playerentnum] = 0;
  }

  level.var_4b2393962da9d19c.var_8aa6be9e14ba0614[playerentnum] += amount;
  level.var_4b2393962da9d19c.var_e3af1c9ba0bdba05[squadid] = function_a250cf03c3270063(squadid);
  threshold = getdvarint(@ "hash_9d7e3ea1b00412fe", level.var_4b2393962da9d19c.var_784e036b356329cd);

  if(level.var_4b2393962da9d19c.var_e3af1c9ba0bdba05[squadid] >= threshold) {
    function_476f45f7fd597c2c(player);
  }
}

function private function_349fc9ab5337db6d(player) {
  if(!level.var_4b2393962da9d19c || !player) {
    return;
  }

  squadid = player.sessionsquadid;

  if(!isDefined(squadid)) {
    return;
  }

  playerentnum = player getentitynumber();

  if(!isDefined(playerentnum)) {
    return;
  }

  level.var_4b2393962da9d19c.var_8aa6be9e14ba0614[playerentnum] = 0;
  level.var_4b2393962da9d19c.var_e3af1c9ba0bdba05[squadid] = function_a250cf03c3270063(squadid);
}

function private function_a250cf03c3270063(squadid) {
  if(!level.var_4b2393962da9d19c || !isDefined(squadid)) {
    return 0;
  }

  totalkills = 0;

  foreach(squadplayer in level.players) {
    if(!squadplayer || squadplayer.sessionsquadid != squadid) {
      continue;
    }

    playerentnum = squadplayer getentitynumber();

    if(isDefined(playerentnum)) {
      totalkills += level.var_4b2393962da9d19c.var_8aa6be9e14ba0614[playerentnum] ?? 0;
    }
  }

  return totalkills;
}

function private function_476f45f7fd597c2c(player) {
  if(!level.var_4b2393962da9d19c || !level.var_4b2393962da9d19c.enabled) {
    return;
  }

  maxactivations = getdvarint(@ "hash_8f0a9040a050cdee", 1);

  if(level.var_4b2393962da9d19c.var_4f375b9455cb841 >= maxactivations) {
    return;
  }

  cooldownms = getdvarint(@ "hash_d79bb4bb1609b76a", 0) * 1000;

  if(cooldownms > 0 && gettime() - level.var_4b2393962da9d19c.var_87449c973343263 < cooldownms) {
    return;
  }

  if(!function_94795680491a2202() || !function_dcb76b068a4df653()) {
    return;
  }

  level.var_4b2393962da9d19c.var_4f375b9455cb841++;
  level.var_4b2393962da9d19c.var_87449c973343263 = gettime();
  var_5a4bbdc885dd9960 = getdvarint(@ "hash_66b5917081a49322", 0);

  if(var_5a4bbdc885dd9960) {
    function_14664e86c2ccaed8();
    return;
  }

  function_76eaea4f9323c791(player);
}

function private function_76eaea4f9323c791(player) {
  function_e2e87588a9c4ae91();
  squadid = player.sessionsquadid;

  if(!isDefined(squadid)) {
    return;
  }

  squadmembers = teams::getteamdata(player.team, "players");

  if(!squadmembers || squadmembers.size == 0) {
    return;
  }

  function_dfeb231670f5e38f(player, squadmembers, squadid);
}

function private function_14664e86c2ccaed8() {
  function_e2e87588a9c4ae91();
  var_6836fa21fa1928c5 = [];

  foreach(squadplayer in level.players) {
    if(!squadplayer || !isalive(squadplayer)) {
      continue;
    }

    squadid = squadplayer.sessionsquadid;

    if(!isDefined(squadid) || arraycontains(var_6836fa21fa1928c5, squadid)) {
      continue;
    }

    var_6836fa21fa1928c5[var_6836fa21fa1928c5.size] = squadid;
    squadmembers = teams::getteamdata(squadplayer.team, "players");

    if(!squadmembers || squadmembers.size == 0) {
      continue;
    }

    var_a5ae0953ba7f1a6c = function_dfeb231670f5e38f(squadplayer, squadmembers, squadid);

    if(var_a5ae0953ba7f1a6c) {
      var_a5ae0953ba7f1a6c.var_11a14228182789d9 = var_6836fa21fa1928c5.size - 1;
      var_a5ae0953ba7f1a6c.var_2c126b1b3e586644 = 1;
      var_a5ae0953ba7f1a6c.var_1d22156872d2253a = #"hash_d56302a7e3aff112";
    }
  }
}

function private function_dfeb231670f5e38f(player, squadmembers, squadid) {
  var_a5ae0953ba7f1a6c = activity_instance_common::function_9b387cb1af0d5b4b("hmh_hunt_squad");

  if(!var_a5ae0953ba7f1a6c) {
    return;
  }

  var_a5ae0953ba7f1a6c.team = player.team;
  var_a5ae0953ba7f1a6c.var_c6f1846203a25427 = player;
  var_a5ae0953ba7f1a6c.var_e09fb868f1eaf438 = squadmembers;
  var_a5ae0953ba7f1a6c.var_9f001652cfede319 = squadid;
  var_a5ae0953ba7f1a6c.var_1c5ec68ab5e06141 = level.var_4b2393962da9d19c.var_9e9a016aa4ca19be;
  level.var_4b2393962da9d19c.var_9e9a016aa4ca19be++;
  activity_participation::function_fb0ec90aaf6d4c61(var_a5ae0953ba7f1a6c, squadmembers);
  level.var_4b2393962da9d19c.var_cc0e4315eede2fec[level.var_4b2393962da9d19c.var_cc0e4315eede2fec.size] = var_a5ae0953ba7f1a6c;
  var_a5ae0953ba7f1a6c thread function_6dc083a725d1f8ea(squadid);
  return var_a5ae0953ba7f1a6c;
}

function private function_6dc083a725d1f8ea(squadid) {
  utility::waittill_any("activity_failed", "activity_succeeded", "activity_ended", "instance_destroyed");

  if(level.var_4b2393962da9d19c) {
    level.var_4b2393962da9d19c.var_cc0e4315eede2fec = arrayremove(level.var_4b2393962da9d19c.var_cc0e4315eede2fec, self);
    level.var_4b2393962da9d19c.var_e3af1c9ba0bdba05[squadid] = 0;

    if(isDefined(self.var_1c5ec68ab5e06141)) {
      level.var_4b2393962da9d19c.var_97bec25a190e1e14[self.var_1c5ec68ab5e06141] = undefined;
    }
  }
}

function private function_8b4b7d22f1a86d65(squadid) {
  foreach(instance in level.var_4b2393962da9d19c.var_cc0e4315eede2fec) {
    if(instance && instance.var_9f001652cfede319 == squadid) {
      return true;
    }
  }

  return false;
}

function private function_e2e87588a9c4ae91() {
  var_b325b71fe7dbe842 = [];

  foreach(instance in level.var_4b2393962da9d19c.var_cc0e4315eede2fec) {
    if(instance) {
      var_440345b9568b8886 = activity_instance_common::getactivitystate(instance);

      if(var_440345b9568b8886 != "Ended" && var_440345b9568b8886 != "Cleanup") {
        var_b325b71fe7dbe842[var_b325b71fe7dbe842.size] = instance;
      }
    }
  }

  level.var_4b2393962da9d19c.var_cc0e4315eede2fec = var_b325b71fe7dbe842;
}

function private function_94795680491a2202() {
  if(!isDefined(level.activities.types["REV_OB_HUNT_SQUAD"])) {
    activity_common::registeractivitytype("REV_OB_HUNT_SQUAD", &function_ccd531ef29344a76);
  }

  if(isDefined(level.activities.types["REV_OB_HUNT_SQUAD"])) {
    var_a7b237b60a134ca0 = activity_common::getactivityfunction("REV_OB_HUNT_SQUAD", 0);

    if(var_a7b237b60a134ca0 != &function_c8385dbd0831432c) {
      function_ccd531ef29344a76();
    }
  }

  return isDefined(level.activities.types["REV_OB_HUNT_SQUAD"]) && activity_common::getactivityfunction("REV_OB_HUNT_SQUAD", 0) == &function_c8385dbd0831432c;
}

function private function_dcb76b068a4df653() {
  if(level.var_4b2393962da9d19c.var_90afe28c5dc51d7) {
    return 1;
  }

  if(isDefined(level.activities.definitions["hmh_hunt_squad"])) {
    level.var_4b2393962da9d19c.var_90afe28c5dc51d7 = 1;
    return 1;
  }

  bundlename = level.var_4b2393962da9d19c.var_fa06a5ae63b9b375;

  if(!isxhashasset(bundlename)) {
    bundlename = "activityDefinition:" + bundlename;
  }

  var_c50731bb02d7f496 = getscriptbundle(bundlename);

  if(!var_c50731bb02d7f496) {
    return 0;
  }

  namespace_9085ae059032a84f::function_74af1ab4059e3c06(level.var_4b2393962da9d19c.var_fa06a5ae63b9b375, "hmh_hunt_squad");
  level.var_4b2393962da9d19c.var_90afe28c5dc51d7 = isDefined(level.activities.definitions["hmh_hunt_squad"]);
  return level.var_4b2393962da9d19c.var_90afe28c5dc51d7;
}

function private function_45d1f879fcf29f59(activityinstance) {
  var_a783306f063afafb = getdvarfloat(@ "hash_381ccfc11dad5358", 15000);
  centerpoint = activity_instance_common::function_776ee11e7acc64a5(activityinstance);

  if(!isDefined(centerpoint)) {
    return;
  }

  foreach(player in level.players) {
    if(utility::function_92fc197c20834b39(player, centerpoint, var_a783306f063afafb)) {
      if(arraycontains(activityinstance.playerparticipants, player)) {
        player thread hud_message::showsplash("hmh_hunt_squad_begin");
        continue;
      }

      player thread hud_message::showsplash("hmh_hunt_squad_started");
    }
  }
}

function function_1306012c3b2aff86() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(isDefined(self.var_28d071dfdeaca0cc)) {
    return self.var_28d071dfdeaca0cc;
  }

  if(self.var_e09fb868f1eaf438 && self.var_e09fb868f1eaf438.size > 0 && self.var_e09fb868f1eaf438[0]) {
    return self.var_e09fb868f1eaf438[0].origin;
  }
}

function function_c8f446591d6b9c0b(relevantinfostruct) {
  player = self.playerparticipants[0];
  var_ed2431ff5fd3b5d8 = player.origin + anglesToForward(player.angles) * 60;
  var_ed2431ff5fd3b5d8 = getclosestpointonnavmesh(var_ed2431ff5fd3b5d8);
  var_ed2431ff5fd3b5d8 = utility::drop_to_ground(var_ed2431ff5fd3b5d8);
  return {
    #angles: (0, 0, 0), #origin: var_ed2431ff5fd3b5d8
  };
}

function function_53998edc182313ce(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  namespace_9085ae059032a84f::function_f23bdcfc447427ae(undefined, 0, 1);
}

function private function_6df649bfde4cbef8() {
  switch (self.varianttag) {
    case #"hash_dd4f312323622680":
      return "difficulty_normal";
    case #"hash_c1bdd93a79fa145":
      return "difficulty_hard";
    case #"hash_e4fb02047562e71f":
      return "difficulty_darkaether";
    default:
      break;
  }

  return "difficulty5";
}

function private function_b6cb9e106e349c1e() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_983496ed0e255b87");

  while(!isDefined(self.var_c6f1846203a25427) || !self.var_e09fb868f1eaf438 || self.var_e09fb868f1eaf438.size == 0) {
    wait 0.5;
  }

  player = self.var_c6f1846203a25427;
  thread function_4fcea5d5529a90a1();
  self waittill(#"hash_dc93e7c7dc0aa3b2");

  if(!self.playerparticipants || self.playerparticipants.size == 0) {
    activity_participation::function_bc67362dace4370c(self, player);
  }

  activity_instance_common::function_46135a69bddfec2c(self);
}

function private function_4fcea5d5529a90a1() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    wait 0.5;
    var_b5c90541b5c69991 = function_4fd2df065f9534dc();

    if(var_b5c90541b5c69991) {
      wait 10;
      var_b5c90541b5c69991 = function_4fd2df065f9534dc();

      if(var_b5c90541b5c69991) {
        self notify(#"hash_dc93e7c7dc0aa3b2");
        return;
      }
    }

    if(!var_b5c90541b5c69991) {
      self notify(#"hash_983496ed0e255b87");
      activity_instance_common::function_9aeeabe50fc9cc3e(self);
      return;
    }
  }
}

function private function_4fd2df065f9534dc() {
  foreach(player in self.var_e09fb868f1eaf438) {
    if(player && function_ba2ea4419e7dab95(player)) {
      return true;
    }
  }

  return false;
}

function private on_ai_spawn(requestid, activityinstance, agent, data) {
  agent.difficulty = activityinstance.difficulty_region;
  function_b66e941d33f91758(agent.origin);

  if(isDefined(agent getscriptablepartstate("active_camo_fx", 0))) {
    agent setscriptablepartstate("active_camo_fx", "on", 0);
    agent thread function_718e2c7c44b4d325();
  } else {
    agent hide();
    agent thread function_e353264103650d50();
  }

  var_9bc0385277ad41da = getdvarint(@ "hash_4aabdf8009e909fd", 0);

  if(var_9bc0385277ad41da) {
    agent.maxhealth = var_9bc0385277ad41da;
    agent.health = var_9bc0385277ad41da;
    agent.currenthealth = var_9bc0385277ad41da;
  }
}

function private function_a61a461ccfa9d1bb() {
  if(self.hunters.size > 0) {
    foreach(hunter in self.hunters) {
      if(hunter.unittype == "juggernaut" && hunter.subclass != "ob_specialist") {
        if(hunter.subclass == "juggerbot") {
          hunter.var_e94a0381e288005e = undefined;
        }

        hunter kill();
      }
    }
  }
}

function private function_ca8d0c48f716d11a() {
  namespace_3192fb6d0258167::function_cb4750c84882dd07("wcahuntsuccess", self.playerparticipants);
  namespace_9085ae059032a84f::updateprogress(1, self);
  activity_instance_common::endactivity(self, 1);

  if(isDefined(self.team)) {
    if(getdvarint(@ "hash_7cdc5807e35bcda2", 0)) {
      level thread gamelogic_mp::endgame(self.team, game["end_reason"]["Warzone Victory"], game["end_reason"]["Warzone Victory"]);
    }
  }
}

function private function_710f0a9a49728d51() {
  self notify(#"hash_a5e3d123072c7e3a");
  self endon(#"hash_a5e3d123072c7e3a");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread function_f0236642e81742a6();
  self waittill(#"all_enemies_killed");
  self.var_1a119998172aa8a0 = 1;
  self.var_dcfc1eadd1e86272 = #"all_enemies_killed";
  function_ca8d0c48f716d11a();
}

function private function_29357ecfb245d347() {
  self endon(#"instance_destroyed");
  self waittill(#"activity_succeeded");

  if(self.var_dcfc1eadd1e86272 == #"all_enemies_killed") {
    namespace_3192fb6d0258167::function_cb4750c84882dd07("all_enemies_killed_success", self.playerparticipants);
    return;
  }

  namespace_3192fb6d0258167::function_cb4750c84882dd07("hunt_squad_timer_elapsed_success", self.playerparticipants);
}

function private function_f0236642e81742a6() {
  self notify(#"hash_91463f5e7bc5179d");
  self endon(#"hash_91463f5e7bc5179d");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self waittill(#"hunter_spawned");
  self waittill(#"hash_38a920518e5eecbd");

  while(true) {
    if(self.hunters.size <= 0) {
      wait 1;
      self notify(#"all_enemies_killed");
      break;
    }

    waitframe();
  }
}

function private function_5cbb75887a45e42c() {
  self notify(#"hash_be07d2fcfa56920e");
  self endon(#"hash_be07d2fcfa56920e");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    var_5f5c5a0192d0043e = 0;

    foreach(player in self.var_e09fb868f1eaf438) {
      if(!function_e21c3192ded4d927(player)) {
        var_5f5c5a0192d0043e = 1;
        break;
      }
    }

    if(!var_5f5c5a0192d0043e) {
      self.var_1a119998172aa8a0 = 1;
      namespace_3192fb6d0258167::function_cb4750c84882dd07("hunt_squad_failure", self.playerparticipants);
      activity_instance_common::endactivity(self, 0);
      return;
    }

    waitframe();
  }
}

function private function_f67111613ec2690a(victim) {
  self notify(#"hash_9acebb0117576d5c");
  self endon(#"hash_9acebb0117576d5c");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_c4f995ee51dd96c9 = victim.origin;
  var_350a490a9d62d678 = 50;
  encounterbundle = self.var_91c91f4a631c481d.encounterbundle ?? % "hash_47af487e84de9ac9";

  if(level.var_4b2393962da9d19c && isDefined(self.var_1c5ec68ab5e06141)) {
    level.var_4b2393962da9d19c.var_97bec25a190e1e14[self.var_1c5ec68ab5e06141] = var_c4f995ee51dd96c9;
  }

  self.var_28d071dfdeaca0cc = var_c4f995ee51dd96c9;
  var_54751450da1ab486 = getdvarfloat(@ "hash_81d75b1af5ddf8be", 15000);
  var_5bf94ec94f2df74 = function_865c291d093a4931(var_c4f995ee51dd96c9, var_350a490a9d62d678, var_54751450da1ab486);
  function_b556d7e2a5acc3c9(encounterbundle, var_5bf94ec94f2df74, var_54751450da1ab486, 1);
  function_31b57acf80ab192d();
}

function private function_b556d7e2a5acc3c9(encounterbundle, var_baf209ff7a0a9961, encounterradius, var_44a74779ca7c1494 = 1) {
  self.var_5fd4f33182929db7 = 0;
  requestid = namespace_76de21d55cf80789::function_eb8506829193f5eb(encounterbundle, var_baf209ff7a0a9961, encounterradius, 1, 0, 1, 0);
  namespace_76de21d55cf80789::function_52d1342183200a8f(requestid, &on_ai_spawn, self);
  function_64ac8c4e752f4dca(requestid, 0);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(requestid, &function_31c7dda921228aff, self);
  utility::waittill_any_timeout(5, "hunter_spawned");

  if(self.var_5fd4f33182929db7 > 0) {
    while(true) {
      var_7b8c2ae0fabf99b6 = self.var_5fd4f33182929db7;
      wait 5;

      if(self.var_5fd4f33182929db7 == var_7b8c2ae0fabf99b6) {
        break;
      }
    }
  }

  if(var_44a74779ca7c1494) {
    self notify(#"hash_38a920518e5eecbd");
    namespace_3192fb6d0258167::function_cb4750c84882dd07("wcahuntclose", self.playerparticipants);
  }
}

function private function_b66e941d33f91758(var_baf209ff7a0a9961) {
  smokegrenadeweapon = equipment_mp::getweaponfromequipmentref("equip_smoke");

  if(smokegrenadeweapon) {
    smokegrenadeent = magicgrenademanual(smokegrenadeweapon.basename, var_baf209ff7a0a9961, (0, 0, -10), 0);
    thread utility::delaythread(0.05, &utility::play_sound_in_space, "smoke_grenade_expl_trans", smokegrenadeent.origin);
    wait 2;
  }
}

function private function_38d7212c3c6334cc(request_id, userdata, agent, data) {
  activity_instance = userdata;
  agent.activity_instance = activity_instance;
  agent.var_4f8a92ebabf37ee = 0;

  if(!isDefined(activity_instance) || activity_instance.state != "Active") {
    assertmsg("<dev string:x24>" + agent.origin);
    agent kill();
    return;
  }

  if(!isDefined(activity_instance.hunters)) {
    activity_instance.hunters = [];
  }

  activity_instance.hunters[activity_instance.hunters.size] = agent;
  agent callback::add(#"on_ai_damaged", &function_94b0d803de348edd);
  agent callback::add(#"on_ai_killed", &function_4ba9cac82361a653);
  agent.var_789b7a49ee864fec = activity_instance namespace_d7fa4530141146a5::function_de87bf7072515cd3(activity_instance.var_91c91f4a631c481d.objectivemarker, 0, 0);
  objidpoolmanager::update_objective_onentity(agent.var_789b7a49ee864fec, agent);
  objidpoolmanager::objective_playermask_showtoall(agent.var_789b7a49ee864fec);
  var_f9ce32f1b817de18 = activity_instance function_8506bf6a5657e32d(agent);
  agent.var_9f2ea1a062933d97 = var_f9ce32f1b817de18.rushradius ?? 256;
  agent.var_1b5180042e5cfe2d = var_f9ce32f1b817de18.var_1b5180042e5cfe2d ?? activity_instance.var_91c91f4a631c481d.var_1ca58a63d88f0d47;
  agent.var_1b2e6a042e368613 = var_f9ce32f1b817de18.var_1b2e6a042e368613 ?? activity_instance.var_91c91f4a631c481d.var_1cc97863d8b76069;
  agent thread function_73fd1a2043f78caf(agent.var_9f2ea1a062933d97);
  agent thread function_cecfe95d3331d881(activity_instance.var_91c91f4a631c481d.huntercooldown);
}

function function_31c7dda921228aff(requestid, userdata) {
  activity_instance = userdata;

  if(!isDefined(activity_instance) || activity_instance.state != "Active") {
    logstring("[Hunt Squad] hunter squad spawned but activity is not in active state!");
  }

  data = function_9b649316adcccbaa(requestid);

  foreach(agent in data.ai) {
    if(isalive(agent)) {
      function_38d7212c3c6334cc(requestid, userdata, agent, undefined);
    }
  }

  if(!isDefined(activity_instance.var_5fd4f33182929db7)) {
    activity_instance.var_5fd4f33182929db7 = 0;
  }

  activity_instance.var_5fd4f33182929db7++;
  activity_instance notify(#"hunter_spawned");
}

function private function_31b57acf80ab192d() {
  encounterradius = getdvarfloat(@ "hash_81d75b1af5ddf8be", 15000);
  var_baf209ff7a0a9961 = function_865c291d093a4931(self.var_e09fb868f1eaf438[0].origin, 0, encounterradius);
  requestid = namespace_76de21d55cf80789::function_eb8506829193f5eb(%"hash_bed5dd3624c373b", var_baf209ff7a0a9961, encounterradius, 1, 0, 1, 0);
  namespace_76de21d55cf80789::function_d33de057e760c97b(requestid, &function_ea14171d40ef2811, {
    #activityinstance: self
  });
}

function private function_ea14171d40ef2811(requestid, userdata) {
  activityinstance = userdata.activityinstance;

  if(!activityinstance) {
    return 1;
  }

  return activityinstance.var_1a119998172aa8a0;
}

function private function_8506bf6a5657e32d(agent) {
  hunterdef = self.var_91c91f4a631c481d.hunterdef;

  foreach(def in hunterdef) {
    if(def.aisubclass == getxhashasset(agent.subclass)) {
      return def;
    }
  }
}

function private function_94b0d803de348edd(params) {
  attacker = params.eattacker;

  if(self.activity_instance && self.activity_instance.state == "Active" && attacker && isPlayer(attacker)) {
    if(!self.var_827963e03bcde4f2) {
      self.var_827963e03bcde4f2 = attacker;
    }

    if(self.var_535d5f86a8d4761b != attacker) {
      self.var_535d5f86a8d4761b = attacker;
    }
  }
}

function private function_4ba9cac82361a653(params) {
  activity_instance = self.activity_instance;

  if(activity_instance && activity_instance.state == "Active") {
    activity_instance.hunters = arrayremove(activity_instance.hunters, self);
    activity_instance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_789b7a49ee864fec);
    self.var_789b7a49ee864fec = undefined;
  }
}

function private function_73fd1a2043f78caf(rushradius) {
  self endon(#"death");

  while(true) {
    wait 0.5;
    activityinstance = self.activity_instance;

    if(!activityinstance || activityinstance.state != "Active") {
      break;
    }

    var_c0ecbe656d191aa2 = !self.var_827963e03bcde4f2 || !function_ba2ea4419e7dab95(self.var_827963e03bcde4f2);

    if(var_c0ecbe656d191aa2) {
      self.var_827963e03bcde4f2 = activityinstance function_d8d8b0d55f488e99(self);
    }

    if(self.var_827963e03bcde4f2) {
      self getenemyinfo(self.var_827963e03bcde4f2);
      goalpos = getclosestpointonnavmesh(self.var_827963e03bcde4f2.origin);
      disttoenemysquared = distancesquared(goalpos, self.origin);
      var_3db98cf41c81d71 = disttoenemysquared < squared(activityinstance.var_91c91f4a631c481d.hunterradius) && disttoenemysquared > squared(rushradius);

      if(!var_3db98cf41c81d71) {
        self notify(#"hash_7078c4bdb4d4c709");
        continue;
      }

      if(issubstr(self.agent_type, "jugg")) {
        self.goalradius = int(rushradius);
        self.script_goalradius = rushradius;
        self setgoalpos(goalpos);
      } else {
        self notify(#"hash_7078c4bdb4d4c709");
        thread ai_behavior::function_ec43a817c7bf1915(self, goalpos, rushradius);
      }

      if(getdvarint(@ "hash_8a5c774d1873a7a7", 0)) {
        debugstar(goalpos, (1, 1, 0), 20, "<dev string:x6e>", 1);
        line(self.origin, goalpos, (1, 1, 0), 1, 0, 20);
      }
    }
  }
}

function private function_cecfe95d3331d881(huntercooldown) {
  self endon(#"death");

  while(true) {
    waitframe();

    if(!self.var_827963e03bcde4f2 || !self.var_535d5f86a8d4761b || !function_ba2ea4419e7dab95(self.var_535d5f86a8d4761b)) {
      continue;
    }

    if(self.var_827963e03bcde4f2 != self.var_535d5f86a8d4761b) {
      self.var_827963e03bcde4f2 = self.var_535d5f86a8d4761b;
    }

    wait huntercooldown;
  }
}

function private function_d8d8b0d55f488e99(agent = undefined) {
  activity_instance = self;
  candidates = [];

  foreach(player in activity_instance.playerparticipants) {
    if(function_ba2ea4419e7dab95(player, agent)) {
      candidates[candidates.size] = player;
    }
  }

  if(candidates.size <= 0) {
    return;
  }

  randindex = randomintrange(0, candidates.size);
  return candidates[randindex];
}

function private function_bb69fec2e24e6348(origin, radiusmin, radiusmax, direction = undefined, minangle = 0, maxangle = 360) {
  var_a9615f29e3fe34de = randomfloatrange(minangle, maxangle);
  radius = sqrt(randomfloatrange(squared(radiusmin), squared(radiusmax)));

  if(!isDefined(direction)) {
    new_origin = origin + (cos(var_a9615f29e3fe34de) * radius, sin(var_a9615f29e3fe34de) * radius, 0);
  } else {
    new_origin = origin + rotatevector(direction, (0, var_a9615f29e3fe34de, 0)) * radius;
  }

  new_origin = utility::drop_to_ground(new_origin);
  return getclosestpointonnavmesh(new_origin);
}

function private function_ba2ea4419e7dab95(player, agent = undefined) {
  if(agent) {
    if(distancesquared(player.origin, agent.origin) > squared(self.var_91c91f4a631c481d.hunterradius)) {
      return false;
    }
  }

  return !player::isinlaststand(player) && !function_e21c3192ded4d927(player);
}

function private function_e21c3192ded4d927(player) {
  return !player::isreallyalive(player) && !player::isinlaststand(player);
}

function private function_1903b0608eefee96(point, var_e7caec50a01b138a) {
  activity_instance = self;

  if(getdvarint(@ "hash_9a90b66d9c0505d2", 1)) {
    foreach(player in activity_instance.playerparticipants) {
      if(function_ba2ea4419e7dab95(player) && utility::ispointinsidecircle(player.origin, point, var_e7caec50a01b138a)) {
        if(getdvarint(@ "hash_8a5c774d1873a7a7", 0)) {
          debugstar(point, (1, 0, 0), 2000, "<dev string:x8c>", 1);
          line(player.origin, point, (1, 0, 0), 1, 0, 2000);
        }

        return false;
      }
    }

    if(hastacgraph()) {
      var_a82f0cfa39301f09 = findclosesttacpoint(point);

      if(isDefined(var_a82f0cfa39301f09)) {
        foreach(player in activity_instance.playerparticipants) {
          var_ad9442398039a42d = findclosesttacpoint(player.origin);

          if(isDefined(var_ad9442398039a42d) && function_ba2ea4419e7dab95(player) && tacpointsvisible(var_a82f0cfa39301f09, var_ad9442398039a42d)) {
            if(getdvarint(@ "hash_8a5c774d1873a7a7", 0)) {
              debugstar(point, (1, 0, 0), 2000, "<dev string:xa9>", 1);
              debugstar(var_a82f0cfa39301f09.origin, (1, 0.75, 0.75), 2000, "<dev string:xc1>", 1);
              debugstar(var_ad9442398039a42d.origin, (1, 0.75, 0.75), 2000, "<dev string:xe0>", 1);
              line(var_a82f0cfa39301f09.origin, point, (1, 0, 0), 1, 0, 2000);
              line(var_a82f0cfa39301f09.origin, var_ad9442398039a42d.origin, (1, 0.75, 0.75), 1, 0, 2000);
            }

            return false;
          }
        }
      }
    }
  }

  return true;
}

function private function_865c291d093a4931(origin, radiusmin, radiusmax, direction = undefined, minangle = 0, maxangle = 360) {
  if(!origin) {
    return;
  }

  point = undefined;

  for(count = 0; count < 100; count++) {
    point = function_bb69fec2e24e6348(origin, radiusmin, radiusmax, direction, minangle, maxangle);

    if(function_1903b0608eefee96(point, radiusmin)) {
      return point;
    }

    throttle::throttle_wait_in_queue(level.var_38c264b1a4626619, self);
  }

  return point;
}

function private function_718e2c7c44b4d325() {
  self endon(#"death");
  self endon(#"hash_aef2850002486b60");
  wait getdvarfloat(@ "hash_934bad2d9cc21a83", 5);

  if(isDefined(self getscriptablepartstate("active_camo_fx", 0))) {
    self setscriptablepartstate("active_camo_fx", "deactivate", 0);
  }
}

function private function_e353264103650d50() {
  self endon(#"death");
  self endon(#"hash_aef2850002486b60");
  wait getdvarfloat(@ "hash_934bad2d9cc21a83", 5);
  self show();
}

function private function_f34c19c78edf7a4e() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level waittill(#"game_ended");
  self.var_1a119998172aa8a0 = 1;
  activity_instance_common::function_9aeeabe50fc9cc3e(self);
}

function private function_c9720a9f4c135332() {
  if(!isDefined(self.hunters)) {
    self.hunters = [];
  }

  foreach(hunter in self.hunters) {
    if(isalive(hunter)) {
      hunter kill();
    }
  }

  self.hunters = [];
}

function private function_f3de6cf0e9472371() {
  devgui::function_9082edeb5db93280("<dev string:x106>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x118>", "<dev string:x128>", &function_41eacb6bf141d0d5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x147>", "<dev string:x159>", &function_649e856f13dc38f5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x17a>", "<dev string:x191>", &function_6b14b015521f66f8);
  devgui::function_eaac4ba4b3caf621("<dev string:x1b2>", @ "hash_66b5917081a49322");
  devgui::function_581b7f2e243b8ae4("<dev string:x1c4>", "<dev string:x1d1>");
  devgui::function_581b7f2e243b8ae4("<dev string:x1f1>", "<dev string:x201>");
  devgui::function_581b7f2e243b8ae4("<dev string:x224>", "<dev string:x23c>");
  devgui::function_eaac4ba4b3caf621("<dev string:x263>", @ "hash_ecd0a713c561ab63");
  devgui::function_eaac4ba4b3caf621("<dev string:x274>", @ "hash_1c44f8109f1cb85f");
  devgui::function_581b7f2e243b8ae4("<dev string:x283>", "<dev string:x297>");
  devgui::function_581b7f2e243b8ae4("<dev string:x2be>", "<dev string:x2cf>");
  devgui::function_581b7f2e243b8ae4("<dev string:x2f3>", "<dev string:x30f>");
  devgui::function_581b7f2e243b8ae4("<dev string:x33e>", "<dev string:x350>");
  devgui::function_77df7fe7dd273e10();
}

function private function_8bc28961b9c5ef30() {
  foreach(player in level.players) {
    if(player && !isbot(player) && isalive(player)) {
      return player;
    }
  }

  return;
}

function private function_41eacb6bf141d0d5() {
  if(!level.var_4b2393962da9d19c) {
    return;
  }

  if(!function_94795680491a2202() || !function_dcb76b068a4df653()) {
    return;
  }

  player = function_8bc28961b9c5ef30();

  if(!player) {
    return;
  }

  squadid = player.sessionsquadid;
  squadmembers = teams::getteamdata(player.team, "<dev string:x371>");

  if(!squadmembers || squadmembers.size == 0) {
    squadmembers = [player];
  }

  var_a5ae0953ba7f1a6c = function_dfeb231670f5e38f(player, squadmembers, squadid);

  if(var_a5ae0953ba7f1a6c) {
    var_a5ae0953ba7f1a6c.var_11a14228182789d9 = 0;
    var_a5ae0953ba7f1a6c.var_2c126b1b3e586644 = 1;
    var_a5ae0953ba7f1a6c.var_1d22156872d2253a = #"hash_d56302a7e3aff112";
  }
}

function private function_649e856f13dc38f5() {
  player = function_8bc28961b9c5ef30();

  if(player) {
    function_476f45f7fd597c2c(player);
  }
}

function private function_6b14b015521f66f8() {
  if(!level.var_4b2393962da9d19c) {
    return;
  }

  level.var_4b2393962da9d19c.var_4f375b9455cb841 = 0;
  level.var_4b2393962da9d19c.var_87449c973343263 = 0;
}

# /