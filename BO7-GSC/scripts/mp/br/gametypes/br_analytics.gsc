/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_analytics.gsc
****************************************************/

#using scripts\mp\br\gametypes\br_gulag.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2444b97a3516cbb0;
#using scripts\mp\br\gametypes\br_strongholds.gsc;
#using script_26ccbfe3954cacf4;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\currency.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_elite_broken_arrow.gsc;
#using script_6995a3eb7d571a9f;
#using script_7381472113d2aa0b;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\ai_fortress;
#using scripts\mp\armor;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\gamescore;
#using scripts\mp\loot\common_item_ammo;
#using scripts\mp\matchdata;
#using scripts\mp\poi;
#using scripts\mp\supers;
#using scripts\mp\team_assimilation;

#namespace br_analytics;

function branalytics_init() {
  if(isDefined(level.matchdata_br_onmatchstart)) {
    return;
  }

  if(false) {
    return;
  }

  if(!branalytics_validation()) {
    return;
  }

  utility::registersharedfunc(#"analytics", #"agent_alloc", &function_23f12d9752a5ffac);
  utility::registersharedfunc(#"analytics", #"agent_spawn", &function_678567c990494032);
  utility::registersharedfunc(#"analytics", #"agent_killed", &function_4abae0b31fa92566);
  utility::registersharedfunc(#"analytics", #"branalytics_xpearned", &function_d835cd7af2ad595c);
  callback::add(#"br_circle_closed", &function_8f374dc9989d5f5d);
  level.branalytics_enabled = istrue(level.var_1d0723ba4b98bfcd);
  level.matchdata_br_onmatchstart = &onmatchstartbr;
  level.delayedeventtypes = [];
  level.var_e83383d9616d93e3 = getdvarint(@ "hash_6169803d232444ff", 0);

  if(true) {
    level.var_e83383d9616d93e3 = 1;
    analyticsreset();
  }

  level thread function_9897f61794f65a6d();
  level thread function_234f492fa918bf26();
  level thread function_9e7bb75b3cafcae5();
  level thread function_3788dfc460cd62b4();
}

function function_c4a53a0ca37c9a7(info, var_5c371065f365077d) {
  if(isdedicatedserver()) {
    setDvar(@ "hash_bd87b6ef2da571db", info);
  }

  if(var_5c371065f365077d) {
    logstring("[KEY_MOMENT] " + info);
  }
}

function function_9e7bb75b3cafcae5() {
  level endon(#"game_ended");
  wait 0.1;

  if(!level.skipprematch) {
    function_c4a53a0ca37c9a7("prematch_waiting");
    level waittill(#"match_start_timer_beginning");
    wait 1;
    function_c4a53a0ca37c9a7("prematch_countdown begin", 1);

    while(isDefined(level.matchcountdowntime)) {
      function_c4a53a0ca37c9a7("prematch_countdown " + level.matchcountdowntime);
      wait 1;
    }
  }

  if(!level.br_infils_disabled) {
    function_c4a53a0ca37c9a7("prematch_cinematic begin", 1);
    wait 2;

    while(level.infilcinematicactive) {
      wait 1;
    }

    function_c4a53a0ca37c9a7("prematch_cinematic end", 1);
    wait 1;
    level notify(#"hash_cdd648dc437b163b");
  }

  logstring("[KEY_MOMENT] Infil Sequence Done");

  while(true) {
    circleindex = 0;
    aliveplayers = 0;
    alivesquads = 0;

    foreach(team in level.teamnamelist) {
      teamplayers = teams::getteamdata(team, "aliveCount");

      if(teamplayers > 0) {
        aliveplayers += teamplayers;
        alivesquads += 1;
      }
    }

    if(isDefined(level.br_circle) && isDefined(level.br_circle.circleindex)) {
      circleindex = level.br_circle.circleindex;
    }

    info = "circle=" + circleindex + " alive=" + aliveplayers + " squads=" + alivesquads;
    function_c4a53a0ca37c9a7(info);
    wait 10;
  }
}

function function_2f67e414d20d202f() {
  level endon(#"hash_d29f423fbf521c54");
  level waittill(#"br_ending_start");
  function_c4a53a0ca37c9a7("game_ended, watching exfil", 1);
}

function function_3788dfc460cd62b4() {
  level thread function_2f67e414d20d202f();
  level waittill(#"game_ended");
  function_c4a53a0ca37c9a7("game_ended, watching final kill", 1);
  wait 1.5;
  function_c4a53a0ca37c9a7("game_ended, watching splash", 1);

  if(isDefined(level.br_ending_delay)) {
    wait level.br_ending_delay;
  }

  level waittill(#"hash_e63ef957d95a4e6c");
  function_c4a53a0ca37c9a7("game_ended, round_end_finished", 1);
  level waittill(#"hash_d29f423fbf521c54");
  function_c4a53a0ca37c9a7("game_ended, game_cleanup", 1);
}

function function_234f492fa918bf26() {
  level endon(#"game_ended");

  if(!isdedicatedserver()) {
    return;
  }

  level waittill(#"hash_cdd648dc437b163b");
  wait 45;
  function_3448f4d1cf3a201f("br_peak", 30);
  wait 31;
  maxplayers = getdvarint(@ "party_maxplayers", 0);
  playercount = level.players.size;

  if(playercount > maxplayers - 20 || getdvarint(@ "hash_cd9d15d61f6e2380", 0) > 0) {
    runjqprofile("br_peak", 1);
    wait 2;
  }

  if(getdvarint(@ "br_endmatchaftercapture", 0) > 0 && isDefined(level.var_861afd6b8f08f49a)) {
    logstring("br_endMatchAfterCapture");
    self thread[[level.var_861afd6b8f08f49a]](level.brgametype.firstteam, game["end_reason"]["objective_completed"]);
  }
}

function function_9897f61794f65a6d() {
  level endon(#"game_ended");
  level waittill(#"prematch_done");
  level.branalytics_enabled = 1;
  humans = 0;
  bots = 0;
  headless = 0;

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(isbot(player) || istestclient(player) || player manager::isuibot()) {
      bots += 1;
      _branalytics_addevent("player_spawned", player getorigin(), 0, "", player);
      continue;
    }

    if(player isplayerheadless()) {
      headless += 1;
      _branalytics_addevent("player_spawned", player getorigin(), 13, "", player);
      continue;
    }

    humans += 1;
    _branalytics_addevent("player_spawned", player getorigin(), 0, "", player);
  }

  logstring("[KEY_MOMENT] Prematch Done");
  logstring("=============================================");
  logstring("bots = " + bots);
  logstring("headless = " + headless);
  logstring("humans = " + humans);
  logstring("uiBot= " + manager::function_6f7e22d4e6adac55());
  logstring("=============================================");
  timenow = _branalytics_geteventtimestamp();
  function_974554b1c5fb54d7("prematch_done", (0, 0, 0), 0, int(timenow), "", -1);
  var_f16dc746806972db = -3;

  if(isDefined(level.br_level) && isDefined(level.br_level.br_circlecenters)) {
    time = timenow;
    circlecount = level.br_level.br_circleradii.size;
    multicirclecount = br_circle_util::function_7c3401c47d505872();
    _branalytics_addevent("multiCircleCount", (0, 0, 0), multicirclecount);

    for(circleindex = 0; circleindex < circlecount - 1; circleindex++) {
      radius = level.br_level.br_circleradii[circleindex];
      timedelay = level.br_level.br_circledelaytimes[circleindex] * 1000;
      timeclose = level.br_level.br_circleclosetimes[circleindex] * 1000;
      function_974554b1c5fb54d7("circleTime", (0, 0, 0), 0, int(time), "c" + string(circleindex), var_f16dc746806972db);

      if(multicirclecount > 0) {
        for(i = 0; i < multicirclecount; i++) {
          timemulti = time;
          origin = level.br_multi_circle.circles[i].circlecenters[circleindex];
          function_974554b1c5fb54d7("circle" + string(i), origin, int(radius), int(timemulti), "start", var_f16dc746806972db - i);
          timemulti += timedelay;
          function_974554b1c5fb54d7("circle" + string(i), origin, int(radius), int(timemulti), "close", var_f16dc746806972db - i);
        }

        time += timedelay;
        time += timeclose;
        continue;
      }

      origin = level.br_level.br_circlecenters[circleindex];

      if(isDefined(timedelay) && isDefined(timeclose)) {
        function_974554b1c5fb54d7("circle", origin, int(radius), int(time), "start", var_f16dc746806972db);
        time += timedelay;
        function_974554b1c5fb54d7("circle", origin, int(radius), int(time), "close", var_f16dc746806972db);
        time += timeclose;
      }
    }
  }

  thread function_208a60c964dfc6fe();
}

function function_208a60c964dfc6fe() {
  level endon(#"game_ended");

  if(!getdvarint(@ "hash_bf9f0bb802285117", 1)) {
    return;
  }

  var_e817b2ec03173f98 = getdvarint(@ "hash_e1eaeff3e2aacceb", 20);

  while(true) {
    waitframe();
    var_f2a4dde4f7937ba6 = var_e817b2ec03173f98 / maxint(level.players.size, 1);

    foreach(player in level.players) {
      if(isalive(player)) {
        branalytics_inventory_snapshot(player, "heartbeat");
      }

      wait var_f2a4dde4f7937ba6;
    }
  }
}

function _branalytics_addeventallowed() {
  if(!branalytics_validation()) {
    return false;
  }

  return istrue(level.branalytics_enabled);
}

function _branalytics_geteventtimestamp() {
  time = gettime();
  return time;
}

function function_974554b1c5fb54d7(type, origin, state, time, data, entnum) {
  if(!level.branalytics_enabled) {
    return;
  }

  if(!isstring(data)) {
    data = "";
  }

  if(true) {
    if(!isDefined(level.var_5a663f72a5c0469a)) {
      level.var_5a663f72a5c0469a = [];
      level.var_3afd1e6062ee5b18 = [];
      level.var_3afd1e6062ee5b18["breadcrumb"] = 1;
      level.var_3afd1e6062ee5b18["playerCount"] = 1;
      level.var_3afd1e6062ee5b18["multiCircleCount"] = 1;
      level.var_3afd1e6062ee5b18["player_spawned"] = 1;
      level.var_3afd1e6062ee5b18["prematch_done"] = 1;
      level.var_3afd1e6062ee5b18["dropkit"] = 1;
      level.var_3afd1e6062ee5b18["bonusXpDebug"] = 1;
      level.var_3afd1e6062ee5b18["xp_event_brWeaponXp"] = 1;
      level.var_3afd1e6062ee5b18["gulag_end"] = 1;
      level.var_3afd1e6062ee5b18["vehicle"] = 1;
      level.var_3afd1e6062ee5b18["kiosk"] = 1;
      level.var_3afd1e6062ee5b18["mission"] = 1;
      level.var_3afd1e6062ee5b18["agent_spawn"] = 1;
      level.var_3afd1e6062ee5b18["agent_alloc"] = 1;
      level.var_3afd1e6062ee5b18["unlock_all_blacksite_doors"] = 1;
      level.var_3afd1e6062ee5b18["fortress_rejected"] = 1;
      level.var_3afd1e6062ee5b18["fortress_loot_zone"] = 1;
      level.var_3afd1e6062ee5b18["fortress_undefined_zonebounds"] = 1;
      level.var_3afd1e6062ee5b18["circle"] = 1;
      level.var_3afd1e6062ee5b18["circle0"] = 1;
      level.var_3afd1e6062ee5b18["circle1"] = 1;
      level.var_3afd1e6062ee5b18["circle2"] = 1;
    }

    dpincluded = !isDefined(level.var_3afd1e6062ee5b18[type]);
    var_af225b62480e92f4 = 0;
    var_1bd38b7c1c8d562e = 0;
    var_2ac41bce80cebc44 = 0;
    var_6d01858ade3ad69e = 0;

    if(dpincluded) {
      if(!isDefined(level.var_5a663f72a5c0469a[type])) {
        var_af225b62480e92f4 = 1;
        neweventtype = spawnStruct();
        neweventtype.index = level.var_5a663f72a5c0469a.size;
        neweventtype.datatypes = [];
        neweventtype.var_3ffc09b36b288eb2 = 0;
        level.var_5a663f72a5c0469a[type] = neweventtype;
      }

      dptype = level.var_5a663f72a5c0469a[type];
      var_6d01858ade3ad69e = dptype.index;

      if(data != "") {
        if(!isDefined(dptype.datatypes[data])) {
          var_2ac41bce80cebc44 = 1;
          dptype.datatypes[data] = dptype.var_3ffc09b36b288eb2;
          dptype.var_3ffc09b36b288eb2 += 1;
        }

        var_1bd38b7c1c8d562e = dptype.datatypes[data];
      }
    }

    analyticsaddevent(origin, type, state, time, data, entnum, dpincluded, var_6d01858ade3ad69e, var_af225b62480e92f4, var_1bd38b7c1c8d562e, var_2ac41bce80cebc44);
  }

  if(0 && type != "breadcrumb") {
    logstring("[GAE]," + time + "," + entnum + "," + origin[0] + "," + origin[1] + "," + type + "," + state + "," + data);
  }
}

function _branalytics_addevent(type, origin, state, data, ent) {
  if(!_branalytics_addeventallowed()) {
    return;
  }

  if(!isDefined(origin)) {
    origin = (0, 0, 0);
  }

  if(!isDefined(state)) {
    state = 0;
  }

  if(!isDefined(data)) {
    data = "";
  }

  entnum = isDefined(ent) ? ent getentitynumber() : -1;
  time = _branalytics_geteventtimestamp();
  function_974554b1c5fb54d7(type, origin, state, time, data, entnum);

  if(isDefined(ent)) {
    ent function_b0da78f7298f9896(time);
  }
}

function function_8158a1a8b4e6ce48(type, ent) {
  if(!isDefined(ent)) {
    return;
  }

  _branalytics_addevent(type, ent.origin, 0, "", ent);
}

function function_c0b2fd4f1305c12b(type, ent, state, data) {
  if(!isDefined(ent)) {
    return;
  }

  _branalytics_addevent(type, ent.origin, state, data, ent);
}

function _branalytics_addeventdelayed(type, origin, ent, data) {
  assert(isDefined(level.delayedeventtypes));
  assert(isDefined(type));
  assert(isDefined(origin));
  assert(isDefined(ent));

  if(!isDefined(type)) {
    type = "undefined";
  }

  if(!isDefined(origin)) {
    origin = (0, 0, 0);
  }

  if(!isDefined(data)) {
    data = "";
  }

  if(!isDefined(level.delayedeventtypes[type])) {
    level.delayedeventtypes[type] = [];
  }

  evt = spawnStruct();
  evt.type = type;
  evt.origin = origin;
  evt.ent = ent;
  evt.data = data;
  evt.state = 0;
  evt.time = _branalytics_geteventtimestamp();
  evtindex = level.delayedeventtypes[type].size;
  level.delayedeventtypes[type][evtindex] = evt;
}

function branalytics_seteventdelayedstate(type, ent, state) {
  if(!(isDefined(type) && isDefined(ent) && isDefined(level.delayedeventtypes[type]))) {
    return;
  }

  foreach(evt in level.delayedeventtypes[type]) {
    if(evt.ent == ent) {
      evt.time = _branalytics_geteventtimestamp();
      evt.state = state;
      return;
    }
  }
}

function branalytics_validation() {
  return isbrgamemode();
}

function branalytics_equipmentuse(player, objweapon, item_type) {
  if(!branalytics_validation()) {
    return;
  }

  equipmentname = objweapon.basename;
  assert(isstring(equipmentname));

  if(function_97de808fe549b3b7()) {
    player function_ad05aed95a44741e(-5131939735000893127, [11: item_type, 10: equipmentname, 9: level.br_circle.circleindex ?? -1, 8: utility::getplayeryaw(player), 7: utility::getplayerpitch(player), 6: player.origin[2], 5: player.origin[1], 4: player.origin[0]]);
  } else {
    player dlog_recordplayerevent("dlog_event_br_equipment_use", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "item_name", equipmentname, "item_type", item_type]);
  }

  _branalytics_addevent("equipment_use", player.origin, 0, equipmentname, player);
}

function branalytics_down(attacker, victim, objweapon, deathtype, meansofdeath) {
  if(!branalytics_validation()) {
    return;
  }

  if(isagent(attacker)) {
    id = attacker getentitynumber();
    function_c0b2fd4f1305c12b("down_by_agent", victim, id, deathtype);
    return;
  }

  if(!isent(attacker) || !isPlayer(attacker)) {
    attacker_weapon_name = "world";
    attacker = victim;
  } else if(isDefined(objweapon)) {
    attacker_weapon_name = objweapon.basename;
  } else {
    attacker_weapon = attacker getcurrentweapon();
    attacker_weapon_name = attacker_weapon.basename;
  }

  assert(isstring(attacker_weapon_name));
  victim_weapon = player::isinlaststand(victim) && isDefined(victim.laststandoldweaponobj) ? victim.laststandoldweaponobj : victim.lastweaponused;
  victim_weapon_name = isDefined(victim_weapon) ? victim_weapon.basename : "";
  assert(isstring(victim_weapon_name));
  var_71c9ca189a11eb61 = attacker getclientomnvar("ui_br_objective_index");

  if(!isDefined(var_71c9ca189a11eb61)) {
    var_126a5ca1042827a4 = "none";
  } else {
    var_126a5ca1042827a4 = tablelookup("mp/brmissions.csv", 0, var_71c9ca189a11eb61, 1);
  }

  var_71c9ca189a11eb61 = victim getclientomnvar("ui_br_objective_index");

  if(!isDefined(var_71c9ca189a11eb61)) {
    var_a999503a94e0d06d = "NONE";
  } else {
    var_a999503a94e0d06d = tablelookup("mp/brmissions.csv", 0, var_71c9ca189a11eb61, 1);
  }

  teammates = teams::getfriendlyplayers(victim.team, 1);
  closestdistance = 2147483647;

  foreach(teammate in teammates) {
    if(teammate == victim) {
      continue;
    }

    dist = distance(victim.origin, teammate.origin);

    if(dist < closestdistance || closestdistance == 2147483647) {
      closestdistance = dist;
    }
  }

  currentxp = victim.pers["summary"]["xp"];

  if(isDefined(currentxp)) {
    xp_earned = currentxp - victim.pers["telemetry"].life.var_cf1e1f502926dd46;
  } else {
    xp_earned = 0;
  }

  attackerloadoutperks = attacker getloadoutperks();
  var_7690b6cb9fc8d973 = victim getloadoutperks();

  if(function_97de808fe549b3b7()) {
    var_cab3c3aa8a3c14c1 = [6: attacker.var_6a9beffd53fe9b87 ?? [], 5: attacker.var_af6bc38331c414d ?? [], 4: attacker function_c939268adb80782c(), attackerloadoutperks[2] ?? "", 2: attackerloadoutperks[1] ?? "", 1: attackerloadoutperks[0] ?? ""];
    var_ab19130b503b0a7e = [6: victim.var_6a9beffd53fe9b87 ?? [], 5: victim.var_af6bc38331c414d ?? [], 4: victim function_c939268adb80782c(), var_7690b6cb9fc8d973[2] ?? "", 2: var_7690b6cb9fc8d973[1] ?? "", 1: var_7690b6cb9fc8d973[0] ?? ""];
    attacker function_ad05aed95a44741e(-2998049597667655650, [25: xp_earned, 24: int(closestdistance), 23: meansofdeath, 22: deathtype, 21: var_a999503a94e0d06d, 20: victim_weapon_name, 19: utility::getplayeryaw(victim), 18: utility::getplayerpitch(victim), 17: victim.origin[2], 16: victim.origin[1], 15: victim.origin[0], 14: var_126a5ca1042827a4, 13: attacker_weapon_name, 12: level.br_circle.circleindex ?? -1, 11: utility::getplayeryaw(attacker), 10: utility::getplayerpitch(attacker), 9: attacker.origin[2], 8: attacker.origin[1], 7: attacker.origin[0], 6: var_ab19130b503b0a7e, 5: var_cab3c3aa8a3c14c1, 4: victim]);
  } else {
    var_cab3c3aa8a3c14c1 = ["loadout_perk_1", attackerloadoutperks[0] ?? "", "loadout_perk_2", attackerloadoutperks[1] ?? "", "loadout_perk_3", attackerloadoutperks[2] ?? "", "wildcard_perk", attacker function_c939268adb80782c(), "loot_perks", attacker.var_af6bc38331c414d ?? [], "field_guides", attacker.var_6a9beffd53fe9b87 ?? []];
    var_ab19130b503b0a7e = ["loadout_perk_1", var_7690b6cb9fc8d973[0] ?? "", "loadout_perk_2", var_7690b6cb9fc8d973[1] ?? "", "loadout_perk_3", var_7690b6cb9fc8d973[2] ?? "", "wildcard_perk", victim function_c939268adb80782c(), "loot_perks", victim.var_af6bc38331c414d ?? [], "field_guides", victim.var_6a9beffd53fe9b87 ?? []];
    attacker dlog_recordplayerevent("dlog_event_br_down", ["victim", victim, "attacker_perks", var_cab3c3aa8a3c14c1, "victim_perks", var_ab19130b503b0a7e, "attacker" + "_x", attacker.origin[0], "attacker" + "_y", attacker.origin[1], "attacker" + "_z", attacker.origin[2], "attacker" + "_pitch", utility::getplayerpitch(attacker), "attacker" + "_yaw", utility::getplayeryaw(attacker), "circle_index", level.br_circle.circleindex ?? -1, "attacker_weapon", attacker_weapon_name, "attacker_active_mission", var_126a5ca1042827a4, "victim" + "_x", victim.origin[0], "victim" + "_y", victim.origin[1], "victim" + "_z", victim.origin[2], "victim" + "_pitch", utility::getplayerpitch(victim), "victim" + "_yaw", utility::getplayeryaw(victim), "victim_weapon", victim_weapon_name, "victim_active_mission", var_a999503a94e0d06d, "death_type", deathtype, "means_of_death", meansofdeath, "closest_victim_teammate_distance", int(closestdistance), "xp_earned", xp_earned]);
  }

  function_c0b2fd4f1305c12b("down", victim, analytics::_getdeathstatecode(deathtype), attacker_weapon_name);
  function_f36588b74135d9f4(attacker, victim);
}

function private function_f36588b74135d9f4(attacker, victim) {
  isplayeringulag = attacker br_public::isplayerinorgoingtogulag();

  if(isplayeringulag) {
    return;
  }

  var_261eb58f4e03e1c1 = getclosestpointonnavmesh(attacker.origin);
  var_16a0e2f1a2fbbfe3 = 0;

  if(var_261eb58f4e03e1c1[2] >= attacker.origin[2] + 60) {
    var_16a0e2f1a2fbbfe3 = 1;
  }

  if(!var_16a0e2f1a2fbbfe3) {
    return;
  }

  var_e19d3f45bafc368f = br_public::function_5d8b60a1b01b8249();
  var_b5b42f7b65eecf19 = br_public::function_b4d14b7b48e551af();
  origin = (attacker.origin[0], attacker.origin[1], var_e19d3f45bafc368f);
  end = (attacker.origin[0], attacker.origin[1], var_b5b42f7b65eecf19);
  var_69fd22f9e720e316 = 10;
  contents = trace::create_contents(1, 1, 1, 0, 0, 1, 0, 1, 1, 1, 1);
  ignoreents = undefined;
  results = trace::sphere_trace_get_all_results(origin, end, var_69fd22f9e720e316, ignoreents, contents);

  if(false) {
    line(origin, end, (1, 1, 1), 1, 0, 2000);

    foreach(result in results) {
      if(result["<dev string:x24>"]) {
        sphere(result["<dev string:x24>"], 5, (1, 0.64, 0), 0, 2000);
      }
    }
  }

  attacker function_47e0389c871b2bfd(victim, results);
}

function private function_47e0389c871b2bfd(victim, results) {
  attacker = self;
  var_9d615602afceee65 = attacker.origin[2] + 60;
  var_6cd07cbd2ef64d70 = 0;
  var_a0a0f5a65802fe10 = 0;
  var_dd15550a78aab0 = "";
  var_ec85c71db616a5c4 = "";

  foreach(result in results) {
    if(!result["position"]) {
      continue;
    }

    surfacetype = result["surfaceflags"] ? physics_getsurfacetypefromflags(result["surfaceflags"]) : undefined;
    var_9b31753aa2faa7d6 = surfacetype ? surfacetype["name"] : "none";

    if(result["position"][2] > var_9d615602afceee65) {
      var_6cd07cbd2ef64d70++;
      var_dd15550a78aab0 += var_9b31753aa2faa7d6 + ",";
      continue;
    }

    var_a0a0f5a65802fe10++;
    var_ec85c71db616a5c4 += var_9b31753aa2faa7d6 + ",";
  }

  eventparams = ["attacker_x", attacker.origin[0] ?? 0, "attacker_y", attacker.origin[1] ?? 0, "attacker_z", attacker.origin[2] ?? 0, "is_attacker_freefalling", attacker isinfreefall() ?? -1, "is_attacker_in_water", attacker isswimming() ?? -1, "is_attacker_hanging", attacker ishanging() ?? -1, "is_attacker_parachuting", attacker isparachuting() ?? -1, "is_attacker_jumping", attacker isjumping() ?? -1, "is_attacker_in_vehicle", attacker vehicle::is_in_vehicle(1) ?? -1, "victim_x", victim.origin[0] ?? 0, "victim_y", victim.origin[1] ?? 0, "victim_z", victim.origin[2] ?? 0, "trace_result_above", var_6cd07cbd2ef64d70 + ":" + var_dd15550a78aab0 ?? "", "trace_result_below", var_a0a0f5a65802fe10 + ":" + var_ec85c71db616a5c4 ?? "", "playlist_name", getplaylistname() ?? ""];
  attacker dlog_recordplayerevent("dlog_event_br_anticheat_suspicious_under_map_kill", eventparams);
}

function private getloadoutperks() {
  var_d729a2def84cf0f6 = [];
  defaultperks = class::function_c8d9816a5c9f1f97(self);

  if(isDefined(self.loadoutperks)) {
    foreach(perk in self.loadoutperks) {
      if(isDefined(level.cacperks[perk]) && !arraycontains(defaultperks, perk)) {
        var_d729a2def84cf0f6[var_d729a2def84cf0f6.size] = perk;
      }
    }
  }

  return var_d729a2def84cf0f6;
}

function branalytics_revive(reviver, revivee) {
  if(!branalytics_validation()) {
    return;
  }

  reviver dlog_recordplayerevent("dlog_event_br_revive", ["revivee", revivee, "reviver" + "_x", reviver.origin[0], "reviver" + "_y", reviver.origin[1], "reviver" + "_z", reviver.origin[2], "reviver" + "_pitch", utility::getplayerpitch(reviver), "reviver" + "_yaw", utility::getplayeryaw(reviver), "circle_index", level.br_circle.circleindex ?? -1, "revivee" + "_x", revivee.origin[0], "revivee" + "_y", revivee.origin[1], "revivee" + "_z", revivee.origin[2], "revivee" + "_pitch", utility::getplayerpitch(revivee), "revivee" + "_yaw", utility::getplayeryaw(revivee)]);
  function_8158a1a8b4e6ce48("revive", revivee);
}

function branalytics_selfrevive(revivee) {
  if(!branalytics_validation()) {
    return;
  }

  revivee dlog_recordplayerevent("dlog_event_br_selfrevive", ["revivee" + "_x", revivee.origin[0], "revivee" + "_y", revivee.origin[1], "revivee" + "_z", revivee.origin[2], "revivee" + "_pitch", utility::getplayerpitch(revivee), "revivee" + "_yaw", utility::getplayeryaw(revivee), "circle_index", level.br_circle.circleindex ?? -1]);
  function_8158a1a8b4e6ce48("selfRevive", revivee);
}

function branalytics_secondwind(revivee, laststandattacker, victim, meansofdeath, weaponname, laststandmeansofdeath, laststandweaponname, var_8bdbcd3d7da5ab82, var_52b8bcac39b24683, bbledout, var_b717015fd4296ea6) {
  if(!branalytics_validation()) {
    return;
  }

  revivee dlog_recordplayerevent("dlog_event_br_secondwind", ["lastStandAttacker", laststandattacker, "victim", victim, "revivee" + "_x", revivee.origin[0], "revivee" + "_y", revivee.origin[1], "revivee" + "_z", revivee.origin[2], "revivee" + "_pitch", utility::getplayerpitch(revivee), "revivee" + "_yaw", utility::getplayeryaw(revivee), "circle_index", level.br_circle.circleindex ?? -1, "laststandattacker" + "_x", laststandattacker.origin[0], "laststandattacker" + "_y", laststandattacker.origin[1], "laststandattacker" + "_z", laststandattacker.origin[2], "laststandattacker" + "_pitch", utility::getplayerpitch(laststandattacker), "laststandattacker" + "_yaw", utility::getplayeryaw(laststandattacker), "victim" + "_x", victim.origin[0], "victim" + "_y", victim.origin[1], "victim" + "_z", victim.origin[2], "victim" + "_pitch", utility::getplayerpitch(victim), "victim" + "_yaw", utility::getplayeryaw(victim), "only_cleanup", var_8bdbcd3d7da5ab82, "only_downed", var_52b8bcac39b24683, "bled_out", bbledout, "downed_seconds", var_b717015fd4296ea6, "means_of_death", meansofdeath ?? "", "weapon_name", weaponname ?? "", "laststand_means_of_death", laststandmeansofdeath ?? "", "laststand_weapon_name", laststandweaponname ?? ""]);
  function_8158a1a8b4e6ce48("secondWind", revivee.origin);
}

function branalytics_deployallowed() {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_deploy_allowed", []);
}

function branalytics_deploytriggered(player) {
  if(!branalytics_validation()) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_br_deploy_triggered", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1]);
}

function function_253a50887835eec2(player, var_1db4f479a1d154cb) {
  player.endmatchstats["lastLandingSpot"] = player.origin;
  player dlog_recordplayerevent("dlog_event_br_spawn_landing", ["respawned_time", var_1db4f479a1d154cb.var_8fd10014ac3ba4ca ?? 0, "landed_time", gettime(), "reason_respawn", var_1db4f479a1d154cb.var_61fcc36dd6d1ac26 ?? "none", "respawn_x", var_1db4f479a1d154cb.var_efb8b749d47f3bd1 ?? -1, "respawn_y", var_1db4f479a1d154cb.var_efb8b649d47f399e ?? -1, "respawn_z", var_1db4f479a1d154cb.var_efb8b549d47f376b ?? -1, "recent_attacker_size", player.recentattackers.size ?? -1, "land_x", player.origin[0] ?? 0, "land_y", player.origin[1] ?? 0, "land_z", player.origin[2] ?? 0, "start_health", var_1db4f479a1d154cb.starthealth ?? -1, "start_armor", var_1db4f479a1d154cb.var_24066d984c95e21d ?? -1, "end_health", player.health ?? -1, "end_armor", player.armorhealth ?? -1, "circle_index", level.br_circle.circleindex ?? -1, "map_name", game_utility::getmapname() ?? "", "playlist_id", getplaylistid(), "playlist_name", getplaylistname()]);
}

function branalytics_landing(player) {
  if(!branalytics_validation()) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_br_deploy_land", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1]);
  function_8158a1a8b4e6ce48("land", player);
}

function branalytics_playercount(playercount) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("playerCount", (0, 0, 0), 0, playercount);
}

function branalytics_lootpickup(player, scriptablename, amount) {
  if(!branalytics_validation()) {
    return;
  }

  assert(isstring(scriptablename));
  assert(isint(amount));
  player dlog_recordplayerevent("dlog_event_br_loot_pickup", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "item_name", scriptablename, "amount", amount]);
  function_c0b2fd4f1305c12b("loot_pickup", player, amount, scriptablename);
}

function branalytics_lootdrop(player, itemtype, var_c38c5b063df2473c, amount) {
  if(!branalytics_validation()) {
    return;
  }

  assert(isstring(itemtype));
  var_c38c5b063df2473c = istrue(var_c38c5b063df2473c);
  assert(isint(var_c38c5b063df2473c));
  assert(isint(amount));
  player dlog_recordplayerevent("dlog_event_br_loot_drop", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "item_name", itemtype, "is_drop_from_weapon_switch", var_c38c5b063df2473c, "amount", amount]);
  function_c0b2fd4f1305c12b("loot_drop", player, amount, itemtype);
}

function function_c6ed0838e835cb05() {
  var_8ebacffc3bfbb6d3 = getdvarint(@ "hash_54fdb5d3a5fb94ab", 0) == 1;

  if(!var_8ebacffc3bfbb6d3) {
    return;
  }

  var_9b3e53b654b642c7 = getdvarint(@ "hash_918e9ae29c62f107", 1000);
  var_146ccb936c6e89fa = getdvarint(@ "hash_123fb8393a3fe2b4", 30000);
  level waittill(#"br_c130_left_bounds");
  var_a77c7c4d92e0baa3 = 5;
  var_e636704c3d767ca2 = 0.5;
  var_4a04eefe9f657700 = throttle::function_ac02df3f2e81cbab("player_proximity_tracking", var_a77c7c4d92e0baa3, undefined, var_e636704c3d767ca2);

  foreach(player in level.players) {
    if(!isPlayer(player) || isbot(player) || istestclient(player) || player isplayerheadless()) {
      continue;
    }

    player thread function_46867c1aed655466(var_4a04eefe9f657700, var_9b3e53b654b642c7, var_146ccb936c6e89fa);
    throttle::function_706ed379a3746335(var_4a04eefe9f657700);
  }
}

function function_46867c1aed655466(var_4a04eefe9f657700, var_9b3e53b654b642c7, var_146ccb936c6e89fa) {
  player = self;
  player endon(#"disconnect");

  while(true) {
    while(player br_public::isplayerinorgoingtogulag() || !isalive(player)) {
      wait 3;
    }

    if(!isDefined(player)) {
      return;
    }

    nearbyplayers = function_6a293b884c444a20(level.players, player.origin, var_9b3e53b654b642c7);

    if(isDefined(player.var_7ad5065024752863)) {
      foreach(var_a8ecc40df37f4d26 in player.var_7ad5065024752863) {
        if(arraycontains(nearbyplayers, var_a8ecc40df37f4d26) && isalive(player) && isalive(var_a8ecc40df37f4d26)) {
          continue;
        }

        player notify(#"hash_c61a186ae4716143", var_a8ecc40df37f4d26);
      }
    }

    foreach(nearbyplayer in nearbyplayers) {
      if(!isPlayer(nearbyplayer) || !isalive(nearbyplayer) || player.team == nearbyplayer.team || nearbyplayer br_public::isplayerinorgoingtogulag()) {
        continue;
      }

      if(!isDefined(player.var_7ad5065024752863)) {
        player.var_7ad5065024752863 = [];
      }

      if(!isDefined(nearbyplayer.var_7ad5065024752863)) {
        nearbyplayer.var_7ad5065024752863 = [];
      }

      if(!arraycontains(player.var_7ad5065024752863, nearbyplayer) && !arraycontains(nearbyplayer.var_7ad5065024752863, player)) {
        player.var_7ad5065024752863[player.var_7ad5065024752863.size] = nearbyplayer;
        player thread function_ca94084d171af326(nearbyplayer, var_9b3e53b654b642c7, var_146ccb936c6e89fa);

        if(false) {
          iprintlnbold("Player " + player getentitynumber() + " enters proximity range of Player " + nearbyplayer getentitynumber());
        }
      }

      throttle::function_1302aa73badc74f0(var_4a04eefe9f657700);

      if(!isDefined(player)) {
        return;
      }
    }

    throttle::function_706ed379a3746335(var_4a04eefe9f657700);
  }
}

function function_ca94084d171af326(targetenemy, var_9b3e53b654b642c7, var_146ccb936c6e89fa) {
  player = self;
  starttime = gettime();
  var_750beed136ee60f1 = player currency::get_currency_amount("cash") ?? 0;
  var_fb416a0d6b61b69 = targetenemy currency::get_currency_amount("cash") ?? 0;
  var_fa5df757dae79bd9 = player.endmatchstats["kioskRevives"] ?? 0;
  var_a6eff21821c5c021 = targetenemy.endmatchstats["kioskRevives"] ?? 0;

  player thread function_d1aa7901bdc46f34(targetenemy);

  var_a7d67938d68d9a11 = undefined;

  while(var_a7d67938d68d9a11 != targetenemy) {
    if(!isDefined(player)) {
      return;
    }

    player waittill(#"hash_c61a186ae4716143", var_a7d67938d68d9a11);
  }

  if(!isDefined(player)) {
    return;
  }

  duration = gettime() - starttime;

  if(isDefined(targetenemy)) {
    player.var_7ad5065024752863 = arrayremove(player.var_7ad5065024752863, targetenemy);
    var_5064ccb414b5dd5a = targetenemy getentitynumber();
  } else {
    player.var_7ad5065024752863 = function_5713d46873b29625(player.var_7ad5065024752863);
    var_5064ccb414b5dd5a = "";
  }

  if(false) {
    iprintlnbold("Player " + player getentitynumber() + " was within " + var_9b3e53b654b642c7 + " units of Player " + var_5064ccb414b5dd5a + " for " + duration + " ms.");
  }

  if(duration <= var_146ccb936c6e89fa) {
    return;
  }

  var_fa5df757dae79bd9 = (player.endmatchstats["kioskRevives"] ?? 0) - var_fa5df757dae79bd9;
  var_a6eff21821c5c021 = (targetenemy.endmatchstats["kioskRevives"] ?? 0) - var_a6eff21821c5c021;
  player function_258c9bf62e9f28fd(var_9b3e53b654b642c7, var_750beed136ee60f1, var_fa5df757dae79bd9, targetenemy, var_fb416a0d6b61b69, var_a6eff21821c5c021, duration);
}

function function_d1aa7901bdc46f34(targetenemy) {
  if(true) {
    return;
  }

  player = self;

  while(isDefined(player) && isDefined(targetenemy) && arraycontains(player.var_7ad5065024752863, targetenemy)) {
    line(player.origin + (0, 0, 50), targetenemy.origin + (0, 0, 50), (0, 1, 0), 1, 0, 10);

    wait 2;
  }
}

function function_258c9bf62e9f28fd(var_9b3e53b654b642c7, var_750beed136ee60f1, var_fa5df757dae79bd9, targetenemy, var_fb416a0d6b61b69, var_a6eff21821c5c021, duration) {
  player = self;

  if(!isDefined(player)) {
    return;
  }

  eventparams = [];
  eventparams[eventparams.size] = "distance_threshold";
  eventparams[eventparams.size] = var_9b3e53b654b642c7;
  eventparams[eventparams.size] = "player_team";
  eventparams[eventparams.size] = player.team ?? "";
  eventparams[eventparams.size] = "player_starting_money";
  eventparams[eventparams.size] = var_750beed136ee60f1 ?? 0;
  eventparams[eventparams.size] = "player_ending_money";
  var_74a35138fc24d1db = player currency::get_currency_amount("cash");
  eventparams[eventparams.size] = var_74a35138fc24d1db ?? 0;
  eventparams[eventparams.size] = "player_buyback_count";
  eventparams[eventparams.size] = var_fa5df757dae79bd9 ?? 0;
  eventparams[eventparams.size] = "target_uno_id";
  eventparams[eventparams.size] = targetenemy getplayerunoid() ?? "-1";
  eventparams[eventparams.size] = "target_team";
  eventparams[eventparams.size] = targetenemy.team ?? "";
  eventparams[eventparams.size] = "target_starting_money";
  eventparams[eventparams.size] = var_fb416a0d6b61b69 ?? 0;
  eventparams[eventparams.size] = "target_ending_money";
  var_5e207e8aab1496b8 = player currency::get_currency_amount("cash");
  eventparams[eventparams.size] = var_5e207e8aab1496b8 ?? 0;
  eventparams[eventparams.size] = "target_buyback_count";
  eventparams[eventparams.size] = var_a6eff21821c5c021 ?? 0;
  eventparams[eventparams.size] = "duration";
  eventparams[eventparams.size] = duration ?? 0;
  eventparams[eventparams.size] = "circle_index";
  circleindex = level.br_circle.circleindex ?? -1;
  eventparams[eventparams.size] = circleindex;
  player dlog_recordplayerevent("dlog_event_br_anticheat_proximity_tracking", eventparams);
}

function branalytics_gulagstart(player, type) {
  if(!branalytics_validation()) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_br_gulag_start", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "type", type]);
}

function branalytics_gulagend(player, type, arena) {
  if(!branalytics_validation()) {
    return;
  }

  eventref = "none";
  var_2be6f42177474597 = "none";

  if(isDefined(arena)) {
    event = br_gulag::function_bc6aa264f5495083("getEventSettings", arena);

    if(isDefined(event)) {
      eventref = event.ref;
    }
  }

  if(isDefined(arena)) {
    namedarena = br_gulag::function_bc6aa264f5495083("getNamedArenaSettings", arena);

    if(isDefined(namedarena)) {
      var_2be6f42177474597 = namedarena.ref;
    }
  }

  player dlog_recordplayerevent("dlog_event_br_gulag_end", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "type", type, "event", eventref, "named_arena", var_2be6f42177474597, "primary", player.loadoutprimary ?? "", "secondary", player.loadoutsecondary ?? "", "starting_lethal", player.loadoutequipmentprimary ?? "", "starting_tactical", player.loadoutequipmentsecondary ?? "", "pickups", player.var_e47f2b0c6f184dcb ?? 0]);
  function_c0b2fd4f1305c12b("gulag_end", player, 0, type);
}

function function_9270501b07846b57(total_escapee, ladder_kill) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_gulag_ladder_escape_result", ["total_escapee", total_escapee, "ladder_kill", ladder_kill]);
}

function branalytics_respawn(player, var_f2d322e851a3ede3, context) {
  if(!branalytics_validation()) {
    return;
  }

  function_c0b2fd4f1305c12b("respawn", player, var_f2d322e851a3ede3, context);
}

function branalytics_disconnect(player, var_44395f6e53805e0d) {
  function_c0b2fd4f1305c12b("disconnect", player, var_44395f6e53805e0d, "");
}

function function_fee36b475ad2140(player) {
  if(!(isDefined(player.var_138f03c718ddc220) && isDefined(player.var_29d3d6d1ca17b761))) {
    player.var_29d3d6d1ca17b761 = spawnStruct();
  }

  player.var_29d3d6d1ca17b761.loadoutindex = 0;
  player.var_29d3d6d1ca17b761.isdefaultloadout = 0;
  var_85573efda90ebf81 = player.pers["class"];

  if(getsubstr(var_85573efda90ebf81, 0, 7) == "default") {
    player.var_29d3d6d1ca17b761.isdefaultloadout = 1;
    player.var_29d3d6d1ca17b761.loadoutindex = int(getsubstr(var_85573efda90ebf81, 7));
    return;
  }

  if(getsubstr(var_85573efda90ebf81, 0, 6) == "custom") {
    player.var_29d3d6d1ca17b761.loadoutindex = int(getsubstr(var_85573efda90ebf81, 6));
  }
}

function branalytics_dropbagdeployed(player, dropbagpos, dropbagspawntypeenum, crate) {
  if(!branalytics_validation()) {
    return;
  }

  function_fee36b475ad2140(player);
  var_29d3d6d1ca17b761 = player.var_29d3d6d1ca17b761;
  player dlog_recordplayerevent("dlog_event_br_dropbag_deployed", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "drop_x", dropbagpos[0], "drop_y", dropbagpos[1], "drop_z", dropbagpos[2], "spawn_type", dropbagspawntypeenum, "loadout_index", var_29d3d6d1ca17b761.loadoutindex, "loadout_is_default", var_29d3d6d1ca17b761.isdefaultloadout]);
  _branalytics_addeventdelayed("dropkit", dropbagpos, crate, 0);
}

function branalytics_dropbagused(player, dropbagpos, crate) {
  if(!branalytics_validation() || !isDefined(player)) {
    return;
  }

  function_fee36b475ad2140(player);
  var_29d3d6d1ca17b761 = player.var_29d3d6d1ca17b761;
  var_26bd817d2c424707 = player getplayerunoid();
  player dlog_recordplayerevent("dlog_event_br_dropbag_used", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "drop_x", dropbagpos[0], "drop_y", dropbagpos[1], "drop_z", dropbagpos[2], "loadout_index", var_29d3d6d1ca17b761.loadoutindex, "loadout_is_default", var_29d3d6d1ca17b761.isdefaultloadout, "loadout_uno_id", var_26bd817d2c424707]);

  if(_branalytics_addeventallowed()) {
    branalytics_seteventdelayedstate("dropkit", crate, 1);
  }
}

function branalytics_dropbagdestroyed(team, dropbagpos) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_dropbag_destroyed", ["drop_team", team ?? "none", "drop_x", dropbagpos[0], "drop_y", dropbagpos[1], "drop_z", dropbagpos[2]]);
}

function private function_8f374dc9989d5f5d(params) {
  dlog_recordevent("dlog_event_br_circle_close_end", arraycombine(function_b10a6237441cd488(), ["circle_index", params.circleindex ?? 0, "start_radius", float(params.initialradius) ?? 0, "end_radius", float(params.targetradius) ?? 0, "circle_center_x", params.centertarget[0] ?? 0, "circle_center_y", params.centertarget[1] ?? 0, "start_closing_time_ms", gettime() - (int(params.closetime * 1000) ?? 0), "end_closing_time_ms", gettime() ?? 0]));
}

function branalytics_circleenter(player, time) {
  if(!branalytics_validation()) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_br_circle_enter", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "time_spent_outside", time]);
}

function branalytics_circleexit(player, time) {
  if(!branalytics_validation()) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_br_circle_exit", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "time_spent_inside", time]);
}

function function_623b979c5cc36014(time) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_multi_circle_start_split", ["time_circle_start_split", time]);
}

function function_6eabc85117589f13(time, playercounts, teamcounts) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_multi_circle_end_split", ["time_circle_end_split", time, "circle_player_count", playercounts, "circle_team_count", teamcounts]);
}

function function_407c9211584f9690(time, playercounts, teamcounts) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_multi_circle_start_merge", ["time_circle_start_merge", time, "circle_player_count", playercounts, "circle_team_count", teamcounts]);
}

function function_fe227f5efacf59f7(time) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_multi_circle_end_merge", ["time_circle_end_merge", time]);
}

function branalytics_planepath(centerpt, yaw, startpt, endpt) {
  if(!branalytics_validation()) {
    return;
  }

  level waittill(#"prematch_done");
  dlog_recordevent("dlog_event_br_plane_path", ["center_x", centerpt[0], "center_y", centerpt[1], "center_z", centerpt[2], "yaw", yaw, "start_x", startpt[0], "start_y", startpt[1], "start_z", startpt[2], "end_x", endpt[0], "end_y", endpt[1], "end_z", endpt[2]]);

  if(_branalytics_addeventallowed()) {
    var_fdf07650c083ce8b = -2;
    timenow = _branalytics_geteventtimestamp();
    var_5a46ff94499abed = timenow + 35000;
    traveldist = distance(startpt, endpt);
    travelduration = traveldist / br_c130::getc130speed() * 1000;
    var_70a3dd0eaef9c051 = var_5a46ff94499abed;
    var_168f23cacaaebf70 = var_70a3dd0eaef9c051 + travelduration;
    function_974554b1c5fb54d7("plane", startpt, 0, int(var_70a3dd0eaef9c051), "", var_fdf07650c083ce8b);
    function_974554b1c5fb54d7("plane", endpt, 0, int(var_168f23cacaaebf70), "", var_fdf07650c083ce8b);
  }
}

function branalytics_economy_snapshot(activeplayers) {
  if(!branalytics_validation()) {
    return;
  }

  var_9403ab2e746076a4 = [];
  totalplunder = 0;
  playermax = 0;
  playermin = 5000;
  teammax = 0;
  teammin = 5000;

  foreach(player in activeplayers) {
    if(!isDefined(var_9403ab2e746076a4[player.team])) {
      var_9403ab2e746076a4[player.team] = 0;
    }

    var_6355b03aa74e720b = player currency::get_currency_amount("cash");

    if(isDefined(var_6355b03aa74e720b)) {
      totalplunder += var_6355b03aa74e720b;
      var_9403ab2e746076a4[player.team] += var_6355b03aa74e720b;

      if(var_6355b03aa74e720b > playermax) {
        playermax = var_6355b03aa74e720b;
      }

      if(var_6355b03aa74e720b < playermin) {
        playermin = var_6355b03aa74e720b;
      }
    }

    if(var_9403ab2e746076a4[player.team] > teammax) {
      teammax = var_9403ab2e746076a4[player.team];
    }

    if(var_9403ab2e746076a4[player.team] < teammin) {
      teammin = var_9403ab2e746076a4[player.team];
    }
  }

  player_avg = int(safedivide(totalplunder, activeplayers.size));
  team_avg = int(safedivide(totalplunder, var_9403ab2e746076a4.size));
  dlog_recordevent("dlog_event_br_plunder_economy_snapshot", ["num_players_alive", function_1a8e73ed7b0a15a3(activeplayers.size), "num_teams_alive", function_1a8e73ed7b0a15a3(var_9403ab2e746076a4.size), "total_plunder_held", function_71861a459758f554(totalplunder), "top_player_plunder_held", function_717d9645974fe75a(playermax), "top_team_total_plunder_held", function_717d9645974fe75a(teammax), "avg_player_plunder_held", function_717d9645974fe75a(player_avg), "avg_team_total_plunder_held", function_717d9645974fe75a(team_avg), "min_player_plunder_held", function_57af40bc485a1869(playermin), "min_team_total_plunder_held", function_57af40bc485a1869(teammin), "plunder_items_picked_up", isDefined(level.br_plunder) ? function_57af40bc485a1869(level.br_plunder.plunder_items_picked_up) : 0, "plunder_value_picked_up", isDefined(level.br_plunder) ? function_57a654bc485025b7(level.br_plunder.plunder_value_picked_up) : 0, "plunder_items_dropped", isDefined(level.br_plunder) ? function_57af40bc485a1869(level.br_plunder.plunder_items_dropped) : 0, "plunder_value_dropped", isDefined(level.br_plunder) ? function_57a654bc485025b7(level.br_plunder.plunder_value_dropped) : 0, "plunder_awarded_by_missions_total", isDefined(level.br_plunder) ? function_57a654bc485025b7(level.br_plunder.plunder_awarded_by_missions_total) : 0, "kiosk_spent_total", isDefined(level.br_plunder) ? function_1a8e73ed7b0a15a3(level.br_plunder.kiosk_spent_total) : 0, "kiosk_num_purchases", isDefined(level.br_plunder) ? function_1a8e73ed7b0a15a3(level.br_plunder.kiosk_num_purchases) : 0, "extraction_balloon_total_value", isDefined(level.br_plunder) ? function_57af40bc485a1869(level.br_plunder.extraction_balloon_total_plunder) : 0, "extraction_balloon_total_extractions", isDefined(level.br_plunder) ? function_1a8e73ed7b0a15a3(level.br_plunder.extraction_balloon_num_completed) : 0, "extraction_helicoptor_total_value", isDefined(level.br_plunder) ? function_717d9645974fe75a(level.br_plunder.extraction_helicoptor_total_plunder) : 0, "extraction_helicoptor_total_extractions", isDefined(level.br_plunder) ? function_1a8e73ed7b0a15a3(level.br_plunder.extraction_helicoptor_num_completed) : 0]);
}

function function_429a6779981d0c80(player) {
  primaryweaponobj = player getcurrentweapon();
  secondaryweaponobj = undefined;
  var_cc1262e66dbb1c79 = undefined;

  if(isDefined(player.primaryweaponobj) && primaryweaponobj != player.primaryweaponobj) {
    secondaryweaponobj = player.primaryweaponobj;
  } else if(isDefined(player.secondaryweaponobj) && primaryweaponobj != player.secondaryweaponobj) {
    secondaryweaponobj = player.secondaryweaponobj;
  }

  if(isDefined(player.var_cc1262e66dbb1c79) && primaryweaponobj != player.var_cc1262e66dbb1c79 && secondaryweaponobj != player.var_cc1262e66dbb1c79) {
    var_cc1262e66dbb1c79 = player.var_cc1262e66dbb1c79;
  }

  return [safecheckweapon(primaryweaponobj), safecheckweapon(secondaryweaponobj), primaryweaponobj, secondaryweaponobj, safecheckweapon(var_cc1262e66dbb1c79)];
}

function branalytics_inventory_snapshot(player, reason) {
  if(!branalytics_validation()) {
    return;
  }

  [var_8214b25e44cd7a83, var_9fb1a0187fb5a373, primaryweapon, secondaryweapon, var_7ae956e6ee2b1053] = function_429a6779981d0c80(player);
  perks = ["specialty_null", "specialty_null", "specialty_null"];

  for(index = 0; index < 3; index++) {
    if(isDefined(player.classstruct) && isDefined(player.classstruct.loadoutperks[index])) {
      perks[index] = player.classstruct.loadoutperks[index];
    }
  }

  var_70e20149af0856b3 = item_ammo::function_925e40db4bc1e2fe(player, "brloot_ammo_919") ?? player.ammostock["brloot_ammo_919"];
  var_1e5164a194e9953 = item_ammo::function_925e40db4bc1e2fe(player, "brloot_ammo_762") ?? player.ammostock["brloot_ammo_762"];
  var_e3e9a74a02f96dda = item_ammo::function_925e40db4bc1e2fe(player, "brloot_ammo_12g") ?? player.ammostock["brloot_ammo_12g"];
  var_aff4cda76d191b1 = item_ammo::function_925e40db4bc1e2fe(player, "brloot_ammo_50cal") ?? player.ammostock["brloot_ammo_50cal"];
  var_b72c73706e0bdffa = item_ammo::function_925e40db4bc1e2fe(player, "brloot_ammo_rocket") ?? player.ammostock["brloot_ammo_rocket"];

  if(function_97de808fe549b3b7()) {
    player function_ad05aed95a44741e(324711411383090888, [43: var_7ae956e6ee2b1053, 42: player.var_6a9beffd53fe9b87 ?? [], 41: function_719c164597711fbb(gettime() - level.starttime), 40: safecheckstring(player killstreaks::getkillstreakinslot(1).streakname ?? "none"), 39: function_1a8e73ed7b0a15a3(secondaryweapon.var_e4de3f79b4ac164f ?? 0), 38: function_1a8e73ed7b0a15a3(primaryweapon.var_e4de3f79b4ac164f ?? 0), 37: function_717d9645974fe75a(secondaryweapon ? player getweaponammoclip(secondaryweapon) : 0), 36: function_717d9645974fe75a(secondaryweapon ? weaponclipsize(secondaryweapon) : 0), 35: function_717d9645974fe75a(primaryweapon ? player getweaponammoclip(primaryweapon) : 0), 34: function_717d9645974fe75a(primaryweapon ? weaponclipsize(primaryweapon) : 0), 33: function_717d9645974fe75a(player.health), 32: function_1a8e73ed7b0a15a3(player utility::callsharedfunc(#"hash_a171ae94b0eed741", #"hash_10300f9a006a73f6").tier ?? 0), 31: function_1a8e73ed7b0a15a3(player armor::function_22290101992e4874()), 30: function_717d9645974fe75a(player.armorhealth), 29: player.var_af6bc38331c414d ?? [], 28: player function_c939268adb80782c(), 27: perks[2], 26: perks[1], 25: "specialty_null", 24: perks[0], 23: function_1a8e73ed7b0a15a3(var_b72c73706e0bdffa), 22: function_717d9645974fe75a(var_aff4cda76d191b1), 21: function_717d9645974fe75a(var_e3e9a74a02f96dda), 20: function_717d9645974fe75a(var_1e5164a194e9953), 19: function_717d9645974fe75a(var_70e20149af0856b3), 18: function_71861a459758f554(player.plunderbanked), 17: function_71861a459758f554(player currency::get_currency_amount("cash")), 16: isDefined(player.gasmaskequipped) && player.gasmaskequipped == 1, 15: safecheckstring(player supers_mp::getsuperref() ?? "none"), 14: safecheckstring(player.equipment["secondary"]), 13: safecheckstring(player.equipment["primary"]), 12: var_9fb1a0187fb5a373, 11: var_8214b25e44cd7a83, 9: level.br_circle.circleindex ?? -1, 8: utility::getplayeryaw(player), 7: utility::getplayerpitch(player), 6: player.origin[2], 5: player.origin[1], 4: player.origin[0], 10: reason]);
    return;
  }

  player dlog_recordplayerevent("dlog_event_br_inventory_snapshot", ["reason", reason, "player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "primary_weapon", var_8214b25e44cd7a83, "secondary_weapon", var_9fb1a0187fb5a373, "primary_equipment", safecheckstring(player.equipment["primary"]), "secondary_equipment", safecheckstring(player.equipment["secondary"]), "field_equipment", safecheckstring(player supers_mp::getsuperref() ?? "none"), "has_gasmask", isDefined(player.gasmaskequipped) && player.gasmaskequipped == 1, "plunder_total", function_71861a459758f554(player currency::get_currency_amount("cash")), "plunder_banked", function_71861a459758f554(player.plunderbanked), "ammo_smg", function_717d9645974fe75a(var_70e20149af0856b3), "ammo_ar_lmg", function_717d9645974fe75a(var_1e5164a194e9953), "ammo_shotgun", function_717d9645974fe75a(var_e3e9a74a02f96dda), "ammo_sniper", function_717d9645974fe75a(var_aff4cda76d191b1), "ammo_rockets", function_1a8e73ed7b0a15a3(var_b72c73706e0bdffa), "base_perk_1", perks[0], "base_perk_2", "specialty_null", "bonus_perk", perks[1], "ultimate_perk", perks[2], "wildcard_perk", player function_c939268adb80782c(), "loot_perks", player.var_af6bc38331c414d ?? [], "current_armor", function_717d9645974fe75a(player.armorhealth), "carried_plates", function_1a8e73ed7b0a15a3(player armor::function_22290101992e4874()), "armor_upgrade_level", function_1a8e73ed7b0a15a3(player utility::callsharedfunc(#"hash_a171ae94b0eed741", #"hash_10300f9a006a73f6").tier ?? 0), "current_hp", function_717d9645974fe75a(player.health), "primary_weapon_clip_size", function_717d9645974fe75a(primaryweapon ? weaponclipsize(primaryweapon) : 0), "primary_weapon_ammo", function_717d9645974fe75a(primaryweapon ? player getweaponammoclip(primaryweapon) : 0), "secondary_weapon_clip_size", function_717d9645974fe75a(secondaryweapon ? weaponclipsize(secondaryweapon) : 0), "secondary_weapon_ammo", function_717d9645974fe75a(secondaryweapon ? player getweaponammoclip(secondaryweapon) : 0), "primary_weapon_rarity", function_1a8e73ed7b0a15a3(primaryweapon.var_e4de3f79b4ac164f ?? 0), "secondary_weapon_rarity", function_1a8e73ed7b0a15a3(secondaryweapon.var_e4de3f79b4ac164f ?? 0), "killstreak", safecheckstring(player killstreaks::getkillstreakinslot(1).streakname ?? "none"), "time_in_match", function_719c164597711fbb(gettime() - level.starttime), "field_guides", player.var_6a9beffd53fe9b87 ?? [], "tertiary_weapon", var_7ae956e6ee2b1053]);
}

function function_c939268adb80782c() {
  if(self.loadoutperks) {
    foreach(perk in self.loadoutperks) {
      if(level.wildcardbundles[perk]) {
        return perk;
      }
    }
  }

  return "wildcard_none";
}

function function_a08ffb4d30d1778c(player, plunderspent, weaponref, attachmentrefs) {
  if(!branalytics_validation()) {
    return;
  }

  eventparams = ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "plunder_spent", plunderspent, "player_plunder_after_purchase", player currency::get_currency_amount("cash"), "weapon", safecheckstring(weaponref)];
  assert(weapon::getmaxprimaryattachments(player class::function_facf39de1a82731a()) <= 8);
  assert(weapon::getmaxsecondaryattachments(player class::function_facf39de1a82731a()) <= 8);
  assert(attachmentrefs.size <= 8);

  for(var_2dccc883ad1859d7 = 0; var_2dccc883ad1859d7 < 8; var_2dccc883ad1859d7++) {
    eventparams[eventparams.size] = function_5d044133536d0766("", ["weapon_attachment_", string(var_2dccc883ad1859d7)]);

    if(isDefined(attachmentrefs[var_2dccc883ad1859d7])) {
      eventparams[eventparams.size] = safecheckstring(attachmentrefs[var_2dccc883ad1859d7]);
      continue;
    }

    eventparams[eventparams.size] = "none";
  }

  player dlog_recordplayerevent("dlog_event_br_kiosk_purchase_loadout_weapon", eventparams);
}

function branalytics_kiosk_purchaseloadout(player, plunderspent, loadoutdata) {
  if(!branalytics_validation()) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_br_kiosk_purchase_loadout", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "plunder_spent", plunderspent, "player_plunder_after_purchase", player currency::get_currency_amount("cash"), "primary_weapon", safecheckstring(loadoutdata.loadoutprimaryfullname), "secondary_weapon", safecheckstring(loadoutdata.loadoutsecondaryfullname), "primary_equipment", safecheckstring(loadoutdata.loadoutequipmentprimary), "secondary_equipment", safecheckstring(loadoutdata.loadoutequipmentsecondary), "base_perk_1", safecheckstring(loadoutdata.loadoutperks[0]), "base_perk_2", "specialty_null", "bonus_perk", safecheckstring(loadoutdata.loadoutperks[1]), "ultimate_perk", safecheckstring(loadoutdata.loadoutperks[2])]);
}

function branalytics_kiosk_purchaseitem(player, plunderspent, purchasetype, itemname, kiosktype) {
  if(!branalytics_validation()) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_br_kiosk_purchase_item", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "plunder_spent", function_717d9645974fe75a(plunderspent), "player_plunder_after_purchase", function_717d9645974fe75a(player currency::get_currency_amount("cash")), "purchase_type", purchasetype, "item_name", itemname, "kiosk_type", kiosktype ?? "standard_kiosk"]);
  function_c0b2fd4f1305c12b("purchase", player, plunderspent, itemname);
}

function branalytics_kiosk_menu_event(player, menuevent, menueventparam, kiosktype) {
  if(!branalytics_validation()) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_br_kiosk_menu_event", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "kiosk_menu_owner_event", menuevent, "kiosk_menu_owner_event_param", menueventparam ?? "none", "kiosk_menu_owner_event_time", gettime() - level.starttime, "kiosk_menu_owner_kiosk", isDefined(player.br_kiosk) ? player.br_kiosk.index : -1, "kiosk_menu_owner_allowed", istrue(player.armorykioskpurchaseallowed), "kiosk_menu_owner_error", menuevent != "menu_close" && !isDefined(player.br_kiosk) && !istrue(level.var_e298f874f79103ed) ? "unexpected_undefined_kiosk" : "none", "kiosk_type", kiosktype ?? "standard_kiosk"]);
}

function branalytics_plunder_placed_into_extraction(player, method, location, plunder_amount) {
  if(!branalytics_validation()) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_br_plunder_placed_into_extraction", ["extraction_method", method, "plunder_placed_into_extraction", plunder_amount, "extraction_point_x", location[0], "extraction_point_y", location[1], "extraction_point_z", location[2]]);
}

function branalytics_plunder_extraction_success(num_depositers, plunder_amount, method, contains_enemy_plunder, extraction_origin) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_plunder_extraction_success", ["num_depositers", num_depositers, "plunder_extracted", plunder_amount, "method", method, "contains_enemy_plunder", contains_enemy_plunder, "extraction_origin_x", extraction_origin[0], "extraction_origin_y", extraction_origin[1], "extraction_origin_z", extraction_origin[2]]);
}

function branalytics_plunder_extraction_failure(plunder_dropped, method, extraction_origin, destruction_origin) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_plunder_extraction_failure", ["plunder_dropped", plunder_dropped, "method", method, "extraction_origin_x", extraction_origin[0], "extraction_origin_y", extraction_origin[1], "extraction_origin_z", extraction_origin[2], "destruction_origin_x", destruction_origin[0], "destruction_origin_y", destruction_origin[1], "destruction_origin_z", destruction_origin[2]]);
}

function branalytics_bonusxp_debugdata(xp, reason) {
  if(!branalytics_validation()) {
    return;
  }

  if(isDefined(self)) {
    xuid = self getxuid() + " " + reason;
  } else {
    xuid = "none " + reason;
  }

  xp = int(xp);
  _branalytics_addevent("bonusXpDebug", (0, 0, 0), xp, xuid);
}

function branalytics_vehiclespawned(vehicle, refname) {
  if(!isbrgamemode()) {
    return;
  }

  if(!branalytics_validation()) {
    return;
  }

  if(_branalytics_addeventallowed() && isDefined(level.prematchendtime)) {
    _branalytics_addeventdelayed("vehicle", vehicle.origin, vehicle, refname);
  }
}

function function_ba7e47ee7f1974ec(player, teamdatas) {
  if(!branalytics_validation()) {
    return;
  }

  var_759318307c6d7ef9 = [];
  var_6b1e9ef47711f16e = [];
  var_1b3984143117336b = undefined;
  var_caf232cd4400b699 = 0;
  var_e267e94b843da047 = undefined;
  var_5c14a42749c021a9 = 0;

  foreach(teamdata in teamdatas) {
    successcount = teamdata.successcount;
    var_759318307c6d7ef9[var_759318307c6d7ef9.size] = successcount;
    var_1b3984143117336b = isDefined(var_1b3984143117336b) ? min(var_1b3984143117336b, successcount) : successcount;
    var_caf232cd4400b699 = max(var_caf232cd4400b699, successcount);
    failcount = teamdata.failcount;
    var_6b1e9ef47711f16e[var_6b1e9ef47711f16e.size] = failcount;
    var_e267e94b843da047 = isDefined(var_e267e94b843da047) ? min(var_e267e94b843da047, failcount) : failcount;
    var_5c14a42749c021a9 = max(var_5c14a42749c021a9, failcount);
  }

  dlog_recordevent("dlog_event_br_bounty_royal_completed", ["average_bounty_succeeded", utility::array_average(var_759318307c6d7ef9), "max_bounty_succeeded", var_caf232cd4400b699, "min_bounty_succeeded", var_1b3984143117336b, "average_bounty_failed", utility::array_average(var_6b1e9ef47711f16e), "max_bounty_failed", var_5c14a42749c021a9, "min_bounty_failed", var_e267e94b843da047]);
}

function function_d35a53c77fb9ea2d(player, RedeployDrone) {
  if(!branalytics_validation()) {
    return;
  }

  var_fa94b25ca4c43790 = istrue(RedeployDrone.var_fa94b25ca4c43790);
  player dlog_recordplayerevent("dlog_event_br_redeploy_drone_used", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "deployed_from_beacon", var_fa94b25ca4c43790]);
}

function function_fef6725d302a8146(params) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_redeploy_drone_destroyed", ["pos_x", params.pos[0], "pos_y", params.pos[1], "pos_z", params.pos[2], "circle_index", params.circle_index, "was_relocating", params.was_relocating]);
}

function function_57c1853cf6070a76(candeploy) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_beacon_used", ["beacon_can_deploy", candeploy, "total_beacon_deployed", level.var_84113f58ceb29def.var_99940544898cd60a.size]);
}

function function_9f3cb493eb7c33ee() {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_beacon_destroyed", ["total_beacon_deployed", level.var_84113f58ceb29def.var_99940544898cd60a.size]);
}

function branalytics_inittablets(num_missions, num_missions_active, num_missions_hidden, hide_percent) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_mission_init", ["num_missions", num_missions, "num_missions_active", num_missions_active, "num_missions_hidden", num_missions_hidden, "hide_percent", hide_percent]);
}

function branalytics_delayedshowtablets(circle_index, show_percent, num_valid, num_shown) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_mission_repopulate", ["circle_index", circle_index, "show_percent", show_percent, "num_valid", num_valid, "num_shown", num_shown]);
}

function branalytics_spawntablet(tablet) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_mission_spawn", ["id", isDefined(tablet.index) ? string(tablet.index) : "invalid", "type", tablet.type, "origin_x", tablet.origin[0], "origin_y", tablet.origin[1], "origin_z", tablet.origin[2]]);

  if(_branalytics_addeventallowed() && isDefined(tablet.index)) {
    _branalytics_addeventdelayed("mission", tablet.origin, string(tablet.index), tablet.tablettype);
  }
}

function branalytics_invalidtablet(tablet) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_mission_invalid", ["id", isDefined(tablet.index) ? string(tablet.index) : "invalid", "type", tablet.type, "origin_x", tablet.origin[0], "origin_y", tablet.origin[1], "origin_z", tablet.origin[2]]);
}

function branalytics_missionstart(missioninstance, player) {
  if(!branalytics_validation()) {
    return;
  }

  eventparams = [];
  teammates = teams::getfriendlyplayers(player.team, 1);
  eventparams = _branalytics_headerplayerposrow(eventparams, teammates);
  eventparams[eventparams.size] = "id";
  eventparams[eventparams.size] = isDefined(missioninstance.tablet) && isDefined(missioninstance.tablet.index) ? string(missioninstance.tablet.index) : "invalid";
  circleindex = level.br_circle.circleindex ?? -1;
  eventparams[eventparams.size] = "circle_index";
  eventparams[eventparams.size] = circleindex;
  eventparams[eventparams.size] = "type";
  eventparams[eventparams.size] = missioninstance.type.ref;
  eventparams[eventparams.size] = "is_legendary";
  eventparams[eventparams.size] = istrue(self.islegendarycontract);
  eventparams[eventparams.size] = "distance";
  eventparams[eventparams.size] = missioninstance.distance ?? 0;
  player dlog_recordplayerevent("dlog_event_br_mission_start", eventparams);

  if(_branalytics_addeventallowed() && isDefined(missioninstance.missionid)) {
    branalytics_seteventdelayedstate("mission", missioninstance.missionid, -1);
  }
}

function branalytics_missionend(missioninstance, questtier, rewards, numteamplayers) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_mission_end", ["id", missioninstance.missionid ?? "invalid", "result", missioninstance.result ?? "unknown", "reward_tier", questtier, "xp", rewards["xp"] ?? 0, "weapon_xp", rewards["weapon_xp"] ?? 0, "plunder", rewards["plunder"] ?? 0, "num_teammates_awarded", numteamplayers ?? 0, "type", missioninstance.questcategory, "end_state", missioninstance.endstate ?? "invalid", "is_legendary", istrue(missioninstance.islegendarycontract)]);

  if(_branalytics_addeventallowed() && isDefined(missioninstance.missionid)) {
    if(missioninstance.result == "success") {
      branalytics_seteventdelayedstate("mission", missioninstance.missionid, questtier);
      return;
    }

    branalytics_seteventdelayedstate("mission", missioninstance.missionid, -1);
  }
}

function function_3330dd50820900c9(teaminfo, endreason, success) {
  if(!branalytics_validation()) {
    return;
  }

  teammates = teams::getfriendlyplayers(teaminfo.targetteam, 0);
  eventparams = ["end_reason", endreason, "state_progress", istrue(success) ? 5 : teaminfo.state, "collected_beryllium", istrue(teaminfo.var_7c14906613fde75c &br_elite_broken_arrow::function_18ff21e51998d8e6(br_elite_broken_arrow::function_ca621b047cf24253("ber", 6))), "collected_plutonium", istrue(teaminfo.var_7c14906613fde75c &br_elite_broken_arrow::function_18ff21e51998d8e6(br_elite_broken_arrow::function_ca621b047cf24253("plu", 6))), "collected_tritium", istrue(teaminfo.var_7c14906613fde75c &br_elite_broken_arrow::function_18ff21e51998d8e6(br_elite_broken_arrow::function_ca621b047cf24253("tri", 6))), "collected_gallium", istrue(teaminfo.var_7c14906613fde75c &br_elite_broken_arrow::function_18ff21e51998d8e6(br_elite_broken_arrow::function_ca621b047cf24253("gal", 6))), "collected_deuterium", istrue(teaminfo.var_7c14906613fde75c &br_elite_broken_arrow::function_18ff21e51998d8e6(br_elite_broken_arrow::function_ca621b047cf24253("deu", 6))), "collected_neptunium", istrue(teaminfo.var_7c14906613fde75c &br_elite_broken_arrow::function_18ff21e51998d8e6(br_elite_broken_arrow::function_ca621b047cf24253("nep", 6))), "num_teammates", teammates.size];

  foreach(player in teammates) {
    player dlog_recordplayerevent("dlog_event_br_elite_broken_arrow_end", eventparams);
  }

  successstate = istrue(success);
  _branalytics_addevent("elite_broken_arrow_end", (0, 0, 0), successstate, endreason);
}

function function_66d8c82e5bfe396a(player, timeleft) {
  if(!branalytics_validation()) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_br_elite_broken_arrow_defuse", ["time_until_detonation", timeleft]);
  _branalytics_addevent("elite_broken_arrow_defuse", player getorigin(), timeleft, "time_until_detonation", player);
}

function function_3616e4c972df7830(player, element) {
  if(!branalytics_validation()) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_br_elite_broken_arrow_element_collect", ["element_id", element.elementid, "time_from_spawn", gettime() - element.spawntime]);
  _branalytics_addevent("elite_broken_arrow_element_collect", player getorigin(), element.spawntime, element.elementid, player);
}

function function_3976c233fa7afe0e(player, var_b19dbcb3a572fd87) {
  if(!branalytics_validation()) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_br_elite_broken_arrow_arm", ["time_from_bombsite_spawn", var_b19dbcb3a572fd87]);
  _branalytics_addevent("elite_broken_arrow_arm", player getorigin(), var_b19dbcb3a572fd87, "time_from_bombsite_spawn", player);
}

function function_2a3fd8c91d8471a8(playercount, cancelreason, var_e9b42ab7cb9dbdf6) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_br_elite_broken_arrow_match_invalid", ["player_count", playercount, "cancel_reason", cancelreason, "player_disconnect_count", var_e9b42ab7cb9dbdf6]);
}

function function_c4f1bc2567d5da00(origin, state) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("initialize_fortress_kiosk", origin, state);
}

function function_652e081ac81413f2(origin, data, player) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("kiosk_unusable_for_player", origin, 0, data, player);
}

function function_50a1cbe375b7af1e(origin, state) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("remove_kiosk", origin, state);
}

