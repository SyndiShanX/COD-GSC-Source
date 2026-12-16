/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\sd.gsc
***************************************/

#using script_11083f13727030d8;
#using script_194f8050b4a6d3a1;
#using script_26f5997b01261edd;
#using script_2bf5529af94c9a0;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using script_3af635ec59e4f533;
#using script_3c8ea7f78632414c;
#using script_49ad4836e54c2e6b;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_5acfd9b1af0b41bc;
#using script_5b21ba28a2525703;
#using script_5b78ae7272e25970;
#using script_5c71abbf7c9f54bc;
#using scripts\common\callback_sequence;
#using scripts\common\callbacks;
#using scripts\common\game_utility;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\class;
#using scripts\mp\codcaster_utils;
#using scripts\mp\codcasterclientmatchdata;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\common;
#using scripts\mp\gametypes\obj_bombzone;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\matchdata;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\persistence;
#using scripts\mp\playerlogic;
#using scripts\mp\potg_events;
#using scripts\mp\rank;
#using scripts\mp\spawnlogic;
#using scripts\mp\spectating;

#namespace sd;

function main() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  globallogic::init();
  globallogic::setupcallbacks();
  level.initializematchrules = &initializematchrules;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  updategametypedvars();

  if(isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    var_4c48624d45a282c1 = {
      #manual_drop: 1, #var_7f4958ce4e4277c3: #"hash_bb332da19f9944df", #var_ff4d17b64b5b06ae: 1, #var_333d3689d793bcc7: 0, #var_6d80c124ced63cd5: 0, #var_c68e9f43ed9cc918: #"hash_a1360b18943e920", #var_d7c90dc73c1dcba8: (0, 0, 0), #objective_icon_offset: (0, 0, 0), #angles: (0, 0, 0), #origin: (0, 0, 0)
    };
    var_4c48624d45a282c1.var_c68e9f43ed9cc918 = #"hash_7118f9343873352b";
    var_a483957c8034a05e = {
      #manual_drop: 1, #var_7f4958ce4e4277c3: #"hash_bb332da19f9944df", #var_ff4d17b64b5b06ae: 1, #var_333d3689d793bcc7: 0, #var_6d80c124ced63cd5: 0, #var_c68e9f43ed9cc918: #"hash_a1360b18943e920", #var_d7c90dc73c1dcba8: (0, 0, 0), #objective_icon_offset: (0, 0, 0), #angles: (0, 0, 0), #origin: (0, 0, 0)
    };
    var_a483957c8034a05e.var_c68e9f43ed9cc918 = #"hash_7118f9343873352b";
    var_a483957c8034a05e.var_6d80c124ced63cd5 = level.planttime;
    var_fae6ecd28361c880 = {
      #manual_drop: 1, #var_7f4958ce4e4277c3: #"hash_bb332da19f9944df", #var_ff4d17b64b5b06ae: 1, #var_333d3689d793bcc7: 0, #var_6d80c124ced63cd5: 0, #var_c68e9f43ed9cc918: #"hash_a1360b18943e920", #var_d7c90dc73c1dcba8: (0, 0, 0), #objective_icon_offset: (0, 0, 0), #angles: (0, 0, 0), #origin: (0, 0, 0)
    };
    var_fae6ecd28361c880.var_c68e9f43ed9cc918 = #"hash_ce911e3bbe99421f";
    var_fae6ecd28361c880.var_6d80c124ced63cd5 = level.defusetime;

    if(!level.multibomb) {
      gameobjects_common::function_22117b1fd559026f(#"sdbomb", var_4c48624d45a282c1, &function_57fa74559eb4820d);
    }

    gameobjects_common::function_22117b1fd559026f(#"hash_14b00e83a5b108de", var_a483957c8034a05e, &function_2284a3946b80b6a5);
    gameobjects_common::function_22117b1fd559026f(#"hash_6a4c167b5894a800", var_fae6ecd28361c880, &function_6230b6aba2d3268b);
  } else {
    var_958812bec5c7f6ab = [];
    var_958812bec5c7f6ab[var_958812bec5c7f6ab.size] = game_utility_mp::getbasegametype();
    var_958812bec5c7f6ab[var_958812bec5c7f6ab.size] = "bombzone";
    var_958812bec5c7f6ab[var_958812bec5c7f6ab.size] = "bombzone_defusing";
    var_958812bec5c7f6ab[var_958812bec5c7f6ab.size] = "bombzone_planting";
    var_958812bec5c7f6ab[var_958812bec5c7f6ab.size] = "blocker";
    game_utility_mp::function_7191a52d5619ccd5(var_958812bec5c7f6ab);
  }

  callback::add(#"player_spawned", &onspawnplayer);
  callback::add(#"player_death", &onplayerkilled);
  callback::add(#"hash_244314ef9125e636", &function_a1cc25aa44ac1669);
  callback::add(#"hash_89e109eb26a160ed", &function_f3a8689e0f98f3d7);
  callback::add(#"hash_2a6553431436974f", &function_4c9dd25d05697cad);
  level.objectivebased = 1;
  level.teambased = 1;
  level.nobuddyspawns = 1;
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &getspawnpoint;
  level.ondeadevent = &ondeadevent;
  level.ononeleftevent = &ononeleftevent;
  level.ontimelimit = &ontimelimit;
  level.onnormaldeath = &onnormaldeath;
  level.gamemodemaydropweapon = &game_utility_mp::isplayeroutsideofanybombsite;
  level.onobjectivecomplete = &onbombexploded;
  level.resetuiomnvargamemode = &obj_bombzone::resetuiomnvargamemode;
  level.onmaprestart = &onmaprestart;
  level.var_59abd25eeb5b2fed = &function_18b964d931602c7a;
  level.var_40cd999d911308e0 = &game_utility_mp::function_587ce2553bfdb756;
  level.var_e16ef107a3dd572b = &game_utility_mp::function_50204bc2d6eb5ee9;
  level.allowlatecomers = 0;
  level.bombsplanted = 0;
  level.aplanted = 0;
  level.bplanted = 0;
  level.var_37ebabb642fb225d = 0;
  setomnvar("ui_bomb_timer_endtime_a", 0);
  setomnvar("ui_bomb_timer_endtime_b", 0);
  setomnvar("ui_bomb_timer_endtime_c", 0);
  setomnvar("ui_bomb_planted_a", 0);
  setomnvar("ui_bomb_planted_b", 0);
  setomnvar("ui_bomb_planted_c", 0);
  setomnvar("ui_bomb_interacting", 0);
  setomnvar("ui_num_dom_flags", 2);
  level.nosuspensemusic = 1;

  if(level.gametypebundle.var_cf3caeb3605d04c2) {
    level.var_68d6dd209dfdc9 = 1;
  }

  if(level.gametypebundle.var_168a55016b5f79b6) {
    level.var_e81cb6d160fcc7a3 = 1;
  }

  setdevdvarifuninitialized(@ "hash_3f3a15fb7e7c9b0", 0);
  level thread obj_bombzone::function_cbff563b60d3e7cf();
  level thread obj_bombzone::function_b82862df868dcf76();
}

function private initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  setdynamicdvar(dvars::function_1165fde71640a2d1("bombTimer"), getmatchrulesdata("bombData", "bombTimer"));
  setdynamicdvar(dvars::function_1165fde71640a2d1("plantTime"), getmatchrulesdata("bombData", "plantTime"));
  setdynamicdvar(dvars::function_1165fde71640a2d1("defuseTime"), getmatchrulesdata("bombData", "defuseTime"));
  setdynamicdvar(dvars::function_1165fde71640a2d1("multiBomb"), getmatchrulesdata("bombData", "multiBomb"));
  setdynamicdvar(dvars::function_1165fde71640a2d1("silentPlant"), getmatchrulesdata("bombData", "silentPlant"));
  setdynamicdvar(dvars::function_1165fde71640a2d1("resetProgress"), getmatchrulesdata("bombData", "resetProgress"));
  setdynamicdvar(dvars::function_1165fde71640a2d1("defendersCanSeeDroppedBomb"), getmatchrulesdata("bombData", "defendersCanSeeDroppedBomb"));
  setdynamicdvar(dvars::function_1165fde71640a2d1("defendersCanSeePlantedBomb"), getmatchrulesdata("bombData", "defendersCanSeePlantedBomb"));
  setdynamicdvar(dvars::function_1165fde71640a2d1("assignBombZoneChevrons"), getmatchrulesdata("bombData", "assignBombZoneChevrons"));
  setdynamicdvar(dvars::function_1165fde71640a2d1("manualDropEnabled"), getmatchrulesdata("carryData", "manualDropEnabled"));
  setdynamicdvar(@ "scr_sd_promode", 0);
}

function private waittooverridegraceperiod() {
  if(game_utility_mp::isteamreviveenabled() || game_utility_mp::islaststandenabled()) {
    game["dialog"]["gametype"] = "gametype_sandrescue";
  }

  flags::gameflagwait("prematch_done");
  level.overrideingraceperiod = 1;
}

function private onstartgametype() {
  setomnvar("ui_victory_condition_completed", 0);
  var_110f46860f2c391c = getdvarint(@ "hash_7dfc9d99d9c1ff2f", 0);

  if(var_110f46860f2c391c && game["gameStateRestore"].enabled) {
    level.roundlimit = getmatchrulesdata("commonOption", "roundLimit");

    if(game["roundsPlayed"] >= level.roundlimit - 1) {
      defending_team = game["defenders"];
      attacking_team = game["attackers"];

      if(!isDefined(game["match_kills"])) {
        game["match_kills"][defending_team] = 0;
        game["match_kills"][attacking_team] = 0;
      }

      if(!isDefined(game["match_deaths"])) {
        game["match_deaths"][defending_team] = 0;
        game["match_deaths"][attacking_team] = 0;
      }

      aheadteam = "allies";

      if(game["match_kills"][defending_team] == game["match_kills"][attacking_team]) {
        if(game["match_deaths"][defending_team] == game["match_deaths"][attacking_team]) {
          randomidx = randomint(level.teamnamelist.size);
          aheadteam = level.teamnamelist[randomidx];
        } else if(game["match_deaths"][defending_team] > game["match_deaths"][attacking_team]) {
          aheadteam = defending_team;
        } else {
          aheadteam = attacking_team;
        }
      } else if(game["match_kills"][defending_team] > game["match_kills"][attacking_team]) {
        aheadteam = defending_team;
      } else {
        aheadteam = attacking_team;
      }

      if(aheadteam != game["defenders"]) {
        game["switchedsides"] = 1;
        level.switchedsides = 1;
      } else {
        level.switchedsides = undefined;
      }
    }
  }

  if(!isDefined(game["switchedsides"])) {
    game["switchedsides"] = 0;
  }

  if(game["switchedsides"]) {
    oldattackers = game["attackers"];
    olddefenders = game["defenders"];
    game["attackers"] = olddefenders;
    game["defenders"] = oldattackers;

    if(utility::issharedfuncdefined(#"hash_e8cc48aecfa87408", #"hash_b776eca92041054b")) {
      utility::callsharedfunc(#"hash_e8cc48aecfa87408", #"hash_b776eca92041054b");
    }
  }

  level.var_7b282ffc18c488c[game["attackers"]] = 0;
  level.var_7b282ffc18c488c[game["defenders"]] = 0;
  setclientnamemode("manual_change");
  level._effect["bomb_explosion"] = loadfxasset(level.gametypebundle.var_302226c389c82a9a ?? "vfx_iw9_dmz_bombsite_explo");
  level._effect["vehicle_explosion"] = loadfxasset("vfx_core_explo_small_vehicle_new");
  level._effect["building_explosion"] = loadfxasset("vfx_iw7_requests_mp_debug_warning");
  game_utility_mp::setobjectivetext(game["attackers"], &"objectives/sd_attacker");
  game_utility_mp::setobjectivetext(game["defenders"], &"objectives/sd_defender");

  if(level.splitscreen) {
    game_utility_mp::setobjectivescoretext(game["attackers"], &"objectives/sd_attacker");
    game_utility_mp::setobjectivescoretext(game["defenders"], &"objectives/sd_defender");
  } else {
    game_utility_mp::setobjectivescoretext(game["attackers"], &"objectives/sd_attacker_score");
    game_utility_mp::setobjectivescoretext(game["defenders"], &"objectives/sd_defender_score");
  }

  game_utility_mp::setobjectivehinttext(game["attackers"], &"objectives/sd_attacker_hint");
  game_utility_mp::setobjectivehinttext(game["defenders"], &"objectives/sd_defender_hint");
  initspawns();
  thread waittooverridegraceperiod();
  setspecialloadout();
  setomnvar("ui_allies_no_respawn", 0);
  setomnvar("ui_axis_no_respawn", 0);

  if(isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    if(istrue(level.var_93538358e814c907.var_5f329cd264226f08)) {
      utility::flag_wait("cs_gameobjects_constructed");
    } else {
      utility::flag_wait("gameobject_system_post_init");
      function_bf70e8e73e6ea0dc();
      waitframe();
    }

    var_206347b2adc2d853 = common::function_56a8ade31b953482(#"bomb_plant_weapon");
    var_4db6e99ad1108bec = common::function_56a8ade31b953482(#"bomb_defuse_weapon");
    var_7416e4ffc2477cd4 = common::function_56a8ade31b953482(#"bombzone_scriptable");

    foreach(var_5981e7abde200970 in level.var_a5888fa23974f461) {
      var_e5e9b2d488ed113 = var_5981e7abde200970.planting;
      var_8bb4439dc05d7221 = var_5981e7abde200970.defusing;
      var_57e217cafb730cb = gameobjects_common::get_origin(var_e5e9b2d488ed113);
      var_445bed1a80eddd45 = gameobjects_common::function_63e25df7cfbb206f(var_e5e9b2d488ed113);
      var_3ae7570d9945da4d = utility::drop_to_ground(var_57e217cafb730cb, 64, -1024);
      var_e5e9b2d488ed113.scriptable = spawnscriptable(var_7416e4ffc2477cd4, var_3ae7570d9945da4d, var_445bed1a80eddd45);

      assert(var_e5e9b2d488ed113.scriptable getscriptablehaspart(#"explosion"), "<dev string:x24>");
      assert(var_e5e9b2d488ed113.scriptable getscriptableparthasstate(#"explosion", #"trigger"), "<dev string:x53>");

      var_8bb4439dc05d7221.objective_id = var_e5e9b2d488ed113.objective_id;
      var_8bb4439dc05d7221.scriptable = var_e5e9b2d488ed113.scriptable;
      bombzone::function_87ff330373b6e363(var_e5e9b2d488ed113, var_8bb4439dc05d7221, level.sdbomb, var_206347b2adc2d853, var_4db6e99ad1108bec);
    }

    level.var_a5888fa23974f461 = undefined;
    callback::add(#"hash_4b88ae7136a85bfd", &function_aede47b9dece20e3);
    callback::add(#"hash_e19a9f3d97f3e18f", &function_101eb67fb903f1d9);
    callback::add(#"hash_3a1fe5e4df493585", &function_91f1e618dfbc00ef);
    return;
  }

  thread bombs();
}

function private initspawns() {
  spawnlogic::function_6dbabb72223a4bca();
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::function_3a25709674572ad6(#"start", #"primary_attackers", spawnkey, spawnlogic::function_61ba521db28762a7(), game["attackers"]);
    spawnlogic::function_3a25709674572ad6(#"start", #"primary_defenders", spawnkey, spawnlogic::function_3a5e3efa19e5df47(), game["defenders"]);
  } else if(level.var_39c50be9fa888ea8) {} else {
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_attackers", "mp_sd_spawn_attacker", game["attackers"], 1);
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_defenders", "mp_sd_spawn_defender", game["defenders"], 1);
  }

  spawnlogic::finalizemap();
}

function private getspawnpoint() {
  spawnlogic::setactivespawnlogic(#"start");
  return spawnlogic::getspawnpoint(self, self.pers["team"], #"start", undefined);
}

function private onspawnplayer(spawndata) {
  hud_message::function_ef4318a0090caa0f(#"hide_match_hint");

  if(namespace_e4660467b9c59405::isgameparticipant(self)) {
    self.isplanting = 0;
    self.isdefusing = 0;
    self.isbombcarrier = 0;
    self.laststanding = 0;
  }

  self setclientomnvar("ui_hud_carried_item_index", 0);

  if(level.multibomb && self.pers["team"] == game["attackers"]) {
    self setclientomnvar("ui_hud_carried_item_count", 1);
    self setclientomnvar("ui_carrying_bomb", 1);
  } else {
    self setclientomnvar("ui_hud_carried_item_count", 0);
    self setclientomnvar("ui_carrying_bomb", 0);

    if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
      foreach(bombzone in level.objectives) {
        bombzone.trigger disableplayeruse(self);
      }
    }
  }

  stats::setextrascore0(self.pers["plants"] ?? 0, "plants");
  stats::setextrascore1(self.pers["defuses"] ?? 0, "defuses");
  stats::setextrascore2(self.pers["extrascore2"] ?? 0, "objectivekills");

  if(utility::issharedfuncdefined(#"hash_e8cc48aecfa87408", #"hash_c8be764db647145")) {
    utility::callsharedfunc(#"hash_e8cc48aecfa87408", #"hash_c8be764db647145");
  }

  level notify(#"spawned_player");

  if(!isDefined(level.var_7b282ffc18c488c[self.team])) {
    level.var_7b282ffc18c488c[self.team] = 0;
  }

  level.var_7b282ffc18c488c[self.team] += 1;
  thread updatematchstatushintonspawn();
}

function private onplayerkilled(deathdata) {
  attacker = deathdata.attacker;
  self setclientomnvar("ui_hud_carried_item_count", 0);
  self setclientomnvar("ui_carrying_bomb", 0);

  if(!isDefined(level.generalkillcount)) {
    codcasterclientmatchdata::function_8ecc753b54a5740f(7, 1);
    level.generalkillcount = 0;
  }

  if(isDefined(attacker.team) && attacker.team != self.team) {
    if(level.generalkillcount == 0) {
      attacker codcasterclientmatchdata::function_8ecc753b54a5740f(4, 1);
    }

    level.generalkillcount += 1;
    function_76669980c7140d84(attacker.team, 1);
  }

  foreach(bombzone in level.objectives) {
    if(isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
      var_3585c67984f0d918 = gameobjects_common::function_8a27a916a385b65c(bombzone, attacker);
      var_9b43c11c6592a807 = gameobjects_common::function_8a27a916a385b65c(bombzone, self);
    }

    if(!isDefined(var_3585c67984f0d918)) {
      var_3585c67984f0d918 = attacker istouching(bombzone.trigger);
    }

    if(!isDefined(var_9b43c11c6592a807)) {
      var_9b43c11c6592a807 = self istouching(bombzone.trigger);
    }

    if(var_3585c67984f0d918 || var_9b43c11c6592a807) {
      attacker stats::setextrascore2(attacker.pers["extrascore2"] + 1);
      break;
    }
  }

  thread checkallowspectating();
}

function private checkallowspectating() {
  waitframe();
  update = 0;

  if(!teams::getteamdata(game["attackers"], "aliveCount")) {
    level.spectateoverride[game["attackers"]].allowenemyspectate = 1;
    update = 1;
  }

  if(!teams::getteamdata(game["defenders"], "aliveCount")) {
    level.spectateoverride[game["defenders"]].allowenemyspectate = 1;
    update = 1;
  }

  if(update) {
    spectating::updatespectatesettings();
  }
}

function private endgame(winningteam, endreasontext) {
  setomnvarforallclients("ui_objective_pinned_text_param", 0);
  setomnvar("ui_bomb_interacting", 0);
  losingteam = winningteam == game["attackers"] ? game["defenders"] : game["attackers"];

  if(utility::issharedfuncdefined(#"hash_e8cc48aecfa87408", #"hash_1915d23d5da44ae9")) {
    utility::callsharedfunc(#"hash_e8cc48aecfa87408", #"hash_1915d23d5da44ae9", winningteam, losingteam);
  }

  level thread events::function_8a990b3daa34d46a(winningteam, losingteam);
  thread gamelogic_mp::endgame(winningteam, endreasontext);
  matchtimems = matchdata::function_47550968a937b67e(gettime());

  if(isDefined(level.sdbomb.carrier)) {
    level.sdbomb.carrier dlog_recordplayerevent("dlog_event_mp_objective_link_player", ["key", "bomb", "is_linked", 0, "match_time_ms", matchtimems]);
  }

  if(!level.bombplanted) {
    dlog_recordevent("dlog_event_mp_objective_status", ["key", "bomb", "match_time_ms", matchtimems, "is_active", 0]);
  }

  foreach(bombzone in level.objectives) {
    dlog_recordevent("dlog_event_mp_objective_status", ["key", bombzone.objectivekey, "match_time_ms", matchtimems, "is_active", 0]);
  }

  if(flags::gameflagexists("bombZones_ready")) {
    flags::gameflagclear("bombZones_ready");
  }
}

function private interruptbombplanting() {
  foreach(player in level.players) {
    if(player.isplanting && isDefined(player.lastnonuseweapon)) {
      player inventory_utility::_switchtoweaponimmediate(player.lastnonuseweapon);
      break;
    }
  }
}

function private ondeadevent(team) {
  interruptbombplanting();

  if(level.bombexploded > 0 || level.bombdefused) {
    return;
  }

  if(team == "all") {
    if(level.bombplanted) {
      endgame(game["attackers"], game["end_reason"]["mp_faction_eliminated"]);
    } else {
      endgame(game["defenders"], game["end_reason"]["mp_faction_eliminated"]);
    }
  } else if(team == game["attackers"]) {
    if(level.bombplanted) {
      dialog::statusdialog("defend_enemydead_bomb", game["defenders"], "status");
      return;
    } else {
      dialog::statusdialog("defend_enemydead_nobomb", game["defenders"], "status");
    }

    level thread endgame(game["defenders"], game["end_reason"]["mp_faction_eliminated"]);
  } else if(team == game["defenders"]) {
    dialog::statusdialog("planting_enemy_dead", game["attackers"], "status");
    level thread endgame(game["attackers"], game["end_reason"]["mp_faction_eliminated"]);
    level.var_f49b7901d4911e49 = 1;
  }

  if(isDefined(self.attacker) && self != self.attacker) {
    var_48a2d9ab992de11e = 1;
    attackerteam = self.attacker.team;

    if(team == "all") {
      if(level.bombplanted) {
        if(attackerteam == game["defenders"]) {
          var_48a2d9ab992de11e = 0;
        }
      } else if(attackerteam == game["attackers"]) {
        var_48a2d9ab992de11e = 0;
      }
    }

    if(var_48a2d9ab992de11e) {
      self.attacker thread points::doscoreevent(#"hash_e35b1029889d836c");
    }
  }
}

function private ononeleftevent(team) {
  if(level.bombexploded > 0 || level.bombdefused) {
    return;
  }

  lastplayer = game_utility_mp::getlastlivingplayer(team);

  if(lastplayer) {
    lastplayer.laststanding = 1;
    lastplayer thread givelastonteamwarning();
  }
}

function private function_a1cc25aa44ac1669(deathdata) {
  attacker = deathdata.attacker;
  victim = deathdata.victim;
  killid = deathdata.lifeid;
  gaveaward = 0;

  if(attacker.team == victim.team) {
    return;
  }

  if(!isDefined(attacker.var_6d89c2f8dc182811)) {
    attacker.var_6d89c2f8dc182811 = 0;
  }

  attacker.var_6d89c2f8dc182811++;

  if(attacker.var_6d89c2f8dc182811 == level.var_7b282ffc18c488c[victim.team] && attacker.var_6d89c2f8dc182811 >= 4) {
    attacker thread points::doscoreevent(#"snd_ace");
    attacker.var_7562b3a264775d5c = 1;
  }

  if(victim.isplanting) {
    attacker thread events::function_1aa2f7550e20dc20();
    gaveaward = 1;
  } else if(victim.isdefusing) {
    attacker thread events::function_7993ea01a4c8736b();
    gaveaward = 1;
  }

  livingenemies = game_utility_mp::getlivingplayers(victim.team);

  if(livingenemies.size < 3) {
    if(!isDefined(attacker.var_3fe5ceb9a45f2230)) {
      attacker.var_3fe5ceb9a45f2230 = 0;
    }

    attacker.var_3fe5ceb9a45f2230++;

    if(livingenemies.size == 0 && attacker.var_3fe5ceb9a45f2230 == 3) {
      attacker thread points::doscoreevent(#"mode_sd_control_joker");
    }
  }

  if(isDefined(level.sdbomb.carrier)) {
    if(isPlayer(attacker) && attacker.pers["team"] != victim.pers["team"]) {
      if(attacker.pers["team"] == level.sdbomb.carrier.team && attacker != level.sdbomb.carrier) {
        var_56aca49aacdd2f85 = distancesquared(level.sdbomb.carrier.origin, attacker.origin);

        if(var_56aca49aacdd2f85 < 105625) {
          attacker thread rank::function_d2aa8986c506e985(#"defend");
          attacker events::function_20a5f572df6afd43();

          if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
            if(isDefined(attacker.leaderboarddata["defends"])) {
              attacker.leaderboarddata["defends"] = attacker.leaderboarddata["defends"] + 1;
            }

            if(isDefined(level.leaderboardfunc["defends"])) {
              [[level.leaderboardfunc["defends"]]](attacker, 1);
            }

            assert(isint(1) || isfloat(1), "<dev string:x87>");

            if(isDefined(attacker.pers["defends"])) {
              attacker.pers["defends"] = attacker.pers["defends"] + 1;
            }
          }

          attacker persistence::statsetchild("round", "defends", attacker.pers["defends"]);
          thread utility::trycall(level.matchdata_logvictimkillevent, killid, "defending");
          gaveaward = 1;
        }
      }
    }
  }

  if(!gaveaward) {
    obj_bombzone::bombzone_awardgenericbombzonemedals(attacker, victim);
  }
}

function private onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  common::oncommonnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);

  if(attacker.laststanding) {
    attacker thread points::function_aa3f27bc29d005fc(#"hash_4bc4aed7d23221b3");
  }

  if(attacker != victim) {
    events::function_f49e24ff9e0db53d(attacker, victim);
  }

  if(victim.isplanting) {
    setomnvar("ui_bomb_interacting", 0);
    thread utility::trycall(level.matchdata_logvictimkillevent, lifeid, "planting");

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
      if(isDefined(attacker.leaderboarddata["defends"])) {
        attacker.leaderboarddata["defends"] = attacker.leaderboarddata["defends"] + 1;
      }

      if(isDefined(level.leaderboardfunc["defends"])) {
        [[level.leaderboardfunc["defends"]]](attacker, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x87>");

      if(isDefined(attacker.pers["defends"])) {
        attacker.pers["defends"] = attacker.pers["defends"] + 1;
      }
    }

    attacker persistence::statsetchild("round", "defends", attacker.pers["defends"]);
    return;
  }

  if(victim.isbombcarrier) {
    thread utility::trycall(level.matchdata_logvictimkillevent, lifeid, "carrying");
    return;
  }

  if(victim.isdefusing) {
    setomnvar("ui_bomb_interacting", 0);
    thread utility::trycall(level.matchdata_logvictimkillevent, lifeid, "defusing");

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
      if(isDefined(attacker.leaderboarddata["defends"])) {
        attacker.leaderboarddata["defends"] = attacker.leaderboarddata["defends"] + 1;
      }

      if(isDefined(level.leaderboardfunc["defends"])) {
        [[level.leaderboardfunc["defends"]]](attacker, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x87>");

      if(isDefined(attacker.pers["defends"])) {
        attacker.pers["defends"] = attacker.pers["defends"] + 1;
      }
    }

    attacker persistence::statsetchild("round", "defends", attacker.pers["defends"]);
  }
}

function private givelastonteamwarning() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  player::waittillrecoveredhealth(3);
  level thread battlechatter_mp::trysaylocalsound(self, #"bc_status_inform_last_one");
  otherteam = team_utility::getotherteam(self.pers["team"]);
  level thread hud_util::teamplayercardsplash("last_teammate_alive_callout", self, self.pers["team"]);
  level thread hud_util::teamplayercardsplash("last_enemy_alive_callout", self, otherteam);
  level notify(#"last_alive", self);
  codcaster_utils::function_3038b6eafc46c037(3, self.team, self getentitynumber());
}

function private ontimelimit() {
  if(level.bombexploded > 0 || level.bombdefused) {
    return;
  }

  endgame(game["defenders"], game["end_reason"]["time_limit_reached"]);

  if(!isDefined(level.var_d95b674c4a3e8f05)) {
    codcasterclientmatchdata::function_d6aea11d2e9ba521();
    level.var_d95b674c4a3e8f05 = 1;
  }

  foreach(player in level.players) {
    if(isDefined(player.bombplantweapon)) {
      player inventory_utility::_takeweapon(player.bombplantweapon);
      break;
    }
  }
}

function private updategametypedvars() {
  common::updatecommongametypedvars();
  level.bombtimer = dvars::dvarfloatvalue("bombtimer", 45, 1, 240);
  level.planttime = dvars::dvarfloatvalue("planttime", 5, 0, 20);
  level.defusetime = dvars::dvarfloatvalue("defusetime", 5, 0, 20);
  level.multibomb = dvars::dvarintvalue("multibomb", 0, 0, 1);
  level.silentplant = dvars::dvarintvalue("silentPlant", 0, 0, 1);
  level.resetprogress = dvars::dvarintvalue("resetProgress", 0, 0, 1);
  level.defenderscanseedroppedbomb = dvars::dvarintvalue("defendersCanSeeDroppedBomb", 0, 0, 1);
  level.defenderscanseeplantedbomb = dvars::dvarintvalue("defendersCanSeePlantedBomb", 0, 0, 1);
  level.assignbombzonechevrons = dvars::dvarintvalue("assignBombZoneChevrons", 0, 0, 1);
}

function removebombzonec(bombzones) {
  czones = [];
  brushmodels = getEntArray("script_brushmodel", #classname);

  foreach(brushmodel in brushmodels) {
    if(brushmodel.script_gameobjectname == "bombzone") {
      foreach(bombzone in bombzones) {
        if(distance(brushmodel.origin, bombzone.origin) < 100 && issubstr(tolower(bombzone.script_label), "c")) {
          bombzone.relatedbrushmodel = brushmodel;
          czones[czones.size] = bombzone;
          break;
        }
      }
    }
  }

  foreach(czone in czones) {
    czone.relatedbrushmodel delete();
    visuals = getEntArray(czone.target, #targetname);

    foreach(visual in visuals) {
      visual delete();
    }

    czone delete();
  }

  return function_5713d46873b29625(bombzones);
}

function private function_34266ad1954c614a(triggers) {
  brushmodels = getEntArray("script_brushmodel", #classname);

  foreach(brushmodel in brushmodels) {
    if(brushmodel.script_gameobjectname == "bombzone") {
      brushmodel.override_unresolved_collision = &override_unresolved_collision;
    }
  }
}

function private override_unresolved_collision(player, var_cd23ffceb48dc4b) {
  var_798e62c5664f570f = 400;
  var_798e61c5664f54dc = 400;
  var_7525734f0aabb4b9 = "<dev string:xad>";
  color = (1, 1, 1);
  scale = 2;
  duration = 180;
  printtoscreen2d(var_798e62c5664f570f, var_798e61c5664f54dc, var_7525734f0aabb4b9, color, scale, duration);
  println(var_7525734f0aabb4b9);
}

function private function_7cc23e5246ea1f3f() {
  if(isDefined(level.var_3b3162c1b490db9e)) {
    var_e53e378d4e6d4bc6 = utility::getStruct(level.var_3b3162c1b490db9e.var_bd17e98022c936e0, "script_noteworthy");
    var_e53e368d4e6d4993 = utility::getStruct(level.var_3b3162c1b490db9e.var_bd17ec8022c93d79, "script_noteworthy");
  } else {
    var_e53e378d4e6d4bc6 = utility::getStruct("sd_bombzone_a", "script_noteworthy");
    var_e53e368d4e6d4993 = utility::getStruct("sd_bombzone_b", "script_noteworthy");
  }

  if(isDefined(var_e53e378d4e6d4bc6) && isDefined(var_e53e368d4e6d4993)) {
    return [[utility::drop_to_ground(var_e53e378d4e6d4bc6.origin, 10, -100), var_e53e378d4e6d4bc6.angles], [utility::drop_to_ground(var_e53e368d4e6d4993.origin, 10, -100), var_e53e368d4e6d4993.angles]];
  }
}

function private bombs() {
  if(isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return;
  }

  obj_bombzone::bombzone_setupbombcase("sd_bomb");
  assert(isDefined(level.sdbomb), "<dev string:xf6>");
  level.sdbomb.onpickup = &function_6ce53f6d29ef7acf;
  triggers = getEntArray("bombzone", #targetname);
  function_34266ad1954c614a(triggers);

  if(level.var_68d6dd209dfdc9 && getdvarint(@ "hash_9ca179b07212d909", 0) == 0) {
    var_2081db848bf062a6 = getEntArray("custombombzone", #script_noteworthy);
  }

  if(level.var_68d6dd209dfdc9 && triggers.size != 0 && var_2081db848bf062a6.size > 0) {
    var_baeed255607abc4b = triggers;

    foreach(custombombzone in var_2081db848bf062a6) {
      closestdistance = 100000;
      var_9f3224163390f382 = undefined;

      foreach(bombsite in var_baeed255607abc4b) {
        var_6507eee21b664a6d = distance(custombombzone.origin, bombsite.origin);

        if(var_6507eee21b664a6d < closestdistance) {
          var_9f3224163390f382 = bombsite;
        }
      }

      if(!isDefined(var_9f3224163390f382)) {
        assertmsg("<dev string:x11e>" + bombsite.script_label + "<dev string:x129>");
      }

      custombombzone.var_9301384dcf02dc39 = var_9f3224163390f382;
      var_9f3224163390f382.custombombzone = custombombzone;
      var_baeed255607abc4b = arrayremove(var_baeed255607abc4b, var_9f3224163390f382);
    }
  }

  if(isDefined(level.gametype) && level.gametype != "sd" && !level.var_e81cb6d160fcc7a3) {
    triggers = removebombzonec(triggers);
  }

  level.scriptedtriggers = 0;

  if(triggers.size == 0) {
    level.scriptedtriggers = 1;
    var_3b0faf57274b9e3a = utility::getStruct("sd_bombzone_a", "script_noteworthy");

    if(isDefined(var_3b0faf57274b9e3a)) {
      trigger = spawn("script_model", utility::drop_to_ground(var_3b0faf57274b9e3a.origin, 10, -100));
      trigger setModel("sd_equipment_bombsite_crate");
      trigger.angles = var_3b0faf57274b9e3a.angles;
      trigger.objectivekey = "_a";
      trigger.iconname = "_a";
      trigger.usetype = 1;
      trigger.isuseobject = 1;
      triggers[triggers.size] = trigger;
    }

    var_3b0fae57274b9c07 = utility::getStruct("sd_bombzone_b", "script_noteworthy");

    if(isDefined(var_3b0fae57274b9c07)) {
      trigger = spawn("script_model", utility::drop_to_ground(var_3b0fae57274b9c07.origin, 10, -100));
      trigger setModel("sd_equipment_bombsite_crate");
      trigger.angles = var_3b0fae57274b9c07.angles;
      trigger.objectivekey = "_b";
      trigger.iconname = "_b";
      trigger.usetype = 1;
      trigger.isuseobject = 1;
      triggers[triggers.size] = trigger;
    }
  }

  level.objectives = [];
  overrideorigins = undefined;

  if(!level.scriptedtriggers) {
    overrideorigins = function_7cc23e5246ea1f3f();
  }

  foreach(count, trigger in triggers) {
    if(isDefined(overrideorigins)) {
      trigger.origin = overrideorigins[count][0];
      trigger.angles = overrideorigins[count][1];
    }

    bombzone = obj_bombzone::setupobjective(trigger, 1, 1);
    bombzone.onbeginuse = &onbeginuse;
    bombzone.onenduse = &onenduse;
    bombzone.onuse = &onuseplantobject;

    if(isDefined(level.gametypebundle.var_2e6e4faa3390de4b)) {
      bombzone.visuals[0] setModel(level.gametypebundle.var_2e6e4faa3390de4b);
    }

    if(isDefined(overrideorigins)) {
      foreach(visual in bombzone.visuals) {
        visual.origin = overrideorigins[count][0];
        visual.angles = overrideorigins[count][1];
      }
    }

    assert(!isDefined(level.objectives[bombzone.objectivekey]), "<dev string:x15e>" + trigger.script_label + "<dev string:x190>");
    level.objectives[bombzone.objectivekey] = bombzone;
  }

  if(!flags::gameflag("prematch_done")) {
    level utility::waittill_any("prematch_done", "start_mode_setup");
  }

  if(getdvarint(@ "hash_9cf963b64e1223e7", 0) == 1) {
    if(game["attackers"] == "allies") {
      level.sdbomb.visuals[0].scriptable setscriptablepartstate("bomb", "neutralAllies");
    } else {
      level.sdbomb.visuals[0].scriptable setscriptablepartstate("bomb", "neutralAxis");
    }
  }

  if(level.var_68d6dd209dfdc9) {
    level.sdbomb gameobjects::requestid(1, 1, 3);
  } else {
    level.sdbomb gameobjects::requestid(1, 1, 2);
  }

  level.sdbomb gameobjects::setobjectivestatusicons("waypoint_bomb");

  if(level.defenderscanseedroppedbomb) {
    level.sdbomb gameobjects::setvisibleteam("any");
  } else {
    level.sdbomb gameobjects::setvisibleteam("friendly");
  }

  level.sdbombmodel = level.sdbomb.visuals[0];
  level.sdbombmodel obj_bombzone::setteaminhuddatafromteamname(game["attackers"]);
  level.sdbombmodel setasgametypeobjective();
  level.sdbomb.var_42985c35338e9b77 = 1;
  objective_setspecialobjectivedisplay(level.sdbomb.objidnum, 1);
  objidpoolmanager::objective_set_play_intro(level.sdbomb.objidnum, 0);
  objidpoolmanager::objective_set_play_outro(level.sdbomb.objidnum, 0);
  level.sdbomb objidpoolmanager::function_e4d6a71507372662(level.sdbomb.objidnum, 0);
  objective_setownerteam(level.sdbomb.objidnum, "neutral");

  if(getdvarint(@ "hash_94706b5dc31f719b") != 0) {
    level.sdbomb gameobjects::function_a8c99f0b8d97b750([level.sdbomb.visuals[0]], level.sdbomb.trigger, 1, 80, 0, &function_d43144c15f06af73);
  }

  if(!flags::gameflag("prematch_done")) {
    wait 0.5;
  }

  foreach(bombzone in level.objectives) {
    reservedobjid = obj_bombzone::getreservedobjid(bombzone.objectivekey);
    bombzone gameobjects::requestid(1, 1, reservedobjid);
    bombzone gameobjects::setobjectivestatusicons("waypoint_defend", "waypoint_target");
    bombzone gameobjects::setvisibleteam("any");
    matchtimems = matchdata::function_47550968a937b67e(gettime());
    dlog_recordevent("dlog_event_mp_objective_status", ["key", bombzone.objectivekey, "match_time_ms", matchtimems, "is_active", 1]);
    dlog_recordevent("dlog_event_mp_objective_move", ["pos_x", bombzone.curorigin[0], "pos_y", bombzone.curorigin[1], "key", bombzone.objectivekey, "match_time_ms", matchtimems]);
    dlog_recordevent("dlog_event_mp_objective_ownership_changed", ["key", bombzone.objectivekey, "team", "neutral", "match_time_ms", matchtimems]);
  }

  flags::gameflaginit("bombZones_ready", 0);
  flags::gameflagset("bombZones_ready");
  namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hash_33dedc49dd236684", level.players);
}

function private onbeginuse(player) {
  obj_bombzone::bombzone_onbeginuse(player);

  if(!gameobjects::isfriendlyteam(player.pers["team"])) {
    if(level.multibomb) {
      if(self.objectivekey == "_a") {
        level.objectives["_b"] gameobjects::allowuse("none");
        level.objectives["_b"] gameobjects::setvisibleteam("friendly");
        return;
      }

      level.objectives["_a"] gameobjects::allowuse("none");
      level.objectives["_a"] gameobjects::setvisibleteam("friendly");
    }
  }
}

function private onenduse(team, player, result) {
  obj_bombzone::bombzone_onenduse(team, player, result);

  if(isDefined(player) && !gameobjects::isfriendlyteam(player.pers["team"])) {
    if(level.multibomb && !result) {
      if(self.objectivekey == "_a") {
        level.objectives["_b"] gameobjects::allowuse("enemy");
        level.objectives["_b"] gameobjects::setvisibleteam("any");
        return;
      }

      level.objectives["_a"] gameobjects::allowuse("enemy");
      level.objectives["_a"] gameobjects::setvisibleteam("any");
    }
  }
}

function private onuseplantobject(player) {
  if(!gameobjects::isfriendlyteam(player.pers["team"])) {
    foreach(zone in level.objectives) {
      if(zone == self) {
        continue;
      }

      zone gameobjects::disableobject();
    }
  }

  level thread hud_message::updatematchstatushintforallplayers(player.team, #"search_and_destroy_defend_bomb", #"search_and_destroy_defuse_bomb");
  obj_bombzone::bombzone_onuseplantobject(player);
  level callback::callback(#"music_event", {
    #event_type: #"bomb_planted"});
  thread namespace_26d230c726563961::function_28103d3430792dce(self.bombdefusetrig.origin, #"hash_41ca224ade01721b");
}

function private setspecialloadout() {
  if(isusingmatchrulesdata() && game_utility_mp::getmatchrulesdatawithteamandindex("defaultClasses", game["attackers"], 5, "class", "inUse")) {
    level.sd_loadout[game["attackers"]] = game_utility_mp::getmatchrulesspecialclass(game["attackers"], 5);
  }
}

function private onbombexploded(objectivetype, bomblabel, player, team, extradata) {
  onobjectivecomplete(team);
}

function private onobjectivecomplete(winningteam) {
  setomnvar("ui_bomb_owner_team", 0);

  if(level.nukeinfo.incoming) {
    return;
  }

  if(winningteam == game["attackers"]) {
    setgameendtime(0);
    thread function_ab354d7179e44ff3(game["attackers"], game["end_reason"]["target_destroyed"], 3);
  } else {
    setgameendtime(0);
    thread function_ab354d7179e44ff3(game["defenders"], game["end_reason"]["bomb_defused"], 1.5);
  }

  codcasterclientmatchdata::function_d6aea11d2e9ba521();

  if(flags::gameflagexists("bombZones_ready")) {
    flags::gameflagclear("bombZones_ready");
  }
}

function private function_ab354d7179e44ff3(winningteam, endreasontext, waittime) {
  self notify(#"hash_630ea3b0ef8386d4");
  self endon(#"hash_630ea3b0ef8386d4");
  level endon(#"game_ended");
  wait waittime;
  endgame(winningteam, endreasontext);
}

function private updatematchstatushintonspawn() {
  if(level.bombplanted) {
    if(game["attackers"] == self.team) {
      hud_message::function_ef4318a0090caa0f(#"search_and_destroy_defend_bomb");
    } else {
      hud_message::function_ef4318a0090caa0f(#"search_and_destroy_defuse_bomb");
    }

    return;
  }

  if(isDefined(level.sdbomb)) {
    if(isDefined(level.sdbomb.carrier)) {
      if(level.sdbomb.carrier.team == self.team) {
        if(level.sdbomb.carrier == self) {
          hud_message::function_ef4318a0090caa0f(#"search_and_destroy_plant_bomb");
        } else {
          hud_message::function_ef4318a0090caa0f(#"hash_c1319d9ced8d09d3");
        }
      } else {
        hud_message::function_ef4318a0090caa0f(#"hash_227f77bc6ba502b8");
      }
    } else if(game["attackers"] == self.team) {
      hud_message::function_ef4318a0090caa0f(#"hash_4c0acc8706be34e3");
    } else {
      hud_message::function_ef4318a0090caa0f(#"hash_227f77bc6ba502b8");
    }

    return;
  }

  hud_message::function_ef4318a0090caa0f(#"hide_match_hint");
}

function private function_18b964d931602c7a(point) {
  if(isDefined(level.sdbomb) && gameobjects_shared::is_activated(level.sdbomb)) {
    if(isDefined(point)) {
      var_6a3d259cbab32605 = gameobjects_shared::get_origin(level.sdbomb);

      if(utility::ispointinsidecircle(point, var_6a3d259cbab32605, 40)) {
        return false;
      }
    } else {
      var_39e61cf6910e4a05 = gameobjects_shared::function_66b85bbb5fcd2fb1(level.sdbomb);

      if(self istouching(var_39e61cf6910e4a05)) {
        return false;
      }
    }
  }

  return true;
}

function private onmaprestart() {
  level.generalkillcount = undefined;
  codcasterclientmatchdata::function_1340113cb5a43c2c();
}

function private function_76669980c7140d84(team, increment) {
  if(!isDefined(team)) {
    return;
  }

  if(!isDefined(game["gameKillCounts"])) {
    game["gameKillCounts"] = [];
  }

  if(!isDefined(game["gameKillCounts"][team])) {
    game["gameKillCounts"][team] = 0;
  }

  game["gameKillCounts"][team] = game["gameKillCounts"][team] + increment;
  codcaster_utils::function_eddb7bc4ce563395(game["gameKillCounts"][team], team);
}

function private function_6ce53f6d29ef7acf(player, playervo, defused) {
  level thread hud_message::updatematchstatushintforallplayers(player.team, #"hash_c1319d9ced8d09d3", undefined, player, #"search_and_destroy_plant_bomb");
  obj_bombzone::onpickup(player, playervo, defused);
}

function private function_d43144c15f06af73(player) {
  if(!level.bombplanted) {
    level thread hud_message::updatematchstatushintforallplayers(player.team, #"hash_4c0acc8706be34e3");
  }

  player setclientomnvar("ui_hud_carried_item_count", 0);
  player setclientomnvar("ui_carrying_bomb", 0);
}

function private function_bf70e8e73e6ea0dc() {
  assert(isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"]), "<dev string:x1b8>");

  if(!level.multibomb) {
    var_56b2a68aca1182d = getEnt("sd_bomb", #targetname);
    assert(isDefined(var_56b2a68aca1182d), "<dev string:x1d8>");
    var_56b2a68aca1182d.var_6e59fe5774bc665f = 1;
    var_24290c36e2cab388 = {
      #manual_drop: 1, #var_7f4958ce4e4277c3: #"hash_bb332da19f9944df", #var_ff4d17b64b5b06ae: 1, #var_333d3689d793bcc7: 0, #var_6d80c124ced63cd5: 0, #var_c68e9f43ed9cc918: #"hash_a1360b18943e920", #var_d7c90dc73c1dcba8: (0, 0, 0), #objective_icon_offset: (0, 0, 0), #angles: (0, 0, 0), #origin: (0, 0, 0)
    };
    var_24290c36e2cab388.origin = var_56b2a68aca1182d.origin;
    var_24290c36e2cab388.angles = var_56b2a68aca1182d.angles;
    var_24290c36e2cab388.var_c68e9f43ed9cc918 = #"hash_7118f9343873352b";
    gameobjects_common::function_6936f35cb75b97c7(var_56b2a68aca1182d.targetname, var_24290c36e2cab388, var_56b2a68aca1182d, &function_57fa74559eb4820d);
  }

  var_36006fc552cd2e9e = getEntArray("bombzone_planting", #targetname);
  assert(var_36006fc552cd2e9e.size == 2, "<dev string:x1f7>");
  var_f5744fc661a226ed = getEntArray("bombzone_defusing", #targetname);
  assert(var_f5744fc661a226ed.size == 2, "<dev string:x247>");
  var_b48d5c64f47d6fef = [];

  for(i = 0; i < 2; i++) {
    var_8db38b60bf942499 = var_36006fc552cd2e9e[i];
    var_19468a34305f522c = var_f5744fc661a226ed[i];
    var_8db38b60bf942499.var_6e59fe5774bc665f = 1;
    var_8db38b60bf942499.target = undefined;
    var_19468a34305f522c.var_6e59fe5774bc665f = 1;
    var_19468a34305f522c.target = undefined;

    if(!isDefined(var_b48d5c64f47d6fef[var_8db38b60bf942499.script_label])) {
      var_b48d5c64f47d6fef[var_8db38b60bf942499.script_label] = {};
    }

    var_b48d5c64f47d6fef[var_8db38b60bf942499.script_label].var_8db38b60bf942499 = var_8db38b60bf942499;

    if(!isDefined(var_b48d5c64f47d6fef[var_19468a34305f522c.script_label])) {
      var_b48d5c64f47d6fef[var_19468a34305f522c.script_label] = {};
    }

    var_b48d5c64f47d6fef[var_19468a34305f522c.script_label].var_19468a34305f522c = var_19468a34305f522c;
  }

  game_utility_mp::function_7191a52d5619ccd5();

  foreach(var_723ee8cd7c10d982 in var_b48d5c64f47d6fef) {
    var_8db38b60bf942499 = var_723ee8cd7c10d982.var_8db38b60bf942499;
    var_19468a34305f522c = var_723ee8cd7c10d982.var_19468a34305f522c;
    var_a483957c8034a05e = {
      #manual_drop: 1, #var_7f4958ce4e4277c3: #"hash_bb332da19f9944df", #var_ff4d17b64b5b06ae: 1, #var_333d3689d793bcc7: 0, #var_6d80c124ced63cd5: 0, #var_c68e9f43ed9cc918: #"hash_a1360b18943e920", #var_d7c90dc73c1dcba8: (0, 0, 0), #objective_icon_offset: (0, 0, 0), #angles: (0, 0, 0), #origin: (0, 0, 0)
    };
    var_a483957c8034a05e.origin = var_8db38b60bf942499.origin;
    var_a483957c8034a05e.angles = var_8db38b60bf942499.angles;
    var_a483957c8034a05e.var_c68e9f43ed9cc918 = #"hash_7118f9343873352b";
    var_a483957c8034a05e.var_6d80c124ced63cd5 = level.planttime;
    var_fae6ecd28361c880 = {
      #manual_drop: 1, #var_7f4958ce4e4277c3: #"hash_bb332da19f9944df", #var_ff4d17b64b5b06ae: 1, #var_333d3689d793bcc7: 0, #var_6d80c124ced63cd5: 0, #var_c68e9f43ed9cc918: #"hash_a1360b18943e920", #var_d7c90dc73c1dcba8: (0, 0, 0), #objective_icon_offset: (0, 0, 0), #angles: (0, 0, 0), #origin: (0, 0, 0)
    };
    var_fae6ecd28361c880.origin = var_19468a34305f522c.origin;
    var_fae6ecd28361c880.angles = var_19468a34305f522c.angles;
    var_fae6ecd28361c880.var_c68e9f43ed9cc918 = #"hash_ce911e3bbe99421f";
    var_fae6ecd28361c880.var_6d80c124ced63cd5 = level.defusetime;
    gameobjects_common::function_6936f35cb75b97c7(var_8db38b60bf942499.targetname, var_a483957c8034a05e, var_8db38b60bf942499, &function_2284a3946b80b6a5);
    gameobjects_common::function_6936f35cb75b97c7(var_19468a34305f522c.targetname, var_fae6ecd28361c880, var_19468a34305f522c, &function_6230b6aba2d3268b);
  }
}

function private function_57fa74559eb4820d(game_object) {
  var_1f361bf149e67f4d = gameobjects_shared::get_origin(game_object);

  if(!istrue(level.var_93538358e814c907.var_5f329cd264226f08)) {
    var_1f361bf149e67f4d += (0, 0, 12);
    gameobjects_common::function_d31ff650f04e754b(game_object, var_1f361bf149e67f4d);
  }

  game_object.objective_id = objidpoolmanager::requestobjectiveid();
  objidpoolmanager::objective_teammask_addtomask(game_object.objective_id, game["attackers"]);
  objidpoolmanager::update_objective_ownerteam(game_object.objective_id, game["attackers"]);
  objidpoolmanager::update_objective_position(game_object.objective_id, var_1f361bf149e67f4d);
  objidpoolmanager::update_objective_state(game_object.objective_id, "current");
  namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, #"hash_67b17ecf946c0125");
  var_2b93fdaa3a70c69a = common::function_56a8ade31b953482(#"bomb_model");
  game_object.visuals = spawn("script_model", utility::drop_to_ground(var_1f361bf149e67f4d, 64, -1024));
  game_object.visuals.angles = gameobjects_common::function_63e25df7cfbb206f(game_object);
  game_object.visuals setModel(var_2b93fdaa3a70c69a);
  game_object.visuals setnonstick(1);
  game_object.visuals show();
  bombzone::function_bf0c844ac1d6c429(game_object);
  level.sdbomb = game_object;
  level.sdbombmodel = game_object.visuals;
  game_object callback::function_dc654a4d4126a928(#"hash_249e26f937238db4", #"hash_6947ec89a1af6d69", &function_a18e13deea15aed5);
  game_object callback::function_dc654a4d4126a928(#"hash_a21546ba725310a2", #"hash_6947ec89a1af6d69", &function_6b77081f85d6fc4f);
  gameobjects_shared::activate(game_object);
  flags::levelflaginit("sd_bomb_constructed", 1);
}

function private function_a18e13deea15aed5(params) {
  game_object = params.game_object;
  player = params.player;
  var_f29494fb5f48a0b3 = params.var_f29494fb5f48a0b3;
  var_5944a1baea0c4a66 = params.var_5944a1baea0c4a66;
  objidpoolmanager::update_objective_onentity(game_object.objective_id, player);
  namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, #"hash_e3cb1d0c80be2648");
  game_object.visuals hide();
  var_e5c9c0a857d09bf0 = var_f29494fb5f48a0b3 ? #"hash_490ec9092bec7857" : #"hash_24cbe406f479e26e";
  var_18226a6ff5cba540 = var_f29494fb5f48a0b3 ? #"hash_b7bd5b486d0f88d" : #"hash_f6446d8dff4bd21c";
  var_697973ab574ef2a5 = [];

  if(dialog_utility::function_43fdffbf2a27712c(var_e5c9c0a857d09bf0, player.team)) {
    player dialog::leaderdialogonplayer(var_e5c9c0a857d09bf0, player.team);

    if(!isDefined(var_697973ab574ef2a5)) {
      var_697973ab574ef2a5 = [];
    }

    var_697973ab574ef2a5[var_697973ab574ef2a5.size] = player;
  }

  dialog::statusdialog(var_18226a6ff5cba540, player.team, undefined, var_697973ab574ef2a5);

  if(!var_5944a1baea0c4a66) {
    player namespace_26d230c726563961::function_6dac8db778849e61(#"hash_d63e9c5599828c4a", player.team);
    player namespace_26d230c726563961::function_28103d3430792dce(player.origin, #"hash_e8d475ae193272d2");
  }

  function_3cda55bdc90a74ff(player);
  codcaster_utils::function_3038b6eafc46c037(1, player.team, player getentitynumber());
  thread hud_message::updatematchstatushintforallplayers(player.team, #"hash_c1319d9ced8d09d3", undefined, player, #"search_and_destroy_plant_bomb");
  thread hud_util::function_ddf9cb7f151d8d96(player, #"hash_ff1dc30d9c14913e", #"hash_f33e4e6c88032f03");
}

function private function_6b77081f85d6fc4f(params) {
  game_object = params.game_object;
  player = params.player;
  var_1f361bf149e67f4d = gameobjects_shared::get_origin(game_object);
  objidpoolmanager::update_objective_position(game_object.objective_id, var_1f361bf149e67f4d);
  game_object.visuals.origin = utility::drop_to_ground(var_1f361bf149e67f4d, 64, -1024);
  game_object.visuals.angles = gameobjects_common::function_63e25df7cfbb206f(game_object);
  game_object.visuals show();

  if(!level.bombplanted) {
    namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, #"hash_67b17ecf946c0125");
    dialog::statusdialog(#"bomb_dropped_friendly", player.team);
    player namespace_26d230c726563961::function_6dac8db778849e61(#"hash_81f865317c9caed4", player.team);
    player namespace_26d230c726563961::function_28103d3430792dce(player.origin, #"hash_421e93120d086840");
    level thread hud_message::updatematchstatushintforallplayers(player.team, #"hash_4c0acc8706be34e3");
  }

  function_57fd7f11a20998a3(player);
}

function private function_2284a3946b80b6a5(game_object) {
  objective_key = gameobjects_shared::function_ec6a6f9ce27e00d6(game_object);
  var_1f361bf149e67f4d = gameobjects_shared::get_origin(game_object);

  if(!istrue(level.var_93538358e814c907.var_5f329cd264226f08)) {
    var_1f361bf149e67f4d += (0, 0, 24);
    gameobjects_common::function_d31ff650f04e754b(game_object, var_1f361bf149e67f4d);
  }

  game_object.objective_id = objidpoolmanager::requestobjectiveid();
  objidpoolmanager::objective_playermask_showtoall(game_object.objective_id);
  objidpoolmanager::update_objective_ownerteam(game_object.objective_id, game["defenders"]);
  objidpoolmanager::update_objective_position(game_object.objective_id, var_1f361bf149e67f4d);
  objidpoolmanager::update_objective_state(game_object.objective_id, "current");
  namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, hashcat(#"hash_cbc890c450b0754b", objective_key));
  game_utility_mp::function_134923da824ee150(game_object);
  game_object callback::function_dc654a4d4126a928(#"hash_358d33b2497e2ce3", #"hash_6947ec89a1af6d69", &function_5b1877fb41d9d205);
  game_object callback::function_dc654a4d4126a928(#"hash_5d939c5f097361e9", #"hash_6947ec89a1af6d69", &function_7ced0570374b8e0f);
  game_object callback::function_dc654a4d4126a928(#"hash_3c955b1e6fcd76eb", #"hash_6947ec89a1af6d69", &function_acb2837487768549);
  game_object callback::function_dc654a4d4126a928(#"hash_45277be78cb54c51", #"hash_6947ec89a1af6d69", &function_513bf848e8ce6ed1);
  game_object callback::function_dc654a4d4126a928(#"hash_a1e02ee2cc2ad28e", #"hash_6947ec89a1af6d69", &function_b51c7e6a7c15fb4c);
  game_object callback::function_dc654a4d4126a928(#"hash_47fedf1df6eafa30", #"hash_6947ec89a1af6d69", &function_9615c7a5d09620b0);
  gameobjects_shared::activate(game_object);

  if(!isDefined(level.var_a5888fa23974f461)) {
    level.var_a5888fa23974f461 = [];
  }

  if(!isDefined(level.var_a5888fa23974f461[objective_key])) {
    level.var_a5888fa23974f461[objective_key] = {};
  }

  level.var_a5888fa23974f461[objective_key].planting = game_object;
}

function private function_6230b6aba2d3268b(game_object) {
  if(!istrue(level.var_93538358e814c907.var_5f329cd264226f08)) {
    var_1f361bf149e67f4d = gameobjects_common::get_origin(game_object) + (0, 0, 12);
    gameobjects_common::function_d31ff650f04e754b(game_object, var_1f361bf149e67f4d);
  }

  game_object callback::function_dc654a4d4126a928(#"hash_358d33b2497e2ce3", #"hash_6947ec89a1af6d69", &function_38cc93f75a092d1b);
  game_object callback::function_dc654a4d4126a928(#"hash_5d939c5f097361e9", #"hash_6947ec89a1af6d69", &function_e86653d061c26741);
  game_object callback::function_dc654a4d4126a928(#"hash_3c955b1e6fcd76eb", #"hash_6947ec89a1af6d69", &function_d9224b8b535fa6c3);
  game_object callback::function_dc654a4d4126a928(#"hash_45277be78cb54c51", #"hash_6947ec89a1af6d69", &function_513bf848e8ce6ed1);
  game_object callback::function_dc654a4d4126a928(#"hash_a1e02ee2cc2ad28e", #"hash_6947ec89a1af6d69", &function_4255effe1af9f106);
  game_object callback::function_dc654a4d4126a928(#"hash_47fedf1df6eafa30", #"hash_6947ec89a1af6d69", &function_9615c7a5d09620b0);
  objective_key = gameobjects_shared::function_ec6a6f9ce27e00d6(game_object);

  if(!isDefined(level.var_a5888fa23974f461)) {
    level.var_a5888fa23974f461 = [];
  }

  if(!isDefined(level.var_a5888fa23974f461[objective_key])) {
    level.var_a5888fa23974f461[objective_key] = {};
  }

  level.var_a5888fa23974f461[objective_key].defusing = game_object;
}

function private function_5b1877fb41d9d205(params) {
  game_object = params.game_object;
  objective_key = gameobjects_shared::function_ec6a6f9ce27e00d6(game_object);
  namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, hashcat(#"bombzone_planting", objective_key));
  omnvar_value = objective_key == "_a" ? 1 : 2;
  setomnvar("ui_bomb_interacting", omnvar_value);
}

function private function_38cc93f75a092d1b(params) {
  game_object = params.game_object;
  objective_key = gameobjects_shared::function_ec6a6f9ce27e00d6(game_object);
  namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, hashcat(#"bombzone_defusing", objective_key));

  if(isDefined(level.sdbomb)) {
    level.sdbomb.visuals hide();
  }

  omnvar_value = objective_key == "_a" ? 3 : 4;
  setomnvar("ui_bomb_interacting", omnvar_value);
}

function private function_7ced0570374b8e0f(params) {
  game_object = params.game_object;

  if(!level.bombplanted) {
    objective_key = gameobjects_shared::function_ec6a6f9ce27e00d6(game_object);
    namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, hashcat(#"hash_cbc890c450b0754b", objective_key));
  }

  setomnvar("ui_bomb_interacting", 0);
}

function private function_e86653d061c26741(params) {
  game_object = params.game_object;
  objective_key = gameobjects_shared::function_ec6a6f9ce27e00d6(game_object);

  if(level.bombplanted) {
    namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, hashcat(#"hash_26c149aa8cf3cb08", objective_key));

    if(isDefined(level.sdbomb)) {
      level.sdbomb.visuals show();
    }
  } else {
    namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(game_object.objective_id, hashcat(#"hash_cbc890c450b0754b", objective_key));
  }

  setomnvar("ui_bomb_interacting", 0);
}

function private function_8240bb5a55fc47eb(game_object, player) {
  objidpoolmanager::objective_pin_player(game_object.objective_id, player);
  objidpoolmanager::function_b3b969f2930890eb(2, player);
  objidpoolmanager::objective_show_team_progress(game_object.objective_id, player.team);
  objidpoolmanager::objective_set_progress_team(game_object.objective_id, player.team);
}

function private function_acb2837487768549(params) {
  game_object = params.game_object;
  player = params.player;
  function_8240bb5a55fc47eb(game_object, player);
  thread function_f0e197d74d28dbac(player, 1);
  objective_key = gameobjects_shared::function_ec6a6f9ce27e00d6(game_object);
  var_4b0753d0ed7d131e = dialog_utility::function_43fdffbf2a27712c(hashcat(#"bomb_planting_friendly", objective_key), player.team) ? hashcat(#"bomb_planting_friendly", objective_key) : #"bomb_planting_friendly";
  dialog::statusdialog(var_4b0753d0ed7d131e, player.team);
  player setclientomnvar("ui_objective_pinned_text_param", 1);
}

function private function_d9224b8b535fa6c3(params) {
  game_object = params.game_object;
  player = params.player;
  function_8240bb5a55fc47eb(game_object, player);
  thread function_f0e197d74d28dbac(player, 0);
  dialog::statusdialog(#"hash_d5b477857111e67b", player.team);
  codcaster_utils::function_3038b6eafc46c037(2, player.team, player getentitynumber());
  player setclientomnvar("ui_objective_pinned_text_param", 2);
  setomnvar("ui_bomb_defuser", player getentitynumber());
}

function private function_513bf848e8ce6ed1(params) {
  game_object = params.game_object;
  player = params.player;
  player notify(#"hash_80198d66a370b252");
  objidpoolmanager::objective_unpin_player(game_object.objective_id, player);
  objidpoolmanager::function_b3b969f2930890eb(0, player);
  objidpoolmanager::objective_hide_team_progress(game_object.objective_id, player.team);
  objidpoolmanager::objective_set_progress(game_object.objective_id, 0);
  objidpoolmanager::objective_set_progress_team(game_object.objective_id, undefined);
  player setclientomnvar("ui_objective_pinned_text_param", 0);
  setomnvar("ui_bomb_defuser", -1);
}

function private function_b51c7e6a7c15fb4c(params) {
  instance_id = params.instance_id;

  foreach(var_fd4b23e4874b3f7 in game_utility_mp::function_7c1efb9a061ed89e(instance_id)) {
    gameobjects_common::deactivate(var_fd4b23e4874b3f7);
  }
}

function private function_4255effe1af9f106(params) {
  instance_id = params.instance_id;

  foreach(var_fd4b23e4874b3f7 in game_utility_mp::function_7c1efb9a061ed89e(instance_id)) {
    gameobjects_common::activate(var_fd4b23e4874b3f7);
  }
}

function private function_9615c7a5d09620b0(params) {
  game_object = params.game_object;
  progress = params.progress;
  objidpoolmanager::objective_set_progress(game_object.objective_id, progress);
}

function private function_f3a8689e0f98f3d7(params) {
  params.player setclientomnvar("ui_current_weapon_is_bomb", 1);
}

function private function_4c9dd25d05697cad(params) {
  params.player setclientomnvar("ui_current_weapon_is_bomb", 0);
}

function private function_aede47b9dece20e3(params) {
  var_1b55994025b9dc25 = params.var_1b55994025b9dc25;
  var_85c26a6c91c38374 = params.var_85c26a6c91c38374;
  var_a60497ec9ada1d01 = params.var_a60497ec9ada1d01;
  player = params.player;
  instance_id = params.instance_id;
  level.var_89a304fc199d7919 = 1;
  setgameendtime(level.defuseendtime);

  if(isDefined(var_a60497ec9ada1d01)) {
    objidpoolmanager::function_7736d86e518e223(var_a60497ec9ada1d01.objective_id);
  }

  foreach(var_fd4b23e4874b3f7 in game_utility_mp::function_7c1efb9a061ed89e(instance_id)) {
    if(var_fd4b23e4874b3f7 != var_1b55994025b9dc25) {
      objidpoolmanager::objective_playermask_hidefromall(var_fd4b23e4874b3f7.objective_id);
    }
  }

  var_bdfa5dc3a494d184 = gameobjects_shared::function_ec6a6f9ce27e00d6(var_1b55994025b9dc25);

  if(!game_utility_mp::inovertime()) {
    var_5f70dfcf599a83de = game_utility_mp::getotherteam(player.team)[0];
    var_d60b94f95821a1cf = dialog_utility::function_43fdffbf2a27712c(hashcat(#"bomb_planted_enemy", var_bdfa5dc3a494d184), player.team) ? hashcat(#"bomb_planted_enemy", var_bdfa5dc3a494d184) : #"bomb_planted_enemy";
    dialog::statusdialog(#"bomb_planted_friendly", player.team);
    dialog::statusdialog(var_d60b94f95821a1cf, var_5f70dfcf599a83de);
  }

  player thread points::doscoreevent(#"plant", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, {
    #extraparam: var_bdfa5dc3a494d184
  });
  thread hud_message::updatematchstatushintforallplayers(player.team, #"search_and_destroy_defend_bomb", #"search_and_destroy_defuse_bomb");
  thread hud_util::teamplayercardsplash(#"hash_745f1aa363a4efbb", player);

  if(utility::issharedfuncdefined(#"hash_e8cc48aecfa87408", #"hash_77dc22f3dc1f56a9")) {
    utility::callsharedfunc(#"hash_e8cc48aecfa87408", #"hash_77dc22f3dc1f56a9", player, level.var_1d973649a283005e["plant"]);
  }

  thread function_2b6f174d3ccaba7a(var_85c26a6c91c38374, var_a60497ec9ada1d01);
  callback::callback(#"music_event", {
    #event_type: #"bomb_planted"});

  if(var_bdfa5dc3a494d184 == "_a") {
    level.aplanted = 1;
    codcaster_utils::function_3038b6eafc46c037(0, player.team, player getentitynumber(), 1);
    setomnvar("ui_bomb_planted_a", 1);
  } else if(var_bdfa5dc3a494d184 == "_b") {
    level.bplanted = 1;
    codcaster_utils::function_3038b6eafc46c037(0, player.team, player getentitynumber(), 2);
    setomnvar("ui_bomb_planted_b", 1);
  } else {
    assertmsg("<dev string:x298>");
  }

  setomnvar("ui_bomb_owner_team", int(player.team == "allies") + 1);
  setomnvar("ui_bomb_carrier", -1);
}

function private function_101eb67fb903f1d9(params) {
  var_1b55994025b9dc25 = params.var_1b55994025b9dc25;
  player = params.player;
  var_85c26a6c91c38374 = params.var_85c26a6c91c38374;
  objidpoolmanager::objective_playermask_hidefromall(var_1b55994025b9dc25.objective_id);
  var_31e1321f4e44246d = game_utility_mp::getotherteam(player.team)[0];
  var_5be46a163abbfc85 = teams::getteamdata(var_31e1321f4e44246d, "aliveCount") > 0;
  var_3032705d9e45ee0a = !var_5be46a163abbfc85 && dialog_utility::function_43fdffbf2a27712c(#"hash_c566b0cbb7d752e1", player.team);
  var_9f1b92e3a0030bc1 = !var_5be46a163abbfc85 && dialog_utility::function_43fdffbf2a27712c(#"hash_fb3f81bd7d96e27a", var_31e1321f4e44246d);
  var_d60b94f95821a1cf = var_3032705d9e45ee0a ? #"hash_c566b0cbb7d752e1" : #"bomb_defused_friendly";
  var_91cad79b7807a2f2 = var_9f1b92e3a0030bc1 ? #"hash_fb3f81bd7d96e27a" : #"bomb_defused_enemy";
  dialog::statusdialog(var_d60b94f95821a1cf, player.team);
  dialog::statusdialog(var_91cad79b7807a2f2, var_31e1321f4e44246d);

  if(utility::issharedfuncdefined(#"hash_e8cc48aecfa87408", #"hash_77dc22f3dc1f56a9")) {
    utility::callsharedfunc(#"hash_e8cc48aecfa87408", #"hash_77dc22f3dc1f56a9", player, level.var_1d973649a283005e["defuse"]);
  }

  if(utility::issharedfuncdefined(#"hash_e8cc48aecfa87408", #"hash_aa1d1eedba6d864a")) {
    utility::callsharedfunc(#"hash_e8cc48aecfa87408", #"hash_aa1d1eedba6d864a", var_31e1321f4e44246d, level.var_1d973649a283005e["defuse_loss"]);
  }

  thread hud_util::function_ddf9cb7f151d8d96(player, #"hash_4b87faeddcbc224c", #"hash_e407d6e173bc61e1", #"hash_e407d6e173bc61e1");
  var_58d61e9cefcddd18 = 0;

  if(game_utility_mp::getgametypenumlives() >= 1) {
    liveplayers = game_utility_mp::getpotentiallivingplayers();

    if(liveplayers.size == 1 && liveplayers[0] == player) {
      var_58d61e9cefcddd18 = 1;
    }
  }

  enemiesnearby = 0;

  if(!var_58d61e9cefcddd18) {
    playersnearby = getplayersinradius(player.origin, 600);

    foreach(nearbyplayer in playersnearby) {
      if(nearbyplayer.team != player.team) {
        enemiesnearby = 1;
        break;
      }
    }
  }

  defusesite = defusesite.objectivekey ?? undefined;

  if(player::isreallyalive(level.bombowner) && level.bombowner.bombplantedtime + 3000 + level.defusetime * 1000 > gettime()) {
    player thread points::doscoreevent(#"ninja_defuse");
    enemiesnearby = 1;
  }

  if(var_58d61e9cefcddd18) {
    player thread points::doscoreevent(#"mode_sd_last_defuse", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, {
      #extraparam: var_85c26a6c91c38374
    });
  } else {
    player thread points::doscoreevent(#"mode_sd_defuse", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, {
      #extraparam: var_85c26a6c91c38374
    });
  }

  potg_events::bombdefused(player, var_58d61e9cefcddd18, enemiesnearby);
  onobjectivecomplete(player.team);
}

function private function_91f1e618dfbc00ef(params) {
  var_1b55994025b9dc25 = params.var_1b55994025b9dc25;
  var_85c26a6c91c38374 = params.var_85c26a6c91c38374;
  var_a60497ec9ada1d01 = params.var_a60497ec9ada1d01;
  player = params.player;
  var_31e1321f4e44246d = params.var_31e1321f4e44246d;
  objidpoolmanager::objective_playermask_hidefromall(var_1b55994025b9dc25.objective_id);
  var_1b55994025b9dc25.scriptable setscriptabledamageowner(player);
  var_1b55994025b9dc25.scriptable setscriptablepartstate(#"explosion", #"trigger");

  if(isDefined(var_a60497ec9ada1d01)) {
    var_a60497ec9ada1d01.visuals hide();
  }

  var_5be46a163abbfc85 = teams::getteamdata(var_31e1321f4e44246d, "aliveCount") > 0;
  var_657583505a6398ee = !var_5be46a163abbfc85 && dialog_utility::function_43fdffbf2a27712c(#"hash_f17e0031a4b14417", var_31e1321f4e44246d);
  var_91cad79b7807a2f2 = var_657583505a6398ee ? #"hash_f17e0031a4b14417" : #"hash_5dfc4221f508cd34";
  dialog::statusdialog(var_91cad79b7807a2f2, var_31e1321f4e44246d);
  var_207f97a6f73056a6 = game_utility_mp::getotherteam(var_31e1321f4e44246d)[0];
  dialog::statusdialog(#"hash_650584658808a465", var_207f97a6f73056a6);

  if(isDefined(player)) {
    player thread points::doscoreevent(#"mode_sd_detonate");
    player thread rank::scoreeventpopup(#"detonate");
  }

  if(utility::issharedfuncdefined(#"hash_e8cc48aecfa87408", #"hash_aa1d1eedba6d864a")) {
    utility::callsharedfunc(#"hash_e8cc48aecfa87408", #"hash_aa1d1eedba6d864a", var_31e1321f4e44246d, level.var_1d973649a283005e["detonated"]);
  }

  gameobjects_shared::deactivate(var_85c26a6c91c38374);
  onobjectivecomplete(var_31e1321f4e44246d);
}

function private function_3cda55bdc90a74ff(player) {
  function_7b50eed7410e0c50(player, 1);
}

function private function_57fd7f11a20998a3(player) {
  function_7b50eed7410e0c50(player, 0);
}

function private function_7b50eed7410e0c50(player, var_4b2b323f40370860) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player notify(#"force_cancel_placement");

  if(!isDefined(level.sd_loadout[player.team])) {
    return;
  }

  do {
    waitframe();
  }
  while(player ismantling() || !player isonground());

  if(var_4b2b323f40370860) {
    player.pers["gamemodeLoadout"] = level.sd_loadout[player.team];
    player.gamemode_chosenclass = player.class;
    player class::function_e84a99f0f4904c66();
  } else {
    player.pers["gamemodeLoadout"] = undefined;
  }

  player playerlogic::spawnpoint_setspawnpoint(player.origin, player.angles);
  player notify(#"faux_spawn");
  player.faux_spawn_stance = player getstance();
  player thread playerlogic::spawnplayer(1);
}

function private function_2b6f174d3ccaba7a(var_85c26a6c91c38374, var_a60497ec9ada1d01) {
  assert(var_85c26a6c91c38374.bombplanted);
  level endon(#"game_ended");
  instance_id = gameobjects_common::function_48809435535d9dec(var_85c26a6c91c38374);
  attacker_team_name = game_utility_mp::function_6b1e94809b3989c8(instance_id);
  objidpoolmanager::update_objective_ownerteam(var_85c26a6c91c38374.objective_id, attacker_team_name);
  var_bdfa5dc3a494d184 = gameobjects_shared::function_ec6a6f9ce27e00d6(var_85c26a6c91c38374);
  var_2b61658b2c4fc2fe = hashcat(#"hash_26c149aa8cf3cb08", var_bdfa5dc3a494d184);
  namespace_1cdb218d68ef13f6::function_d0b21e2d9762b2e0(var_85c26a6c91c38374.objective_id, var_2b61658b2c4fc2fe);
  var_223b1496c47645d1 = int(level.bombtimer * 1000);
  var_3dbdcd3082a8f38c = gettime();
  var_a7102818c851a2ef = var_3dbdcd3082a8f38c + var_223b1496c47645d1;
  setomnvar("ui_bomb_timer_endtime" + var_bdfa5dc3a494d184, var_a7102818c851a2ef);

  if(isDefined(var_a60497ec9ada1d01)) {
    var_a60497ec9ada1d01 waittill(#"hash_81f865317c9caed4");
    var_bf678213e34db2dc = gameobjects_shared::get_origin(var_a60497ec9ada1d01);
    objidpoolmanager::update_objective_position(var_85c26a6c91c38374.objective_id, var_bf678213e34db2dc);
  } else {
    var_475858cee1383103 = gameobjects_shared::get_origin(var_85c26a6c91c38374);
    objidpoolmanager::update_objective_position(var_85c26a6c91c38374.objective_id, var_475858cee1383103);
  }

  objidpoolmanager::objective_show_progress(var_85c26a6c91c38374.objective_id, 1);
  objidpoolmanager::objective_set_progress_team(var_85c26a6c91c38374.objective_id, attacker_team_name);

  while(var_85c26a6c91c38374.bombplanted) {
    var_c6085e439d3638f1 = gettime() - var_3dbdcd3082a8f38c;
    var_288b7c6bc46ba3c4 = min(var_c6085e439d3638f1 / var_223b1496c47645d1, 1);
    objidpoolmanager::objective_set_progress(var_85c26a6c91c38374.objective_id, var_288b7c6bc46ba3c4);
    waitframe();
  }
}

function private function_f0e197d74d28dbac(player, var_faa32a47da5c0140) {
  self notify(#"hash_1e6abfe2ad0a55f3");
  self endon(#"hash_1e6abfe2ad0a55f3");
  player endon(#"death_or_disconnect");
  player endon(#"hash_9097cefdddbb76c8");
  player endon(#"hash_80198d66a370b252");

  if(var_faa32a47da5c0140) {
    if(!player getscriptablehaspart(#"sd_bomb_screen_planting")) {
      return;
    }

    wait 0.7;
    player setscriptablepartstate(#"sd_bomb_screen_planting", #"start");
    wait 1.18;
    player setscriptablepartstate(#"sd_bomb_screen_planting", #"press_1");
    wait 0.2;
    player setscriptablepartstate(#"sd_bomb_screen_planting", #"press_2");
    wait 0.5;
    player setscriptablepartstate(#"sd_bomb_screen_planting", #"press_3");
    wait 0.35;
    player setscriptablepartstate(#"sd_bomb_screen_planting", #"press_4");
    wait 0.4;
    player setscriptablepartstate(#"sd_bomb_screen_planting", #"press_5");
    wait 0.4;
    player setscriptablepartstate(#"sd_bomb_screen_planting", #"press_6");
    wait 0.35;
    player setscriptablepartstate(#"sd_bomb_screen_planting", #"press_7");
    wait 0.3;
    player setscriptablepartstate(#"sd_bomb_screen_planting", #"press_8");
    wait 0.35;
    player setscriptablepartstate(#"sd_bomb_screen_planting", #"press_9");
    return;
  }

  if(!player getscriptablehaspart(#"sd_bomb_screen_defusing")) {
    return;
  }

  player setscriptablepartstate(#"sd_bomb_screen_defusing", #"start");
  wait 0.4;
  player setscriptablepartstate(#"sd_bomb_screen_defusing", #"press_1");
  wait 0.2;
  player setscriptablepartstate(#"sd_bomb_screen_defusing", #"press_2");
  wait 0.5;
  player setscriptablepartstate(#"sd_bomb_screen_defusing", #"press_3");
  wait 0.35;
  player setscriptablepartstate(#"sd_bomb_screen_defusing", #"press_4");
  wait 0.4;
  player setscriptablepartstate(#"sd_bomb_screen_defusing", #"press_5");
  wait 0.4;
  player setscriptablepartstate(#"sd_bomb_screen_defusing", #"press_6");
  wait 0.35;
  player setscriptablepartstate(#"sd_bomb_screen_defusing", #"press_7");
  wait 0.3;
  player setscriptablepartstate(#"sd_bomb_screen_defusing", #"press_8");
  wait 0.35;
  player setscriptablepartstate(#"sd_bomb_screen_defusing", #"press_9");
}