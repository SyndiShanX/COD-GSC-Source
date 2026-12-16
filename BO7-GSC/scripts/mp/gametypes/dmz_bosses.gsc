/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\dmz_bosses.gsc
***********************************************/

#using script_16ea1b94f0f381b3;
#using script_2ac1b431c0f54d19;
#using script_3c9b67071a28b0ed;
#using script_63b3f723ec33db92;
#using script_7466563c270fa1d2;
#using script_7b6e624e36c4b29b;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\emp_debuff;
#using scripts\mp\flags;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\dmz_debug;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\poi;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\utility\debug;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\teams;

#namespace dmz_bosses;

function autoexec init() {
  utility::registersharedfunc(#"dmz_bosses", #"hash_a11b8be27462ec52", &initbosses);
  utility::registersharedfunc(#"dmz_bosses", #"spawnmatchstartbosses", &spawnmatchstartbosses);
  utility::registersharedfunc(#"dmz_bosses", #"hash_bc5677a54ce8ef0a", &revealbosslocation);
}

function initbosses() {
  level.bosses = [];
  level.bosscategories = [];
  function_7b6cb99767b6b188("additive", getdvarint(@ "hash_f0a1d4031cb20fe9", 1));
  function_7b6cb99767b6b188("main", getdvarint(@ "hash_48d8172671e73a92", 5));
  level.var_38d515527e26ebd = getdvarint(@ "hash_5838a46670c2521f", 4000);
  level.var_fe7fd84db447fe0b = getdvarint(@ "hash_1f7fc5197974a94f", 2000);
  level.var_3c1f70b9e3e0dc10 = getdvarint(@ "hash_ead6fbe92bc47426", 6000);
  level.var_e05429687d6711be = getdvarint(@ "hash_31f0a801b6bc5215", 1) == 1;
  level.var_9b32f3255542d1f7 = getdvarint(@ "hash_f03824c32a6e9662", 12000);
  dmz_bosses_mi8jugg::mi8jugg_register();
  dmz_bosses_chemist::chemist_register();
  dmz_bosses_pyro::pyro_register();

  if(game_utility::function_87c1e942653b7c63()) {
    totalweight = 0;
    var_797dc413c29873b1 = undefined;

    foreach(boss in level.bosses) {
      if(isDefined(boss.caseweight)) {
        totalweight += boss.caseweight;

        if(!isDefined(var_797dc413c29873b1)) {
          var_797dc413c29873b1 = boss.name;
        }
      }
    }

    randomweight = randomint(totalweight + 1);

    foreach(boss in level.bosses) {
      if(isDefined(boss.caseweight)) {
        randomweight -= boss.caseweight;

        if(randomweight < 0) {
          var_797dc413c29873b1 = boss.name;
        }
      }
    }

    level.caseboss = var_797dc413c29873b1;
  } else if(game_utility::function_36de887ad1f5532e()) {
    level.caseboss = "getaway";
  }

  if(game_utility::function_238d71fc76232bef() || getdvarint(@ "hash_2be93dd484220a45", 0) == 1) {
    dmz_bosses_trapper::trapper_register();
  }

  level notify(#"hash_253129a3deaa268");

  level thread function_e5574b5c81b54635();
  level thread function_e9812a02bc402039();

  while(!isDefined(level.var_71a38c386291491e)) {
    waitframe();
  }

  if(poi::poi_issystemactive()) {
    poi::function_83e092dcbbd2ba3e("bossArea");
    level.poi_names[level.poi_names.size] = "bossArea";
    struct = spawnStruct();
    struct.agentdeaths = 0;
    function_17bbb7bf0dab18d0("bossArea", "everybody");
    level.var_71a38c386291491e.poi["bossArea"] = struct;
    function_56d1f269587ffc64("bossArea");
    level.var_95a1a2ff25c5288c["bossArea"] = [];
    var_428f19f04224c431 = spawnStruct();
    var_428f19f04224c431.script_poi = "bossArea";
    var_428f19f04224c431.var_fc6b0ef2b452122e = "orphan";
    var_428f19f04224c431.tuning = spawnStruct();
    var_428f19f04224c431.tuning.var_ee14ca6e8181bd86 = 0;
    var_428f19f04224c431.tuning.var_2fdda594ff89a52d = getdvarint(@ "hash_74e1d62fce88a3f6", 50);
    var_428f19f04224c431.var_78bcabc0658b4d55 = [];
    var_428f19f04224c431.agentdeaths = 0;
    var_428f19f04224c431.var_1926ea72d65cde1d = [];
    var_428f19f04224c431.spawnpackage_optional = [];
    var_428f19f04224c431.skits = [];
    level.poi["bossArea"]["subAreas"] = [];
    level.poi["bossArea"]["subAreas"][0] = var_428f19f04224c431;
    level.var_95a1a2ff25c5288c["bossArea"]["orphan"] = var_428f19f04224c431.tuning;
  }

  foreach(boss in level.bosses) {
    if(getdvarint(hashcat(@ "scr_", boss.name, "_disabled"), 0) == 1) {
      boss.disabled = 1;
    }

    if(getdvarint(function_a25a138aee38b449(boss.name), 0) == 1) {
      boss.disabled = 0;
    }

    if(isDefined(boss.spawncategoryname) && !boss.disabled) {
      level.bosscategories[boss.spawncategoryname].bosses[level.bosscategories[boss.spawncategoryname].bosses.size] = boss.name;
    }
  }

  if(getdvarint(@ "hash_d4c9b49a2e48d72", 0) != 1) {
    function_38d5e359a22bbb71();
  }

  foreach(boss in level.bosses) {
    if(!boss.disabled) {
      if(isDefined(boss.initfunc)) {
        [[boss.initfunc]](boss);
      }

      if(isDefined(boss.spawnfunc)) {
        [[boss.spawnfunc]]();
      }
    }
  }
}

function function_a25a138aee38b449(bossname) {
  return hashcat(@ "scr_", bossname, "_enabled");
}

function function_7b6cb99767b6b188(name, maxspawned) {
  level.bosscategories[name] = spawnStruct();
  level.bosscategories[name].maxspawned = maxspawned;
  level.bosscategories[name].bosses = [];
  level.bosscategories[name].selected = [];
}

function function_a9827266a9e62040(bossdetails, bosscategory, chance) {
  bossdetails.var_825ffe3a2e9d3b95 = chance;
  bossdetails.spawncategoryname = bosscategory;
}

function function_38d5e359a22bbb71() {
  foreach(category in level.bosscategories) {
    totalchance = 0;

    foreach(boss in category.bosses) {
      level.bosses[boss].disabled = 1;
      totalchance += level.bosses[boss].var_825ffe3a2e9d3b95;
    }

    if(category.maxspawned > category.bosses.size) {
      category.maxspawned = category.bosses.size;
    }

    for(i = 0; i < category.maxspawned; i++) {
      chance = randomfloat(totalchance);

      foreach(boss in category.bosses) {
        if(!arraycontains(category.selected, boss)) {
          chance -= level.bosses[boss].var_825ffe3a2e9d3b95;
        }

        if(chance <= 0) {
          category.selected[category.selected.size] = boss;
          level.bosses[boss].disabled = 0;
          totalchance -= level.bosses[boss].var_825ffe3a2e9d3b95;
          break;
        }
      }
    }
  }
}

function registerboss(detailsstruct) {
  level.bosses[detailsstruct.name] = detailsstruct;
  level.bosses[detailsstruct.name].instances = [];
}

function function_69c16ee974a58fcb(name, skipreveal) {
  instance = spawnStruct();
  instance.var_b2596b0f06a9e7a1 = [];
  instance.var_630f0fdf067f10a7 = [];
  instance.name = name;
  level.bosses[name].instances[level.bosses[name].instances.size] = instance;

  if(!skipreveal) {
    instance thread function_4b15df28151b5b89();
  }

  return instance;
}

function function_3d8cd01359eaae43(origin, icon) {
  self.curorigin = origin;
  self.offset3d = (0, 0, 50);
  gameobjects::requestid(1, 1, undefined, 1, 1);

  if(isDefined(icon)) {
    objidpoolmanager::update_objective_icon(self.objidnum, icon);
  }

  if(isDefined(self.objidnum)) {
    var_1e1ecace3b3c2a63 = getdvarint(@ "hash_5cdea3a4c5246c8f", level.var_38d515527e26ebd);
    var_ee7bc8b53cebd37e = getdvarint(@ "hash_a134915451de90c6", level.var_38d515527e26ebd * 1.05);
    objidpoolmanager::function_de3fb937d4f45f38(self.objidnum, var_1e1ecace3b3c2a63, var_ee7bc8b53cebd37e);
  }

  objective_setbackground(self.objidnum, 1);
  objidpoolmanager::update_objective_setzoffset(self.objidnum, 100);

  if(getdvarint(@ "hash_5d815786c431535b", 1)) {
    objective_removeallfrommask(self.objidnum);
    objective_showtoplayersinmask(self.objidnum);
  }
}

function spawnmatchstartbosses() {
  foreach(boss in level.bosses) {
    if(boss.disabled) {
      continue;
    }

    if(isDefined(boss.var_3e06982b5b53e7a)) {
      [[boss.var_3e06982b5b53e7a]]();
    }
  }
}

function spawnboss(name, loc) {
  [[level.bosses[name].spawnfunc]](loc);
}

function function_2fc885345d040baf(name, var_4d3a4e313aecf79c, casename) {
  self.var_4f8a92ebabf37ee = 0;
  self.var_2517193969180a2e = var_4d3a4e313aecf79c;
  self.battlechatterallowed = 0;
  self.bossname = name;
  self.var_469e4ea30ce637a8 = 1;
  self function_9988583b72e33c15();
  thread function_28402a8ce3e5a94c(name, casename);
}

function function_28402a8ce3e5a94c(name, casename, droptagname) {
  self endon(#"boss_despawn");
  instance = self.bossinstance;
  self waittill(#"death", killer);

  if(isDefined(killer) && isDefined(killer.vehicletype)) {
    if(isDefined(killer.owner)) {
      killer = killer.owner;
    }
  }

  if(isDefined(instance)) {
    instance notify(#"boss_death");
    instance.killed = 1;
    instance.killer = killer;
  }

  if(isDefined(killer) && isDefined(killer.team)) {
    players = teams::getteamdata(killer.team, "players");

    foreach(player in players) {
      if(!isDefined(player.var_a70c1ad2ccf56b6d)) {
        player.var_a70c1ad2ccf56b6d = 0;
      }

      player.var_a70c1ad2ccf56b6d++;
    }
  }

  droploot(casename, droptagname);
}

function droploot(var_7d8d84961a248062, droptagname) {
  dropstruct = pickups::function_f71dd588dc4f6288();

  if(isDefined(droptagname)) {
    droporigin = self gettagorigin(droptagname);
    dropangles = self gettagangles(droptagname);
  } else {
    droporigin = self.origin;
    dropangles = self.angles;
  }

  spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(droporigin, dropangles);
  namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_valuable_gold_skull", 1, spawnoptions);
  namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_killstreak_auav", 1, spawnoptions);

  if(randomfloat(1) > 0.3) {
    namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_plate_carrier_2", 1, spawnoptions);
    return;
  }

  namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_killstreak_auav", 1, spawnoptions);
}

function function_523799be1eb70923(agent, spawnedbackpack, mission) {}

function function_ae3612d8f1ca37fd(bossname) {
  return utility::array_random(level.bosses[bossname].spawnstructs);
}

function function_3a55193e2c612187(bossa, bossb) {
  if(isDefined(bossa.instances[0].boss)) {
    origina = bossa.instances[0].boss.origin;
  } else {
    origina = bossa.instances[0].spawnloc;
  }

  if(isDefined(bossb.instances[0].boss)) {
    originb = bossb.instances[0].boss.origin;
  } else {
    originb = bossb.instances[0].spawnloc;
  }

  return distance(level.var_6cd0329cbb988f80, origina) < distance(level.var_6cd0329cbb988f80, originb);
}

function function_9764139090a2762d(instance) {
  if(isDefined(instance.boss) && isDefined(instance.boss.origin)) {
    return true;
  } else if(isDefined(instance.spawnloc)) {
    return true;
  }

  return false;
}

function revealbosslocation(player, showicon = 1, origin) {
  availablebosses = [];

  foreach(boss in level.bosses) {
    if(isDefined(boss.instances[0]) && isDefined(boss.revealfunc) && function_9764139090a2762d(boss.instances[0])) {
      availablebosses[availablebosses.size] = boss;
    }
  }

  level.var_6cd0329cbb988f80 = origin;
  bosses = arraysort(availablebosses, undefined, &function_3a55193e2c612187);

  foreach(boss in bosses) {
    var_d346a96804b3e66f = boss.instances[0][[boss.revealfunc]](player, showicon);

    if(var_d346a96804b3e66f) {
      break;
    }
  }
}

function function_4b15df28151b5b89() {
  self endon(#"boss_death");
  self waittill(#"boss_spawned");

  while(true) {
    wait 1;

    if(!isDefined(self.boss)) {
      return;
    }

    multi = 1;

    if(isDefined(self.boss.revealmulti)) {
      multi = self.boss.revealmulti;
    }

    players = player_utility::script_getplayersinradius(self.boss.origin, level.var_38d515527e26ebd * multi);

    foreach(player in players) {
      if(isDefined(self.var_b2596b0f06a9e7a1)) {
        if(arraycontains(self.var_b2596b0f06a9e7a1, player.team)) {
          continue;
        }

        if(isDefined(level.var_6006bb980952f429)) {
          [[level.var_6006bb980952f429]](self, player);
          continue;
        }

        function_1a82341d8134c141(player, self.name, 0);
      }
    }
  }
}

function function_1a82341d8134c141(player, bossname, showicon) {
  boss = level.bosses[bossname];

  if(isDefined(boss.instances[0]) && isDefined(boss.revealfunc)) {
    var_d346a96804b3e66f = boss.instances[0][[boss.revealfunc]](player, showicon);

    if(var_d346a96804b3e66f) {
      return;
    }
  }
}

function function_a781e2041bb84992(bossname) {
  boss = level.bosses[bossname];

  if(isDefined(boss.instances[0])) {
    objidpoolmanager::objective_playermask_showtoall(boss.instances[0].objidnum);
  }
}

function function_ee5cd6c99d3a31a5(dist) {
  self endon(#"death");
  objweapon = makeweapon("emp_pulse_mp");

  while(true) {
    wait 0.5;

    if(!isDefined(self)) {
      return;
    }

    players = player_utility::script_getplayersinradius(self.origin, dist);
    playedeffect = 0;

    foreach(player in players) {
      if(isDefined(player.vehicle) && !player.vehicle.var_240fd1eb1d0416cc) {
        if(!playedeffect) {
          playsoundatpos(self.origin, "iw9_emp_blast");
          playedeffect = 1;
        }

        thread function_bb29a2505284bc45(objweapon, player.vehicle);
      }
    }
  }
}

function function_bb29a2505284bc45(objweapon, ent) {
  ent thread function_95900a6b58b8619d(10, self);
  data = damage_utility::packdamagedata(self, ent, 1, objweapon, "MOD_EXPLOSIVE", self, self.origin);
  emp_debuff::function_1fdeda386a85c7c7(data, 10, 0);
}

function function_95900a6b58b8619d(duration, target) {
  self endon(#"death");
  target endon(#"death");
  self.var_240fd1eb1d0416cc = 1;

  while(duration > 0) {
    duration -= 0.1;

    if(distancesquared(self.origin, target.origin) < 122500) {
      self vehphys_parkingbrake(1);
      wait duration;
      break;
    }

    wait 0.1;
  }

  self vehphys_parkingbrake(0);
  self.var_240fd1eb1d0416cc = 0;
}

function function_ae39243a0fe759ef(boss, event) {
  level endon(#"game_ended");
  self endon(#"death");
  boss endon(#"death");

  if(!isDefined(event)) {
    event = "weapons_case_circle";
  }

  teamsalerted = [];

  while(game_utility::function_985c90b550503e0d()) {
    foreach(player in level.players) {
      if(!isbot(player) && player::isreallyalive(player) && !arraycontains(teamsalerted, player.team) && distance2d(player.origin, game_utility::questcircle_getorigin()) < level.var_9b32f3255542d1f7) {
        utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", event, player.team);
        teamsalerted[teamsalerted.size] = player.team;
      }
    }

    wait 5;
  }
}

function function_db57f0351c671a77() {
  boss = self;
  boss endon(#"death");

  while(true) {
    boss thread debug::drawsphere(boss.origin, 64, 0.05, (1, 0, 0));
    wait 0.05;
  }
}

function function_e9812a02bc402039() {
  level endon(#"game_ended");

  while(!flags::gameflagexists("<dev string:x24>")) {
    waitframe();
  }

  flags::gameflagwait("<dev string:x24>");

  while(true) {
    foreach(boss in level.bosses) {
      if(getdvarint(hashcat(@ "hash_99aa34f6e7fd419b", boss.name), 0)) {
        loc = spawnStruct();
        loc.bossloc = spawnStruct();
        loc.bossloc.origin = getclosestpointonnavmesh(level.players[0].origin + anglesToForward(level.players[0].angles) * 128);
        loc.bossloc.angles = level.players[0].angles;
        debug_spawnboss(boss.name, loc);
        setDvar(hashcat(@ "hash_99aa34f6e7fd419b", boss.name), 0);
      }
    }

    wait 1;
  }
}

function function_9e473f265756029b(bossname, origin, angles) {
  loc = spawnStruct();
  loc.spawnloc = spawnStruct();
  loc.spawnloc.origin = origin;
  loc.spawnloc.angles = angles;
  debug_spawnboss(bossname, loc);
}

function private function_e5574b5c81b54635() {
  while(true) {
    waitframe();

    if(getdvarint(@ "hash_4446d94f5c1cfbd2", 0) == 1) {
      foreach(agent in level.agentarray) {
        if(agent.category == "<dev string:x32>") {
          sphere(agent.origin, 10, (1, 0, 0));
        }
      }
    }

    dmz_debug::function_e82a4a3462eeffba();
  }
}

function debug_spawnboss(name, loc) {
  [[level.bosses[name].spawnfunc_debug]](loc.bossloc);
}

function init_dev_gui(bossname) {
  devgui::function_9082edeb5db93280("<dev string:x39>");
  devgui::add_devgui_command("<dev string:x48>" + bossname, "<dev string:x4f>" + bossname + "<dev string:x6b>");
  devgui::function_77df7fe7dd273e10();
}

function private function_9be3989a14592cbd() {
  level.var_32addc095bd6d8f6 = spawnStruct();
  level.var_32addc095bd6d8f6.active = [];

  foreach(boss in level.bosses) {
    level.var_32addc095bd6d8f6.active[boss.name] = [];
  }

  level.var_32addc095bd6d8f6.archive = [];
}

function private function_79d1bb3dcfbdd613(name, poi, player) {
  struct = spawnStruct();
  struct.boss_name = name;
  struct.boss_poi = poi;
  struct.combat_start_timestamp = gettime();
  struct.player_position_x = player.origin[0];
  struct.player_position_y = player.origin[1];
  struct.player_position_z = player.origin[2];
  struct.player = player;
  return struct;
}

function function_629be6c04a0ba5f0(name, player) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  player endon(name + "dlogEnd");
  player waittill(#"death", killer);
  deathreason = isPlayer(killer) ? "player killed by player" : "player killed by agents";
  level.var_32addc095bd6d8f6.active[player.guid].boss_outcome = deathreason;
  function_35dc282c87b939d5(name, player);
}

function function_4141fb64fc319306(name, player, var_fcdef177c65a8cf9, dist) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  player endon(name + "dlogEnd");
  distsq = dist * dist;

  while(distance2dsquared(player.origin, var_fcdef177c65a8cf9.origin) < distsq) {
    wait 1;
  }

  function_59c79f57ac4935d0(name, player);
}

function function_faac2bf878ff2474(name, poi, player, var_fcdef177c65a8cf9, dist) {
  if(!isDefined(level.var_32addc095bd6d8f6)) {
    function_9be3989a14592cbd();
  }

  if(isDefined(level.var_32addc095bd6d8f6.active[name][player.guid])) {
    return;
  }

  level.var_32addc095bd6d8f6.active[name][player.guid] = function_79d1bb3dcfbdd613(name, poi, player);

  if(isent(var_fcdef177c65a8cf9) && isDefined(dist)) {
    player thread function_4141fb64fc319306(name, player, var_fcdef177c65a8cf9, dist);
  }

  player thread function_629be6c04a0ba5f0(name, player);
}

function function_59c79f57ac4935d0(name, player) {
  if(!isDefined(level.var_32addc095bd6d8f6)) {
    function_9be3989a14592cbd();
  }

  if(!isDefined(level.var_32addc095bd6d8f6.active[name][player.guid])) {
    return;
  }

  level.var_32addc095bd6d8f6.active[name][player.guid].boss_outcome = "player fled";
  function_35dc282c87b939d5(name, player);
}

function function_565137e4cecd58d4(name) {
  if(!isDefined(level.var_32addc095bd6d8f6)) {
    function_9be3989a14592cbd();
  }

  foreach(active in level.var_32addc095bd6d8f6.active[name]) {
    active.boss_outcome = "boss killed";
    function_35dc282c87b939d5(name, active.player);
  }
}

function function_35dc282c87b939d5(name, player) {
  player notify(name + "dlogEnd");
  struct = level.var_32addc095bd6d8f6.active[name][player.guid];
  struct.combat_end_timestamp = gettime();
  player dlog_recordplayerevent("dlog_event_dmz_boss_encounter", ["boss_name", struct.boss_name, ".combat_start_timestamp", struct.combat_start_timestamp, "combat_end_timestamp", struct.combat_end_timestamp, "boss_outcome", struct.boss_outcome, "boss_poi", struct.boss_poi, "player_position_x", struct.player_position_x, "player_position_z", struct.player_position_z, "player_position_y", struct.player_position_y]);
  level.var_32addc095bd6d8f6.active[name][player.guid] = undefined;
}