function function_8388da16c0a648f3(origin, state) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("fortress_rejected", origin, state);
}

function function_7921776b3ede8652(origin, state) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("spawn_blacksite", origin, state);
}

function function_260394e330e2b430(origin, state) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("spawn_fortress", origin, state);
}

function function_bedff60ccc7001ef(origin, state) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("unlock_all_blacksite_doors", origin, state);
}

function function_66135999ffc34351(origin, state) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("unlock_all_fortress_interior_doors", origin, state);
}

function branalytics_spawnboss(origin, data) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("spawn_boss", origin, 0, data);
}

function function_bcdbb0a74b3dd7cf(origin) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("unlock_first_blacksite_door", origin);
}

function function_53d2b9e1defc9123(origin) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("stronghold_captured", origin);
}

function function_32a5495e17a9e823(origin, data) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("fortress_loot_zone", origin, 0, data);
}

function function_7cef8d7c6fb93cba(origin, data) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("fortress_undefined_zonebounds", origin, 0, data);
}

function function_175ef6ef4a73e9b3(origin, data) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("fortress_mismatched_zonebounds", origin, 0, data);
}

function branalytics_interrogation(interrogator, state, data) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("interrogation", interrogator getorigin(), state, data, interrogator);
}

function function_d80c1d3823c08ce2(victim, state) {
  if(!branalytics_validation()) {
    return;
  }

  _branalytics_addevent("interrogation_victim", victim getorigin(), state, "", victim);
}

