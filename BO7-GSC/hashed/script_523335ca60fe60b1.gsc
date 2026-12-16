/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_523335ca60fe60b1.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_294bdda953661ca4;
#using script_2b51dca51198db31;
#using script_30a611dc97bb45c;
#using script_353e34c229ca1589;
#using scripts\mp\agents\agent_utils.gsc;
#using script_47921c3b43f0ab85;
#using script_4f9ce8d249a99f4a;
#using script_5c221b3ec14e0ff7;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using script_6dabfc832d68f8f6;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\dev;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\emp_debuff;
#using scripts\mp\flags;
#using scripts\mp\gameobjects;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_86f1b7b842521ffb;

function initbosses() {
  level endon(#"game_ended");
  var_7d6d21962fc1b2ee = game_utility_mp::function_4b7180ed8c2e9742("dmzbosssettings");

  if(!isDefined(var_7d6d21962fc1b2ee) || getdvarint(@ "hash_c35c7fedb1d1145b", 0)) {
    return;
  }

  level.var_5d16102aa60f03fa = [];
  level.var_7d6d21962fc1b2ee = var_7d6d21962fc1b2ee;
  level.var_38d515527e26ebd = getdvarint(@ "hash_5838a46670c2521f", var_7d6d21962fc1b2ee.revealdist);
  level.var_fe7fd84db447fe0b = getdvarint(@ "hash_1f7fc5197974a94f", var_7d6d21962fc1b2ee.var_8bbad51ab6034c47);
  level.var_3c1f70b9e3e0dc10 = getdvarint(@ "hash_ead6fbe92bc47426", var_7d6d21962fc1b2ee.var_3e0db48c91af28ce);
  level.var_e05429687d6711be = getdvarint(@ "hash_31f0a801b6bc5215", var_7d6d21962fc1b2ee.var_a3d680d906013f61) == 1;
  level.var_93dd7b0edf0420df = getdvarint(@ "hash_74e1d62fce88a3f6", var_7d6d21962fc1b2ee.agentcount);
  level.var_40b7226cf4e6a874 = getdvarint(@ "hash_44caeeb45e9f6d0d", var_7d6d21962fc1b2ee.var_29e6c88486fed509);
  level.var_7d6d21962fc1b2ee.var_8d9645b9c40b2476 = [];
  utility::registersharedfunc(#"bosses", #"hash_d9367d6b9c423d16", &function_691b5ff117b9dc61);

  foreach(bundlename in var_7d6d21962fc1b2ee.var_6712b72ab7c41f45) {
    bundle = getscriptbundle(bundlename.bossscriptbundle);

    if(!isDefined(bundle.var_dd1466b49f64253c)) {
      assertmsg("<dev string:x24>");
      continue;
    }

    if(bundle.var_a0c4ea30fd66a3a8) {
      hud_message::function_b4446495b4d8f194(hashcat(#"hash_67c74d0df00a1b35", bundle.var_dd1466b49f64253c), bundle.var_a0c4ea30fd66a3a8);
    }

    if(bundle.var_7927ac42c76e6c59) {
      hud_message::function_b4446495b4d8f194(hashcat(#"hash_906c11af4d0ba07a", bundle.var_dd1466b49f64253c), bundle.var_7927ac42c76e6c59);
    }

    level.var_7d6d21962fc1b2ee.var_8d9645b9c40b2476[bundle.var_dd1466b49f64253c] = bundle;
  }

  foreach(key in var_7d6d21962fc1b2ee.var_38482e6588b9e46a) {
    key.origin = (key.x, key.y, key.z);
    key.x = undefined;
    key.y = undefined;
    key.z = undefined;
  }

  utility::flag_set("dmz_bosses_bundled_processed");

  level thread function_e5574b5c81b54635();
  level thread function_e9812a02bc402039();
  thread dev::devcommandwatcher(@ "hash_f43381f780e64afb", &function_20d8a6e66495ddf2);

  while(!isDefined(level.var_71a38c386291491e)) {
    waitframe();
  }

  assert(isDefined(level.bosses), "<dev string:x50>");
  ai_mp_controller::function_7f833bacb64445a6();
  level thread function_692b3e9f4f52f8bc();
  flags::function_2f3408423ccc9b2e("prematch_done");
  level thread function_3198772c1ab7cf68(var_7d6d21962fc1b2ee);
}

function private function_3198772c1ab7cf68(var_7d6d21962fc1b2ee) {
  level endon(#"game_ended");

  foreach(index, var_89f13079e2d7d763 in var_7d6d21962fc1b2ee.var_c1dc2535d164c317) {
    var_dd1466b49f64253c = getscriptbundlefieldvalue(var_89f13079e2d7d763.bossscriptbundle, #"hash_1f2269a51947a8b1");
    boss = level.bosses[var_dd1466b49f64253c];

    if(!boss && var_dd1466b49f64253c == "lt_kreuger") {
      boss = level.bosses["lt_kreuger_cqb"];
    }

    if(boss) {
      boss.var_f118922d6f1d1e00 = index;
    }
  }

  utility::flag_wait("missions_initialized");

  foreach(player in level.players) {
    player function_c2d16d899cf50594();
  }

  callback::add(#"player_spawned", &function_c2d16d899cf50594);
  var_e31446af535fef72 = 0;

  if(!var_7d6d21962fc1b2ee.var_46a2a4413c20e378) {
    return;
  }

  var_a99731700ec558cb = arrayrandomize(getarraykeys(level.bosses));

  foreach(key in var_a99731700ec558cb) {
    boss = level.bosses[key];

    if(!isDefined(boss.bundle) && isDefined(level.var_7d6d21962fc1b2ee.var_8d9645b9c40b2476[boss.name])) {
      boss.bundle = level.var_7d6d21962fc1b2ee.var_8d9645b9c40b2476[boss.name];
    }

    if(boss.disabled || boss.var_ab1d8ce3367b1053) {
      continue;
    }

    boss.var_ab1d8ce3367b1053 = 1;

    if(boss.bundle.islieutenant && var_e31446af535fef72 >= level.var_40b7226cf4e6a874) {
      continue;
    }

    if(!boss.bundle.var_7cede2fb1066882d) {
      continue;
    }

    level thread spawnboss(boss.name);

    if(boss.bundle.islieutenant) {
      var_e31446af535fef72 += 1;
    }
  }
}

function private function_c2d16d899cf50594(params) {
  if(level.var_f665377328b10a5c) {
    return;
  }

  player = self;
  index = player function_292879d726c8535f();

  if(!isDefined(index)) {
    logstring("Boss Board Debug: " + player.name + " did not select a boss to spawn");
    return;
  }

  index -= 1;

  if(index < 0) {
    logstring("Boss Board Debug: " + player.name + " selected a boss to spawn with index = 0");
    return;
  }

  var_dd1466b49f64253c = getscriptbundlefieldvalue(level.var_7d6d21962fc1b2ee.var_c1dc2535d164c317[index].bossscriptbundle, #"hash_1f2269a51947a8b1");
  bossdetails = level.bosses[var_dd1466b49f64253c];

  if(!bossdetails && var_dd1466b49f64253c == "lt_kreuger") {
    bossdetails = level.bosses["lt_kreuger_cqb"];
  }

  if(!bossdetails) {
    logstring("Boss Board Debug: " + player.name + " selected a boss that we couldn't find with index: " + index);
    return;
  }

  if(!bossdetails.var_ab1d8ce3367b1053) {
    logstring("bossDetails Board Debug: " + player.name + " selected a bossDetails that we're spawning: " + bossdetails.name);
    level thread spawnboss(bossdetails.name, undefined, undefined, {
      #var_8d58fe6827176d1b: 1
    });
    bossdetails.var_ab1d8ce3367b1053 = 1;
  } else {
    logstring("bossDetails Board Debug: " + player.name + " selected a bossDetails that was already selected: " + bossdetails.name);
  }

  instance = bossdetails.instances[0];

  if(!instance) {
    logstring("bossDetails Board Debug: " + player.name + " selected a bossDetails that didn't have a valid instance: " + bossdetails.name);
    return;
  }

  level thread function_a646935fc7cc5b37(player, instance, bossdetails);
}

function private function_a646935fc7cc5b37(player, instance, bossdetails) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(!bossdetails.bundle.var_7086ac6a2b0dfb33) {
    assertmsg("<dev string:x75>" + instance.name);
    return;
  }

  team = player.team;
  utility::flag_wait(instance.name + "_spawned");

  if(!instance.boss && !instance.var_76fdd161c70f4df2) {
    return;
  }

  logstring("Boss Board Debug: " + player.name + " is having a spawned boss revealed to them: " + bossdetails.name);

  if(instance.var_8b90e5917b8a6d03.size && arraycontains(instance.var_8b90e5917b8a6d03, player)) {
    return;
  }

  var_14d75492fa831a52 = instance.boss.origin ?? instance.var_76fdd161c70f4df2.origin ?? instance.origin;

  if(level.var_5d16102aa60f03fa[bossdetails.bundle.var_7086ac6a2b0dfb33]) {
    return;
  }

  level.var_5d16102aa60f03fa[bossdetails.bundle.var_7086ac6a2b0dfb33] = 1;
  mission = mission_manager::registermission(bossdetails.bundle.var_7086ac6a2b0dfb33, #"hash_84bb74894ffbb189", var_14d75492fa831a52, instance.boss);
  missiontype = bossdetails.bundle.islieutenant ? "KillLT" : "KillBoss";
  step = mission_manager::function_ff8ddfb3fb979ed(mission, missiontype);
  activity_instance_common::function_46135a69bddfec2c(step);
  callback = mission_manager::function_4dfa8fd06db3477b(step, #"hash_fa93f6034d3ecee");

  if(callback) {
    [[callback]](step, instance.boss, instance);
  }

  mission_manager::function_eae597dddd10306f(mission, team);
}

function private function_292879d726c8535f() {
  if(!level.var_b1c84c4d00429b95 && getdvarint(@ "hash_5bb189e151d2110c", 0) > 0) {
    if(getdvarint(@ "hash_b76c26805007654d", 0)) {
      level.var_b1c84c4d00429b95 = 1;
    }

    return getdvarint(@ "hash_5bb189e151d2110c", 0);
  }

  return namespace_8847b452ba111ea8::function_189efb9dddbaac9c();
}

function function_692b3e9f4f52f8bc() {
  dmz_poi::function_473b30c6018b7b8f("bossArea", level.var_93dd7b0edf0420df);
}

function spawnboss(bossname, var_e4dc3f579adecaed, var_f56ce167602b6e19, params) {
  boss = level.bosses[bossname];

  if(!isDefined(boss.spawnfunc)) {
    return;
  }

  instance = var_e4dc3f579adecaed ?? function_69c16ee974a58fcb(bossname);
  instance.spawnparams = params;
  [[boss.spawnfunc]](instance);
  utility::flag_set(bossname + "_spawned");
  instance.spawnparams = undefined;

  if(instance.bundle.var_9fbef9660c19a43c) {
    instance thread function_b50e5f31ea171a17(var_f56ce167602b6e19, params);
  }

  return instance;
}

function private function_b50e5f31ea171a17(var_f56ce167602b6e19, params) {
  self notify(#"hash_8d693a96180eb7ef");
  self endon(#"hash_8d693a96180eb7ef");
  level endon(#"game_ended");
  instance = self;
  var_14d75492fa831a52 = instance.boss.origin ?? instance.origin;

  while(!var_14d75492fa831a52) {
    var_14d75492fa831a52 = instance.boss.origin ?? instance.origin;
    waitframe();
  }

  instance.origin = var_14d75492fa831a52;
  utility::flag_wait("missions_initialized");
  mission = mission_manager::registermission(instance.bundle.var_9fbef9660c19a43c, #"hash_84bb74894ffbb189", var_14d75492fa831a52, instance.boss);

  if(!mission) {
    return;
  }

  bossdetails = level.bosses[instance.name];
  missiontype = bossdetails.bundle.islieutenant ? "KillLT" : "KillBoss";
  step = mission_manager::function_ff8ddfb3fb979ed(mission, missiontype);
  activity_instance_common::function_46135a69bddfec2c(step);
  callback = mission_manager::function_4dfa8fd06db3477b(step, #"hash_fa93f6034d3ecee");

  if(callback) {
    thread[[callback]](step, instance.boss, instance);
  }

  if(var_f56ce167602b6e19 && var_f56ce167602b6e19.size > 0) {
    foreach(player in var_f56ce167602b6e19) {
      function_f78af8526b3b6c1(player, 1, params);
    }
  }
}

function function_25e8f8cb05725648(bossname) {
  return hashcat(@ "scr_", bossname, "_disabled");
}

function function_a25a138aee38b449(bossname) {
  return hashcat(@ "scr_", bossname, "_enabled");
}

function registerboss(detailsstruct) {
  var_7d6d21962fc1b2ee = game_utility_mp::function_4b7180ed8c2e9742("dmzbosssettings");

  if(!isDefined(var_7d6d21962fc1b2ee)) {
    return;
  }

  if(!isDefined(level.bosses)) {
    level.bosses = [];
  }

  level.bosses[detailsstruct.name] = detailsstruct;
  level.bosses[detailsstruct.name].instances = [];

  if(getdvarint(function_25e8f8cb05725648(detailsstruct.name), 0) == 1) {
    detailsstruct.disabled = 1;
  }

  if(isDefined(level.var_91e8dc6a0e5a3536) && !arraycontains(level.var_91e8dc6a0e5a3536, detailsstruct.name)) {
    detailsstruct.disabled = 1;
  }

  if(getdvarint(function_a25a138aee38b449(detailsstruct.name), 0) == 1) {
    detailsstruct.disabled = 0;
  }

  if(isDefined(detailsstruct.initfunc)) {
    [[detailsstruct.initfunc]](detailsstruct);

    init_dev_gui(detailsstruct.name);
  }
}

function function_18d3652c848b5a55(name) {
  if(!isDefined(level.bosses)) {
    level.bosses = [];
  }

  level.bosses[name] = undefined;
}

function function_2923085da9d763c3(name) {
  return level.bosses[name];
}

function function_91e0bb6d639bfb50(name, index) {
  return level.bosses[name].instances[index];
}

function private function_bf705c48c238a3de(name) {
  if(!level.bosses[name]) {
    return;
  }

  if(!isDefined(level.bosses[name].kills)) {
    level.bosses[name].kills = 0;
  }

  level.bosses[name].kills++;
}

function function_ad7ad46659e96699(name) {
  if(!level.bosses[name] || !level.bosses[name].kills) {
    return 0;
  }

  return level.bosses[name].kills;
}

function function_69c16ee974a58fcb(name) {
  instance = spawnStruct();
  instance.var_8b90e5917b8a6d03 = [];
  instance.var_630f0fdf067f10a7 = [];
  instance.name = name;
  instance.spawnloc = utility::array_random(level.bosses[name].spawnlocs);
  instance.bundle = function_f12aa382ff8a8d3(name);
  instance.index = level.bosses[name].instances.size;
  level.bosses[name].instances[instance.index] = instance;

  if(!(instance.bundle.var_72ee547df0aab1dc == 0) && !instance.bundle.var_9fbef9660c19a43c) {
    instance thread function_4b15df28151b5b89();
  }

  return instance;
}

function function_3d8cd01359eaae43(origin, icon, spawnparams, var_1e1ecace3b3c2a63) {
  self.curorigin = origin;
  self.offset3d = (0, 0, 50);
  gameobjects::requestid(1, 1, undefined, 1, 1);

  if(isDefined(icon)) {
    objidpoolmanager::update_objective_icon(self.objidnum, icon);
  }

  if(isDefined(self.objidnum) && getdvarint(@ "hash_cc7d161403f9a017", 1) && !spawnparams.var_8d58fe6827176d1b) {
    var_ee7bc8b53cebd37e = undefined;

    if(!isDefined(var_1e1ecace3b3c2a63)) {
      var_1e1ecace3b3c2a63 = getdvarint(@ "hash_5cdea3a4c5246c8f", level.var_38d515527e26ebd);
      var_ee7bc8b53cebd37e = getdvarint(@ "hash_a134915451de90c6", level.var_38d515527e26ebd) * 1.05;
    } else {
      var_ee7bc8b53cebd37e = var_1e1ecace3b3c2a63 * 1.05;
    }

    objidpoolmanager::function_de3fb937d4f45f38(self.objidnum, var_1e1ecace3b3c2a63, var_ee7bc8b53cebd37e);
    function_24edb8a97f6832f0(self.objidnum, 1);
    function_d1fb910ef06fd658(self.objidnum, var_1e1ecace3b3c2a63, var_ee7bc8b53cebd37e);
  }

  objective_setbackground(self.objidnum, 1);
  objidpoolmanager::update_objective_setzoffset(self.objidnum, 100);

  if(getdvarint(@ "hash_5d815786c431535b", 0)) {
    objective_removeallfrommask(self.objidnum);
    objective_showtoplayersinmask(self.objidnum);
  }
}

function function_2fc885345d040baf(name, var_4d3a4e313aecf79c, instance) {
  if(isDefined(instance)) {
    instance.boss = self;
  }

  self.var_4f8a92ebabf37ee = 0;
  self.var_2517193969180a2e = var_4d3a4e313aecf79c;
  self.battlechatterallowed = 0;
  self.bossname = name;
  self.var_fcaa3cd09f6faedd = 1;
  self.instance = instance;
  self.var_469e4ea30ce637a8 = 1;
  self.tier = 3;
  self.var_338710668f9527b7 = 0;
  self.baseaccuracy = instance.bundle.baseaccuracy;
  self.var_dae207580ef7f857 = 0.2;
  self.var_b2a3949fb18f37ac = 0;
  self.gameskillmisstimedistancefactoroverride = 0;
  self.gameskillmisstimefrombehindoverride = 0.05;
  self.aggressivemode = 1;
  self.var_8d6f2c13572743d6 = 1;
  self setsightconfigtemplateoverride(%"hash_29e6bc68fd5d47bc");
  self function_1b0b5d1c994e3a69();

  if(instance.bundle.var_ef5c1d36f4119efa) {
    foreach(struct in instance.bundle.var_ef5c1d36f4119efa) {
      namespace_c42c14c8b3506c17::function_452f7cba22550779(instance.boss, struct.item, struct.count, struct.var_d291ab4f1928dffa);
    }
  }

  if(instance.bundle.lootlist && instance.bundle.var_9b43053f1debe16f) {
    foreach(item in common_item::function_e36125b8d87d8baf(instance.bundle.lootlist, instance.bundle.var_9b43053f1debe16f)) {
      namespace_c42c14c8b3506c17::function_452f7cba22550779(instance.boss, item);
    }
  }

  if(instance.bundle.var_cb8f18d7760cf882) {
    closestkey = sortbydistance(level.var_7d6d21962fc1b2ee.var_38482e6588b9e46a, instance.boss.origin)[0];
    namespace_c42c14c8b3506c17::function_452f7cba22550779(instance.boss, closestkey.item);

    if(false) {
      thread utility::draw_line_for_time(closestkey.origin, instance.boss.origin, randomfloat(1), randomfloat(1), randomfloat(1), 100000);
    }
  }

  thread function_db57f0351c671a77();

  thread function_28402a8ce3e5a94c(name, instance);
}

function function_28402a8ce3e5a94c(name, instance) {
  self endon(#"boss_despawn");
  self waittill(#"death", killer);

  if(isDefined(killer) && isDefined(killer.vehicletype)) {
    if(isDefined(killer.owner)) {
      killer = killer.owner;
    }
  }

  level notify(name);

  if(isDefined(instance)) {
    instance notify(#"boss_death");
    instance.killed = 1;
    instance.killer = killer;
    instance.boss = undefined;
  }

  details = function_2923085da9d763c3(name);

  if(details.deathfunc) {
    self[[details.deathfunc]](name, killer);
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

  callback::callback(#"boss_killed", {
    #killer: killer, #instance: instance, #name: name
  });
  function_bf705c48c238a3de(name);
}

function function_691b5ff117b9dc61(var_3ee9b1d1d122bdaf) {
  foreach(boss in level.bosses) {
    if(!boss.bundle.var_ef5c1d36f4119efa.size) {
      continue;
    }

    foreach(lootitem in boss.bundle.var_ef5c1d36f4119efa) {
      if(lootitem.item == var_3ee9b1d1d122bdaf) {
        return boss.var_f118922d6f1d1e00;
      }
    }
  }
}

function function_3a55193e2c612187(bossa, bossb, origin) {
  if(bossa.boss) {
    origina = bossa.boss.origin;
  } else if(bossa.var_76fdd161c70f4df2) {
    origina = bossa.var_76fdd161c70f4df2.origin;
  } else {
    origina = bossa.spawnloc;
  }

  if(bossb.boss) {
    originb = bossb.boss.origin;
  } else if(bossb.var_76fdd161c70f4df2) {
    originb = bossb.var_76fdd161c70f4df2.origin;
  } else {
    originb = bossb.spawnloc;
  }

  if(!isvector(originb) || !isvector(origina)) {
    return isvector(origina);
  }

  return distance(origin, origina) < distance(origin, originb);
}

function function_a54cd3a108e081c5(team, splash, origin) {
  players = teams::getteamdata(team, "players");
  poiname = dmz_poi::function_151d17b02b1a1a54(origin);

  foreach(player in players) {
    thread utility::callsharedfunc(#"splash", #"hash_1cdff8916d495428", splash, players, poiname);
  }
}

function function_9764139090a2762d(bosstype, instance) {
  if(isDefined(instance) && isDefined(bosstype.revealfunc)) {
    if(instance.boss.origin) {
      return true;
    } else if(instance.spawnloc) {
      return true;
    }
  }

  return false;
}

function function_b392213c0074ce9c(player, showicon = 1, origin, params) {
  availablebosses = [];

  foreach(boss in level.bosses) {
    foreach(instance in boss.instances) {
      if(function_9764139090a2762d(boss, instance)) {
        availablebosses[availablebosses.size] = instance;
      }
    }
  }

  bosses = arraysort(availablebosses, origin, &function_3a55193e2c612187);

  foreach(boss in bosses) {
    boss function_f78af8526b3b6c1(player, showicon, params);
  }
}

function function_4b15df28151b5b89(ignorelos) {
  self endon(#"boss_death");
  contentsoverride = trace::create_contents(0, 1, 0, 1, 0, 0, 0, 1, 1, 1, 0);

  while(true) {
    wait 1;

    if(!isDefined(self.boss)) {
      continue;
    }

    multi = 1;

    if(isDefined(self.boss.revealmulti)) {
      multi = self.boss.revealmulti;
    }

    players = player_utility::script_getplayersinradius(self.boss.origin, level.var_38d515527e26ebd * multi);

    foreach(player in players) {
      if(!player::isreallyalive(player)) {
        continue;
      }

      if(isDefined(player.perks["specialty_trait_commander"])) {
        ignorelos = 1;
      }

      if(ignorelos || trace::ray_trace_passed(player.origin, self.boss.origin, self.boss.ignorelist, contentsoverride)) {
        function_f78af8526b3b6c1(player, 0);
      }
    }

    var_d2de15ff75d946e4 = utility::callsharedfunc(#"hash_7b1f73d139e21f5e", #"hash_692035c930e6d76b", self.boss.origin);

    if(var_d2de15ff75d946e4.size > 0) {
      foreach(var_5affa71f5fb2a1ff in var_d2de15ff75d946e4) {
        var_e762fe9c8dc088b = var_5affa71f5fb2a1ff utility::callsharedfunc(#"hash_7b1f73d139e21f5e", #"getowningteam");

        if(!var_e762fe9c8dc088b) {
          continue;
        }

        foreach(var_a2069bfb97638c1a in teams::getteamdata(var_e762fe9c8dc088b, "players")) {
          function_f78af8526b3b6c1(var_a2069bfb97638c1a, 1);
        }
      }
    }
  }
}

function private function_950fac18e7c7eb7c(instance) {
  return level.bosses[instance.name];
}

function function_f78af8526b3b6c1(player, showicon, params) {
  if(self.var_8b90e5917b8a6d03 && arraycontains(self.var_8b90e5917b8a6d03, player)) {
    return;
  }

  var_d346a96804b3e66f = self[[function_950fac18e7c7eb7c(self).revealfunc]](player, showicon, params);

  if(!var_d346a96804b3e66f) {
    return;
  }

  if(!isDefined(self.var_8b90e5917b8a6d03)) {
    self.var_8b90e5917b8a6d03 = [];
  }

  if(isagent(self.boss)) {
    self.boss setbattlechatterflag("revealed", 1, 10);
  }

  foreach(member in teams::getteamdata(player.team, "players")) {
    member thread utility::callsharedfunc(#"hash_5df2d15eef04f666", #"hash_5384b6d3e37af71e", {
      #level_notify: self.name, #timeout: 90, #amount: 4, #name: "boss"});
  }

  self.var_8b90e5917b8a6d03[self.var_8b90e5917b8a6d03.size] = player;
}

function function_d6141ca7107e911f(bossname) {
  boss = level.bosses[bossname ?? ""];

  if(!boss.instances) {
    return;
  }

  return boss.instances[0];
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

function function_34fa29c23e4bdd62(origin, dist) {
  self endon(#"boss_death");
  fakeowner = ai_mp_controller::function_3d6581dd2c928fbc(agent_utils::function_25b40f5accbca0dd("merc"));
  objweapon = makeweapon("emp_pulse_mp");

  while(true) {
    wait 0.5;
    players = player_utility::script_getplayersinradius(origin, dist);
    playedeffect = 0;

    foreach(player in players) {
      if(isDefined(player.vehicle) && !player.vehicle.var_240fd1eb1d0416cc) {
        if(!playedeffect) {
          playsoundatpos(origin, "iw9_emp_blast");
          playedeffect = 1;
        }

        data = damage_utility::packdamagedata(fakeowner, player.vehicle, 1, objweapon, "MOD_EXPLOSIVE", fakeowner, origin);
        emp_debuff::function_1fdeda386a85c7c7(data, 10, 0);
      }
    }
  }
}

function function_ff77582b96f073ba(boss) {
  boss endon(#"boss_despawn");
  boss endon(#"death");
  instance = boss.bossinstance;
  self waittill(#"death", killer);

  if(boss.var_707bedfed82898dc) {
    boss[[boss.var_707bedfed82898dc]]();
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

function function_f12aa382ff8a8d3(ref) {
  return level.var_7d6d21962fc1b2ee.var_8d9645b9c40b2476[ref];
}

function function_46ee15ae8f8c48de(details, noteworthy) {
  utility::flag_wait("create_script_initialized");

  if(!isDefined(level.struct_class_names["script_noteworthy"][noteworthy])) {
    details.disabled = 1;
    return;
  }

  if(!isDefined(details.spawnlocs)) {
    details.spawnlocs = [];
  }

  foreach(node in level.struct_class_names["script_noteworthy"][noteworthy]) {
    if(dmz_poi::function_b078e6ac9ab6707b() && !dmz_poi::function_a4891870d8e24df2(node.origin)) {
      continue;
    }

    function_fb7db939b48d1bc4(node);
    details.spawnlocs[details.spawnlocs.size] = node;
  }

  if(details.spawnlocs.size == 0) {
    details.disabled = 1;
  }
}

function function_fb7db939b48d1bc4(node) {
  if(node.target) {
    node.subnodes = [];

    foreach(subnode in utility::getStructArray(node.target, "targetname")) {
      if(!isDefined(node.subnodes[subnode.script_noteworthy])) {
        node.subnodes[subnode.script_noteworthy] = [];
      }

      node.subnodes[subnode.script_noteworthy][node.subnodes[subnode.script_noteworthy].size] = subnode;
      function_fb7db939b48d1bc4(subnode);
    }
  }
}

function function_e8b61578ed30f23d(origin, var_1757f2b28ad0c665, players) {
  if(!isDefined(level.bosses)) {
    return;
  }

  availablebosses = [];

  foreach(name, boss in level.bosses) {
    if(boss.bundle.islieutenant && function_ad7ad46659e96699(name) == 0) {
      foreach(instance in boss.instances) {
        if(var_1757f2b28ad0c665) {
          if(mission_manager::function_a0be961ea5ad959c(instance mission_manager::function_4d8feaed0d95fb8f())) {
            continue;
          }

          var_2b6d8e309c527e17 = 0;

          foreach(player in players ?? []) {
            var_f36019a2f91c942e = mission_manager::function_f41d91b1de232b9c(player, [instance.bundle.var_9fbef9660c19a43c, instance.bundle.var_d74024bd6dc41b10, instance.bundle.var_7086ac6a2b0dfb33]) ?? [];

            if(var_f36019a2f91c942e.size > 0) {
              var_2b6d8e309c527e17 = 1;
              break;
            }
          }

          if(var_2b6d8e309c527e17) {
            continue;
          }
        }

        if(!function_9764139090a2762d(boss, instance)) {
          continue;
        }

        if(!instance.boss && !instance.var_76fdd161c70f4df2) {
          continue;
        }

        availablebosses[availablebosses.size] = instance;
      }
    }
  }

  if(!availablebosses.size) {
    return;
  }

  if(origin) {
    return function_628bac9faa9d1e86(availablebosses, origin)[0];
  }

  return utility::array_random(availablebosses);
}

function function_db57f0351c671a77() {
  boss = self;
  boss endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_d289f37825c197a1", 0)) {
      boss thread debug::drawsphere(boss.origin, 64, 0.05, (1, 0, 0));
      print3d(boss.origin + (0, 0, 64), boss.bossname, (1, 0, 0), 1, 2, int(0.05 / level.framedurationseconds));
    }

    wait 0.05;
  }
}

function private function_e5574b5c81b54635() {
  while(true) {
    waitframe();

    if(getdvarint(@ "hash_4446d94f5c1cfbd2", 0) == 1) {
      foreach(agent in level.agentarray) {
        if(agent.category == "<dev string:x9d>") {
          sphere(agent.origin, 10, (1, 0, 0));
        }
      }
    }

    dmz_debug::function_e82a4a3462eeffba();
  }
}

function init_dev_gui(bossname) {
  devgui::function_9082edeb5db93280("<dev string:xa4>");
  devgui::add_devgui_command("<dev string:xb3>", "<dev string:xcc>");
  devgui::add_devgui_command("<dev string:xec>" + bossname, "<dev string:xf3>" + bossname + "<dev string:x111>");
  devgui::function_77df7fe7dd273e10();
}

function function_e9812a02bc402039() {
  level endon(#"game_ended");

  while(!flags::gameflagexists("prematch_done")) {
    waitframe();
  }

  flags::gameflagwait("prematch_done");

  while(true) {
    foreach(boss in level.bosses) {
      if(getdvarint(hashcat(@ "hash_ae8b27dfb298c5d5", boss.name), 0)) {
        instance = function_69c16ee974a58fcb(boss.name);
        spawntype = getdvarint(@ "hash_2919a6fd16b721f", 0);

        switch (spawntype) {
          case 1:
            origin = instance.spawnloc.origin;
            angles = instance.spawnloc.angles;
            break;
          case 0:
          default:
            origin = getclosestpointonnavmesh(level.players[0].origin + anglesToForward(level.players[0].angles) * 128);
            angles = level.players[0].angles;
            break;
        }

        function_9e473f265756029b(boss.name, origin, angles, instance);
        setDvar(hashcat(@ "hash_ae8b27dfb298c5d5", boss.name), 0);
      }
    }

    wait 1;
  }
}

function function_9e473f265756029b(bossname, origin, angles, instance = function_69c16ee974a58fcb(bossname)) {
  if(!isDefined(instance.spawnloc)) {
    instance.spawnloc = spawnStruct();
  }

  instance.spawnloc.origin = origin;
  instance.spawnloc.angles = angles;
  spawnboss(bossname, instance);
}

function function_cfed4d8c65479c98(bossname) {
  if(!level.bosses) {
    return [];
  }

  bosses = [];

  if(level.bosses) {
    foreach(boss in level.bosses) {
      if(!boss.instances || !boss.instances.size) {
        continue;
      }

      foreach(bossinstance in boss.instances) {
        if((bossname == "all" || bossinstance.name == bossname) && bossinstance.boss) {
          bosses[bosses.size] = bossinstance.boss;
        }
      }
    }
  }

  return bosses;
}

function function_f010409efa7427cc(var_d470dcd5c30782d9) {
  switch (var_d470dcd5c30782d9) {
    case 1:
      foreach(player in level.players) {
        if(player.team == level.players[0].team && level.players[0] != player) {
          return player;
        }
      }

      break;
    case 2:
      foreach(player in level.players) {
        if(player.team != level.players[0].team) {
          return player;
        }
      }

      break;
    default:
      return level.players[0];
  }

  return level.players[0];
}

function function_20d8a6e66495ddf2(command, args) {
  switch (command) {
    case #"hash_819aac6f5ae2fb78":
      bossname = args[0];
      setDvar(hashcat(@ "hash_ae8b27dfb298c5d5", bossname), 1);
      break;
    case #"hash_1cc8a923a608c2a0":
    case #"hash_611825599f1b56f9":
      bossname = undefined;
      indexmod = 0;

      if(isDefined(args[0]) && int(args[0]) != 0) {
        indexmod -= 1;
      } else {
        bossname = args[0];
      }

      damage = undefined;
      var_12b7dc1b5d1c822 = undefined;

      if(command == "damage") {
        damage = int(args[1 + indexmod]);
        var_12b7dc1b5d1c822 = isDefined(args[2 + indexmod]) ? int(args[2 + indexmod]) : 2;
      } else {
        var_12b7dc1b5d1c822 = isDefined(args[1 + indexmod]) ? int(args[1 + indexmod]) : 1;
      }

      var_1d4443a7cb2c7925 = function_f010409efa7427cc(var_12b7dc1b5d1c822);

      if(!bossname) {
        bossname = function_e8b61578ed30f23d(var_1d4443a7cb2c7925.origin).name;
      }

      if(!bossname) {
        return;
      }

      foreach(boss in function_cfed4d8c65479c98(bossname)) {
        if(command == "kill") {
          boss kill(undefined, var_1d4443a7cb2c7925);
          continue;
        }

        boss dodamage(damage, boss.origin, var_1d4443a7cb2c7925);
      }

      break;
    case #"hash_1ff1875d104fcb1e":
      bossname = args[0];
      var_12b7dc1b5d1c822 = isDefined(args[1]) ? int(args[1]) : 0;
      var_1d4443a7cb2c7925 = function_f010409efa7427cc(var_12b7dc1b5d1c822);

      foreach(boss in function_cfed4d8c65479c98(bossname)) {
        var_1d4443a7cb2c7925 setOrigin(boss.origin);
        break;
      }

      break;
    default:
      break;
  }
}