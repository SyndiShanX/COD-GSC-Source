/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_48f7971d29c18fe.gsc
*********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_35ea2ad71d73089b;
#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using script_56e2519a4d33f9a2;
#using script_6995a3eb7d571a9f;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace supply_sweep;

function autoexec main() {
  level thread init();
}

function private function_db4f13cb198b13c8() {
  return getdvarint(@ "hash_ae6a45f480e3b2dc", 20);
}

function init() {
  while(!isDefined(level.killstreaksetups)) {
    wait 1;
  }

  waitframe();
  killstreaks::registerkillstreak("supply_sweep", &function_c50b6b09e6f6a4ae);
  initdialog();
  level thread initteamdata();
  level.var_a2d3f4cb7c0e8b18 = &function_93a459169f856ead;
  level.var_89f506c557c1f41b = throttle::throttle_initialize("supply_sweep", getdvarint(@ "hash_835fa7d7058630f5", 15));
}

function initdialog() {
  game["dialog"]["supply_sweep_start"] = "spsw_empp_ssst";
  game["dialog"]["supply_sweep_end"] = "spsw_empp_ssen";
}

function initteamdata() {
  waitframe();
  flags::function_2f3408423ccc9b2e("prematch_fade_done");

  for(i = 0; i < level.teamnamelist.size; i++) {
    level.teamdata[level.teamnamelist[i]]["activeSupplySweeps"] = [];
    level.teamdata[level.teamnamelist[i]]["supplySweepEndTime"] = 0;
    level.teamdata[level.teamnamelist[i]]["numSupplySweepKillstreakStarted"] = 0;
  }
}

function function_c50b6b09e6f6a4ae(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  bundle = level.streakglobals.streakbundles["supply_sweep"];

  if(isDefined(bundle) && isDefined(bundle.deployweaponname)) {
    playgestureresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, makeweapon(bundle.deployweaponname));
  } else {
    playgestureresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, makeweapon("ks_gesture_phone_mp"));
  }

  if(!playgestureresult) {
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  level thread function_e089a310c4261cde(self, streakinfo, undefined, function_db4f13cb198b13c8());
  return true;
}

function function_65cf3414fb39a57e(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!streakinfo.var_cb18b511dd986f1) {
    deployweapon = "ks_gesture_generic_mp";
    deployresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, makeweapon(deployweapon));

    if(!deployresult) {
      return false;
    }
  }

  return true;
}

function isactive(team) {
  var_dae2887d7f2f3ff7 = 0;

  if(isDefined(level.teamdata[team]["activeSupplySweeps"])) {
    var_dae2887d7f2f3ff7 = level.teamdata[team]["activeSupplySweeps"].size > 0;
  }

  return var_dae2887d7f2f3ff7;
}

function function_e089a310c4261cde(owner, streakinfo, isnonkillstreak, var_8a8911058f010d5b, var_13c000c17fd2d6b4 = &utility::sum) {
  team = owner.team;
  throttle::throttle_wait_in_queue(level.var_89f506c557c1f41b, {});

  if(!isDefined(owner)) {
    return;
  }

  assert(arraycontains(level.teamnamelist, team), "<dev string:x24>" + team + "<dev string:x2a>");
  assert(isDefined(level.teamdata[team]["<dev string:x43>"]), "<dev string:x56>" + team + "<dev string:x69>");
  function_691cf1a30defbe91(team);

  if(!isnonkillstreak) {
    function_79ce5b545e5e2cc2(owner, team, streakinfo);
  }

  var_dae2887d7f2f3ff7 = isactive(team);
  effectendtime = undefined;

  if(var_dae2887d7f2f3ff7) {
    remainingduration = level.teamdata[team]["supplySweepEndTime"] - gettime();
    effectendtime = gettime() + [[var_13c000c17fd2d6b4]](remainingduration, var_8a8911058f010d5b * 1000);
  } else {
    effectendtime = gettime() + var_8a8911058f010d5b * 1000;
  }

  level.teamdata[team]["activeSupplySweeps"][level.teamdata[team]["activeSupplySweeps"].size] = streakinfo;
  level.teamdata[team]["supplySweepEndTime"] = effectendtime;
  allteammembers = teams::getteamdata(team, "players");

  foreach(player in allteammembers) {
    if(isDefined(player) && !player br_public::playeriszombie()) {
      player function_7c4e2042ed34369b(1);
      player playsoundtoplayer("activate_supply_sweep", player);
    }
  }

  var_6a1e165483a96239 = level.teamdata[team]["activeSupplySweeps"].size >= 3;
  function_f3b0904f7083cbd0(var_6a1e165483a96239, team);
  secondstowait = max((effectendtime - gettime()) / 1000, 0.1);
  utility::waittill_any_timeout(secondstowait, "game_ended");
  level.teamdata[team]["activeSupplySweeps"] = arrayremove(level.teamdata[team]["activeSupplySweeps"], streakinfo);
  var_6a1e165483a96239 = level.teamdata[team]["activeSupplySweeps"].size >= 3;
  function_f3b0904f7083cbd0(var_6a1e165483a96239, team);
  var_81ea780357577bb = level.teamdata[team]["activeSupplySweeps"].size == 0;

  if(var_81ea780357577bb) {
    allteammembers = teams::getteamdata(team, "players");

    foreach(player in allteammembers) {
      if(isDefined(player)) {
        player function_7c4e2042ed34369b(0);
      }
    }
  } else {
    while(!var_81ea780357577bb && !level.gameended) {
      effectendtime = level.teamdata[team]["supplySweepEndTime"];
      secondstowait = max((effectendtime - gettime()) / 1000, 0.1);
      utility::waittill_any_timeout(secondstowait, "game_ended");
      var_81ea780357577bb = level.teamdata[team]["activeSupplySweeps"].size == 0;
    }
  }

  if(!isnonkillstreak) {
    function_aa1cc60eef341c21(owner, team, streakinfo);
  }
}

