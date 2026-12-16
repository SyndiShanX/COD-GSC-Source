/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4a699bab157f9bf2.gsc
**********************************************/

#using script_1637b912f50c85d2;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_supply_drops_common.gsc;
#using script_26633cc19c31f1db;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_challenges.gsc;
#using script_400030cfadc03f31;
#using scripts\mp\br\gametypes\br_lootchopper.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\airdrop_loadout_crate.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_8455196ea97e68fe;

function private autoexec __init__system__() {
  system::register(#"hash_c3dbbf911d80de6d", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_CRATE_DROP", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_CRATE_DROP"), &function_323fab1b62a2d5d4);
}

function function_323fab1b62a2d5d4(eventinfo) {}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_CRATE_DROP", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_CRATE_DROP", 1, &activity_begin);
  thread function_ecab6d6335bc149d();
  thread function_b068fcde4dd609c0();
  postinitfunc();
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);

  if(activity_instance.var_332f929de1894b2b.var_3492153707b51a68) {
    function_bc041d7a3efbfe87(activity_instance.varianttag, activity_instance.var_332f929de1894b2b);
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  function_82ed4e783d69dc53();
}

function private function_bc041d7a3efbfe87(variantname, data) {
  assert(isDefined(game["<dev string:x24>"]));

  if(!isDefined(game["dialog"]["crate_drop_" + variantname + "_event_global"])) {
    game["dialog"]["crate_drop_" + variantname + "_event_global"] = data.var_3492153707b51a68;
  }
}

function private postinitfunc() {
  if(isDefined(level.var_8f28b4ffd342b0c3)) {
    return;
  }

  level.var_8f28b4ffd342b0c3 = 1;
  game["dialog"]["cash_drop"] = "cash_wzan_ncmn";
  level.conf_fx["vanish"] = loadfxasset("vfx_core_impacts_small_snowhit");
}

function private function_82ed4e783d69dc53() {
  level.var_fec01d8ee18aaa91 = getdvarfloat(@ "hash_302f97714cae9d45", self.var_332f929de1894b2b.var_bb64935e022edec);
  var_d6d923d0e6e387c3 = 1;
  crateinfo = spawnStruct();

  switch (self.var_332f929de1894b2b.cratetype) {
    case #"hash_bd0062ccde4b4147":
      level thread br_lootchopper::init();
      level thread airdrop::function_2754449e14898546();
      crateinfo.var_63c98baeac70590c = "battle_royale_cash_crate";
      crateinfo.var_b83d7230d8e0c94 = "active";
      crateinfo.var_97038cf40f484d0d = "cashdrop_common_world";
      crateinfo.var_7eef4e77485c6ef = "on";
      level.var_bea74285059cad6c = 0;
      level.var_9db6eb11c1c26691 = [];
      break;
    case #"hash_448996b42f098602":
      var_d6d923d0e6e387c3 = 0;
      break;
    case #"hash_a578ca7c4f31b3a4":
      crateinfo.var_63c98baeac70590c = "bongo_care_package";
      level.var_9db6eb11c1c26691 = [];
      break;
    default:
      assertmsg("<dev string:x2b>");
      break;
  }

  if(var_d6d923d0e6e387c3) {
    leveldata = airdrop::getleveldata(crateinfo.var_63c98baeac70590c);
    leveldata.capturestring = self.var_332f929de1894b2b.capturestring;
    leveldata.minimapicon = undefined;

    if(isDefined(leveldata.var_1c537aa1fb8594a4)) {
      crateinfo.var_b83d7230d8e0c94 = leveldata.var_1c537aa1fb8594a4;
    }
  }

  if(self.var_332f929de1894b2b.var_3492153707b51a68) {
    function_4c6cd4783450e543();
  }

  delays = [];

  foreach(var_adc863e5b79e5384 in self.var_332f929de1894b2b.delays) {
    delays[delays.size] = var_adc863e5b79e5384.delay;
  }

  var_385a7840c3693655 = ["CarePackage": "bongo_crate_drop", "CashDrop": "pe_crate_drop"];
  self.crates = [];

  if(self.var_332f929de1894b2b.cratetype == "ContestedLoadout") {
    self.var_6998d2497da6b014 = 0;
    self.var_e43618db03ff56ec = 0;
    self.var_4ba6557016863ac9 = 0;
    thread function_cdb400d7560fd5a2(delays);
    return;
  }

  Formation = namespace_b07ae935f75c3c1d::function_9852bd1ca104d05b(delays, var_385a7840c3693655[self.var_332f929de1894b2b.cratetype]);
  Formation callback::add(#"hash_dbf7cc0694cf219e", &function_f5ee7adb822c3dd, {
    #activity_instance: self
  });
}

