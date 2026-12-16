/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\calloutmarkerping.gsc
********************************************/

#using script_14d76aa023628152;
#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_item_database.gsc;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using script_7af4b8f37e520205;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_roads;
#using scripts\common\weapon;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;

#namespace calloutmarkerping;

function function_a4cd27791f4eb219() {
  function_2eeea36a3f3d12();

  if(level.calloutmarkerping.var_3b6cf60231451814) {
    level callback::add(#"player_connect", &function_229c88a4c3768378);
  }

  if(getdvarint(@ "hash_d3174ac55ae9bad2")) {
    level thread function_baea9b70705ba83b();
  }

  level thread function_15b4a8021dd45caf();

  if(level.gamemodebundle.var_997e23cc9233062d) {
    scriptable::scriptable_addusedcallback(&function_2f14ede369dce7cd);
  }
}

function private function_2f14ede369dce7cd(instance, part, state, player, bautouse, usestring) {
  instance function_608710c894185549(player, 1);

  if(isent(instance.entity) && instance.entity vehicle::is_vehicle()) {
    player notify("forced_kill_callout_" + instance.entity getentitynumber());
  }
}

function function_685616faafc106cd() {
  var_776f96068ea148ad = level.gametypebundle.calloutmarkerpingsettings ?? undefined;

  if(!isDefined(var_776f96068ea148ad)) {
    gamemodebundle = level.gamemodebundle ?? getgamemodescriptbundle();
    var_776f96068ea148ad = gamemodebundle.calloutmarkerpingsettings ?? undefined;

    if(!isDefined(var_776f96068ea148ad)) {
      projectscriptbundle = level.projectbundle ?? getprojectscriptbundle();
      var_776f96068ea148ad = projectscriptbundle.calloutmarkerpingsettings ?? undefined;
    }

    return getscriptbundle("calloutmarkerpingsettings:" + var_776f96068ea148ad);
  }

  return getscriptbundle(var_776f96068ea148ad);
}

function function_2eeea36a3f3d12() {
  var_8debd17a9da7ae1 = function_685616faafc106cd();

  if(!isDefined(var_8debd17a9da7ae1)) {
    return;
  }

  assert(!isDefined(level.calloutmarkerping));
  level.calloutmarkerping = spawnStruct();
  level.calloutmarkerping.lootidpings = var_8debd17a9da7ae1.lootidpings;
  level.calloutmarkerping.var_d25db4d8e1c32bad = var_8debd17a9da7ae1.var_d25db4d8e1c32bad;
  level.calloutmarkerping.var_3b6cf60231451814 = var_8debd17a9da7ae1.var_3b6cf60231451814;
  level.calloutmarkerping.var_b41266c97bfb092c = var_8debd17a9da7ae1.var_b41266c97bfb092c;
  level.calloutmarkerping.var_8014802dd81e900c = var_8debd17a9da7ae1.var_8014802dd81e900c;
  level.calloutmarkerping.var_a322e0a48564c075 = var_8debd17a9da7ae1.var_a322e0a48564c075;
  level.calloutmarkerping.var_8a44dad9113d5972 = var_8debd17a9da7ae1.var_8a44dad9113d5972;
  level.calloutmarkerping.var_67d542069cffe312 = var_8debd17a9da7ae1.var_67d542069cffe312;
  level.calloutmarkerping.var_7dad33dc75610e40 = var_8debd17a9da7ae1.var_7dad33dc75610e40;
  level.calloutmarkerping.var_1a5688f73c38cd17 = var_8debd17a9da7ae1.var_1a5688f73c38cd17;
  level.calloutmarkerping.var_43cb811f8da2ebf = var_8debd17a9da7ae1.var_43cb811f8da2ebf;
  level.calloutmarkerping.var_6813a49858513c99 = var_8debd17a9da7ae1.var_6813a49858513c99;
  level.calloutmarkerping.var_46e3e5c01e080e76 = var_8debd17a9da7ae1.var_46e3e5c01e080e76;
  level.calloutmarkerping.var_1b35316c6e7faf23 = var_8debd17a9da7ae1.var_1b35316c6e7faf23;
  level.calloutmarkerping.var_a6b600bf191f7c69 = var_8debd17a9da7ae1.var_a6b600bf191f7c69;
  level.calloutmarkerping.var_99f5e69420e0dc29 = var_8debd17a9da7ae1.var_99f5e69420e0dc29;
  level.calloutmarkerping.var_f62f563b629e03d5 = var_8debd17a9da7ae1.var_f62f563b629e03d5;
  level.calloutmarkerping.var_1ff8f50c47a4263e = var_8debd17a9da7ae1.var_1ff8f50c47a4263e;
  level.calloutmarkerping.var_5ab46aa76d3b8fae = var_8debd17a9da7ae1.var_5ab46aa76d3b8fae;
  level.calloutmarkerping.var_2b6fe1fe666bb60d = var_8debd17a9da7ae1.var_2b6fe1fe666bb60d;
  level.calloutmarkerping.var_a13bd047242d1632 = var_8debd17a9da7ae1.var_a13bd047242d1632;
}

function private function_40df08cd2d68aaf2(pingindex, targetingenemy, playvo, var_aa11126df273b6e) {
  player = self;
  player function_7c0ee9d4b604e6d6(pingindex);

  if(!isDefined(targetingenemy.origin)) {
    return;
  }

  if(var_aa11126df273b6e) {
    dangerpos = targetingenemy.origin;
  } else {
    dangerzoffset = level.calloutmarkerping.var_b41266c97bfb092c;
    dangerpos = targetingenemy.origin + (0, 0, dangerzoffset);
  }

  var_2d515e25c568f2b3 = function_1bf3a084cfe14025(4);
  newpingindex = player function_a3f0d6526c09f579(var_2d515e25c568f2b3, dangerpos);

  if(isDefined(newpingindex)) {
    if(playvo) {
      if(isenemy(targetingenemy, self) && (isPlayer(targetingenemy) || isbot(targetingenemy))) {
        if(!player::isreallyalive(targetingenemy)) {
          if(utility::issharedfuncdefined(#"sound", #"trysaylocalsound")) {
            level thread[[utility::getsharedfunc(#"sound", #"trysaylocalsound")]](player, #"ping_enemy_killed");
          }
        }
      }
    }

    player thread predicted_timeout(newpingindex);
    function_d0c9142e4fc396b("Decay to Danger | oldPingIndex: " + pingindex + " | newPingIndex: " + newpingindex);
  }
}

function private function_d0c9142e4fc396b(message) {
  if(getdvarint(@ "hash_8e929bf8a335ac41", 0)) {
    logstring("<dev string:x24>" + message + "<dev string:x40>" + gettime());
  }
}

function function_b658b8c35408496a(var_6675b0888e2dbc2) {
  return var_6675b0888e2dbc2 == function_1bf3a084cfe14025(5);
}

function private function_e017734603d9cc3a(var_6675b0888e2dbc2) {
  return var_6675b0888e2dbc2 == function_1bf3a084cfe14025(17) || var_6675b0888e2dbc2 == function_1bf3a084cfe14025(18);
}

function private function_2c54e299556d3115(var_6675b0888e2dbc2) {
  return var_6675b0888e2dbc2 == function_1bf3a084cfe14025(19);
}

function private function_6fb215412d4f2585(var_6675b0888e2dbc2) {
  return var_6675b0888e2dbc2 == function_1bf3a084cfe14025(4);
}

function private function_b3c77a671d251a32(player, var_6675b0888e2dbc2, calloutentity) {
  if(isDefined(calloutentity) && calloutentity vehicle::is_vehicle()) {
    if(isvehicleoccupiedbyenemy(calloutentity, player.team)) {
      return false;
    }
  }

  if(function_b658b8c35408496a(var_6675b0888e2dbc2) || function_6fb215412d4f2585(var_6675b0888e2dbc2)) {
    return false;
  }

  if(function_5914ffcc17ccd58(var_6675b0888e2dbc2) == 0) {
    return false;
  }

  return true;
}

function private function_d58ed16421335680(pingindex, calloutentity) {
  player = self;
  var_6675b0888e2dbc2 = player function_689a4266a29aac13(pingindex);
  assert(function_4838d0aa6e70099f(var_6675b0888e2dbc2));
  waittime = function_5914ffcc17ccd58(var_6675b0888e2dbc2);

  if(isbrgamemode() && level.calloutmarkerping.var_3b6cf60231451814 && waittime != 0) {
    if(function_b3c77a671d251a32(player, var_6675b0888e2dbc2, calloutentity) && player.var_1f7dfa10230afa88) {
      squad = teams::getsquadmates(player.team, player.sessionsquadid);

      foreach(squadmate in squad) {
        if(squadmate.customPingDurationEnabled == 2) {
          waittime = 0;
          break;
        }

        if(squadmate.customPingDurationEnabled && squadmate.var_6793010c02e4ac69 > waittime) {
          waittime = squadmate.var_6793010c02e4ac69;
        }
      }
    }
  }

  if(function_4095a4f8e53eb368(var_6675b0888e2dbc2)) {
    if(isDefined(calloutentity) && isenemy(calloutentity, player) && level.calloutmarkerping.var_a322e0a48564c075) {
      if(isagent(calloutentity)) {
        waittime = level.calloutmarkerping.var_1a5688f73c38cd17;
      } else if(game_utility::function_d3f8957534dc62af()) {
        waittime = level.calloutmarkerping.var_6813a49858513c99;
      } else if(isDefined(level.lootleaders) && game_utility::getgametype() == "kingslayer" && arraycontains(level.lootleaders, calloutentity)) {
        waittime = level.calloutmarkerping.var_43cb811f8da2ebf;
      }
    }
  }

  return waittime;
}

function private function_229c88a4c3768378(params) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(isbrgamemode() && isDefined(self)) {
    utility::function_e16c621f95fe3acf(&function_e4ea1bcca7f7128b, ["customPingDurationEnabled", "pingDurationOption"]);
    self.customPingDurationEnabled = self.pers["sharedGamerProfiles"]["customPingDurationEnabled"];

    if(self.customPingDurationEnabled == 2) {
      self.var_6793010c02e4ac69 = 0;
    } else {
      self.var_6793010c02e4ac69 = self.pers["sharedGamerProfiles"]["pingDurationOption"];
    }
  }

  function_b24e57ff9f4f52ad(self);
}

function private function_b24e57ff9f4f52ad(player) {
  squad = teams::getsquadmates(player.team, player.sessionsquadid);
  var_7fc08c66a25906d9 = 0;

  foreach(teammate in squad) {
    if(teammate.customPingDurationEnabled) {
      var_7fc08c66a25906d9 = 1;
      break;
    }
  }

  foreach(teammate in squad) {
    teammate.var_1f7dfa10230afa88 = var_7fc08c66a25906d9;
  }
}

function private function_e4ea1bcca7f7128b(unused) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self.customPingDurationEnabled = self.pers["sharedGamerProfiles"]["customPingDurationEnabled"];

  if(self.customPingDurationEnabled == 2) {
    self.var_6793010c02e4ac69 = 0;
  } else {
    self.var_6793010c02e4ac69 = self.pers["sharedGamerProfiles"]["pingDurationOption"];
  }

  function_b24e57ff9f4f52ad(self);
}

function private function_f883cb443d88eff5(pingcategory) {
  player = self;

  if(isDefined(player)) {
    for(pingindex = 0; pingindex < 10; pingindex++) {
      isowner = player isowner(pingindex);

      if(isowner && pingcategory == player function_402743018eee4a97(pingindex)) {
        return pingindex;
      }
    }
  }
}

function function_880706287a0f41fe() {
  player = self;
  pingindex = undefined;

  if(player function_1743167cf709c188(4)) {
    pingindex = player function_f883cb443d88eff5(4);
  } else if(player function_1743167cf709c188(5)) {
    pingindex = player function_f883cb443d88eff5(5);
  }

  return pingindex;
}

function predicted_timeout(pingindex) {
  if(!isDefined(pingindex)) {
    return;
  }

  player = self;
  assert(player isowner(pingindex));
  player notify("predictiveCalloutResetTimeout_" + pingindex);
  var_6675b0888e2dbc2 = player function_689a4266a29aac13(pingindex);
  level endon(#"game_ended");
  player endon(#"disconnect");
  player endon("predictiveCalloutResetTimeout_" + pingindex);
  player endon("predictiveCalloutClear_" + pingindex);
  targetingenemy = undefined;
  var_ad1de3c0aad4c4ef = 0;
  calloutentity = player calloutmarkerping_getEnt(pingindex);

  if(function_4095a4f8e53eb368(var_6675b0888e2dbc2)) {
    if(isDefined(calloutentity)) {
      var_ad1de3c0aad4c4ef = level.calloutmarkerping.var_a322e0a48564c075;

      if(var_ad1de3c0aad4c4ef && isenemy(calloutentity, player)) {
        targetingenemy = calloutentity;
      }

      if(calloutentity vehicle::is_vehicle()) {
        player thread function_7ed535eadcb02974(pingindex, calloutentity);
      } else if(function_b658b8c35408496a(var_6675b0888e2dbc2) && level.calloutmarkerping.var_8a44dad9113d5972) {
        player thread function_f6f35d6a067ae17d(pingindex, calloutentity);
      } else if(isplunderextract(calloutentity)) {
        player thread function_56ba20e4a3880f55(pingindex, calloutentity);
      }

      player thread function_cf0846e552a84a6d(pingindex, calloutentity);
    }
  } else if(function_4c1b7cae739d9840(var_6675b0888e2dbc2)) {
    player thread function_29ccf2e3d1394014(pingindex, calloutentity);

    if(function_503aec6cae121b5e(var_6675b0888e2dbc2)) {
      var_d7704f0763be06c0 = utility::function_e153375527829ec3(calloutentity.origin, "undefined", "CalloutMarkerPing: " + ": calloutEntity is undefined");
      var_dd297b7c25f0210e = "buystation_kill_callout_" + var_d7704f0763be06c0;
      player thread function_3c501da3379eca0a(player, pingindex, undefined, [var_dd297b7c25f0210e], undefined);

      if(!player isspectatingplayer()) {
        player thread function_5eb1d042d1816e5(pingindex);
      }
    }

    if(level.gamemodebundle.var_fb64d8e570987612 && calloutentity.var_42ad2e0f6b95770c.size) {
      player thread function_9fd0d821f6f15ec5(calloutentity, pingindex);
    }
  } else if(function_be8ce2357ee35e38(var_6675b0888e2dbc2)) {
    objectivekey = player function_18dfd51995213633(pingindex);

    if(function_1e0f93cb4c76c4e5(objectivekey)) {
      player thread function_29ccf2e3d1394014(pingindex, calloutentity);
    }

    player thread function_cc9f870e186699b2(pingindex, objectivekey);
  } else if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(6)) {
    gscobjectiveid = self calloutmarkerping_getgscobjectiveindex(pingindex);
    assert(isint(gscobjectiveid));

    if(gscobjectiveid == -1) {
      assertmsg("<dev string:x4a>" + "<dev string:x5e>");
      function_7c0ee9d4b604e6d6(pingindex);
    } else {
      player thread function_8a4d6dcfa97e09b9(pingindex, gscobjectiveid);
      player thread function_cc9f870e186699b2(pingindex, gscobjectiveid);
    }
  } else if(function_9bd60fbf1b0a82e7(var_6675b0888e2dbc2)) {
    player thread function_29ccf2e3d1394014(pingindex, calloutentity);
    player thread function_22590e3bb8fc520f(pingindex);
  } else if(function_d929a855518b925a(var_6675b0888e2dbc2)) {
    if(level.calloutmarkerping.var_1ff8f50c47a4263e) {
      player thread function_4d79a8423ef31d0f(pingindex);
    }
  }

  waittime = player function_d58ed16421335680(pingindex, calloutentity);

  if(isbrgamemode() && level.calloutmarkerping.var_3b6cf60231451814 && !level.brgametype.issolos && player.var_1f7dfa10230afa88) {
    thread function_e71b2929741ec776(pingindex, waittime, player, calloutentity);
  }

  if(level.gamemodebundle.var_11f97ce1a2b39433) {
    player thread function_5caad5f73686f102(pingindex);
  }

  function_d0c9142e4fc396b("Setup Timeout | wait: " + waittime + " | pingIndex: " + pingindex + " | assetNCSIndex: " + var_6675b0888e2dbc2);

  if(!isDefined(waittime) || waittime == 0 || isDefined(calloutentity) && calloutentity.var_e4e66074b6c12aa5) {
    return;
  }

  player thread watchplayerdeathordisconnect(pingindex);
  wait waittime;

  if(isDefined(player) && isalive(targetingenemy) && function_b658b8c35408496a(var_6675b0888e2dbc2) && var_ad1de3c0aad4c4ef) {
    player thread function_40df08cd2d68aaf2(pingindex, targetingenemy);
    return;
  }

  function_d0c9142e4fc396b("Ping Timeout | pingIndex: " + pingindex + " | assetNCSIndex: " + var_6675b0888e2dbc2);

  if(isDefined(calloutentity) && isDefined(calloutentity.var_488526e1eed488ac[player getentitynumber()])) {
    calloutentity.var_488526e1eed488ac[player getentitynumber()] = undefined;
  }

  player function_7c0ee9d4b604e6d6(pingindex);
}

function private function_1db6157b09195dcd() {
  player = self;

  for(pingindex = 0; pingindex < 10; pingindex++) {
    isowner = player isowner(pingindex);

    if(isowner && player calloutmarkerping_getactive(pingindex)) {
      return true;
    }
  }

  return false;
}

function private function_46034140259fdc19() {
  pingowner = self;
  level endon(#"game_ended");
  pingowner endon(#"disconnect");

  while(true) {
    pingowner waittill(#"luinotifyserver", notification, var_8ac4d9c5c89dd24e, arg1);

    if(!(isDefined(notification) && isDefined(var_8ac4d9c5c89dd24e))) {
      continue;
    }

    pingowner function_f1e90ace095a0aa(notification, var_8ac4d9c5c89dd24e, arg1);
  }
}

function event_handler[event_876defc840161939] function_f1e90ace095a0aa(notification, var_8ac4d9c5c89dd24e, arg1) {
  assert(isDefined(notification));
  pingowner = self;

  switch (notification) {
    case #"hash_bf30d88fa3f51a24":
      pingowner function_d0c9cf62476247c8(var_8ac4d9c5c89dd24e);
      break;
    case #"hash_8848543b86c481ce":
      pingowner function_476f9fd6a624bef2(var_8ac4d9c5c89dd24e, arg1, 0);
      break;
    case #"hash_48958d4f7bdc5cca":
      pingowner function_476f9fd6a624bef2(var_8ac4d9c5c89dd24e, arg1, 1);
      break;
    case #"hash_58db4293949d3d7e":
      var_7b4457d1f275202d = getentbynum(arg1);
      assert(isPlayer(var_7b4457d1f275202d));
      pingowner function_a26ec6bad4d47bc2(var_8ac4d9c5c89dd24e, var_7b4457d1f275202d);
      break;
    case #"hash_40d28501f6704035":
      var_7b4457d1f275202d = getentbynum(arg1);
      assert(isPlayer(var_7b4457d1f275202d));
      pingowner function_d02507dfb75e6e90(var_8ac4d9c5c89dd24e, var_7b4457d1f275202d);
      break;
    case #"hash_11ea00e1a93830a7":
      pingowner function_d45334eb63d913e(var_8ac4d9c5c89dd24e);
      break;
    case #"hash_5c8ca9abdd242c53":
      pingowner function_177516fd2f972d05();
      break;
    case #"hash_3bb96ecec88eb830":
      pingowner function_177516fd2f972d05();
      pingowner function_effed1f0a3864f36();
      break;
    case #"hash_f17ec76eaa0b19da":
      pingowner function_6502d098804c6a1a(var_8ac4d9c5c89dd24e);
      break;
    case #"hash_7235872539b9e722":
      function_8bab7aa83d4f2b9d(pingowner, var_8ac4d9c5c89dd24e);
      break;
    case #"hash_5086fa44856f3427":
      pingowner[[utility::getsharedfunc(#"hash_fb082228bd250cbc", #"hash_904145ff10aa8bea")]]();
      break;
    case #"hash_3fe3f4975cc1fe19":
      if([[utility::getsharedfunc(#"hash_d93593ad5fed1f13", #"hash_15e059983d3f6bc5")]](pingowner)) {
        [[utility::getsharedfunc(#"hash_d93593ad5fed1f13", #"hash_c0d06cd7473e93f3")]](pingowner, var_8ac4d9c5c89dd24e);
      }

      break;
    case #"hash_fa91676024244175":
      pingowner.var_e41f884506713f4c = var_8ac4d9c5c89dd24e;
      break;
    default:
      return;
  }

  logmessage = "Notification ( " + notification + " )" + (isDefined(var_8ac4d9c5c89dd24e) ? " | arg0: " + var_8ac4d9c5c89dd24e : "") + (isDefined(arg1) ? " | arg1: " + arg1 : "");
  function_d0c9142e4fc396b(logmessage);
  pingowner utility::callsharedfunc(#"hash_bd51c0eb64757b15", #"hash_8e3aa0d7f8e95e22", notification, var_8ac4d9c5c89dd24e, arg1);
  pingowner notify(#"hash_4c899cfd503a471b", notification, var_8ac4d9c5c89dd24e, arg1);
}

function initplayer() {
  player = self;

  if(!isDefined(player.calloutmarkerpingvohandlerpool)) {
    player.calloutmarkerpingvohandlerpool = [];
  }

  if(!isDefined(player.var_38ee8d53e19aaa4e)) {
    player.var_38ee8d53e19aaa4e = [];
  }

  player thread function_46034140259fdc19();
}

function function_a37b3b832903bf3f(ent) {
  if(isDefined(ent.bossinstance)) {
    ent = ent.bossinstance;
  }

  if(!isDefined(ent)) {
    return false;
  }

  if(!isDefined(ent.bossname)) {
    return false;
  }

  if(ent.bossname == "") {
    return false;
  }

  return true;
}

function private isenemy(ent, player) {
  if(!isent(ent)) {
    return false;
  }

  if(!isPlayer(ent) && !isagent(ent)) {
    return false;
  }

  if(!isDefined(ent.team)) {
    return false;
  }

  if(ent.team == "neutral" || ent.team == "civilian") {
    return false;
  }

  return ent.team != player.team;
}

function private function_7103870fdc5cd43b(ent, player) {
  if(!(isDefined(ent) && isDefined(player))) {
    return;
  }

  if(!isDefined(player.var_c45b5553c36a0755)) {
    player.var_c45b5553c36a0755 = [];
  }

  player.var_c45b5553c36a0755[ent getentitynumber()] = gettime();
  ent.var_72e7e9c4c9473c04[player.team] = gettime();
}

function private isplunderextract(ent) {
  if(!isDefined(ent)) {
    return 0;
  }

  if(!isDefined(ent.model)) {
    return 0;
  }

  if(!isent(ent)) {
    return issubstr(ent.type, "brloot_plunder_extraction");
  }

  return ent.model == "military_skyhook_far_plunder" || ent.model == "military_skyhook_far";
}

function private isdropcrate(ent) {
  if(!isDefined(ent)) {
    return false;
  }

  if(!isent(ent)) {
    return false;
  }

  if(!isDefined(ent.cratetype)) {
    return false;
  }

  if(ent.isdropcrate) {
    return true;
  }

  return ent.cratetype == "battle_royale_chopper_loot" || ent.cratetype == "battle_royale_c130_loot" || ent.cratetype == "killstreak" || ent.cratetype == "battle_royale_juggernaut" || ent.cratetype == "juggernaut" || ent.cratetype == "manual_turret";
}

function private function_b6c86ee6aed10f59(ent) {
  return ent.equipmentref == "sound_veil_mp";
}

function private function_2e389ff3d88824fa(ent) {
  return ent.equipmentref == "sonar_pulse_mp";
}

function private function_705d2165f49444de(ent) {
  return ent.equipmentref == "equip_redeploy_drone_beacon";
}

function private function_fb0f1432c911904d(ent) {
  return ent.equipmentref == "equip_decon_station";
}

function private isairdrop(ent) {
  return isDefined(ent.streakinfo.airdroptype);
}

function private isweaponent(ent) {
  return isDefined(ent.classname) && isstartstr(ent.classname, "weapon");
}

function private iskiosk(ent) {
  if(!isDefined(ent)) {
    return false;
  }

  if(!ent getscriptableisloot()) {
    return false;
  }

  if(ent.type != "br_plunder_box") {
    return false;
  }

  return true;
}

function private isequipment(ent) {
  if(isagent(ent)) {
    return false;
  }

  if(!isDefined(ent)) {
    return false;
  }

  if(!isent(ent)) {
    return false;
  }

  return issubstr(ent.classname, "grenade") || issubstr(ent.classname, "c4_") || issubstr(ent.classname, "proximity_explosive_") || issubstr(ent.classname, "claymore_");
}

function private function_f49f4b43ae52ee8d(player, var_50db16bc68d7bcd5) {
  if(player iscodcaster() || player isspectatingplayer()) {
    return false;
  }

  if(!isalive(player)) {
    return false;
  }

  if(player.mapmarkermodeenabled && !isDefined(var_50db16bc68d7bcd5)) {
    return false;
  }

  if(player utility::isusingremote()) {
    return false;
  }

  return true;
}

function function_b50aafc2ba9127f4(lootid) {
  if(isDefined(level.var_2400b422ed778f5)) {
    return [[level.var_2400b422ed778f5]](lootid);
  }

  lootinfo = getlootiteminfofromid(lootid);
  itemsb = "calloutmarkerpingitem:" + lootinfo.itemref;
  calloutmarkerpingitem = getscriptbundle(itemsb);

  if(isDefined(calloutmarkerpingitem.var_5eda534db5470a3a)) {
    return calloutmarkerpingitem.var_5eda534db5470a3a;
  }

  logprint("CalloutMarkerPing: " + "Could not get request VO for loot ID " + lootid);
}

function private function_36506c9de0ac7a6d(lootid) {
  lootidtype = loot::function_52cf8374c44a4ff5(lootid);

  if(lootidtype == "calloutmarkerpingitem") {
    return function_b50aafc2ba9127f4(lootid);
  }

  if(level.var_bfa750d9db209a4b) {
    var_a8ab57ac69f09ee5 = level.br_pickups.pingalias[lootid];

    if(var_a8ab57ac69f09ee5) {
      return getxhashasset(var_a8ab57ac69f09ee5);
    } else if(lootidtype == #"weapon") {
      weaponname = level.br_pickups.var_cf921d0c5390e142[lootid];
      return function_9e0228b5d7c1a88a(weaponname);
    }
  } else if(isDefined(level.brloottablename)) {
    var_c818577095e7c5c8 = tablelookuprownum(level.brloottablename, 5, lootid);

    if(var_c818577095e7c5c8 >= 0) {
      var_a8ab57ac69f09ee5 = tablelookupbyrow(level.brloottablename, var_c818577095e7c5c8, 29);

      if(var_a8ab57ac69f09ee5) {
        return var_a8ab57ac69f09ee5;
      } else if(lootidtype == "weapon") {
        weaponname = tablelookupbyrow(level.brloottablename, var_c818577095e7c5c8, 1);
        return function_9e0228b5d7c1a88a(weaponname);
      }
    } else if(utility::issharedfuncdefined(#"game", #"hash_35447656b103dd34")) {
      itembundlename = [[utility::getsharedfunc(#"game", #"hash_35447656b103dd34")]](lootid);

      if(isDefined(itembundlename)) {
        itembundle = getscriptbundle(itembundlename);

        if(isDefined(itembundle.pingvo)) {
          return itembundle.pingvo;
        }
      }
    }
  }

  return % "ping_loot_generic";
}

function private function_984a819d2008ee95(lootid) {
  baseweaponname = "";

  if(utility::issharedfuncdefined(#"game", #"hash_35447656b103dd34")) {
    baseweaponname = "";
    itembundlename = [[utility::getsharedfunc(#"game", #"hash_35447656b103dd34")]](lootid);

    if(isDefined(itembundlename)) {
      itembundle = getscriptbundle(itembundlename);

      if(isDefined(itembundle.baseweapon)) {
        baseweaponname = itembundle.baseweapon;
      }
    }
  } else if(level.var_bfa750d9db209a4b) {
    if(isDefined(level.br_pickups.var_cf921d0c5390e142[lootid])) {
      itemname = level.br_pickups.var_cf921d0c5390e142[lootid];

      if(isDefined(itemname) && isDefined(level.br_lootiteminfo[itemname].baseweapon)) {
        baseweaponname = level.br_lootiteminfo[itemname].baseweapon;
      }
    }
  } else {
    assert(isDefined(level.brloottablename));
    baseweaponname = tablelookup(level.brloottablename, 5, lootid, 8);
  }

  weaponclasstoken = weapon::getweaponclasstoken(baseweaponname);

  if(isDefined(weaponclasstoken)) {
    switch (weaponclasstoken) {
      case #"hash_fa18d2f6bd57925a":
        return % "ping_inv_have_weapon_assaultrifle";
      case #"hash_fa50b9f6bd82f79d":
        return % "ping_inv_have_weapon_smg";
      case #"hash_fa27b9f6bd62a3f2":
        return % "ping_inv_have_weapon_lmg";
      case #"hash_fa50b4f6bd82efbe":
        return % "ping_inv_have_weapon_shotgun";
      case #"hash_fa50b6f6bd82f2e4":
        return % "ping_inv_have_weapon_sniper";
      case #"hash_fa0ed9f6bd4f4e9a":
        return % "ping_inv_have_weapon_dmr";
      case #"hash_fa4dbdf6bd80bf52":
        return % "ping_inv_have_weapon_pistol";
      case #"hash_fa27bdf6bd62aa3e":
        return % "ping_inv_have_weapon_launcher";
      case #"hash_fa24ddf6bd609e07":
        if(issubstr(baseweaponname, "riotshield")) {
          return % "ping_inv_have_weapon_riotshield";
        } else {
          return % "ping_inv_have_weapon_melee";
        }
      default:
        logprint("CalloutMarkerPing: " + "Could not get request VO for loot ID " + lootid);
        return;
    }

    return;
  }

  logprint("CalloutMarkerPing: " + "Could not get request VO for loot ID " + lootid);
  return;
}

function private function_baea9b70705ba83b() {
  level endon(#"game_ended");

  while(true) {
    waittillframeend();
    wait 1;
    var_e1ea1b27af2caeb = function_abf2f3dce5638822();

    foreach(var_129626907b8b6140 in var_e1ea1b27af2caeb) {
      [start, end] = function_a52f75d036c4e888(var_129626907b8b6140);
      [roadnetworkpath, var_d7b6c197f2d4e41c, var_d58a35ed9c9274df] = vehicle_roads::function_3fd54488ab0c7c72(start, end);
      indices = [];

      foreach(node in roadnetworkpath) {
        indices = arraycombine([node.index], indices);
      }

      function_ceed0247c13c5396(var_129626907b8b6140, indices, var_d58a35ed9c9274df.index ?? -1, end);
    }
  }
}

function private function_16bbb1c6e3844dc7(lootid) {
  lootidtype = loot::function_52cf8374c44a4ff5(lootid);

  if(lootidtype == "calloutmarkerpingitem") {
    return function_b50aafc2ba9127f4(lootid);
  }

  itemdeftype = "";

  if(utility::issharedfuncdefined(#"game", #"hash_35447656b103dd34")) {
    itembundlename = [[utility::getsharedfunc(#"game", #"hash_35447656b103dd34")]](lootid);

    if(isDefined(itembundlename)) {
      itembundle = getscriptbundle(itembundlename);

      if(isDefined(itembundle)) {
        itemdeftype = getxhash(utility::callsharedfunc(#"game", #"hash_dca65b23d72fe65f", itembundle));
      }
    }
  } else if(level.var_bfa750d9db209a4b) {
    if(isDefined(level.br_pickups.var_cf921d0c5390e142[lootid])) {
      itemname = level.br_pickups.var_cf921d0c5390e142[lootid];

      if(isDefined(itemname) && isDefined(level.br_pickups.br_itemtype[itemname])) {
        itemdeftype = level.br_pickups.br_itemtype[itemname];
      }
    }
  } else {
    assert(isDefined(level.brloottablename));
    itemdeftype = getxhash(tablelookup(level.brloottablename, 5, lootid, 2));
  }

  switch (itemdeftype) {
    case #"weapon":
      return function_984a819d2008ee95(lootid);
    case #"lethal":
      return % "ping_inv_have_equipment_lethal_generic";
    case #"tactical":
      return % "ping_inv_have_equipment_tactical_generic";
    case #"revive":
      return % "ping_inv_have_medical";
    case #"plunder":
    case #"currency":
      return % "ping_inv_have_cash";
    case #"killstreak":
      return % "ping_inv_have_killstreak_generic";
    case #"super":
      return % "ping_inv_have_fieldupgrade_generic";
    case #"key":
      return % "ping_inv_have_key";
    case #"keycard":
      return % "ping_inv_have_keycard";
    case #"dogtag":
      return % "ping_inv_have_player_dogtag";
    case #"valuable":
      return % "ping_inv_have_valuable";
    case #"armor":
      return % "ping_inv_have_armor";
    case #"gasmask":
      return % "ping_loot_gasmask";
    default:
      scriptablename = loot::getscriptablefromlootid(lootid) ?? "";

      switch (scriptablename) {
        case #"hash_55798564991651ac":
          return % "ping_inv_have_armor";
        case #"hash_1cd9ffa488237604":
          return % "ping_inv_need_smallcal";
        case #"hash_672892a4af1e94cc":
          return % "ping_inv_need_midcal";
        case #"hash_f1734c15f85881ca":
          return % "ping_inv_need_highcal";
        case #"hash_57e5eda4a702c559":
          return % "ping_inv_need_shells";
        case #"hash_755a9bafcd63b343":
          return % "ping_inv_need_launcher";
        case #"hash_1b71e2c3430cd301":
        case #"hash_2d1a1b811aed6b26":
        case #"hash_d01e387e6d238502":
          return % "ping_loot_gasmask";
        default:
          logprint("CalloutMarkerPing: " + "Could not get request VO for loot ID " + lootid);
          return;
      }

      break;
  }
}

function private function_a0cd63d5613ba487(lootid) {
  lootidtype = loot::function_52cf8374c44a4ff5(lootid);

  if(lootidtype == "calloutmarkerpingitem") {
    return function_b50aafc2ba9127f4(lootid);
  }

  itemdeftype = "";

  if(utility::issharedfuncdefined(#"game", #"hash_35447656b103dd34")) {
    itembundlename = [[utility::getsharedfunc(#"game", #"hash_35447656b103dd34")]](lootid);

    if(isDefined(itembundlename)) {
      itembundle = getscriptbundle(itembundlename);

      if(isDefined(itembundle)) {
        itemdeftype = getxhash(utility::callsharedfunc(#"game", #"hash_dca65b23d72fe65f", itembundle));
      }
    }
  } else if(level.var_bfa750d9db209a4b) {
    if(isDefined(level.br_pickups.var_cf921d0c5390e142[lootid])) {
      itemname = level.br_pickups.var_cf921d0c5390e142[lootid];

      if(isDefined(itemname) && isDefined(level.br_pickups.br_itemtype[itemname])) {
        itemdeftype = level.br_pickups.br_itemtype[itemname];
      }
    }
  } else {
    assert(isDefined(level.brloottablename));
    itemdeftype = tablelookup(level.brloottablename, 5, lootid, 2);
  }

  switch (itemdeftype) {
    case #"hash_59b8e9d05b31ff9":
    case #"plunder":
      return % "ping_inv_need_cash";
    case #"armor":
      return % "ping_inv_need_armor";
    case #"gasmask":
      return % "ping_request_gas_mask";
    case #"killstreak":
      return % "ping_need_killstreak";
    case #"super":
      return % "ping_need_fieldupgrade";
    default:
      scriptablename = loot::getscriptablefromlootid(lootid) ?? "";

      switch (scriptablename) {
        case % "brloot_ammo_919":
          return % "ping_inv_need_smallcal";
        case % "brloot_ammo_762":
          return % "ping_inv_need_midcal";
        case % "brloot_ammo_50cal":
          return % "ping_inv_need_highcal";
        case % "brloot_ammo_12g":
          return % "ping_inv_need_shells";
        case % "brloot_ammo_rocket":
          return % "ping_inv_need_launcher";
        default:
          return function_16bbb1c6e3844dc7(lootid);
      }

      break;
  }
}

function private function_34c0394dcf3b3adf(var_6675b0888e2dbc2, lootid) {
  if(function_9bd60fbf1b0a82e7(var_6675b0888e2dbc2)) {
    return function_36506c9de0ac7a6d(lootid);
  }

  if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(10)) {
    return function_a0cd63d5613ba487(lootid);
  }

  if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(11)) {
    return function_16bbb1c6e3844dc7(lootid);
  }
}

function private function_1220e16172b72e42(var_6675b0888e2dbc2) {
  player = self;
  assert(isPlayer(player));
  var_6431f032630be006 = undefined;

  if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(10) || var_6675b0888e2dbc2 == function_1bf3a084cfe14025(11)) {
    var_6431f032630be006 = spawnStruct();
    var_6431f032630be006.object = player;
    var_6431f032630be006.entindex = player getentitynumber();
  } else if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(12)) {
    kiosk = player.br_kiosk ?? player.common_kiosk ?? player.var_d98abf47f4c28e28;

    if(level.var_dbdd35c475d50ae3 && !isDefined(kiosk)) {
      return;
    }

    assert(kiosk);
    var_6431f032630be006 = spawnStruct();
    var_6431f032630be006.object = kiosk;
    var_6431f032630be006.scriptableindex = kiosk.index;
  } else if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(13)) {
    if(isDefined(player.var_50f741a14f09a6)) {
      var_6431f032630be006 = spawnStruct();
      var_6431f032630be006.object = player.var_50f741a14f09a6;
      var_6431f032630be006.scriptableindex = player.var_50f741a14f09a6.index;
    }
  }

  return var_6431f032630be006;
}

function private function_bde9be8e0aa63506(var_6675b0888e2dbc2, object) {
  player = self;
  assert(isPlayer(player));

  if(function_9bd60fbf1b0a82e7(var_6675b0888e2dbc2)) {
    object function_608710c894185549(player, 1, 1);
    waitframe();
  }
}

function private function_c787e8bb878f134f(object, player, lootid) {
  pingindex = player function_880706287a0f41fe();

  if(isDefined(pingindex)) {
    pingobject = player calloutmarkerping_getEnt(pingindex);

    if(object == pingobject) {
      if(isDefined(lootid)) {
        pinglootid = player function_d3e0d9364e4846b8(pingindex);

        if(lootid == pinglootid) {
          return pingindex;
        }

        return;
      }

      return pingindex;
    }
  }
}

function private function_99bb86ac4bae26cf(object, team, lootid) {
  assert(isDefined(level.teamdata[team]));
  assert(isDefined(level.teamdata[team]["<dev string:xc2>"]));
  teammembers = level.teamdata[team]["players"];

  foreach(member in teammembers) {
    pingindex = function_c787e8bb878f134f(object, member, lootid);

    if(isDefined(pingindex)) {
      return pingindex;
    }
  }
}

function function_d34345aa1f30ebba() {
  player = self;
  openkiosk = player.br_kiosk;
  var_ad99377850931956 = player.common_kiosk;
  opencontainer = player.var_50f741a14f09a6;

  if(isDefined(openkiosk) && isDefined(function_99bb86ac4bae26cf(openkiosk, player.team))) {
    player setclientomnvar("ui_show_lootid_item_pings", 1);
    return;
  }

  if(isDefined(var_ad99377850931956) && isDefined(function_99bb86ac4bae26cf(var_ad99377850931956, player.team))) {
    player setclientomnvar("ui_show_lootid_item_pings", 1);
    return;
  }

  if(isDefined(opencontainer) && isDefined(function_99bb86ac4bae26cf(opencontainer, player.team)) && isDefined(opencontainer.var_488526e1eed488ac)) {
    player setclientomnvar("ui_show_lootid_item_pings", 1);
    return;
  }

  player setclientomnvar("ui_show_lootid_item_pings", 0);
}

function private function_c9183cb1c2e26e82(team) {
  assert(isDefined(level.teamdata[team]));
  assert(isDefined(level.teamdata[team]["<dev string:xc2>"]));
  teammembers = level.teamdata[team]["players"];

  foreach(member in teammembers) {
    member function_d34345aa1f30ebba();
  }
}

function private function_b867b66ac753e84e(pingobject, var_6675b0888e2dbc2, pinglootid) {
  player = self;
  oldpingindex = player function_880706287a0f41fe();

  if(isDefined(oldpingindex)) {
    oldobject = player calloutmarkerping_getEnt(oldpingindex);
    var_4b255c4317c0f78d = player function_689a4266a29aac13(oldpingindex);
    oldlootid = player function_d3e0d9364e4846b8(oldpingindex);
    var_b6510e19d0e338cf = var_6675b0888e2dbc2 == function_1bf3a084cfe14025(10) || var_6675b0888e2dbc2 == function_1bf3a084cfe14025(11);

    if(!var_b6510e19d0e338cf || level.calloutmarkerping.var_d25db4d8e1c32bad) {
      player function_7c0ee9d4b604e6d6(oldpingindex);
    }

    var_1a6e28b886a6cc0d = pingobject == oldobject && var_6675b0888e2dbc2 == var_4b255c4317c0f78d && pinglootid == oldlootid;

    if(var_1a6e28b886a6cc0d && (!var_b6510e19d0e338cf || level.calloutmarkerping.var_d25db4d8e1c32bad)) {
      player function_bc5b494a22c7c6fe("uin_ping_cancel", oldpingindex);
      return true;
    }
  }

  return false;
}

function function_4bf4d6b965e2853d(var_6675b0888e2dbc2, lootid) {
  player = self;

  if(!function_f49f4b43ae52ee8d(player)) {
    return;
  }

  var_19755e90b7c652e5 = player function_1220e16172b72e42(var_6675b0888e2dbc2);

  if(isDefined(var_19755e90b7c652e5)) {
    if(function_b867b66ac753e84e(var_19755e90b7c652e5.object, var_6675b0888e2dbc2, lootid)) {
      function_c9183cb1c2e26e82(player.team);
      return;
    }

    function_bde9be8e0aa63506(var_6675b0888e2dbc2, var_19755e90b7c652e5.object);
    pingindex = player createcallout(var_6675b0888e2dbc2, undefined, var_19755e90b7c652e5.entindex, var_19755e90b7c652e5.scriptableindex, undefined, lootid);

    if(isDefined(pingindex)) {
      if(isDefined(var_19755e90b7c652e5.object.containertype)) {
        if(!isDefined(var_19755e90b7c652e5.object.var_488526e1eed488ac)) {
          var_19755e90b7c652e5.object.var_488526e1eed488ac = [];
        }

        entnum = player getentitynumber();

        if(!isDefined(var_19755e90b7c652e5.object.var_488526e1eed488ac[entnum])) {
          var_19755e90b7c652e5.object.var_488526e1eed488ac[entnum] = spawnStruct();
        }

        var_19755e90b7c652e5.object.var_488526e1eed488ac[entnum].pingowner = player;
        var_19755e90b7c652e5.object.var_488526e1eed488ac[entnum].pingindex = pingindex;
        var_19755e90b7c652e5.object.var_488526e1eed488ac[entnum].lootid = lootid;
      }

      player thread function_87cc85e0414a9636(var_6675b0888e2dbc2, lootid);
      function_c9183cb1c2e26e82(player.team);
      player function_bc5b494a22c7c6fe("uin_ping_item", pingindex);
      player function_8d5939ee6bdd4008(pingindex);
      player thread predicted_timeout(pingindex);
    }
  }
}

function private function_87cc85e0414a9636(var_6675b0888e2dbc2, lootid) {
  player = self;
  wait level.calloutmarkerping.var_f62f563b629e03d5;
  voalias = function_34c0394dcf3b3adf(var_6675b0888e2dbc2, lootid);

  if(isDefined(voalias) && isDefined(player)) {
    var_e3e63375d4550930 = player function_1743167cf709c188(4) || player function_1743167cf709c188(5);

    if(var_e3e63375d4550930) {
      player play(voalias, var_6675b0888e2dbc2);
    }
  }
}

function private function_cd837c1b9212eced(pingindex) {
  player = self;

  if(isalive(player)) {
    return;
  }

  var_6675b0888e2dbc2 = player function_689a4266a29aac13(pingindex);

  if(!function_4c1b7cae739d9840(var_6675b0888e2dbc2)) {
    return;
  }

  instance = player calloutmarkerping_getEnt(pingindex);

  if(!iskiosk(instance)) {
    return;
  }

  player notify(#"buybackRequested");
  player function_bc5b494a22c7c6fe(%"ping_buystation_request_revive", pingindex, 1);
}

function function_df7a1fc92c2b5b29(pingindex) {
  if(!isDefined(pingindex)) {
    assertmsg("<dev string:x4a>" + "<dev string:xca>");
    return;
  }

  player = self;
  var_25d80124122c8304 = player calloutmarkerping_getEnt(pingindex);
  var_6675b0888e2dbc2 = player function_689a4266a29aac13(pingindex);

  if(!function_4838d0aa6e70099f(var_6675b0888e2dbc2)) {
    println("<dev string:x4a>" + "<dev string:xf0>");
    return;
  }

  if(player.bcdisabled) {
    return;
  }

  if(isDefined(level.var_97d7c13d242bcb15)) {
    var_233f996bf5979ff6 = player[[level.var_97d7c13d242bcb15]](var_25d80124122c8304, pingindex);

    if(isstring(var_233f996bf5979ff6) && var_233f996bf5979ff6 != "" || isxhash(var_233f996bf5979ff6) && var_233f996bf5979ff6 != #"" || isxhashasset(var_233f996bf5979ff6) && var_233f996bf5979ff6 != % "") {
      var_d6f8a22c7d24e6b6 = var_233f996bf5979ff6;
    }
  }

  if(!isDefined(var_d6f8a22c7d24e6b6) || var_d6f8a22c7d24e6b6 === "" || var_d6f8a22c7d24e6b6 === #"" || var_d6f8a22c7d24e6b6 === % "") {
    if(function_4c1b7cae739d9840(var_6675b0888e2dbc2)) {
      var_d6f8a22c7d24e6b6 = player function_cf37792ae7575350(pingindex, var_25d80124122c8304);

      if(!isDefined(var_d6f8a22c7d24e6b6)) {
        return;
      }
    } else if(function_4095a4f8e53eb368(var_6675b0888e2dbc2)) {
      assert(isent(var_25d80124122c8304));
      var_d6f8a22c7d24e6b6 = player function_f8e6b1f67cef1518(var_6675b0888e2dbc2, var_25d80124122c8304);
    } else if(function_d929a855518b925a(var_6675b0888e2dbc2)) {
      if(isbrgamemode() && isDefined(player.br_infil_type)) {
        var_d6f8a22c7d24e6b6 = % "ping_location_landing";
      }
    } else if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(6)) {
      var_d6f8a22c7d24e6b6 = player function_d69c38de3f2499cd(pingindex);
    }
  }

  if(var_d6f8a22c7d24e6b6 === #"hash_fe627f96d984fd11") {
    return;
  }

  if(!isDefined(var_d6f8a22c7d24e6b6)) {
    var_d6f8a22c7d24e6b6 = function_402ca439bbef017b(var_6675b0888e2dbc2);
  }

  player play(var_d6f8a22c7d24e6b6, var_6675b0888e2dbc2, var_25d80124122c8304);
}

function private function_97907d2c28d5c064(pingindex) {
  player = self;
  var_6675b0888e2dbc2 = player function_689a4266a29aac13(pingindex);

  if(!utility::issharedfuncdefined(#"challenges", #"onping")) {
    return;
  }

  if(function_4c1b7cae739d9840(var_6675b0888e2dbc2)) {
    self[[utility::getsharedfunc(#"challenges", #"onping")]]("object");
    return;
  }

  if(function_4095a4f8e53eb368(var_6675b0888e2dbc2)) {
    ent = self calloutmarkerping_getEnt(pingindex);

    if(isDefined(ent)) {
      if(isenemy(ent, self)) {
        self[[utility::getsharedfunc(#"challenges", #"onping")]]("enemy");
        function_7103870fdc5cd43b(ent, self);
      } else if(!isPlayer(ent)) {
        self[[utility::getsharedfunc(#"challenges", #"onping")]]("object");
      }
    }

    return;
  }

  if(function_6fb215412d4f2585(var_6675b0888e2dbc2)) {
    self[[utility::getsharedfunc(#"challenges", #"onping")]]("danger");
    return;
  }

  if(function_312dddfe3b19adcc(var_6675b0888e2dbc2)) {
    self[[utility::getsharedfunc(#"challenges", #"onping")]]("object");
  }
}

function private function_f8e6b1f67cef1518(var_6675b0888e2dbc2, var_36711133cee70e30) {
  var_8c953eb201608663 = self;

  if(isent(var_36711133cee70e30)) {
    ent = var_36711133cee70e30;
  } else {
    assertmsg("<dev string:x4a>" + "<dev string:x151>");
    return "";
  }

  isfriendly = ent vehicle::is_vehicle() ? !isvehicleoccupiedbyenemy(ent, var_8c953eb201608663.team) : ent.team == var_8c953eb201608663.team;
  var_f53426fb0b0e62b8 = function_402ca439bbef017b(var_6675b0888e2dbc2);
  var_b68cc6b6c43d68a3 = function_c1a045746563b625(var_6675b0888e2dbc2);

  if(isDefined(var_f53426fb0b0e62b8) && isDefined(var_b68cc6b6c43d68a3)) {
    return (isfriendly ? var_f53426fb0b0e62b8 : var_b68cc6b6c43d68a3);
  } else if(isPlayer(ent) && ent == var_8c953eb201608663 && ent ismeatshieldvictim()) {
    return % "ping_meatshield_callforhelp";
  } else if(isPlayer(ent) && isfriendly) {
    return % "ping_request_revive";
  } else if(isDefined(ent.juggcontext) || ent.isjuggernaut) {
    if(isdmzgamemode()) {
      if(isDefined(ent.bosstype)) {
        return % "ping_boss_generic";
      } else {
        return % "ping_enemy_infantry";
      }
    }
  } else if(ent.animname == "fulton") {
    return % "ping_fulton";
  } else if(ent.equipmentref == "super_door_barricade") {
    if(isfriendly) {
      return % "ping_fieldupgrade_generic";
    } else {
      return % "ping_fieldupgrade_generic_hostile";
    }
  } else if(isDefined(ent.streakname)) {
    killstreakvo = function_fb5a59465c473c39(ent, var_8c953eb201608663);

    if(isDefined(killstreakvo)) {
      return killstreakvo;
    }
  } else if(function_b6c86ee6aed10f59(ent)) {
    if(isfriendly) {
      return % "ping_fieldupgrade_soundveil";
    } else {
      return % "ping_fieldupgrade_soundveil_hostile";
    }
  } else if(function_2e389ff3d88824fa(ent)) {
    if(isfriendly) {
      return % "ping_fieldupgrade_sonarpulse";
    } else {
      return % "ping_fieldupgrade_sonarpulse_hostile";
    }
  } else if(function_705d2165f49444de(ent)) {
    if(isfriendly) {
      return % "ping_fieldupgrade_redeploydronebeacon";
    } else {
      return % "ping_fieldupgrade_redeploydronebeacon_hostile";
    }
  } else if(function_fb0f1432c911904d(ent)) {
    if(isfriendly) {
      return % "ping_inv_have_decontaminationstation";
    }
  } else if(isairdrop(ent)) {
    airdroptype = ent.streakinfo.airdroptype;

    switch (airdroptype) {
      case #"hash_2289ec11d77bce8f":
      case #"hash_56979e0566996b2e":
        airdroptype = "carepackage";
        break;
      case #"hash_4ad475e6e15635bd":
        airdroptype = "juggernaut_box";
        break;
      case #"hash_b597e9a707180461":
        airdroptype = "loadoutdrop";
        break;
    }

    pingtype = "killstreak";

    if(airdroptype == "loadoutdrop") {
      pingtype = "fieldupgrade";
    }

    var_9b30052f13c0367f = undefined;

    if(level.teambased) {
      if(isDefined(ent.team) && self.team != ent.team) {
        var_9b30052f13c0367f = "hostile";
      }
    } else if(isDefined(ent.owner) && self != ent.owner) {
      var_9b30052f13c0367f = "hostile";
    }

    calloutalias = "ping_" + pingtype + "_" + airdroptype;

    if(isDefined(var_9b30052f13c0367f)) {
      calloutalias = calloutalias + "_" + var_9b30052f13c0367f;
    }

    return getxhashasset(calloutalias);
  } else if(isweaponent(ent)) {
    if(ent.iscustomweapon) {
      return % "ping_loot_weapon_custom";
    }

    weaponname = strtok(ent.classname, "+")[0];
    return function_9e0228b5d7c1a88a(weaponname);
  } else if(ent.cratetype == "loadout_drop_cp") {
    return % "ping_fieldupgrade_loadoutdrop";
  } else if(isequipment(ent)) {
    if(level.gamemodebundle.var_a2838344dfe550ea) {
      if(isfriendly) {
        return #"hash_fe627f96d984fd11";
      }
    }

    bundle = equipment_mp::function_c90a9aa89b223dd7(ent.equipmentref);

    if(isfriendly) {
      if(isDefined(bundle.var_cd7dc5886393bee3)) {
        return battlechatter_mp::function_694f04feb7ef7c08(bundle.var_cd7dc5886393bee3);
      }
    } else if(isDefined(bundle.var_e895b2713a4c6b3)) {
      return battlechatter_mp::function_694f04feb7ef7c08(bundle.var_e895b2713a4c6b3);
    }

    if(ent.var_ba2e8824e2e859e7) {
      return % "ping_fieldupgrade_trophy_hostile";
    }

    prefix = % "ping_equipment_";
    weaponrootname = "";

    if(isDefined(ent.weapon_object)) {
      weaponrootname = getweaponrootstring(ent.weapon_object);
    } else if(isDefined(ent.sourcegrenade) && isDefined(ent.sourcegrenade.weapon_object)) {
      weaponrootname = getweaponrootstring(ent.sourcegrenade.weapon_object);
    }

    var_8c430f2cf618f84f = "";

    if(equipment_mp::isequipmentlethal(ent.equipmentref)) {
      var_8c430f2cf618f84f = "lethal_generic";
    } else if(equipment_mp::isequipmenttactical(ent.equipmentref)) {
      var_8c430f2cf618f84f = "tactical_generic";
    }

    switch (weaponrootname) {
      case #"hash_7fd9546fa84e64a5":
        var_8c430f2cf618f84f = "tactical_generic";
        break;
      case #"hash_d9108a0595d7d0b9":
        var_8c430f2cf618f84f = "buster";
        break;
      case #"hash_fa1e80f6bd5b8e72":
        var_8c430f2cf618f84f = "c4";
        break;
      case #"hash_36b7174a04de8799":
        var_8c430f2cf618f84f = "claymore";
        break;
      case #"hash_333525cef39d0c66":
        var_8c430f2cf618f84f = "decoy";
        break;
      case #"hash_8059d93d3568c07":
        var_8c430f2cf618f84f = "gas";
        break;
      case #"hash_f7d2b3d20ecdcc2c":
        var_8c430f2cf618f84f = "tactical_generic";
        break;
      case #"hash_9d57562863499a06":
        var_8c430f2cf618f84f = "proxmine";
        break;
      case #"hash_11a03a12f93f62b2":
        var_8c430f2cf618f84f = "shockstick";
        break;
      case #"hash_a0319e349a692b8f":
        var_8c430f2cf618f84f = "thermite";
        break;
      case #"hash_e1f6f84e4cd950eb":
        var_8c430f2cf618f84f = "smoke";
        break;
      case #"hash_17c70dc48424ba92":
        var_8c430f2cf618f84f = "breacher_drone";
        break;
      case #"hash_5f29cda9550e6a3a":
        var_8c430f2cf618f84f = "butterfly_mine";
        break;
      case #"hash_a68928468343f517":
        if(isfriendly) {
          return % "ping_fieldupgrade_tacinsert";
        } else {
          return % "ping_fieldupgrade_tacinsert_hostile";
        }

        break;
    }

    if(var_8c430f2cf618f84f == "") {
      iprintlnbold("<dev string:x179>");

      return #"hash_fe627f96d984fd11";
    }

    if(isfriendly) {
      return hashcat(prefix, var_8c430f2cf618f84f);
    } else {
      return hashcat(prefix, var_8c430f2cf618f84f, "_hostile");
    }
  } else if(ent.model == "military_ammo_restock_location" || ent.model == "military_ammo_restock_location_solid") {
    return % "ping_ammo_depot";
  } else if(ent.model == "military_armor_station_01_open_full") {
    return % "ping_fieldupgrade_armorbox";
  } else if(issubstr(ent.model, "offhand_wm_container_gas_tank")) {
    return % "ping_equipment_lethal_generic";
  } else if(issubstr(ent.model, "train_")) {
    return % "ping_location_go";
  } else if(issubstr(ent.model, "cuniform")) {
    return % "ping_killstreak_counteruav";
  } else if(ent.model == "military_dmz_sam_site_turret_rig") {
    if(isfriendly) {
      return % "ping_samsite_friendly";
    } else {
      return % "ping_samsite_hostile";
    }
  } else if(isdmzgamemode() && isDefined(ent.subcategory) && ent.subcategory == "elimTarget") {
    return % "ping_elimtarget";
  } else if(isdmzgamemode() && ent.ishostage) {
    return % "ping_hostage";
  } else if(isdmzgamemode() && function_a37b3b832903bf3f(ent)) {
    if(isDefined(ent.bossinstance)) {
      ent = ent.bossinstance;
    }

    if(ent.bossname == "chemist") {
      return % "ping_boss_chemist";
    } else if(ent.bossname == "pyro") {
      return % "ping_boss_pyro";
    } else if(ent.bossname == "trapper") {
      return % "ping_boss_trap";
    }

    return % "ping_boss_generic";
  } else if(ent utility::callsharedfunc(#"wolf", #"hash_1fe19389a59976d9")) {
    return % "hash_4955df57510d7f3e";
  } else if(isenemy(ent, self)) {
    enemyweapon = ent getcurrentweapon();

    if(isPlayer(ent)) {
      if(ent.inlaststand) {
        return % "ping_enemy_downed";
      } else if(!player::isreallyalive(ent)) {
        return % "ping_enemy_killed";
      }
    }

    if(weapon_utility::isriotshield(enemyweapon)) {
      return % "ping_enemy_riotshield";
    } else if(isweapon(enemyweapon) && !isnullweapon(enemyweapon) && weaponclass(enemyweapon) == "sniper") {
      return % "ping_enemy_sniper";
    } else if(ent.basearchetype == "rusher") {
      return % "ping_rusher";
    }

    if(isdmzgamemode() && isDefined(ent.tier)) {
      tier = ent.tier;
      elitestatus = ent.elite;

      switch (tier) {
        case 1:
          return (istrue(elitestatus) ? % "ping_enemy_tier1e" : % "ping_enemy_tier1");
        case 2:
          return (istrue(elitestatus) ? % "ping_enemy_tier2e" : % "ping_enemy_tier2");
        case 3:
          return (istrue(elitestatus) ? % "ping_enemy_tier3e" : % "ping_enemy_tier3");
        default:
          return % "ping_enemy_infantry";
      }
    }
  } else if(issubstr(ent.model, "mortar")) {
    return % "ping_enemy_mortar";
  } else if(issubstr(ent.model, "oxygen")) {
    return % "ping_loot_oxygentank";
  } else if(issubstr(ent.model, "turret")) {
    return % "ping_enemy_mountedturret";
  } else if(issubstr(ent.model, "gas_cutter")) {
    return % "ping_loot_buzzsaw";
  }

  return % "ping_enemy_infantry";
}

function private function_cf37792ae7575350(var_6675b0888e2dbc2, var_25d80124122c8304) {
  if(!isDefined(var_25d80124122c8304)) {
    return;
  }

  player = self;
  var_d6f8a22c7d24e6b6 = "";
  scriptableinstance = var_25d80124122c8304;

  if(scriptableinstance.type && level.var_1aff81a7080bac1b[scriptableinstance.type]) {
    return level.var_1aff81a7080bac1b[scriptableinstance.type];
  } else if(isDefined(scriptableinstance.type) && common_item_database::function_9eeb5b816d2c20c0(scriptableinstance.type)) {
    bundlename = common_item::function_33a2c00e46263d99(scriptableinstance);

    if(isDefined(bundlename)) {
      pingvo = getscriptbundlefieldvalue(bundlename, #"pingvo");

      if(isDefined(pingvo)) {
        return pingvo;
      }
    }
  }

  var_3295bc1c734d530d = function_402ca439bbef017b(var_6675b0888e2dbc2);
  var_a088e588c4703d47 = function_c1a045746563b625(var_6675b0888e2dbc2);

  if(isDefined(var_3295bc1c734d530d) && isDefined(var_a088e588c4703d47)) {
    return var_3295bc1c734d530d;
  } else if(scriptableinstance scriptableisdoor()) {
    if(scriptableinstance scriptabledoorisclosed()) {
      return;
    } else {
      var_d6f8a22c7d24e6b6 = % "ping_location_looted";
    }
  } else if(isDefined(scriptableinstance.customweaponname) && scriptableinstance.customweaponname != "") {
    var_d6f8a22c7d24e6b6 = % "ping_loot_weapon_custom";
  } else if(isDefined(scriptableinstance.entity)) {
    if(isdropcrate(scriptableinstance.entity)) {
      if(scriptableinstance.entity.cratetype == "killstreak") {
        if(!isDefined(scriptableinstance.entity.team) || scriptableinstance.entity.team == player.team) {
          var_d6f8a22c7d24e6b6 = % "ping_killstreak_airdrop_generic";
        } else {
          var_d6f8a22c7d24e6b6 = % "ping_killstreak_airdrop_generic_hostile";
        }
      } else if(scriptableinstance.entity.cratetype == "battle_royale_cash_crate") {
        var_d6f8a22c7d24e6b6 = % "ping_loot_cash";
      } else if(scriptableinstance.entity.cratetype == "battle_royale_elite_chopper") {
        var_d6f8a22c7d24e6b6 = #"ping_objective_capture_package";
      } else if(!isDefined(scriptableinstance.entity.team) || scriptableinstance.entity.team == player.team) {
        var_d6f8a22c7d24e6b6 = % "ping_fieldupgrade_loadoutdrop";
      } else {
        var_d6f8a22c7d24e6b6 = % "ping_fieldupgrade_loadoutdrop_hostile";
      }
    } else if(scriptableinstance.entity.isjuggernaut) {
      if(!isDefined(scriptableinstance.entity.team) || scriptableinstance.entity.team == player.team) {
        var_d6f8a22c7d24e6b6 = % "ping_killstreak_juggernaut_box";
      } else {
        var_d6f8a22c7d24e6b6 = % "ping_killstreak_juggernaut_box_hostile";
      }
    } else if(isplunderextract(var_25d80124122c8304) || var_25d80124122c8304.type == "dmz_exfil_site") {
      var_d6f8a22c7d24e6b6 = % "ping_exfil_lz";
    } else if(var_25d80124122c8304.type == "dmz_exfil_site") {
      var_d6f8a22c7d24e6b6 = % "ping_fulton";
    } else if(isDefined(scriptableinstance.entity.model) && (scriptableinstance.entity.model == "military_ammo_restock_location" || scriptableinstance.entity.model == "military_ammo_restock_location_solid" || scriptableinstance.entity.model == "military_ammo_restock_location_solid_mp")) {
      var_d6f8a22c7d24e6b6 = % "ping_ammo_depot";
    } else if(isDefined(scriptableinstance.model) && (scriptableinstance.model == "veh9_mil_air_drone_redeploy_relocate" || scriptableinstance.model == "veh9_mil_air_drone_redeploy_relocate_hack")) {
      var_d6f8a22c7d24e6b6 = % "ping_redeploy_drone";
    } else if(scriptableinstance.entity.vehiclename == "cargo_train") {
      var_d6f8a22c7d24e6b6 = % "ping_vehicle_generic_neutral";
    } else if(scriptableinstance.entity.vehiclename == "veh_jup_nuclear_locomotive") {
      var_d6f8a22c7d24e6b6 = #"ping_vehicle_generic_neutral";
    } else if(scriptableinstance.entity.cameratype == "tacCam") {
      if(scriptableinstance.entity.team == player.team) {
        var_d6f8a22c7d24e6b6 = % "ping_fieldupgrade_taccamera";
      } else {
        var_d6f8a22c7d24e6b6 = % "ping_fieldupgrade_taccamera_hostile";
      }
    } else if(scriptableinstance.type == "veh9_mil_air_cargo_plane_airdrop_dmz") {
      var_d6f8a22c7d24e6b6 = % "ping_vehicle_generic_neutral";
    } else if(scriptableinstance.entity.var_7d0a5f845212e69e) {
      return;
    } else {
      var_d6f8a22c7d24e6b6 = % "ping_location_go";
    }
  } else if(isDefined(var_25d80124122c8304.type) && (var_25d80124122c8304.type == "dmz_gas_station" || var_25d80124122c8304.type == "dmz_gas_station_marine")) {
    return;
  } else if(utility::issharedfuncdefined(#"pickups", #"hash_4201931139e54d1f") && isDefined(scriptableinstance.type) && [[utility::getsharedfunc(#"pickups", #"hash_4201931139e54d1f")]](scriptableinstance.type)) {
    if(utility::issharedfuncdefined(#"dogtag", #"hash_b1ef20ed883d0945")) {
      dogtagdata = utility::callsharedfunc(#"dogtag", #"hash_b1ef20ed883d0945", scriptableinstance.additionaldata.var_80a55ae41f929b49);

      if(self.team == dogtagdata.victimteam) {
        var_d6f8a22c7d24e6b6 = % "ping_rh_dogtags";
      } else {
        var_d6f8a22c7d24e6b6 = % "ping_loot_generic";
      }
    } else {
      var_d6f8a22c7d24e6b6 = % "ping_loot_generic";
    }
  } else if(scriptableinstance.type == "map2map_tacmap_location_scriptable") {
    var_d6f8a22c7d24e6b6 = % "ping_location_go";
  } else if(scriptableinstance.var_1c57fa0c3418118a) {
    var_d6f8a22c7d24e6b6 = % "ping_location_go";
  } else if(scriptableinstance.type == "scriptable_uav_tower" || scriptableinstance.type == "scriptable_uav_tower_short") {
    var_d6f8a22c7d24e6b6 = % "ping_uavtower_neutral";
  } else if(scriptableinstance.type == "dmz_samsite_icon") {
    var_d6f8a22c7d24e6b6 = % "ping_location_go";
  } else if(scriptableinstance.type == "military_ammo_restock_noent") {
    var_d6f8a22c7d24e6b6 = % "ping_ammo_depot";
  } else if(scriptableinstance.type == "ob_aethernest_cyst_scriptable") {
    var_d6f8a22c7d24e6b6 = #"ping_objective_destroy_generic";
  } else if(isDefined(scriptableinstance.type) && issubstr(scriptableinstance.type, "ascender")) {
    var_d6f8a22c7d24e6b6 = % "ping_location_go";
  } else {
    var_d6f8a22c7d24e6b6 = % "ping_loot_generic";
  }

  return var_d6f8a22c7d24e6b6;
}

function function_572853cf60de7300(var_572a3032dd418b15, alias) {
  if(!isDefined(level.var_1aff81a7080bac1b)) {
    level.var_1aff81a7080bac1b = [];
  }

  level.var_1aff81a7080bac1b[var_572a3032dd418b15] = alias;
}

function private function_fb5a59465c473c39(ent, player) {
  if(!isDefined(ent.streakname)) {
    return;
  }

  bundle = killstreak_utility::function_f943c0602acdc2af(ent.streakname);

  if(ent.team == player.team) {
    if(level.gamemodebundle.var_a2838344dfe550ea) {
      return #"hash_fe627f96d984fd11";
    }

    if(bundle.var_baead250692b8865) {
      return bundle.var_baead250692b8865;
    }
  } else {
    if(isDefined(bundle.var_30341cf01d51741a)) {
      return battlechatter_mp::function_694f04feb7ef7c08(bundle.var_30341cf01d51741a);
    }

    if(bundle.var_cdff6ba074266d47) {
      return bundle.var_cdff6ba074266d47;
    }
  }

  switch (ent.streakname) {
    case #"hash_413c38e72fe8b5bf":
      if(ent.team == player.team) {
        return % "ping_killstreak_gunship";
      } else {
        return % "ping_killstreak_gunship_hostile";
      }
    case #"hash_349713b5ad494dda":
    case #"hash_363a333139801cbd":
      if(ent.team == player.team) {
        return % "ping_killstreak_choppergunner";
      } else {
        return % "ping_killstreak_choppergunner_hostile";
      }
    case #"hash_568092dc521d2e1d":
    case #"hash_28d0236400e33fd0":
      if(ent.team == player.team) {
        return % "ping_killstreak_cruisemissile";
      } else {
        return % "ping_killstreak_cruisemissile_hostile";
      }
    case #"hash_b161e185f1b8e117":
      if(ent.team == player.team) {
        return % "ping_killstreak_autodrone";
      } else {
        return % "ping_killstreak_autodrone_hostile";
      }
    case #"hash_887ad77192b9c4fb":
    case #"hash_ab85bf242018f2e9":
    case #"hash_691f39dddd9116b8":
    case #"hash_20e14e0071e34db":
      if(ent.team == player.team) {
        return % "ping_killstreak_airsupport_generic";
      } else {
        return % "ping_killstreak_airsupport_generic_hostile";
      }
    case #"hash_cf0ef5bef19a311b":
      if(ent.team == player.team) {
        return % "ping_killstreak_mobilesentry";
      } else {
        return % "ping_killstreak_mobilesentry_hostile";
      }
    case #"hash_2289ec11d77bce8f":
      if(ent.team == player.team) {
        return % "ping_killstreak_emergencyairdrop";
      } else {
        return % "ping_killstreak_emergencyairdrop_hostile";
      }
    case #"hash_56979e0566996b2e":
    case #"hash_e477c24ee18bb2f6":
    case #"hash_de9cf1c4a4d2521d":
    case #"hash_4ad475e6e15635bd":
    case #"hash_cd0a0403551fc411":
      if(ent.team == player.team) {
        return % "ping_killstreak_airdrop_generic";
      } else {
        return % "ping_killstreak_airdrop_generic_hostile";
      }
    case #"hash_4d5aa76e8707f47b":
      if(ent.team == player.team) {
        return % "ping_killstreak_sentrygun";
      } else {
        return % "ping_killstreak_sentrygun_hostile";
      }
    case #"hash_bf2f9adbd2b41d5":
      if(ent.team == player.team) {
        return % "ping_killstreak_vtol";
      } else {
        return % "ping_killstreak_vtol_hostile";
      }
    case #"hash_2cb2b7f44f2f6237":
    case #"hash_8c766d6477287bb6":
    case #"hash_b4ac3581c343a029":
    case #"hash_42fd64e842a4c3d7":
    case #"hash_4220be38a5f150b8":
    case #"hash_e6bea339d3cbd3e8":
      if(ent.team == player.team) {
        return % "ping_killstreak_airstrike_generic";
      } else {
        return % "ping_killstreak_airstrike_generic_hostile";
      }
    case #"hash_e171e5b86ef0a4cc":
      if(ent.team == player.team) {
        return % "ping_killstreak_advuav";
      } else {
        return % "ping_killstreak_advuav_hostile";
      }
    case #"hash_634b246c3da5c56f":
    case #"hash_e51f2e3d5cdd8ed8":
      if(ent.team == player.team) {
        return % "ping_killstreak_uav";
      } else {
        return % "ping_killstreak_uav_hostile";
      }
    case #"hash_10e585c25e7e9f60":
    case #"hash_27002778019fb447":
    case #"hash_566a2018a7c11f4a":
      if(ent.team == player.team) {
        return % "ping_killstreak_counteruav";
      } else {
        return % "ping_killstreak_counteruav_hostile";
      }
    case #"hash_4d35eb58f9d545f0":
      if(ent.team == player.team) {
        return % "ping_killstreak_clustermine";
      } else {
        return % "ping_killstreak_clustermine_hostile";
      }
    case #"hash_9e36e3bd3a9dd00d":
      if(ent.team == player.team) {
        return % "ping_killstreak_bombdrone";
      } else {
        return % "ping_killstreak_bombdrone_hostile";
      }
    case #"hash_8ef5b52c9e784884":
    case #"hash_e40585107590f016":
      if(ent.team == player.team) {
        return % "ping_fieldupgrade_recondrone";
      } else {
        return % "ping_fieldupgrade_recondrone_hostile";
      }
    case #"hash_6362d6aae3e5a62e":
      if(ent.team == player.team) {
        return % "ping_killstreak_drone_swarm";
      } else {
        return % "ping_killstreak_drone_swarm_hostile";
      }
    case #"hash_19dd9a3a4147e09e":
      if(ent.team == player.team) {
        return % "ping_killstreak_lrad";
      } else {
        return % "ping_killstreak_lrad_hostile";
      }
    case #"hash_b571a6187bf67f9e":
      if(ent.team == player.team) {
        return % "ping_killstreak_missile_turret";
      } else {
        return % "ping_killstreak_missile_turret_hostile";
      }
    case #"hash_ab5712e297cd430e":
      if(ent.team == player.team) {
        return % "ping_killstreak_remoteturret";
      } else {
        return % "ping_killstreak_remoteturret_hostile";
      }
    case #"hash_7a687f6a4d685110":
      if(ent.team == player.team) {
        return % "ping_killstreak_switchblade_drone";
      } else {
        return % "ping_killstreak_switchblade_drone_hostile";
      }
    case #"hash_59aa7e461fc04a44":
    case #"hash_55af30c2f519570a":
    case #"hash_4d2e080857f4ddbe":
    case #"hash_3188799009d92bfe":
      if(ent.team == player.team) {
        return % "ping_killstreak_generic";
      } else {
        return % "ping_killstreak_generic_hostile";
      }
    case #"hash_11368ff3af541278":
      if(ent.team == player.team) {
        return % "ping_killstreak_airstrike_generic";
      } else {
        return % "ping_killstreak_airstrike_generic_hostile";
      }
    default:
      assertmsg("<dev string:x4a>" + "<dev string:x1a0>" + ent.streakname);
      break;
  }
}

function private function_d69c38de3f2499cd(pingindex) {
  player = self;

  if(!isbrgamemode() && game_utility::getgametype() != "ob") {
    return % "ping_location_go";
  }

  playerobjectiveindex = player calloutmarkerping_getgscobjectiveindex(pingindex);
  assert(isint(playerobjectiveindex));

  if(isDefined(level.questinfo.quests["vip"].instances)) {
    foreach(teamstruct in level.questinfo.quests["vip"].instances) {
      var_bcf4cc501b0f86ee = teamstruct.objectiveiconid;

      if(!isDefined(var_bcf4cc501b0f86ee)) {
        continue;
      }

      if(var_bcf4cc501b0f86ee == playerobjectiveindex) {
        return % "ping_enemy_infantry";
      }
    }
  }

  if(isDefined(level.pleaforhelp.var_1507da1e1c1f7352)) {
    foreach(request in level.pleaforhelp.var_1507da1e1c1f7352) {
      if(request.objid != playerobjectiveindex) {
        continue;
      }

      return % "ping_request_revive_confirm";
    }
  }

  var_67ca9956940b0e25 = objective_geticon(playerobjectiveindex);

  if(isDefined(var_67ca9956940b0e25)) {
    switch (var_67ca9956940b0e25) {
      case #"hash_1075324f0436e1a1":
        return % "ping_loadout";
      case #"hash_cee0c70275feca19":
        return % "ping_loot_killstreak_carepackage";
      case #"hash_4cbfef445e35dd14":
        return % "ping_loot_cash";
      case #"hash_4abd0ee7bbd5963a":
        return % "ping_buystation";
      case #"hash_12d67c7796befcfc":
        return % "ping_cache";
      case #"hash_d4a79fe5867b0334":
        return % "ping_contract_initial_generic";
      case #"hash_90ee989288818d54":
        return % "ping_objective_destroy_generic";
      case #"hash_f128412207d3dff":
      case #"hash_ef52726f863e918c":
        return % "ping_objective_defend_generic";
      case #"hash_e72b710c86eed3e4":
        return % "ping_objective_spotted_device";
      case #"hash_c810e4c79ffe58":
        return % "ping_boss_generic";
      case #"hash_512b4048208f0ea9":
        return % "ping_stash";
      case #"hash_52e64b07a8b95f29":
        return % "ping_cargo_lz";
      case #"hash_fa801fd3fbd9ee68":
      case #"hash_fa8021d3fbd9f18e":
      case #"hash_fa8022d3fbd9f321":
      case #"hash_fa8024d3fbd9f647":
        return % "ping_loot_generic";
      case #"hash_a6aad43a264df73e":
        return % "ping_area_denial";
      case #"hash_9a83299fed6cd67c":
      case #"hash_9a832a9fed6cd80f":
      case #"hash_9a832c9fed6cdb35":
        return % "ping_location_go";
      case #"hash_83e85ba1660c3e37":
      case #"hash_9fd5b4d0b29537a3":
      case #"hash_a564203327b04cfa":
        return % "ping_killstreak_generic";
      default:
        break;
    }
  }

  var_71c9ca189a11eb61 = undefined;

  if(player function_5c766d1d0140b86("ui_br_objective_index")) {
    var_71c9ca189a11eb61 = player getclientomnvar("ui_br_objective_index");
  }

  if(isDefined(var_71c9ca189a11eb61) && var_71c9ca189a11eb61 != 0) {
    questref = tablelookup("mp/brmissions.csv", 0, var_71c9ca189a11eb61, 1);
    queststring = tablelookup("mp/brmissions.csv", 0, var_71c9ca189a11eb61, 18);
    var_34ef49eae9d8dacb = % "ping_contract_initial_generic";

    if(queststring) {
      assert(isstring(queststring));

      switch (queststring) {
        case #"hash_96e641d7fe5b1cf1":
        case #"hash_d43a3732d39e4a11":
        case #"hash_de61e484b9734ea1":
          return % "ping_contract_initial_bounty";
        case #"hash_96815ed47cc355cf":
          return % "hash_5c9169b641a2dfb1";
        case #"hash_cc7c1c701864c7bf":
        case #"hash_d0eb8b9de6742b83":
          return % "hash_5c9169b641a2dfb1";
        case #"hash_5c57b61aa79410db":
          return % "ping_cache";
        case #"hash_d0eb63c46c25ef55":
          return % "ping_contract_initial_secureintel";
        case #"hash_7b0c576c4a7e4890":
          return % "ping_contract_initial_mostwanted";
        case #"hash_bf5597954aaed3d7":
          return % "ping_contract_initial_recon";
        case #"hash_d22bc78737d8a069":
          if(isDefined(questref) && questref == "elite_safecracker") {
            return #"ping_objective_capture_generic";
          }

          return var_34ef49eae9d8dacb;
        case #"hash_f4a9126c03d3385b":
          if(isDefined(questref) && questref == "dmz_domination") {
            return % "ping_uploadstation";
          }

          return % "ping_target_area";
        case #"hash_75b6db03edb1e84e":
          return % "ping_contract_initial_elimination";
        case #"hash_194f31f722d1fa09":
        case #"hash_82ea0e6e4f123b62":
          return % "ping_contract_initial_trap";
        case #"hash_e0b82e0f064c17d6":
          if(var_71c9ca189a11eb61 == 46) {
            return % "ping_hostage";
          }

          return % "ping_hostage_lz";
        case #"hash_e91729d4ef79ca26":
          return % "ping_contract_initial_geigersearch";
        case #"hash_37bb23543c319104":
          return % "ping_elimtarget";
        case #"hash_1e754eb11fa62651":
        case #"hash_9db32d30f2603c35":
          return % "ping_contract_initial_cargo";
        case #"hash_cf3abe09f0094696":
          return % "ping_location_go";
        case #"hash_4f0e37558d043245":
          if(isDefined(questref) && questref == "zombienest_eliminate") {
            return #"ping_enemy_infantry";
          }

          break;
        default:
          break;
      }
    }
  }

  return % "ping_location_go";
}

function private function_9e0228b5d7c1a88a(weaponname) {
  if(isDefined(level.br_pickups.var_e2015499439c7b35)) {
    if(isDefined(level.br_pickups.var_e2015499439c7b35[weaponname])) {
      return level.br_pickups.var_e2015499439c7b35[weaponname];
    }
  }

  if(isDefined(level.br_lootiteminfo[weaponname]) && isDefined(level.br_lootiteminfo[weaponname].fullweaponobj)) {
    weaponname = level.br_lootiteminfo[weaponname].fullweaponobj.basename;
  }

  if(isDefined(weaponname) && (issubstr(weaponname, "iw9_dm_la700") || issubstr(weaponname, "iw9_dm_xmike2010"))) {
    weaponname = weaponname == "iw9_dm_la700" ? "iw9_sn_la700" : "iw9_sn_xmike2010";
  }

  if(issubstr(weaponname, "_me_riotshield")) {
    return % "ping_loot_weapon_riotshield";
  }

  if(issubstr(weaponname, "_me_") || isendstr(weaponname, "_me")) {
    return % "ping_loot_weapon_melee";
  }

  if(issubstr(weaponname, "_pi_") || isendstr(weaponname, "_pi")) {
    return % "ping_loot_weapon_pistol";
  }

  if(issubstr(weaponname, "_sh_") || isendstr(weaponname, "_sh")) {
    return % "ping_loot_weapon_shotgun";
  }

  if(issubstr(weaponname, "_sm_") || isendstr(weaponname, "_sm")) {
    return % "ping_loot_weapon_smg";
  }

  if(issubstr(weaponname, "_ar_") || isendstr(weaponname, "_ar")) {
    return % "ping_loot_weapon_assaultrifle";
  }

  if(issubstr(weaponname, "_lm_") || isendstr(weaponname, "_lm")) {
    return % "ping_loot_weapon_lmg";
  }

  if(!issubstr(weaponname, "crossbow") && (issubstr(weaponname, "_dm_") || isendstr(weaponname, "_dm"))) {
    return % "ping_loot_weapon_dmr";
  }

  if(!issubstr(weaponname, "crossbow") && (issubstr(weaponname, "_sn_") || isendstr(weaponname, "_sn"))) {
    return % "ping_loot_weapon_sniper";
  }

  if(issubstr(weaponname, "_la_") || isendstr(weaponname, "_la")) {
    return % "ping_loot_weapon_launcher";
  }

  if(issubstr(weaponname, "_br_") || isendstr(weaponname, "_br")) {
    return % "ping_loot_equipment_battlerifle";
  }

  return % "ping_loot_generic";
}

function private function_3646a31d44c6cb4c(pingindex) {
  player = self;
  var_71c9ca189a11eb61 = undefined;

  if(player function_5c766d1d0140b86("ui_br_objective_index")) {
    var_71c9ca189a11eb61 = player getclientomnvar("ui_br_objective_index");
  }

  if(isDefined(var_71c9ca189a11eb61) && var_71c9ca189a11eb61 != 0) {
    queststring = tablelookup("mp/brmissions.csv", 0, var_71c9ca189a11eb61, 18);

    if(queststring) {
      assert(isstring(queststring));

      switch (queststring) {
        case #"hash_f4a9126c03d3385b":
          return % "ping_uploadstation_confirm";
        case #"hash_e0b82e0f064c17d6":
          return % "ping_hostage";
        default:
          return % "ping_response_copy";
      }
    }
  }

  playerobjectiveindex = player calloutmarkerping_getgscobjectiveindex(pingindex);
  var_67ca9956940b0e25 = objective_geticon(playerobjectiveindex);

  if(isDefined(var_67ca9956940b0e25)) {
    switch (var_67ca9956940b0e25) {
      case #"hash_1075324f0436e1a1":
        return % "ping_loadout_confirm";
      default:
        break;
    }
  }

  return % "ping_response_copy";
}

function private function_2b98fcf98aa0a430(pingindex, var_5839667339c20dd2, var_49b59c3e1ea1c6fc) {
  player = self;
  var_6675b0888e2dbc2 = player function_689a4266a29aac13(pingindex);

  if(isDefined(var_5839667339c20dd2.type)) {
    var_572a3032dd418b15 = var_5839667339c20dd2.type;
  } else {
    assertmsg("<dev string:x4a>" + "<dev string:x1d4>" + var_6675b0888e2dbc2);
    return "";
  }

  if(utility::issharedfuncdefined(#"game", #"hash_2d6603ce4710caa8")) {
    itembundlename = [[utility::getsharedfunc(#"game", #"hash_2d6603ce4710caa8")]](var_572a3032dd418b15);

    if(isDefined(itembundlename)) {
      itembundle = getscriptbundle(itembundlename);

      if(isDefined(itembundle.var_c048a47fe4e742cd)) {
        return itembundle.var_c048a47fe4e742cd;
      }
    }
  }

  voalias = function_85fa008040445d0a(var_6675b0888e2dbc2);
  assert(isDefined(voalias), "<dev string:x4a>" + "<dev string:x21e>" + pingindex + "<dev string:x231>");
  return voalias;
}

function function_a3f0d6526c09f579(var_1a1693d867b8b00b, origin) {
  return createcallout(var_1a1693d867b8b00b, origin, undefined, undefined, undefined, undefined);
}

function function_81aa43aad6e47820(entnum) {
  return createcallout(undefined, undefined, entnum, undefined, undefined, undefined);
}

function function_920a63c06abdefe8(scriptableindex) {
  return createcallout(undefined, undefined, undefined, scriptableindex, undefined, undefined);
}

function function_5d7b7302e94b97c2(objectiveindex, origin) {
  return createcallout(function_1bf3a084cfe14025(6), origin, undefined, undefined, objectiveindex, undefined);
}

function createcallout(var_1a1693d867b8b00b, origin, entnum, scriptableindex, objectiveindex, lootid) {
  player = self;
  var_d105e16681803e78 = player function_5b559ee032d5a74d(var_1a1693d867b8b00b, origin, entnum, scriptableindex, objectiveindex, lootid);

  if(isDefined(var_d105e16681803e78)) {
    oldowner = getentbynum(var_d105e16681803e78.var_764a44544adc0986);

    if(isPlayer(oldowner)) {
      function_d0c9142e4fc396b("Remove Callout ID Notify ( reallocated ) | pingIndex: " + var_d105e16681803e78.pingindex);
      oldowner callback::callback(#"hash_d189d329a3acefce", {
        #pingindex: var_d105e16681803e78.pingindex
      });
      oldowner notify("predictiveCalloutClear_" + var_d105e16681803e78.pingindex);
    }

    return var_d105e16681803e78.pingindex;
  }
}

function function_7c0ee9d4b604e6d6(pingindex) {
  player = self;

  if(!isDefined(player)) {
    return;
  }

  if(!player isowner(pingindex)) {
    function_d0c9142e4fc396b("Remove Callout ( failed due to owner mismatch ) | pingIndex: " + pingindex);
  } else {
    function_d0c9142e4fc396b("Remove Callout | pingIndex: " + pingindex);
    var_6675b0888e2dbc2 = player function_689a4266a29aac13(pingindex);

    if(function_4838d0aa6e70099f(var_6675b0888e2dbc2)) {
      player function_ebd71b44b1839e3a(pingindex);

      if(function_312dddfe3b19adcc(var_6675b0888e2dbc2)) {
        player function_c9183cb1c2e26e82(player.team);
      }
    }
  }

  function_d0c9142e4fc396b("Remove Callout ID Notify ( removed ) | pingIndex: " + pingindex);
  player callback::callback(#"hash_d189d329a3acefce", {
    #pingindex: pingindex
  });
  player notify("predictiveCalloutClear_" + pingindex);
}

function function_3c501da3379eca0a(player, pingindex, endonnotifies, waittillnotifies, waittilltimeout) {
  entity = self;

  if(!isPlayer(player)) {
    return;
  }

  player endon(#"disconnect");
  player endon("predictiveCalloutClear_" + pingindex);

  if(isDefined(endonnotifies)) {
    foreach(endonnotify in endonnotifies) {
      entity endon(endonnotify);
    }
  }

  function_d0c9142e4fc396b("Remove Callout On Notify Or Timeout | pingIndex: " + pingindex);

  if(isDefined(waittilltimeout) && isDefined(waittillnotifies)) {
    entity utility::waittill_any_in_array_or_timeout(waittillnotifies, waittilltimeout);
  } else if(isDefined(waittilltimeout)) {
    wait waittilltimeout;
  } else if(isDefined(waittillnotifies)) {
    entity utility::waittill_any_in_array(waittillnotifies);
  }

  player function_7c0ee9d4b604e6d6(pingindex);
}

function function_608710c894185549(player, var_f9cbeef79559c7a4, var_a59bd411b381cf9e) {
  if(!isDefined(self)) {
    return;
  }

  if(isDefined(player)) {
    var_617b809b7b307e57 = self function_da3bdbe814b866ea(player, var_f9cbeef79559c7a4 ?? 0, var_a59bd411b381cf9e ?? 0);
  } else {
    var_617b809b7b307e57 = self function_da3bdbe814b866ea();
  }

  if(isDefined(var_617b809b7b307e57)) {
    foreach(var_f3ce059302e00a86 in var_617b809b7b307e57) {
      player = getentbynum(var_f3ce059302e00a86.pingowner);

      if(isPlayer(player)) {
        player callback::callback(#"hash_d189d329a3acefce", {
          #pingindex: var_f3ce059302e00a86.pingindex
        });
        player notify("predictiveCalloutClear_" + var_f3ce059302e00a86.pingindex);
      }
    }
  }
}

function function_73084f64fa34a5a8(objid) {
  var_617b809b7b307e57 = function_4fa2e841f13f049b(objid);

  if(isDefined(var_617b809b7b307e57)) {
    foreach(var_f3ce059302e00a86 in var_617b809b7b307e57) {
      player = getentbynum(var_f3ce059302e00a86.pingowner);

      if(isPlayer(player)) {
        player callback::callback(#"hash_d189d329a3acefce", {
          #pingindex: var_f3ce059302e00a86.pingindex
        });
        player notify("predictiveCalloutClear_" + var_f3ce059302e00a86.pingindex);
      }
    }
  }
}

function private function_8a4d6dcfa97e09b9(pingindex, gscobjectiveid) {
  assert(isPlayer(self), "<dev string:x4a>" + "<dev string:x256>");
  self endon(#"disconnect");
  self endon("predictiveCalloutClear_" + pingindex);

  while(true) {
    level waittill(#"hash_955593ee5af0892", var_e293588b3799f980);

    if(function_8ce0bcb0b252dd8c(self, var_e293588b3799f980) && isDefined(var_e293588b3799f980) && var_e293588b3799f980 == gscobjectiveid) {
      function_d0c9142e4fc396b("Objective started progress | pingIndex: " + pingindex + " | gscObjID: " + gscobjectiveid);
      break;
    }
  }

  function_7c0ee9d4b604e6d6(pingindex);
}

function private function_cc9f870e186699b2(pingindex, objective) {
  assert(isPlayer(self), "<dev string:x4a>" + "<dev string:x291>");
  self endon(#"disconnect");
  self endon("predictiveCalloutClear_" + pingindex);

  while(true) {
    results = level utility::waittill_any_return_params("Objective_Delete", "Objective2_Removed");
    assert(results.size > 0);
    var_9af4f2b4d2b7c0a2 = results[0];

    if(var_9af4f2b4d2b7c0a2 == objective) {
      function_d0c9142e4fc396b(results["message"] + " | pingIndex: " + pingindex + " | objective: " + objective);
      break;
    }
  }

  function_7c0ee9d4b604e6d6(pingindex);
}

function private function_cf0846e552a84a6d(pingindex, ent) {
  assert(isPlayer(self), "<dev string:x4a>" + "<dev string:x2c6>");
  self endon(#"disconnect");
  self endon("predictiveCalloutClear_" + pingindex);
  function_d0c9142e4fc396b("Watch Entity Death or Enemy Disconnect | pingIndex: " + pingindex);

  if(!isDefined(ent)) {
    assertmsg("<dev string:x4a>" + "<dev string:x30e>");
  }

  if(!isent(ent)) {
    ent utility::waittill_any("death", "pickup", "explode");
    return;
  }

  if(isPlayer(ent)) {
    var_6675b0888e2dbc2 = self function_689a4266a29aac13(pingindex);

    if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(16)) {
      ent utility::waittill_any_return("death", "disconnect", "meatshield_victim_stop");
      function_7c0ee9d4b604e6d6(pingindex);
    } else if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(15)) {
      ent utility::waittill_any_return("death", "disconnect", "last_stand_exit");
      function_7c0ee9d4b604e6d6(pingindex);
    } else {
      val = ent utility::waittill_any_return("death", "disconnect");

      if(isDefined(level.gamemodebundle) && !level.gamemodebundle.var_f4e48b424f63dbea || val == "disconnect") {
        function_7c0ee9d4b604e6d6(pingindex);
      } else {
        thread function_40df08cd2d68aaf2(pingindex, ent, 1);
      }
    }

    return;
  }

  if(isagent(ent)) {
    ent waittill(#"death");

    if(isDefined(level.gamemodebundle) && !level.gamemodebundle.var_f4e48b424f63dbea) {
      function_7c0ee9d4b604e6d6(pingindex);
    } else {
      thread function_40df08cd2d68aaf2(pingindex, ent, 1);
    }

    return;
  }

  if(!ent.isdestroyed) {
    ent utility::waittill_any("death", "pickup", "explode");
  }

  function_7c0ee9d4b604e6d6(pingindex);
}

function private function_9fd0d821f6f15ec5(scriptable, pingindex) {
  self endon(#"disconnect");
  self endon("predictiveCalloutClear_" + pingindex);
  volumes = scriptable.var_42ad2e0f6b95770c;

  foreach(volume in volumes) {
    if(ispointinvolume(self.origin, volume)) {
      return;
    }
  }

  while(true) {
    if(!self || !self.origin) {
      return;
    }

    foreach(volume in volumes) {
      if(ispointinvolume(self.origin, volume)) {
        function_7c0ee9d4b604e6d6(pingindex);
        return;
      }
    }

    wait 1;
  }
}

function private function_5caad5f73686f102(pingindex) {
  self endon(#"disconnect");
  self endon("predictiveCalloutClear_" + pingindex);
  pingorigin = self calloutmarkerping_getorigin(pingindex);

  if(!isDefined(pingorigin)) {
    return;
  }

  var_c3967be0166f0514 = distance(self.origin, pingorigin);
  wait level.gamemodebundle.var_fc7a5012513e5ea4 ?? 30;

  while(true) {
    if(!self || !self.origin) {
      return;
    }

    pingorigin = self calloutmarkerping_getorigin(pingindex);

    if(!isDefined(pingorigin)) {
      return;
    }

    newdistance = distance(self.origin, pingorigin);

    if(newdistance - var_c3967be0166f0514 > (level.gamemodebundle.var_c70e0a3d16c70890 ?? 3000)) {
      break;
    }

    var_c3967be0166f0514 = min(var_c3967be0166f0514, newdistance);
    wait level.gamemodebundle.var_ad30d3a72d6235de ?? 10;
  }

  function_7c0ee9d4b604e6d6(pingindex);
}

function private function_22590e3bb8fc520f(pingindex) {
  player = self;
  assert(isPlayer(player), "<dev string:x4a>" + "<dev string:x36e>");
  player endon(#"disconnect");
  player endon("predictiveCalloutClear_" + pingindex);
  var_6675b0888e2dbc2 = player function_689a4266a29aac13(pingindex);

  if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(13)) {
    if(getdvarint(@ "hash_6f618729986d661", 1) && utility::ismp() && utility::issharedfuncdefined(#"ping", #"hash_eb55e33b8fdff10c")) {
      function_d0c9142e4fc396b("Watch For Container Item Taken | pingIndex: " + pingindex);
      lootid = player function_d3e0d9364e4846b8(pingindex);
      [[utility::getsharedfunc(#"ping", #"hash_eb55e33b8fdff10c")]](player, player.var_50f741a14f09a6, lootid);
      player function_7c0ee9d4b604e6d6(pingindex);
    }
  }
}

function private watchplayerdeathordisconnect(pingindex) {
  player = self;
  assert(isPlayer(player), "<dev string:x4a>" + "<dev string:x36e>");
  player endon("predictiveCalloutClear_" + pingindex);
  function_d0c9142e4fc396b("Watch Player Death or Disconnect | pingIndex: " + pingindex);
  player waittill(#"death_or_disconnect");
}

function private function_e71b2929741ec776(pingindex, pingduration, pingowner, calloutentity) {
  assert(pingowner isowner(pingindex), "<dev string:x4a>" + "<dev string:x3ac>");
  level endon(#"game_ended");
  pingowner endon(#"disconnect");
  pingowner endon("predictiveCalloutClear_" + pingindex);
  var_6675b0888e2dbc2 = pingowner function_689a4266a29aac13(pingindex);

  if(!function_b3c77a671d251a32(pingowner, var_6675b0888e2dbc2, calloutentity)) {
    return;
  }

  squad = teams::getsquadmates(pingowner.team, pingowner.sessionsquadid);

  foreach(teammate in squad) {
    if(teammate.customPingDurationEnabled && teammate.var_6793010c02e4ac69 != pingduration) {
      thread function_75fc53e05e9bacf9(pingindex, pingowner, teammate);
    }
  }
}

function private function_75fc53e05e9bacf9(pingindex, pingowner, player) {
  assert(isDefined(pingowner), "<dev string:x4a>" + "<dev string:x3fd>");
  assert(isDefined(player), "<dev string:x4a>" + "<dev string:x44d>");
  level endon(#"game_ended");
  player endon(#"disconnect");
  pingowner endon(#"disconnect");
  pingowner endon("predictiveCalloutClear_" + pingindex);
  wait player.var_6793010c02e4ac69;
  pingowner calloutmarkerping_hide(pingindex, player);
}

function private function_5eb1d042d1816e5(pingindex) {
  player = self;
  assert(isPlayer(self), "<dev string:x4a>" + "<dev string:x4aa>");
  self endon(#"disconnect");
  self endon("predictiveCalloutClear_" + pingindex);
  function_d0c9142e4fc396b("Watch Player Enter Spectate | pingIndex: " + pingindex);
  player waittill(#"br_spectatorInitialized");
  function_7c0ee9d4b604e6d6(pingindex);
}

function private function_29ccf2e3d1394014(pingindex, scriptableinstance) {
  assert(isPlayer(self), "<dev string:x4a>" + "<dev string:x4e4>");
  self endon(#"disconnect");
  self endon("predictiveCalloutClear_" + pingindex);
  function_d0c9142e4fc396b("Watch Scriptable Death | pingIndex: " + pingindex);

  if(!isDefined(scriptableinstance)) {
    assertmsg("<dev string:x4a>" + "<dev string:x51a>");
  } else if(scriptableinstance.type == "equip_fulton_mp") {
    ent = scriptableinstance.entity;

    if(!isDefined(ent)) {
      assertmsg("<dev string:x4a>" + "<dev string:x57d>");
      return;
    }

    ent utility::waittill_any("death", "fulton_takeoff");
  } else {
    var_f5e6eb6864d9f8b9 = utility::function_e153375527829ec3(scriptableinstance.origin, "undefined", "CalloutMarkerPing: " + ": scriptableInstance.entity.script_noteworthy is undefined");

    if(isDefined(scriptableinstance.entity) && isDefined(scriptableinstance.entity.script_noteworthy)) {
      var_e654d25fff3a78b9 = scriptableinstance.entity.script_noteworthy;
    } else {
      var_e654d25fff3a78b9 = var_f5e6eb6864d9f8b9;
    }

    level utility::waittill_any("lootcache_opened_kill_callout" + var_f5e6eb6864d9f8b9, "dropbag_kill_callout_" + var_f5e6eb6864d9f8b9, "tablethide_kill_callout_" + var_f5e6eb6864d9f8b9, "carriable_kill_callout_" + var_f5e6eb6864d9f8b9, "buystation_kill_callout_" + var_f5e6eb6864d9f8b9, "redeploy_drone_kill_callout_" + var_f5e6eb6864d9f8b9, "forced_kill_callout_" + var_e654d25fff3a78b9);
  }

  function_d0c9142e4fc396b("Watch scriptable death ( removed ) | pingIndex: " + pingindex);
  function_7c0ee9d4b604e6d6(pingindex);
}

function private function_f6f35d6a067ae17d(pingindex, ent) {
  if(!isent(ent) || !isDefined(level.calloutmarkerping.var_67d542069cffe312)) {
    return;
  }

  player = self;
  assert(isPlayer(player), "<dev string:x4a>" + "<dev string:x5b7>");

  if(!level.teambased) {
    outline = outline::outlineenableforplayer(ent, player, level.calloutmarkerping.var_67d542069cffe312, "perk");
  } else if(squad_utility::shouldmodesetsquads()) {
    outline = outline::outlineenableforsquad(ent, player.team, player.sessionsquadid, level.calloutmarkerping.var_67d542069cffe312, "perk");
  } else {
    outline = outline::outlineenableforteam(ent, player.team, level.calloutmarkerping.var_67d542069cffe312, "perk");
  }

  player utility::waittill_any("disconnect", "predictiveCalloutResetTimeout_" + pingindex, "predictiveCalloutClear_" + pingindex);
  outline::outlinedisable(outline, ent);
}

function private function_56ba20e4a3880f55(pingindex, plunderrepository) {
  player = self;
  plunderrepository.ispinged = 1;
  br_plunder::plunder_updateanchoredwidgetforplayers(plunderrepository, teams::getfriendlyplayers(plunderrepository.team));
  plunderrepository thread function_3c501da3379eca0a(player, pingindex, undefined, ["plunder_repository_used"], undefined);
  player utility::waittill_any("disconnect", "predictiveCalloutClear_" + pingindex);

  if(isDefined(plunderrepository)) {
    plunderrepository.ispinged = undefined;
    br_plunder::plunder_updateanchoredwidgetforplayers(plunderrepository, teams::getfriendlyplayers(plunderrepository.team));
  }
}

function onplayerdisconnect(player) {
  if(!isDefined(player)) {
    return;
  }

  player function_5a33bcee47519dd6();
}

function function_5a33bcee47519dd6() {
  player = self;

  if(isDefined(player)) {
    for(pingindex = 0; pingindex < 10; pingindex++) {
      isowner = player isowner(pingindex);

      if(isowner) {
        player function_7c0ee9d4b604e6d6(pingindex);
      }
    }
  }
}

function private function_6600f789bf67d116() {
  player = self;

  if(isDefined(player)) {
    assert(utility::issharedfuncdefined(#"game", #"getsquadmates"));
    playersquad = [[utility::getsharedfunc(#"game", #"getsquadmates")]](player.team, player.sessionsquadid, 0);
    player function_ea6c1cfc8cd997d0(player, playersquad);
  }
}

function function_e2222b6148ff1148(var_161ebf5f1f5d2368) {
  var_22ccb27faf250166 = 0;

  foreach(player in level.players) {
    player function_5a33bcee47519dd6();

    if(var_161ebf5f1f5d2368) {
      var_22ccb27faf250166++;

      if(var_22ccb27faf250166 % 10 == 0) {
        waitframe();
      }
    }
  }
}

function private function_332348019c1847cf(var_8ab57faf0a8b11f9) {
  player = self;
  assert(isDefined(player.calloutmarkerpingvohandlerpool));
  assert(isstring(var_8ab57faf0a8b11f9));

  if(!isDefined(player.calloutmarkerpingvohandlerpool[var_8ab57faf0a8b11f9])) {
    return false;
  }

  return true;
}

function private function_a9288aca7c7d1d9b(currtime, var_8ab57faf0a8b11f9, var_8fc4a78287456db9) {
  player = self;
  assert(isDefined(player.calloutmarkerpingvohandlerpool));
  assert(isDefined(currtime));
  assert(isstring(var_8ab57faf0a8b11f9));
  assert(isDefined(var_8fc4a78287456db9));
  var_416395e8e5bf40cf = player.calloutmarkerpingvohandlerpool.size;

  if(var_416395e8e5bf40cf > 10) {
    return false;
  }

  sounddebouncelength = var_8fc4a78287456db9 + 500;
  var_7408fac87099eb8 = sounddebouncelength + currtime;
  assert(var_7408fac87099eb8 >= currtime);
  var_3e5f04ccd8254c40 = spawnStruct();
  var_3e5f04ccd8254c40.sounddebouncetimestamp = var_7408fac87099eb8;
  var_3e5f04ccd8254c40.cancelled = 0;
  player.calloutmarkerpingvohandlerpool[var_8ab57faf0a8b11f9] = var_3e5f04ccd8254c40;
  return true;
}

function private function_80318e181679da87(var_6675b0888e2dbc2, voalias, var_8fc4a78287456db9) {
  player = self;

  if(!isPlayer(player)) {
    return 0;
  }

  if(level.var_cba346acb8396ef5) {
    return 0;
  }

  if(player.var_cba346acb8396ef5 || !level.calloutmarkerping.var_46e3e5c01e080e76) {
    return 0;
  }

  currtime = gettime();
  var_8ab57faf0a8b11f9 = "pingAsset" + (var_6675b0888e2dbc2 ?? "Default");
  assert(isstring(var_8ab57faf0a8b11f9));
  var_5e6e3a93411ab516 = player function_332348019c1847cf(var_8ab57faf0a8b11f9);

  if(var_5e6e3a93411ab516) {
    sounddebouncetimestamp = player.calloutmarkerpingvohandlerpool[var_8ab57faf0a8b11f9].sounddebouncetimestamp;
    assert(isDefined(sounddebouncetimestamp));

    if(currtime >= sounddebouncetimestamp) {
      var_3003417a84baf3b7 = player function_a9288aca7c7d1d9b(currtime, var_8ab57faf0a8b11f9, var_8fc4a78287456db9);
      return istrue(var_3003417a84baf3b7);
    }

    if((voalias === #"ping_response_cancel" || voalias === % "ping_response_cancel") && player.calloutmarkerpingvohandlerpool[var_8ab57faf0a8b11f9].cancelled == 0) {
      player.calloutmarkerpingvohandlerpool[var_8ab57faf0a8b11f9].cancelled = 1;
      return 1;
    }

    return 0;
  }

  if(function_a9288aca7c7d1d9b(currtime, var_8ab57faf0a8b11f9, var_8fc4a78287456db9)) {
    if(voalias === #"ping_response_cancel" || voalias === % "ping_response_cancel") {
      player.calloutmarkerpingvohandlerpool[var_8ab57faf0a8b11f9].cancelled = 1;
    }

    return 1;
  }

  return 0;
}

function private function_15b4a8021dd45caf() {
  level endon(#"game_ended");
  assert(-1);

  while(true) {
    wait 10;
    currenttime = gettime();

    for(currentplayerindex = 0; currentplayerindex < level.players.size; currentplayerindex++) {
      player = level.players[currentplayerindex];

      if(!(isDefined(player) && isDefined(player.calloutmarkerpingvohandlerpool))) {
        continue;
      }

      foreach(key, valuestruct in player.calloutmarkerpingvohandlerpool) {
        assert(isstring(key));
        assert(isDefined(valuestruct));
        assert(isDefined(valuestruct.sounddebouncetimestamp));

        if(currenttime > valuestruct.sounddebouncetimestamp) {
          player.calloutmarkerpingvohandlerpool[key] = undefined;
        }
      }
    }
  }
}

function private function_bc5b494a22c7c6fe(alias, pingindex, var_de5624f4f93dc8f5) {
  player = self;

  if(!isPlayer(player) || !isDefined(alias)) {
    return;
  }

  if(!var_de5624f4f93dc8f5 && !soundexists(alias)) {
    assertmsg("<dev string:x4a>" + "<dev string:x5f4>" + alias);
  }

  pingent = undefined;
  pingorigin = undefined;

  if(isDefined(pingindex)) {
    pingent = player calloutmarkerping_getEnt(pingindex);
    pingorigin = player calloutmarkerping_getorigin(pingindex);
  }

  assert(utility::issharedfuncdefined(#"game", #"getsquadmates"));
  playersquad = [[utility::getsharedfunc(#"game", #"getsquadmates")]](player.team, player.sessionsquadid, 1);
  var_3a8bc18ac294bab5 = [];

  foreach(teammate in playersquad) {
    if(player.gulagarena && teammate.gulagarena || !player.gulagarena && !teammate.gulagarena || player == teammate) {
      var_3a8bc18ac294bab5[var_3a8bc18ac294bab5.size] = teammate;
    }
  }

  if(var_de5624f4f93dc8f5) {
    conversationstart(alias, player, var_3a8bc18ac294bab5);
    return;
  }

  foreach(teammate in var_3a8bc18ac294bab5) {
    if(player isspectatingplayer()) {
      var_c2115836b33512e6 = teammate;
    } else if(isDefined(pingent)) {
      var_c2115836b33512e6 = spawn("script_origin", pingent.origin);
      var_c2115836b33512e6.targetname = "calloutMarkerPing_PlayTeamSoundFX";
      var_c2115836b33512e6.istempsfxent = 1;
    } else if(isDefined(pingorigin)) {
      var_c2115836b33512e6 = spawn("script_origin", pingorigin);
      var_c2115836b33512e6.targetname = "calloutMarkerPing_PlayTeamSoundFX";
      var_c2115836b33512e6.istempsfxent = 1;
    } else {
      var_c2115836b33512e6 = player;
    }

    var_c2115836b33512e6 playsoundtoplayer(alias, teammate);

    if(isDefined(var_c2115836b33512e6.istempsfxent)) {
      var_c2115836b33512e6 delete();
    }
  }
}

function private play(voalias, var_6675b0888e2dbc2, targetent) {
  voowner = self;

  if(!isPlayer(voowner)) {
    return;
  }

  if(!isDefined(voalias) || isxhash(voalias) || voalias === % "" || voalias === "" || !isDefined(function_43b5ed5a14a56573(#"hash_acb759f30fd016ec", voalias))) {
    assertmsg("<dev string:x4a>" + "<dev string:x619>" + (var_6675b0888e2dbc2 ?? "<dev string:x64f>") + "<dev string:x659>" + (isDefined(voalias) ? getxhashsourcename(voalias) : "<dev string:x64f>"));
    return;
  }

  var_8c2afede4c2ab247 = 2000;
  canplayvo = voowner function_80318e181679da87(var_6675b0888e2dbc2, voalias, var_8c2afede4c2ab247);

  if(canplayvo) {
    logprint("calloutmarkerping::play - PlaySoundEvent()");
    logprint("self = " + voowner.name);
    logprint("sessionstate = " + voowner.sessionstate);
    logprint("targetEnt= " + isDefined(targetent));

    logprint("<dev string:x669>" + getxhashsourcename(voalias));

    if(isDefined(targetent)) {
      logprint("tEntclassname = " + targetent.classname);
      logprint("tEntOrigin= " + targetent.origin);

      if(isent(targetent) && isPlayer(targetent)) {
        logprint("tEntSessionstate = " + targetent.sessionstate);
      }
    }

    if(isent(targetent)) {
      voowner playsoundevent(voalias, targetent);
      return;
    }

    voowner playsoundevent(voalias);
  }
}

function private function_4d79a8423ef31d0f(pingindex) {
  self endon(#"disconnect");
  self endon("predictiveCalloutClear_" + pingindex);
  self notify(#"hash_30725d54809b4233");
  self endon(#"hash_30725d54809b4233");
  var_fcad0850ce2558a2 = self calloutmarkerping_getorigin(pingindex);

  while(true) {
    assert(isDefined(self) && isDefined(self.origin) && isDefined(var_fcad0850ce2558a2));
    wait level.calloutmarkerping.var_a13bd047242d1632;

    if(level.calloutmarkerping.var_5ab46aa76d3b8fae) {
      distancesq = level.calloutmarkerping.var_2b6fe1fe666bb60d;
      playersquad = teams::getfriendlyplayers(self.team, 1);

      foreach(teammate in playersquad) {
        teammatedistancesq = distancesquared(teammate.origin, var_fcad0850ce2558a2);

        if(teammatedistancesq < distancesq) {
          distancesq = teammatedistancesq;
        }
      }
    } else {
      distancesq = distancesquared(self.origin, var_fcad0850ce2558a2);
    }

    if(distancesq < level.calloutmarkerping.var_2b6fe1fe666bb60d) {
      function_bc5b494a22c7c6fe("uin_ping_cancel", pingindex);
      function_7c0ee9d4b604e6d6(pingindex);
      return;
    }
  }
}

function private function_663cea5889e99d33(pingindex, var_6675b0888e2dbc2, var_49b59c3e1ea1c6fc) {
  player = self;
  player function_bc5b494a22c7c6fe("uin_ping_cancel", pingindex);
  wait level.calloutmarkerping.var_99f5e69420e0dc29;

  if(isDefined(player)) {
    if(isPlayer(var_49b59c3e1ea1c6fc)) {
      var_49b59c3e1ea1c6fc play(%"ping_response_cancel", var_6675b0888e2dbc2);
      return;
    }

    player play(%"ping_response_cancel", var_6675b0888e2dbc2);
  }
}

function function_28eae04dcb53cf6b(pingindex, var_49b59c3e1ea1c6fc) {
  pingowner = self;
  var_6675b0888e2dbc2 = pingowner function_689a4266a29aac13(pingindex);
  pingowner function_663cea5889e99d33(pingindex, var_6675b0888e2dbc2, var_49b59c3e1ea1c6fc);
}

function private function_d10c13a769210655(pingindex, var_49b59c3e1ea1c6fc) {
  self notify(#"hash_d740197011fec0fa");
  self endon(#"hash_d740197011fec0fa");
  pingowner = self;
  var_6675b0888e2dbc2 = pingowner function_689a4266a29aac13(pingindex);
  voalias = undefined;

  if(function_4c1b7cae739d9840(var_6675b0888e2dbc2)) {
    var_25d80124122c8304 = pingowner calloutmarkerping_getEnt(pingindex);
    voalias = pingowner function_2b98fcf98aa0a430(pingindex, var_25d80124122c8304, var_49b59c3e1ea1c6fc);
  } else if(function_4095a4f8e53eb368(var_6675b0888e2dbc2)) {
    ent = pingowner calloutmarkerping_getEnt(pingindex);

    if(isent(ent)) {
      if(ent.subcategory == "elimTarget") {
        voalias = % "ping_elimtarget_confirm";
      } else if(isenemy(ent, pingowner)) {
        voalias = % "ping_enemy_confirm";
      } else if(issubstr(ent.model, "oxygen")) {
        voalias = % "ping_loot_confirm_oxygentank";
      } else if(issubstr(ent.model, "gas_cutter")) {
        voalias = % "ping_loot_confirm_buzzsaw";
      } else if(ent.var_24dfe30364488f30) {
        voalias = % "ping_exfil_heli_confirm";
      }
    }
  } else if(function_d929a855518b925a(var_6675b0888e2dbc2)) {
    if(isbrgamemode() && isDefined(pingowner.br_infil_type)) {
      voalias = % "ping_location_landing_confirm";
    }
  } else if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(6)) {
    voalias = pingowner function_3646a31d44c6cb4c(pingindex);
  }

  if(!isDefined(voalias)) {
    voalias = function_85fa008040445d0a(var_6675b0888e2dbc2);
  }

  wait level.calloutmarkerping.var_a6b600bf191f7c69;

  if(isPlayer(var_49b59c3e1ea1c6fc)) {
    var_49b59c3e1ea1c6fc play(voalias, var_6675b0888e2dbc2);
    return;
  }

  if(isDefined(pingowner)) {
    pingowner play(voalias, var_6675b0888e2dbc2);
  }
}

function private function_498993d2ef305f85(pingindex) {
  self notify(#"hash_e4063f20287a6664");
  self endon(#"hash_e4063f20287a6664");
  player = self;
  player endon(#"hash_2f4aa91016243eda");
  player endon("predictiveCalloutClear_" + pingindex);
  wait level.calloutmarkerping.var_1b35316c6e7faf23;

  if(isDefined(player)) {
    player function_df7a1fc92c2b5b29(pingindex);
  }
}

function private function_7ed535eadcb02974(pingindex, calloutvehicleentity) {
  self endon(#"disconnect");
  self endon("predictiveCalloutClear_" + pingindex);
  assert(isPlayer(self));
  assert(isent(calloutvehicleentity) && calloutvehicleentity vehicle::is_vehicle());
  var_5978e11d48261aa4 = calloutvehicleentity getentitynumber();
  var_c10b7272d2bcc5c = "forced_kill_callout_" + var_5978e11d48261aa4;
  tick = 0.25;
  var_86263f9c4c75933d = 0;
  pingownerteam = self.team;
  var_d63eaed5cf083a4c = isvehicleoccupiedbyenemy(calloutvehicleentity, pingownerteam);

  while(true) {
    var_bdbcac67c0f0bc0c = function_dd96b6ae4be5ae38(pingindex, calloutvehicleentity, pingownerteam);

    if(var_bdbcac67c0f0bc0c) {
      function_7c0ee9d4b604e6d6(pingindex);
      return;
    }

    isvehicleoccupiedbyenemy = isvehicleoccupiedbyenemy(calloutvehicleentity, pingownerteam);
    var_4081b8b1191c67e2 = 0;

    if(utility::issharedfuncdefined(#"teams", #"hash_37e3c17230e1ac5f")) {
      var_4081b8b1191c67e2 = utility::callsharedfunc(#"teams", #"hash_37e3c17230e1ac5f", calloutvehicleentity.vehicleteam);
    }

    if(isvehicleoccupiedbyenemy && !var_4081b8b1191c67e2) {
      if(!var_d63eaed5cf083a4c) {
        function_7c0ee9d4b604e6d6(pingindex);
      }

      var_86263f9c4c75933d += tick;

      if(var_86263f9c4c75933d >= level.calloutmarkerping.var_7dad33dc75610e40) {
        vehicleowner = calloutvehicleentity getvehicleowner();

        if(function_fdd3752869f6c712(calloutvehicleentity)) {
          thread function_40df08cd2d68aaf2(pingindex, calloutvehicleentity, undefined, 1);
          return;
        }

        if(isDefined(vehicleowner)) {
          thread function_40df08cd2d68aaf2(pingindex, vehicleowner);
          return;
        }

        function_7c0ee9d4b604e6d6(pingindex);
        return;
      }
    }

    message = function_4f44dd3a8b94d7c3(tick, var_c10b7272d2bcc5c);

    if(message == var_c10b7272d2bcc5c) {
      function_7c0ee9d4b604e6d6(pingindex);
      return;
    }
  }
}

function function_4f44dd3a8b94d7c3(timeout, string1) {
  ent = spawnStruct();

  if(isDefined(string1)) {
    childthread utility::waittill_string_no_endon_death(string1, ent);
  }

  ent childthread utility::timeout_struct(timeout);
  ent waittill(#"returned", msg);
  ent notify(#"die");
  return msg;
}

function private function_dd96b6ae4be5ae38(pingindex, calloutvehicleentity, pingownerteam) {
  pingowner = self;
  var_703c8ada3ba8b088 = 0;
  playersquad = [[utility::getsharedfunc(#"game", #"getsquadmates")]](pingownerteam, pingowner.sessionsquadid, 1);

  foreach(player in playersquad) {
    if(player vehicle::is_in_vehicle() && player.vehicle == calloutvehicleentity) {
      pingowner calloutmarkerping_hide(pingindex, player);
      var_703c8ada3ba8b088++;
    }
  }

  if(var_703c8ada3ba8b088 == playersquad.size) {
    return true;
  }

  return false;
}

function private isvehicleoccupiedbyenemy(calloutvehicleentity, pingownerteam) {
  var_6ca6947b3230b57a = isDefined(calloutvehicleentity.ownerteam) && calloutvehicleentity.ownerteam != pingownerteam || isDefined(calloutvehicleentity.vehicleteam) && calloutvehicleentity.vehicleteam != pingownerteam;
  isvehicleoccupied = isDefined(calloutvehicleentity.isempty) && calloutvehicleentity.isempty == 0 || isDefined(calloutvehicleentity.vehicleteam);

  if(isvehicleoccupied && var_6ca6947b3230b57a) {
    return true;
  }

  return false;
}

function private function_fdd3752869f6c712(calloutvehicleentity) {
  return istrue(calloutvehicleentity.var_4b70483c15214db8);
}

function private function_e347a0ed35abfcdc(pingindex, var_6f4b7f4ba67dcb01, cancelreason, var_45d67c382f4bf4f6) {
  pingowner = self;

  if(!isDefined(pingowner.var_9f31be02d87c5511)) {
    return;
  }

  var_3a53cbced80b5015 = pingowner.var_9f31be02d87c5511[pingindex];

  if(!(isDefined(var_3a53cbced80b5015) && isDefined(var_3a53cbced80b5015.var_6675b0888e2dbc2))) {
    return;
  }

  var_6675b0888e2dbc2 = var_3a53cbced80b5015.var_6675b0888e2dbc2;

  if(!isDefined(pingowner.var_e86c729ae2db47a0[var_6675b0888e2dbc2])) {
    return;
  }

  var_7fadae37a08b62d9 = function_5e10f6331e151be3(var_6675b0888e2dbc2);
  var_fd4506565b0c1f34 = pingowner.var_e86c729ae2db47a0[var_6675b0888e2dbc2];

  if(var_45d67c382f4bf4f6) {
    var_3a53cbced80b5015.var_3135f161a43e4955++;
  }

  pingorigin = var_3a53cbced80b5015.pingorigin ?? (0, 0, 0);
  pingowner dlog_recordplayerevent("dlog_event_br_ping_usage", ["ping_asset_id_name", var_7fadae37a08b62d9, "ping_asset_id_count", var_fd4506565b0c1f34, "tac_map_active", istrue(pingowner istacmapactive()), "canceled", var_6f4b7f4ba67dcb01, "cancel_reason", cancelreason, "player_x", float(pingowner.origin[0]), "player_y", float(pingowner.origin[1]), "player_z", float(pingowner.origin[2]), "ping_x", float(pingorigin[0]), "ping_y", float(pingorigin[1]), "ping_z", float(pingorigin[2]), "acknowledged", var_45d67c382f4bf4f6, "acknowledged_count", var_3a53cbced80b5015.var_3135f161a43e4955]);
}

function private function_8d5939ee6bdd4008(pingindex) {
  assert(pingindex >= 0 && pingindex < 10, "<dev string:x4a>" + "<dev string:x677>" + pingindex);

  if(pingindex < 0 || pingindex >= 10) {
    return;
  }

  pingowner = self;

  if(!isDefined(pingowner.var_9f31be02d87c5511)) {
    pingowner.var_9f31be02d87c5511 = [];
  }

  var_3a53cbced80b5015 = pingowner.var_9f31be02d87c5511[pingindex];

  if(!isDefined(var_3a53cbced80b5015)) {
    pingowner.var_9f31be02d87c5511[pingindex] = spawnStruct();
    var_3a53cbced80b5015 = pingowner.var_9f31be02d87c5511[pingindex];
    var_3a53cbced80b5015.var_3135f161a43e4955 = 0;
    var_3a53cbced80b5015.var_6675b0888e2dbc2 = pingowner function_689a4266a29aac13(pingindex);
    var_3a53cbced80b5015.pingorigin = pingowner calloutmarkerping_getorigin(pingindex);
  }

  var_6675b0888e2dbc2 = var_3a53cbced80b5015.var_6675b0888e2dbc2;

  if(!isDefined(pingowner.var_e86c729ae2db47a0)) {
    pingowner.var_e86c729ae2db47a0 = [];
  }

  pingowner.var_e86c729ae2db47a0[var_6675b0888e2dbc2] = isDefined(pingowner.var_e86c729ae2db47a0[var_6675b0888e2dbc2]) ? pingowner.var_e86c729ae2db47a0[var_6675b0888e2dbc2] + 1 : 1;
  pingowner function_e347a0ed35abfcdc(pingindex, 0, "", 0);
}

function private function_1d6f82d8b020bd25() {
  pingowner = self;

  if(isDefined(pingowner)) {
    for(pingindex = 0; pingindex < 10; pingindex++) {
      isowner = pingowner isowner(pingindex);

      if(isowner && pingowner calloutmarkerping_getactive(pingindex)) {
        pingowner function_e347a0ed35abfcdc(pingindex, 1, "clear_all", 0);
      }
    }
  }
}

function private function_26d38a8e75b416b2() {
  player = self;

  if(isDefined(player)) {
    assert(utility::issharedfuncdefined(#"game", #"getsquadmates"));
    playersquad = [[utility::getsharedfunc(#"game", #"getsquadmates")]](player.team, player.sessionsquadid, 1);

    foreach(pingowner in playersquad) {
      if(pingowner != player) {
        for(pingindex = 0; pingindex < 10; pingindex++) {
          isowner = pingowner isowner(pingindex);

          if(isowner && pingowner calloutmarkerping_getactive(pingindex)) {
            player function_e347a0ed35abfcdc(pingindex, 1, "clear_squadmates", 0);
          }
        }
      }
    }
  }
}

function isowner(pingindex) {
  player = self;
  clientnum = player getentitynumber();
  owner = player function_46d39460fb86d466(pingindex);

  if(clientnum == owner) {
    return true;
  }

  return false;
}

function private function_476f9fd6a624bef2(pingindex, var_6675b0888e2dbc2, issilent) {
  assert(pingindex >= 0 && pingindex < 10);

  if(pingindex < 0 || pingindex >= 10) {
    return;
  }

  assert(isDefined(var_6675b0888e2dbc2));
  pingowner = self;
  pingowner function_e347a0ed35abfcdc(pingindex, 1, "clear_single", 0);
  function_af615455b694483b(pingowner, pingindex);
  pingowner callback::callback(#"hash_d189d329a3acefce", {
    #pingindex: pingindex
  });
  pingowner notify("predictiveCalloutClear_" + pingindex);

  if(!issilent) {
    pingowner thread function_663cea5889e99d33(undefined, var_6675b0888e2dbc2);
  }
}

function private function_a26ec6bad4d47bc2(pingindex, var_fd2ae37400699499) {
  assert(pingindex >= 0 && pingindex < 10);

  if(pingindex < 0 || pingindex >= 10) {
    return;
  }

  pingowner = self;
  assert(pingowner isowner(pingindex));
  assert(isPlayer(var_fd2ae37400699499));
  pingowner function_e347a0ed35abfcdc(pingindex, 0, "", 1);
  pingowner thread function_d10c13a769210655(pingindex, var_fd2ae37400699499);
  target = pingowner calloutmarkerping_getEnt(pingindex);

  if(isDefined(target)) {
    targetstruct = spawnStruct();
    targetstruct.target = target;
    pingowner callback::callback("on_tacmap_ping_scriptable_or_ent", targetstruct);
  }

  function_d0c9142e4fc396b("Refreshing ping timeout. Ping: " + pingindex + " Client: " + pingowner getentitynumber());
  pingowner thread predicted_timeout(pingindex);
}

function private function_d02507dfb75e6e90(pingindex, var_fd2ae37400699499) {
  assert(pingindex >= 0 && pingindex < 10);

  if(pingindex < 0 || pingindex >= 10) {
    return;
  }

  pingowner = self;
  assert(pingowner isowner(pingindex));
  assert(isPlayer(var_fd2ae37400699499));
  pingowner thread function_28eae04dcb53cf6b(pingindex, var_fd2ae37400699499);
}

function private function_d0c9cf62476247c8(pingindex) {
  assert(pingindex >= 0 && pingindex < 10);

  if(pingindex < 0 || pingindex >= 10) {
    return;
  }

  pingowner = self;
  assert(pingowner isowner(pingindex));

  if(function_26978d5b055bd644(pingowner, pingindex)) {
    return;
  }

  target = function_5cfadc3e9a9a9056(pingowner, pingindex);
  pingowner callback::callback(#"on_ping", {
    #obj: target, #pingindex: pingindex, #player: pingowner
  });

  if(isDefined(target)) {
    target callback::callback(#"on_ping", {
      #obj: target, #pingindex: pingindex, #player: pingowner
    });

    if(isenemy(target, pingowner)) {
      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(pingowner))) {
        if(isDefined(pingowner.leaderboarddata["enemyPlayersPinged"])) {
          pingowner.leaderboarddata["enemyPlayersPinged"] = pingowner.leaderboarddata["enemyPlayersPinged"] + 1;
        }

        if(isDefined(level.leaderboardfunc["enemyPlayersPinged"])) {
          [[level.leaderboardfunc["enemyPlayersPinged"]]](pingowner, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x69c>");

        if(isDefined(pingowner.pers["enemyPlayersPinged"])) {
          pingowner.pers["enemyPlayersPinged"] = pingowner.pers["enemyPlayersPinged"] + 1;
        }
      }
    }
  }

  pingowner function_8d5939ee6bdd4008(pingindex);
  function_3ea6f23e8ce78512(pingowner, pingindex);
  pingowner function_cd837c1b9212eced(pingindex);
  pingowner thread function_498993d2ef305f85(pingindex);
  pingowner function_97907d2c28d5c064(pingindex);
  var_6675b0888e2dbc2 = pingowner function_689a4266a29aac13(pingindex);

  if(var_6675b0888e2dbc2 == function_1bf3a084cfe14025(6)) {
    objindex = self calloutmarkerping_getgscobjectiveindex(pingindex);

    if(objindex != -1) {
      objective_setplayintro(objindex, 0);
    }
  }

  if(getdvarint(@ "hash_d3174ac55ae9bad2")) {
    function_8c044a617ba406b3(pingindex);
  }

  pingowner thread predicted_timeout(pingindex);
  function_d0c9142e4fc396b("HandleNotify (Added) | pingIndex: " + pingindex);
}

function private function_8c044a617ba406b3(pingindex) {
  dest = self calloutmarkerping_getorigin(pingindex);

  if(!isDefined(dest)) {
    return;
  }

  origin = self.origin;
  self function_9df55ae07d30bb07(pingindex, origin, dest);
}

function private function_8bab7aa83d4f2b9d(pingowner, var_6675b0888e2dbc2) {
  if(!utility::issharedfuncdefined(#"hash_d93593ad5fed1f13", #"isenabled") || !utility::issharedfuncdefined(#"hash_d93593ad5fed1f13", #"hash_c0d06cd7473e93f3") || !utility::issharedfuncdefined(#"hash_d93593ad5fed1f13", #"requestnearbyteamchange") || !utility::issharedfuncdefined(#"hash_d93593ad5fed1f13", #"hash_15e059983d3f6bc5")) {
    return;
  }

  if(![[utility::getsharedfunc(#"hash_d93593ad5fed1f13", #"isenabled")]]()) {
    return;
  }

  if(function_e017734603d9cc3a(var_6675b0888e2dbc2)) {
    [[utility::getsharedfunc(#"hash_d93593ad5fed1f13", #"requestnearbyteamchange")]](pingowner, var_6675b0888e2dbc2 == function_1bf3a084cfe14025(17));
  }

  if(function_2c54e299556d3115(var_6675b0888e2dbc2)) {
    [[utility::getsharedfunc(#"hash_d93593ad5fed1f13", #"hash_11b2136c1601aaf8")]](pingowner);
  }
}

function private function_d45334eb63d913e(pingindex) {
  assert(pingindex >= 0 && pingindex < 10);

  if(pingindex < 0 || pingindex >= 10) {
    return;
  }

  pingowner = self;
  assert(pingowner isowner(pingindex));
  pingowner function_bc5b494a22c7c6fe("uin_ping_enemy", pingindex);
  function_d0c9142e4fc396b("Refreshing Timeout | pingIndex: " + pingindex + " | owner: " + pingowner getentitynumber());
  pingowner thread predicted_timeout(pingindex);
}

function private function_177516fd2f972d05() {
  pingowner = self;
  isanypingactive = pingowner function_1db6157b09195dcd();

  if(isanypingactive) {
    pingowner function_1d6f82d8b020bd25();
    pingowner function_bc5b494a22c7c6fe("uin_ping_cancel");
    function_52fcff0fa4ffaecf(pingowner);
    pingowner play(%"ping_response_cancel");
  }

  pingowner function_5a33bcee47519dd6();
}

function private function_effed1f0a3864f36() {
  pingowner = self;
  pingowner function_26d38a8e75b416b2();
  pingowner function_6600f789bf67d116();
}

function function_b4611f55ab7cb258(var_f17ef1d848c7b476) {
  bitsused = 32;

  if(bitsused > 32) {
    return;
  }

  pingdata = spawnStruct();
  lootidmask = 67108863;
  pingdata.lootid = var_f17ef1d848c7b476 &lootidmask;
  var_f17ef1d848c7b476 >>= 26;
  var_960d33e78f5e3706 = 63;
  pingdata.var_6675b0888e2dbc2 = var_f17ef1d848c7b476 &var_960d33e78f5e3706;
  return pingdata;
}

function private function_6502d098804c6a1a(var_f17ef1d848c7b476) {
  if(!level.calloutmarkerping.lootidpings) {
    return;
  }

  player = self;
  pingdata = function_b4611f55ab7cb258(var_f17ef1d848c7b476);
  assert(isDefined(pingdata));
  var_19755e90b7c652e5 = player function_1220e16172b72e42(pingdata.var_6675b0888e2dbc2);

  if(!isDefined(var_19755e90b7c652e5)) {
    return;
  }

  var_e020c8ffd0c49e9e = function_99bb86ac4bae26cf(var_19755e90b7c652e5.object, player.team, pingdata.lootid);

  if(isDefined(var_e020c8ffd0c49e9e)) {
    playernum = player getentitynumber();
    var_c027fbad674838c3 = player function_46d39460fb86d466(var_e020c8ffd0c49e9e);
    var_53af2fb15a090253 = playernum != var_c027fbad674838c3;
  }

  if(isDefined(var_e020c8ffd0c49e9e) && var_53af2fb15a090253) {
    var_860d9dd43615ccd5 = getentbynum(var_c027fbad674838c3);
    var_9c07f25832510057 = var_860d9dd43615ccd5 function_6cadf227bac5e2e2(player, var_e020c8ffd0c49e9e);

    if(isDefined(var_9c07f25832510057)) {
      if(var_9c07f25832510057) {
        var_860d9dd43615ccd5 function_a26ec6bad4d47bc2(var_e020c8ffd0c49e9e, player);
      } else {
        var_860d9dd43615ccd5 function_d02507dfb75e6e90(var_e020c8ffd0c49e9e, player);
      }
    }

    return;
  }

  player thread function_4bf4d6b965e2853d(pingdata.var_6675b0888e2dbc2, pingdata.lootid);
}

function function_6052d1ed5729bcfc(target) {
  target.var_d26c6dba74c8a179 = [];
  target.var_58cc57d664322d1d = [];
}

function function_9bd4bf4f8fe74b16(oldtarget, newtarget, var_bb35753da9c53e68, var_e64a95729b64767f) {
  assert(isDefined(oldtarget) && isDefined(newtarget));

  if(!isDefined(var_e64a95729b64767f)) {
    var_e64a95729b64767f = (0, 0, 0);
  }

  index = undefined;

  if(isent(newtarget) && newtarget isscriptable() || !isnumber(newtarget) && newtarget isscriptableinstance()) {
    index = newtarget.index;

    if(!index) {
      index = newtarget getscriptableindex();
    }

    oldtarget.var_3ef12453ab182d7b = 1;
  } else if(isent(newtarget)) {
    index = newtarget getentitynumber();
    oldtarget.var_3ef12453ab182d7b = 0;
  } else if(var_bb35753da9c53e68 == 6) {
    index = newtarget;
  }

  assert(isDefined(index));
  oldtarget.var_ed60d13f0c7685b6 = var_e64a95729b64767f;
  oldtarget.var_ac252e251029d01f = index;
  oldtarget.var_23c6b54dfc7fd7dd = var_bb35753da9c53e68;

  if(isDefined(oldtarget.var_58cc57d664322d1d)) {
    foreach(entnumber, pingindex in oldtarget.var_58cc57d664322d1d) {
      pingowner = undefined;

      if(isDefined(oldtarget.var_d26c6dba74c8a179)) {
        pingowner = oldtarget.var_d26c6dba74c8a179[entnumber];
      }

      var_6675b0888e2dbc2 = pingowner function_689a4266a29aac13(pingindex);

      if(!isDefined(pingowner) || !function_4838d0aa6e70099f(var_6675b0888e2dbc2)) {
        continue;
      }

      function_36b0433d790035cc(pingowner, pingindex, oldtarget);
    }
  }
}

function function_ab4e5514677fba94(target) {
  target.var_ed60d13f0c7685b6 = undefined;
  target.var_ac252e251029d01f = undefined;
  target.var_23c6b54dfc7fd7dd = undefined;
  target.var_3ef12453ab182d7b = undefined;
}

function function_ea6c1cfc8cd997d0(player, var_bde93b870aa42ced) {
  if(!(isDefined(player) && isDefined(var_bde93b870aa42ced))) {
    return;
  }

  foreach(pingowner in var_bde93b870aa42ced) {
    if(pingowner != player) {
      for(pingindex = 0; pingindex < 10; pingindex++) {
        isowner = pingowner isowner(pingindex);

        if(isowner && pingowner calloutmarkerping_getactive(pingindex)) {
          pingowner calloutmarkerping_hide(pingindex, player);
        }
      }
    }
  }
}

function function_c9bd983008573e40(player, var_594f895c46df539c) {
  if(!(isDefined(player) && isDefined(var_594f895c46df539c))) {
    return;
  }

  foreach(pingowner in var_594f895c46df539c) {
    if(pingowner != player) {
      for(pingindex = 0; pingindex < 10; pingindex++) {
        isowner = pingowner isowner(pingindex);

        if(isowner && pingowner calloutmarkerping_getactive(pingindex)) {
          pingowner calloutmarkerping_show(pingindex, player);
        }
      }
    }
  }
}

function function_68803d9075ebe67(var_8b3c9b4c786273f9) {
  foreach(player in level.teamdata[self.team]["players"]) {
    if(player == self) {
      continue;
    }

    self calloutmarkerping_hide(var_8b3c9b4c786273f9, player);
  }
}

function private function_26978d5b055bd644(pingowner, pingindex) {
  target = function_5cfadc3e9a9a9056(pingowner, pingindex);

  if(isDefined(target) && function_36b0433d790035cc(pingowner, pingindex, target)) {
    return true;
  }

  var_6675b0888e2dbc2 = pingowner function_689a4266a29aac13(pingindex);

  if(function_b658b8c35408496a(var_6675b0888e2dbc2) && !level.calloutmarkerping.var_8014802dd81e900c) {
    pingowner thread function_40df08cd2d68aaf2(pingindex, target, 1);
    return true;
  }

  if(utility::callsharedfunc(#"gametype", #"hash_b58c7095634d1249", pingowner, pingindex)) {
    return true;
  }

  return false;
}

function private function_36b0433d790035cc(pingowner, pingindex, oldtarget) {
  if(isDefined(oldtarget) && isDefined(oldtarget.var_ed60d13f0c7685b6) && isDefined(oldtarget.var_ac252e251029d01f)) {
    pingowner function_7c0ee9d4b604e6d6(pingindex);

    if(oldtarget.var_23c6b54dfc7fd7dd == 6) {
      newpingindex = pingowner function_5d7b7302e94b97c2(oldtarget.var_ac252e251029d01f, oldtarget.var_ed60d13f0c7685b6);
    } else {
      var_4bc32f8bcd26e970 = oldtarget.var_3ef12453ab182d7b ?? isent(oldtarget) && oldtarget isscriptable() || !isent(oldtarget) && !isnumber(oldtarget) && oldtarget isscriptableinstance();
      scriptableindex = var_4bc32f8bcd26e970 ? oldtarget.var_ac252e251029d01f : undefined;
      entindex = !var_4bc32f8bcd26e970 ? oldtarget.var_ac252e251029d01f : undefined;
      var_3504396cc501f196 = isDefined(oldtarget.var_23c6b54dfc7fd7dd) ? function_1bf3a084cfe14025(oldtarget.var_23c6b54dfc7fd7dd) : pingowner function_689a4266a29aac13(pingindex);
      newpingindex = pingowner createcallout(var_3504396cc501f196, oldtarget.var_ed60d13f0c7685b6, entindex, scriptableindex);
    }

    function_3ea6f23e8ce78512(pingowner, newpingindex);
    return isDefined(newpingindex);
  }

  return false;
}

function private function_3ea6f23e8ce78512(pingowner, pingindex) {
  target = function_5cfadc3e9a9a9056(pingowner, pingindex);

  if(isDefined(target.var_d26c6dba74c8a179) && isDefined(target.var_58cc57d664322d1d)) {
    if(!isDefined(pingowner.var_7c3b24113ae1820f)) {
      pingowner.var_7c3b24113ae1820f = [];
    }

    pingowner.var_7c3b24113ae1820f[pingindex] = target;
    target.var_d26c6dba74c8a179[pingowner getentitynumber()] = pingowner;
    target.var_58cc57d664322d1d[pingowner getentitynumber()] = pingindex;
  }
}

function private function_52fcff0fa4ffaecf(pingowner) {
  for(pingindex = 0; pingindex < 10; pingindex++) {
    isowner = pingowner isowner(pingindex);

    if(isowner && pingowner calloutmarkerping_getactive(pingindex)) {
      function_af615455b694483b(pingowner, pingindex);
    }
  }
}

function private function_af615455b694483b(pingowner, pingindex) {
  target = undefined;

  if(isDefined(pingowner.var_7c3b24113ae1820f)) {
    target = pingowner.var_7c3b24113ae1820f[pingindex];
    pingowner.var_7c3b24113ae1820f[pingindex] = undefined;
  }

  if(isDefined(target) && isDefined(target.var_d26c6dba74c8a179) && isDefined(target.var_58cc57d664322d1d)) {
    target.var_d26c6dba74c8a179[pingowner getentitynumber()] = undefined;
    target.var_58cc57d664322d1d[pingowner getentitynumber()] = undefined;
  }
}

function function_5cfadc3e9a9a9056(pingowner, pingindex) {
  target = pingowner calloutmarkerping_getEnt(pingindex);

  if(isDefined(target) && isDefined(target.entity)) {
    target = target.entity;
  }

  targetstruct = spawnStruct();
  targetstruct.target = target;
  pingowner callback::callback("on_tacmap_ping_scriptable_or_ent", targetstruct);
  return target;
}

function private function_8ce0bcb0b252dd8c(player, objid) {
  if(!function_8a5e0620417279c8()) {
    return true;
  }

  if(!isDefined(level.objectives)) {
    return true;
  }

  currentobjective = undefined;

  foreach(objective in level.objectives) {
    if(objective.objidnum == objid) {
      currentobjective = objective;
      break;
    }
  }

  if(!isDefined(currentobjective)) {
    return true;
  }

  return isDefined(currentobjective.touchlist[player.team]) && currentobjective.touchlist[player.team].size > 0;
}

function private function_8a5e0620417279c8() {
  if(!isDefined(level.gametype)) {
    return false;
  }

  gametype = level.gametype;
  return gametype == "dom" || gametype == "koth" || gametype == "hc_koth" || gametype == "lp_koth" || gametype == "cdl_koth" || gametype == "koth_horde" || gametype == "koth_jugg" || gametype == "grnd" || gametype == "gwai" || gametype == "hq";
}