function branalytics_teameliminated(team, teamplacement) {
  if(!branalytics_validation()) {
    return;
  }

  foreach(player in teams::getteamdata(team, "players")) {
    if(isDefined(player)) {
      player.pers["telemetry"].is_early_disconnect = 0;
    }
  }

  dlog_recordevent("dlog_event_br_team_eliminated", ["team", team, "placement", teamplacement, "survival_time", isDefined(level.starttime) ? gettime() - level.starttime : 0]);
}

function function_d835cd7af2ad595c(playerxp, weaponxp, lifeindex, weaponname, player, type) {
  var_84040f8cfc0db71d = "xp_event";

  var_84040f8cfc0db71d = var_84040f8cfc0db71d + "<dev string:x2d>" + getxhashsourcename(type);

  _branalytics_addevent(var_84040f8cfc0db71d, (playerxp, weaponxp, 0), lifeindex, weaponname, player);
}

function branalytics_publiceventstarted(eventtype) {
  if(!branalytics_validation()) {
    return;
  }

  if(!isDefined(eventtype)) {
    eventtype = % "Unknown";
  }

  dlog_recordevent("dlog_event_br_public_event_start", ["type", eventtype]);
}

function branalytics_publiceventended(eventtype) {
  if(!branalytics_validation()) {
    return;
  }

  if(!isDefined(eventtype)) {
    eventtype = % "Unknown";
  }

  dlog_recordevent("dlog_event_br_public_event_end", ["type", eventtype]);
}