function private function_2c8301ae2731c3dd(activity_instance) {
  self notify(#"hash_48886dce3ac59c33");
  self endon(#"hash_48886dce3ac59c33");
  crate = self;
  crate waittill(#"death");
  activity_instance.crates = arrayremove(activity_instance.crates, crate);

  if(activity_instance.crates.size == 0 && (activity_instance.var_4ba6557016863ac9 ?? 1)) {
    activity_instance_common::endactivity(activity_instance, 1);
  }
}

function private function_cdb400d7560fd5a2(delayarray) {
  self notify(#"hash_733e736a4f08fd65");
  self endon(#"hash_733e736a4f08fd65");
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_6c8a21438b75ad1e = getdvarint(@ "hash_4cc81b833e45a79d", 3);

  if(var_6c8a21438b75ad1e == 0) {
    activity_instance.var_e43618db03ff56ec = 1;
    activity_instance function_e38afe1d10a80ff3();
    return;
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
    var_a5f1a2f029f14e8b = i > 0 ? 1 : var_6c8a21438b75ad1e;
    activity_instance function_90e8df62629a9901(function_280235a86e9cfa93(i), var_a5f1a2f029f14e8b);
  }

  activity_instance.var_e43618db03ff56ec = 1;
  activity_instance function_e38afe1d10a80ff3();
}

function private function_90e8df62629a9901(cratecount, var_6c8a21438b75ad1e) {
  activity_instance = self;
  multicirclecount = function_4cb0873797342275();

  if(multicirclecount > 1) {
    var_97c7912a6113511d = int(ceil(cratecount / multicirclecount));

    for(circleindex = 0; circleindex < multicirclecount; circleindex++) {
      activity_instance function_f585415e91a454e9(var_97c7912a6113511d, circleindex);
      waitframe();
    }

    return;
  }

  if(var_6c8a21438b75ad1e == 2) {
    pathangle = randomfloatrange(0, 360);
    var_2fd5afa46e56e8f6 = int(ceil(cratecount / 2));
    activity_instance function_f585415e91a454e9(var_2fd5afa46e56e8f6, 0, pathangle);
    crosswait = getdvarfloat(@ "hash_f96cf03ab951508e", 2);

    if(crosswait > 0) {
      wait crosswait;
    }

    pathangle = angleclamp(pathangle + 90 + randomfloatrange(-5, 5));
    activity_instance function_f585415e91a454e9(var_2fd5afa46e56e8f6, 0, pathangle);
    return;
  }

  if(var_6c8a21438b75ad1e == 3) {
    pathangle = randomfloatrange(0, 360);

    if(getdvarint(@ "hash_89202350d7308671", 1)) {
      circlecenter = br_circle::getsafecircleorigin();
      pathangle = vectortoyaw(circlecenter * -1);
    }

    var_2fd5afa46e56e8f6 = int(ceil(cratecount / 3));
    offsetpct = getdvarfloat(@ "hash_407d738b9ba721fd", 0.5);
    activity_instance function_f585415e91a454e9(var_2fd5afa46e56e8f6, 0, pathangle, 0);
    formationwait = getdvarfloat(@ "hash_974235136f18adef", 5);

    if(formationwait > 0) {
      wait formationwait;
    }

    activity_instance function_f585415e91a454e9(var_2fd5afa46e56e8f6, 0, pathangle, offsetpct);
    waitframe();
    activity_instance function_f585415e91a454e9(var_2fd5afa46e56e8f6, 0, pathangle, -1 * offsetpct);
    return;
  }

  activity_instance function_f585415e91a454e9(cratecount, 0);
}

function private function_f585415e91a454e9(cratecount, multicircleindex, var_4e6ed342ba62bb28 = undefined, var_28afd4b8e3363d23 = undefined) {
  self.var_6998d2497da6b014++;
  thread function_d5ebb78da6453fb7(cratecount, multicircleindex, var_4e6ed342ba62bb28, var_28afd4b8e3363d23);
}

function private function_d5ebb78da6453fb7(cratecount, multicircleindex, var_4e6ed342ba62bb28 = undefined, var_28afd4b8e3363d23 = undefined) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_838640e7c9cf34be = function_4cfcf63206c28609(multicircleindex, var_4e6ed342ba62bb28, var_28afd4b8e3363d23);

  if(!isDefined(var_838640e7c9cf34be) || cratecount <= 0 || var_838640e7c9cf34be.radius <= 0 || var_838640e7c9cf34be.pathradius <= 0) {
    activity_instance.var_6998d2497da6b014--;
    activity_instance function_e38afe1d10a80ff3();
    return;
  }

  planeangles = function_758cae11414c8165(var_4e6ed342ba62bb28);
  planeheight = (level.var_4280cdebdfea8385 ?? 12000) + getdvarfloat(@ "hash_8f28d4ead9cec8ea", 1000) * multicircleindex;
  var_4f6fef3211483c93 = function_40a31ea093186002(var_838640e7c9cf34be, cratecount);
  airdrop_loadout_crate::function_e9b561ee0476740(activity_instance, &function_3c5cc2b1f86c1b53, cratecount, var_838640e7c9cf34be.origin, var_838640e7c9cf34be.radius, planeangles, planeheight, var_4f6fef3211483c93);
  activity_instance.var_6998d2497da6b014--;
  activity_instance function_e38afe1d10a80ff3();
}

function private function_758cae11414c8165(var_4e6ed342ba62bb28) {
  if(!isDefined(var_4e6ed342ba62bb28)) {
    return;
  }

  return (0, angleclamp(var_4e6ed342ba62bb28 + 180), 0);
}

function private function_40a31ea093186002(var_838640e7c9cf34be, cratecount) {
  return {
    #dropdata: {
      #var_d552db893c19ac9d: getdvarint(@ "hash_d62b4f29572ebf87", 1), #checktimer: function_d32885aa8c4b8051(var_838640e7c9cf34be.radius, cratecount) / br_supply_drops_common::function_1390e81e421284ae(), #bufferpercent: function_634631abe82e6824(var_838640e7c9cf34be), #var_2fd5afa46e56e8f6: cratecount
    }, #dropfunc: &function_97f3eeb60cf74ca0, #var_764e4f15c5c12fb3: 0, #var_72c0afeaa1bb09fc: 0, #pathradius: var_838640e7c9cf34be.pathradius
  };
}

function private function_97f3eeb60cf74ca0(var_43afd42204b001ce) {
  plane = self;
  dropdata = var_43afd42204b001ce.extradata.var_1e435386c7339add;
  var_536f6188f71c3845 = plane.lifetime;
  var_a6bb3758a6a7729b = var_536f6188f71c3845 * dropdata.bufferpercent;
  var_3b1160404edc6b89 = [];
  numcrates = 0;
  wait var_a6bb3758a6a7729b;

  while(numcrates < dropdata.var_2fd5afa46e56e8f6) {
    if(dropdata.checktimer < var_536f6188f71c3845 - var_a6bb3758a6a7729b) {
      wait dropdata.checktimer;
    } else {
      waitframe();
    }

    if(!isDefined(plane)) {
      break;
    }

    droppoint = plane.origin + plane.dir * 500;
    var_b42e3a919bdcec09 = namespace_9f3964457e09acb7::function_b206a99da8ce60c6(var_43afd42204b001ce, droppoint, plane.origin[2] - 100, plane.angles);

    if(!isDefined(var_b42e3a919bdcec09) || var_b42e3a919bdcec09.size <= 0) {
      if(dropdata.var_d552db893c19ac9d) {
        numcrates++;
      }

      continue;
    }

    var_3b1160404edc6b89 = arraycombine(var_3b1160404edc6b89, var_b42e3a919bdcec09);
    numcrates++;
  }

  return var_3b1160404edc6b89;
}

function private function_634631abe82e6824(var_838640e7c9cf34be) {
  return (var_838640e7c9cf34be.pathradius - var_838640e7c9cf34be.radius) / var_838640e7c9cf34be.pathradius * 2;
}

function private function_d32885aa8c4b8051(dropradius, cratecount) {
  return dropradius * 2 / (cratecount + 1);
}

function private function_4cfcf63206c28609(multicircleindex, var_4e6ed342ba62bb28, var_28afd4b8e3363d23) {
  droporigin = br_circle::getsafecircleorigin();
  dropradius = br_circle::getsafecircleradius();
  pathradius = max(level.br_level.br_circleradii[0] ?? dropradius, dropradius);

  if(level.br_multi_circle_enabled) {
    droporigin = br_circle_util::function_614ad7680d84e36e(multicircleindex);
    dropradius = br_circle_util::function_6f1e39c56a1f50fa(multicircleindex);
  } else {
    usenextcircle = getdvarint(@ "hash_daf294d5b4e5a87a", 0);

    if(usenextcircle) {
      droporigin = br_circle::getnextsafecircleorigin();
      dropradius = br_circle::getnextsafecircleradius();
    }
  }

  if(isDefined(level.var_7a18503625f05e2f)) {
    if(utility::flag("chokehold_closed")) {
      droporigin = br_circle::getdangercircleorigin();
      dropradius = br_circle::getdangercircleradius();
    } else if(!utility::flag("chokehold_started")) {
      droporigin = (0, 0, 0);
    }
  }

  if(!isDefined(level.br_circle)) {
    dropradius = level.br_level.br_circleradii[0];
  }

  if(isDefined(var_4e6ed342ba62bb28) && isDefined(var_28afd4b8e3363d23) && var_28afd4b8e3363d23 != 0) {
    perpdir = vectorNormalize(anglestoright((0, var_4e6ed342ba62bb28, 0)));
    offsetdist = var_28afd4b8e3363d23 * dropradius;
    droporigin += perpdir * offsetdist;
    dropradius = sqrt(squared(dropradius) - squared(offsetdist));
  }

  return {
    #pathradius: pathradius, #radius: dropradius, #origin: droporigin
  };
}

function private function_e38afe1d10a80ff3() {
  activity_instance = self;

  if(!(activity_instance.var_e43618db03ff56ec ?? 0)) {
    return;
  }

  if((activity_instance.var_6998d2497da6b014 ?? 0) > 0) {
    return;
  }

  activity_instance.var_4ba6557016863ac9 = 1;

  if(activity_instance.crates.size == 0) {
    activity_instance_common::endactivity(activity_instance, 1);
  }
}

function private function_3c5cc2b1f86c1b53(activity_instance) {
  function_274f71dc09dff060(activity_instance, self);
}

function private function_274f71dc09dff060(activity_instance, crate) {
  activity_instance.crates[activity_instance.crates.size] = crate;
  crate callback::add(#"hash_240944a17e28eba2", &function_7f6640dd3808c050, {
    #activity_instance: activity_instance
  });
  crate thread function_2c8301ae2731c3dd(activity_instance);
}

function private function_4cb0873797342275() {
  if(level.br_multi_circle_enabled && !br_circle_util::function_23705baf6673b0ed() && !br_circle_util::function_209532a1558406f()) {
    return br_circle_util::function_7c3401c47d505872();
  }

  return 1;
}

function private function_280235a86e9cfa93(waveindex) {
  if(waveindex > 0) {
    return getdvarint(@ "hash_b3d8a888eea5f976", 3);
  }

  return getdvarint(@ "hash_711a9f3cf948c5c9", 8);
}

function private function_f5ee7adb822c3dd(params, additionalparams) {
  params.plane callback::add(#"hash_8dfed210571539fe", &function_f31aaf4057af7c71, additionalparams);
}

function private function_f31aaf4057af7c71(params, additionalparams) {
  function_274f71dc09dff060(additionalparams.activity_instance, params.crate);
}

function private function_7f6640dd3808c050(params, additionalparams) {
  crate = self;

  if(params.isfirstactivation && additionalparams.activity_instance.var_332f929de1894b2b.var_857ff82a0ca1ac63) {
    level thread function_132fd60a482d9101(additionalparams.activity_instance, crate);
  }
}

function private function_132fd60a482d9101(activity_instance, crate) {
  activity_participation::function_a45fd1c5cc774007(activity_instance);
  var_9be1dc5132367661 = spatial_zone_container::function_847140d2863dfbf8(activity_instance, "Proximity_Join_Zone", crate.origin, activity_instance.var_332f929de1894b2b.var_5024c971a2612559);
  var_f9eff6b6d0d0e3da = spatial_zone_container::function_847140d2863dfbf8(activity_instance, "Proximity_Abandon_Zone", crate.origin, activity_instance.var_332f929de1894b2b.var_3ffee47fd6452b56);
  crate waittill(#"death");
  spatial_zone_container::function_ddcd5f35f0032b25(activity_instance, "Proximity_Join_Zone", var_9be1dc5132367661);
  spatial_zone_container::function_ddcd5f35f0032b25(activity_instance, "Proximity_Abandon_Zone", var_f9eff6b6d0d0e3da);
}

function function_4c6cd4783450e543() {
  foreach(player in level.players) {
    level thread br_public::brleaderdialogplayer("crate_drop_" + self.varianttag + "_event_global", player, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_7b6674861c528284);
  }
}

function private function_775aeca7bdad470a() {
  if(!(isDefined(self) && isDefined(level.var_9db6eb11c1c26691))) {
    return;
  }

  foreach(crate in level.var_9db6eb11c1c26691) {
    if(!isDefined(crate.scriptedobjid)) {
      continue;
    }

    objidpoolmanager::objective_playermask_hidefrom(crate.scriptedobjid, self);
  }
}

function private function_290dc228bee9385c() {
  if(!(isDefined(self) && isDefined(level.var_9db6eb11c1c26691))) {
    return;
  }

  foreach(crate in level.var_9db6eb11c1c26691) {
    if(!isDefined(crate.scriptedobjid)) {
      continue;
    }

    objidpoolmanager::objective_playermask_addshowplayer(crate.scriptedobjid, self);
  }
}

function private function_d8494684e43811f5(dropend, dropstruct, var_65354ac2a697dcff, minimapicon) {
  leveldata = airdrop::getleveldata(var_65354ac2a697dcff);
  crateowner = undefined;
  crateteam = undefined;
  cratetype = var_65354ac2a697dcff;
  cratestartposition = (dropend[0], dropend[1], 0) + (0, 0, level.var_4280cdebdfea8385);
  crateangles = (0, randomfloat(360), 0);
  cratedestination = dropend;
  crate = airdrop::dropcrate(crateowner, crateteam, cratetype, cratestartposition, crateangles, cratedestination);

  if(!isDefined(crate)) {
    return;
  }

  if(!leveldata.var_1fc61fdb8add2a40) {
    crate setscriptablepartstate("trail", "active", 0);
    crate.smokesignal = spawn("script_model", cratestartposition + (0, 0, 58));
    crate.smokesignal setModel("ks_airdrop_crate_br");
    crate.smokesignal linkTo(crate);
    crate.smokesignal setscriptablepartstate("smoke_trail", "on");
  }

  triggerobject = airdrop::gettriggerobject(crate);
  triggerobject.usetimeoverride = level.var_fec01d8ee18aaa91;
  objid = objidpoolmanager::requestobjectiveid(99);

  if(objid != -1) {
    crate setscriptablepartstate("objective_map", "hidden");
    objidpoolmanager::objective_add_objective(objid, "current", crate.origin, minimapicon);
    objidpoolmanager::update_objective_setbackground(objid, 5);
    objidpoolmanager::function_586b631e7bbb592a(objid, 1);
    objidpoolmanager::update_objective_onentity(objid, crate);
    objidpoolmanager::update_objective_setzoffset(objid, 75);
    objidpoolmanager::function_b525bee82d7796da(objid, &"mp_br_ingame/supply_crate");
    objidpoolmanager::objective_set_play_intro(objid, 0);
    objidpoolmanager::objective_set_play_outro(objid, 0);
    objidpoolmanager::objective_showdistance(objid, 1);
    var_ee7bc8b53cebd37e = getdvarfloat(@ "hash_e9d0abfe80024d80", 11811);
    var_35c6503701d9c2ca = getdvarfloat(@ "hash_ec4adb02477bc5b2", 0.97);
    var_1e1ecace3b3c2a63 = var_ee7bc8b53cebd37e * var_35c6503701d9c2ca;
    function_ac9886e0e2860e18(objid, var_1e1ecace3b3c2a63, var_ee7bc8b53cebd37e);
    objidpoolmanager::function_373aaf492aabde6f(objid, 151, 171, 128);
    function_d1fb910ef06fd658(objid, var_1e1ecace3b3c2a63, var_ee7bc8b53cebd37e);
    function_24edb8a97f6832f0(objid, 1);

    foreach(player in level.players) {
      if(isalive(player) && !isbot(player) && !player br_public::isplayeringulag()) {
        objidpoolmanager::objective_playermask_addshowplayer(objid, player);
      }
    }

    crate.scriptedobjid = objid;
  } else {
    crate setscriptablepartstate("objective_map", "cashdrop_common_world");
  }

  crate.nevertimeout = 1;
  crate.var_43f793739fd275a8 = "ks_airdrop_crate_br";
  level.var_9db6eb11c1c26691[level.var_9db6eb11c1c26691.size] = crate;
  return crate;
}

function private function_99f8c763aafc55f6(dropend, dropstruct) {
  return function_d8494684e43811f5(dropend, dropstruct, "battle_royale_cash_crate", "ui_map_icon_cash_drop");
}

function private function_ecab6d6335bc149d() {
  level waittill(#"hash_bf0618aa26db405b");

  if(isDefined(level.supplydroptypes["pe_crate_drop"])) {
    return;
  }

  utility::registersharedfunc(#"br_cashcrate", #"cashcrate_oncrateuse", &function_7d5c283a10c16742);
  dropstruct = br_supply_drops_common::function_2c34853680769fd9("pe_crate_drop", "military_carepackage_03_br", undefined, &function_7d5c283a10c16742);
  dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("pe_crate_drop", "spawnDropCrate", &function_99f8c763aafc55f6);
  dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("pe_crate_drop", "onPlayerEnterGulag", &function_775aeca7bdad470a);
  dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("pe_crate_drop", "onPlayerRespawn", &function_290dc228bee9385c);
  dropstruct.var_7aab74785fcbe440 = 1;
  var_84b20951617728e4 = getdvarint(@ "hash_6e2a7271b0aaecd4", 8000);
  dropstruct.var_c491715796150d41 = var_84b20951617728e4 * var_84b20951617728e4;
  game["dialog"]["dropbag_incoming"] = "drpb_wzan_gmst";
}

function private function_7d5c283a10c16742(player) {
  common_item::function_45c338c4003d5f13(self, 0);
  var_f67995529827f79 = common_cache::function_73fc13f2febd3a2("br_publicevent_cratedrop");

  if(isDefined(var_f67995529827f79.spawnlistname) && isDefined(var_f67995529827f79.spawncount)) {
    spawnoptions = common_item::function_b5f9898fe07a29f9(self);
    spawnoptions.var_90cdc5dbcd319e5d = 1;
    spawnoptions.ignoreents = [self];
    spawnoptions.var_6907b0f7d628ff8f = "pe_crate_drop";
    common_item::function_38cde6a6acb68ea6(var_f67995529827f79.spawnlistname, var_f67995529827f79.spawncount, spawnoptions);
  }

  if(isDefined(player.perks["specialty_br_extra_killstreak_chance"])) {
    script::demoforcesre("Removed br_lootcache::lootContentsAdjustKllChain. If that logic is desired, re-implement in a data-driven manner.");
  }

  if(!isDefined(player.lootcachesopened)) {
    player.lootcachesopened = 1;
  } else {
    player.lootcachesopened++;
  }

  if(isDefined(self.scriptedobjid)) {
    objective_delete(self.scriptedobjid);
    objidpoolmanager::returnobjectiveid(self.scriptedobjid);
    self.scriptedobjid = undefined;
  }

  gametype = game_utility::getgametype();

  if(gametype == "risk" || gametype == "plunder") {
    player br_public::updatebrscoreboardstat("lootCachesOpened", player.lootcachesopened);
  }
}

function private function_b068fcde4dd609c0() {
  level waittill(#"hash_bf0618aa26db405b");

  if(isDefined(level.supplydroptypes["bongo_crate_drop"])) {
    return;
  }

  dropstruct = br_supply_drops_common::function_2c34853680769fd9("bongo_crate_drop");
  dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("bongo_crate_drop", "spawnDropCrate", &function_b3ccf61665db2575);
  dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("bongo_crate_drop", "onPlayerEnterGulag", &function_775aeca7bdad470a);
  dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("bongo_crate_drop", "onPlayerRespawn", &function_290dc228bee9385c);
  dropstruct.var_7aab74785fcbe440 = 1;
  var_84b20951617728e4 = getdvarint(@ "hash_6e2a7271b0aaecd4", 8000);
  dropstruct.var_c491715796150d41 = var_84b20951617728e4 * var_84b20951617728e4;
  function_836c3fd5af12d946();
}

function private function_836c3fd5af12d946() {
  leveldata = airdrop::getleveldata("bongo_crate_drop");
  leveldata.capturestring = &"br_gametype_bongo/activity_crate_drop_capture_string";
  leveldata.basemodel = "military_carepackage_01_br";
  leveldata.mountmantlemodel = undefined;
  leveldata.supportsownercapture = 0;
  leveldata.headicon = undefined;
  leveldata.usepriority = -1;
  leveldata.usefov = 180;
  leveldata.timeout = 600;
  leveldata.friendlyuseonly = 1;
  leveldata.ownerusetime = 3;
  leveldata.friendlyusetime = 3;
  leveldata.enemyusetime = 3;
  leveldata.var_1fc61fdb8add2a40 = 1;
  leveldata.var_58f58ae1d854e3e4 = 1;
  leveldata.activatecallback = &function_92bb915ba606fcec;
  leveldata.capturecallback = &function_5063699c14b837a9;
  leveldata.destroycallback = &function_528f4d521ddf1fa2;
  leveldata.destroyoncapture = 1;
  leveldata.isdropcrate = 1;
}

function private function_92bb915ba606fcec(isfirstactivation) {
  if(utility::issharedfuncdefined(#"airdrop", #"registercrateforcleanup")) {
    [[utility::getsharedfunc(#"airdrop", #"registercrateforcleanup")]](self);
  }
}

function private function_b3ccf61665db2575(dropend, dropstruct) {
  crate = function_d8494684e43811f5(dropend, dropstruct, "bongo_crate_drop", "hud_icon_minimap_killstreak_carepackage");
  var_69d5f874185e2a53 = function_43b5ed5a14a56573(#"hash_44b3eaaef88d4051", %"hovercard:hovercard_bongo_supply_drop");
  function_3f1a6a0ae5901866(crate.scriptedobjid, var_69d5f874185e2a53);
  crate thread function_b2315fdc8719d5fa();
  return crate;
}

function private function_b2315fdc8719d5fa() {
  crate = self;
  crate endon(#"death");

  while(br_circle::function_52d62d96409e20b(crate.origin, 1000)) {
    wait 1;
  }

  wait 10;
  airdrop::destroycrate(crate);
}

function private function_5063699c14b837a9(player) {
  common_item::function_45c338c4003d5f13(self, 0);

  if(level.brgametype.var_8fd6d40106436cee) {
    scriptkey = level.brgametype.var_8fd6d40106436cee.var_60c9f931e4893279 ?? "bongo_hop_legendary_crate";
    zonedef = level.brgametype.var_8fd6d40106436cee.var_be19117fb13d726e ?? "wz_sat_br_bongo_hop_zone_global";
  } else {
    scriptkey = "br_bongo_care_package";
    zonedef = "wz_sat_br_bongo_zone_global";
  }

  var_f67995529827f79 = common_cache::function_525b81b5b46043f7(scriptkey, zonedef);

  if(isDefined(var_f67995529827f79.spawnlistname) && isDefined(var_f67995529827f79.spawncount)) {
    spawnoptions = common_item::function_b5f9898fe07a29f9(self);
    spawnoptions.var_90cdc5dbcd319e5d = 1;
    spawnoptions.ignoreents = [self];
    common_item::function_38cde6a6acb68ea6(var_f67995529827f79.spawnlistname, var_f67995529827f79.spawncount, spawnoptions);
    player callback::callback(#"lootcacheaddadditionalloot", {
      #cache: self
    });
  }

  if(!isDefined(player.lootcachesopened)) {
    player.lootcachesopened = 1;
  } else {
    player.lootcachesopened++;
  }

  activityinstance = {
    #type: "BR_PUBLIC_EVENT_CRATE_DROP", #var_86737cbe11bf496e: [player]
  };
  br_challenges::function_75a7b7237dc12b8a(activityinstance);
  function_528f4d521ddf1fa2();
}

function private function_528f4d521ddf1fa2(immediate) {
  if(isDefined(self.scriptedobjid)) {
    objective_delete(self.scriptedobjid);
    objidpoolmanager::returnobjectiveid(self.scriptedobjid);
    self.scriptedobjid = undefined;
  }

  self setscriptablepartstate("objective_map", "inactive", 0);
  self setscriptablepartstate("objective", "inactive", 0);

  if(isDefined(self.smokesignal)) {
    self.smokesignal setscriptablepartstate("smoke_signal", "off", 0);
    self.smokesignal delete();
  }
}