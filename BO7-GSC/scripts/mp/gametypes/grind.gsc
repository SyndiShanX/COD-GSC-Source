/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\grind.gsc
******************************************/

#using script_11083f13727030d8;
#using script_208a12cbcccbfa63;
#using script_26f5997b01261edd;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using script_3c8ea7f78632414c;
#using script_45dbfb1869cdd1bd;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5b78ae7272e25970;
#using script_6995a3eb7d571a9f;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\matchdata;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\persistence;
#using scripts\mp\rank;
#using scripts\mp\spawnlogic;

#namespace grind;

function main() {
  globallogic::init();
  globallogic::setupcallbacks();
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();
  level.teambased = 1;
  level thread function_fd09ce0b3128742f();
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &getspawnpoint;
  level.modeonspawnplayer = &onspawnplayer;
  level.var_40cd999d911308e0 = &game_utility_mp::function_abefb3841cda328e;
  level.var_e16ef107a3dd572b = &game_utility_mp::function_90ed3e9fed444ef5;
  collectibles::initialize();
  callback::add(#"hash_64d5ef3aec7665f8", &function_616ab6b4ec977c84);
  callback::add(#"hash_163ce3e6ccfcab8d", &function_6402fe41e96c7cad);
  callback::add(#"hash_88faf14222e9c0e2", &function_ea0c2104ac949e8e);
  callback::add(#"player_disconnect", &on_player_disconnect);
  allowed[0] = game_utility::getgametype();
  game_utility_mp::function_7191a52d5619ccd5(allowed);
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  setdynamicdvar(@ "scr_grind_banktime", getmatchrulesdata("grindData", "bankTime"));
  setdynamicdvar(@ "scr_grind_bankrate", getmatchrulesdata("grindData", "bankRate"));
  setdynamicdvar(@ "hash_722cc2fa81e65d71", getmatchrulesdata("grindData", "bankCaptureTime"));
  setdynamicdvar(@ "scr_grind_bankdisable", getmatchrulesdata("grindData", "bankDisable"));
  setdynamicdvar(@ "scr_grind_bankdisabletags", getmatchrulesdata("grindData", "bankDisableTags"));
  setdynamicdvar(@ "scr_grind_bankdisabletime", getmatchrulesdata("grindData", "bankDisableTime"));
  setdynamicdvar(@ "scr_grind_megabanklimit", getmatchrulesdata("grindData", "megaBankLimit"));
  setdynamicdvar(@ "scr_grind_megabankbonusks", getmatchrulesdata("grindData", "megaBankBonusKS"));
  setdynamicdvar(@ "hash_a25f426674b2ea4d", getmatchrulesdata("grindData", "megaBankBonus"));
  setdynamicdvar(@ "scr_grind_promode", 0);
}

function onstartgametype() {
  setclientnamemode("auto_change");

  if(!isDefined(game["switchedsides"])) {
    game["switchedsides"] = 0;
  }

  game_utility_mp::setobjectivetext("allies", &"objectives/war");
  game_utility_mp::setobjectivetext("axis", &"objectives/war");

  if(level.splitscreen) {
    game_utility_mp::setobjectivescoretext("allies", &"objectives/war");
    game_utility_mp::setobjectivescoretext("axis", &"objectives/war");
  } else {
    game_utility_mp::setobjectivescoretext("allies", &"objectives/war_score");
    game_utility_mp::setobjectivescoretext("axis", &"objectives/war_score");
  }

  game_utility_mp::setobjectivehinttext("allies", &"objectives/war_hint");
  game_utility_mp::setobjectivehinttext("axis", &"objectives/war_hint");
  initspawns();

  level thread function_8366280ce767d087();
  level thread function_874c9c65c735a78a();
}

function updategametypedvars() {
  common::updatecommongametypedvars();
  level.banktime = dvars::dvarfloatvalue("bankTime", 2, 0, 10);
  level.bankrate = dvars::dvarintvalue("bankRate", 1, 1, 10);
  level.bankcapturetime = dvars::dvarintvalue("bankCaptureTime", 0, 0, 10);
  level.bankdisable = dvars::dvarintvalue("bankDisable", 1, 0, 1);
  level.bankdisabletags = dvars::dvarintvalue("bankDisableTags", 0, 0, 50);
  level.bankdisabletime = dvars::dvarintvalue("bankDisableTime", 0, 0, 120);
  level.megabanklimit = dvars::dvarintvalue("megaBankLimit", 5, 5, 15);
  level.megabankbonusks = dvars::dvarintvalue("megaBankBonusKS", 1, 0, 10);
  level.megabankbonus = dvars::dvarintvalue("megaBankBonus", 150, 0, 750);
  scorelimit = getmatchrulesdata("commonOption", "scoreLimit");

  if(scorelimit == 0 && level.bankdisabletags == 0) {
    level.bankdisable = 0;
    return;
  }

  if(level.bankdisabletags == 0 && scorelimit > 0) {
    level.bankdisabletags = int(scorelimit);
  }
}

function onspawnplayer(revivespawn) {
  self.isscoring = 0;
  hud_message::function_ef4318a0090caa0f(#"hash_4ff6f37ec8254781");
  function_75af7a73cb6c81de(self);
}

function monitorjointeam() {
  self endon(#"disconnect");

  while(true) {
    utility::waittill_any("joined_team", "joined_spectators");

    if(!isDefined(self.var_4960a4c369635c01)) {
      self.var_4960a4c369635c01 = 0;
    }

    self setclientomnvar("ui_grind_tags", self.var_4960a4c369635c01);
  }
}

function hidehudelementongameend(hudelement) {
  level waittill(#"game_ended");

  if(isDefined(hudelement)) {
    hudelement.alpha = 0;
  }
}

function runzonethink() {
  level endon(#"game_ended");
  self endon("stop_trigger" + self.objectivekey);

  while(true) {
    self.trigger waittill(#"trigger", player);

    if(self.disabled) {
      continue;
    }

    if(self.teamsusing.size > 1) {
      continue;
    }

    if(isagent(player)) {
      continue;
    }

    if(!isPlayer(player)) {
      continue;
    }

    if(player.isscoring) {
      continue;
    }

    player.isscoring = 1;
    player thread processscoring(player, self);
  }
}

function private processscoring(player, zone) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");

  while(!zone.disabled && zone.teamsusing.size == 1 && player::isreallyalive(player) && player istouching(zone.trigger) && zone.teamsusing[0] == player.team) {
    var_f8b85d0abcbb6239 = function_6fb6ab62baa79c56(player);
    var_12073fffe0d3b34f = level.bankrate;

    if(var_f8b85d0abcbb6239 > 0) {
      namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(zone.objectiveid, hashcat(#"hash_98c6f33a574b3323", zone.objectivekey));

      if(var_f8b85d0abcbb6239 >= level.megabanklimit) {
        var_12073fffe0d3b34f = level.megabanklimit;

        if(zone.scriptable getscriptablehaspart(#"hash_ccaf8f4d45262b4c") && zone.scriptable getscriptableparthasstate(#"hash_ccaf8f4d45262b4c", #"mega_bank")) {
          zone.scriptable setscriptablepartstate(#"hash_ccaf8f4d45262b4c", #"mega_bank");
        } else {
          player namespace_26d230c726563961::function_1ef72f46669e3816(#"hash_fe6bd5625050a85f", player);
        }

        points = rank::getscoreinfovalue(#"tag_score");
        points *= level.megabanklimit;

        if(!isDefined(player.perks["specialty_killstreak_to_scorestreak"])) {
          player killstreaks::givestreakpoints(#"capture", level.megabankbonusks);
        }

        player thread points::doscoreevent(#"mega_bank", undefined, points + level.megabankbonus);

        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
          if(isDefined(player.leaderboarddata["tagsMegaBanked"])) {
            player.leaderboarddata["tagsMegaBanked"] = player.leaderboarddata["tagsMegaBanked"] + level.megabanklimit;
          }

          if(isDefined(level.leaderboardfunc["tagsMegaBanked"])) {
            [[level.leaderboardfunc["tagsMegaBanked"]]](player, level.megabanklimit);
          }

          assert(isint(level.megabanklimit) || isfloat(level.megabanklimit), "<dev string:x24>");

          if(isDefined(player.pers["tagsMegaBanked"])) {
            player.pers["tagsMegaBanked"] = player.pers["tagsMegaBanked"] + level.megabanklimit;
          }
        }
      } else {
        if(zone.scriptable getscriptablehaspart(#"hash_ccaf8f4d45262b4c") && zone.scriptable getscriptableparthasstate(#"hash_ccaf8f4d45262b4c", #"bank")) {
          zone.scriptable setscriptablepartstate(#"hash_ccaf8f4d45262b4c", #"bank");
        } else {
          player namespace_26d230c726563961::function_1ef72f46669e3816(#"hash_dc1770ba71578c8c", player);
        }

        player thread points::doscoreevent(#"tag_score");
      }

      scoreamount(player, var_12073fffe0d3b34f, zone);

      if(isDefined(level.var_feb5ffcd580afd63)) {
        player[[level.var_feb5ffcd580afd63]]();
      }
    } else {
      player.isscoring = 0;
      namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(zone.objectiveid, hashcat(#"hash_dd9edd81e1532638", zone.objectivekey));
      break;
    }

    wait level.banktime;
  }
}

function scoreamount(player, numtags, zone) {
  function_55b02c72f44d28d7(player, numtags);
  gamescore::giveteamscoreforobjective(player.team, numtags, 0);

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
    if(isDefined(player.leaderboarddata["confirmed"])) {
      player.leaderboarddata["confirmed"] = player.leaderboarddata["confirmed"] + numtags;
    }

    if(isDefined(level.leaderboardfunc["confirmed"])) {
      [[level.leaderboardfunc["confirmed"]]](player, numtags);
    }

    assert(isint(numtags) || isfloat(numtags), "<dev string:x24>");

    if(isDefined(player.pers["confirmed"])) {
      player.pers["confirmed"] = player.pers["confirmed"] + numtags;
    }
  }

  player persistence::statsetchild("round", "confirmed", player.pers["confirmed"]);
  player stats::setextrascore0(player.pers["confirmed"], "confirmed");

  if(level.bankdisable) {
    zone.tagsdeposited += numtags;

    if(zone.tagsdeposited >= level.bankdisabletags) {
      function_21673d2ecd2b87c3(zone);
      zone.scriptable setscriptablepartstate(#"flag", #"off");
      zone.scriptable setscriptablepartstate(#"pulse", #"off");

      if(zone.objectivekey) {
        foreach(entry in level.teamnamelist) {
          dialog::statusdialog(hashcat(#"hash_78a687b1b9d1318b", zone.objectivekey), entry);
        }
      }

      if(level.bankdisabletime == 0) {
        return;
      }

      zone thread waitthenenablezone();
    }
  }
}

function waitthenenablezone() {
  level endon(#"game_ended");
  wait level.bankdisabletime;
  function_5c72b68116b4a324(self);

  if(self.objectivekey) {
    foreach(entry in level.teamnamelist) {
      dialog::statusdialog(hashcat(#"hash_ce9b41d1984d3ac6", self.objectivekey), entry);
    }
  }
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

function function_532ea54f8f712494(slabel, vorigin) {
  grind_locations = getEntArray("grind_location", #targetname);
  assert(isDefined(slabel) && (slabel == "<dev string:x4a>" || slabel == "<dev string:x4c>"), "<dev string:x4e>");

  foreach(obj in grind_locations) {
    if(obj.script_label == slabel) {
      obj.origin = vorigin;
    }
  }
}

function function_8366280ce767d087() {
  self endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_ec6d489d470bc2ad") != 0) {
      foreach(player in level.players) {
        if(player.team == "<dev string:x7d>") {
          function_21c214e074a178ac(player, getdvarint(@ "hash_ec6d489d470bc2ad"));
        }
      }

      break;
    } else if(getdvarint(@ "hash_6f6849bde2dd82a2") != 0) {
      foreach(player in level.players) {
        if(player.team == "<dev string:x84>") {
          function_21c214e074a178ac(player, getdvarint(@ "hash_6f6849bde2dd82a2"));
        }
      }

      break;
    }

    wait 1;
  }

  setdevdvar(@ "hash_ec6d489d470bc2ad", 0);
  setdevdvar(@ "hash_6f6849bde2dd82a2", 0);
  thread function_8366280ce767d087();
}

function function_874c9c65c735a78a() {
  self endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_46a6b424af6acbc2") != 0) {
      gamescore::giveteamscoreforobjective("<dev string:x7d>", getdvarint(@ "hash_46a6b424af6acbc2"), 0);
      break;
    } else if(getdvarint(@ "hash_86e14326e43c0115") != 0) {
      gamescore::giveteamscoreforobjective("<dev string:x84>", getdvarint(@ "hash_86e14326e43c0115"), 0);
      break;
    }

    wait 1;
  }

  setdevdvar(@ "hash_46a6b424af6acbc2", 0);
  setdevdvar(@ "hash_86e14326e43c0115", 0);
  thread function_874c9c65c735a78a();
}

function private function_616ab6b4ec977c84(params) {
  if(isDefined(params.collectible)) {
    if(isDefined(params.collectible.scriptable) && params.collectible.scriptable getscriptablehaspart(#"sounds") && params.collectible.scriptable getscriptableparthasstate(#"sounds", #"hash_c7465d848edc66d")) {
      params.collectible.scriptable setscriptablepartstate(#"sounds", #"hash_c7465d848edc66d");
    }

    if(isDefined(params.player) && params.collectible.var_4960a4c369635c01 > 0) {
      function_21c214e074a178ac(params.player, params.collectible.var_4960a4c369635c01);
    }
  }
}

function private function_6402fe41e96c7cad(params) {
  if(isDefined(params.collectible)) {
    if(isDefined(params.collectible.scriptable) && params.collectible.scriptable getscriptablehaspart(#"sounds") && params.collectible.scriptable getscriptableparthasstate(#"sounds", #"hash_c7465d848edc66d")) {
      params.collectible.scriptable setscriptablepartstate(#"sounds", #"hash_c7465d848edc66d");
    }

    if(isDefined(params.player) && params.collectible.var_4960a4c369635c01 > 0) {
      function_21c214e074a178ac(params.player, params.collectible.var_4960a4c369635c01);
    }
  }
}

function private function_ea0c2104ac949e8e(params) {
  if(isDefined(params.collectible) && isDefined(params.collectible.scriptable) && params.collectible.scriptable getscriptablehaspart(#"sounds") && params.collectible.scriptable getscriptableparthasstate(#"sounds", #"hash_9e9c3e428596cc0d")) {
    params.collectible.scriptable setscriptablepartstate(#"sounds", #"hash_9e9c3e428596cc0d");
  }
}

function private function_fd09ce0b3128742f() {
  if(isDefined(level.var_532ea54f8f712494)) {
    [[level.var_532ea54f8f712494]]();
  }

  var_c0b8324094e2898b = getEntArray("grind_location", #targetname);
  triggers = [];

  for(index = 0; index < var_c0b8324094e2898b.size; index++) {
    triggers[triggers.size] = var_c0b8324094e2898b[index];
  }

  utility::flag_wait("scriptables_ready");

  foreach(trigger in triggers) {
    trigger.objectivekey = trigger.script_label;
    zone = {};
    zone.trigger = trigger;
    zone.objectivekey = trigger.objectivekey;
    zone.origin = trigger.origin;
    zone.angles = trigger.angles;
    zone.var_5eed089f6a03218e = "neutral";
    zone.playersusing = [];
    zone.teamsusing = [];
    zone.tagsdeposited = 0;
    function_739a47b02c9061c4(zone);
    function_c9c822810bd2eee8(zone);
    trigger::makeenterexittrigger(zone.trigger, &function_586eed6f7f023bdf, &function_c8668d6d025acadb);
    trigger.zone = zone;
  }

  utility::flag_set("zones_ready");
}

function private function_739a47b02c9061c4(zone) {
  if(isDefined(zone.objectiveid)) {
    assert(!isDefined(zone.objectiveid), "<dev string:x89>" + zone.objectiveid + "<dev string:x97>" + zone.trigger.objectivekey + "<dev string:xa2>");
  }

  zone.objectiveid = objidpoolmanager::requestobjectiveid();
  objidpoolmanager::objective_playermask_showtoall(zone.objectiveid);
  objidpoolmanager::update_objective_ownerteam(zone.objectiveid, "neutral");
  objidpoolmanager::update_objective_position(zone.objectiveid, zone.origin);
  objidpoolmanager::update_objective_state(zone.objectiveid, "current");
  objidpoolmanager::objective_set_play_intro(zone.objectiveid, 0);
  objidpoolmanager::objective_set_play_outro(zone.objectiveid, 0);
}

function private function_c9c822810bd2eee8(zone) {
  assert(isDefined(zone));
  objidpoolmanager::objective_playermask_showtoall(zone.objectiveid);
  objidpoolmanager::update_objective_ownerteam(zone.objectiveid, zone.var_5eed089f6a03218e);
  objidpoolmanager::update_objective_position(zone.objectiveid, zone.origin);
  objidpoolmanager::update_objective_state(zone.objectiveid, "current");
  zone.tagsdeposited = 0;
  zone.var_688fc67bf82aca67 = common::function_56a8ade31b953482(#"grind_flag_scriptable");
  assert(isDefined(zone.var_688fc67bf82aca67), #"hash_f7e35926afd4a778");
  zone.scriptable = function_9c6a197257af453f(zone);
  zone thread runzonethink();
  function_189e3abd34812de5(zone);
}

function private function_9c6a197257af453f(zone) {
  tracestart = zone.origin + (0, 0, 32);
  traceend = zone.origin + (0, 0, -32);
  contentoverride = trace::create_contents(1, 1, 1, 1, 0, 1, 1);
  ignoreents = [];
  trace = trace::ray_trace(tracestart, traceend, ignoreents, contentoverride);
  upangles = vectortoangles(trace["normal"]);
  baseeffectforward = anglesToForward(upangles);
  scriptable = spawn("script_model", zone.origin);
  scriptable setModel(zone.var_688fc67bf82aca67);
  scriptable.angles = generateaxisanglesfromforwardvector(baseeffectforward, scriptable.angles);
  return scriptable;
}

function private function_189e3abd34812de5(zone) {
  if(zone.disabled) {
    return;
  }

  zone.var_5eed089f6a03218e = "neutral";
  objidpoolmanager::update_objective_sethot(zone.objectiveid, 0);
  objidpoolmanager::update_objective_ownerteam(zone.objectiveid, "neutral");
  namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(zone.objectiveid, hashcat(#"hash_dd9edd81e1532638", zone.objectivekey));
  zone.scriptable setscriptablepartstate(#"flag", #"idle");
  zone.scriptable setscriptablepartstate(#"pulse", #"off");
}

function private function_21673d2ecd2b87c3(zone) {
  if(!zone.disabled) {
    foreach(player in zone.playersusing) {
      player.isscoring = 0;
    }

    zone.disabled = 1;
    zone.tagsdeposited = 0;
    zone.disabled = 1;
    zone.playersusing = [];
    zone.teamsusing = [];
    objidpoolmanager::function_47538e88c008b84b(zone.objectiveid);
  }
}

function private function_5c72b68116b4a324(zone) {
  if(zone.disabled) {
    zone.disabled = 0;
    zone.scriptable setscriptablepartstate(#"flag", #"idle");
    zone.scriptable setscriptablepartstate(#"pulse", #"off");
    objidpoolmanager::objective_playermask_showtoall(zone.objectiveid);
    objidpoolmanager::update_objective_ownerteam(zone.objectiveid, "neutral");
    objidpoolmanager::update_objective_position(zone.objectiveid, zone.origin);
    objidpoolmanager::update_objective_state(zone.objectiveid, "current");
    objidpoolmanager::objective_set_play_intro(zone.objectiveid, 0);
    objidpoolmanager::objective_set_play_outro(zone.objectiveid, 0);
  }
}

function private function_7b5211eff16aa52(zone) {
  if(zone.disabled) {
    return;
  }

  zone.var_5eed089f6a03218e = zone.teamsusing[0];
  zone.scriptable setscriptablepartstate(#"flag", zone.var_5eed089f6a03218e);
  objidpoolmanager::objective_playermask_showtoall(zone.objectiveid);
  objidpoolmanager::update_objective_ownerteam(zone.objectiveid, zone.var_5eed089f6a03218e);
  objidpoolmanager::update_objective_position(zone.objectiveid, zone.origin);
  objidpoolmanager::update_objective_state(zone.objectiveid, "current");
}

function private on_player_disconnect(params) {
  if(self.var_d68da625867dc17f) {
    self.var_d68da625867dc17f.playersusing = arrayremove(self.var_d68da625867dc17f.playersusing, self);
    function_279df20960825516(self.var_d68da625867dc17f, self);
    self.var_d68da625867dc17f = undefined;
  }
}

function private function_586eed6f7f023bdf(var_acecc31ca5938ed0, trigger) {
  zone = trigger.zone;

  if(zone.disabled) {
    return;
  }

  zone.playersusing = arraycombineunique(zone.playersusing, [var_acecc31ca5938ed0]);
  var_acecc31ca5938ed0.var_d68da625867dc17f = zone;

  foreach(playerusing in zone.playersusing) {
    zone.teamsusing = arraycombineunique(zone.teamsusing, [playerusing.team]);
  }

  function_279df20960825516(zone, var_acecc31ca5938ed0);
}

function private function_c8668d6d025acadb(var_29937db97195bb2a, trigger) {
  zone = trigger.zone;

  if(zone.disabled) {
    return;
  }

  var_29937db97195bb2a.var_d68da625867dc17f = undefined;
  zone.playersusing = arrayremove(zone.playersusing, var_29937db97195bb2a);
  function_279df20960825516(zone, var_29937db97195bb2a);

  if(var_29937db97195bb2a.isscoring) {
    var_29937db97195bb2a.isscoring = 0;
  }

  var_29937db97195bb2a notify(#"hash_5c6f3a5ac1bcea78");
}

function private function_279df20960825516(zone, player) {
  if(zone.disabled) {
    return;
  }

  zone.teamsusing = [];

  foreach(playerusing in zone.playersusing) {
    zone.teamsusing = arraycombineunique(zone.teamsusing, [playerusing.team]);
  }

  if(zone.teamsusing.size == 0) {
    function_189e3abd34812de5(zone);
    return;
  }

  if(zone.teamsusing.size == 1) {
    if(zone.var_5eed089f6a03218e == "none") {
      function_5918bd8a7cbd25ba(zone);
    }

    function_7b5211eff16aa52(zone);
    return;
  }

  if(zone.teamsusing.size > 1 && zone.var_5eed089f6a03218e != "none") {
    function_46b4861b8536d187(zone);
  }
}

function private function_9c6fc326fd0424a5(params) {
  zone = params.zone;

  if(zone.disabled) {
    return;
  }

  function_189e3abd34812de5(zone);
  level notify(#"hash_1618a86e5ba0790b");
  dlog_recordevent("dlog_event_mp_objective_ownership_changed", ["key", zone.objectivekey, "team", "neutral", "match_time_ms", matchdata::function_47550968a937b67e(gettime())]);
}

function private function_46b4861b8536d187(zone) {
  level notify(#"zone_contested");

  foreach(playerusing in zone.playersusing) {
    if(playerusing.isscoring) {
      playerusing.isscoring = 0;
    }
  }

  zone.var_5eed089f6a03218e = "none";
  objidpoolmanager::update_objective_sethot(zone.objectiveid, 1);
  namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(zone.objectiveid, hashcat(#"hash_6f2e47764875bb73", zone.objectivekey));
  zone.scriptable setscriptablepartstate(#"flag", #"contested");
}

function private function_5918bd8a7cbd25ba(zone) {
  if(zone.disabled) {
    return;
  }

  objidpoolmanager::update_objective_sethot(zone.objectiveid, 0);
  namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(zone.objectiveid, hashcat(#"hash_dd9edd81e1532638", zone.objectivekey));
}

function private function_21c214e074a178ac(player, var_b6748b0fbdc778a9) {
  if(isDefined(player.var_4960a4c369635c01)) {
    player.var_4960a4c369635c01 += var_b6748b0fbdc778a9;
    player setclientomnvar("ui_grind_tags", player.var_4960a4c369635c01, 1);
  }
}

function private function_55b02c72f44d28d7(player, var_9f054d60a79f1056) {
  if(player.var_4960a4c369635c01 > 0) {
    player.var_4960a4c369635c01 -= var_9f054d60a79f1056;
    player setclientomnvar("ui_grind_tags", player.var_4960a4c369635c01, 1);
  }
}

function private function_6fb6ab62baa79c56(player) {
  if(isDefined(player.var_4960a4c369635c01)) {
    return player.var_4960a4c369635c01;
  }
}

function private function_75af7a73cb6c81de(player) {
  if(isDefined(self.var_4960a4c369635c01)) {
    self setclientomnvar("ui_grind_tags", self.var_4960a4c369635c01);
  }
}