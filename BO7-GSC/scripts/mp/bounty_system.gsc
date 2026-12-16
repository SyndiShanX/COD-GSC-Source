/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bounty_system.gsc
****************************************/

#using script_194f8050b4a6d3a1;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\dev;
#using scripts\common\utility;
#using scripts\mp\entityheadicons;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\team_assimilation;

#namespace bounty_system;

function autoexec init() {
  if(!function_3418b51d44b96f96()) {
    return;
  }

  if(team_assimilation::function_8fe74e094005f15d()) {
    callback::add(#"player_assimilated", &function_4810fc18bde2b0aa);
  }

  level thread dev::devcommandwatcher(@ "hash_f740c9b05f500ce7", &function_c49cebddb9c2743b);

  if(team_assimilation::function_8fe74e094005f15d()) {
    callback::add(#"player_assimilated", &function_8b9b5e901608775d);
  }
}

function function_3418b51d44b96f96() {
  return getdvarint(@ "hash_eb639824628819d6", istrue(level.gametypebundle.bountyenabled));
}

function private function_97538c88e0891296(bountysettings, player) {
  if(bountysettings.var_9374f11a08ddd4db) {
    bountysettings thread[[bountysettings.var_9374f11a08ddd4db]](bountysettings);
    return;
  }

  player callback::add(#"player_death", &onplayerdeath, bountysettings);
  player callback::add(#"player_disconnect", &onplayerdisconnect, bountysettings);
  player callback::add(#"player_extracted", &onplayerdisconnect, bountysettings);
}

function function_b1bcf39be8337e41(player, overridesettings, ref) {
  player.hasbounty = 1;
  bountysettings = function_aefc0777ad690cf8(player, overridesettings);
  bountysettings.ref = ref;
  currentbounty = function_7e6d5a039fce6b86(player);

  if(currentbounty) {
    if(currentbounty.priority >= bountysettings.priority) {
      player.var_c6bffb23fde2c467[player.var_c6bffb23fde2c467.size] = bountysettings;
      player.var_c6bffb23fde2c467 = function_5713d46873b29625(player.var_c6bffb23fde2c467);

      if(player.var_c6bffb23fde2c467.size > 1) {
        player.var_c6bffb23fde2c467 = arraysort(player.var_c6bffb23fde2c467, undefined, &function_75970eba85a6fcb0);
      }

      bountysettings thread function_1ae438e0109559fc(bountysettings);
      bountysettings thread function_6acfb9101c356a79(bountysettings);
      function_97538c88e0891296(bountysettings, player);
      return bountysettings;
    } else {
      currentbounty notify(#"hide_bounty");
      currentbounty notify(#"hash_f275eb24b0f9fb61");
    }
  }

  if(!isDefined(player.var_c6bffb23fde2c467)) {
    player.var_c6bffb23fde2c467 = [];
  }

  player.var_c6bffb23fde2c467[player.var_c6bffb23fde2c467.size] = bountysettings;
  player.var_c6bffb23fde2c467 = function_5713d46873b29625(player.var_c6bffb23fde2c467);

  if(player.var_c6bffb23fde2c467.size > 1) {
    player.var_c6bffb23fde2c467 = arraysort(player.var_c6bffb23fde2c467, undefined, &function_75970eba85a6fcb0);
  }

  bountysettings thread function_1ae438e0109559fc(bountysettings);
  bountysettings thread function_6acfb9101c356a79(bountysettings);
  function_97538c88e0891296(bountysettings, player);
  function_a3284b71769437e6(player, bountysettings);
  return bountysettings;
}

function private function_b2d114d8d4d2fa02(player, bountysettings) {
  if(!player || !bountysettings) {
    return;
  }

  teammates = teams::getteamdata(player.team, "players");
  teammates = arrayremove(teammates, player);

  if(bountysettings.var_1744afd0dea1109f) {
    thread utility::callsharedfunc(#"splash", #"hash_1cdff8916d495428", bountysettings.var_1744afd0dea1109f, [player]);
  }

  if(bountysettings.var_a64f735c94a2878d) {
    utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", bountysettings.var_a64f735c94a2878d, [player]);
  }

  if(bountysettings.var_26a49033253f2891) {
    thread utility::callsharedfunc(#"splash", #"hash_1cdff8916d495428", bountysettings.var_26a49033253f2891, teammates);
  }

  if(bountysettings.var_245ebe412a8b54ac) {
    utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", bountysettings.var_245ebe412a8b54ac, teammates);
  }
}

function function_4866d7d3a14bf634(bountysettings, showtoplayers, hidefromplayers) {
  if(showtoplayers && !isarray(showtoplayers)) {
    showtoplayers = [showtoplayers];
  }

  if(hidefromplayers && !isarray(hidefromplayers)) {
    hidefromplayers = [hidefromplayers];
  }

  if(bountysettings.headicon) {
    bountysettings.var_d03891d28a715c3b = arraycombineunique(bountysettings.var_d03891d28a715c3b, showtoplayers);

    if(showtoplayers) {
      var_364d7dabe0eb7f86 = function_5779529d1f2772e9(bountysettings.player, bountysettings, "HEAD_ICON");

      foreach(player in showtoplayers) {
        if(arraycontains(var_364d7dabe0eb7f86, player)) {
          entityheadicons::setheadicon_addclienttomask(bountysettings.headicon, player);
        }
      }
    }

    if(hidefromplayers) {
      foreach(player in hidefromplayers) {
        entityheadicons::setheadicon_removeclientfrommask(bountysettings.headicon, player);
      }
    }
  }

  if(bountysettings.circleobjective) {
    if(showtoplayers) {
      var_364d7dabe0eb7f86 = function_5779529d1f2772e9(bountysettings.player, bountysettings, "QUEST_CIRCLE");
      filteredplayers = [];

      foreach(player in showtoplayers) {
        if(!arraycontains(var_364d7dabe0eb7f86, player)) {
          continue;
        }

        filteredplayers[filteredplayers.size] = player;
      }

      if(bountysettings.player.var_54c6ae1a91ff219a && bountysettings.player.var_54c6ae1a91ff219a.size && bountysettings.var_8d2295fd7343b249) {
        var_751d66112012aaaf = structcopy(bountysettings);
        var_751d66112012aaaf.circleradius = bountysettings.circleradius * (1 - bountysettings.var_8d2295fd7343b249 / 100);

        if(!isDefined(bountysettings.var_e789a3dea8ed5195)) {
          bountysettings.var_e789a3dea8ed5195 = function_a9dd6afac3e72c04(bountysettings.player, var_751d66112012aaaf, []);
        }

        var_68b7e10090757bec = arraycopy(filteredplayers);

        foreach(player in var_68b7e10090757bec) {
          if(!arraycontains(bountysettings.player.var_54c6ae1a91ff219a, player) || !arraycontains(var_364d7dabe0eb7f86, player)) {
            continue;
          }

          objidpoolmanager::objective_playermask_hidefrom(bountysettings.circleobjective.objidnum, player);
          bountysettings.circleobjective game_utility::questcircle_hidefromplayer(player);
          objidpoolmanager::objective_playermask_addshowplayer(bountysettings.var_e789a3dea8ed5195.objidnum, player);
          bountysettings.var_e789a3dea8ed5195 game_utility::questcircle_showtoplayer(player);
          filteredplayers = arrayremove(filteredplayers, player);
        }
      }

      foreach(player in filteredplayers) {
        if(arraycontains(var_364d7dabe0eb7f86, player)) {
          objidpoolmanager::objective_playermask_addshowplayer(bountysettings.circleobjective.objidnum, player);
          bountysettings.circleobjective game_utility::questcircle_showtoplayer(player);
        }
      }
    }

    if(hidefromplayers) {
      foreach(player in hidefromplayers) {
        objidpoolmanager::objective_playermask_hidefrom(bountysettings.circleobjective.objidnum, player);
        bountysettings.circleobjective game_utility::questcircle_hidefromplayer(player);
      }

      if(bountysettings.var_e789a3dea8ed5195) {
        foreach(player in hidefromplayers) {
          objidpoolmanager::objective_playermask_hidefrom(bountysettings.var_e789a3dea8ed5195.objidnum, player);
          bountysettings.var_e789a3dea8ed5195 game_utility::questcircle_hidefromplayer(player);
        }
      }
    }
  }
}

function function_2130ad1e696e702c(bountysettings, success, context) {
  if(!bountysettings) {
    return;
  }

  if(!isDefined(context)) {
    context = 0;
  }

  bountysettings.success = istrue(success);
  bountysettings.context = context;
  [[bountysettings.var_acdfc050d749c999]](bountysettings);
  callback::callback(#"hash_79115f6ed340fae9", bountysettings);
  var_18c14dc124420ada = undefined;

  if(bountysettings.player) {
    var_18c14dc124420ada = teams::getteamdata(bountysettings.player.team, "players");
    var_18c14dc124420ada = arrayremove(var_18c14dc124420ada, bountysettings.player);
  }

  var_d1f60093059fa7ae = undefined;

  if(bountysettings.player.lastkilledby.team) {
    var_d1f60093059fa7ae = teams::getteamdata(bountysettings.player.lastkilledby.team, "players");
  }

  if(success) {
    if(var_d1f60093059fa7ae) {
      if(bountysettings.var_b4c84906effed39e) {
        utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", bountysettings.var_b4c84906effed39e, var_d1f60093059fa7ae);
      }

      if(bountysettings.var_7ee50f01f05f8918) {
        thread utility::callsharedfunc(#"splash", #"hash_1cdff8916d495428", bountysettings.var_7ee50f01f05f8918, var_d1f60093059fa7ae);
      }
    }

    if(var_18c14dc124420ada) {
      if(bountysettings.var_532f3929eacb18e6) {
        utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", bountysettings.var_532f3929eacb18e6, var_18c14dc124420ada);
      }

      if(bountysettings.var_60c4bb0069edfcac) {
        thread utility::callsharedfunc(#"splash", #"hash_1cdff8916d495428", bountysettings.var_60c4bb0069edfcac, var_18c14dc124420ada);
      }
    }
  } else {
    if(var_d1f60093059fa7ae) {
      var_d1fd1e439c84e3a3 = context == 5 ? bountysettings.var_2c4187223b55882c : bountysettings.var_a6d0853bd55b6a5e;

      if(var_d1fd1e439c84e3a3) {
        utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", var_d1fd1e439c84e3a3, var_d1f60093059fa7ae);
      }

      splash = context == 5 ? bountysettings.var_950e096567cf4d72 : bountysettings.var_91b45535ada665ac;

      if(splash) {
        thread utility::callsharedfunc(#"splash", #"hash_1cdff8916d495428", splash, var_d1f60093059fa7ae);
      }
    }

    if(bountysettings.player) {
      if(bountysettings.var_63dd1e8eb0c5445f) {
        utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", bountysettings.var_63dd1e8eb0c5445f, [bountysettings.player]);
      }

      if(bountysettings.var_fdceebce6eaf12d9) {
        thread utility::callsharedfunc(#"splash", #"hash_1cdff8916d495428", bountysettings.var_fdceebce6eaf12d9, [bountysettings.player]);
      }
    }
  }

  if(bountysettings.player && bountysettings.player.hasbounty) {
    var_73fb37eec48a3080 = undefined;

    foreach(index, bounty in bountysettings.player.var_c6bffb23fde2c467) {
      var_73fb37eec48a3080 = index;
      break;
    }

    if(isDefined(var_73fb37eec48a3080)) {
      bountysettings.player.var_c6bffb23fde2c467[var_73fb37eec48a3080] = undefined;
    }

    bountysettings.player.var_c6bffb23fde2c467 = function_5713d46873b29625(bountysettings.player.var_c6bffb23fde2c467);
    bountysettings.player.hasbounty = bountysettings.player.var_c6bffb23fde2c467.size > 0;
    result = function_881bacccddc0afc8(bountysettings.player);

    if(!result) {
      if(bountysettings.player.var_dfa79c3848dc781c.size > 0) {
        foreach(player in bountysettings.player.var_dfa79c3848dc781c) {
          bountysettings.player function_4bd3bdc37dfad9b6(bountysettings, undefined, player, undefined, 1);
        }
      }
    }
  }

  bountysettings notify(#"bounty_end");
}

function function_70fe163f776a8115(player, ref) {
  if(!function_26e18791ff37fd16(player) || !player.var_c6bffb23fde2c467 || !ref) {
    return;
  }

  foreach(bountysettings in player.var_c6bffb23fde2c467) {
    if(bountysettings.ref == ref) {
      return bountysettings;
    }
  }
}

function function_7e6d5a039fce6b86(player) {
  if(!function_26e18791ff37fd16(player) || !player.var_c6bffb23fde2c467) {
    return;
  }

  activebounty = utility::array_get_first_item(player.var_c6bffb23fde2c467);
  return activebounty;
}

function function_26e18791ff37fd16(player) {
  return istrue(player.hasbounty);
}

function function_4547dcb2546db2dc(team) {
  if(!function_e7f8237e67281c06(team)) {
    return [];
  }

  var_4c435b06eca536b0 = [];
  players = teams::getteamdata(team, "players");

  foreach(player in players) {
    if(function_26e18791ff37fd16(player)) {
      var_4c435b06eca536b0[var_4c435b06eca536b0.size] = function_7e6d5a039fce6b86(player);
    }
  }

  return var_4c435b06eca536b0;
}

function function_e7f8237e67281c06(team) {
  if(!isDefined(team)) {
    return false;
  }

  players = teams::getteamdata(team, "players");

  foreach(player in players) {
    if(player.hasbounty) {
      return true;
    }
  }

  return false;
}

function private function_a3284b71769437e6(player, bountysettings) {
  showtoplayers = undefined;
  teammates = undefined;

  if(bountysettings.var_337d89590cfa5263) {
    if(!bountysettings.var_46743de2ac170fe5) {
      teammates = teams::getteamdata(player.team, "players");
      teammates = arrayremove(teammates, player);
    } else {
      showtoplayers = [];
    }
  }

  headiconfriendly = arraycontains(bountysettings.var_986677fb5b9c7217, "HEAD_ICON");

  if(headiconfriendly || arraycontains(bountysettings.var_87072eafa0e86a42, "HEAD_ICON")) {
    var_d03891d28a715c3b = showtoplayers;

    if(bountysettings.var_9c6f43c4db061d21) {
      var_d03891d28a715c3b = [];
    }

    if(headiconfriendly && isDefined(teammates) && (bountysettings.var_9c6f43c4db061d21 && bountysettings.var_427050476d9000d4 || !bountysettings.var_9c6f43c4db061d21)) {
      var_d03891d28a715c3b = teammates;
    }

    bountysettings.headicon = addheadicon(player, bountysettings, var_d03891d28a715c3b);
  }

  var_965ec622002ca887 = arraycontains(bountysettings.var_986677fb5b9c7217, "QUEST_CIRCLE");

  if(arraycontains(bountysettings.var_986677fb5b9c7217, "QUEST_CIRCLE") || arraycontains(bountysettings.var_87072eafa0e86a42, "QUEST_CIRCLE")) {
    var_151846336d9abfb0 = showtoplayers;

    if(bountysettings.var_9ef76c4b08d3b2ab) {
      var_151846336d9abfb0 = [];
    }

    if(var_965ec622002ca887 && isDefined(teammates) && (bountysettings.var_9ef76c4b08d3b2ab && bountysettings.var_35b8bf4b3022dd2 || !bountysettings.var_9ef76c4b08d3b2ab)) {
      var_151846336d9abfb0 = teammates;
    }

    bountysettings.circleobjective = function_a9dd6afac3e72c04(player, bountysettings, var_151846336d9abfb0);
  }

  if(!bountysettings.var_907aee8d17e080fa || [[bountysettings.var_907aee8d17e080fa]](bountysettings)) {
    function_b2d114d8d4d2fa02(player, bountysettings);
  }

  if(bountysettings.var_244fe09735ca9c7e) {
    bountysettings thread[[bountysettings.var_244fe09735ca9c7e]](bountysettings);
  }
}

function private function_881bacccddc0afc8(player, var_5419d8215ea1a108) {
  if(!player.var_c6bffb23fde2c467 || !player.var_c6bffb23fde2c467.size || player.disconnecting) {
    return false;
  }

  player.var_c6bffb23fde2c467 = arraysort(player.var_c6bffb23fde2c467, undefined, &function_75970eba85a6fcb0);
  bountysettings = utility::array_get_first_item(player.var_c6bffb23fde2c467);
  bountysettings.Queued = 1;

  if(bountysettings.var_caa1a976f734761 != player.var_352beb987e458c81) {
    if(player.var_dfa79c3848dc781c.size > 0) {
      foreach(var_e4ecbbf0d7384efd in player.var_dfa79c3848dc781c) {
        player function_4bd3bdc37dfad9b6(var_5419d8215ea1a108, undefined, var_e4ecbbf0d7384efd, undefined, 1);
      }
    }
  }

  function_a3284b71769437e6(player, bountysettings);
  return true;
}

function private function_75970eba85a6fcb0(left, right) {
  return left.priority >= right.priority;
}

function private addheadicon(player, bountysettings, showtoplayers) {
  if(!isDefined(bountysettings.headiconfriendly)) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(!isDefined(showtoplayers)) {
    showtoplayers = function_5779529d1f2772e9(player, bountysettings, "HEAD_ICON");
  }

  bountysettings.var_d03891d28a715c3b = showtoplayers;
  delayedupdates = bountysettings.headiconupdatetime > 0;

  if(delayedupdates) {
    bountysettings.overrideorigin = player.origin;
  }

  headicon = player entityheadicons::setheadicon_multiimage(showtoplayers, bountysettings.headiconfriendly, bountysettings.headiconfriendly, bountysettings.headiconenemy, 10, 0, bountysettings.var_9003e8e3c709a5cb, bountysettings.var_f77371b8487b9d16, undefined, 1, bountysettings.var_686f625d372d9a5d, bountysettings.overrideorigin, bountysettings.var_20bbd8d247e00c1b);
  setheadiconteam(headicon, player.team);
  function_72d8dc3b096411e3(headicon, 1);
  entityheadicons::setheadicon_removeclientfrommask(headicon, player);

  if(delayedupdates) {
    bountysettings thread function_2695a0dd883a2776(bountysettings, headicon);
  }

  return headicon;
}

function private function_2695a0dd883a2776(bountysettings, headicon) {
  self notify(#"hash_9ce36547a09b08dc");
  self endon(#"hash_9ce36547a09b08dc");
  level endon(#"game_ended");
  bountysettings endon(#"bounty_end");
  player = bountysettings.player;
  updatetime = bountysettings.headiconupdatetime;
  player endon(#"disconnect");

  while(true) {
    wait updatetime;
    entityheadicons::setheadicon_deleteicon(headicon);
    neworigin = player.origin;
    headicon = player entityheadicons::setheadicon_multiimage(bountysettings.var_d03891d28a715c3b, bountysettings.headiconfriendly, bountysettings.headiconfriendly, bountysettings.headiconenemy, 10, 0, bountysettings.var_9003e8e3c709a5cb, bountysettings.var_f77371b8487b9d16, undefined, 1, bountysettings.var_686f625d372d9a5d, neworigin, bountysettings.var_20bbd8d247e00c1b);
    setheadiconteam(headicon, player.team);
    function_72d8dc3b096411e3(headicon, 1);
    entityheadicons::setheadicon_removeclientfrommask(headicon, player);
  }
}

function private function_a9dd6afac3e72c04(player, bountysettings, showtoplayers) {
  if(!isDefined(bountysettings.var_eff3493f4327c1d5)) {
    assertmsg("<dev string:x55>");
    return;
  }

  if(!isDefined(bountysettings.var_2bc9ac8358857e3)) {
    assertmsg("<dev string:xb5>");
    return;
  }

  circleobjective = function_22de4bc3aa876b55(player.origin, bountysettings, showtoplayers);
  circleobjective.player = player;
  circleobjective game_utility::questcircle_create(bountysettings.var_eff3493f4327c1d5, function_a494f8cbfda45cc7(circleobjective.player.origin, bountysettings.circleradius), bountysettings.circleradius, player);
  circleobjective game_utility::questcircle_hidefromall();

  if(!isDefined(showtoplayers)) {
    showtoplayers = function_5779529d1f2772e9(bountysettings.player, bountysettings, "QUEST_CIRCLE");
  }

  foreach(showtoplayer in showtoplayers) {
    if(showtoplayer == player) {
      continue;
    }

    circleobjective game_utility::questcircle_showtoplayer(showtoplayer);
  }

  circleobjective game_utility::questcircle_hidefromplayer(player);
  circleobjective notify(#"stop_tracking");
  bountysettings thread function_fbd74fb3036a3c2b(circleobjective, bountysettings);
  return circleobjective;
}

function private function_aefc0777ad690cf8(player, overridesettings = {}) {
  bountysettings = overridesettings;
  bountysettings.player = player;
  bountysettings.priority = overridesettings.priority ?? 0;

  if(!isDefined(bountysettings.var_986677fb5b9c7217)) {
    bountysettings.var_986677fb5b9c7217 = [];
  }

  if(overridesettings.var_986677fb5b9c7217 && overridesettings.var_986677fb5b9c7217.size > 0) {
    var_a58ef9ece7636fe7 = arraycopy(overridesettings.var_986677fb5b9c7217);
    bountysettings.var_986677fb5b9c7217 = [];

    foreach(entry in var_a58ef9ece7636fe7) {
      if(isstruct(entry)) {
        bountysettings.var_986677fb5b9c7217[bountysettings.var_986677fb5b9c7217.size] = entry.bountytype;
        continue;
      }

      bountysettings.var_986677fb5b9c7217[bountysettings.var_986677fb5b9c7217.size] = entry;
    }
  }

  if(!isDefined(bountysettings.var_87072eafa0e86a42)) {
    bountysettings.var_87072eafa0e86a42 = [];
  }

  if(overridesettings.var_87072eafa0e86a42 && overridesettings.var_87072eafa0e86a42.size > 0) {
    var_a58ef9ece7636fe7 = arraycopy(overridesettings.var_87072eafa0e86a42);
    bountysettings.var_87072eafa0e86a42 = [];

    foreach(entry in var_a58ef9ece7636fe7) {
      if(isstruct(entry)) {
        bountysettings.var_87072eafa0e86a42[bountysettings.var_87072eafa0e86a42.size] = entry.bountytype;
        continue;
      }

      bountysettings.var_87072eafa0e86a42[bountysettings.var_87072eafa0e86a42.size] = entry;
    }
  }

  bountysettings.var_f135ac3845ae821c = overridesettings.var_f135ac3845ae821c ?? 0;
  bountysettings.var_eff3493f4327c1d5 = overridesettings.var_eff3493f4327c1d5;
  bountysettings.var_2bc9ac8358857e3 = overridesettings.var_2bc9ac8358857e3;
  bountysettings.circleradius = overridesettings.circleradius ?? 2000;
  bountysettings.circleupdatetime = overridesettings.circleupdatetime ?? 10;
  bountysettings.var_9003e8e3c709a5cb = overridesettings.var_9003e8e3c709a5cb ?? 0;
  bountysettings.var_f77371b8487b9d16 = overridesettings.var_f77371b8487b9d16 ?? 500;
  bountysettings.var_686f625d372d9a5d = istrue(overridesettings.var_686f625d372d9a5d);
  bountysettings.overrideorigin = overridesettings.overrideorigin;
  bountysettings.var_20bbd8d247e00c1b = !overridesettings.var_20bbd8d247e00c1b;
  bountysettings.headiconenemy = overridesettings.headiconenemy;
  bountysettings.headiconfriendly = overridesettings.headiconfriendly ?? bountysettings.headiconenemy;
  bountysettings.headiconupdatetime = overridesettings.headiconupdatetime ?? 0;

  if((overridesettings.var_1eb5169540e8b6c2 || overridesettings.var_244fe09735ca9c7e) && overridesettings.var_2002711ba967407b && overridesettings.var_2002711ba967407b.size) {
    foreach(var_3e7734bc52a059d7 in overridesettings.var_2002711ba967407b) {
      if(var_3e7734bc52a059d7.var_b95c8888c5f8edbb) {
        var_3e7734bc52a059d7.radius += bountysettings.circleradius;
      }
    }

    overridesettings.var_2002711ba967407b = arraysort(overridesettings.var_2002711ba967407b, undefined, &function_d5343b7e2c7dd02b);

    foreach(var_3e7734bc52a059d7 in overridesettings.var_2002711ba967407b) {
      if(var_3e7734bc52a059d7.var_8b3b523214acfd8b) {
        bountysettings.var_337d89590cfa5263 = var_3e7734bc52a059d7.ref;
        break;
      }
    }

    bountysettings.var_244fe09735ca9c7e = overridesettings.var_244fe09735ca9c7e ?? &function_78a61b16db7673c0;
    bountysettings.var_af4505e4e9f04c8c = overridesettings.var_af4505e4e9f04c8c ?? &function_73193891bd348a69;
    bountysettings.var_336e74ebcca5f960 = overridesettings.var_336e74ebcca5f960 ?? &function_6c0d5eef6097737d;
  }

  bountysettings.var_acdfc050d749c999 = overridesettings.var_acdfc050d749c999 ?? &function_a0270332716b97a4;
  bountysettings.bountytimeout = overridesettings.bountytimeout ?? 0;
  return bountysettings;
}

function private function_d5343b7e2c7dd02b(a, b) {
  return a.radius > b.radius;
}

function private function_22de4bc3aa876b55(origin, bountysettings, showtoplayers) {
  circleobjective = spawnStruct();
  circleobjective.curorigin = origin;
  circleobjective.offset3d = (0, 0, 100);
  circleobjective gameobjects::requestid(1, bountysettings.var_f135ac3845ae821c, undefined, 1, 0);
  objidpoolmanager::update_objective_icon(circleobjective.objidnum, bountysettings.var_2bc9ac8358857e3);
  objidpoolmanager::update_objective_setbackground(circleobjective.objidnum, 1);
  objidpoolmanager::update_objective_setzoffset(circleobjective.objidnum, 100);
  objidpoolmanager::update_objective_ownerteam(circleobjective.objidnum, bountysettings.player.team);
  objidpoolmanager::function_eb808b97701a4793(circleobjective.objidnum);

  if(!isDefined(showtoplayers)) {
    showtoplayers = function_5779529d1f2772e9(bountysettings.player, bountysettings, "QUEST_CIRCLE");
  }

  foreach(player in showtoplayers) {
    objidpoolmanager::objective_playermask_addshowplayer(circleobjective.objidnum, player);
  }

  objidpoolmanager::objective_playermask_hidefrom(circleobjective.objidnum, bountysettings.player);
  return circleobjective;
}

function private function_a494f8cbfda45cc7(origin, radius) {
  point = utility::function_d8f5310928e6277f();
  point = (point[0] * radius, point[1] * radius, 0);
  return point + origin;
}

function private function_d5cb0a9a6bfea7b0(circleobjective, player, bountysettings) {
  origin = function_a494f8cbfda45cc7(player.origin, bountysettings.circleradius);
  origin += (0, 0, player.origin[2] + 750);
  objidpoolmanager::update_objective_position(circleobjective.objidnum, origin);
  circleobjective game_utility::questcircle_move(origin);
}

function private function_fbd74fb3036a3c2b(circleobjective, bountysettings) {
  self notify(#"hash_7cb4d1bb173fdd95");
  self endon(#"hash_7cb4d1bb173fdd95");

  if(!circleobjective.player) {
    return;
  }

  circleobjective endon(#"stop_tracking");
  circleobjective.player endon(#"death_or_disconnect");
  circleobjective.player endon(#"enter_live_ragdoll");
  bountysettings endon(#"bounty_end");
  level endon(#"game_ended");

  while(true) {
    if(circleobjective.player.origin) {
      function_d5cb0a9a6bfea7b0(circleobjective, circleobjective.player, bountysettings);
    }

    if(bountysettings.circleupdatetime <= 0) {
      waitframe();
      continue;
    }

    wait bountysettings.circleupdatetime;
  }
}

function private function_5779529d1f2772e9(player, bountysettings, bountytype) {
  isfriendlybounty = arraycontains(bountysettings.var_986677fb5b9c7217, bountytype);
  isenemybounty = arraycontains(bountysettings.var_87072eafa0e86a42, bountytype);
  returnplayers = [];

  foreach(team in level.teamnamelist) {
    if(teams::function_f2b980a5ef176703(team)) {
      continue;
    }

    if(isfriendlybounty && team == player.team || isenemybounty && team != player.team) {
      players = teams::getteamdata(team, "players");

      if(players && players.size > 0) {
        returnplayers = arraycombine(returnplayers, players);
      }
    }
  }

  return returnplayers;
}

function function_c3c0dc0042a83a7e(bountysettings, key, var_dbd17a4799e71e6c, player) {
  if(!isDefined(bountysettings.cooldowns)) {
    bountysettings.cooldowns = [];
  }

  if(player) {
    playerid = player player::getuniqueid();

    if(!isDefined(bountysettings.cooldowns[playerid])) {
      bountysettings.cooldowns[playerid] = [];
    }

    bountysettings.cooldowns[playerid][key] = gettime() + var_dbd17a4799e71e6c * 1000;
    return;
  }

  bountysettings.cooldowns[key] = gettime() + var_dbd17a4799e71e6c * 1000;
}

function function_dcf52737acf7857(bountysettings, key, player) {
  if(!bountysettings.cooldowns) {
    return 0;
  }

  if(player) {
    playerid = player player::getuniqueid();

    if(!bountysettings.cooldowns[playerid] || !bountysettings.cooldowns[playerid][key]) {
      return 0;
    }

    return (bountysettings.cooldowns[playerid][key] > gettime());
  }

  if(!bountysettings.cooldowns[key]) {
    return 0;
  }

  return bountysettings.cooldowns[key] > gettime();
}

function private function_78a61b16db7673c0(bountysettings) {
  self notify(#"hash_18abbb9caacd3d34");
  self endon(#"hash_18abbb9caacd3d34");
  level endon(#"game_ended");
  bountysettings endon(#"bounty_end");
  bountysettings endon(#"hash_f275eb24b0f9fb61");
  proximityowner = bountysettings.player;
  proximityowner endon(#"disconnect");

  if(bountysettings.var_caa1a976f734761 == proximityowner.var_352beb987e458c81) {
    if(!isDefined(proximityowner.var_dfa79c3848dc781c)) {
      proximityowner.var_dfa79c3848dc781c = [];
    }
  } else {
    proximityowner.var_dfa79c3848dc781c = [];
  }

  proximityowner.var_352beb987e458c81 = bountysettings.ref;

  while(true) {
    if(!proximityowner) {
      return;
    }

    var_886d54d9be8eaac = bountysettings.var_2002711ba967407b[0].radius;
    proximityorigin = undefined;

    if(bountysettings.var_2002711ba967407b[0].var_b95c8888c5f8edbb) {
      proximityorigin = bountysettings.circleobjective.mapcircle.origin;
    }

    if(!isDefined(proximityorigin)) {
      proximityorigin = proximityowner.origin;
    }

    if(level.var_f8f564d5b2b09e05 ?? utility::function_645a77750f1850b5()) {
      var_4c352f77614e72d6 = getentitiesinradiusfrompartitiongrid(proximityorigin, var_886d54d9be8eaac, createentitytypemask(["etype_player"]));
    } else {
      partition = utility::create_partition(level.players, var_886d54d9be8eaac, 1);
      var_4c352f77614e72d6 = partition utility::function_822c5feaca90abc1(proximityorigin, var_886d54d9be8eaac);
    }

    if(var_4c352f77614e72d6.size > 0) {
      if(proximityowner.var_dfa79c3848dc781c.size > 0) {
        foreach(player in proximityowner.var_dfa79c3848dc781c) {
          if(!player) {
            continue;
          }

          if(!arraycontains(var_4c352f77614e72d6, player)) {
            proximityowner function_4bd3bdc37dfad9b6(bountysettings, undefined, player, undefined, 1);
            continue;
          }

          var_4e6ac2329498d7be = 0;

          foreach(index, proximity in bountysettings.var_2002711ba967407b) {
            if(index == 0) {
              continue;
            }

            if(var_4e6ac2329498d7be) {
              proximityowner function_4bd3bdc37dfad9b6(bountysettings, proximityorigin, player, proximity.ref);
              continue;
            }

            if(distance2d(player.origin, proximityorigin) > proximity.radius) {
              var_4e6ac2329498d7be = 1;
              proximityowner function_4bd3bdc37dfad9b6(bountysettings, proximityorigin, player, proximity.ref);
            }
          }
        }
      }

      foreach(player in var_4c352f77614e72d6) {
        if(!player || player == proximityowner || player.team == proximityowner.team) {
          continue;
        }

        proximityowner function_f613bbb0549229ac(bountysettings, proximityorigin, player);
      }
    } else if(proximityowner.var_dfa79c3848dc781c.size > 0) {
      foreach(player in proximityowner.var_dfa79c3848dc781c) {
        proximityowner function_4bd3bdc37dfad9b6(bountysettings, undefined, player, undefined, 1);
      }
    }

    wait 0.5;
  }
}

function private function_f613bbb0549229ac(bountysettings, proximityorigin, playerentering) {
  if(!isDefined(self.var_dfa79c3848dc781c)) {
    self.var_dfa79c3848dc781c = [];
  }

  playerid = playerentering player::getuniqueid();

  foreach(proximity in bountysettings.var_2002711ba967407b) {
    if(self.var_70ab2dd2962d7a06 && self.var_70ab2dd2962d7a06[playerid] && arraycontains(self.var_70ab2dd2962d7a06[playerid], proximity.ref)) {
      continue;
    }

    if(distance2d(playerentering.origin, proximityorigin) > proximity.radius) {
      break;
    }

    if(!isDefined(self.var_70ab2dd2962d7a06[playerid])) {
      self.var_70ab2dd2962d7a06[playerid] = [];
    }

    self.var_70ab2dd2962d7a06[playerid][self.var_70ab2dd2962d7a06[playerid].size] = proximity.ref;

    if(bountysettings.var_337d89590cfa5263 == proximity.ref) {
      function_4866d7d3a14bf634(bountysettings, playerentering);
    }

    if(proximity.var_d1fd1e439c84e3a3 && !function_dcf52737acf7857(bountysettings, hashcat(proximity.ref, "VO"), playerentering)) {
      utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", proximity.var_d1fd1e439c84e3a3, [playerentering]);

      if(proximity.var_5ba92f4306285fe4) {
        function_c3c0dc0042a83a7e(bountysettings, hashcat(proximity.ref, "VO"), proximity.var_5ba92f4306285fe4, playerentering);
      }
    }

    if(proximity.var_6a8a988c6bd240fa && !function_dcf52737acf7857(bountysettings, hashcat(proximity.ref, "VOApproached"), playerentering)) {
      utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", proximity.var_6a8a988c6bd240fa, [playerentering]);

      if(proximity.var_a942bb5d005969b5) {
        function_c3c0dc0042a83a7e(bountysettings, hashcat(proximity.ref, "VOApproached"), proximity.var_a942bb5d005969b5, playerentering);
      }
    }

    if(proximity.splash && !function_dcf52737acf7857(bountysettings, hashcat(proximity.ref, "Splash"), playerentering)) {
      thread utility::callsharedfunc(#"splash", #"hash_1cdff8916d495428", proximity.splash, [playerentering]);

      if(proximity.splashcooldown) {
        function_c3c0dc0042a83a7e(bountysettings, hashcat(proximity.ref, "Splash"), proximity.splashcooldown, playerentering);
      }
    }

    self thread[[bountysettings.var_af4505e4e9f04c8c]](bountysettings, playerentering, proximity);
  }

  if(arraycontains(self.var_dfa79c3848dc781c, playerentering)) {
    return;
  }

  self.var_dfa79c3848dc781c[self.var_dfa79c3848dc781c.size] = playerentering;
  playerentering thread utility::callsharedfunc(#"hash_5df2d15eef04f666", #"hash_5384b6d3e37af71e", {
    #timeout: 90, #var_5e71ad89a39b802c: "leave_bounty_proximity", #amount: 2, #name: "bounty_nearby"});
}

function private function_73193891bd348a69(bountysettings, playerentering, var_268facf0e4e54cb8) {
  iprintlnbold("<dev string:x10f>" + self.name + "<dev string:x128>" + playerentering.name);
}

function private function_4bd3bdc37dfad9b6(bountysettings, proximityorigin, playerexiting, var_268facf0e4e54cb8, var_ba86de6b0b5d1ee1) {
  if(!isDefined(self.var_dfa79c3848dc781c)) {
    self.var_dfa79c3848dc781c = [];
  }

  playerid = playerexiting player::getuniqueid();

  if(var_ba86de6b0b5d1ee1) {
    if(self.var_70ab2dd2962d7a06 && self.var_70ab2dd2962d7a06[playerid]) {
      foreach(ref in self.var_70ab2dd2962d7a06[playerid]) {
        if(bountysettings.var_337d89590cfa5263 == ref) {
          function_4866d7d3a14bf634(bountysettings, undefined, playerexiting);
          break;
        }
      }

      self.var_70ab2dd2962d7a06[playerid] = undefined;
    }

    foreach(proximity in bountysettings.var_2002711ba967407b) {
      self[[bountysettings.var_336e74ebcca5f960]](bountysettings, playerexiting, proximity.ref);
    }

    self.var_dfa79c3848dc781c = arrayremove(self.var_dfa79c3848dc781c, playerexiting);
  } else if(var_268facf0e4e54cb8 && self.var_70ab2dd2962d7a06 && self.var_70ab2dd2962d7a06[playerid] && arraycontains(self.var_70ab2dd2962d7a06[playerid], var_268facf0e4e54cb8)) {
    if(bountysettings.var_337d89590cfa5263 == var_268facf0e4e54cb8) {
      function_4866d7d3a14bf634(bountysettings, undefined, playerexiting);
    }

    self.var_70ab2dd2962d7a06[playerid] = arrayremove(self.var_70ab2dd2962d7a06[playerid], var_268facf0e4e54cb8);
    self[[bountysettings.var_336e74ebcca5f960]](bountysettings, playerexiting, var_268facf0e4e54cb8);

    if(self.var_70ab2dd2962d7a06[playerid].size == 0) {
      self.var_dfa79c3848dc781c = arrayremove(self.var_dfa79c3848dc781c, playerexiting);
    }
  }

  playerexiting notify(#"leave_bounty_proximity");
}

function private function_6c0d5eef6097737d(bountysettings, playerexiting, var_268facf0e4e54cb8) {
  iprintlnbold("<dev string:x12c>" + self.name + "<dev string:x128>" + playerexiting.name);
}

function private function_a0270332716b97a4(bountysettings) {
  if(!isDefined(bountysettings.context)) {
    bountysettings.context = 0;
  }

  if(bountysettings.success) {
    iprintlnbold("<dev string:x144>" + bountysettings.context);
    return;
  }

  iprintlnbold("<dev string:x15e>" + bountysettings.context);
}

function private onplayerdeath(params, bountysettings) {
  if(!bountysettings || self != params.victim || !function_26e18791ff37fd16(self)) {
    return;
  }

  success = params.attacker && params.attacker.team != self.team;
  context = success ? 2 : 3;
  function_4d7734b304c4b8dd();
  function_2130ad1e696e702c(bountysettings, success, context);
}

function private onplayerdisconnect(params, bountysettings) {
  if(!bountysettings || !function_26e18791ff37fd16(self)) {
    return;
  }

  function_4d7734b304c4b8dd();
  function_2130ad1e696e702c(bountysettings, 1, 2);
}

function private function_387dd1de6a1023fa(params, bountysettings) {
  if(!bountysettings || !function_26e18791ff37fd16(self)) {
    return;
  }

  function_4d7734b304c4b8dd();
  function_2130ad1e696e702c(bountysettings, 0, 3);
}

function private function_4d7734b304c4b8dd() {
  callback::remove(#"player_death", &onplayerdeath);
  callback::remove(#"player_disconnect", &onplayerdisconnect);
  callback::remove(#"player_extracted", &function_387dd1de6a1023fa);
}

function private function_6acfb9101c356a79(bountysettings) {
  self notify(#"hash_62c865b1cd404fee");
  self endon(#"hash_62c865b1cd404fee");
  level endon(#"game_ended");
  bountysettings endon(#"bounty_end");

  if(bountysettings.bountytimeout <= 0) {
    return;
  }

  wait bountysettings.bountytimeout;
  function_2130ad1e696e702c(bountysettings, 0, 1);
}

function private function_1ae438e0109559fc(bountysettings) {
  self notify(#"hash_5d455f67d0e2323a");
  self endon(#"hash_5d455f67d0e2323a");
  level endon(#"game_ended");
  bountysettings utility::waittill_any("bounty_end", "hide_bounty");

  if(bountysettings.headicon) {
    bountysettings.player entityheadicons::setheadicon_deleteicon(bountysettings.headicon);
  }

  if(bountysettings.circleobjective) {
    bountysettings.circleobjective notify(#"stop_tracking");
    bountysettings.circleobjective gameobjects::releaseid();
    bountysettings.circleobjective game_utility::questcircle_delete();
  }

  if(bountysettings.var_e789a3dea8ed5195) {
    bountysettings.var_e789a3dea8ed5195 notify(#"stop_tracking");
    bountysettings.var_e789a3dea8ed5195 gameobjects::releaseid();
    bountysettings.var_e789a3dea8ed5195 game_utility::questcircle_delete();
  }
}

function private function_4810fc18bde2b0aa(params) {
  player = self;
  oldteam = params.oldteam;
  newteam = params.newteam;
  var_372f120f12767196 = function_4547dcb2546db2dc(newteam);
  var_9d49c06794fabf9d = function_4547dcb2546db2dc(oldteam);

  if(var_372f120f12767196.size == 0 && var_9d49c06794fabf9d.size == 0) {
    return;
  }

  foreach(bounty in var_372f120f12767196) {
    if(bounty.player == player) {
      continue;
    }

    headicon = bounty.headicon;

    if(isDefined(headicon)) {
      if(arraycontains(bounty.var_986677fb5b9c7217, "HEAD_ICON")) {
        entityheadicons::setheadicon_addclienttomask(headicon, player);
      } else if(arraycontains(bounty.var_87072eafa0e86a42, "HEAD_ICON")) {
        entityheadicons::setheadicon_removeclientfrommask(headicon, player);
      }
    }

    if(bounty.circleobjective) {
      if(arraycontains(bounty.var_986677fb5b9c7217, "QUEST_CIRCLE")) {
        bounty.circleobjective game_utility::questcircle_showtoplayer(player);
      } else if(arraycontains(bounty.var_87072eafa0e86a42, "QUEST_CIRCLE")) {
        bounty.circleobjective game_utility::questcircle_hidefromplayer(player);
      }
    }

    if(bounty.var_e789a3dea8ed5195) {
      if(arraycontains(bounty.var_986677fb5b9c7217, "QUEST_CIRCLE")) {
        bounty.var_e789a3dea8ed5195 game_utility::questcircle_showtoplayer(player);
        continue;
      }

      if(arraycontains(bounty.var_87072eafa0e86a42, "QUEST_CIRCLE")) {
        bounty.var_e789a3dea8ed5195 game_utility::questcircle_hidefromplayer(player);
      }
    }
  }

  foreach(bounty in var_9d49c06794fabf9d) {
    if(bounty.player == player) {
      continue;
    }

    headicon = bounty.headicon;

    if(isDefined(headicon)) {
      if(arraycontains(bounty.var_87072eafa0e86a42, "HEAD_ICON")) {
        entityheadicons::setheadicon_addclienttomask(headicon, player);
      } else if(arraycontains(bounty.var_986677fb5b9c7217, "HEAD_ICON")) {
        entityheadicons::setheadicon_removeclientfrommask(headicon, player);
      }
    }

    if(bounty.circleobjective) {
      if(arraycontains(bounty.var_87072eafa0e86a42, "QUEST_CIRCLE")) {
        bounty.circleobjective game_utility::questcircle_showtoplayer(player);
      } else if(arraycontains(bounty.var_986677fb5b9c7217, "QUEST_CIRCLE")) {
        bounty.circleobjective game_utility::questcircle_hidefromplayer(player);
      }
    }

    if(bounty.var_e789a3dea8ed5195) {
      if(arraycontains(bounty.var_87072eafa0e86a42, "QUEST_CIRCLE")) {
        bounty.var_e789a3dea8ed5195 game_utility::questcircle_showtoplayer(player);
        continue;
      }

      if(arraycontains(bounty.var_986677fb5b9c7217, "QUEST_CIRCLE")) {
        bounty.var_e789a3dea8ed5195 game_utility::questcircle_hidefromplayer(player);
      }
    }
  }
}

function private function_c49cebddb9c2743b(command, args) {
  host = gamelogic_mp::gethostplayer();

  if(!host) {
    return;
  }

  friendlyplayer = undefined;
  enemyplayer = undefined;

  foreach(player in level.players) {
    if(player.team == host.team && player != host && !friendlyplayer) {
      friendlyplayer = player;
      continue;
    }

    if(player.team != host.team && !enemyplayer) {
      enemyplayer = player;
    }
  }

  overridesettings = {};
  overridesettings.priority = 999;
  overridesettings.var_eff3493f4327c1d5 = "<dev string:x177>";
  overridesettings.var_2bc9ac8358857e3 = "<dev string:x182>";
  overridesettings.var_87072eafa0e86a42 = [{
    #bountytype: "<dev string:x197>"}];

  switch (command) {
    case #"hash_3e323a3a6f36e18b":
      function_b1bcf39be8337e41(enemyplayer, overridesettings);
      break;
    case #"hash_ecada18a31eceade":
      function_b1bcf39be8337e41(friendlyplayer, overridesettings);
      break;
    case #"hash_7b505a051b5cf29c":
      currentbounty = function_7e6d5a039fce6b86(enemyplayer);

      if(currentbounty) {
        function_2130ad1e696e702c(currentbounty, 0, 0);
      }

      break;
    default:
      break;
  }
}

function private function_8b9b5e901608775d(params) {
  if(!params.player.var_c6bffb23fde2c467) {
    return;
  }

  foreach(bounty in params.player.var_c6bffb23fde2c467) {
    teamplayers = teams::getteamdata(params.newteam, "players");
    function_4866d7d3a14bf634(bounty, undefined, teamplayers);
    break;
  }
}