/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31bb97fe8a0b59fa.gsc
**********************************************/

#using script_14d76aa023628152;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1d595888aac12e52;
#using script_2a9058c1321cd25d;
#using script_3ab6e780a7cbd499;
#using script_42e5e0757bb06731;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ob\systems\ob_laststand.gsc;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using script_60cd1c57e94be8d7;
#using script_6e05fdc2c6f5fa06;
#using scripts\mp\ob\systems\ob_humans.gsc;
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
#using scripts\mp\objidpoolmanager;

#namespace namespace_f2445af474d9dcf6;

function private autoexec __init__system__() {
  system::register(#"hash_df72decf9e94ec0d", #"activity_common", &function_538033a540e63c70, undefined);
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
  self.vtolsetting = self.var_91c91f4a631c481d.vtolsetting;
  self.var_a858ff7a5814244f = 0;
  self.var_e13ea20d2b31d303 = namespace_cf9a4f547edbca10::function_879241d6eca278b();

  debug_init();

  logstring("HUNT SQUAD ACTIVITY IS ACTIVATED");
  setdvarifuninitialized(@ "hash_eb2a2a342d1233d1", self.var_91c91f4a631c481d.countdownsec);
  self.var_65df0799ff7d4a25 = [];
  self.var_c3f53e0e8f45dd31 = getdvarint(@ "hash_25c8b76d3259140c", self.var_91c91f4a631c481d.var_c71fd8307e3dea01);
  self.var_e0b295b2457dd6e1 = self.var_91c91f4a631c481d.var_a3338d17f7d2d638;
  self.var_76b2d47b9a08fb27 = self.var_91c91f4a631c481d.var_7651654968b9036;
  self.var_4555610f800bc20b = ["marshall", "karma"];
  self.difficulty_region = function_6df649bfde4cbef8();
  thread function_b6cb9e106e349c1e();
}

function function_8a6509f71838ad6c() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.ShouldShutdownFloodFill = 0;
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
  thread namespace_3192fb6d0258167::function_cb4750c84882dd07("hunt_squad_warn_others", playerlist);
  thread namespace_3192fb6d0258167::function_cb4750c84882dd07("hunt_squad_started_warn_targeted", self.var_e09fb868f1eaf438);
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcahuntbrief");

  if(self.vtolsetting.hasvtol) {
    function_fea60f3b1ce187df(victim);
  }

  thread function_da2adbc03bf402a0(victim);
  thread function_710f0a9a49728d51();
  thread function_5cbb75887a45e42c();
  thread function_9ce13e62fd1ad962();

  if(self.var_56205fc45af46c07) {
    self.var_56205fc45af46c07 vehicle_turnengineon();
    thread function_35f3dd5468f91472();
  }
}

function function_8c0c185d004101bd() {}

function function_8884072ca5f58463() {}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x2f>" + self.varianttag, "<dev string:x43>" + self.id, &function_708c64b3e2844664);
  devgui::function_77df7fe7dd273e10();
}

