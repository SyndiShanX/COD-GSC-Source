/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f9500200025adda.gsc
**********************************************/

#using script_1637b912f50c85d2;
#using scripts\mp\br\gametypes\br_supply_drops_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_400030cfadc03f31;
#using scripts\mp\br\gametypes\br_lootchopper.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace br_publicevent_lootcratedrop;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"lootcratedrop", &function_d478d40fabc589c9);
}

function function_d478d40fabc589c9(eventinfo) {
  eventinfo.activatefunc = &function_574da2f1bb3e7b2;
  eventinfo.postinitfunc = &function_6c32ec1b3fe09d93;
  utility::registersharedfunc(#"br_cashcrate", #"cashcrate_oncrateuse", &function_7d5c283a10c16742);
}

function initweaponcrate(eventinfo) {}

function function_f0d0e1309980711e(eventinfo) {}

function function_6c32ec1b3fe09d93() {
  thread function_ecab6d6335bc149d();
  postinitfunc();
}

function function_e7d816ecbeb5d399() {
  postinitfunc();
}

function function_36e698d69ffbfad4() {
  postinitfunc();
}

function postinitfunc() {
  if(isDefined(level.var_8f28b4ffd342b0c3)) {
    return;
  }

  level.var_8f28b4ffd342b0c3 = 1;
  game["dialog"]["cash_drop"] = "cash_wzan_ncmn";
  game["dialog"]["weapon_drop"] = "drop_resupply";
  game["dialog"]["medical_drop"] = "medical_announcement";
  level.conf_fx["vanish"] = loadfxasset("vfx_core_impacts_small_snowhit");
}

function function_574da2f1bb3e7b2() {
  activateinternal(3);
}

function function_5927dd46da13485a() {
  activateinternal(1);
}

function function_1311bb208e586ab1() {
  activateinternal(2);
}

function activateinternal(var_276971e4cdc00a04) {
  level.var_fec01d8ee18aaa91 = getdvarfloat(@ "hash_302f97714cae9d45", 1);
  crateinfo = spawnStruct();

  switch (var_276971e4cdc00a04) {
    case 3:
      level.var_a559715e6a82cdab = getdvarint(@ "hash_73e1b59a77872e46", 15000);
      level thread br_lootchopper::init();
      level thread airdrop::function_2754449e14898546();
      crateinfo.var_63c98baeac70590c = "battle_royale_cash_crate";
      crateinfo.var_b83d7230d8e0c94 = "active";
      crateinfo.var_97038cf40f484d0d = "cashdrop_common_world";
      crateinfo.var_7eef4e77485c6ef = "on";
      crateinfo.var_94e0196ae25740b7 = "br_plunder_pe_cash_drop_active";
      crateinfo.var_2c3b5d765583fdd6 = "splash_list_jup_br";
      crateinfo.var_4076946b58197bc6 = "cash_drop";
      level.var_bea74285059cad6c = 0;
      break;
  }

  leveldata = airdrop::getleveldata(crateinfo.var_63c98baeac70590c);
  leveldata.capturestring = &"mp/generic_loot_crate_capture";
  leveldata.minimapicon = undefined;

  if(isDefined(leveldata.var_1c537aa1fb8594a4)) {
    crateinfo.var_b83d7230d8e0c94 = leveldata.var_1c537aa1fb8594a4;
  }

  if(!leveldata.disablesplash && isDefined(crateinfo.var_94e0196ae25740b7)) {
    br_publicevents::showsplashtoall(crateinfo.var_94e0196ae25740b7, crateinfo.var_2c3b5d765583fdd6);
  }

  br_public::brleaderdialog(crateinfo.var_4076946b58197bc6, 1);
  level.var_9db6eb11c1c26691 = [];
  namespace_b07ae935f75c3c1d::function_f1b2aef69d09b0c([1], "pe_crate_drop");
}

function function_99f8c763aafc55f6(dropend, dropstruct) {
  leveldata = airdrop::getleveldata("battle_royale_cash_crate");
  crateowner = undefined;
  crateteam = undefined;
  cratetype = "battle_royale_cash_crate";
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
    objidpoolmanager::objective_add_objective(objid, "current", crate.origin, "ui_map_icon_cash_drop");
    objidpoolmanager::update_objective_setbackground(objid, 5);
    objidpoolmanager::function_586b631e7bbb592a(objid, 1);
    objidpoolmanager::update_objective_onentity(objid, crate);
    objidpoolmanager::update_objective_setzoffset(objid, 75);
    objidpoolmanager::function_b525bee82d7796da(objid, &"mp_br_ingame/cash_drop");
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

function function_7d5c283a10c16742(player) {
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

  if(game_utility::getgametype() == "risk" || game_utility::getgametype() == "plunder") {
    player br_public::updatebrscoreboardstat("lootCachesOpened", player.lootcachesopened);
  }
}

function function_ecab6d6335bc149d() {
  level waittill(#"hash_bf0618aa26db405b");

  if(isDefined(level.supplydroptypes["pe_crate_drop"])) {
    return;
  }

  dropstruct = br_supply_drops_common::function_2c34853680769fd9("pe_crate_drop", "military_carepackage_03_br", undefined, &function_7d5c283a10c16742);
  dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("pe_crate_drop", "spawnDropCrate", &function_99f8c763aafc55f6);
  dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("pe_crate_drop", "onPlayerEnterGulag", &function_5a85e0cf7b436bc5);
  dropstruct br_supply_drops_common::function_9d48fde0cd4ee1d5("pe_crate_drop", "onPlayerRespawn", &onplayerrespawn);
  dropstruct.var_7aab74785fcbe440 = 1;
  var_84b20951617728e4 = getdvarint(@ "hash_6e2a7271b0aaecd4", 8000);
  dropstruct.var_c491715796150d41 = var_84b20951617728e4 * var_84b20951617728e4;
  game["dialog"]["dropbag_incoming"] = "drpb_wzan_gmst";
}

function deactivate() {
  foreach(crate in level.var_9db6eb11c1c26691) {
    if(!isDefined(crate)) {
      continue;
    }

    playFX(level.conf_fx["vanish"], crate.origin);

    if(isDefined(crate.smokesignal)) {
      crate.smokesignal setscriptablepartstate("smoke_signal", "off", 0);
      crate.smokesignal delete();
    }

    crate airdrop::deletecrateimmediate();
    level.var_9db6eb11c1c26691 = arrayremove(level.var_9db6eb11c1c26691, crate);
  }
}

function function_14d162f15e1c89ea(safecircles) {
  weightedsum = 0;

  foreach(circle in safecircles) {
    weightedsum += circle.radius;
  }

  return weightedsum;
}

function function_88da3c54afa4d06(safecircles, chosenweight) {
  weightedsum = 0;

  foreach(circle in safecircles) {
    weightedsum += circle.radius;

    if(chosenweight <= weightedsum) {
      return circle;
    }
  }
}

function function_f4a74d0985adbc4d(dangercircleorigin, var_cb24cf87629cbede, var_2ff0469f30f25cea) {
  var_ab3b5f46ec0a597d = function_82be59d175c17525(dangercircleorigin, var_cb24cf87629cbede, var_2ff0469f30f25cea);
  droppoint = br_circle::getrandompointinboundscircle(var_ab3b5f46ec0a597d.origin, var_ab3b5f46ec0a597d.radius, 0, 0.85, 1, 1);
  return droppoint;
}

function function_82be59d175c17525(dangercircleorigin, var_cb24cf87629cbede, var_2ff0469f30f25cea) {
  var_517b3190cb3e45c3 = distance2d(dangercircleorigin, var_cb24cf87629cbede);
  var_ccaa83380be3b1bb = int(var_2ff0469f30f25cea / 2);

  if(var_517b3190cb3e45c3 != 0) {
    var_f4ebfd5d8b2a0da = int(var_cb24cf87629cbede[0] - var_ccaa83380be3b1bb / var_517b3190cb3e45c3 * (var_cb24cf87629cbede[0] - dangercircleorigin[0]));
    var_f4ec0d5d8b2a30d = int(var_cb24cf87629cbede[1] - var_ccaa83380be3b1bb / var_517b3190cb3e45c3 * (var_cb24cf87629cbede[1] - dangercircleorigin[1]));
  } else {
    var_f4ebfd5d8b2a0da = int(dangercircleorigin[0]);
    var_f4ec0d5d8b2a30d = int(dangercircleorigin[1]);
  }

  var_f4ebdd5d8b29c74 = 0;
  var_ab3b5f46ec0a597d = spawnStruct();
  var_ab3b5f46ec0a597d.origin = (var_f4ebfd5d8b2a0da, var_f4ec0d5d8b2a30d, var_f4ebdd5d8b29c74);
  var_ab3b5f46ec0a597d.radius = var_ccaa83380be3b1bb;
  return var_ab3b5f46ec0a597d;
}

function function_5a85e0cf7b436bc5() {
  if(!(isDefined(self) && isDefined(level.var_9db6eb11c1c26691))) {
    return;
  }

  foreach(crate in level.var_9db6eb11c1c26691) {
    if(!(isDefined(crate) && isDefined(crate.scriptedobjid))) {
      continue;
    }

    objidpoolmanager::objective_playermask_hidefrom(crate.scriptedobjid, self);
  }
}

function onplayerrespawn() {
  if(!(isDefined(self) && isDefined(level.var_9db6eb11c1c26691))) {
    return;
  }

  foreach(crate in level.var_9db6eb11c1c26691) {
    if(!(isDefined(crate) && isDefined(crate.scriptedobjid))) {
      continue;
    }

    objidpoolmanager::objective_playermask_addshowplayer(crate.scriptedobjid, self);
  }
}