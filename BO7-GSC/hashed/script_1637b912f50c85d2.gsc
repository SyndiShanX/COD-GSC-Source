/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1637b912f50c85d2.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_supply_drops_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_400030cfadc03f31;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_elite_broken_arrow.gsc;
#using scripts\mp\airdrop_loadout_crate.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\mp\br\gametypes\br_scavenger_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;

#namespace namespace_b07ae935f75c3c1d;

function init() {
  br_supply_drops_common::init();

  if(getdvarint(@ "scr_br_elite_broken_arrow", 0) && isDefined(level.arrow)) {
    dropstruct = br_supply_drops_common::function_2c34853680769fd9("br_elite_arrow_bombsite_drop", "military_carepackage_01_cq");
    dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("br_elite_arrow_bombsite_drop", "planeDropRun", &function_307af5622ab7cabe);
    dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("br_elite_arrow_bombsite_drop", "spawnDropCrate", &function_d82b3e0da0e82969);
    dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("br_elite_arrow_bombsite_drop", "supplyDropFall", &function_f9e0688229eed2d7);
    dropstruct br_elite_broken_arrow::function_94495ee901c84168();
  }

  if(!getdvarint(@ "hash_48cbd77125939b20", 1)) {
    dropstruct = br_supply_drops_common::function_2c34853680769fd9("legendary_supply_drop");
    dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("legendary_supply_drop", "planeDropRun", &function_307af5622ab7cabe);
    dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("legendary_supply_drop", "spawnDropCrate", &function_3a4692552608627d);
    dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("legendary_supply_drop", "supplyDropFall", &function_4a3745954e48cc0f);
    dropstruct function_fa6d3c9f9d6b681f();
  }

  if(!getdvarint(@ "hash_4c8e33496c92cd2e", 0)) {
    dropstruct = br_supply_drops_common::function_2c34853680769fd9("br_loadout_drop");
    dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("br_loadout_drop", "spawnDropCrate", &brSupplyDrop_spawnLoadoutCrate);
    dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("br_loadout_drop", "supplyDropFall", &function_dfa6e9dc3152bdb3);
    dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("br_loadout_drop", "onPlayerEnterGulag", &function_b3f8f8f77b5fb240);
    dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("br_loadout_drop", "onPlayerRespawn", &function_e6f80b8513a26dd6);
    game["dialog"]["dropbag_incoming"] = "drpb_wzan_gmst";
  }

  callback::callback("br_supply_drops_init");
}

function function_307af5622ab7cabe(dropstruct, pos) {
  thread br_supply_drops_common::function_a7c1f6ae48352dfa(dropstruct);
}

function function_d82b3e0da0e82969(dropend, dropstruct) {
  crate = br_elite_broken_arrow::function_e72954035e8ee219(dropend);
  return crate;
}

function function_f9e0688229eed2d7(dropend, dropstruct) {
  crate = self;
  crate thread br_elite_broken_arrow::function_69c6d9ad0402012e(dropend, dropstruct);
}

function function_fa6d3c9f9d6b681f() {
  dropstruct = self;
  dropstruct.var_2fd5afa46e56e8f6 = 1;
  dropstruct.zoffset = level.var_4280cdebdfea8385 * -0.5;
}

function function_3a4692552608627d(dropend, dropstruct) {
  dropstart = dropend + (0, 0, level.var_4280cdebdfea8385 / 2 - 600);
  angles = (0, 0, 0);
  crate = airdrop::createcrate(undefined, undefined, "legendary_supply_drop", dropstart, angles, dropend, undefined, 1);

  if(isDefined(crate)) {
    crate.nochute = 1;
    crate.var_fa487df922edd83a = 1;
  }

  return crate;
}