function function_708c64b3e2844664(args) {
  player = level.players[0];
  clientnum = int(getDvar(@ "hash_13d8008e8edc58d5", "<dev string:x5f>"));

  if(clientnum != -1) {
    client = utility::function_3bc2c606a1c39e2f(clientnum);

    if(isPlayer(client)) {
      player = client;
    }
  }

  activityid = args[0];

  if(activityid) {
    activity = level.activities.instances[int(activityid)];
    squadid = namespace_1eb976e9755c4bbe::function_efe4bf81ea75da31(player);
    squadmembers = player squad_utility::getsquadmembers();
    level.var_fd592aaf1a089f49[squadid] = activity.var_c3f53e0e8f45dd31;
    var_80d42672bf886089 = [];
    var_80d42672bf886089[var_80d42672bf886089.size] = 0;
    var_80d42672bf886089[var_80d42672bf886089.size] = 6;
    var_80d42672bf886089[var_80d42672bf886089.size] = 9;
    var_80d42672bf886089[var_80d42672bf886089.size] = 15;
    var_80d42672bf886089[var_80d42672bf886089.size] = 18;
    var_80d42672bf886089[var_80d42672bf886089.size] = 23;
    var_80d42672bf886089[var_80d42672bf886089.size] = 26;
    var_80d42672bf886089[var_80d42672bf886089.size] = 30;
    var_80d42672bf886089[var_80d42672bf886089.size] = 35;
    var_80d42672bf886089[var_80d42672bf886089.size] = 40;
    var_80d42672bf886089[var_80d42672bf886089.size] = 45;
    var_80d42672bf886089[var_80d42672bf886089.size] = 48;
    var_80d42672bf886089[var_80d42672bf886089.size] = 60;
    var_e0c9f6545db6e13c = 0;

    for(index = 0; index < var_80d42672bf886089.size; index++) {
      if(var_80d42672bf886089[index] > activity.var_76b2d47b9a08fb27) {
        break;
      }

      var_e0c9f6545db6e13c = index;
    }

    setDvar(@ "hash_242a3260d860611e", var_e0c9f6545db6e13c + 1);
    activity function_30470064a09e196(level.var_fd592aaf1a089f49[squadid], squadid, squadmembers);
    activity.var_e09fb868f1eaf438 = squadmembers;
    activity notify(#"hash_6555353d6aea4", player);
  }
}

function function_1306012c3b2aff86() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  centerpoint = undefined;

  if(self.var_56205fc45af46c07) {
    centerpoint = self.var_56205fc45af46c07.origin;
  }

  return centerpoint;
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
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, 0, 1);

  if(self.var_23dd9fb5b02599b) {
    var_5dddf6704215654b = self.var_23dd9fb5b02599b + self.var_91c91f4a631c481d.countdownsec * 1000 - gettime();
    var_d420016e9301b97e = int(max(0, var_5dddf6704215654b)) * 0.001;
    namespace_9085ae059032a84f::updatetimer(var_d420016e9301b97e, self);
  }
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

