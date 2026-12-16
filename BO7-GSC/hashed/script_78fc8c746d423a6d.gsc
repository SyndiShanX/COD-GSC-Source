/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_78fc8c746d423a6d.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_gametype_dmz.gsc;
#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;
#using scripts\mp\poi;

#namespace namespace_270efdbcaaeb3dab;

function private autoexec __init__system__() {
  system::register(#"item_weapon_case", #"common_item_database", undefined, &init);
}

function private init() {
  wcenabled = getmatchrulesdata("commonOption", "wcEnabled");

  if(!wcenabled) {
    return;
  }

  wcdata = getmatchrulesdata("commonOption", "wcData");

  if(!isDefined(wcdata) || wcdata == "") {
    return;
  }

  wcbundlename = hashcat(%"hash_31706c654b9d3b54", wcdata);
  var_3ab868e0777b2962 = getscriptbundle(wcbundlename);

  if(!isDefined(var_3ab868e0777b2962)) {
    return;
  }

  level.var_3ab868e0777b2962 = var_3ab868e0777b2962;
  common_item::function_4b30c091d3b04a25("weapon_case");
  common_item::function_84174b793b5fe9a7("weapon_case", #"use", &function_e23d8fc18028212f);
  common_item::function_84174b793b5fe9a7("weapon_case", #"spawnscriptable", &function_2d458a2363557a6c);
  common_item::function_84174b793b5fe9a7("weapon_case", #"hash_e2da6c78fc49f200", &function_aaacc5f72c43e443);
  callback::add(#"hash_c15c682d6a5dcae0", &onplayerentergulag);
  callback::add(#"hash_438552ad6e5b08a0", &function_c94b44f4b59ca287);
  callback::add(#"hash_43fa020e1f5bd32e", &function_36ff74238715beee);
  utility::registersharedfunc(level.var_3ab868e0777b2962.scriptablename, #"delete", &function_54a27e1f66c40f78);
}

function private function_e23d8fc18028212f(itembundle, item, autouse, var_981c264073bf1154) {
  function_bf253c2fc1f9391b(item, self);
  return item.count;
}

function private function_2d458a2363557a6c(scriptable, count, positioningdata, spawnoptions) {
  weaponcase = spawnscriptable(scriptable, positioningdata.finalorigin, positioningdata.finalangles, undefined, positioningdata.payload, spawnoptions.payload);

  if(!isDefined(level.var_b4520e55f95bf48a)) {
    level.var_b4520e55f95bf48a = {
      #scriptable: weaponcase
    };
    weaponcase.criticalitem = 1;

    if(level.var_3ab868e0777b2962.var_fc67963f0f36efd8) {
      function_861c2821c1eedae0(weaponcase.origin);
    } else {
      level.var_b4520e55f95bf48a.objidnum = -1;
    }

    function_442d479723b5162b(weaponcase.origin);
  }

  function_2e24e07e0783c84d(weaponcase, spawnoptions.spawningentity, positioningdata.finalorigin);
  return weaponcase;
}

function private function_aaacc5f72c43e443(player, itembundle, item, ...) {
  function_bf253c2fc1f9391b(item, player, 1);
  return item.count;
}

function function_e1e53cf44ecd226() {
  var_7237854e3be197ca = level.var_e1e53cf44ecd226;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(game_utility::getgametype() != "dmz") {
    level.var_e1e53cf44ecd226 = "no_one";
    return level.var_e1e53cf44ecd226;
  }

  if(game_utility::function_87c1e942653b7c63() || level.mapname == "mp_br_mechanics") {
    trainchance = getdvarint(@ "hash_5c2cb9fc4042e027", 40);

    if(trainchance > 0 && randomint(100) < trainchance) {
      level.var_e1e53cf44ecd226 = "train";
      return level.var_e1e53cf44ecd226;
    }
  }

  level.var_e1e53cf44ecd226 = "boss";
  return level.var_e1e53cf44ecd226;
}

function private function_54a27e1f66c40f78() {
  if(isDefined(self.linkedparent) && self.linkedparent vehicle::is_vehicle() && self.linkedparent vehicle::get_ref() == % "hash_1dd941f8f4026e3") {
    return false;
  }

  contents = trace::create_itemclip_contents();
  trace = trace::ray_trace(self.origin, self.origin - (0, 0, 10000), undefined, contents);

  if(!(isDefined(trace["position"]) && isDefined(trace["fraction"])) || trace["fraction"] >= 0.99 || outofbounds::ispointinoutofbounds(trace["position"])) {
    onnavmesh = getclosestpointonnavmesh(self.origin);
    trace = trace::ray_trace(onnavmesh, onnavmesh - (0, 0, 1000), undefined, contents);
  }

  if(!(isDefined(trace["position"]) && isDefined(trace["normal"]) && isDefined(trace["fraction"])) || trace["fraction"] >= 0.99) {
    return false;
  }

  utility::scriptable_clearparententity();
  self.origin = trace["position"];
  return true;
}

function private function_2e24e07e0783c84d(scriptable, owner, finalorigin) {
  if(!isDefined(level.var_b4520e55f95bf48a)) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(level.var_b4520e55f95bf48a.currentowner) {
    level.var_b4520e55f95bf48a.currentowner utility::callsharedfunc(#"mission_manager", #"hash_519b4132a9591b27");
  }

  level.var_b4520e55f95bf48a.currentowner = undefined;
  level.var_b4520e55f95bf48a.scriptable = scriptable;
  scriptable.criticalitem = 1;

  if(level.var_3ab868e0777b2962.var_fc67963f0f36efd8 && level.var_b4520e55f95bf48a.objidnum != -1) {
    level notify(#"hash_620582a5ac25efa9");
    objective_setplayintro(level.var_b4520e55f95bf48a.objidnum, 0);
    objective_disableping(level.var_b4520e55f95bf48a.objidnum, istrue(level.var_3ab868e0777b2962.var_d9b2db50698bec1b));
    objidpoolmanager::objective_playermask_showtoall(level.var_b4520e55f95bf48a.objidnum);
  }

  if(isPlayer(owner)) {
    splash = level.var_3ab868e0777b2962.var_c7aefb7593173b5c;

    if(splash) {
      teammates = arrayremove(level.teamdata[owner.team]["players"], owner);
      br_gametype_dmz::showdmzsplash(splash, teammates, undefined, undefined, owner);
    }

    splash = level.var_3ab868e0777b2962.var_7db15f95f43f261d;

    if(splash) {
      br_gametype_dmz::showdmzsplash(splash, [owner]);
    }

    function_fc282487f8790106(owner, owner.health <= 0);
  }
}

function private function_36ff74238715beee(params) {
  if(!isDefined(params.lootid) || params.lootid == 0) {
    return;
  }

  if(!isDefined(params.quantity) || params.quantity == 0) {
    return;
  }

  if(common_item::function_9deb822f286163b1(params.lootid) != "weapon_case") {
    return;
  }

  if(!isDefined(level.var_b4520e55f95bf48a)) {
    level.var_b4520e55f95bf48a = {
      #scriptable: params.cache
    };

    if(level.var_3ab868e0777b2962.var_fc67963f0f36efd8) {
      function_861c2821c1eedae0(params.cache.origin);
    } else {
      level.var_b4520e55f95bf48a.objidnum = -1;
    }

    function_442d479723b5162b(params.cache.origin);
  }

  if(level.var_b4520e55f95bf48a.currentowner) {
    level.var_b4520e55f95bf48a.currentowner utility::callsharedfunc(#"mission_manager", #"hash_519b4132a9591b27");
  }

  level.var_b4520e55f95bf48a.currentowner = undefined;
  level.var_b4520e55f95bf48a.scriptable = params.cache;

  if(level.var_b4520e55f95bf48a.objidnum != -1) {
    level notify(#"hash_620582a5ac25efa9");
    objective_setplayintro(level.var_b4520e55f95bf48a.objidnum, 0);
    objective_disableping(level.var_b4520e55f95bf48a.objidnum, level.var_3ab868e0777b2962.var_28d5a6cfe2d3b01c || level.var_3ab868e0777b2962.var_d9b2db50698bec1b);
    objidpoolmanager::objective_playermask_showtoall(level.var_b4520e55f95bf48a.objidnum);
  }
}

function private function_bf253c2fc1f9391b(scriptable, player, var_1af578fbf5378d50 = 0) {
  if(getdvarint(@ "hash_66bc111ba4ab2224", 0) == 1) {
    foreach(testplayer in arrayrandomize(level.players)) {
      if(isbot(testplayer)) {
        player = testplayer;
        break;
      }
    }
  }

  objid = level.var_b4520e55f95bf48a.objidnum;
  var_6e7904d2664ba266 = 0;

  if(!isDefined(level.var_b4520e55f95bf48a.lastteam) || isDefined(player.team) && player.team != level.var_b4520e55f95bf48a.lastteam) {
    if(objid != -1) {
      objective_setownerteam(objid, player.team);
      objective_setprogressteam(objid, player.team);
      objective_setpulsate(objid, 1);
    }

    if(level.var_3ab868e0777b2962.var_afd3209116f7c306) {
      var_6e7904d2664ba266 = 1;
      defaultsplash = level.var_3ab868e0777b2962.pickedupsplash;

      if(isDefined(level.var_58b40dfb9a19948c)) {
        defaultsplash = [[level.var_58b40dfb9a19948c]]();
      }

      splash = level.var_b4520e55f95bf48a.pickedupbefore ? level.var_3ab868e0777b2962.transfersplash : defaultsplash;
      level.var_b4520e55f95bf48a.pickedupbefore = 1;

      if(splash) {
        players = level.players;

        if(level.var_3ab868e0777b2962.var_6e09bd1c0794e506) {
          players = arrayremove(level.players, player);
        }

        br_gametype_dmz::showdmzsplash(splash, players, poi::poi_findpoioriginisin(player.origin, undefined, undefined, 1));
      }

      level thread function_c3590bd28a55e055(player);
    }

    utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_891231a30c5205e6", player.team);

    if(level.mapname != "mp_bio_lab") {
      utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_89d8c8339077afe8", arrayremove(level.players, teams::getteamdata(player.team, "players")));
    }
  }

  if(objid != -1) {
    if(level.var_3ab868e0777b2962.var_28d5a6cfe2d3b01c || level.var_3ab868e0777b2962.var_d9b2db50698bec1b) {
      objective_disableping(objid, level.var_3ab868e0777b2962.var_28d5a6cfe2d3b01c || level.var_3ab868e0777b2962.var_d9b2db50698bec1b);
      calloutmarkerping::function_73084f64fa34a5a8(objid);
    }
  }

  if(level.var_3ab868e0777b2962.var_afd3209116f7c306) {
    splash = level.var_3ab868e0777b2962.var_70d22bb73c2d03cd;

    if(splash) {
      teammates = arrayremove(teams::getteamdata(player.team, "players"), player);
      br_gametype_dmz::showdmzsplash(splash, teammates, undefined, undefined, player);
    }

    splash = level.var_3ab868e0777b2962.var_6e09bd1c0794e506;

    if(splash) {
      br_gametype_dmz::showdmzsplash(splash, [player]);
    }
  }

  if(objid != -1 && !var_6e7904d2664ba266) {
    objidpoolmanager::objective_playermask_showtoall(objid);
  }

  if(level.var_b4520e55f95bf48a.lastteam != player.team) {
    level thread br_public::brleaderdialogteam("weaponcase_myTeam_found", player.team, 1, 2, undefined);
  }

  level.var_b4520e55f95bf48a.currentowner = player;
  level.var_b4520e55f95bf48a.lastteam = player.team;
  level.var_b4520e55f95bf48a.scriptable = undefined;

  if(!var_1af578fbf5378d50) {
    player utility::callsharedfunc(#"exfil", #"hash_97a39adf2bfd5d8c");
    player utility::callsharedfunc(#"mission_manager", #"hash_9d613b7948baa5de");
  }

  function_5eb4077427916e2f(player);
}

function private onplayerentergulag(options) {
  if(!isDefined(level.var_b4520e55f95bf48a)) {
    return;
  }

  objid = level.var_b4520e55f95bf48a.objidnum;

  if(!isDefined(objid) || objid == -1) {
    return;
  }

  objidpoolmanager::objective_playermask_hidefrom(objid, options.player);
}

function private function_c94b44f4b59ca287(options) {
  if(!isDefined(level.var_b4520e55f95bf48a)) {
    return;
  }

  objid = level.var_b4520e55f95bf48a.objidnum;

  if(!isDefined(objid) || objid == -1) {
    return;
  }

  objidpoolmanager::objective_playermask_addshowplayer(objid, options.player);
}

function isweaponcase(lootid) {
  if(!isDefined(level.var_3ab868e0777b2962.scriptablename)) {
    return false;
  }

  wclootid = loot::function_d3e3bcaea591a6a2(level.var_3ab868e0777b2962.scriptablename);
  return lootid == wclootid;
}

function private function_c3590bd28a55e055(var_5b2075a06ef16da1) {
  objid = level.var_b4520e55f95bf48a.objidnum;

  if(level.var_3ab868e0777b2962.var_fc67963f0f36efd8 && objid != -1) {
    objective_setplayintro(level.var_b4520e55f95bf48a.objidnum, 0);
    level notify(#"hash_620582a5ac25efa9");
    level endon(#"hash_620582a5ac25efa9");
    objidpoolmanager::objective_playermask_hidefromall(objid);
    wait 3.8;
    objective_setplayintro(objid, 1);
    objidpoolmanager::objective_playermask_showtoall(objid);
    waitframe();
    objective_setplayintro(objid, 0);
  }
}

function function_487c6d8d32e756da(player) {
  if(hasweaponcase(player)) {
    objidpoolmanager::returnobjectiveid(level.var_b4520e55f95bf48a.objidnum);
    utility::callsharedfunc(#"OVERLORD", #"hash_399ec4a29126e3f5", #"hash_bff43a5d1183d417", player.team);
    utility::callsharedfunc(#"OVERLORD", #"hash_82f680233629c231", #"hash_44f3a1b37f89872b", arrayremove(level.players, teams::getteamdata(player.team, "players")));
    level notify(#"hash_16d41f2a462da0c2");
  }
}

function didextractwithweaponcase(player) {
  return isDefined(level.var_5dc1d3cb32947991) && level.var_5dc1d3cb32947991[player.guid];
}

function function_7a94d3bdaf4c4656(players) {
  if(!isDefined(level.var_b4520e55f95bf48a)) {
    return;
  }

  if(!isDefined(level.var_5dc1d3cb32947991)) {
    level.var_5dc1d3cb32947991 = [];
  }

  owner = level.var_b4520e55f95bf48a.currentowner;

  if(isDefined(owner) && arraycontains(players, owner)) {
    foreach(teammember in players) {
      if(!isDefined(teammember)) {
        continue;
      }

      if(teammember.team != owner.team) {
        continue;
      }

      level.var_5dc1d3cb32947991[teammember.guid] = 1;
    }

    var_fcd0963e63aba3c1 = arrayremove(level.players, players);
    br_gametype_dmz::showdmzsplash("dmz_lootbox_extracted_generic", var_fcd0963e63aba3c1, owner.closestpoi);
  }
}

function function_90286fea6c965c26(player) {
  if(!isDefined(level.var_5dc1d3cb32947991)) {
    level.var_5dc1d3cb32947991 = [];
  }

  var_6124d2db07475748 = level.var_5dc1d3cb32947991[player.guid];
  var_53db67c94dfe6ca3 = isDefined(function_cf850474d4bf8706(player)) ? 1 : 0;

  if(!isDefined(var_6124d2db07475748)) {
    return 0;
  }

  assert(var_6124d2db07475748 >= var_53db67c94dfe6ca3, "<dev string:x60>");

  if(isDefined(level.var_5dc1d3cb32947991[player.guid])) {
    return ((var_6124d2db07475748 - var_53db67c94dfe6ca3) * level.br_pickups.br_value[level.var_eea2d65da08adce2]);
  }

  return 0;
}

function function_d75239ecfae46313(player) {
  if(!isDefined(level.var_5dc1d3cb32947991)) {
    level.var_5dc1d3cb32947991 = [];
  }

  var_6124d2db07475748 = level.var_5dc1d3cb32947991[player.guid];

  if(!isDefined(var_6124d2db07475748) || var_6124d2db07475748 == 0) {
    return [];
  }

  if(!(isDefined(level.br_pickups) && isDefined(level.br_pickups.br_weapontoscriptable))) {
    assertmsg("<dev string:xa8>");
    return [];
  }

  if(!isDefined(level.var_9997cc98df6aff3)) {
    array = arraycopy(level.br_pickups.br_weapontoscriptable);
    function_cdc669dbc8ea2101(array);
    level.var_9997cc98df6aff3 = arrayrandomize(array);
  }

  if(!isDefined(level.randomweaponindex)) {
    level.randomweaponindex = 0;
  }

  rewards = [];
  rewards[0] = level.br_pickups.var_2e379e316c36bf4a[level.var_9997cc98df6aff3[level.randomweaponindex]];
  level.randomweaponindex = (level.randomweaponindex + 1) % level.var_9997cc98df6aff3.size;
  return rewards;
}

function function_7537c1a799b06954() {
  return isDefined(level.var_b4520e55f95bf48a);
}

function hasweaponcase(player) {
  return isDefined(function_cf850474d4bf8706(player));
}

function function_cf850474d4bf8706(player) {
  if(isDefined(level.var_b4520e55f95bf48a) && level.var_b4520e55f95bf48a.currentowner == player) {
    return level.var_b4520e55f95bf48a;
  }
}

function private function_861c2821c1eedae0(origin) {
  objid = objidpoolmanager::requestobjectiveid(99);
  level.var_b4520e55f95bf48a.objidnum = objid;

  if(objid == -1) {
    return;
  }

  objective_setlabel(objid, level.var_3ab868e0777b2962.targetlabel);
  objective_setpings(objid, 1);
  objective_setzoffset(objid, (0, 0, 80)[2]);
  objective_icon(objid, level.var_3ab868e0777b2962.var_73899a95fd762286);
  function_3759e26b1b750f5(objid, function_c182766395482505());
  objective_setbackground(objid, 1);
  objective_state(objid, "current");
  objective_position(objid, origin);
  objective_setownerteam(objid, undefined);
  objective_setprogressteam(objid, undefined);
  function_ac9886e0e2860e18(objid, level.var_3ab868e0777b2962.var_1e1ecace3b3c2a63, level.var_3ab868e0777b2962.var_ee7bc8b53cebd37e);
  objective_disableping(objid, istrue(level.var_3ab868e0777b2962.var_d9b2db50698bec1b));
  objidpoolmanager::function_8aca17b6b24b886e(objid, 16);
  objective_setplayintro(objid, 0);
  objidpoolmanager::objective_playermask_showtoall(objid);
  level thread function_731c426eac32accd();
}

function private function_731c426eac32accd() {
  level endon(#"game_ended");
  level endon(#"hash_16d41f2a462da0c2");

  while(true) {
    if(level.var_b4520e55f95bf48a.currentowner && !level.var_b4520e55f95bf48a.currentowner.extracted) {
      if(level.var_3ab868e0777b2962.objectiveonentity) {
        objective_onentity(level.var_b4520e55f95bf48a.objidnum, level.var_b4520e55f95bf48a.currentowner);
      } else {
        objective_position(level.var_b4520e55f95bf48a.objidnum, level.var_b4520e55f95bf48a.currentowner.origin);
      }
    } else if(level.var_b4520e55f95bf48a.scriptable) {
      objective_position(level.var_b4520e55f95bf48a.objidnum, level.var_b4520e55f95bf48a.scriptable.origin);
    } else {
      objidpoolmanager::returnobjectiveid(level.var_b4520e55f95bf48a.objidnum);
      return;
    }

    objective_ping(level.var_b4520e55f95bf48a.objidnum);
    wait level.var_3ab868e0777b2962.pingdelay;
  }
}

function function_cb7c3412ac32b9b9(origin) {
  anyone = level.players[0];
  anyone function_bd2331ede95cc25a("init", origin);
}

function private function_442d479723b5162b(origin) {
  anyone = level.players[0];
  anyone function_bd2331ede95cc25a("spawned", origin);
}

function private function_5eb4077427916e2f(player) {
  player function_bd2331ede95cc25a("pickup", player.origin);
}

function private function_fc282487f8790106(player, var_ac04173567e15761) {
  player function_bd2331ede95cc25a("drop", player.origin, var_ac04173567e15761);
}

function private function_bd2331ede95cc25a(type, position, var_ac04173567e15761 = 0) {
  eventparams = [];
  eventparams[eventparams.size] = "event_type";
  eventparams[eventparams.size] = type;
  assert(isstring(eventparams[eventparams.size - 1]));
  eventparams[eventparams.size] = "team_name";
  eventparams[eventparams.size] = self.team;
  assert(isstring(eventparams[eventparams.size - 1]));
  eventparams[eventparams.size] = "playlist_name";
  eventparams[eventparams.size] = getplaylistname();
  assert(isstring(eventparams[eventparams.size - 1]));
  eventparams[eventparams.size] = "circle_index";
  eventparams[eventparams.size] = getcircleindex();
  assert(isnumber(eventparams[eventparams.size - 1]));
  eventparams[eventparams.size] = "map_name";
  eventparams[eventparams.size] = level.mapname;
  assert(isstring(eventparams[eventparams.size - 1]));
  eventparams[eventparams.size] = "position_x";
  eventparams[eventparams.size] = position[0];
  assert(isnumber(eventparams[eventparams.size - 1]));
  eventparams[eventparams.size] = "position_y";
  eventparams[eventparams.size] = position[1];
  assert(isnumber(eventparams[eventparams.size - 1]));
  eventparams[eventparams.size] = "position_z";
  eventparams[eventparams.size] = position[2];
  assert(isnumber(eventparams[eventparams.size - 1]));
  eventparams[eventparams.size] = "owner_killed";
  eventparams[eventparams.size] = var_ac04173567e15761;
  assert(function_597c80f6ebd47376(eventparams[eventparams.size - 1]));
  self dlog_recordplayerevent("dlog_event_br_weapon_case", eventparams);
}

function private getcircleindex() {
  circleindex = -1;

  if(isDefined(level.br_circle) && isDefined(level.br_circle.circleindex)) {
    circleindex = level.br_circle.circleindex;
  }

  return circleindex;
}

function private function_597c80f6ebd47376(value) {
  return isnumber(value) && (value == 1 || value == 0);
}