function function_4a3745954e48cc0f(dropend, dropstruct) {
  level endon(#"game_ended");
  level endon(#"br_ending_start");
  crate = self;

  if(isDefined(crate)) {}
}

function brSupplyDrop_spawnLoadoutCrate(dropend, dropstruct) {
  dropstart = dropend + (0, 0, level.var_4280cdebdfea8385);
  crate = airdrop_loadout_crate::spawnBattleRoyaleLoadoutCrate(dropstart, dropend);

  if(isDefined(crate)) {
    crate.nochute = 1;
    crate.var_fa487df922edd83a = 1;
  }

  airdrop::function_93131a7c7bf0090e(crate, ["dropEnd": dropend, "func": "brSupplyDrop_spawnLoadoutCrate"]);
  return crate;
}

function function_dfa6e9dc3152bdb3(dropend, dropstruct) {
  level endon(#"game_ended");
  level endon(#"br_ending_start");
  crate = self;

  if(isDefined(crate)) {
    crate function_b1fc373dbb243dd3();
    crate childthread function_828362dbcc9cbead();
    crate childthread function_f60b534577c8a177();
    crate childthread function_a17ea3e802424ebd();
    level notify(#"hash_7669d4e7b8f73041", crate);
  }
}

function function_9852bd1ca104d05b(delayarray, droptype, disablesplash) {
  var_2fe7f36e8140f9e7 = {};
  level thread function_f1b2aef69d09b0c(delayarray, droptype, disablesplash, var_2fe7f36e8140f9e7);
  return var_2fe7f36e8140f9e7;
}

function function_f1b2aef69d09b0c(delayarray, droptype, disablesplash, var_2fe7f36e8140f9e7 = undefined) {
  if(!isDefined(var_2fe7f36e8140f9e7)) {
    var_2fe7f36e8140f9e7 = {};
  }

  level notify(#"hash_d35e0038e21bfa93");
  level endon(#"hash_d35e0038e21bfa93");
  level endon(#"game_ended");
  level endon(#"br_ending_start");
  var_6c8a21438b75ad1e = getdvarint(@ "hash_4cc81b833e45a79d", 3);

  if(var_6c8a21438b75ad1e == 0) {
    return;
  }

  if(!isDefined(droptype)) {
    droptype = "br_loadout_drop";
  }

  totaldelay = 0;

  for(i = 0; i < delayarray.size; i++) {
    delaytime = delayarray[i];
    waittime = delaytime - totaldelay;

    if(waittime <= 0) {
      continue;
    }

    wait waittime;
    totaldelay = delaytime;
    multicirclecount = 1;

    if(level.br_multi_circle_enabled && !br_circle_util::function_23705baf6673b0ed() && !br_circle_util::function_209532a1558406f()) {
      multicirclecount = br_circle_util::function_7c3401c47d505872();
    }

    cratecount = getdvarint(@ "hash_711a9f3cf948c5c9", 8);

    if(i > 0) {
      cratecount = getdvarint(@ "hash_b3d8a888eea5f976", 3);
      var_6c8a21438b75ad1e = 1;
    }

    if(multicirclecount > 1) {
      var_2fd5afa46e56e8f6 = int(ceil(cratecount / multicirclecount));

      for(multiindex = 0; multiindex < multicirclecount; multiindex++) {
        var_2fe7f36e8140f9e7 function_bb89f05104c922ab(var_2fd5afa46e56e8f6, multiindex, undefined, undefined, droptype);
        waitframe();
      }
    } else if(var_6c8a21438b75ad1e == 2) {
      var_2fe7f36e8140f9e7 function_fd85fcb3ecd66a89(cratecount, droptype);
    } else if(var_6c8a21438b75ad1e == 3) {
      var_2fe7f36e8140f9e7 function_207bd45137295b9c(cratecount, droptype);
    } else {
      var_2fe7f36e8140f9e7 function_bb89f05104c922ab(cratecount, 0, undefined, undefined, droptype);
    }

    if(!disablesplash) {
      level childthread function_f5e6a3c47414cf60();
    }
  }
}

function private function_fd85fcb3ecd66a89(cratecount, droptype) {
  pathangle = randomfloatrange(0, 360);
  var_2fd5afa46e56e8f6 = int(ceil(cratecount / 2));
  function_bb89f05104c922ab(var_2fd5afa46e56e8f6, 0, pathangle, undefined, droptype);
  crosswait = getdvarfloat(@ "hash_f96cf03ab951508e", 2);

  if(crosswait > 0) {
    wait crosswait;
  }

  offsetangle = 90;
  randomoffset = randomfloatrange(-5, 5);
  pathangle = angleclamp(pathangle + offsetangle + randomoffset);
  function_bb89f05104c922ab(var_2fd5afa46e56e8f6, 0, pathangle, undefined, droptype);
}

function private function_207bd45137295b9c(cratecount, droptype) {
  pathangle = randomfloatrange(0, 360);

  if(getdvarint(@ "hash_89202350d7308671", 1)) {
    circlecenter = br_circle::getsafecircleorigin();
    pathangle = vectortoyaw(circlecenter * -1);
  }

  var_2fd5afa46e56e8f6 = int(ceil(cratecount / 3));
  offsetpct = getdvarfloat(@ "hash_407d738b9ba721fd", 0.5);
  function_bb89f05104c922ab(var_2fd5afa46e56e8f6, 0, pathangle, 0, droptype);
  formationwait = getdvarfloat(@ "hash_974235136f18adef", 5);

  if(formationwait > 0) {
    wait formationwait;
  }

  function_bb89f05104c922ab(var_2fd5afa46e56e8f6, 0, pathangle, offsetpct, droptype);
  waitframe();
  function_bb89f05104c922ab(var_2fd5afa46e56e8f6, 0, pathangle, -1 * offsetpct, droptype);
}

function function_bb89f05104c922ab(var_2fd5afa46e56e8f6, multicircleindex, var_4e6ed342ba62bb28, var_28afd4b8e3363d23, droptype = "br_loadout_drop") {
  dropstruct = level.supplydroptypes[droptype];

  if(!isDefined(dropstruct)) {
    script::demoforcesre("Supply drop type \"" + droptype + "\" does not exist.");
    return;
  }

  var_4e7474b054516328 = level.br_level.br_circleradii[0];

  if(var_2fd5afa46e56e8f6 <= 0 || var_4e7474b054516328 <= 0) {
    return;
  }

  planespeed = br_supply_drops_common::function_1390e81e421284ae();
  droppos = br_circle::getsafecircleorigin();
  circleradius = br_circle::getsafecircleradius();

  if(level.br_multi_circle_enabled) {
    droppos = br_circle_util::function_614ad7680d84e36e(multicircleindex);
    circleradius = br_circle_util::function_6f1e39c56a1f50fa(multicircleindex);
  } else {
    usenextcircle = getdvarint(@ "hash_daf294d5b4e5a87a", 0);

    if(usenextcircle) {
      droppos = br_circle::getnextsafecircleorigin();
      circleradius = br_circle::getnextsafecircleradius();
    }
  }

  if(isDefined(level.var_7a18503625f05e2f)) {
    if(utility::flag("chokehold_closed")) {
      droppos = br_circle::getdangercircleorigin();
      circleradius = br_circle::getdangercircleradius();
    } else if(!utility::flag("chokehold_started")) {
      droppos = (0, 0, 0);
    }
  }

  if(!isDefined(level.br_circle)) {
    circleradius = level.br_level.br_circleradii[0];
  }

  if(isDefined(var_4e6ed342ba62bb28) && isDefined(var_28afd4b8e3363d23) && var_28afd4b8e3363d23 != 0) {
    perpdir = vectorNormalize(anglestoright((0, var_4e6ed342ba62bb28, 0)));
    offsetdist = var_28afd4b8e3363d23 * circleradius;
    droppos += perpdir * offsetdist;
    circleradius = sqrt(squared(circleradius) - squared(offsetdist));
  }

  var_99998e4fd80142ed = circleradius * 2;
  pathdistance = var_4e7474b054516328 * 2;
  bufferpercent = (var_4e7474b054516328 - circleradius) / pathdistance;
  droptimer = var_99998e4fd80142ed / planespeed / (var_2fd5afa46e56e8f6 + 1);
  dropstruct.var_2fd5afa46e56e8f6 = var_2fd5afa46e56e8f6;
  dropstruct.bufferpercent = bufferpercent;
  dropstruct.checktimer = droptimer;
  dropstruct.var_a43c47d2d034c865 = 1;
  dropstruct.zoffset = getdvarfloat(@ "hash_8f28d4ead9cec8ea", 1000) * multicircleindex;
  dropstruct.pathangle = var_4e6ed342ba62bb28;
  skipinvalid = getdvarint(@ "hash_d62b4f29572ebf87", 1);

  if(skipinvalid) {
    dropstruct.var_d552db893c19ac9d = 1;
  }

  plane = br_supply_drops_common::function_11d51e04efa38cd6(droppos, droptype);
  callback::callback(#"hash_dbf7cc0694cf219e", {
    #plane: plane
  });
}

function function_f5e6a3c47414cf60() {
  level notify(#"hash_e8005b2fad01a98");
  level endon(#"hash_e8005b2fad01a98");
  level waittill(#"hash_7669d4e7b8f73041");
  level childthread function_6f507c970a3c3db0(2.5);
  level childthread function_b77d595203cb81a4(1);
}

function function_6f507c970a3c3db0(delaytime) {
  if(isDefined(delaytime) && delaytime > 0) {
    wait delaytime;
  }

  foreach(player in level.players) {
    if(isalive(player) && !player br_public::isplayeringulag()) {
      player thread hud_message::showsplash("br_airdrop_incoming");
    }
  }
}

function function_b77d595203cb81a4(delaytime) {
  if(isDefined(delaytime) && delaytime > 0) {
    wait delaytime;
  }

  if(!br_public::istutorial()) {
    br_public::brleaderdialog("dropbag_incoming", 1, undefined, 0, 2, undefined, "dx_br_brdm_");
  }
}

function function_b1fc373dbb243dd3() {
  crate = self;
  crate.minimapicon = "ui_map_icon_drop_loadout";
  crate airdrop::createminimapicon();
  objid = crate.minimapid;

  if(isDefined(objid) && objid != -1) {
    crate setscriptablepartstate("objective_map", "custom");
    objective_state(objid, "current");
    objective_setownerteam(objid, "neutral");
    objective_setlabel(objid, &"mp_ingame_only/drop_bag_caps");
    objective_setzoffset(objid, 75);
    objective_setpings(objid, 1);
    function_461834c350793158(objid, 1);
    function_44a344c68a68f28d(objid, 1);
    var_ee7bc8b53cebd37e = getdvarfloat(@ "hash_e9d0abfe80024d80", 11811);
    var_35c6503701d9c2ca = getdvarfloat(@ "hash_ec4adb02477bc5b2", 0.97);
    var_1e1ecace3b3c2a63 = var_ee7bc8b53cebd37e * var_35c6503701d9c2ca;
    function_ac9886e0e2860e18(objid, var_1e1ecace3b3c2a63, var_ee7bc8b53cebd37e);
    function_d1fb910ef06fd658(objid, var_1e1ecace3b3c2a63, var_ee7bc8b53cebd37e);
    function_24edb8a97f6832f0(objid, 1);
    objective_setplayintro(objid, 0);
    objective_setplayoutro(objid, 0);

    foreach(player in level.players) {
      if(isalive(player) && !isbot(player) && !player br_public::isplayeringulag()) {
        objidpoolmanager::objective_playermask_addshowplayer(objid, player);
      }
    }
  }
}

function function_828362dbcc9cbead() {
  crate = self;
  crate notify(#"hash_7df4cf75fcceb58b");
  crate endon(#"hash_7df4cf75fcceb58b");
  crate endon(#"death");
  wait 1;
  crate waittill(#"collision");
  wait 1;
  var_fd41e61422b8876e = getdvarint(@ "hash_1263820ad3a08477", 60);

  if(var_fd41e61422b8876e > 0) {
    crate setscriptablepartstate("smoke_signal", "drop_plane_on", 0);
    wait var_fd41e61422b8876e;

    if(getdvarint(@ "hash_ad77e9f65a2e05c2", 0)) {
      objid = crate.minimapid;

      if(isDefined(objid) && objid != -1) {
        objective_state(objid, "active");
      }
    }
  }

  crate setscriptablepartstate("smoke_signal", "off", 0);
}

function function_f60b534577c8a177() {
  if(getdvarint(@ "hash_33f880a10e8651ae", 0)) {
    return;
  }

  crate = self;
  crate notify(#"hash_73639743c4e26519");
  crate endon(#"hash_73639743c4e26519");
  crate endon(#"death");

  while(true) {
    crate waittill(#"hash_46171d7389a9f291", player);
    objid = crate.minimapid;

    if(isDefined(player) && isDefined(objid) && objid != -1) {
      objidpoolmanager::objective_playermask_hidefrom(objid, player);
    }
  }
}

function function_a17ea3e802424ebd() {
  crate = self;
  crate notify(#"hash_10b82e1751c79dd");
  crate endon(#"hash_10b82e1751c79dd");
  crate waittill(#"death");
  objid = crate.minimapid;

  if(isDefined(objid) && objid != -1) {
    objidpoolmanager::returnobjectiveid(objid);
    crate.minimapid = undefined;
  }
}

function function_b3f8f8f77b5fb240() {
  player = self;

  if(!isDefined(player)) {
    return;
  }

  foreach(crate in level.br_crates) {
    if(isDefined(crate) && crate.var_fa487df922edd83a && isDefined(crate.minimapid)) {
      objidpoolmanager::objective_playermask_hidefrom(crate.minimapid, player);
    }
  }
}

function function_e6f80b8513a26dd6() {
  player = self;

  if(!isDefined(player)) {
    return;
  }

  foreach(crate in level.br_crates) {
    if(isDefined(crate) && crate.var_fa487df922edd83a && isDefined(crate.minimapid)) {
      if(!isDefined(crate.playersused) || !arraycontains(crate.playersused, player)) {
        objidpoolmanager::objective_playermask_addshowplayer(crate.minimapid, player);
      }
    }
  }
}

function function_4059aab25747f034(player) {
  switch (self.source) {
    case #"hash_18af9eb64f1e2bd8":
      if(level.var_432d26a37a8bee66) {
        self[[level.var_432d26a37a8bee66]](player);
      }

      break;
    case #"hash_d36ced2e79086288":
      if(level.var_6338bffcd444088c) {
        self[[level.var_6338bffcd444088c]](player);
      }

      break;
    case #"hash_f670204f069d034f":
      if(level.var_4c022b3125ee984b) {
        self[[level.var_4c022b3125ee984b]](player);
      }

      break;
    case #"hash_8ee1fcabeedb8409":
      if(level.var_7a5ae1416d298edd) {
        self[[level.var_7a5ae1416d298edd]](player);
      }

      break;
    case #"hash_5057f4744606f16e":
      playerarray = teams::function_d032b36d01bbbab3(player.team, player.sessionsquadid);

      if(isDefined(level.var_48a1822f739857b6) && isDefined(level.var_48a1822f739857b6.var_e4a460b0fc8096bb)) {
        [[level.var_48a1822f739857b6.var_e4a460b0fc8096bb]](self.item_rewards, self.origin, self.angles, playerarray, 0, self.score_event, self.include_ammo, self.ammo_count, player);
      }

      break;
    case #"hash_2b25ed45dea9b003":
      if(utility::issharedfuncdefined(#"hash_4c3d65b8224347a3", #"hash_ef39f211598c38d2")) {
        utility::callsharedfunc(#"hash_4c3d65b8224347a3", #"hash_ef39f211598c38d2", player);
      }

      break;
    case #"hash_6109b90717cf36e":
      br_scavenger_quest::function_874e5feeb8c44122(player);
      break;
    default:
      assertmsg("<dev string:x24>");
      break;
  }
}