function function_79ce5b545e5e2cc2(owner, team, streakinfo) {
  assert(isDefined(team), "<dev string:x99>");

  if(utility::issharedfuncdefined(#"killstreak", #"logkillstreakevent")) {
    self[[utility::getsharedfunc(#"killstreak", #"logkillstreakevent")]](streakinfo.streakname, owner.origin);
  }

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    level thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_supply_sweep", owner);
  }

  owner thread points::doscoreevent(#"hash_4364420a73e868da");

  if(!level.gameended) {
    function_e6891cad65df5b49(team, "supply_sweep_start");
  }

  level.teamdata[team]["numSupplySweepKillstreakStarted"]++;
}

function function_aa1cc60eef341c21(owner, team, streakinfo) {
  assert(isDefined(team), "<dev string:xc7>");
  level.teamdata[team]["numSupplySweepKillstreakStarted"]--;

  if(level.teamdata[team]["numSupplySweepKillstreakStarted"] == 0 && !level.gameended) {
    function_e6891cad65df5b49(team, "supply_sweep_end");
  }

  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });

  if(owner && streakinfo) {
    owner killstreak_utility::recordkillstreakendstats(streakinfo);
  }

  if(utility::issharedfuncdefined(#"player", #"printgameaction")) {
    [[utility::getsharedfunc(#"player", #"printgameaction")]]("<dev string:xf3>" + streakinfo.streakname, owner);
  }
}

function function_7250f59fc23b7f97(player) {
  streakinfo = killstreak_utility::createstreakinfo("supply_sweep", player);
  level thread function_e089a310c4261cde(player, streakinfo, 1, function_db4f13cb198b13c8());
  return true;
}

function function_93a459169f856ead(var_e7c7d40e4d4c81c2) {
  foreach(name, team in level.teamdata) {
    foreach(teammate in level.teamdata[name]["alivePlayers"]) {
      if(player::isreallyalive(teammate) && !teammate br_public::isplayerinorgoingtogulag()) {
        streakinfo = killstreak_utility::createstreakinfo("supply_sweep", teammate);
        level thread function_e089a310c4261cde(teammate, streakinfo, 1, var_e7c7d40e4d4c81c2, &utility::maximum);
        break;
      }
    }
  }
}

function function_f3b0904f7083cbd0(isenabled, team) {
  allteammembers = teams::getteamdata(team, "players");

  foreach(player in allteammembers) {
    if(isDefined(player) && !player br_public::playeriszombie()) {
      player function_30eb58c92fa063f0(isenabled);
    }
  }
}

function function_691cf1a30defbe91(team) {
  level notify("jump_master_supply_sweep_stop" + team);
  allteammembers = teams::getteamdata(team, "players");

  foreach(player in allteammembers) {
    if(isDefined(player)) {
      player function_60bef132ba2bfe60(0);
    }
  }
}

function function_e6891cad65df5b49(team, dialog) {
  if(level.disableannouncer) {
    return;
  }

  if(!isDefined(game["dialog"][dialog])) {
    println("<dev string:x107>" + dialog + "<dev string:x10f>");
    return;
  }

  soundname = "dx_br_brdm_" + game["dialog"][dialog];
  teamplayers = level.teamdata[team]["players"];

  foreach(player in teamplayers) {
    thread function_52e013add1a37cae(soundname, dialog, player, 1, 0);
  }
}

function function_52e013add1a37cae(soundname, dialog, player, var_e944a8561f21b5fc, allowdead, delay) {
  level endon(#"game_ended");

  if(!isDefined(player)) {
    return;
  }

  player endon(#"death_or_disconnect");

  if(!isalive(player) && !allowdead) {
    return;
  }

  if(player br_public::modeplayerskipdialog(dialog, var_e944a8561f21b5fc)) {
    return;
  }

  if(isDefined(soundname)) {
    soundname = tolower(soundname);
    soundlength = lookupsoundlength(soundname, 1) / 1000;

    if(isDefined(delay)) {
      wait delay;
    }

    player queuedialogforplayer(#"queue1", soundname, dialog, soundlength);
  }
}