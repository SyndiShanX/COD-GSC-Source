/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\team_assimilation.gsc
********************************************/

#using script_14d76aa023628152;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using scripts\mp\cash.gsc;
#using script_2b062cc62170d7a8;
#using scripts\mp\currency.gsc;
#using scripts\mp\squads.gsc;
#using script_7b1e082b2533e255;
#using scripts\mp\health_chunks.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\armor;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\gamescore;
#using scripts\mp\hud_message;
#using scripts\mp\menus;

#namespace team_assimilation;

function init() {
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"hash_11b2136c1601aaf8", &requestleaveteam, 1);
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"requestnearbyteamchange", &requestnearbyteamchange);
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"hash_c0d06cd7473e93f3", &resolveassimrequest);
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"hash_15e059983d3f6bc5", &iswaitingforassimresponse);
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"isenabled", &function_8fe74e094005f15d);
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"hash_a7b532152e038b92", &function_aa6d43748d8cc8f4);
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"hash_dc72d1db49b8f877", &function_5e1bb01356d21d7);
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"hash_8b903aa88c771ba8", &isplayersassimdisabled);
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"permanentlydisableassim", &permanentlydisableassim);
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"hash_dd6e641eeb38d5f3", &canassimilate);
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"hash_3ec85e4b3573b4b2", &canteamassimilate);
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"hash_cd479465dee03062", &assimilateplayer);
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"hash_448ea92bb85dd904", &shouldautoacceptteamswitch);
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"getmaxassimilationteamsize", &getmaxassimilationteamsize);
  utility::registersharedfunc(#"hash_d93593ad5fed1f13", #"hash_f7ea13e92bfc108e", &senddirectassimrequest);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_5a8569c195739438", &function_d9c0fea1eee68563);

  while(!level.gametypestarted) {
    waitframe();
  }

  if(squad_utility::issquadmode()) {
    namespace_9fd3ecf626067599::function_ced28cc2c2efdabf(&function_3efb30390246d5d1);
  }

  level thread function_9653adf30d8b9fb4();
}