function _branalytics_headerplayerposrow(params, players) {
  assert(isarray(params));

  foreach(player in players) {
    params[params.size] = "living_player_pos";
    rowparams = [];
    assert(isDefined(player.origin) && isfloat(player.origin[0]));
    assert(isDefined(player.origin) && isfloat(player.origin[1]));
    assert(isDefined(player.origin) && isfloat(player.origin[2]));
    assert(isfloat(utility::getplayerpitch(player)));
    assert(isfloat(utility::getplayeryaw(player)));
    rowparams[rowparams.size] = "x";
    rowparams[rowparams.size] = player.origin[0];
    rowparams[rowparams.size] = "y";
    rowparams[rowparams.size] = player.origin[1];
    rowparams[rowparams.size] = "z";
    rowparams[rowparams.size] = player.origin[2];
    rowparams[rowparams.size] = "pitch";
    rowparams[rowparams.size] = utility::getplayerpitch(player);
    rowparams[rowparams.size] = "yaw";
    rowparams[rowparams.size] = utility::getplayeryaw(player);
    params[params.size] = rowparams;
  }

  return params;
}

function safecheckstring(data) {
  var_7237854e3be197ca = data;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return "empty";
}

function safecheckweapon(data) {
  if(isDefined(data)) {
    return data.basename;
  }

  return "empty";
}

