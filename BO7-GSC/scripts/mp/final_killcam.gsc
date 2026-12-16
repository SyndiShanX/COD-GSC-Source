/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\final_killcam.gsc
****************************************/

#using script_2bf5529af94c9a0;
#using script_353e34c229ca1589;
#using scripts\mp\common\equipment\shock_stick.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_7f744468f2c6a371;
#using scripts\common\anim;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\anim;
#using scripts\mp\damage;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\killcam;
#using scripts\mp\outofbounds;
#using scripts\mp\playerlogic;
#using scripts\mp\potg;

#namespace final_killcam;

function private function_2cfa3590856018ad(tag, severity, msg, var_b8685549c642762a) {
  if(!getdvarint(@ "hash_9a6151871053ad47", 0)) {
    return;
  }

  if(isDefined(var_b8685549c642762a)) {
    if(!isDefined(level.var_578b0ef7a48eb047)) {
      level.var_578b0ef7a48eb047 = [];
    }

    var_56ebdd983f6bc35 = "<dev string:x24>" + tag;
    var_cce50cdd966803d8 = level.var_578b0ef7a48eb047[var_56ebdd983f6bc35];

    if(!isDefined(var_cce50cdd966803d8)) {
      var_cce50cdd966803d8 = 0;
    }

    nowms = gettime();

    if(nowms - var_cce50cdd966803d8 < var_b8685549c642762a) {
      return;
    }

    level.var_578b0ef7a48eb047[var_56ebdd983f6bc35] = nowms;
  }

  println(severity + "<dev string:x2c>" + tag + "<dev string:x33>" + msg);
}