function function_ffce0af7bde78497(player, oldteam, newteam, oldsquadindex, newsquadindex) {
  params = {
    #player: player, #newteam: newteam, #oldteam: oldteam, #newsquadindex: newsquadindex, #oldsquadindex: oldsquadindex
  };
  player callback::callback(#"player_assimilated", params);
}

function function_8fe74e094005f15d() {
  if(!isDefined(level.var_116ed2db66e6e2ff)) {
    if(isDefined(level.gametypebundle.var_331a46dc69a8ec13)) {
      level.var_116ed2db66e6e2ff = level.gametypebundle.var_331a46dc69a8ec13 && getdvarint(@ "scr_team_assimilation_enabled", 1);
    } else {
      level.var_116ed2db66e6e2ff = getdvarint(@ "scr_team_assimilation_enabled", 0);
    }
  }

  return level.var_116ed2db66e6e2ff;
}

function function_34e5f44e1553415d() {
  if(!isDefined(level.var_f7fbbc13550dbf3c)) {
    level.var_f7fbbc13550dbf3c = getdvarint(@ "hash_1d0d8806c4170519", 0);
  }

  return level.var_f7fbbc13550dbf3c;
}

function getmaxassimilationteamsize() {
  if(!isDefined(level.var_b781dca6a607a0d)) {
    if(isDefined(level.gametypebundle) && isDefined(level.gametypebundle.var_45640ada8de83c49)) {
      level.var_b781dca6a607a0d = getdvarint(@ "hash_cf23e6b4c2ae4e63", level.gametypebundle.var_45640ada8de83c49);
    } else {
      level.var_b781dca6a607a0d = getdvarint(@ "hash_cf23e6b4c2ae4e63", level.maxteamsize);
    }
  }

  return level.var_b781dca6a607a0d;
}

function function_cdcf2d8307759747() {
  if(!isDefined(level.var_775f474921948cd7)) {
    level.var_775f474921948cd7 = getdvarint(@ "hash_a530e29a7e6e465f", 10);
  }

  return level.var_775f474921948cd7;
}

function function_bfb6049bf456d1d0() {
  if(!isDefined(level.var_eeacb0ec34be80e0)) {
    level.var_eeacb0ec34be80e0 = getdvarint(@ "hash_2295fd2d3dd21f90", 20);
  }

  return level.var_eeacb0ec34be80e0;
}

function function_73344c25bedf76c4() {
  if(!isDefined(level.var_711fc9c3772fa85b)) {
    level.var_711fc9c3772fa85b = getdvarint(@ "hash_b030f536fdd71efb", 1);
  }

  return level.var_711fc9c3772fa85b;
}

function function_a90a44a5d92756f9() {
  if(!isDefined(level.var_67d01881f323f30)) {
    level.var_67d01881f323f30 = getdvarint(@ "hash_f1801dd0c0e36ab6", 5);
  }

  return level.var_67d01881f323f30;
}

function function_7ffd3e5a7ff12115() {
  if(!isDefined(level.var_ac69b7bacbde6638)) {
    level.var_ac69b7bacbde6638 = getdvarint(@ "hash_bb74d762ec936b6d", 1000);
  }

  return level.var_ac69b7bacbde6638;
}

function canteamassimilate(team) {
  if(!function_8fe74e094005f15d()) {
    return false;
  }

  players = teams::getteamdata(team, "players");
  teamsize = players.size;
  return teamsize < getmaxassimilationteamsize();
}

function function_98ab13413d7fc534(team, squadid) {
  if(!function_8fe74e094005f15d()) {
    return false;
  }

  if(!isDefined(level.squaddata[team][squadid])) {
    return false;
  }

  return level.squaddata[team][squadid].players.size < getmaxassimilationteamsize();
}

function canassimilate(playerswitching, var_59b5ae61b767c98e, var_906dfe37dde97a89, hidemessage) {
  if(!(isDefined(playerswitching) && isDefined(var_59b5ae61b767c98e))) {
    return false;
  }

  if(isplayersassimdisabled(var_906dfe37dde97a89)) {
    var_906dfe37dde97a89 hud_message::showerrormessage(%"mp_ping_ingame/assim_failed_disabled");
    return false;
  }

  if(isplayersassimdisabled(playerswitching) || isplayersassimdisabled(var_59b5ae61b767c98e)) {
    var_906dfe37dde97a89 hud_message::showerrormessage(%"mp_ping_ingame/assim_failed_disabled_enemy");
    return false;
  }

  usingsquads = isDefined(level.squaddata);
  var_ab4909d0c40efe7e = var_59b5ae61b767c98e.team;

  if(usingsquads && playerswitching.sessionsquadid == var_59b5ae61b767c98e.sessionsquadid) {
    return false;
  } else if(!usingsquads && var_ab4909d0c40efe7e == playerswitching.team) {
    return false;
  }

  if(!function_aab2d30d0c40fc72(var_59b5ae61b767c98e, playerswitching, var_906dfe37dde97a89, hidemessage)) {
    return false;
  }

  return true;
}

function iswaitingforassimresponse(player) {
  return isDefined(player.var_a7d52e1692c58713);
}

function private shouldautoacceptteamswitch() {
  if(!isDefined(level.var_4e7b2d44940cabf4)) {
    level.var_4e7b2d44940cabf4 = getdvarint(@ "hash_a267ff0e64f57760", 0);
  }

  return level.var_4e7b2d44940cabf4;
}

function private function_aab2d30d0c40fc72(var_59b5ae61b767c98e, playerswitching, var_906dfe37dde97a89, var_8423127252ea94dc) {
  if(function_34e5f44e1553415d() && !playerswitching.inlaststand) {
    if(!var_8423127252ea94dc) {
      var_906dfe37dde97a89 hud_message::showerrormessage(%"mp_ping_ingame/assim_failed_player_not_downed");
    }

    return false;
  } else if(isDefined(level.squaddata) && !function_98ab13413d7fc534(var_59b5ae61b767c98e.team, var_59b5ae61b767c98e.sessionsquadid)) {
    if(!var_8423127252ea94dc) {
      var_906dfe37dde97a89 hud_message::showerrormessage(%"mp_ping_ingame/assim_failed_team_size");
    }

    return false;
  } else if(!isDefined(level.squaddata) && !canteamassimilate(var_59b5ae61b767c98e.team)) {
    if(!var_8423127252ea94dc) {
      var_906dfe37dde97a89 hud_message::showerrormessage(%"mp_ping_ingame/assim_failed_team_size");
    }

    return false;
  } else if(playerswitching vehicle::is_in_vehicle(1)) {
    if(!var_8423127252ea94dc) {
      var_906dfe37dde97a89 hud_message::showerrormessage(%"mp_ping_ingame/assim_failed_player_in_vehicle");
    }

    return false;
  } else if(playerswitching.var_58d953483aea5402 && level.gametypebundle.var_41dc059ad91e4591 > 0 && !utility::time_has_passed(playerswitching.var_58d953483aea5402, level.gametypebundle.var_41dc059ad91e4591)) {
    if(!var_8423127252ea94dc) {
      var_93045b31668a2b5f = playerswitching.var_58d953483aea5402 + level.gametypebundle.var_41dc059ad91e4591 * 1000 - gettime();
      var_906dfe37dde97a89 hud_message::showerrormessage(%"hash_6475a1fd43d28ac", int(ceil(var_93045b31668a2b5f / 1000)));
    }

    return false;
  }

  return true;
}

function function_aa6d43748d8cc8f4(player, request) {
  if(!isDefined(player.var_13627b2aeafdd5eb)) {
    player.var_13627b2aeafdd5eb = [];
  }

  initiallydisabled = isplayersassimdisabled(player);
  player.var_13627b2aeafdd5eb[request] = 1;
  nowdisabled = isplayersassimdisabled(player);

  if(nowdisabled && !initiallydisabled) {
    player setclientomnvar("ui_assimilation_disabled", 1);
  }
}

function function_5e1bb01356d21d7(player, request) {
  if(!isDefined(player.var_13627b2aeafdd5eb)) {
    player.var_13627b2aeafdd5eb = [];
  }

  initiallydisabled = isplayersassimdisabled(player);
  player.var_13627b2aeafdd5eb[request] = undefined;
  nowdisabled = isplayersassimdisabled(player);

  if(!nowdisabled && initiallydisabled) {
    player setclientomnvar("ui_assimilation_disabled", 0);
  }
}

function isplayersassimdisabled(player) {
  return level.var_d15d8e645776c167 || isDefined(player.var_13627b2aeafdd5eb) && player.var_13627b2aeafdd5eb.size;
}

function permanentlydisableassim() {
  if(level.var_d15d8e645776c167) {
    return;
  }

  foreach(player in level.players) {
    function_aa6d43748d8cc8f4(player, "permanent");
  }

  level.var_d15d8e645776c167 = 1;
}

function function_4af80874ce27f744(targetplayer) {
  targetplayer.var_a7d52e1692c58713 = undefined;
  targetplayer.var_305ec55cacc30285 = undefined;
  targetplayer.var_214a1ea77b961bd3 = undefined;
  targetplayer setclientomnvar("ui_assimilation_clientnum", -1);
}

function function_a4692dd3ac8068d0(player, var_534dd45248c58e32) {
  if(isplayersassimdisabled(player)) {
    if(utility::callsharedfunc(#"interrogate", #"hash_10454370acde68af", player)) {
      player hud_message::showerrormessage(%"mp_ping_ingame/blocked_by_interrogate");
    } else if(isDefined(level.var_e668ce984a5cb273)) {
      [[level.var_e668ce984a5cb273]](player);
    }

    return false;
  } else if(player vehicle::is_in_vehicle(1)) {
    player hud_message::showerrormessage(%"mp_ping_ingame/assim_failed_player_in_vehicle");
    return false;
  } else if(var_534dd45248c58e32 && player.var_58d953483aea5402 && level.gametypebundle.var_41dc059ad91e4591 > 0 && !utility::time_has_passed(player.var_58d953483aea5402, level.gametypebundle.var_41dc059ad91e4591)) {
    var_93045b31668a2b5f = player.var_58d953483aea5402 + level.gametypebundle.var_41dc059ad91e4591 * 1000 - gettime();
    player hud_message::showerrormessage(%"hash_6475a1fd43d28ac", int(ceil(var_93045b31668a2b5f / 1000)));
    return false;
  }

  return true;
}

function function_18a9c3194f09ea60(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  player endon(#"assimilation_resolved");
  timeout = function_bfb6049bf456d1d0();
  wait timeout;
  function_4af80874ce27f744(player);
  player notify(#"assimilation_resolved");
}

function private function_4abd9d45c5d3fa2c(var_cbca90bdc6dd5e31, var_59b5ae61b767c98e) {
  level endon(#"game_ended");

  while(var_cbca90bdc6dd5e31.size > 0) {
    utility::waittill_any_ents_array(var_cbca90bdc6dd5e31, "assimilation_resolved", "disconnect");
    var_cbca90bdc6dd5e31 = function_5713d46873b29625(var_cbca90bdc6dd5e31);
    var_b75afc558fc88973 = [];

    foreach(player in var_cbca90bdc6dd5e31) {
      if(player.var_a7d52e1692c58713 && !canassimilate(player, var_59b5ae61b767c98e, player, 1)) {
        function_4af80874ce27f744(player);
        player notify(#"assimilation_resolved");
        continue;
      }

      if(player.var_a7d52e1692c58713) {
        var_b75afc558fc88973[var_b75afc558fc88973.size] = player;
      }
    }

    var_cbca90bdc6dd5e31 = var_b75afc558fc88973;
  }
}

function function_4dbb500242890c26(player, blockedteam) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  period = function_a90a44a5d92756f9();
  player.damageblockedteam = blockedteam;
  wait period;
  player.damageblockedteam = undefined;
}

function requestleaveteam(player) {
  if(!getdvarint(@ "hash_df8987540c302b00", 0)) {
    return 0;
  }

  if(!function_a4692dd3ac8068d0(player)) {
    return 0;
  }

  usingsquads = isDefined(level.squaddata);

  if(!usingsquads) {
    return 0;
  }

  if(level.squaddata[player.team][player.sessionsquadid].players.size <= 1) {
    player hud_message::showerrormessage("MP_PING_INGAME/ASSIM_FAILED_SOLO");
    return 0;
  }

  oldteam = player.team;
  oldsquadindex = player.sessionsquadid;
  player callback::callback("player_request_leave_team");
  squads::leavesquad(oldteam, oldsquadindex);
  squads::requestnewsquad(player.team, undefined, 0);
  leavingteammembers = [];
  oldteammembers = [];

  if(isDefined(level.squaddata[oldteam][oldsquadindex])) {
    oldteammembers = level.squaddata[oldteam][oldsquadindex].players;
  }

  calloutmarkerping::function_ea6c1cfc8cd997d0(player, oldteammembers);
  player calloutmarkerping::function_5a33bcee47519dd6();

  foreach(teammember in oldteammembers) {
    if(isDefined(teammember) && player != teammember) {
      calloutmarkerping::function_ea6c1cfc8cd997d0(teammember, [player]);
      leavingteammembers[leavingteammembers.size] = teammember;
    }
  }

  utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_436795fa8a62b7c5", leavingteammembers);

  if(utility::issharedfuncdefined(#"hud", #"showbrdmzsplash")) {
    [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("player_left_alone", [player], undefined, undefined, undefined, level.splashlistoverride);
    players = oldteammembers;

    if(isDefined(players)) {
      players = arrayremove(players, player);
      [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("player_left_team", players, undefined, player getentitynumber(), undefined, level.splashlistoverride);
    }
  }

  function_8f8f6a9fcaa018ef(player.team, player.sessionsquadid, player);
  function_b1fd429e75da487f(player.team);
  function_ffce0af7bde78497(player, oldteam, player.team, oldsquadindex, player.sessionsquadid);
}

function private function_d9c0fea1eee68563(params) {
  playername = params[0];

  if(!(isDefined(playername) && isDefined(level.players))) {
    return;
  }

  foreach(player in level.players) {
    if(player.name == playername) {
      player requestleaveteam(player);
      break;
    }
  }
}

function requestnearbyteamchange(player, var_534dd45248c58e32) {
  if(!function_a4692dd3ac8068d0(player, var_534dd45248c58e32)) {
    return 0;
  }

  usingsquads = isDefined(level.squaddata);

  if(!var_534dd45248c58e32 && (!usingsquads && !canteamassimilate(player.team) || usingsquads && !function_98ab13413d7fc534(player.team, player.sessionsquadid))) {
    player hud_message::showerrormessage(%"mp_ping_ingame/assim_failed_team_size");
    return 0;
  }

  if(utility::issharedfuncdefined(#"hud", #"showbrdmzsplash")) {
    if(var_534dd45248c58e32) {
      [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("dmz_team_assimilation_used_join_on_target", [player], undefined, undefined, undefined, level.splashlistoverride);
    } else {
      [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("dmz_team_assimilation_used", [player], undefined, undefined, undefined, level.splashlistoverride);
    }
  }

  requestradius = function_7ffd3e5a7ff12115();
  playersinradius = player_utility::script_getplayersinradius(player.origin, requestradius);
  var_cbca90bdc6dd5e31 = [];
  var_174c9cc6434e56b4 = function_73344c25bedf76c4();

  foreach(targetplayer in playersinradius) {
    if(targetplayer == player || !isPlayer(targetplayer) || isplayersassimdisabled(targetplayer)) {
      continue;
    }

    if(usingsquads && player.sessionsquadid == targetplayer.sessionsquadid) {
      continue;
    } else if(!usingsquads && targetplayer.team == player.team) {
      continue;
    }

    success = senddirectassimrequest(player, targetplayer, var_534dd45248c58e32, var_174c9cc6434e56b4);

    if(success) {
      var_cbca90bdc6dd5e31[var_cbca90bdc6dd5e31.size] = targetplayer;
    }
  }

  if(!var_534dd45248c58e32) {
    utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_bfa37c0c15e909de", [player]);
  }

  if(var_cbca90bdc6dd5e31.size > 0) {
    utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_7e82d53ca4b2d9f4", var_cbca90bdc6dd5e31);
    callback::callback("requests_team_assim", {
      #validplayers: var_cbca90bdc6dd5e31, #player: player
    });
    level thread function_4abd9d45c5d3fa2c(var_cbca90bdc6dd5e31, player);
  }
}

function private function_c31f181b64b61529(player, var_340d5e4c208b70da) {
  if(player.var_a7d52e1692c58713) {
    resolveassimrequest(player, var_340d5e4c208b70da);
  }
}

function resolveassimrequest(player, var_340d5e4c208b70da) {
  assert(isDefined(player.var_a7d52e1692c58713));
  playerswitching = player.var_305ec55cacc30285 ? player.var_a7d52e1692c58713 : player;
  var_59b5ae61b767c98e = player.var_305ec55cacc30285 ? player : player.var_a7d52e1692c58713;

  if(!canassimilate(playerswitching, var_59b5ae61b767c98e, player, 0)) {
    player setclientomnvar("ui_assimilation_clientnum", -1);
    return;
  }

  if(var_340d5e4c208b70da) {
    assimilateplayer(playerswitching, var_59b5ae61b767c98e, 0);

    if(isbrgamemode()) {
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"br"][#"updatePlayerAndTeamCountUI"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        self[[var_32dbca3143d9c4a5]]();
      }
    }
  } else if(player.var_305ec55cacc30285) {
    [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("dmz_team_assimilation_request_denied_join_on_target", [player.var_a7d52e1692c58713], undefined, undefined, undefined, level.splashlistoverride);
    [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("dmz_team_assimilation_request_you_denied_join_on_target", [player], undefined, undefined, undefined, level.splashlistoverride);
  } else {
    [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("dmz_team_assimilation_request_denied", [player.var_a7d52e1692c58713], undefined, player getentitynumber(), undefined, level.splashlistoverride);
    [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("dmz_team_assimilation_request_you_denied", [player], undefined, undefined, undefined, level.splashlistoverride);
  }

  function_4af80874ce27f744(player);
  player notify(#"assimilation_resolved");
}

function function_b1fd429e75da487f(team) {
  if(isDefined(level.br_plunder)) {
    var_3b28f88ecddd14b3 = level.sharedfuncs[#"player"][#"createplayerplundereventdata"];
    var_9c55d045940887ee = level.sharedfuncs[#"player"][#"hash_85f21e75cc06a9e9"];
    var_30d10c7fd53c0f53 = isDefined(var_3b28f88ecddd14b3) && isDefined(var_9c55d045940887ee);
  }

  teammembers = teams::getteamdata(team, "players");

  foreach(teammember in teammembers) {
    if(isDefined(teammember)) {
      teammember notify(#"refresh_revives");

      if(isDefined(level.br_plunder) && var_30d10c7fd53c0f53) {
        plundercount = teammember currency::get_currency_amount("cash");
        data = [[var_3b28f88ecddd14b3]]();
        data.setplunderifunchanged = 1;
        teammember[[var_9c55d045940887ee]](plundercount, data);
      } else {
        var_feb233886123f64f = gamescore::getplayerscore(teammember);
        teammember cash::function_eb5a5549b0c6ecde(var_feb233886123f64f, 1);
      }
    }

    teammember thread armor::setarmoromnvars();
  }

  if(teammembers.size > 0 && isbrgamemode()) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"player"][#"updateplayereliminatedomnvar"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      teammembers[0][[var_32dbca3143d9c4a5]]("assimilation");
    }
  }
}

function assimilateplayer(playerswitching, var_59b5ae61b767c98e, torespawn) {
  oldteam = playerswitching.team;
  newteam = var_59b5ae61b767c98e.team;
  oldsquadindex = playerswitching.sessionsquadid;
  newsquadindex = var_59b5ae61b767c98e.sessionsquadid;
  var_581cd0d7fa68b640 = !torespawn;
  usingsquad = isDefined(level.squaddata);
  leavingteammembers = [];
  oldteammembers = usingsquad ? level.squaddata[oldteam][oldsquadindex].players : teams::getteamdata(oldteam, "players");

  foreach(teammember in oldteammembers) {
    if(isDefined(teammember) && playerswitching != teammember) {
      leavingteammembers[leavingteammembers.size] = teammember;
    }
  }

  utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_436795fa8a62b7c5", leavingteammembers);

  if(utility::issharedfuncdefined(#"hud", #"showbrdmzsplash")) {
    if(var_581cd0d7fa68b640) {
      [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("player_team_switched", [playerswitching], undefined, undefined, undefined, level.splashlistoverride);
    }

    players = usingsquad ? level.squaddata[newteam][newsquadindex].players : teams::getteamdata(newteam, "players");
    [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("player_joined_team", players, undefined, playerswitching getentitynumber(), undefined, level.splashlistoverride);
    players = usingsquad ? level.squaddata[oldteam][oldsquadindex].players : teams::getteamdata(oldteam, "players");

    if(isDefined(players)) {
      players = arrayremove(players, playerswitching);
      [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("player_left_team", players, undefined, playerswitching getentitynumber(), undefined, level.splashlistoverride);
    }
  }

  if(newteam != oldteam) {
    playerswitching thread menus::addtoteam(newteam, undefined, var_581cd0d7fa68b640, 1);
  }

  if(squad_utility::issquadmode()) {
    squadmates = playerswitching squad_utility::getsquadmembers();
    calloutmarkerping::function_ea6c1cfc8cd997d0(playerswitching, squadmates);
    function_8f8f6a9fcaa018ef(newteam, newsquadindex, playerswitching);
    playerswitching thread squads::changesquad(newteam, oldteam, newsquadindex);
  } else {
    function_afbf966a44586efa(newteam, playerswitching);
    playerswitching thread squads::setsquad(newteam, newsquadindex);
  }

  playerswitching.var_58d953483aea5402 = gettime();
  playerswitching thread function_4dbb500242890c26(playerswitching, oldteam);
  playerswitching calloutmarkerping::function_5a33bcee47519dd6();
  function_b1fd429e75da487f(newteam);
  function_b1fd429e75da487f(oldteam);

  if(isDefined(level.br_plunder)) {
    var_3b28f88ecddd14b3 = level.sharedfuncs[#"player"][#"createplayerplundereventdata"];
    var_9c55d045940887ee = level.sharedfuncs[#"player"][#"hash_85f21e75cc06a9e9"];
    var_30d10c7fd53c0f53 = isDefined(var_3b28f88ecddd14b3) && isDefined(var_9c55d045940887ee);
  }

  newteammembers = usingsquad ? level.squaddata[newteam][newsquadindex].players : teams::getteamdata(newteam, "players");

  foreach(teammember in newteammembers) {
    if(isDefined(teammember)) {
      teammember notify(#"refresh_revives");

      if(isDefined(level.br_plunder) && var_30d10c7fd53c0f53) {
        plundercount = teammember currency::get_currency_amount("cash");
        data = [[var_3b28f88ecddd14b3]]();
        data.setplunderifunchanged = 1;
        teammember[[var_9c55d045940887ee]](plundercount, data);
      } else {
        var_feb233886123f64f = gamescore::getplayerscore(teammember);
        teammember cash::function_eb5a5549b0c6ecde(var_feb233886123f64f, 1);
      }
    }

    teammember thread armor::setarmoromnvars();
    health_chunks::function_4a767a18ab106419(teammember);
  }

  if(usingsquad && !isDefined(level.squaddata[oldteam][oldsquadindex])) {
    function_ffce0af7bde78497(playerswitching, oldteam, newteam, oldsquadindex, newsquadindex);
    return;
  }

  oldteammembers = usingsquad ? level.squaddata[oldteam][oldsquadindex].players : teams::getteamdata(oldteam, "players");

  foreach(teammember in oldteammembers) {
    if(isDefined(teammember)) {
      teammember notify(#"refresh_revives");

      if(isDefined(level.br_plunder) && var_30d10c7fd53c0f53) {
        plundercount = teammember currency::get_currency_amount("cash");
        data = [[var_3b28f88ecddd14b3]]();
        data.setplunderifunchanged = 1;
        teammember[[var_9c55d045940887ee]](plundercount, data);
        continue;
      }

      var_feb233886123f64f = gamescore::getplayerscore(teammember);
      teammember cash::function_eb5a5549b0c6ecde(var_feb233886123f64f, 1);
    }
  }

  function_ffce0af7bde78497(playerswitching, oldteam, newteam, oldsquadindex, newsquadindex);
  playerswitching function_9e0860c4774dcdc2(oldteam, newteam);
  playerswitching function_dfb52ef523a1ac12(var_59b5ae61b767c98e);
}

function senddirectassimrequest(var_11744cf6c5eeb540, targetplayer, var_534dd45248c58e32, var_174c9cc6434e56b4) {
  if(targetplayer == var_11744cf6c5eeb540 || targetplayer.team == var_11744cf6c5eeb540.team && !(squad_utility::issquadmode() && !squad_utility::function_6a77a8d0f8eb25b5(var_11744cf6c5eeb540, targetplayer)) || !isPlayer(targetplayer) || isplayersassimdisabled(targetplayer)) {
    return false;
  }

  playerswitching = var_534dd45248c58e32 ? var_11744cf6c5eeb540 : targetplayer;
  var_59b5ae61b767c98e = var_534dd45248c58e32 ? targetplayer : var_11744cf6c5eeb540;

  if(!function_aab2d30d0c40fc72(var_59b5ae61b767c98e, playerswitching, var_59b5ae61b767c98e, 1)) {
    return false;
  }

  if(var_174c9cc6434e56b4) {
    toenemy = vectorNormalize(targetplayer.origin - var_11744cf6c5eeb540.origin);
    dotproduct = vectordot(anglesToForward(var_11744cf6c5eeb540.angles), toenemy);

    if(dotproduct < 0) {
      return false;
    }
  }

  targetplayer setclientomnvar("ui_assimilation_clientnum", var_11744cf6c5eeb540 getentitynumber());
  targetplayer setclientomnvar("ui_assimilation_join_on_target", var_534dd45248c58e32);
  targetplayer.var_a7d52e1692c58713 = var_11744cf6c5eeb540;
  targetplayer thread function_18a9c3194f09ea60(targetplayer);

  if(utility::issharedfuncdefined(#"hud", #"showbrdmzsplash")) {
    splashcooldown = function_cdcf2d8307759747();

    if(!isDefined(targetplayer.var_214a1ea77b961bd3) || targetplayer.var_214a1ea77b961bd3 + splashcooldown > gettime() || targetplayer.var_305ec55cacc30285 != var_534dd45248c58e32) {
      if(var_534dd45248c58e32) {
        [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("dmz_team_assimilation_requested_join_on_target", [targetplayer], undefined, var_11744cf6c5eeb540 getentitynumber(), undefined, level.splashlistoverride);
      } else {
        [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("dmz_team_assimilation_requested", [targetplayer], undefined, var_11744cf6c5eeb540 getentitynumber(), undefined, level.splashlistoverride);
      }

      targetplayer.var_214a1ea77b961bd3 = gettime();
    }
  }

  targetplayer.var_305ec55cacc30285 = var_534dd45248c58e32;

  if(shouldautoacceptteamswitch()) {
    utility::delaythread(5, &function_c31f181b64b61529, targetplayer, 1);
  }

  return true;
}

function function_9e0860c4774dcdc2(oldteam, newteam) {
  player = self;

  if(!isDefined(player)) {
    return;
  }

  eventparams = [];
  eventparams[eventparams.size] = "player_xuid";
  eventparams[eventparams.size] = player getxuid();
  eventparams[eventparams.size] = "player_entity_num";
  eventparams[eventparams.size] = player getentitynumber();
  eventparams[eventparams.size] = "old_team";
  eventparams[eventparams.size] = oldteam;
  eventparams[eventparams.size] = "old_team_alive_teammates";

  if(isDefined(level.teamdata[oldteam]["alivePlayers"])) {
    eventparams[eventparams.size] = level.teamdata[oldteam]["alivePlayers"].size;
  } else {
    eventparams[eventparams.size] = -1;
  }

  eventparams[eventparams.size] = "new_team";
  eventparams[eventparams.size] = newteam;
  eventparams[eventparams.size] = "new_team_alive_teammates";

  if(isDefined(level.teamdata[newteam]["alivePlayers"])) {
    eventparams[eventparams.size] = level.teamdata[newteam]["alivePlayers"].size;
  } else {
    eventparams[eventparams.size] = -1;
  }

  eventparams[eventparams.size] = "last_assimilation_request_time";

  if(isDefined(player.var_214a1ea77b961bd3)) {
    eventparams[eventparams.size] = player.var_214a1ea77b961bd3;
  } else {
    eventparams[eventparams.size] = -1;
  }

  eventparams[eventparams.size] = "game_time";
  eventparams[eventparams.size] = int(gettime() / 1000);
  player dlog_recordplayerevent("dlog_event_team_assimilation", eventparams);
}

function function_8f8f6a9fcaa018ef(team, squadindex, player) {
  if(!isDefined(level.squaddata)) {
    return;
  }

  if(!isDefined(level.squaddata[team][squadindex].properties["lastAssimedPlayer"])) {
    level.squaddata[team][squadindex].properties["lastAssimedPlayer"] = player;
    return;
  }

  squads::function_9f63a83550fcfd48(team, squadindex, "lastAssimedPlayer", player);
}

function function_afbf966a44586efa(team, player) {
  if(!isDefined(level.teamdata)) {
    return;
  }

  if(!isDefined(level.teamdata[team]["lastAssimedPlayer"])) {
    level.teamdata[team]["lastAssimedPlayer"] = undefined;
    return;
  }

  teams::setteamdata(team, "lastAssimedPlayer", player);
}

function function_3efb30390246d5d1(player) {
  thread function_a5eef13bf3ca1a05(player);
}

function private function_a5eef13bf3ca1a05(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  waitframe();
  squadmates = player squad_utility::getsquadmembers();
  calloutmarkerping::function_c9bd983008573e40(player, squadmates);
}

function function_9653adf30d8b9fb4() {
  thread function_495e65bd42c1b712();
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_eaac4ba4b3caf621("<dev string:x3a>", @ "hash_f7804c5dfa9407ca");
  devgui::function_eaac4ba4b3caf621("<dev string:x4a>", @ "hash_b954d42a85390b5b");
  devgui::function_eaac4ba4b3caf621("<dev string:x63>", @ "hash_5eedf824f533d2e6");
  devgui::function_eaac4ba4b3caf621("<dev string:x7e>", @ "hash_8b77db100df49d5e");
  devgui::function_77df7fe7dd273e10();
}

function private function_495e65bd42c1b712() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_f7804c5dfa9407ca", 0)) {
      setDvar(@ "hash_f7804c5dfa9407ca", 0);
      newsquadindex = 0;

      foreach(player in level.players) {
        player thread squads::changesquad(player.team, player.team, newsquadindex);
        newsquadindex++;
      }
    }

    if(getdvarint(@ "hash_b954d42a85390b5b", 0)) {
      setDvar(@ "hash_b954d42a85390b5b", 0);
      playersquad = 0;
      humanplayer = undefined;

      foreach(player in level.players) {
        if(isPlayer(player)) {
          playersquad = player.sessionsquadid;
          humanplayer = player;
          break;
        }
      }

      foreach(bot in level.players) {
        if(bot != humanplayer && bot.sessionsquadid != playersquad) {
          if(!function_aab2d30d0c40fc72(humanplayer, bot, humanplayer, 1)) {
            continue;
          }

          assimilateplayer(bot, humanplayer, 0);
          break;
        }
      }
    }

    if(getdvarint(@ "hash_5eedf824f533d2e6", 0)) {
      setDvar(@ "hash_5eedf824f533d2e6", 0);
      playersquad = 0;
      humanplayer = undefined;

      foreach(player in level.players) {
        if(isPlayer(player)) {
          playersquad = player.sessionsquadid;
          humanplayer = player;
          break;
        }
      }

      foreach(bot in level.players) {
        if(bot != humanplayer && bot.sessionsquadid != playersquad) {
          function_77b42b9a95a5f183(bot, humanplayer);
          break;
        }
      }
    }

    if(getdvarint(@ "hash_8b77db100df49d5e", 0)) {
      setDvar(@ "hash_8b77db100df49d5e", 0);
      playersquad = 0;
      humanplayer = undefined;

      foreach(player in level.players) {
        if(isPlayer(player)) {
          playersquad = player.sessionsquadid;
          humanplayer = player;
          break;
        }
      }

      foreach(bot in level.players) {
        if(bot != humanplayer && bot.sessionsquadid == playersquad) {
          bot requestleaveteam(bot);
          break;
        }
      }
    }

    waitframe();
  }
}

function private function_77b42b9a95a5f183(bot, player) {
  if(!function_aab2d30d0c40fc72(bot, player, player, 1)) {
    return;
  }

  player setclientomnvar("<dev string:x91>", bot getentitynumber());
  player setclientomnvar("<dev string:xab>", 0);
  player.var_a7d52e1692c58713 = bot;
  player thread function_18a9c3194f09ea60(player);

  if(utility::issharedfuncdefined(#"hud", #"showbrdmzsplash")) {
    splashcooldown = function_cdcf2d8307759747();

    if(!isDefined(player.var_214a1ea77b961bd3) || player.var_214a1ea77b961bd3 + splashcooldown > gettime() || player.var_305ec55cacc30285 != 0) {
      [[utility::getsharedfunc(#"hud", #"showbrdmzsplash")]]("<dev string:xca>", [player], undefined, bot getentitynumber());
      player.var_214a1ea77b961bd3 = gettime();
    }
  }

  player.var_305ec55cacc30285 = 0;
  utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_bfa37c0c15e909de", [bot]);
  var_cbca90bdc6dd5e31 = [player];

  if(var_cbca90bdc6dd5e31.size > 0) {
    utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_7e82d53ca4b2d9f4", var_cbca90bdc6dd5e31);
  }
}

# /