function function_8d88e238cdf5eb3d(data, datamin, datamax) {
  if(isDefined(datamin)) {
    if(data < datamin) {
      return datamin;
    }
  }

  if(isDefined(datamax)) {
    if(data > datamax) {
      return datamax;
    }
  }

  return data;
}

function function_d49250ccf3da062a(data) {
  if(isnumber(data)) {
    data_min = -128;
    data_max = 127;
    return function_8d88e238cdf5eb3d(data, data_min, data_max);
  }

  return 0;
}

function function_57af40bc485a1869(data) {
  if(isnumber(data)) {
    data_min = -32768;
    data_max = 32767;
    return function_8d88e238cdf5eb3d(data, data_min, data_max);
  }

  return 0;
}

function function_57a654bc485025b7(data) {
  if(isnumber(data)) {
    data_min = undefined;
    data_max = 2147483647;
    return function_8d88e238cdf5eb3d(data, data_min, data_max);
  }

  return 0;
}

function function_57903cbc4837bdbc(data) {
  if(isnumber(data)) {
    return data;
  }

  return 0;
}

function function_1a8e73ed7b0a15a3(data) {
  if(isnumber(data)) {
    data_min = 0;
    data_max = 255;
    return function_8d88e238cdf5eb3d(data, data_min, data_max);
  }

  return 0;
}