function initfinalkillcam() {
  level.finalkillcamenabled = level.finalkillcamtype == 0;
  level.finalkillcams = [];

  foreach(teamname in level.teamnamelist) {
    level.finalkillcams[teamname] = undefined;
  }

  level.finalkillcams["none"] = undefined;
  level.finalkillcam_winner = undefined;
  level.recordfinalkillcam = 1;

  if(isbrgamemode() && !utility::callsharedfunc(#"gametype", #"hash_e5435a50cbd76321")) {
    level.finalkillcamenabled = 1;
    return;
  }

  level thread function_ed78e7dbba9ceb4();
}

function erasefinalkillcam() {
  for(i = 0; i < level.teamnamelist.size; i++) {
    level.finalkillcams[level.teamnamelist[i]] = undefined;
  }

  level.finalkillcams["none"] = undefined;
  level.finalkillcam_winner = undefined;
}

function preloadfinalkillcam() {
  spectateentity = undefined;

  if(level.nukeinfo.detonated) {
    return;
  }

  if(level.brdisablefinalkillcam) {
    return;
  }

  if(getdvarint(@ "hash_166b51bf7450fc22", 0) == 1) {
    return;
  }

  if(level.skipfinalkillcam) {
    return;
  }

  assert(level.finalkillcamenabled || level.potgenabled, "<dev string:x38>");

  if(level.potgenabled) {
    if(potg::shouldskippotg()) {
      function_2cfa3590856018ad("<dev string:x94>", "<dev string:x9c>", "<dev string:x9f>" + "<dev string:xe6>" + level.potgenabled, undefined);

      level.potgenabled = 0;
      level.finalkillcamtype = 0;
      level.finalkillcamenabled = 1;
    }
  }

  killcamstruct = undefined;

  if(level.finalkillcamenabled) {
    killcamstruct = level.finalkillcams[level.finalkillcam_winner];

    if(!isDefined(killcamstruct)) {
      flags::levelflagset("final_killcam_preloaded");
      return;
    }

    spectateentity = killcamstruct.attacker;
  } else {
    assert(level.potgenabled);

    while(!potg::issystemfinalized()) {
      waitframe();
    }

    if(potg::shouldskippotg() == 0) {
      potginfo = potg::getfinalpotginfo();

      if(!isDefined(potginfo)) {
        function_2cfa3590856018ad("<dev string:x94>", "<dev string:xf5>", "<dev string:xf8>", undefined);

        flags::levelflagset("final_killcam_preloaded");
        return;
      }

      spectateentity = potginfo.spectateentity;
    } else {
      function_2cfa3590856018ad("<dev string:x94>", "<dev string:x9c>", "<dev string:x147>" + "<dev string:x17d>" + level.finalkillcam_winner, undefined);

      level.potgenabled = 0;
      level.finalkillcamtype = 0;
      level.finalkillcamenabled = 1;
      killcamstruct = level.finalkillcams[level.finalkillcam_winner];

      if(!isDefined(killcamstruct)) {
        flags::levelflagset("final_killcam_preloaded");
        return;
      }

      spectateentity = killcamstruct.attacker;
    }
  }

  if(!isPlayer(spectateentity)) {
    function_2cfa3590856018ad("<dev string:x94>", "<dev string:xf5>", "<dev string:x187>" + (spectateentity ?? "<dev string:x1cb>"), undefined);

    flags::levelflagset("final_killcam_preloaded");
    return;
  }

  if(isDefined(killcamstruct) && isDefined(killcamstruct.streampos)) {
    var_aea880cebd692ae7 = killcamstruct.streampos;
  } else {
    var_aea880cebd692ae7 = spectateentity getEye();
  }

  foreach(player in level.players) {
    player loadcustomizationplayerview(spectateentity);
    player predictstreamposuntilcleared(var_aea880cebd692ae7);
  }

  if(level.potgenabled) {
    function_2cfa3590856018ad("<dev string:x94>", "<dev string:x1da>", "<dev string:x1dd>" + "<dev string:x1f7>" + gettime(), undefined);

    wait 1;
  }

  flags::levelflagset("final_killcam_preloaded");
}

function dopotgkillcam(potginfo = undefined) {
  if(level.skipfinalkillcam || level.nukeinfo.detonated) {
    return;
  }

  level.showingfinalkillcam = 1;
  level.maxkillcamdelay = 0;
  setglobalsoundcontext("atmosphere", "killcam", 0.1);

  if(level.gametypebundle.var_c6dba97e65cd67ce && function_4042d2fbe6237835(#"hash_a1c42204f0dbdfd4")) {
    function_2cfa3590856018ad("<dev string:x204>", "<dev string:x9c>", "<dev string:x20a>", undefined);

    level.gametypebundle.var_c6dba97e65cd67ce = 0;
  }

  if(!isDefined(potginfo)) {
    potginfo = potg::getfinalpotginfo();
  }

  if(!isDefined(potginfo)) {
    function_2cfa3590856018ad("<dev string:x259>", "<dev string:xf5>", "<dev string:x25e>", undefined);

    level.showingfinalkillcam = 0;
    return;
  }

  if(level.gametypebundle.var_c6dba97e65cd67ce) {
    function_2cfa3590856018ad("<dev string:x204>", "<dev string:x1da>", "<dev string:x29f>" + "<dev string:x2b7>" + (isDefined(potginfo.firstweapon) ? potginfo.firstweapon.basename : "<dev string:x2c9>") + "<dev string:x2d3>" + (isDefined(potginfo.spectateentity) ? potginfo.spectateentity.name : "<dev string:x2c9>"), undefined);

    if(isDefined(potginfo.spectateentity)) {
      if(potginfo.spectateentity) {
        data = spawnStruct();
        data.victim = potginfo.spectateentity;
        shock_stick::function_396a585ccd7071f5(data, 0);
      }

      function_bfe1d46eb1d3f070(potginfo);
      wait 1;

      foreach(player in level.players) {
        level thread game_utility::fadetoblackforplayer(player, 0, 0.5);
      }

      level function_4fdbde962ed80391(potginfo);
    } else {
      function_2cfa3590856018ad("<dev string:x204>", "<dev string:xf5>", "<dev string:x2e5>", undefined);
    }
  }

  foreach(player in level.players) {
    player thread dopotgkillcamforplayer(potginfo);
  }

  function_fbe534e93adf2542(potginfo);
  function_d5b1d5f61bceaeb8();

  while(true) {
    anyplayersinkillcam = 0;

    foreach(player in level.players) {
      if(player.inpotgkillcam) {
        anyplayersinkillcam = 1;
        break;
      }
    }

    if(!anyplayersinkillcam) {
      break;
    }

    waitframe();
  }

  level.showingfinalkillcam = 0;
  function_778a0548e7d63d50();
  setglobalsoundcontext("atmosphere", "", 0.1);
}

function dopotgkillcamforplayer(potginfo) {
  self endon(#"disconnect");
  self notify(#"hash_8b73ce80a06d395d");
  self.inpotgkillcam = 1;

  function_2cfa3590856018ad("<dev string:x319>", "<dev string:x1da>", "<dev string:x320>" + "<dev string:x33d>" + self.name, undefined);

  if(isDefined(level.gamemodebundle.var_ea62e097837e641)) {
    self setsoundsubmix(level.gamemodebundle.var_ea62e097837e641);
  } else {
    self setclienttriggeraudiozonepartial("killcam", "mix");
  }

  thread callback::callback(#"hash_9ee048924363dd51");
  player::restorebasevisionset(0);
  self setclientomnvar("post_game_state", 4);
  self function_d2db513e6d31fe8(1);

  if(!(isDefined(potginfo) && isDefined(potginfo.spectateentity))) {
    function_2cfa3590856018ad("<dev string:x319>", "<dev string:xf5>", "<dev string:x347>" + "<dev string:x370>" + self.name + "<dev string:x383>" + isDefined(potginfo), undefined);

    logstring("^5 END MATCH FLOW -- skipping POTG for player due to bad potgInfo");
    potgkillcamover();
    return;
  }

  self setclientomnvar("ui_killcam_killedby_operator_weapon_loot_id", weapon::getweaponlootid(potginfo.firstweapon));

  function_2cfa3590856018ad("<dev string:x396>", "<dev string:x1da>", "<dev string:x39d>" + "<dev string:x3b7>" + self.name + "<dev string:x3c6>" + (isDefined(potginfo.firstweapon) ? potginfo.firstweapon.basename : "<dev string:x2c9>") + "<dev string:x3d5>" + weapon::getweaponlootid(potginfo.firstweapon), undefined);

  thread killcam::potg_killcam(potginfo.spectateentity, potginfo.psoffsettime, potginfo.starttime, potginfo.endtime, potginfo.var_f12d8ea92054e01e, potginfo.killcamentindex, potginfo.killcamentstarttime, potginfo.killcamlookatentityindex, potginfo.killcamentstickstolookatent, potginfo.firstweapon, potginfo.killtimes, potginfo.smeansofdeath);
  result = utility::waittill_any_return_no_endon_death("begin_killcam", "killcam_ended");

  if(result == "killcam_ended") {
    potgkillcamover();
    return;
  }

  thread game_utility_mp::setuipostgamefade(1, self.killcamlength - 0.5);
  self waittill(#"killcam_ended");
  self clearclienttriggeraudiozone(4);

  if(isDefined(level.gamemodebundle.var_ea62e097837e641)) {
    self clearsoundsubmix(level.gamemodebundle.var_ea62e097837e641);
  }

  potgkillcamover();
}

function potgkillcamover() {
  if(!isbrgamemode() || !utility::callsharedfunc(#"gametype", #"hash_e5435a50cbd76321")) {
    self setclientomnvar("post_game_state", 1);
    thread callback::callback(#"hash_46734d7f98d5f72a");
  }

  self function_d2db513e6d31fe8(0);
  self.inpotgkillcam = 0;
}

function function_fbe534e93adf2542(potginfo) {
  potgscene = potg::getcurpotgscene();

  if(!isDefined(potgscene)) {
    logstring("^5[POTG] sendDlogEventOnPOTGKillcam -- potgScene is undefined, skipping dlog");
    return;
  }

  archivestarttimems = getpotgstarttime();
  archiveendtimems = archivestarttimems + getpotgduration();
  playbackstarttime = potgscene.playbackstarttime ?? 0;
  playbackendtime = potgscene.playbackendtime ?? 0;
  var_a8c36f66c485273b = potg::function_b489dd728d45043e(potgscene.events);
  var_16ce39a3fe33e26c = ["total_score", potgscene.score, "scene_start_time", playbackstarttime, "scene_end_time", playbackendtime, "archive_start_time", archivestarttimems, "archive_end_time", archiveendtimems, "initial_time_clamping", archivestarttimems - playbackstarttime, "end_time_clamping", playbackendtime - archiveendtimems];

  if(isPlayer(potgscene.primaryentity)) {
    potgscene.primaryentity dlog_recordplayerevent("dlog_event_mp_potg_final", ["final_potg_score_events", var_a8c36f66c485273b, "potg_info", var_16ce39a3fe33e26c, "final_kill_start_time", potginfo.var_df0519c0d8a13bbb ?? -1, "final_kill_end_time", potginfo.var_f12d8ea92054e01e ?? -1, "projectile_follow_start_time", potginfo.killcamentstarttime ?? -1, "projectile_follow_sticks_to_look_at_entity", istrue(potginfo.killcamentstickstolookatent)]);
  }
}

function dofinalkillcam() {
  if(!level.finalkillcamenabled) {
    assert(0, "<dev string:x3e4>");
    logstring("^5 END MATCH FLOW -- doFinalKillcam() cancelled - level.finalKillcamEnabled is false.");
    return 0;
  }

  if(level.skipfinalkillcam) {
    logstring("^5 END MATCH FLOW -- doFinalKillcam() cancelled - level.skipFinalKillcam is true.");
    return 0;
  }

  if(level.nukeinfo.detonated) {
    logstring("^5 END MATCH FLOW -- doFinalKillcam() cancelled - level.nukeInfo.detonated is true.");
    return 0;
  }

  level.showingfinalkillcam = 1;
  winner = level.finalkillcam_winner ?? "none";
  killcamstruct = level.finalkillcams[winner];

  if(!isDefined(killcamstruct)) {
    level.showingfinalkillcam = 0;
    logstring("^5 END MATCH FLOW -- doFinalKillcam() cancelled - killcamStruct is undefined.");
    return 0;
  }

  attacker = killcamstruct.attacker;
  victim = killcamstruct.victim;

  if(!(isDefined(victim) && isDefined(attacker))) {
    if(!isDefined(victim)) {
      logstring("^5 END MATCH FLOW -- doFinalKillcam() cancelled - victim is undefined.");
    } else if(!isDefined(attacker)) {
      logstring("^5 END MATCH FLOW -- doFinalKillcam() cancelled - attacker is undefined.");
    }

    level.showingfinalkillcam = 0;
    return 0;
  }

  var_43a8eace2412c566 = 20;
  killcamoffsettime = game_utility_mp::getsecondspassed() - killcamstruct.timerecorded;

  if(killcamoffsettime > var_43a8eace2412c566) {
    logstring("^5 END MATCH FLOW -- doFinalKillcam() cancelled - killCamOffsetTime is longer than the buffer.");
    level.showingfinalkillcam = 0;
    return 0;
  }

  postdeathdelay = (gettime() - victim.deathtime) / 1000;
  setglobalsoundcontext("atmosphere", "killcam", 0.1);
  level.maxkillcamdelay = 0;

  foreach(player in level.players) {
    player player::restorebasevisionset(0);
    player.killcamentitylookat = victim getentitynumber();
    player damage::updatedeathdetails(killcamstruct.attackers, killcamstruct.attackerdata, attacker);

    if(!weapon::iskillstreakweapon(killcamstruct.objweapon.basename)) {
      player killcam::setkillcamnormalweaponomnvars(killcamstruct.objweapon, killcamstruct.smeansofdeath, killcamstruct.einflictor, killcamstruct.executionref, killcamstruct.attacker);
    }

    player setclientomnvar("post_game_state", 3);
    player setclientomnvar("ui_killcam_victim_or_attacker", 1);

    if(player iscodcaster()) {
      player setclientomnvar("ui_killcam_killedby_health_ratio", killcamstruct.attackerhealthratio);
    }

    player playlocalsound("final_killcam_in");

    if(isDefined(level.gamemodebundle.var_ea62e097837e641)) {
      player setsoundsubmix(level.gamemodebundle.var_ea62e097837e641);
    } else {
      player setclienttriggeraudiozonepartial("killcam", "mix");
    }

    bundle = level.gametypebundle;

    if(bundle.var_814ae59a5bcf401) {
      player thread killcam::function_4ee45dfd828c326a();
    }

    if(level.var_90b47db0527eb6c5) {
      player thread killcam::dokillcamfromstruct(killcamstruct, postdeathdelay, 0, 0, player);
      player notify(#"showing_final_br_killcam");
      continue;
    }

    player thread killcam::dokillcamfromstruct(killcamstruct, postdeathdelay, 0, 1);
  }

  wait 0.15 + level.maxkillcamdelay;
  level thread waitanyplayersinkillcam();
  level utility::waittill_notify_or_timeout("waitAnyPlayersInKillcam", 15);
  level notify(#"hash_4d2c0aae10a3a7e");
  level.showingfinalkillcam = 0;
}

function waitanyplayersinkillcam() {
  level endon(#"hash_4d2c0aae10a3a7e");

  while(anyplayersinkillcam()) {
    waitframe();
  }

  level notify(#"waitAnyPlayersInKillcam");
}

function finalkillcamplaybackbegin() {
  self notify(#"showing_final_killcam");

  if(level.gametypebundle.var_c6dba97e65cd67ce) {
    level thread game_utility::fadetoblackforplayer(self, 0, 0.25);
  }

  thread game_utility_mp::setuipostgamefade(0);
  thread game_utility_mp::setuipostgamefade(1, self.killcamlength - 0.5);
  self setclientomnvar("post_game_state", 3);
  thread watchplaybackend();
}

function watchplaybackend() {
  self endon(#"killcam_canceled");
  self waittill(#"killcam_ended");
  setglobalsoundcontext("atmosphere", "", 0.5);

  if(game_utility::getgametype() != "arena") {
    self playlocalsound("final_killcam_out");
  }

  self clearclienttriggeraudiozone(4);

  if(isDefined(level.gamemodebundle.var_ea62e097837e641)) {
    self clearsoundsubmix(level.gamemodebundle.var_ea62e097837e641);
  }

  thread playerlogic::spawnendofgame();
}

function recordfinalkillcam(delay, victim, attacker, attackernum, einflictor, killcamentityindex, killcamentitystarttime, var_3e6da21c70e12522, objweapon, psoffsettime, smeansofdeath, var_c9f36c9b6da231a2) {
  if(level.skipfinalkillcam) {
    if(getdvarint(@ "hash_5638a254b1ef20d1", 1)) {
      logstring("[FINAL KILLCAM DEBUG] [" + (victim ? victim.name : "undefined") + "] " + "recordFinalKillCam - skip final killcam - level.skipFinalKillcam=" + level.skipfinalkillcam);
    }

    return;
  }

  inflictoragentinfo = spawnStruct();

  if(isagent(einflictor)) {
    inflictoragentinfo.agent_type = einflictor.agent_type;
    inflictoragentinfo.lastspawntime = einflictor.lastspawntime;

    if(!isDefined(inflictoragentinfo.lastspawntime)) {
      inflictoragentinfo.lastspawntime = einflictor.spawntime;
    }

    assert(isDefined(inflictoragentinfo.lastspawntime), "<dev string:x411>");
  }

  perkarray = [];

  foreach(perk in attacker.pers["loadoutPerks"] ?? []) {
    perkarray[perkarray.size] = perk;
  }

  killcamstruct = killcam::makekillcamdata(einflictor, inflictoragentinfo, attackernum, killcamentityindex, killcamentitystarttime, victim getentitynumber(), var_3e6da21c70e12522, objweapon, psoffsettime, 12, attacker, victim, smeansofdeath, perkarray, 0, 1, var_c9f36c9b6da231a2);
  killcamstruct.timerecorded = game_utility_mp::getsecondspassed();

  if(smeansofdeath == "MOD_EXECUTION" || smeansofdeath == "MOD_MELEE_TAKEDOWN") {
    killcamstruct.timerecorded -= 3;
    killcamstruct.timerecorded = max(0, killcamstruct.timerecorded);
  }

  killcamstruct.attackers = victim.attackers;
  killcamstruct.attackerdata = victim.attackerdata;

  if(level.teambased && isDefined(attacker.team)) {
    level.finalkillcams[attacker.team] = killcamstruct;
  } else if(!level.teambased) {
    level.finalkillcams[attacker.guid] = killcamstruct;
  }

  level.finalkillcams["none"] = killcamstruct;
}

function waitskipkillcambuttonduringdeathtimer() {
  self endon(#"disconnect");
  self endon(#"killcam_death_done_waiting");
  self notifyonplayercommand("death_respawn", "+usereload");
  self notifyonplayercommand("death_respawn", "+activate");
  self waittill(#"death_respawn");
  self notify(#"killcam_death_button_cancel");
}

function function_76371c7287902c5f() {
  self endon(#"disconnect");
  self endon(#"killcam_death_done_waiting");
  self notifyonplayercommand("death_respawn_no_spawn_point", "+movedown");
  self notifyonplayercommand("death_respawn_no_spawn_point", "+stance");
  self waittill(#"death_respawn_no_spawn_point");
  self notify(#"killcam_death_button_cancel_no_spawn_point");
}

function waitskipkillcamduringdeathtimer(waittime) {
  self endon(#"disconnect");
  self endon(#"killcam_death_button_cancel");
  wait waittime;
  self notify(#"killcam_death_done_waiting");
}

function function_eedaaca673d4ab81() {
  self endon(#"disconnect");
  self endon(#"killcam_death_done_waiting");
  hold_timer = 0;
  frame_duration_ms = level.framedurationseconds * 1000;
  self setclientomnvar("ui_exit_progress", 0);

  while(true) {
    if(self useButtonPressed()) {
      hold_timer += frame_duration_ms;
      self setclientomnvar("ui_exit_progress", hold_timer / 250);
    } else if(hold_timer > 0) {
      hold_timer -= frame_duration_ms;

      if(hold_timer < 0) {
        hold_timer = 0;
      }

      self setclientomnvar("ui_exit_progress", hold_timer / 250);
    }

    if(hold_timer >= 250) {
      self notify(#"killcam_death_hold_to_show");
      break;
    }

    waitframe();
  }
}

function function_42a11fbfb54cbf4c(waittime, deathcamtime, isautoskipkillcam) {
  if(!isDefined(self)) {
    return;
  }

  self endon(#"disconnect");
  self.skippedkillcam = 0;
  self.var_9d8a3645acc6a4d9 = 0;

  if(level.showingfinalkillcam) {
    return;
  }

  if(!isai(self)) {
    self.skippedkillcam = isautoskipkillcam;

    if(getdvarint(@ "hash_ab82f2876dcac200", 0)) {
      logstring("[KILLCAM DEBUG] [" + (self ? self.name : "undefined") + "] " + "handleSkipKillcamInputDuringDeathTimer - self.skippedKillcam=" + self.skippedkillcam);
    }

    thread waitskipkillcamduringdeathtimer(deathcamtime);

    if(waittime > 0) {
      wait waittime;
    }

    if(isautoskipkillcam) {
      thread function_eedaaca673d4ab81();

      if(isDefined(self.setspawnpoint) && utility::callsharedfunc(#"hash_ddfd165eca1acbee", #"hash_34e67067fbad9026")) {
        thread function_76371c7287902c5f();
      }
    } else {
      thread waitskipkillcambuttonduringdeathtimer();
    }

    result = utility::waittill_any_return("killcam_death_done_waiting", "killcam_death_button_cancel", "killcam_death_button_cancel_no_spawn_point", "killcam_death_hold_to_show");

    if(!isDefined(self)) {
      return;
    }

    if(!isDefined(result)) {
      if(getdvarint(@ "hash_ab82f2876dcac200", 0)) {
        logstring("[KILLCAM DEBUG] [" + (self ? self.name : "undefined") + "] " + "handleSkipKillcamInputDuringDeathTimer - result=undefined");
      }

      return;
    }

    if(result == "killcam_death_button_cancel_no_spawn_point") {
      self.var_9d8a3645acc6a4d9 = 1;
    }

    self.skippedkillcam = result == "killcam_death_button_cancel" || result == "killcam_death_button_cancel_no_spawn_point" || isautoskipkillcam && result != "killcam_death_hold_to_show";

    if(getdvarint(@ "hash_ab82f2876dcac200", 0)) {
      logstring("[KILLCAM DEBUG] [" + (self ? self.name : "undefined") + "] " + "handleSkipKillcamInputDuringDeathTimer - self.skippedKillcam=" + self.skippedkillcam + ", result=" + result);
    }

    if(!isautoskipkillcam && self.skippedkillcam) {
      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
        if(isDefined(self.leaderboarddata["skippedKillcams"])) {
          self.leaderboarddata["skippedKillcams"] = self.leaderboarddata["skippedKillcams"] + 1;
        }

        if(isDefined(level.leaderboardfunc["skippedKillcams"])) {
          [[level.leaderboardfunc["skippedKillcams"]]](self, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x439>");

        if(isDefined(self.pers["skippedKillcams"])) {
          self.pers["skippedKillcams"] = self.pers["skippedKillcams"] + 1;
        }
      }
    }
  }
}

function anyplayersinkillcam() {
  foreach(player in level.players) {
    if(isDefined(player.killcam)) {
      return true;
    }
  }

  return false;
}

function pbg_start(notifynote) {
  var_a732e14e8fa00e16 = getxhashasset(level.var_52bbdef5c6f301dd["_player"]["_intro"]);

  foreach(spectator in level.players) {
    pbgpostfxbundlestart(spectator, var_a732e14e8fa00e16);
  }
}

function timescale_start(notifynote) {
  setslowmotion(1, 0.5, 0.25);
}

function timescale_stop(notifynote) {
  setslowmotion(0.5, 1, 0.25);
}

function timescale_heavy_start(notifynote) {
  setslowmotion(1, 0.25, 0.25);
}

function timescale_heavy_stop(notifynote) {
  setslowmotion(0.25, 1, 0.25);
}

#using_animtree("script_model");

function function_d1d4b99181888b73(var_f5a758a1c48a5bd) {
  if(level.var_d1d4b99181888b73 && !getdvarint(@ "hash_a8d6f0b654204b81", 0)) {
    function_2cfa3590856018ad("<dev string:x45f>", "<dev string:x1da>", "<dev string:x466>" + "<dev string:x48d>" + var_f5a758a1c48a5bd, undefined);

    return;
  }

  function_2cfa3590856018ad("<dev string:x45f>", "<dev string:x1da>", "<dev string:x498>" + "<dev string:x48d>" + var_f5a758a1c48a5bd, undefined);

  activateworldevent("POTG_light_on");
  level.scr_animtree["_player"] = #animtree;
  level.var_ec0686bc05b312fe["_player"]["_intro"] = "anim_et_potg_begin";

  switch (var_f5a758a1c48a5bd) {
    case #"hash_fa18d2f6bd57925a":
      var_ef65c94d0ec9997b = "_ar";
      level.scr_anim["_player"]["_intro"] = % mp_rex_scene_potg_ar_intro_player;
      level.scr_animtree["_actor_01"] = #animtree;
      level.scr_anim["_actor_01"]["_intro"] = % mp_rex_scene_potg_ar_intro_ally;
      break;
    case #"hash_9de6871a978222ba":
      var_ef65c94d0ec9997b = "_knife";
      level.scr_anim["_player"]["_intro"] = % mp_rex_scene_potg_knife_intro_player;
      level.scr_animtree["_actor_01"] = #animtree;
      level.scr_anim["_actor_01"]["_intro"] = % mp_rex_scene_potg_knife_intro_actor_01;
      level.scr_animtree["_actor_02"] = #animtree;
      level.scr_anim["_actor_02"]["_intro"] = % mp_rex_scene_potg_knife_intro_actor_02;
      break;
    case #"hash_2f2d546c2247838f":
      var_ef65c94d0ec9997b = "_lmg";
      level.scr_anim["_player"]["_intro"] = % mp_rex_scene_potg_lmg_intro_player;
      level.scr_animtree["_actor_01"] = #animtree;
      level.scr_anim["_actor_01"]["_intro"] = % mp_rex_scene_potg_lmg_intro_ally_01;
      level.scr_animtree["_actor_02"] = #animtree;
      level.scr_anim["_actor_02"]["_intro"] = % mp_rex_scene_potg_lmg_intro_ally_02;
      level.scr_animtree["_actor_03"] = #animtree;
      level.scr_anim["_actor_03"]["_intro"] = % mp_rex_scene_potg_lmg_intro_ally_03;
      break;
    case #"hash_719417cb1de832b6":
      var_ef65c94d0ec9997b = "_pistol";
      level.scr_anim["_player"]["_intro"] = % mp_rex_scene_potg_pistol_intro_player;
      level.scr_animtree["_actor_01"] = #animtree;
      level.scr_anim["_actor_01"]["_intro"] = % mp_rex_scene_potg_pistol_intro_actor_01;
      level.scr_animtree["_actor_02"] = #animtree;
      level.scr_anim["_actor_02"]["_intro"] = % mp_rex_scene_potg_pistol_intro_actor_02;
      break;
    case #"hash_23209741b93850b5":
      var_ef65c94d0ec9997b = "_shotgun";
      level.scr_anim["_player"]["_intro"] = % mp_rex_scene_potg_shotgun_intro_player;
      break;
    case #"hash_900cb96c552c5e8e":
      var_ef65c94d0ec9997b = "_smg";
      level.scr_anim["_player"]["_intro"] = % mp_rex_scene_potg_smg_intro_player;
      level.scr_animtree["_actor_01"] = #animtree;
      level.scr_anim["_actor_01"]["_intro"] = % mp_rex_scene_potg_smg_intro_ally;
      break;
    case #"hash_6191aaef9f922f96":
      var_ef65c94d0ec9997b = "_sniper";
      level.scr_anim["_player"]["_intro"] = % mp_rex_scene_potg_sniper_intro_player;
      break;
    default:

      function_2cfa3590856018ad("<dev string:x45f>", "<dev string:xf5>", "<dev string:x4b7>" + "<dev string:x48d>" + var_f5a758a1c48a5bd, undefined);

      return;
  }

  shot_name = "mp_rex_scene_potg" + var_ef65c94d0ec9997b + "_intro" + "_player";
  level.scr_eventanim["_player"]["_intro"] = getxhashasset(shot_name);
  level.scr_xcam["_player"]["_intro"] = "mp_rex_scene_potg" + var_ef65c94d0ec9997b + "_intro";
  level.var_52bbdef5c6f301dd["_player"]["_intro"] = "mp_rex_scene_potg" + var_ef65c94d0ec9997b + "_pulse";

  function_2cfa3590856018ad("<dev string:x45f>", "<dev string:x1da>", "<dev string:x4f8>" + "<dev string:x514>" + var_f5a758a1c48a5bd + "<dev string:x522>" + var_ef65c94d0ec9997b + "<dev string:x530>" + shot_name + "<dev string:x53e>" + level.scr_xcam["<dev string:x54c>"]["<dev string:x554>"], undefined);

  if(!isDefined(level.var_d1d4b99181888b73) || getdvarint(@ "hash_a8d6f0b654204b81", 0)) {
    animation::addnotetrack_customfunction("_player", "timescale_start", &timescale_start);
    animation::addnotetrack_customfunction("_player", "timescale_stop", &timescale_stop);
    animation::addnotetrack_customfunction("_player", "timescale_heavy_start", &timescale_heavy_start);
    animation::addnotetrack_customfunction("_player", "timescale_heavy_stop", &timescale_heavy_stop);
    animation::addnotetrack_customfunction("_player", "pbg_start", &pbg_start);
  }

  self.shot_name = shot_name;
  level.var_d1d4b99181888b73 = 1;
}

function function_4fdbde962ed80391(potginfo) {
  if(!isDefined(potginfo) || !isDefined(potginfo.spectateentity)) {
    function_2cfa3590856018ad("<dev string:x55b>", "<dev string:xf5>", "<dev string:x561>", undefined);

    return;
  }

  player = potginfo.spectateentity;
  firstweapon = potginfo.firstweapon;
  var_ef65c94d0ec9997b = potg::getweapontype(firstweapon);
  weaponlootid = weapon::getweaponlootid(firstweapon);
  setupPOTGIntroSceneInternal(player, var_ef65c94d0ec9997b, firstweapon, weaponlootid, undefined);
}

function function_28956980289101e5(var_a637d39c187d8f0b, firstweapon, showdebug, var_f14f4382f9da2832 = undefined) {
  var_ef65c94d0ec9997b = potg::getweapontype(firstweapon);
  weaponlootid = weapon::getweaponlootid(firstweapon);
  setupPOTGIntroSceneInternal(var_a637d39c187d8f0b, var_ef65c94d0ec9997b, firstweapon, weaponlootid, var_f14f4382f9da2832);
}

function private setupPOTGIntroSceneInternal(player, var_ef65c94d0ec9997b, firstweapon, weaponlootid, var_f14f4382f9da2832) {
  var_d2d8d5a07568050 = getdvarfloat(@ "r_volumetricdepth", 1);

  foreach(spectator in level.players) {
    spectator function_a565dafac620d68e(%"hash_6aa3f7540f3010f5");
  }

  if(!isDefined(level.var_ab0c75d6829ff0b6) || getdvarint(@ "hash_a8d6f0b654204b81", 0)) {
    if(!isDefined(var_f14f4382f9da2832)) {
      scene_node = potg::function_55bc1ddd313f9156(undefined, var_ef65c94d0ec9997b);
    } else {
      scene_node = potg::function_55bc1ddd313f9156(undefined, var_ef65c94d0ec9997b, var_f14f4382f9da2832);
    }

    function_2cfa3590856018ad("<dev string:x55b>", "<dev string:x1da>", "<dev string:x5a5>" + "<dev string:x5c1>" + (isDefined(firstweapon) ? firstweapon.basename : "<dev string:x2c9>") + "<dev string:x5d6>" + var_ef65c94d0ec9997b + "<dev string:x5eb>" + var_f14f4382f9da2832 + "<dev string:x600>" + isDefined(scene_node), undefined);

    if(!isDefined(scene_node)) {
      function_2cfa3590856018ad("<dev string:x55b>", "<dev string:xf5>", "<dev string:x615>" + "<dev string:x522>" + var_ef65c94d0ec9997b + "<dev string:x642>" + player.name, undefined);

      return;
    }

    function_d1d4b99181888b73(var_ef65c94d0ec9997b);
    scene = spawn("script_origin", scene_node.origin);
    scene.angles = scene_node.angles ?? (0, 0, 0);
    scene.targetname = "setupPOTGIntroSceneInternal";
    scene.scene_node = scene_node;
    level.var_ab0c75d6829ff0b6 = scene;
  }

  function_2cfa3590856018ad("<dev string:x650>", "<dev string:x1da>", "<dev string:x65d>" + "<dev string:x677>" + (isDefined(player) ? player.name : "<dev string:x2c9>") + "<dev string:x5c1>" + (isDefined(firstweapon) ? firstweapon.basename : "<dev string:x2c9>") + "<dev string:x5d6>" + var_ef65c94d0ec9997b + "<dev string:x68c>" + weaponlootid + "<dev string:x600>" + isDefined(level.var_ab0c75d6829ff0b6.scene_node), undefined);

  level.var_ab0c75d6829ff0b6 function_1086105c7be49b62(player, var_ef65c94d0ec9997b, firstweapon, weaponlootid);

  foreach(spectator in level.players) {
    spectator function_72cf2eee8e035013(%"hash_6aa3f7540f3010f5");
  }

  setDvar(@ "r_volumetricdepth", var_d2d8d5a07568050);
  setomnvar("ui_potg_intro_stage", 0);
  level.var_ab0c75d6829ff0b6 = undefined;
}

function function_1086105c7be49b62(var_a637d39c187d8f0b, var_ef65c94d0ec9997b, firstweapon, weaponlootid) {
  waitframe();

  function_2cfa3590856018ad("<dev string:x6a1>", "<dev string:x1da>", "<dev string:x6a7>" + "<dev string:x6b8>" + var_a637d39c187d8f0b.name + "<dev string:x6c8>" + var_ef65c94d0ec9997b + "<dev string:x6d8>" + (isDefined(firstweapon) ? firstweapon.basename : "<dev string:x2c9>") + "<dev string:x6e8>" + weaponlootid, undefined);

  scene_node = self.scene_node;
  var_2202067196f05f0d = scene_node.origin;
  self.linktoent = spawn("script_model", var_2202067196f05f0d);
  self.linktoent setModel("tag_origin");
  self.linktoent.angles = scene_node.angles ?? (0, 0, 0);
  var_c115c9264fc24326 = spawn("script_model", var_2202067196f05f0d);
  var_c115c9264fc24326 setModel("tag_origin");
  var_c115c9264fc24326.angles = scene_node.angles ?? (0, 0, 0);
  level.var_f6e1358f685fc2d = [];
  function_c1229944d00cc563(var_ef65c94d0ec9997b);
  level thread function_e78ebc6876e1f416();

  if(!isDefined(level.scr_anim["_player"]["_intro"])) {
    function_2cfa3590856018ad("<dev string:x6a1>", "<dev string:xf5>", "<dev string:x6f8>" + "<dev string:x522>" + var_ef65c94d0ec9997b, undefined);

    self.linktoent delete();
    var_c115c9264fc24326 delete();
    return;
  }

  animlength = getanimlength(level.scr_anim["_player"]["_intro"]);
  level thread function_557ef6e53bd36b6a(animlength);

  foreach(player in level.players) {
    if(isbot(player)) {
      if(player getspectatingplayer()) {
        continue;
      }
    }

    player setOrigin(scene_node.origin);

    if(player != var_a637d39c187d8f0b) {
      player playerhide();
    }

    outofbounds::enableoobimmunity(player);
    player setclientomnvar("ui_killcam_killedby_id", var_a637d39c187d8f0b getentitynumber());
    player setclientomnvar("ui_killcam_killedby_operator_skin_loot_id", var_a637d39c187d8f0b.operatorcustomization.skinlootid);
    player setclientomnvar("ui_killcam_killedby_operator_weapon_loot_id", weaponlootid);

    function_2cfa3590856018ad("<dev string:x396>", "<dev string:x1da>", "<dev string:x720>" + "<dev string:x749>" + player.name + "<dev string:x6e8>" + weaponlootid, undefined);

    player playlocalsound("uin_potg_intro");
    player playxcamontag(level.scr_xcam["_player"]["_intro"], 0, var_c115c9264fc24326, "tag_origin", undefined, undefined, 0);
  }

  foreach(actor in level.var_f6e1358f685fc2d) {
    self.linktoent thread animation::anim_single_solo(actor, "_intro");
  }

  var_a637d39c187d8f0b thread infilexfil::infil_player_rig_updated("_player", scene_node.origin, scene_node.angles);
  var_b905e63569e53669 = 0;

  while(!isDefined(var_a637d39c187d8f0b.player_rig) && var_b905e63569e53669 < 100) {
    waitframe();
    var_b905e63569e53669 += level.framedurationseconds * 1000;
  }

  if(!isDefined(var_a637d39c187d8f0b.player_rig)) {
    function_2cfa3590856018ad("<dev string:x6a1>", "<dev string:x9c>", "<dev string:x759>" + "<dev string:x79c>" + var_a637d39c187d8f0b.name, undefined);
  } else {
    function_2cfa3590856018ad("SCENE", "^5", "starting potgPlayer anim_player_solo" + "potgPlayer=" + var_a637d39c187d8f0b.name + "scene_type=" + var_ef65c94d0ec9997b + "shot=" + "_intro" + "selectedShotName=" + self.shot_name + "rigWaitMs=" + var_b905e63569e53669, undefined);
    self.linktoent anim_mp::anim_player_solo(var_a637d39c187d8f0b, var_a637d39c187d8f0b.player_rig, "_intro", "tag_origin");
  }

  setslowmotion(1, 1, 0);
  var_a637d39c187d8f0b notify(#"remove_rig");
  self.linktoent delete();
  var_c115c9264fc24326 delete();
}

function function_557ef6e53bd36b6a(duration) {
  fadetime = 0.25;
  wait duration - fadetime;

  foreach(player in level.players) {
    player thread game_utility::fadetoblackforplayer(player, 1, fadetime);
  }
}

function function_c1229944d00cc563(var_ef65c94d0ec9997b) {
  if(isDefined(var_ef65c94d0ec9997b)) {
    switch (var_ef65c94d0ec9997b) {
      case #"hash_fa18d2f6bd57925a":
        level.var_f6e1358f685fc2d[0] = self.linktoent spawn_anim_model("_actor_01", "tag_origin", "fullbody_usmc_ar", undefined, "wpn_rex_wm_ar_mike4");
        break;
      case #"hash_9de6871a978222ba":
        level.var_f6e1358f685fc2d[0] = self.linktoent spawn_anim_model("_actor_01", "tag_origin", "fullbody_usmc_ar", undefined, "wpn_rex_wm_ar_mike4");
        level.var_f6e1358f685fc2d[1] = self.linktoent spawn_anim_model("_actor_02", "tag_origin", "fullbody_usmc_ar", undefined, "wpn_rex_wm_ar_mike4");
        break;
      case #"hash_2f2d546c2247838f":
        level.var_f6e1358f685fc2d[0] = self.linktoent spawn_anim_model("_actor_01", "tag_origin", "fullbody_usmc_ar", undefined, "wpn_rex_wm_ar_mike4");
        level.var_f6e1358f685fc2d[1] = self.linktoent spawn_anim_model("_actor_02", "tag_origin", "fullbody_usmc_ar", undefined, "wpn_rex_wm_ar_mike4");
        level.var_f6e1358f685fc2d[2] = self.linktoent spawn_anim_model("_actor_03", "tag_origin", "fullbody_usmc_ar", undefined, "wpn_rex_wm_ar_mike4");
        break;
      case #"hash_719417cb1de832b6":
        level.var_f6e1358f685fc2d[0] = self.linktoent spawn_anim_model("_actor_01", "tag_origin", "fullbody_usmc_ar", undefined, "wpn_rex_wm_ar_mike4");
        level.var_f6e1358f685fc2d[1] = self.linktoent spawn_anim_model("_actor_02", "tag_origin", "fullbody_usmc_ar", undefined, "wpn_rex_wm_ar_mike4");
        break;
      case #"hash_23209741b93850b5":
        break;
      case #"hash_900cb96c552c5e8e":
        level.var_f6e1358f685fc2d[0] = self.linktoent spawn_anim_model("_actor_01", "tag_origin", "fullbody_usmc_ar", undefined, "wpn_rex_wm_ar_mike4");
        break;
      case #"hash_6191aaef9f922f96":
        break;
      default:

        function_2cfa3590856018ad("<dev string:x6a1>", "<dev string:xf5>", "<dev string:x7aa>" + "<dev string:x522>" + var_ef65c94d0ec9997b, undefined);

        break;
    }
  }
}

function spawn_anim_model(animname, linkto_ent, body, head, weapon) {
  if(body == "random") {
    index = randomint(3);

    if(index == 0) {
      body = "fullbody_usmc_ar";
    } else if(index == 1) {
      body = "body_opforce_london_civ_1_1";
    } else if(index == 2) {
      body = "civ_london_male_2_5";
    }
  }

  actor = spawn("script_model", (0, 0, 0));
  actor setModel(body);

  if(isDefined(head)) {
    var_76ea7ec2e03b19fe = spawn("script_model", (0, 0, 0));
    var_76ea7ec2e03b19fe setModel(head);
    var_76ea7ec2e03b19fe linkTo(actor, "j_spine4", (0, 0, 0), (0, 0, 0));
    actor.head = var_76ea7ec2e03b19fe;
    actor thread utility::delete_on_death(var_76ea7ec2e03b19fe);
  }

  if(isDefined(weapon)) {
    actor_weapon = spawn("script_model", (0, 0, 0));
    actor_weapon setModel(weapon);
    actor_weapon linkTo(actor, "j_gun", (0, 0, 0), (0, 0, 0));
    actor thread utility::delete_on_death(actor_weapon);
    actor.weapon = actor_weapon;
  }

  actor.animname = animname;
  actor animation::setanimtree();

  if(isDefined(linkto_ent)) {
    thread utility::delete_on_death(actor);
    actor linkTo(self, linkto_ent, (0, 0, 0), (0, 0, 0));
  }

  return actor;
}

function function_e78ebc6876e1f416() {
  setomnvarforallclients("post_game_state", 19);
  setomnvar("ui_potg_intro_stage", 1);
  wait 0.1;
  setomnvar("ui_potg_intro_stage", 2);
}

function function_bfe1d46eb1d3f070(potginfo) {
  function_b5705a8afd15dad9(potginfo.spectateentity, potginfo.firstweapon);
}

function function_b5705a8afd15dad9(var_a637d39c187d8f0b, weaponobj) {
  function_2cfa3590856018ad("<dev string:x396>", "<dev string:x1da>", "<dev string:x7e9>" + "<dev string:x801>" + var_a637d39c187d8f0b.name + "<dev string:x812>" + (isDefined(weaponobj) ? weaponobj.basename : "<dev string:x2c9>") + "<dev string:x823>" + (isDefined(var_a637d39c187d8f0b.currentweapon) ? var_a637d39c187d8f0b.currentweapon.basename : "<dev string:x2c9>"), undefined);

  if(isDefined(var_a637d39c187d8f0b) && isDefined(weaponobj)) {
    if(var_a637d39c187d8f0b.currentweapon != weaponobj) {
      if(var_a637d39c187d8f0b hasweapon(weaponobj)) {
        var_a637d39c187d8f0b inventory_utility::domonitoredweaponswitch(weaponobj, 1, 1, 1);
      } else {
        var_a637d39c187d8f0b inventory_utility::_giveweapon(weaponobj, undefined, undefined, 1);
        var_a637d39c187d8f0b inventory_utility::domonitoredweaponswitch(weaponobj, 1, 1, 1);
      }

      weapon::fixupplayerweapons(var_a637d39c187d8f0b, weaponobj);
    }

    if(getdvarint(@ "hash_a8d6f0b654204b81", 0)) {
      maxammo = weaponmaxammo(weaponobj);
      var_a637d39c187d8f0b setweaponammoclip(weaponobj, maxammo);
    }

    if(isbot(var_a637d39c187d8f0b)) {
      var_a637d39c187d8f0b botsetflag("ignore_script_weapon", 0);
    }
  }
}

function function_ed78e7dbba9ceb4() {
  while(true) {
    waitframe();
    var_7db748a274897590 = getdvarint(@ "hash_9b6a4e59cbc55f70", 0);

    if(!level.showingfinalkillcam && (getdvarint(@ "potg", 0) == 1 || var_7db748a274897590)) {
      setDvar(@ "hash_d83fc9b879efa62", 0);
      setDvar(@ "potg", 0);
      setDvar(@ "hash_a8d6f0b654204b81", 1);
      level function_bf43b24418221d35(var_7db748a274897590);

      foreach(player in level.players) {
        level thread game_utility::fadetoblackforplayer(player, 0, 0.5);
      }

      setDvar(@ "hash_a8d6f0b654204b81", 0);
    }

    if(!level.showingfinalkillcam && getdvarint(@ "hash_91ea920a88eca93a", 0) == 1) {
      setDvar(@ "hash_91ea920a88eca93a", 0);
      setDvar(@ "hash_a8d6f0b654204b81", 1);
      level function_b86cb71f27b91f74();

      foreach(player in level.players) {
        level thread game_utility::fadetoblackforplayer(player, 0, 0.5);
      }

      setDvar(@ "hash_a8d6f0b654204b81", 0);
    }
  }
}

function private function_bf43b24418221d35(var_7db748a274897590) {
  var_a637d39c187d8f0b = gamelogic_mp::gethostplayer(1);
  firstweapon = potg::function_296c5de29e610d83(var_a637d39c187d8f0b, var_a637d39c187d8f0b.currentweapon);
  function_b5705a8afd15dad9(var_a637d39c187d8f0b, firstweapon);
  firstweapon = var_a637d39c187d8f0b.currentweapon;
  var_8a5595cb6e53a5be = potg::getweapontype(firstweapon);

  function_2cfa3590856018ad("<dev string:x834>", "<dev string:x1da>", "<dev string:x839>" + "<dev string:x3b7>" + var_a637d39c187d8f0b.name + "<dev string:x3c6>" + (isDefined(firstweapon) ? firstweapon.basename : "<dev string:x2c9>") + "<dev string:x858>" + var_8a5595cb6e53a5be, undefined);

  if(var_7db748a274897590 == 1) {
    var_d84cf7e7a8293ceb = potg::function_f3e3504d21033a7(var_8a5595cb6e53a5be);

    for(var_f14f4382f9da2832 = 0; var_f14f4382f9da2832 < var_d84cf7e7a8293ceb; var_f14f4382f9da2832++) {
      level function_28956980289101e5(var_a637d39c187d8f0b, firstweapon, 0, var_f14f4382f9da2832);
    }

    return;
  }

  level function_28956980289101e5(var_a637d39c187d8f0b, firstweapon, 0);
}

function private function_b86cb71f27b91f74() {
  potginfo = potg::getfinalpotginfo();

  if(!isDefined(potginfo)) {
    function_2cfa3590856018ad("<dev string:x834>", "<dev string:x9c>", "<dev string:x867>", undefined);

    return;
  }

  function_2cfa3590856018ad("<dev string:x834>", "<dev string:x1da>", "<dev string:x8ab>" + "<dev string:x3b7>" + (isDefined(potginfo.spectateentity) ? potginfo.spectateentity.name : "<dev string:x2c9>") + "<dev string:x3c6>" + (isDefined(potginfo.firstweapon) ? potginfo.firstweapon.basename : "<dev string:x2c9>"), undefined);

  function_bfe1d46eb1d3f070(potginfo);
  level function_4fdbde962ed80391(potginfo);
}

# /