function private function_35fb8ed572de424c(squad) {
  var_8d6a97f6d7d72f3f = 0;

  foreach(player in squad) {
    var_61049c84782d521b = player utility::callsharedfunc(#"hash_a10db0602f417877", #"hash_20f154cc7ce486fe");
    var_8d6a97f6d7d72f3f = max(var_61049c84782d521b, var_8d6a97f6d7d72f3f);
  }

  return var_8d6a97f6d7d72f3f;
}

function private function_b6cb9e106e349c1e() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_983496ed0e255b87");
  thread function_e2163e12ce29a2a8();
  self waittill(#"hash_6555353d6aea4", player);
  thread function_4fcea5d5529a90a1();
  self waittill(#"hash_dc93e7c7dc0aa3b2");
  activity_participation::function_bc67362dace4370c(self, player);
  activity_instance_common::function_46135a69bddfec2c(self);
}

function private function_4fcea5d5529a90a1() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    wait 0.5;
    [var_fe0a76be9631d013, var_f97c589d0431298b] = function_4fd2df065f9534dc();
    var_b5c90541b5c69991 = var_fe0a76be9631d013 && !var_f97c589d0431298b;

    if(var_b5c90541b5c69991) {
      wait 10;
      [var_fe0a76be9631d013, var_f97c589d0431298b] = function_4fd2df065f9534dc();
      var_b5c90541b5c69991 = var_fe0a76be9631d013 && !var_f97c589d0431298b;

      if(var_b5c90541b5c69991) {
        self notify(#"hash_dc93e7c7dc0aa3b2");
        return;
      }
    }

    if(!var_fe0a76be9631d013) {
      self notify(#"hash_983496ed0e255b87");
      self.var_e09fb868f1eaf438 = undefined;
      wait 0.5;
      thread function_b6cb9e106e349c1e();
      return;
    }
  }
}

function private function_4fd2df065f9534dc() {
  var_fe0a76be9631d013 = 0;

  foreach(player in self.var_e09fb868f1eaf438) {
    if(player && function_ba2ea4419e7dab95(player)) {
      var_fe0a76be9631d013 = 1;

      if(player.activities.var_8c40c952c3b561f4.size > 0) {
        return [1, 1];
      }
    }
  }

  return [var_fe0a76be9631d013, 0];
}

function private function_e2163e12ce29a2a8() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_6555353d6aea4");

  while(true) {
    var_74014831d161e50f = [];

    foreach(player in level.players) {
      waitframe();
      squadid = namespace_1eb976e9755c4bbe::function_efe4bf81ea75da31(player);

      if(var_74014831d161e50f[squadid]) {
        continue;
      }

      var_74014831d161e50f[squadid] = 1;
      squadmembers = player squad_utility::getsquadmembers();
      var_4ac3d076fb76b3ba = namespace_1eb976e9755c4bbe::function_6fe744fe888bdd93(squadid);
      var_cb6ea7b0f3465697 = function_35fb8ed572de424c(squadmembers);
      var_1785cfbf3e6054f7 = var_cb6ea7b0f3465697 >= self.var_e0b295b2457dd6e1 && var_cb6ea7b0f3465697 <= self.var_76b2d47b9a08fb27;

      if(var_4ac3d076fb76b3ba && var_1785cfbf3e6054f7) {
        function_30470064a09e196(var_4ac3d076fb76b3ba, squadid, squadmembers);

        if(var_4ac3d076fb76b3ba >= self.var_c3f53e0e8f45dd31) {
          self.var_e09fb868f1eaf438 = squadmembers;
          self notify(#"hash_6555353d6aea4", player);
          return;
        }
      }
    }

    wait 0.5;
  }
}

function private on_ai_spawn(requestid, activityinstance, agent, data) {
  agent namespace_6280c51a6036a58a::function_5bc0e59d126a6295(activityinstance.difficulty_region);

  var_9bc0385277ad41da = getdvarint(@ "hash_4aabdf8009e909fd", 0);

  if(var_9bc0385277ad41da) {
    agent.maxhealth = var_9bc0385277ad41da;
    agent.health = var_9bc0385277ad41da;
    agent.currenthealth = var_9bc0385277ad41da;
  }
}

function private function_30470064a09e196(var_10c1726b32f12f2a, squadid, squad) {
  if(self.var_65df0799ff7d4a25[squadid]) {
    return;
  }

  var_de133a9220fa385f = float(var_10c1726b32f12f2a) >= float(self.var_c3f53e0e8f45dd31 * 75) / 100;

  if(var_de133a9220fa385f) {
    thread namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcahuntactivate", squad);
    self.var_65df0799ff7d4a25[squadid] = 1;
  }
}

function private function_2d197403a3a53925() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"all_enemies_killed");
  countdown = getdvarint(@ "hash_eb2a2a342d1233d1", self.var_91c91f4a631c481d.countdownsec);
  namespace_9085ae059032a84f::updatetimer(countdown, self);
  self.var_23dd9fb5b02599b = gettime();
  thread function_f414decaa3005e42(countdown);
  wait countdown;
  self notify(#"hash_98f3dfb5d80c9158");
  self.ShouldShutdownFloodFill = 1;
  function_252f38a16aef19cd();
  function_a61a461ccfa9d1bb();
  namespace_3192fb6d0258167::function_cb4750c84882dd07("hunt_squad_timer_elapsed_success", self.playerparticipants);
  self.var_472e700fbdb23d61 = #"timer_elapsed";
  function_ca8d0c48f716d11a();
}

function private function_252f38a16aef19cd() {
  var_56205fc45af46c07 = self.var_56205fc45af46c07;

  if(var_56205fc45af46c07) {
    var_56205fc45af46c07 thread[[self.var_e13ea20d2b31d303.flyaway]]();
    self.var_56205fc45af46c07 = undefined;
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

function private function_f414decaa3005e42(var_ae5a7f7555a8b90e) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_b9c59d1d34568392 = activity_instance.var_91c91f4a631c481d.broadcastlist;

  foreach(broadcast in var_b9c59d1d34568392) {
    countdown = broadcast.countdownsec;

    if(countdown < var_ae5a7f7555a8b90e) {
      time_to_wait = var_ae5a7f7555a8b90e - countdown;
      wait time_to_wait;
      var_ae5a7f7555a8b90e = countdown;
      activity_instance namespace_3192fb6d0258167::function_cb4750c84882dd07(broadcast.activationname, activity_instance.playerparticipants);
    }
  }
}

function private function_56049680fd6e2da7() {
  self notify(#"hash_90d7af00003e54d6");
  self endon(#"hash_90d7af00003e54d6");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(self.var_56205fc45af46c07 && self.vtolsetting.hasvtol && self.vtolsetting.var_66fc7df58a2b1da) {
    self.var_56205fc45af46c07 waittill(#"explode");
    self.var_56205fc45af46c07 playSound("evt_hunt_squad_vtol_explo_lr");
    self.var_40ab349d103e9438 = self.var_56205fc45af46c07.origin;
    self.var_56205fc45af46c07 = undefined;
    namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcahuntbossintro");
    playsoundatpos(self.var_40ab349d103e9438, "evt_hunt_squad_juggerbot_airdrop_start_spawn");
  }

  thread function_f0236642e81742a6();
  self waittill(#"all_enemies_killed");
  namespace_3192fb6d0258167::function_cb4750c84882dd07("all_enemies_killed_success", self.playerparticipants);
  self.var_472e700fbdb23d61 = #"all_enemies_killed";
  function_ca8d0c48f716d11a();
}

function private function_ca8d0c48f716d11a() {
  namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcahuntsuccess");
  namespace_9085ae059032a84f::updateprogress(1, self);
  activity_instance_common::endactivity(self, 1);
}

function private function_710f0a9a49728d51() {
  self notify(#"hash_3d3902cf9077ff6f");
  self endon(#"hash_3d3902cf9077ff6f");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread function_56049680fd6e2da7();
  thread function_2d197403a3a53925();
}

function private function_f0236642e81742a6() {
  self notify(#"hash_e565e70541dbd375");
  self endon(#"hash_e565e70541dbd375");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_98f3dfb5d80c9158");
  encounterradius = self.var_91c91f4a631c481d.encounterradius;

  if(self.vtolsetting.hasvtol && self.vtolsetting.var_66fc7df58a2b1da) {
    self.var_609eeb79eeabfe6e = 1;
    function_b556d7e2a5acc3c9(%"hash_40deeb8ba15076fb", self.var_40ab349d103e9438, encounterradius);
  }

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
  self notify(#"hash_af1e8a34c4219789");
  self endon(#"hash_af1e8a34c4219789");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    var_5f5c5a0192d0043e = 0;

    foreach(player in self.var_e09fb868f1eaf438) {
      if(!is_eliminated(player)) {
        var_5f5c5a0192d0043e = 1;
        break;
      }
    }

    if(!var_5f5c5a0192d0043e || function_90c797f7000ce71()) {
      function_252f38a16aef19cd();
      self.ShouldShutdownFloodFill = 1;
      activity_instance_common::endactivity(self, 0);
      return;
    }

    waitframe();
  }
}

function private function_90c797f7000ce71() {
  foreach(player in self.var_e09fb868f1eaf438) {
    if(!arraycontains(level.var_6ccf11392270179e, player)) {
      return false;
    }
  }

  return true;
}

function private function_da2adbc03bf402a0(victim) {
  self notify(#"hash_c9969fb089ae21db");
  self endon(#"hash_c9969fb089ae21db");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_56205fc45af46c07 = self.var_56205fc45af46c07;

  while(var_56205fc45af46c07 && !var_56205fc45af46c07.var_e10299c8e99eca51) {
    waitframe();
  }

  wait 2;
  var_c4f995ee51dd96c9 = var_56205fc45af46c07 ? var_56205fc45af46c07.origin : victim.origin;
  var_350a490a9d62d678 = var_56205fc45af46c07 ? 0 : 50;
  encounterradius = self.var_91c91f4a631c481d.encounterradius;
  var_baf209ff7a0a9961 = function_865c291d093a4931(var_c4f995ee51dd96c9, var_350a490a9d62d678, encounterradius);
  encounterbundle = self.var_91c91f4a631c481d.encounterbundle ?? % "hash_47af487e84de9ac9";
  function_b556d7e2a5acc3c9(encounterbundle, var_baf209ff7a0a9961, encounterradius);
  function_31b57acf80ab192d();

  if(var_56205fc45af46c07 && self.vtolsetting.hasvtol && !self.vtolsetting.var_66fc7df58a2b1da) {
    function_252f38a16aef19cd();
  }
}

function private function_b556d7e2a5acc3c9(encounterbundle, var_baf209ff7a0a9961, encounterradius) {
  function_b66e941d33f91758(var_baf209ff7a0a9961);
  requestid = namespace_76de21d55cf80789::function_eb8506829193f5eb(encounterbundle, var_baf209ff7a0a9961, encounterradius, 1, 0, 1, 0);
  namespace_76de21d55cf80789::function_52d1342183200a8f(requestid, &on_ai_spawn, self);
  function_64ac8c4e752f4dca(requestid, 0);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(requestid, &function_31c7dda921228aff, self);
  utility::waittill_any_timeout(5, "hunter_spawned");

  if(!self.var_609eeb79eeabfe6e) {
    namespace_e81a4357e5094976::function_639b0047db8aec67(self, "wcahuntclose");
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
    assertmsg("<dev string:x62>" + agent.origin);
    agent kill();
    return;
  }

  activity_instance.var_a858ff7a5814244f++;

  if(!isDefined(activity_instance.hunters)) {
    activity_instance.hunters = [];
  }

  activity_instance.hunters[activity_instance.hunters.size] = agent;

  if(agent.subclass == "juggerbot") {
    agent.var_e94a0381e288005e = #"hash_a107c5f937a8876e";
  }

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

  activity_instance notify(#"hunter_spawned");
}

function private function_31b57acf80ab192d() {
  var_56205fc45af46c07 = self.var_56205fc45af46c07;

  if(var_56205fc45af46c07) {
    var_baf209ff7a0a9961 = function_865c291d093a4931(var_56205fc45af46c07.origin, 0, 1500);
    function_b66e941d33f91758(var_baf209ff7a0a9961);
    requestid = namespace_76de21d55cf80789::function_eb8506829193f5eb(%"hash_56a3634ad8cf1b1b", var_baf209ff7a0a9961, 1500, 1, 0, 1, 0);
    namespace_76de21d55cf80789::function_d33de057e760c97b(requestid, &function_ea14171d40ef2811, {
      #activityinstance: self
    });
  }
}

function private function_ea14171d40ef2811(requestid, userdata) {
  activityinstance = userdata.activityinstance;

  if(!activityinstance || !activityinstance.var_56205fc45af46c07) {
    return 1;
  }

  return activityinstance.ShouldShutdownFloodFill;
}

function private function_fea60f3b1ce187df(victim) {
  var_1d847054e3aef4b0 = {
    #var_606f01dce2492f65: 1, #var_cec48ccf7bfb7369: 1, #var_41a7be88cbd991f0: 1, #var_76d248a3f9ee1e4f: 1, #isattacking: 0, #var_24954f14e27b448d: 1, #maxhealth: self.vtolsetting.vtolmaxhealth, #target: victim, #var_6434572d2f2dc708: % "hash_4e256d4bbec9a232"};
  self.var_a5c8c5e9fdcc15be = victim;
  self.var_56205fc45af46c07 = self[[self.var_e13ea20d2b31d303.spawn]](var_1d847054e3aef4b0);
  self.var_56205fc45af46c07.var_686755f198087bb0 = self.vtolsetting.var_af299ff1c873d0e7;
  self.var_56205fc45af46c07 namespace_cf9a4f547edbca10::function_495220db898177a0(self.var_56205fc45af46c07.var_686755f198087bb0);
  self.var_56205fc45af46c07 vehicleshowonminimap(0);
  self.var_56205fc45af46c07 vehicle_allowplayerstandon(0);
  self.var_56205fc45af46c07 thread[[self.var_e13ea20d2b31d303.var_2f436ee6869ef2b2]](victim, 1, undefined, 0);
  var_69d5f874185e2a53 = function_43b5ed5a14a56573(#"hash_44b3eaaef88d4051", %"hovercard:hovercard_sat_ob_activity_hunt_squad");
  objidpoolmanager::function_1a27e9b999215f16(self.var_56205fc45af46c07.var_e6d4a363bea28c56, var_69d5f874185e2a53);
  thread function_3aae6ff88980b58d(self.var_56205fc45af46c07);
}

function private function_3aae6ff88980b58d(var_56205fc45af46c07) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_56205fc45af46c07 endon(#"death");
  var_56205fc45af46c07 endon(#"flyaway");

  while(true) {
    wait 60;

    if(self.var_185680fbcb662a49) {
      break;
    }

    namespace_3192fb6d0258167::function_cb4750c84882dd07("wcahuntvtolpilot");
  }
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
    activity_instance.var_a858ff7a5814244f--;
    activity_instance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_789b7a49ee864fec);
    self.var_789b7a49ee864fec = undefined;
    var_9f98ad111c422428 = activity_instance.vtolsetting.hasvtol && activity_instance.vtolsetting.var_66fc7df58a2b1da;

    if(var_9f98ad111c422428 && !activity_instance.var_609eeb79eeabfe6e && activity_instance.var_a858ff7a5814244f == 0) {
      activity_instance.var_185680fbcb662a49 = 1;
      namespace_e81a4357e5094976::function_639b0047db8aec67(self.activity_instance, "wcahuntvtol");

      if(!activity_instance.var_4f9845cbd433929f) {
        activity_instance thread function_13b212b1ff2e051c();
      }
    }
  }
}

function private function_9ce13e62fd1ad962() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_56205fc45af46c07 = self.var_56205fc45af46c07;

  while(true) {
    foreach(agent in self.hunters) {
      mindistancesq = 3.40282e+38;

      if(isalive(agent)) {
        foreach(player in self.var_e09fb868f1eaf438) {
          if(!is_eliminated(player)) {
            mindistancesq = min(mindistancesq, distancesquared(player.origin, agent.origin));
          }
        }

        currenttime = gettime();

        if(!isDefined(agent.var_289bf44eb11f595b)) {
          agent.var_289bf44eb11f595b = 0;
        }

        if(mindistancesq <= squared(self.var_91c91f4a631c481d.hunterradius) || mindistancesq == 3.40282e+38) {
          agent.var_289bf44eb11f595b = currenttime;

          if(!self.var_ba36b18f9ac4eb53) {
            self.var_ba36b18f9ac4eb53 = 1;
          }
        }

        var_765ab156d20e4cd4 = currenttime - agent.var_289bf44eb11f595b >= self.var_91c91f4a631c481d.var_6868416a769e6532 * 1000;
        var_cffdabd951a4432e = getinfluencedistanceatposition(agent.origin) > self.var_91c91f4a631c481d.hunterradius;
        var_2cec8d68db4b0b70 = var_56205fc45af46c07 && var_56205fc45af46c07.var_e10299c8e99eca51 || !var_56205fc45af46c07;

        if(var_765ab156d20e4cd4 && var_cffdabd951a4432e && var_2cec8d68db4b0b70) {
          agent.var_289bf44eb11f595b = currenttime;
          function_706d9c2ce121efee();
        }
      }
    }

    waitframe();
  }
}

function private function_35f3dd5468f91472() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_56205fc45af46c07 = self.var_56205fc45af46c07;
  var_56205fc45af46c07 endon(#"death");
  var_56205fc45af46c07 endon(#"flyaway");

  while(true) {
    function_cd3756da4e5470f7();
    function_36dbbb21c9c2d763();
    waitframe();
  }
}

function private function_cd3756da4e5470f7() {
  var_f0a13c26c5bbfbf7 = self.var_a5c8c5e9fdcc15be;

  if(!var_f0a13c26c5bbfbf7 || !function_ba2ea4419e7dab95(var_f0a13c26c5bbfbf7)) {
    foreach(player in self.var_e09fb868f1eaf438) {
      if(self.var_56205fc45af46c07 && function_ba2ea4419e7dab95(player)) {
        self.var_56205fc45af46c07[[self.var_e13ea20d2b31d303.var_6fc2f4f8c208d047]](player);
        self.var_a5c8c5e9fdcc15be = player;
        break;
      }
    }
  }
}

function private function_36dbbb21c9c2d763() {
  hunters = self.hunters;
  var_56205fc45af46c07 = self.var_56205fc45af46c07;

  if(!var_56205fc45af46c07) {
    return;
  }

  var_9c643caf50145aab = 0;

  if(hunters && hunters.size > 0) {
    foreach(hunter in hunters) {
      if(!self.var_a5c8c5e9fdcc15be) {
        return;
      }

      if(!isalive(hunter)) {
        continue;
      }

      var_e8dfa47f74f462df = distance(self.var_a5c8c5e9fdcc15be.origin, hunter.origin);

      if(var_e8dfa47f74f462df > self.vtolsetting.var_acf918541194b4da) {
        continue;
      }

      var_9c643caf50145aab = 1;
    }
  }

  if((var_56205fc45af46c07.var_e10299c8e99eca51 || self.var_ba36b18f9ac4eb53) && !var_9c643caf50145aab && !self.var_4f9845cbd433929f) {
    thread function_13b212b1ff2e051c();
    return;
  }

  if(var_9c643caf50145aab) {
    self notify(#"hash_8661b1d35fda61a2");
    self.var_4f9845cbd433929f = 0;

    if(var_56205fc45af46c07.isattacking) {
      var_56205fc45af46c07[[self.var_e13ea20d2b31d303.var_b0afd95ffc15aaee]]();
      wait self.vtolsetting.var_cb72de43dd51e218;

      if(var_56205fc45af46c07.var_686755f198087bb0) {
        var_56205fc45af46c07 namespace_cf9a4f547edbca10::function_495220db898177a0(1);
      }
    }
  }
}

function private function_13b212b1ff2e051c() {
  var_56205fc45af46c07 = self.var_56205fc45af46c07;
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_8661b1d35fda61a2");
  var_56205fc45af46c07 endon(#"death");
  var_56205fc45af46c07 endon(#"explode");
  var_56205fc45af46c07 endon(#"flyaway");
  var_56205fc45af46c07 endon(#"crashing");
  self.var_4f9845cbd433929f = 1;

  while(true) {
    if(var_56205fc45af46c07.isattacking) {
      var_56205fc45af46c07[[self.var_e13ea20d2b31d303.var_b0afd95ffc15aaee]]();
      wait self.vtolsetting.var_cb72de43dd51e218;

      if(var_56205fc45af46c07.var_686755f198087bb0) {
        var_56205fc45af46c07 namespace_cf9a4f547edbca10::function_495220db898177a0(1);
      }
    }

    wait self.vtolsetting.var_f1181c3d4cfa3f06;

    if(!var_56205fc45af46c07.isattacking) {
      var_56205fc45af46c07[[self.var_e13ea20d2b31d303.var_e0abc6b3154a4c46]]();

      if(var_56205fc45af46c07.var_686755f198087bb0) {
        var_56205fc45af46c07 namespace_cf9a4f547edbca10::function_495220db898177a0(0);
      }
    }

    wait self.vtolsetting.var_ee8cfd7ac4baaaf6;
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

      self setstealthstate("combat");

      if(issubstr(self.agent_type, "jugg")) {
        self.goalradius = int(rushradius);
        self.script_goalradius = rushradius;
        self setgoalpos(goalpos);
      } else {
        self notify(#"hash_7078c4bdb4d4c709");
        thread ai_behavior::behavior_combatRushOrigin(self, goalpos, rushradius);
      }

      if(getdvarint(@ "hash_8a5c774d1873a7a7", 0)) {
        debugstar(goalpos, (1, 1, 0), 20, "<dev string:xac>", 1);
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

function private function_706d9c2ce121efee() {
  foreach(agent in self.hunters) {
    if(isalive(agent) && self.var_e09fb868f1eaf438.size > 0) {
      var_56205fc45af46c07 = self.var_56205fc45af46c07;
      var_c6f1846203a25427 = var_56205fc45af46c07 ? var_56205fc45af46c07.var_77bf23ec3854025d : self.var_e09fb868f1eaf438[0];
      var_e6e0bebfd8b57958 = var_56205fc45af46c07 ? var_56205fc45af46c07.origin : var_c6f1846203a25427.origin;
      spawnpos = function_865c291d093a4931(var_e6e0bebfd8b57958, 0, 500);

      if(!spawnpos) {
        continue;
      }

      angles = vectortoangles(var_c6f1846203a25427.origin - spawnpos);
      agent function_4319461d8cda07c0(spawnpos, angles);
    }
  }
}

function private function_ba2ea4419e7dab95(player, agent = undefined) {
  if(agent) {
    if(distancesquared(player.origin, agent.origin) > squared(self.var_91c91f4a631c481d.hunterradius)) {
      return false;
    }
  }

  return !player::isinlaststand(player) && !player ob_laststand::is_eliminated() && !arraycontains(level.var_6ccf11392270179e, player);
}

function private is_eliminated(player) {
  return player ob_laststand::is_eliminated();
}

function private function_1903b0608eefee96(point, var_e7caec50a01b138a) {
  activity_instance = self;

  if(getdvarint(@ "hash_9a90b66d9c0505d2", 1)) {
    foreach(player in activity_instance.playerparticipants) {
      if(function_ba2ea4419e7dab95(player) && utility::ispointinsidecircle(player.origin, point, var_e7caec50a01b138a)) {
        if(getdvarint(@ "hash_8a5c774d1873a7a7", 0)) {
          debugstar(point, (1, 0, 0), 2000, "<dev string:xca>", 1);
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
              debugstar(point, (1, 0, 0), 2000, "<dev string:xe7>", 1);
              debugstar(var_a82f0cfa39301f09.origin, (1, 0.75, 0.75), 2000, "<dev string:xff>", 1);
              debugstar(var_ad9442398039a42d.origin, (1, 0.75, 0.75), 2000, "<dev string:x11e>", 1);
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

function private function_4319461d8cda07c0(neworigin, angles) {
  oldposition = self.origin;
  newposition = self getdroptofloorposition(neworigin);

  if(!newposition || distancesquared(oldposition, newposition) < squared(500)) {
    return;
  }

  function_b66e941d33f91758(newposition);
  self setOrigin(newposition);
  self clearenemy();
  self.angles = angles;
  self.var_827963e03bcde4f2 = undefined;
}