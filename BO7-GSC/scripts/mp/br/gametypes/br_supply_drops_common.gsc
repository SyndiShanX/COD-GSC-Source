/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_supply_drops_common.gsc
**************************************************************/

#using scripts\mp\br\gametypes\br_public.gsc;
#using script_400030cfadc03f31;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\loot;
#using scripts\mp\objidpoolmanager;

#namespace br_supply_drops_common;

function init() {
  level notify(#"br_supply_drops_init");
  level.var_4280cdebdfea8385 = getdvarint(@ "hash_b2f1a70335c6a20b", 17250);
  level.var_5352f4ffec095d61 = ["onFirstDrop", "generateFlightPath", "supplyDropFall", "planeDropRun", "spawnDropCrate", "onDropSpawned", "onPlayerEnterGulag", "onPlayerRespawn"];
  cratedata = airdrop::getleveldata("br_supply_drops_common");
  cratedata.hasnointeraction = 1;

  level thread function_24918a7eb1f7319b();
}

function function_2c34853680769fd9(name, cratemodel, var_ff452e610792da51, onopenfunc, planemodel) {
  if(!isDefined(level.supplydroptypes)) {
    level.supplydroptypes = [];
  }

  assert(!isDefined(level.supplydroptypes[name]), "<dev string:x24>");
  level.supplydroptypes[name] = spawnStruct();
  level.supplydroptypes[name].cratemodel = cratemodel;
  level.supplydroptypes[name].funcs = [];
  level.supplydroptypes[name].planemodel = planemodel ?? "veh9_mil_air_cargo_plane_wm";
  level.supplydroptypes[name].bufferpercent = getdvarfloat(@ "hash_c5003af4e1ec5349", 0.3);
  level.supplydroptypes[name].checktimer = getdvarint(@ "hash_b35f53a26ed16372", 5);
  level.supplydroptypes[name].var_2fd5afa46e56e8f6 = getdvarint(@ "hash_9604835948da8a54", 3);
  level.supplydroptypes[name].userate = getdvarint(@ "hash_b995fd166e3ec5b0", 1);
  level.supplydroptypes[name].usetime = getdvarint(@ "hash_b663c9a86f4ca8e3", 4);
  level.supplydroptypes[name].name = name;

  if(!var_ff452e610792da51) {
    level.supplydroptypes[name].funcs["generateFlightPath"] = &function_1b7be077c2b2d722;
    level.supplydroptypes[name].funcs["supplyDropFall"] = &function_2d4cad58d926b801;
    level.supplydroptypes[name].funcs["planeDropRun"] = &brSupplyDrop_startPlaneDropRun;
    level.supplydroptypes[name].funcs["spawnDropCrate"] = &function_85cc64e2a6e80987;
    level.supplydroptypes[name].funcs["onOpenFunc"] = onopenfunc;
  }

  return level.supplydroptypes[name];
}

function function_9d48fde0cd4ee1d5(name, funcname, func) {
  assert(isDefined(level.supplydroptypes[name]), "<dev string:x5c>");
  assert(arraycontains(level.var_5352f4ffec095d61, funcname), "<dev string:x9e>");
  level.supplydroptypes[name].funcs[funcname] = func;
}

function function_173fd9aeb16272f7(container, opener) {
  if(isDefined(container.entity.smokesignal) && loot_mp::iscontainerempty(container, opener)) {
    container.entity.smokesignal setscriptablepartstate("smoke_signal", "off", 1);
  }
}

function function_24918a7eb1f7319b() {
  level thread function_1ee287c60c8d366a();

  while(true) {
    wait 2;

    if(getDvar(@ "hash_26efc86d59cbd50e", "") != "") {
      function_fe46eb5b8c73096a(level.players[0].origin, getDvar(@ "hash_26efc86d59cbd50e", ""));
      setDvar(@ "hash_26efc86d59cbd50e", "");
    }

    if(getDvar(@ "hash_c3236a6c15b391d3", "") != "") {
      function_11d51e04efa38cd6(level.players[0].origin, getDvar(@ "hash_c3236a6c15b391d3", ""));
      setDvar(@ "hash_c3236a6c15b391d3", "");
    }

    if(getDvar(@ "hash_67245232e538d11d", "") != "") {
      droptype = getDvar(@ "hash_67245232e538d11d", "");
      dropstruct = level.supplydroptypes[droptype];

      if(isDefined(dropstruct)) {
        dropend = level.players[0].origin;
        [[dropstruct.funcs["spawnDropCrate"]]](dropend, dropstruct);
      }

      setDvar(@ "hash_67245232e538d11d", "");
    }
  }
}

function function_1390e81e421284ae() {
  return 3044;
}

function function_11d51e04efa38cd6(pos, droptype) {
  var_6bfb633d93b0f3f2 = level.supplydroptypes[droptype];
  planemodel = var_6bfb633d93b0f3f2.planemodel;
  angleoverride = var_6bfb633d93b0f3f2.var_808180820ff93e2b;
  pathstruct = [[var_6bfb633d93b0f3f2.funcs["generateFlightPath"]]](pos, var_6bfb633d93b0f3f2);
  utility::function_704b6016a179b4ab(var_6bfb633d93b0f3f2.var_1cfadb6bf47bba57, pathstruct);
  dist = distance(pathstruct.startpt, pathstruct.endpt);
  travelspeed = function_1390e81e421284ae();
  time = dist / travelspeed;
  plane = function_bcee8502a3021b84(pathstruct, dist, travelspeed, time, planemodel, angleoverride);
  println("<dev string:xd8>");
  plane setscriptablepartstate("audio_loop", "on", 0);
  plane setscriptablepartstate("objective", "active_yellow", 0);
  plane moveTo(plane.endpt, plane.lifetime);
  plane thread[[var_6bfb633d93b0f3f2.funcs["planeDropRun"]]](var_6bfb633d93b0f3f2, pos);
  plane thread function_7395d09b03b49827();
  return plane;
}

function function_fe46eb5b8c73096a(pos, droptype) {
  dropstruct = level.supplydroptypes[droptype];
  crate = function_65d16a3c252e6264(pos, dropstruct);
  level.recentsupplydrop = crate;
  return crate;
}

function brSupplyDrop_startPlaneDropRun(dropstruct, pos) {
  self endon(#"death");
  var_536f6188f71c3845 = self.lifetime;
  var_a6bb3758a6a7729b = var_536f6188f71c3845 * dropstruct.bufferpercent;
  numcrates = 0;
  wait var_a6bb3758a6a7729b;

  while(numcrates < dropstruct.var_2fd5afa46e56e8f6) {
    if(dropstruct.checktimer < var_536f6188f71c3845 - var_a6bb3758a6a7729b) {
      wait dropstruct.checktimer;
    } else {
      waitframe();
    }

    droplocation = function_44e62d6442ee846b(self.origin + self.dir * 500);

    if(!isDefined(droplocation)) {
      if(dropstruct.var_d552db893c19ac9d) {
        numcrates++;
      }

      continue;
    }

    crate = function_65d16a3c252e6264(droplocation, dropstruct);

    if(!isDefined(crate)) {
      continue;
    }

    callback::callback(#"hash_8dfed210571539fe", {
      #crate: crate
    });
    airdrop::function_93131a7c7bf0090e(crate, ["self.origin": self.origin, "func": "brSupplyDrop_startPlaneDropRun"]);

    if(numcrates == 0 && isDefined(dropstruct.funcs["onFirstDrop"])) {
      [[dropstruct.funcs["onFirstDrop"]]]();
    }

    numcrates++;
  }
}

function function_a7c1f6ae48352dfa(dropstruct) {
  level endon(#"game_ended");
  self endon(#"death");
  var_536f6188f71c3845 = self.lifetime;
  assert(dropstruct.var_2fd5afa46e56e8f6 == 1, "<dev string:x112>");
  var_355c7bba09a42578 = (self.centerpt[0], self.centerpt[1], level.var_4280cdebdfea8385);
  var_c024fa2d18730787 = function_44e62d6442ee846b(var_355c7bba09a42578);
  dropstartlocation = (var_c024fa2d18730787[0], var_c024fa2d18730787[1], level.var_4280cdebdfea8385);
  var_d8f2bbbb76aa6e08 = distance(self.origin, dropstartlocation);

  while(true) {
    var_83a22d2a2a1a24cc = distance(self.origin, self.startpt);

    if(var_83a22d2a2a1a24cc >= var_d8f2bbbb76aa6e08) {
      break;
    }

    waitframe();
  }

  crate = function_65d16a3c252e6264(var_c024fa2d18730787, dropstruct);

  if(crate) {
    callback::callback(#"hash_8dfed210571539fe", {
      #crate: crate
    });
  }

  if(isDefined(dropstruct.funcs["onFirstDrop"])) {
    [[dropstruct.funcs["onFirstDrop"]]]();
  }
}

function function_44e62d6442ee846b(starttrace, var_18098096b98f2793) {
  droplocation = undefined;
  endtrace = starttrace - (0, 0, 30000);
  ignorelist = isent(self) ? [self] : [];
  contents = trace::create_contents(0, 1, 1, 1, 0, 0, 1, 1, 1);
  trace = trace::ray_trace(starttrace, endtrace, ignorelist, contents);

  if(isDefined(trace) && trace["hittype"] != "hittype_none") {
    pos = trace["position"];
    pos = br_circle::function_7816347ed744dd74(pos);
    droplocation = isnavmeshloaded() ? getclosestpointonnavmesh(pos) : pos;
    diff2d = droplocation - pos;
    diff2d = (diff2d[0], diff2d[1], 0);
    maxoffset = 100;

    if(length2dsquared(diff2d) > maxoffset * maxoffset) {
      diff2d += vectorNormalize(diff2d) * getdvarint(@ "hash_ada223fd974a9d0b", maxoffset);
    }

    newpos = br_public::droptogroundmultitrace(droplocation + diff2d, 10500);
    droplocation = isnavmeshloaded() ? getclosestpointonnavmesh(newpos) : newpos;
  }

  if(isDefined(droplocation) && !var_18098096b98f2793) {
    validpoint = isdmzgamemode() || br_circle::isvalidpointinbounds(droplocation, 1);

    if(!validpoint) {
      droplocation = undefined;
    }
  }

  return droplocation;
}

function function_1b7be077c2b2d722(centerpos, dropstruct) {
  r = level.br_level.br_circleradii[0] ?? 50000;
  pathangle = dropstruct.pathangle ?? randomfloatrange(0, 360);
  planeheight = dropstruct.planeheight ?? level.var_4280cdebdfea8385;
  zheight = planeheight;

  if(isDefined(dropstruct.zoffset)) {
    zheight += dropstruct.zoffset;
  }

  toedge = (r * cos(pathangle), r * sin(pathangle), zheight);
  startpt = toedge + centerpos;
  startpt = (startpt[0], startpt[1], zheight);
  endpt = centerpos - toedge;
  endpt = (endpt[0], endpt[1], zheight);
  pathdir = vectorNormalize(endpt - startpt);
  pathstruct = spawnStruct();
  pathstruct.startpt = startpt;
  pathstruct.endpt = endpt;
  pathstruct.angle = vectortoangles(pathdir);
  pathstruct.centerpt = centerpos;
  return pathstruct;
}

function function_7395d09b03b49827() {
  self endon(#"death");
  level endon(#"game_ended");
  wait max(self.lifetime - 1, 0.05);
  self setscriptablepartstate("audio_exit", "on", 0);
  wait 1;
  self setscriptablepartstate("audio_loop", "off", 0);

  if(isDefined(self.minimapid)) {
    objidpoolmanager::returnobjectiveid(self.minimapid);
  }

  if(isDefined(self.chassis)) {
    self.chassis delete();
  }

  if(isDefined(self)) {
    self delete();
  }

  println("<dev string:x17e>");
}

function function_bcee8502a3021b84(pathinfo, pathdist, pathspeed, pathtime, model = "veh9_mil_air_cargo_plane_wm", angleoverride) {
  plane = spawn("script_model", pathinfo.startpt);
  plane setModel(model);
  plane setCanDamage(0);
  plane.maxhealth = 100000;
  plane.health = plane.maxhealth;
  plane.startpt = pathinfo.startpt;
  plane.endpt = pathinfo.endpt;
  plane.centerpt = pathinfo.centerpt;
  plane.dir = vectorNormalize(plane.endpt - plane.startpt);
  plane.angles = angleoverride ? angleoverride : vectortoangles(plane.dir);
  plane.pathdist = pathdist;
  plane.speed = pathspeed;
  plane.lifetime = pathtime;
  return plane;
}

function function_85cc64e2a6e80987(dropend, dropstruct, dropstart) {
  c130height = level.var_4280cdebdfea8385;

  if(!isDefined(dropstart)) {
    dropstart = (dropend[0], dropend[1], c130height);
  }

  crate = spawn("script_model", dropstart);
  crate setModel(dropstruct.cratemodel);
  crate.physicsactivated = 0;
  crate.isdestroyed = 0;
  crate.id = "care_package";
  crate.userate = dropstruct.userate;
  crate.curprogress = 0;
  crate.usetime = dropstruct.usetime;
  crate.onopenfunc = dropstruct.onopenfunc;
  crate.supportsreroll = 0;
  crate.cratetype = "br_supply_drops_common";
  return crate;
}

function function_65d16a3c252e6264(dropend, dropstruct) {
  crate = undefined;

  if(isDefined(dropstruct.funcs["spawnDropCrate"])) {
    crate = [[dropstruct.funcs["spawnDropCrate"]]](dropend, dropstruct);
  }

  if(isDefined(crate)) {
    crate.skipminimapicon = 1;

    if(!crate.nochute) {
      chute = spawn("script_model", crate.origin);
      chute.angles = crate.angles;
      chute setModel("veh9_mil_lnd_parachute_carepackage_br");
      crate.chute = chute;
      crate.var_58f58ae1d854e3e4 = 1;
      chute linkTo(crate);
    }

    if(isDefined(dropstruct.funcs["onDropSpawned"])) {
      crate thread[[dropstruct.funcs["onDropSpawned"]]](dropend);
    }

    if(isDefined(dropstruct.funcs["supplyDropFall"])) {
      crate thread[[dropstruct.funcs["supplyDropFall"]]](dropend, dropstruct);
    }
  }

  return crate;
}

function function_2d4cad58d926b801(point, dropstruct) {
  self endon(#"death");
  var_c491715796150d41 = dropstruct.var_c491715796150d41 ?? 10000000;
  initialmove = dropstruct.initialmove ?? 1000;
  spawnsmoke = dropstruct.spawnsmoke ?? 1;

  if(initialmove > 0) {
    pointoffset = utility::randomvector(1) * initialmove;
    point = br_public::droptogroundmultitrace(point + pointoffset);
  }

  if(dropstruct.var_9a2df96a0970a4e0) {
    thread function_ea6a8669df1a4287();
  }

  for(heightsq = distancesquared(br_public::droptogroundmultitrace(self.origin, -100), self.origin); heightsq > var_c491715796150d41 && !self.var_dbd8dfc4d8cbaf6c; heightsq = distancesquared(br_public::droptogroundmultitrace(self.origin, -100), self.origin)) {
    thread function_cd29f68044faf925(point, dropstruct);
    waitframe();
  }

  if(dropstruct.var_7158594dcc2a08d6 && !self.var_dbd8dfc4d8cbaf6c) {
    for(var_63a7617b61cb0c7 = distance2dsquared(self.origin, point); var_63a7617b61cb0c7 > 10 && !self.var_dbd8dfc4d8cbaf6c; var_63a7617b61cb0c7 = distance2dsquared(self.origin, point)) {
      thread function_cd29f68044faf925(point, dropstruct, 1);
      waitframe();
    }
  }

  self notify(#"hash_c9163588a1bf092e");
  self.var_b66632a68cf546ce = undefined;
  self.var_dbd8dfc4d8cbaf6c = undefined;

  if(dropstruct.var_663eca905dad71dd) {
    return;
  }

  if(isDefined(self.chute)) {
    self.chute delete();
  }

  if(!self.physicsactivated) {
    self unlink();
    self physicslaunchserver((0, 0, 0), (0, 0, 0));
    bodyid = self physics_getbodyid(0);
    physics_setbodycenterofmassnormal(bodyid, (0, 0, -0.75));
    self.physicsactivated = 1;
  }

  endpos = br_public::droptogroundmultitrace(self.origin, 25, -20000);
  self physics_registerforcollisioncallback();

  if(!self.monitoringimpact) {
    thread airdrop::monitorimpactinternal(0.1);
  }

  if(spawnsmoke) {
    scriptable = self.var_43f793739fd275a8 ?? "ks_airdrop_crate_dmz";
    self.smokesignal = spawn("script_model", endpos);
    self.smokesignal setModel(scriptable);
    self.smokesignal setscriptablepartstate("smoke_signal", "on", 0);
  }

  wait 3;

  if(!dropstruct.var_7aab74785fcbe440) {
    if(self getscriptablehaspart("dmz_supply_drop")) {
      self setscriptablepartstate("dmz_supply_drop", "usable");
    } else {
      self setscriptablepartstate("body", "partially_open_usable");
    }
  }

  childthread airdrop::monitoraveragevelocities(0.1, 8);
  settlecount = 0;

  while(true) {
    wait 0.1;
    avlinvel = airdrop::getaveragelinearvelocity();
    avangvel = airdrop::getaverageangularvelocity();

    if(!(isDefined(avlinvel) && isDefined(avangvel))) {
      continue;
    }

    if(avlinvel > airdrop::function_31b29cacaf6712bc() || avangvel > airdrop::function_a8eef8b3fdb0f7d5()) {
      settlecount = 0;
      continue;
    }

    settlecount++;

    if(settlecount != airdrop::function_a28d377e7109bc81()) {
      continue;
    }

    self.physicssettled = 1;
    break;
  }
}

function function_ea6a8669df1a4287() {
  self endon(#"death");
  self endon(#"hash_c9163588a1bf092e");
  wait 3;
  self waittill(#"collision");
  self.var_dbd8dfc4d8cbaf6c = 1;
}

function function_cd29f68044faf925(point, dropstruct, var_7158594dcc2a08d6 = 0) {
  self endon(#"death");
  self endon(#"hash_c9163588a1bf092e");

  if(isDefined(self.var_b66632a68cf546ce)) {
    return;
  }

  self.var_b66632a68cf546ce = 1;
  timestep = dropstruct.timestep ?? 3;
  var_7a2cf2d9effd14a0 = dropstruct.var_7a2cf2d9effd14a0 ?? 400;
  var_30cb3e606750fb2d = dropstruct.var_30cb3e606750fb2d ?? 100;
  var_d52fa617998605c = dropstruct.var_d52fa617998605c ?? 100;
  var_d51f27c0c0b1350f = dropstruct.var_d51f27c0c0b1350f ?? 500;

  if(var_7158594dcc2a08d6) {
    downdist = randomfloat(var_d52fa617998605c) + var_7a2cf2d9effd14a0;
    dir = point - self.origin;
    topoint = (dir[0], dir[1], 0 - downdist);
    startpoint = self.origin;
  } else {
    downdist = randomfloat(var_d52fa617998605c) + var_7a2cf2d9effd14a0;
    horizdist = randomfloat(var_d51f27c0c0b1350f) + var_30cb3e606750fb2d;
    dir = point - self.origin;
    dir2d = vectorNormalize((dir[0], dir[1], 0));
    topoint = (dir2d[0] * horizdist, dir2d[1] * horizdist, 0 - downdist);
    startpoint = self.origin;
  }

  timer = 0;

  while(true) {
    dt = level.framedurationseconds;
    t = timer / timestep;
    var_f9109329e239c5c0 = t * t * (3 - 2 * t);
    udscalar = t * t * 0.5 + 0.5 * t;

    if(!(isDefined(topoint) && isDefined(var_f9109329e239c5c0) && isDefined(udscalar))) {
      break;
    }

    scaledvec = (topoint[0] * var_f9109329e239c5c0, topoint[1] * var_f9109329e239c5c0, topoint[2] * udscalar);
    self.origin = startpoint + scaledvec;
    timer += dt;

    if(timer >= timestep) {
      break;
    }

    waitframe();
  }

  self.var_b66632a68cf546ce = undefined;
}

function function_beb532b955e3c3de(instance, part, state, player, bautouse, usestring) {
  if(!instance.entity.open) {
    if(instance.entity function_80e51990d761371c(player)) {
      instance.entity.open = 1;
      instance.entity.playerusing = undefined;
      instance.entity notify(#"hash_b17503eeedff58a8");
    } else {
      return;
    }
  }

  if(isDefined(instance.entity.smokesignal) && !isDefined(instance.var_beed89fcc9e5e124)) {
    instance.var_beed89fcc9e5e124 = &function_173fd9aeb16272f7;
  }

  instance setscriptablepartstate("dmz_supply_drop", "partially_open_in_use_unusable");

  if(isDefined(instance.entity.onopenfunc)) {
    [[instance.entity.onopenfunc]](instance, player);
  }

  if(isDefined(level.var_a1d33fd45f933eca)) {
    instance[[level.var_a1d33fd45f933eca]](player);
  }

  items = getscriptablelootcachecontents(instance);
  callback::callback("player_open_supply_drop", {
    #cache: instance, #player: player
  });

  if(!isDefined(instance.contents)) {
    instance.containertype = 3;
    common_cache::function_a09e7cf5bad99b64(instance, items, 1);
  }

  common_cache::function_60ce579fa7d3b6da(instance, part, state, player, bautouse, usestring);

  if(!isDefined(player.lootcachesopened)) {
    player.lootcachesopened = 1;
    return;
  }

  player.lootcachesopened++;
}

function function_80e51990d761371c(player) {
  player endon(#"disconnect");
  player endon(#"joined_team");
  player endon(#"joined_spectators");
  self endon(#"hash_b17503eeedff58a8");
  level endon(#"game_ended");

  if(self.playerusing) {
    return false;
  }

  thread function_d239a23a07df64b8(player);

  while(isDefined(player) && player player::isreallyalive() && cankeepusingcrate(player) && player useButtonPressed()) {
    if(!isDefined(self.playerusing)) {
      self.playerusing = 1;
    }

    self.curprogress += level.framedurationseconds * self.userate;

    if(self.curprogress >= self.usetime) {
      self.curprogress = 0;
      stopusingcrate(player);
      return true;
    }

    if(utility::issharedfuncdefined(#"airdrop", #"updateuiprogress")) {
      player[[utility::getsharedfunc(#"airdrop", #"updateuiprogress")]](self, 1);
    }

    waitframe();
  }

  self.playerusing = undefined;
  stopusingcrate(player);
  self.curprogress = 0;
  return false;
}

function function_d239a23a07df64b8(player) {
  level endon(#"game_ended");
  self endon(#"hash_b17503eeedff58a8");
  player utility::waittill_any("disconnect", "joined_team", "joined_spectators");
  self.playerusing = undefined;
}

function stopusingcrate(player) {
  if(utility::issharedfuncdefined(#"airdrop", #"updateuiprogress")) {
    player[[utility::getsharedfunc(#"airdrop", #"updateuiprogress")]](self, 0);
  }
}

function cankeepusingcrate(player) {
  if(!player player::isreallyalive()) {
    return false;
  }

  if(player meleeButtonPressed()) {
    return false;
  }

  if(player isinexecutionvictim()) {
    return false;
  }

  if(player ismeatshieldvictim()) {
    return false;
  }

  if(player.inlaststand) {
    return false;
  }

  if(distancesquared(player.origin, self.origin) >= 10000) {
    return false;
  }

  return true;
}

function function_7839510c13750e83() {
  if(!isDefined(level.supplydroptypes)) {
    return;
  }

  foreach(dropstruct in level.supplydroptypes) {
    if(isDefined(dropstruct.funcs["onPlayerEnterGulag"])) {
      self[[dropstruct.funcs["onPlayerEnterGulag"]]]();
    }
  }
}

function function_f3eb6eaf154a9ee3() {
  if(!isDefined(level.supplydroptypes)) {
    return;
  }

  foreach(dropstruct in level.supplydroptypes) {
    if(isDefined(dropstruct.funcs["onPlayerRespawn"])) {
      self thread[[dropstruct.funcs["onPlayerRespawn"]]]();
    }
  }
}

function function_1ee287c60c8d366a() {
  level endon(#"game_ended");

  while(true) {
    val = getdvarint(@ "hash_d3c611ad65845e41", 0);

    if(val) {
      setDvar(@ "hash_d3c611ad65845e41", 0);

      if(!isDefined(level.recentsupplydrop)) {
        continue;
      }

      selectedplayer = undefined;

      foreach(player in level.players) {
        if(isbot(player)) {
          selectedplayer = player;
          break;
        }
      }

      if(!isDefined(selectedplayer)) {
        continue;
      }

      forward = anglesToForward(level.recentsupplydrop.angles);
      pos = level.recentsupplydrop.origin + forward * 35;
      groundpos = br_public::droptogroundmultitrace(pos);
      selectedplayer setOrigin(groundpos);
      waitframe();
      selectedplayer botlookatpoint(level.recentsupplydrop.origin, 11);
      waitframe();
      selectedplayer botpressbutton("<dev string:x1cd>", 20);
    }

    waitframe();
  }
}

# /