function function_717d9645974fe75a(data) {
  if(isnumber(data)) {
    data_min = 0;
    data_max = 65535;
    return function_8d88e238cdf5eb3d(data, data_min, data_max);
  }

  return 0;
}

function function_71861a459758f554(data) {
  if(isnumber(data)) {
    data_min = 0;
    data_max = 4294967295;
    return function_8d88e238cdf5eb3d(data, data_min, data_max);
  }

  return 0;
}

function function_719c164597711fbb(data) {
  if(isnumber(data)) {
    return data;
  }

  return 0;
}

function safedivide(data, divisor) {
  if(!isDefined(divisor) || divisor <= 0) {
    return (data / 1);
  }

  return data / divisor;
}

function branalytics_endgame() {
  if(_branalytics_addeventallowed()) {
    if(isDefined(level.delayedeventtypes["vehicle"])) {
      foreach(evt in level.delayedeventtypes["vehicle"]) {
        if(!isDefined(evt.ent)) {
          evt.state = 1;
          continue;
        }

        if(distancesquared(evt.origin, evt.ent.origin) > squared(1000)) {
          evt.state = 1;
        }
      }
    }

    if(isDefined(level.var_4ace53e164079136)) {
      foreach(kiosk in level.var_4ace53e164079136.instances) {
        state = 0;

        if(kiosk.visible) {
          state = 1;
        }

        time = 0;
        entnum = -1;
        function_974554b1c5fb54d7("kiosk", kiosk.origin, state, time, "", entnum);
      }
    }

    foreach(typearray in level.delayedeventtypes) {
      foreach(ev in typearray) {
        if(isDefined(ev)) {
          function_974554b1c5fb54d7(ev.type, ev.origin, ev.state, ev.time, ev.data, -1);
        }
      }
    }
  }

  if(true) {
    analyticswritecsv();
  }
}

function function_a4982eae6367a9ce() {
  if(!isDefined(level.prematchendtime)) {
    return false;
  }

  if(!level.var_e83383d9616d93e3) {
    return false;
  }

  if(isPlayer(self)) {
    return true;
  }

  if(isagent(self)) {
    return true;
  }

  return false;
}

function function_d023e0f6a0dda7fa() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_28ba7dc909d6dc03");
  entnum = self getentitynumber();
  state = 0;
  data = "";
  nextstate = 0;
  nextdata = "";

  while(true) {
    wait 30;

    if(!isalive(self)) {
      continue;
    }

    if(self.gulag == 1) {
      continue;
    }

    if(isagent(self)) {
      if(isDefined(self.enemy)) {
        nextstate = self.enemy getentitynumber();
      } else {
        nextstate = 0;
      }

      if(isDefined(self.behaviorpackage)) {
        nextdata = self.behaviorpackage.behavior;
      } else {
        nextdata = "";
      }
    } else if(isPlayer(self)) {
      var_6355b03aa74e720b = currency::get_currency_amount("cash");

      if(isDefined(var_6355b03aa74e720b)) {
        nextstate = int(var_6355b03aa74e720b);
      }

      if(isDefined(self.team)) {
        nextdata = self.team;
      }
    }

    time = _branalytics_geteventtimestamp();

    if(self.var_20e64768236c78cf < time - 30 || state != nextstate || data != nextdata) {
      self.var_20e64768236c78cf = time;
      state = nextstate;
      data = nextdata;
      function_974554b1c5fb54d7("breadcrumb", self.origin, state, time, data, entnum);
    }
  }
}

function function_b0da78f7298f9896(time) {
  if(!function_a4982eae6367a9ce()) {
    return;
  }

  if(!isDefined(self.var_20e64768236c78cf)) {
    self.var_20e64768236c78cf = time;
    thread function_d023e0f6a0dda7fa();
    return;
  }

  self.var_20e64768236c78cf = time;
}

function function_23f12d9752a5ffac(origin, data) {
  _branalytics_addevent("agent_alloc", origin, 0, data);
}

function function_678567c990494032(ent) {
  if(!isDefined(ent)) {
    return;
  }

  state = 0;

  if(ent.category == "gulag") {
    state = 1;
  }

  data = ent.agent_type;
  function_c0b2fd4f1305c12b("agent_spawn", ent, state, data);
}

function function_4abae0b31fa92566(ent, madedormant, attacker) {
  if(!isDefined(ent) || !_branalytics_addeventallowed()) {
    return;
  }

  ent notify(#"hash_28ba7dc909d6dc03");

  if(madedormant) {
    attacker_weapon_name = "dormancy";
  } else if(analytics::function_7dd239dfcb717b4b(attacker)) {
    attacker_weapon_name = "world";
  } else {
    attacker_weapon = attacker getcurrentweapon();
    attacker_weapon_name = attacker_weapon.basename;
  }

  state = 0;

  if(madedormant == 1) {
    state = 1;
  }

  if(isDefined(level.var_9a94340e3eb50374) && attacker_weapon_name != "world" && attacker_weapon_name != "dormancy") {
    [[level.var_9a94340e3eb50374]](ent, attacker);
  }

  function_c0b2fd4f1305c12b("agent_down", ent, state, attacker_weapon_name);
}

function function_5165f197e4a55ae4(origin, state) {
  _branalytics_addevent("stronghold_spawn", origin, state);
}

function function_a58367d0a8c05a55(origin) {
  _branalytics_addevent("stronghold_despawn", origin);
}

function function_6286c7f79415f1c8() {
  if(!getdvarint(@ "hash_ec7375cc2a0ca633", 1)) {
    return;
  }

  level.var_576d9250466b546b = [];
  utility::registersharedfunc(#"gametype", #"hash_a4a6bd5fcad3b24f", &function_4cb6421bf76003cd, 1);
  level.var_9d2627a322ae8721 = &function_fdb9f50e15f0d08f;
  level.var_d07dd9893f7e474b = &function_87eb4e9014542156;
  level.var_727e58e87af99543 = &function_8514df40da031480;
  level.var_9a94340e3eb50374 = &function_6fa98f82a45739c9;
  level.var_18646a2f90081429 = &function_fe6dce8acdec34cd;
  level.var_1a46609d8b9f696 = &function_1cf6aeee5404790;

  if(team_assimilation::function_8fe74e094005f15d()) {
    callback::add(#"player_assimilated", &function_f2c0f79c7ba93d09);
  }

  thread function_6e585b68b8bb8ea3();
}

function function_6e585b68b8bb8ea3() {
  level waittill(#"game_ended");

  if(level.var_df22daa69acc2d5.chosenfortresses.size > 0) {
    foreach(fortress in level.var_df22daa69acc2d5.chosenfortresses) {
      fortress function_2295232c222ad384();
    }
  }
}

function function_fe6dce8acdec34cd(player) {
  if(!isPlayer(player)) {
    return;
  }

  if(!isDefined(self.fortress)) {
    return;
  }

  if(!player function_1375c93b66042067(self.fortress)) {
    return;
  }

  if(isDefined(player.var_c33218f153f0feff) && isDefined(player.var_c33218f153f0feff.fortress)) {
    if(player.var_c33218f153f0feff.fortress == self.fortress) {
      if(player.var_c33218f153f0feff.timeoutpending) {
        player.var_c33218f153f0feff.timeoutpending = 0;
      }

      return;
    } else {
      proxtrigger = player.var_c33218f153f0feff.fortress.proximitytrigger;

      if(isDefined(proxtrigger)) {
        closervolume = function_e43a378ac090e68e(player, self, proxtrigger);

        if(closervolume != self) {
          return;
        }
      }
    }
  } else {
    closeststronghold = undefined;
    var_5d72f7202b98e3b7 = undefined;

    foreach(sh in level.var_df22daa69acc2d5.chosenfortresses) {
      if(!isDefined(sh) || !player function_1375c93b66042067(sh)) {
        continue;
      }

      dist = undefined;

      if(isDefined(sh.missiontrigger) && isDefined(sh.missiontrigger.origin)) {
        dist = function_6a7a8cd990ce0aa0(player, sh.missiontrigger);
      } else if(isDefined(sh.proximitytrigger) && isDefined(sh.proximitytrigger.origin)) {
        dist = function_6a7a8cd990ce0aa0(player, sh.proximitytrigger);
      }

      if(isDefined(dist) && (!isDefined(closeststronghold) || dist < var_5d72f7202b98e3b7)) {
        closeststronghold = sh;
        var_5d72f7202b98e3b7 = dist;
      }
    }

    if(isDefined(closeststronghold)) {
      player function_f7775bab6fc71d7a(closeststronghold);
    }

    return;
  }

  player function_f7775bab6fc71d7a(self.fortress);
}

function private function_f7775bab6fc71d7a(fortress, timestamp) {
  if(isDefined(self.var_e60909389fe98796) && arraycontains(self.var_e60909389fe98796, fortress)) {
    return;
  }

  if(isDefined(self.var_c33218f153f0feff) && isDefined(self.var_c33218f153f0feff.fortress)) {
    if(self.var_c33218f153f0feff.fortress == fortress) {
      if(self.var_c33218f153f0feff.timeoutpending) {
        self.var_c33218f153f0feff.timeoutpending = 0;
      }

      return;
    } else {
      function_ea440c271eefc5c9("entered_different_stronghold", 0);
    }
  }

  self.var_c33218f153f0feff = spawnStruct();
  self.var_c33218f153f0feff.fortress = fortress;
  self.var_c33218f153f0feff.var_d7b6acb38b6fbc0c = 1;

  if(!isDefined(timestamp)) {
    timestamp = gettime();
  }

  fortress function_547722ef173afbbd(self, timestamp);
}

function private function_ea440c271eefc5c9(reason, success, timestamp) {
  if(!(isDefined(self.var_c33218f153f0feff) && isDefined(self.var_c33218f153f0feff.fortress))) {
    return;
  }

  fortress = self.var_c33218f153f0feff.fortress;

  if(self.var_c33218f153f0feff.timeoutpending) {
    self.var_c33218f153f0feff.timeoutpending = 0;
  }

  fortress function_da11fb82e02a1ca0(self, reason, success, timestamp);
  self.var_c33218f153f0feff = undefined;

  if(fortress.teamattempts[self.team].activeplayers.size <= 0) {
    fortress function_f33ab5fd3c041336(self.team, success);
  }
}

function function_1375c93b66042067(fortress) {
  if(!br_strongholds::brstronghold_isactive()) {
    return false;
  }

  if(fortress.capturedteam == self.team) {
    return false;
  }

  if(fortress.isblacksite) {
    return (fortress.unlocked && !fortress.captured);
  }

  return true;
}

function function_e43a378ac090e68e(player, volume1, volume2) {
  assert(isDefined(player));

  if(!isDefined(volume1)) {
    return volume2;
  } else if(!isDefined(volume2)) {
    return volume1;
  }

  var_3b440f5db06c7fc1 = ispointinvolume(player.origin, volume1);
  var_3b440c5db06c7928 = ispointinvolume(player.origin, volume2);

  if(!var_3b440f5db06c7fc1) {
    if(!var_3b440c5db06c7928) {
      return;
    } else {
      return volume2;
    }
  } else if(!var_3b440c5db06c7928) {
    return volume1;
  }

  var_f8f9b0ccf16ad6de = distance(player.origin, volume1.origin);
  var_373514cbee87947 = distance(player.origin, volume2.origin);

  if(var_373514cbee87947 > var_f8f9b0ccf16ad6de) {
    return volume1;
  }

  if(var_f8f9b0ccf16ad6de > var_373514cbee87947) {
    return volume2;
  }
}

function function_6a7a8cd990ce0aa0(player, volume) {
  if(isDefined(player) && isDefined(player.origin) && isDefined(volume) && isDefined(volume.origin)) {
    return distance(player.origin, volume.origin);
  }
}

function function_1cf6aeee5404790(player) {
  if(!isPlayer(player)) {
    return;
  }

  if(isDefined(player.var_c33218f153f0feff)) {
    if(player.var_c33218f153f0feff.timeoutpending) {
      return;
    }

    player.var_c33218f153f0feff.timeoutpending = 1;
    player.var_c33218f153f0feff.timeoutstart = gettime();
    thread function_1df0e40be8fb82b5(player);
  }
}

function function_1df0e40be8fb82b5(player) {
  player endon(#"hash_eded6d9996ae0f59");
  player endon(#"death_or_disconnect");

  while(isDefined(player.var_c33218f153f0feff) && player.var_c33218f153f0feff.timeoutpending) {
    currenttime = gettime();

    if(currenttime - player.var_c33218f153f0feff.timeoutstart >= getdvarint(@ "hash_f09a64ced68b366e", 5000) && player.var_c33218f153f0feff.timeoutpending) {
      function_1091d3ad9ddd16bd(player);
      return;
    }

    wait 0.2;
  }
}

function function_5d67df7eec58703f(damagedata) {
  victim = damagedata.victim;

  if(isDefined(victim.modifiers) && victim.modifiers["victiminstronghold"]) {
    var_c8bdd839cf7fdbc4 = ai_fortress::function_386da8b7d1afe346(victim.origin);

    if(isDefined(var_c8bdd839cf7fdbc4)) {
      if(!isDefined(var_c8bdd839cf7fdbc4.playerdeaths)) {
        var_c8bdd839cf7fdbc4.playerdeaths = 0;
      }

      var_c8bdd839cf7fdbc4.playerdeaths++;
      victim function_ea440c271eefc5c9("killed", 0);
    }
  }
}

function function_1091d3ad9ddd16bd(player) {
  player function_ea440c271eefc5c9("timeout", 0);
}

function function_6fa98f82a45739c9(ent, attacker) {
  if(!isDefined(ent)) {
    return;
  }

  agentstruct = ent.agentstruct;

  if(isDefined(agentstruct)) {
    fortress = agentstruct.fortress;

    if(isDefined(fortress)) {
      if(!isDefined(fortress.agentskilled)) {
        fortress.agentskilled = 0;
      }

      fortress.agentskilled++;
    }
  }
}

function function_4cb6421bf76003cd(pickupent) {
  if(br_pickups::function_d1bdfe41ee9800f9(pickupent.scriptablename)) {
    fortress = undefined;
    blacksite = undefined;

    if(isDefined(pickupent.instance) && isDefined(pickupent.instance.var_1fa50852a5cc3a1) && isDefined(pickupent.instance.blacksite)) {
      fortress = pickupent.instance.var_1fa50852a5cc3a1;
      blacksite = pickupent.instance.blacksite;
    } else {
      fortress = pickupent.var_1fa50852a5cc3a1;
      blacksite = pickupent.blacksite;
    }

    if(isDefined(fortress)) {
      fortress.keypickedup = 1;
    }

    if(isDefined(blacksite)) {
      blacksite.keypickedup = 1;
    }
  }
}

function function_8514df40da031480(door, player) {
  stronghold = door.fortress;

  if(stronghold.isblacksite && !isDefined(stronghold.keyused)) {
    stronghold.keyused = 1;
  }
}

function function_87eb4e9014542156(teamname, success) {
  if(!isDefined(self.missioncleared)) {
    self.missioncleared = istrue(success);
  }

  task = self.task;
  teams = function_72fb22ca64325446(task);

  if(!isDefined(teams) || teams.size <= 0) {
    teams = [teamname];
  }

  foreach(team in teams) {
    if(isDefined(team) && isDefined(self.teamattempts) && isDefined(self.teamattempts[team]) && isDefined(self.teamattempts[team].activeplayers)) {
      teammembers = level.teamdata[team]["players"];
      reason = undefined;

      if(success && team == teamname) {
        reason = "mission_success";
      } else if(success) {
        reason = "mission_completed_by_another_team";
      } else {
        reason = "mission_failed";
      }

      foreach(player in teammembers) {
        if(success) {
          if(team == teamname || self.isblacksite) {
            if(!isDefined(player.var_e60909389fe98796)) {
              player.var_e60909389fe98796 = [];
            }

            player.var_e60909389fe98796[player.var_e60909389fe98796.size] = self;
          }
        }

        if(!isDefined(self.teamattempts[team])) {
          break;
        }

        if(arraycontains(self.teamattempts[team].activeplayers, player)) {
          player function_ea440c271eefc5c9(reason, success && team == teamname);
        }
      }
    }
  }
}

function function_fdb9f50e15f0d08f(teamname, success) {
  teammembers = level.teamdata[teamname]["players"];
  reason = undefined;

  if(success) {
    reason = "mission_success";
  } else {
    reason = "mission_failed";
  }

  foreach(player in teammembers) {
    if(success) {
      if(!isDefined(player.var_e60909389fe98796)) {
        player.var_e60909389fe98796 = [];
      }

      player.var_e60909389fe98796[player.var_e60909389fe98796.size] = self;
    }

    if(arraycontains(self.teamattempts[teamname].activeplayers, player)) {
      player function_ea440c271eefc5c9(reason, istrue(success));
    }
  }
}

function private function_72fb22ca64325446(task) {
  if(task.teams.size > 0) {
    return task.teams;
  }

  teams = [];

  foreach(player in level.players) {
    if(!arraycontains(teams, player.team) && isDefined(player.var_c33218f153f0feff) && isDefined(player.var_c33218f153f0feff.fortress) && player.var_c33218f153f0feff.fortress.task == task) {
      teams[teams.size] = player.team;
    }
  }

  return teams;
}

function private function_f2c0f79c7ba93d09(params) {
  player = self;
  oldteam = params.oldteam;
  newteam = params.newteam;

  if(isDefined(player.var_c33218f153f0feff) && isDefined(player.var_c33218f153f0feff.fortress)) {
    fortress = player.var_c33218f153f0feff.fortress;

    if(isDefined(fortress.teamattempts[oldteam])) {
      fortress function_da11fb82e02a1ca0(self, "assimilation", 0, undefined, oldteam);

      if(fortress.teamattempts[oldteam].activeplayers.size <= 0) {
        if(isDefined(fortress.teamattempts[oldteam].var_654ea1bf1f6b99d1) && (fortress.teamattempts[oldteam].var_654ea1bf1f6b99d1.size > 1 || fortress.teamattempts[oldteam].var_654ea1bf1f6b99d1.size == 1 && fortress.teamattempts[oldteam].var_654ea1bf1f6b99d1[0] != player)) {
          fortress function_f33ab5fd3c041336(oldteam, 0);
        } else {
          fortress.teamattempts[oldteam] = undefined;
        }
      }
    }

    fortress function_547722ef173afbbd(player, undefined, "assimilation");
  }
}

function private function_547722ef173afbbd(player, timestamp, reason) {
  fortress = self;

  if(!isDefined(fortress.teamattempts)) {
    fortress.teamattempts = [];
  }

  fortress function_453a644eb5a9ce81(player.team);

  if(!arraycontains(fortress.teamattempts[player.team].var_654ea1bf1f6b99d1, player)) {
    fortress.teamattempts[player.team].var_654ea1bf1f6b99d1[fortress.teamattempts[player.team].var_654ea1bf1f6b99d1.size] = player;
  }

  if(!arraycontains(fortress.teamattempts[player.team].activeplayers, player)) {
    fortress.teamattempts[player.team].activeplayers[fortress.teamattempts[player.team].activeplayers.size] = player;
  }

  if(!isDefined(fortress.teamattempts[player.team].attemptevents)) {
    fortress.teamattempts[player.team].attemptevents = [];
  }

  attemptevent = spawnStruct();
  attemptevent.unoid = player getplayerunoid();
  attemptevent.type = "attempt_enter";

  if(isDefined(reason)) {
    attemptevent.reason = reason;
  } else {
    attemptevent.reason = "enter_volume";
  }

  if(isDefined(timestamp)) {
    attemptevent.timestamp = timestamp;
  } else {
    attemptevent.timestamp = gettime();
  }

  if(!isDefined(fortress.teamattempts[player.team].attemptevents)) {
    fortress.teamattempts[player.team].attemptevents = [];
  }

  fortress.teamattempts[player.team].attemptevents[fortress.teamattempts[player.team].attemptevents.size] = attemptevent;
}

function private function_da11fb82e02a1ca0(player, reason, success, timestamp, team) {
  fortress = self;

  if(!isDefined(team)) {
    team = player.team;
  }

  if(!isDefined(fortress.teamattempts)) {
    fortress.teamattempts = [];
  }

  if(!isDefined(fortress.teamattempts[team])) {
    fortress.teamattempts[team] = spawnStruct();
  }

  if(isDefined(fortress.teamattempts[team].activeplayers) && arraycontains(fortress.teamattempts[team].activeplayers, player)) {
    fortress.teamattempts[team].activeplayers = arrayremove(fortress.teamattempts[team].activeplayers, player);
  }

  attemptevent = spawnStruct();
  attemptevent.unoid = player getplayerunoid();
  attemptevent.type = "attempt_exit";
  attemptevent.reason = reason;

  if(isDefined(timestamp)) {
    attemptevent.timestamp = timestamp;
  } else {
    attemptevent.timestamp = gettime();
  }

  if(!isDefined(fortress.teamattempts[team].attemptevents)) {
    fortress.teamattempts[team].attemptevents = [];
  }

  fortress.teamattempts[team].attemptevents[fortress.teamattempts[team].attemptevents.size] = attemptevent;
}

function function_453a644eb5a9ce81(team) {
  fortress = self;

  if(!isDefined(fortress.teamattempts)) {
    fortress.teamattempts = [];
  }

  if(isDefined(fortress.teamattempts[team])) {
    return;
  }

  var_c462ab6fe29dfc9c = spawnStruct();
  var_c462ab6fe29dfc9c.activeplayers = [];
  var_c462ab6fe29dfc9c.fortress = string(fortress.name);
  var_c462ab6fe29dfc9c.starttime = gettime();
  var_c462ab6fe29dfc9c.endtime = undefined;
  var_c462ab6fe29dfc9c.team = team;
  var_c462ab6fe29dfc9c.var_654ea1bf1f6b99d1 = [];
  var_c462ab6fe29dfc9c.mission = fortress.task.ref;

  if(isDefined(fortress.missioncleared)) {
    var_c462ab6fe29dfc9c.mission = "secondary_objective";
  }

  fortress.teamattempts[team] = var_c462ab6fe29dfc9c;
}

function function_f33ab5fd3c041336(team, success) {
  assert(isDefined(team) && isDefined(self.teamattempts[team]));

  if(!isDefined(self.attempts)) {
    self.attempts = 0;
  }

  self.attempts++;

  if(success) {
    if(!isDefined(self.successes)) {
      self.successes = 0;
    }

    self.successes++;
  } else {
    if(!isDefined(self.failures)) {
      self.failures = 0;
    }

    self.failures++;
  }

  attemptstruct = self.teamattempts[team];
  attemptstruct.endtime = gettime();
  attemptstruct.success = success;
  attemptstruct.teamsize = teams::getteamcount(team, 0);
  self.teamattempts[team] = undefined;
  function_233893654d77c47(attemptstruct);
}

function function_233893654d77c47(attemptdata) {
  playerevents = [];

  if(attemptdata.attemptevents.size > 0) {
    foreach(ae in attemptdata.attemptevents) {
      playerevents[playerevents.size] = ["event_type", ae.type, "reason", ae.reason, "timestamp", ae.timestamp, "uno_id", ae.unoid];
    }
  }

  var_1d3416f259b7b0e7 = ["player_events", playerevents, "fortress", attemptdata.fortress, "success", attemptdata.success, "mission", attemptdata.mission, "start_time", attemptdata.starttime, "end_time", attemptdata.endtime, "team", attemptdata.team, "team_size", attemptdata.teamsize, "team_participation_count", attemptdata.var_654ea1bf1f6b99d1.size];
  dlog_recordevent("dlog_event_br_stronghold_attempt", var_1d3416f259b7b0e7);
}

function function_75d9144fab811d63() {
  player = self;
  playerteam = player.sessionteam;

  if(!isDefined(playerteam)) {
    playerteam = player.team;
  }

  teamsize = teams::getteamcount(playerteam, 0);
  maxteamsize = game_utility::function_f24780eadd3fb772();

  if(teamsize > maxteamsize) {
    params = ["utc_connect_time_s", player.pers["telemetry"].utc_connect_time_s, "team", playerteam, "join_type", player getjointype(), "skill", player getskill(), "party_id", player getpartyid(), "is_party_host", istrue(level.onlinegame) ? player isfireteamleader() : 0, "was_keyboardmouse", player function_a36eded60cdc3922() != 1, "map", level.mapname, "playlist_id", getplaylistid(), "playlist_name", getplaylistname(), "game_type", game_utility::getgametype(), "sub_game_type", game_utility::getgametype(), "connect_index", player.pers["telemetry"].connect_index ?? 0, "lobby_id", isDefined(getlobbyid()) ? getlobbyid() : "", "is_ranked", istrue(level.leagueplaymatch) || istrue(level.var_309e3d9dac389de6) ? 1 : 0];
    player dlog_recordplayerevent("dlog_event_br_player_oversize_team", params);
  }
}

function function_2295232c222ad384() {
  poi = "unknown";
  shname = "unknown";
  shorigin = "unknown";
  shtier = br_strongholds::function_999adf66330f4aa8();
  attempts = 0;
  successes = 0;
  failures = 0;
  playerdeaths = 0;
  agentdeaths = 0;
  loadoutstaken = 0;
  missioncleared = 0;
  keypickedup = istrue(self.keypickedup);
  unlocked = self.isblacksite && self.unlocked;

  if(isDefined(self.poiname)) {
    poi = self.poiname;
  }

  if(isDefined(self.name)) {
    shname = string(self.name);
  }

  if(isDefined(self.origin)) {
    shorigin = string(self.origin);
  }

  if(isDefined(self.attempts)) {
    attempts = self.attempts;
  }

  if(isDefined(self.successes)) {
    successes = self.successes;
  }

  if(isDefined(self.failures)) {
    failures = self.failures;
  }

  if(isDefined(self.playerdeaths)) {
    playerdeaths = self.playerdeaths;
  }

  if(isDefined(self.agentskilled)) {
    agentdeaths = self.agentskilled;
  }

  if(isDefined(self.crate) && isDefined(self.crate.var_43355c6fab4683be)) {
    loadoutstaken = self.crate.var_43355c6fab4683be.size;
  }

  if(isDefined(self.missioncleared)) {
    missioncleared = istrue(self.missioncleared);
  }

  args = ["poi", poi, "name", shname, "origin", shorigin, "tier", shtier, "is_blacksite", istrue(self.isblacksite), "attempts", attempts, "successes", successes, "failures", failures, "player_deaths", playerdeaths, "ai_deaths", agentdeaths, "loadouts_taken", loadoutstaken, "mission_cleared", missioncleared, "key_picked_up", keypickedup, "blacksite_unlocked", unlocked];
  dlog_recordevent("dlog_event_br_stronghold_data", args);
}

function initcashtracking() {
  level.cashtypes = [];
  level.cashtypes[level.cashtypes.size] = "loot";
  level.cashtypes[level.cashtypes.size] = "mission";
  level.cashtypes[level.cashtypes.size] = "combat";
  level.cashtypes[level.cashtypes.size] = "cache";
  level.cashtypes[level.cashtypes.size] = "cache_legendary";
  level.cashtypes[level.cashtypes.size] = "cache_scavenger";
  level.cashtypes[level.cashtypes.size] = "cache_secretstash";
  level.cashtypes[level.cashtypes.size] = "reusable_cache";
  level.cashtypes[level.cashtypes.size] = "cache_personal_supply";
  level.cashtypes[level.cashtypes.size] = "cache_personal_legacy";
  level.cashtypes[level.cashtypes.size] = "loot_chopper";
  level.cashtypes[level.cashtypes.size] = "c130_box";
  level.cashmetrics = [];

  foreach(team in level.teamnamelist) {
    data = spawnStruct();
    data.sources = [];
    data.totaldata = [];

    foreach(type in level.cashtypes) {
      data.sources[type] = 0;
      data.totaldata[type] = 0;
    }

    level.cashmetrics[team] = data;
  }

  level waittill(#"prematch_done");
  level thread recordinterval();
}

function recordinterval() {
  for(waittime = 60; !level.gameended; waittime = max(60 - updatetime, 0)) {
    level utility::waittill_notify_or_timeout("game_ended", waittime);
    starttime = gettime();
    placements = gamescore::getteamscoreplacements();

    foreach(team in level.teamnamelist) {
      if(!isDefined(team)) {
        continue;
      }

      time = matchdata::gettimefrommatchstart(gettime());
      eventparams = ["match_complete", 0, "time", time, "team", team, "placement", placements[team]];

      foreach(type in level.cashtypes) {
        value = level.cashmetrics[team].sources[type];
        eventparams[eventparams.size] = "cash_source_" + type;
        eventparams[eventparams.size] = value;
        level.cashmetrics[team].totaldata[type] += value;
        level.cashmetrics[team].sources[type] = 0;
      }

      dlog_recordevent("dlog_event_blood_money_interval", eventparams);
      waitframe();
    }

    updatetime = (gettime() - starttime) * 0.001;
  }

  time = matchdata::gettimefrommatchstart(gettime());
  placements = gamescore::getteamscoreplacements();

  foreach(team in level.teamnamelist) {
    eventparams = ["match_complete", 1, "time", time, "team", team, "placement", placements[team]];

    foreach(type in level.cashtypes) {
      value = level.cashmetrics[team].totaldata[type];
      eventparams[eventparams.size] = "cash_source_" + type;
      eventparams[eventparams.size] = value;
    }

    dlog_recordevent("dlog_event_blood_money_interval", eventparams);
  }
}

function trackcashevent(player, type, amount) {
  if(!(isDefined(level.cashmetrics) && isDefined(player) && isDefined(player.team))) {
    return;
  }

  team = player.team;
  level.cashmetrics[team].sources[type] += amount;
}

function onmatchstartbr() {
  thread _onmatchstartbr();
}

function _onmatchstartbr() {
  waittillframeend();
  assert(isarray(level.players));
  maxteamsize = level.maxteamsize ?? 0;
  playercount = level.players.size;
  teamcount = getteamcount();
  humanplayercount = 0;

  foreach(player in level.players) {
    if(isbot(player) || player isplayerheadless()) {
      continue;
    }

    humanplayercount++;
  }

  kioskrespawncost = level.var_4ace53e164079136.teamrevivecost ?? 0;
  var_dbd7da832b22847c = level.usegulag ?? 0;

  if(isDefined(level.gulag)) {
    gulagmaxuses = level.gulag.maxuses ?? 0;
    gulagstartingarmor = level.gulag.numarmorhealth ?? 0;
    gulagspawnloot = level.gulag.spawnloot ?? 0;
  } else {
    gulagmaxuses = 0;
    gulagstartingarmor = 0;
    gulagspawnloot = 0;
  }

  missiontypeinfo = [];

  if(getdvarint(@ "scr_br_quests_enabled", 1) && isDefined(level.questinfo)) {
    foreach(type, info in level.questinfo.tabletinfo) {
      assert(isstring(type));
      missiontypeinfo[missiontypeinfo.size] = "name";
      missiontypeinfo[missiontypeinfo.size] = type;
      isenabled = istrue(info.enabled);
      missiontypeinfo[missiontypeinfo.size] = "is_enabled";
      missiontypeinfo[missiontypeinfo.size] = isenabled;
    }
  }

  playlistid = getplaylistid();
  prematchendtime = level.prematchendtime ?? -1;
  frame_duration = getframeduration();
  challenge_game_type = challenges::function_9edd00e9e48c0821() ?? 0;
  dlog_recordevent("dlog_event_br_server_match_start", ["br_mission_type_info", missiontypeinfo, "map", level.script, "sub_game_type", game_utility::getgametype(), "max_team_size", maxteamsize, "player_count", playercount, "human_player_count", humanplayercount, "team_count", teamcount, "kiosk_respawn_cost", kioskrespawncost, "gulag_active", var_dbd7da832b22847c, "gulag_max_uses", gulagmaxuses, "gulag_starting_armor", gulagstartingarmor, "gulag_spawn_loot", gulagspawnloot, "prematch_end_time", prematchendtime, "playlist_id", playlistid, "frame_duration", frame_duration, "challenge_game_type", challenge_game_type, "ui_bot_count", manager::function_6f7e22d4e6adac55(), "bba_enabled", istrue(namespace_ddca46d216b096e2::isenabled())]);
}

function getteamcount() {
  teamcount = 0;

  foreach(team in level.teamnamelist) {
    teamplayers = teams::getteamdata(team, "players");

    if(teamplayers.size > 0 || isDefined(level.uibotmanager) && teams::getteamdata(team, "UIBotCount") > 0) {
      teamcount++;
    }
  }

  return teamcount;
}

function function_4e78ec287f90302a() {
  if(!branalytics_validation()) {
    return;
  }

  guardsattacked = 0;
  riotstriggered = 0;
  riotscompleted = 0;

  if(isDefined(level.gulag) && isDefined(level.gulag.arenas)) {
    foreach(arena in level.gulag.arenas) {
      guardsattacked += arena.var_3afe96a52c3f4adc ?? 0;
      riotstriggered += arena.var_213de37e9567863a ?? 0;
      riotscompleted += arena.riotscompleted ?? 0;
    }
  }

  dlog_recordevent("dlog_event_br_riot_totals", ["guards_attacked", guardsattacked, "riots_triggered", riotstriggered, "riots_completed", riotscompleted]);
}

function function_97aaf58ee5152114(arenaid, circleindex, result, participants, leftovers, releasedplayers) {
  if(!branalytics_validation()) {
    return;
  }

  dlog_recordevent("dlog_event_gulagbreak_result", ["arena", arenaid, "circle_index", circleindex, "result", result, "participants", participants, "leftovers", leftovers, "released", releasedplayers]);
}

function function_dbab3fcf4e472e0b(result, fail_reason) {
  if(!branalytics_validation()) {
    return;
  }

  self dlog_recordplayerevent("dlog_event_reinforcement_flare_use", ["result", result, "fail_reason", fail_reason, "circle_index", isDefined(level.br_circle) && isDefined(level.br_circle.circleindex) ? level.br_circle.circleindex : -1]);
}

function function_1d9ce94acd8288a1(squadtotal, placement, totalcash, looted, contracts, valuables, lostondeath, var_d80efe3fe45117fa) {
  if(!branalytics_validation()) {
    return;
  }

  self dlog_recordplayerevent("dlog_event_br_plunder_match_totals", ["total_squad_cash", int(squadtotal), "placement", int(placement), "total_cash", int(totalcash), "looted_cash", int(looted), "contract_cash", int(contracts), "valuable_cash", int(valuables), "cash_lost_on_death", int(lostondeath), "cash_lost_on_purchase", int(var_d80efe3fe45117fa)]);
}

function function_3778f37c09318ff7(player, treelevel) {
  if(!branalytics_validation()) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_br_ff_tree_level_achieved", ["player" + "_x", player.origin[0], "player" + "_y", player.origin[1], "player" + "_z", player.origin[2], "player" + "_pitch", utility::getplayerpitch(player), "player" + "_yaw", utility::getplayeryaw(player), "circle_index", level.br_circle.circleindex ?? -1, "tree_level", treelevel]);
}

function function_321f1c3b243efd10(valuablename, basevalue, quantity, cashtotal, player) {
  if(!branalytics_validation()) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_valuable_sold", ["valuable_name", valuablename, "base_sell_value", basevalue, "quantity", quantity, "cash_total", cashtotal, "match_time", game_utility::gettimepassed(), "closest_poi", poi::function_c14b808f44505866(player.origin), "player_plunder_count", player currency::get_currency_amount("cash"), "player_plunder_banked", player.plunderbanked]);
}

function private function_b10a6237441cd488() {
  time = matchdata::gettimefrommatchstart(gettime());
  time = int(clamp(time, 0, 2147483647));
  game_type = game_utility::getgametype();
  map_name = game_utility::getmapname();
  playlist_id = 0;
  playlist_name = "";

  if(game_utility_mp::matchmakinggame()) {
    playlist_id = getplaylistid();
    playlist_name = getplaylistname();
  }

  return ["map_name", map_name ?? "", "game_type", game_type ?? "", "playlist_id", playlist_id ?? 0, "playlist_name", playlist_name ?? ""];
}

function function_b63e427a9d8c7f20(activitytype = "unknown", activityorigin = (0, 0, 0), activityinstanceid = -1) {
  var_1d3416f259b7b0e7 = ["activity_type", activitytype, "activity_instance_id", activityinstanceid, "activity_x", activityorigin[0], "activity_y", activityorigin[1], "activity_z", activityorigin[2]];
  dlog_recordevent("dlog_event_br_bongo_activity_init", var_1d3416f259b7b0e7);
}

function function_63a0465c6e14c930(activityinstance, player) {
  if(!isDefined(player)) {
    return;
  }

  activityinstanceid = activityinstance.id;
  var_a106364c0b46144c = activityinstance.var_bb1d8da7823929c3.id;
  player.var_2600924941bba80e = (player.var_2600924941bba80e ?? 0) + 1;
  player.var_27eda16ebaada9df = player.var_27eda16ebaada9df ?? [];
  player.var_27eda16ebaada9df[activityinstanceid] = {
    #var_c552d32715853a2f: gettime(), #id: player.var_2600924941bba80e
  };
  player function_8c1486cbdf085e91(player.origin, activityinstanceid, var_a106364c0b46144c, player.var_2600924941bba80e);
}

function private function_8c1486cbdf085e91(playerorigin, activityinstance, var_943930a8be177dc9, var_619217a97e0cbb9a) {
  assert(isPlayer(self));

  if(!isDefined(activityinstance)) {
    activityinstance = -1;
  }

  if(!isDefined(playerorigin)) {
    playerorigin = (0, 0, 0);
  }

  if(!isDefined(var_943930a8be177dc9)) {
    var_943930a8be177dc9 = -1;
  }

  var_1d3416f259b7b0e7 = ["player_x", playerorigin[0], "player_y", playerorigin[1], "player_z", playerorigin[2], "activity_instance_id", activityinstance, "activity_activation_id", var_619217a97e0cbb9a, "activity_parent_id", var_943930a8be177dc9];
  self dlog_recordplayerevent("dlog_event_br_bongo_activity_player_start", var_1d3416f259b7b0e7);
}

function function_d9845418c8b51cff(activityinstance, player, var_67d65d44a8ce8450, var_cd156d55d43f7689, var_cd156a55d43f6ff0, var_cd156b55d43f7223, var_cd157055d43f7d22) {
  if(!isDefined(player)) {
    return;
  }

  activityinstanceid = activityinstance.id;
  var_a106364c0b46144c = activityinstance.var_bb1d8da7823929c3.id;
  var_27eda16ebaada9df = player.var_27eda16ebaada9df[activityinstanceid];
  var_98fbb88204cc722d = gettime() - var_27eda16ebaada9df.var_c552d32715853a2f;
  var_c3c7693fe82ade91 = "unknown";

  if(isDefined(var_67d65d44a8ce8450)) {
    var_c3c7693fe82ade91 = var_67d65d44a8ce8450;
  } else {
    switch (activity_instance_common::getactivitystate(activityinstance)) {
      case #"hash_6b254522a347587b":
        var_c3c7693fe82ade91 = activityinstance.successfullycompleted == 1 ? "activity_success" : "activity_failed";
        break;
      case #"hash_b29bc111252c5ff3":
        var_c3c7693fe82ade91 = "activity_cleanup";
        break;
      case #"hash_d9fe739ef1ff5d6f":
        var_c3c7693fe82ade91 = isalive(player) ? "activity_left" : "player_death";
        break;
      case #"hash_52776813dae194d3":
        var_c3c7693fe82ade91 = "activity_idle_left";
        break;
    }
  }

  player function_4de18a1a0c3bfeb0(player.origin, activityinstanceid, var_a106364c0b46144c, var_27eda16ebaada9df.id, var_98fbb88204cc722d, var_c3c7693fe82ade91, var_cd156d55d43f7689, var_cd156a55d43f6ff0, var_cd156b55d43f7223, var_cd157055d43f7d22);
  player.var_27eda16ebaada9df[activityinstanceid] = undefined;
}

function private function_4de18a1a0c3bfeb0(playerorigin, activityinstance, var_943930a8be177dc9, var_619217a97e0cbb9a, var_98fbb88204cc722d, var_fef04bc695325fb5, var_2369049b9777bf7d, var_2369019b9777b8e4, var_2369029b9777bb17, var_2368ff9b9777b47e) {
  assert(isPlayer(self));

  if(!isDefined(activityinstance)) {
    activityinstance = -1;
  }

  if(!isDefined(var_943930a8be177dc9)) {
    var_943930a8be177dc9 = -1;
  }

  if(!isDefined(playerorigin)) {
    playerorigin = (0, 0, 0);
  }

  if(!isDefined(var_98fbb88204cc722d)) {
    var_98fbb88204cc722d = 0;
  }

  if(!isDefined(var_fef04bc695325fb5)) {
    var_fef04bc695325fb5 = "unknown";
  }

  if(!isDefined(var_2369049b9777bf7d)) {
    var_2369049b9777bf7d = 0;
  }

  if(!isDefined(var_2369019b9777b8e4)) {
    var_2369019b9777b8e4 = 0;
  }

  if(!isDefined(var_2369029b9777bb17)) {
    var_2369029b9777bb17 = 0;
  }

  if(!isDefined(var_2368ff9b9777b47e)) {
    var_2368ff9b9777b47e = 0;
  }

  var_1d3416f259b7b0e7 = ["player_x", playerorigin[0], "player_y", playerorigin[1], "player_z", playerorigin[2], "activity_instance_id", activityinstance, "activity_activation_id", var_619217a97e0cbb9a, "time_spent_in_activity_ms", var_98fbb88204cc722d, "objective_result_a", var_2369049b9777bf7d, "objective_result_b", var_2369019b9777b8e4, "objective_result_c", var_2369029b9777bb17, "objective_result_d", var_2368ff9b9777b47e, "end_reason", var_fef04bc695325fb5, "activity_parent_id", var_943930a8be177dc9];
  self dlog_recordplayerevent("dlog_event_br_bongo_activity_player_end", var_1d3416f259b7b0e7);
}

function function_29ad92fb1ce29560(activityinstance, player) {
  if(!isDefined(player)) {
    return;
  }

  activityinstanceid = activityinstance.id;
  player.var_2600924941bba80e = (player.var_2600924941bba80e ?? 0) + 1;
  player.var_27eda16ebaada9df = player.var_27eda16ebaada9df ?? [];
  player.var_27eda16ebaada9df[activityinstanceid] = {
    #var_c552d32715853a2f: gettime(), #id: player.var_2600924941bba80e
  };
  player function_ab496846b5cc1425(player.origin, player.angles, activityinstanceid);
}

function private function_ab496846b5cc1425(playerorigin, playerangles, activityinstance) {
  assert(isPlayer(self));
  activityinstance = activityinstance ?? -1;
  playerorigin = playerorigin ?? (0, 0, 0);
  playerangles = playerangles ?? (0, 0, 0);
  var_1d3416f259b7b0e7 = ["player_x", playerorigin[0], "player_y", playerorigin[1], "player_z", playerorigin[2], "player_pitch", playerangles[0], "player_yaw", playerangles[1], "activity_instance_id", activityinstance];
  self dlog_recordplayerevent("dlog_event_br_bongo_cradle_bomb_player_enter", var_1d3416f259b7b0e7);
}

function function_ac82ba72661fcfd5(activityinstance, player, endreason) {
  if(!isDefined(player)) {
    return;
  }

  activityinstanceid = activityinstance.id;
  var_27eda16ebaada9df = player.var_27eda16ebaada9df[activityinstanceid];
  var_98fbb88204cc722d = isDefined(var_27eda16ebaada9df) ? gettime() - var_27eda16ebaada9df.var_c552d32715853a2f : -1;
  player function_e37ee52d8f00d45d(player.origin, player.angles, activityinstanceid, var_98fbb88204cc722d, endreason);
  player.var_27eda16ebaada9df[activityinstanceid] = undefined;
}

function private function_e37ee52d8f00d45d(playerorigin, playerangles, activityinstance, var_98fbb88204cc722d, var_32e5d2ef9e4f163e) {
  assert(isPlayer(self));
  activityinstance = activityinstance ?? -1;
  playerorigin = playerorigin ?? (0, 0, 0);
  playerangles = playerangles ?? (0, 0, 0);
  var_98fbb88204cc722d = var_98fbb88204cc722d ?? 0;
  var_32e5d2ef9e4f163e = var_32e5d2ef9e4f163e ?? "unknown";
  var_1d3416f259b7b0e7 = ["player_x", playerorigin[0], "player_y", playerorigin[1], "player_z", playerorigin[2], "player_pitch", playerangles[0], "player_yaw", playerangles[1], "activity_instance_id", activityinstance, "time_spent_inside_ms", var_98fbb88204cc722d, "exit_reason", var_32e5d2ef9e4f163e];
  self dlog_recordplayerevent("dlog_event_br_bongo_cradle_bomb_player_exit", var_1d3416f259b7b0e7);
}

function function_9e4ae8c5b22fc08a(playerorigin, perkname, var_939d17e9f88245bc, var_758ee51eafdae4de) {
  assert(isPlayer(self));
  playerorigin = playerorigin ?? (0, 0, 0);
  perkname = perkname ?? "unknown";
  var_939d17e9f88245bc = var_939d17e9f88245bc ?? 0;
  var_758ee51eafdae4de = var_758ee51eafdae4de ?? 0;
  var_1d3416f259b7b0e7 = ["player_x", playerorigin[0], "player_y", playerorigin[1], "player_z", playerorigin[2], "perk_name", perkname, "time_since_looted_ms", var_939d17e9f88245bc, "perk_duration_ms", var_758ee51eafdae4de];
  self dlog_recordplayerevent("dlog_event_br_bongo_perk_usage", var_1d3416f259b7b0e7);
}