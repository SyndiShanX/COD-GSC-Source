/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\potg.gsc
**************************************/

#using script_353e34c229ca1589;
#using script_405f357b051e0bc8;
#using script_44d041e3f6378fc4;
#using script_4ee44c794c53009e;
#using script_734dce84c468439b;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\hud_message;
#using scripts\mp\potg_events;

#namespace potg;

function private function_3e9ba993b6fac381(tag, severity, msg, var_b8685549c642762a) {
  if(!getdvarint(@ "hash_9a6151871053ad47", 0)) {
    return;
  }

  if(isDefined(var_b8685549c642762a)) {
    if(!isDefined(level.var_691c6259f18e695d)) {
      level.var_691c6259f18e695d = [];
    }

    var_56ebdd983f6bc35 = "<dev string:x24>" + tag;
    var_cce50cdd966803d8 = level.var_691c6259f18e695d[var_56ebdd983f6bc35];

    if(!isDefined(var_cce50cdd966803d8)) {
      var_cce50cdd966803d8 = 0;
    }

    nowms = gettime();

    if(nowms - var_cce50cdd966803d8 < var_b8685549c642762a) {
      return;
    }

    level.var_691c6259f18e695d[var_56ebdd983f6bc35] = nowms;
  }

  println(severity + "<dev string:x2a>" + tag + "<dev string:x31>" + msg);
}

function init() {
  if(isbrgamemode() && !utility::callsharedfunc(#"gametype", #"hash_e5435a50cbd76321") || game["isLaunchChunk"]) {
    level.potgenabled = 0;
    return;
  }

  if(!isDefined(level.potgenabled) || level.potgenabled) {
    level.potgenabled = level.finalkillcamtype == 1;
  }

  if(!level.potgenabled) {
    return;
  }

  flags::gameflaginit("potg_finalized", 0);
  globals = spawnStruct();
  level.potgglobals = globals;
  globals.curpotgscene = undefined;
  globals.systemfinalized = 0;
  globals.entities = [];
  globals.settings = [];
  globals.settingtypes = [];
  globals.nextsceneid = 0;
  globals.lastarchivetime = -1;
  globals.archiveinprogress = 0;
  loadeventtable();
  setdvarifuninitialized(@ "hash_a8bb6306d8624c5c", 25);

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    if(!isDefined(game["potg"])) {
      bundle = level.gametypebundle;
      var_e6c5fb2be1f8d7ee = bundle.var_eeb536ea4c4c97e2 - bundle.var_4c0af980ab3f2227 + bundle.var_3229fe2c82b3fde0;
      var_e6e90d2be21f473c = bundle.var_ee9240ea4c266628 - bundle.var_4c0af980ab3f2227 + bundle.var_3229fe2c82b3fde0;
      potg = spawnStruct();
      potg.var_8c1d4228f7ca0146 = int(var_e6c5fb2be1f8d7ee * 1000);
      potg.var_8bfa3428f7a39ac4 = int(var_e6e90d2be21f473c * 1000);
      potg.var_7d5f8db16cedd1f = int(bundle.var_4c0af980ab3f2227 * 1000);
      potg.var_a1a2555d8a38a158 = int(bundle.var_3229fe2c82b3fde0 * 1000);
      potg.var_254eeada3a032160 = int(bundle.var_a0e287cf17363da8 * 1000);
      potg.var_db439556526cc0d4 = bundle.var_b58c15144530b534 ?? 0;
      potg.recipients = [];
      potg.catalystevents = [];
      potg.var_c6661476672b530d = [];
      potg.var_61a8ea389aa982cb = [#"equip_c4", #"equip_landmine", #"equip_gas_trap_plantable", #"equip_ied", #"equip_shockstick", #"equip_claymore"];
      potg.var_ee79af9acc5f435f = [#"hash_3f6c05eec1499c1": #"rcxd", #"rcxd_triple": #"rcxd", #"hash_c3fd87c346ad7988": #"landmine", #"landmine_triple": #"landmine", #"hash_f8bbc327ab75a3ea": #"ied", #"ied_triple": #"ied"];

      if(isDefined(bundle.var_52f5fc301487c282) && bundle.var_52f5fc301487c282.size > 0) {
        potg.var_c6661476672b530d = arraysort(bundle.var_52f5fc301487c282, undefined, &function_e242cf869d6baaa4);
      }

      potg_events::function_580c8afef4c35991();
      game["potg"] = potg;
    }

    if(isDefined(level.gametypebundle.var_891e42f30fdc94ac)) {
      level thread function_29e13e23551bccd();
    }
  } else {
    potg_events::init();
    setdvarifuninitialized(@ "potg_action_duration_max", 8000);
    setdvarifuninitialized(@ "potg_action_duration_min", 3000);
    setdvarifuninitialized(@ "potg_buffer_duration", 3500);
    setdvarifuninitialized(@ "potg_min_scene_score", 420);
  }

  setdevdvarifuninitialized(@ "potg_debug_print", 0);
  setdevdvarifuninitialized(@ "hash_a8d6f0b654204b81", 0);
  setdevdvarifuninitialized(@ "potg_datalog", 0);
  setdevdvarifuninitialized(@ "hash_ba2d7c5976a9ec58", 0);
  setdevdvarifuninitialized(@ "hash_c2407250e6c4bbbc", 0);

  thread onplayerconnect();
  disconnect_event_aggregator::registerondisconnecteventcallback(&onplayerdisconnect);

  if(isbrgamemode() && utility::callsharedfunc(#"gametype", #"hash_e5435a50cbd76321")) {
    thread function_49fc8e0ab0059d8();
  }
}

function getminimumscorerequired() {
  if(getdvarint(@ "hash_3a0d171c9960233c", 0) == 1) {
    return 0;
  }

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return game["potg"].var_db439556526cc0d4;
  }

  return getdvarint(@ "potg_min_scene_score");
}

function getactionscenedurationmax() {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return game["potg"].var_8c1d4228f7ca0146;
  }

  return getdvarint(@ "potg_action_duration_max");
}

function getactionscenedurationmin() {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return game["potg"].var_8bfa3428f7a39ac4;
  }

  return getdvarint(@ "potg_action_duration_min");
}

function function_e00ccbdcccb98ad2() {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return game["potg"].var_7d5f8db16cedd1f;
  }

  return getdvarint(@ "potg_buffer_duration");
}

function function_66c368e2a3500fb5() {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return game["potg"].var_a1a2555d8a38a158;
  }

  return getdvarint(@ "potg_buffer_duration");
}

function function_bafc3c79c3176080() {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return game["potg"].var_254eeada3a032160;
  }

  return getdvarint(@ "potg_buffer_duration");
}

function getwholescenedurationmin() {
  return getactionscenedurationmin() + function_bafc3c79c3176080() * 2;
}

function getwholescenedurationmax() {
  return getactionscenedurationmax() + function_66c368e2a3500fb5() + function_e00ccbdcccb98ad2();
}

function loadeventtable() {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  globals = level.potgglobals;

  for(rowindex = 0; true; rowindex++) {
    eventref = tablelookupbyrow("mp/potg_event_table.csv", rowindex, 0);

    if(!isDefined(eventref) || eventref == "") {
      break;
    }

    globals.eventtable[eventref] = [];
    score = tablelookupbyrow("mp/potg_event_table.csv", rowindex, 1);
    globals.eventtable[eventref]["score"] = float(score);
    addon = tablelookupbyrow("mp/potg_event_table.csv", rowindex, 2);
    globals.eventtable[eventref]["addOn"] = addon != "";
  }
}

function onplayerconnect() {
  level endon(#"game_ended");
  var_c29f6be03d50a70d = 0;

  if(isbrgamemode() && utility::callsharedfunc(#"gametype", #"hash_e5435a50cbd76321")) {
    var_c29f6be03d50a70d = 1;
  }

  while(true) {
    level waittill(#"connected", player);

    if(isbot(player)) {
      continue;
    }

    player thread function_2ec69bae67961512(var_c29f6be03d50a70d);
  }
}

function function_2ec69bae67961512(var_c29f6be03d50a70d) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(var_c29f6be03d50a70d) {
    flags::function_2f3408423ccc9b2e("potg_br_initialized");
  }

  registerpotgentity(self);

  self.var_d38aff41cbc29824 = [];
  thread function_df8cae4b4d61077c();

  thread updateplayerrecording();

  if(!game_utility_mp::lpcfeaturegated()) {
    thread function_b75793cc5721fc6c();
  }
}

function function_df8cae4b4d61077c() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  thread function_274f6f05653ed7eb("<dev string:x36>");
  thread function_274f6f05653ed7eb("<dev string:x45>");
  thread function_274f6f05653ed7eb("<dev string:x4b>");
}

function function_274f6f05653ed7eb(notifyname) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(true) {
    self waittill(notifyname);
    entry = notifyname + "<dev string:x60>" + gettime() + "<dev string:x64>" + self.fauxdead;

    if(self.var_d38aff41cbc29824.size >= 20) {
      var_688412009eac5e2e = [];

      for(i = 1; i < self.var_d38aff41cbc29824.size; i++) {
        var_688412009eac5e2e[var_688412009eac5e2e.size] = self.var_d38aff41cbc29824[i];
      }

      self.var_d38aff41cbc29824 = var_688412009eac5e2e;
    }

    self.var_d38aff41cbc29824[self.var_d38aff41cbc29824.size] = entry;
  }
}

function function_49fc8e0ab0059d8() {
  flags::gameflaginit("potg_br_initialized", 0);
  level.potgenabled = 0;
  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  level.potgenabled = 1;
  flags::gameflagset("potg_br_initialized");
}

function updateplayerrecording() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"spawned_player");
    println("<dev string:x6f>" + self.name + "<dev string:x7c>" + gettime() + "<dev string:x8f>" + getentitypotgdata(self).recordingenabledcount);
    startrecording();
    self waittill(#"death");
    println("<dev string:x6f>" + self.name + "<dev string:xa7>" + gettime() + "<dev string:x64>" + self.fauxdead + "<dev string:x8f>" + getentitypotgdata(self).recordingenabledcount);

    if(!self.fauxdead) {
      self waittill(#"death_delay_finished");
    }

    println("<dev string:x6f>" + self.name + "<dev string:xb1>" + getentitypotgdata(self).recordingenabledcount);

    if(!isrecordingenabled()) {
      println("<dev string:x6f>" + self.name + "<dev string:xdb>");

      for(i = 0; i < self.var_d38aff41cbc29824.size; i++) {
        println("<dev string:xfe>" + self.var_d38aff41cbc29824[i]);
      }
    }

    stoprecording();
  }
}

function onplayerdisconnect(player) {
  deregisterpotgentity(player);
  var_7ae7ed4a25e5e8a6 = getcurpotgscene();

  if(var_7ae7ed4a25e5e8a6.primaryentity == player) {
    function_dd906a20866297a9();
    logstring("^5[POTG] RESETTING POTG DUE TO PLAYER DISCONNECT");
  }
}

function function_dd906a20866297a9() {
  level.potgglobals.curpotgscene = undefined;
  level.potgglobals.var_4a42bed215732bce = 0;
}

function onroundended(winner) {
  if(!level.potgenabled) {
    return;
  }

  potg_events::onroundended(winner);
  waitframe();
  thread finalizepotgsystem();
}

function shouldskippotg() {
  currscene = getcurpotgscene();

  if(!level.potgglobals.systemfinalized) {
    return !level.potgenabled;
  }

  if(isDefined(currscene) && isDefined(currscene.primaryentity)) {
    return (currscene.score < getminimumscorerequired());
  }

  if(!isDefined(currscene)) {
    logstring("^5[POTG] END MATCH FLOW -- Skipping POTG because current POTG Scene is undefined ");
  } else if(!isDefined(currscene.primaryentity)) {
    logstring("^5[POTG] END MATCH FLOW -- Skipping POTG because current POTG Scene's primary entity is undefined ");
  }

  return 1;
}

function finalizepotgsystem() {
  level notify(#"hash_2c7fd1cd5bb4ecd0");
  finalizeallrecordings();
  waittillframeend();
  level.potgglobals.systemfinalized = 1;

  if(shouldskippotg()) {
    level flags::gameflagset("potg_finalized");
    return;
  }

  potgscene = getcurpotgscene();

  if(isDefined(potgscene)) {
    finalizescene(potgscene);
  }

  level flags::gameflagset("potg_finalized");
}

function issystemfinalized() {
  return istrue(level.potgglobals.systemfinalized);
}

function function_754f8cbf0dd72c21() {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return level.gametypebundle.finalkillcamtype;
  }

  return getmatchrulesdata("commonOption", "killcamType");
}

function registerpotgentity(entity) {
  if(!level.potgenabled) {
    return;
  }

  globals = level.potgglobals;
  assert(isDefined(entity) && !isDefined(globals.entities[entity.potgid ?? getentityid(entity)]));
  newstruct = {
    #var_48122f38d549fb4b: [], #var_192e5329efb5972c: 0, #nexteventid: 0, #lastrecordingstarttime: -1, #recordingenabledcount: 0, #events: [], #entity: entity
  };
  globals.entities[entity.potgid ?? getentityid(entity)] = newstruct;
  function_e8b8c5ac26c646b3(entity, "REGISTERED");
}

function deregisterpotgentity(entity) {
  if(!level.potgenabled) {
    return;
  }

  level.potgglobals.entities[entity.potgid ?? getentityid(entity)] = undefined;
  entity notify(#"hash_34f1ace26713b3b2");
  function_e8b8c5ac26c646b3(entity, "DEREGISTERED");
}

function getentitypotgdata(entity) {
  return level.potgglobals.entities[entity.potgid ?? getentityid(entity)];
}

function getentityid(entity) {
  return entity.potgid ?? function_79f9bd2ff8b12eda(entity);
}

function private function_79f9bd2ff8b12eda(entity) {
  entity.potgid = entity getentitynumber();
  return entity.potgid;
}

function startrecording() {
  if(!level.potgenabled) {
    return;
  }

  if(issystemfinalized()) {
    return;
  }

  entdata = getentitypotgdata(self);
  assert(isDefined(entdata));
  assert(!issystemfinalized(), "<dev string:x10d>");

  if(entdata.recordingenabledcount == 0) {
    onrecordingstarted(entdata);
  }

  entdata.recordingenabledcount++;
  function_14b11fe54592d39c(self, "START");
}

function onrecordingstarted(entdata) {
  entdata.lastrecordingstarttime = gettime();
}

function stoprecording() {
  if(!level.potgenabled) {
    return;
  }

  if(issystemfinalized()) {
    return;
  }

  entdata = getentitypotgdata(self);
  assert(isDefined(entdata));
  assert(entdata.recordingenabledcount > 0, "<dev string:x14e>");
  entdata.recordingenabledcount--;

  if(entdata.recordingenabledcount == 0) {
    onrecordingstopped(entdata);
  }

  function_14b11fe54592d39c(self, "STOP");
}

function forcestoprecording(entdata) {
  entdata.recordingenabledcount = 0;
  entdata.entity onrecordingstopped(entdata);
  function_14b11fe54592d39c(entdata.entity, "FORCE-STOP");
}

function onrecordingstopped(entdata) {
  potg_events::onpotgrecordingstopped();
  entdata.entity notify(#"potg_stop_recording");
  removeallevents(entdata);
}

function isrecordingenabled(entdata) {
  if(!level.potgenabled) {
    return false;
  }

  if(issystemfinalized()) {
    return false;
  }

  if(!isDefined(entdata)) {
    entdata = getentitypotgdata(self);
  }

  assert(isDefined(entdata));
  return entdata.recordingenabledcount > 0;
}

function finalizeallrecordings() {
  globals = level.potgglobals;

  foreach(entdata in globals.entities) {
    if(!isDefined(entdata.entity)) {
      continue;
    }

    if(isPlayer(entdata.entity)) {
      var_a8c36f66c485273b = function_b489dd728d45043e(entdata.var_48122f38d549fb4b);
      entdata.entity dlog_recordplayerevent("dlog_event_mp_potg_personal_best", ["personal_best_potg_events", var_a8c36f66c485273b, "personal_potg_score", entdata.var_192e5329efb5972c]);
    }

    forcestoprecording(entdata);
  }

  function_888d91c84eda8969();
}

function processevent(eventref, starttime, endtime, psoffsettime, scoreoverride, scoremultiplier, eventinfo, objweapon, smeansofdeath) {
  if(!level.potgenabled) {
    return;
  }

  if(!isDefined(self)) {
    return;
  }

  if(isbot(self)) {
    return;
  }

  if(eventref == #"kill") {
    function_3e9ba993b6fac381("<dev string:x1b2>", "<dev string:x1b8>", "<dev string:x1bb>" + "<dev string:x1d8>" + endtime + "<dev string:x1e0>" + objweapon.basename, undefined);
  }

  function_3e9ba993b6fac381("<dev string:x1b2>", "<dev string:x1b8>", "<dev string:x1ed>" + "<dev string:x1fa>" + eventref + "<dev string:x206>" + endtime + "<dev string:x1e0>" + (isDefined(objweapon) ? objweapon.basename : "<dev string:x211>"), undefined);

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    if(!isxhash(eventref)) {
      eventref = getxhash(eventref);
    }

    if(!eventtable_isevent(eventref)) {
      return;
    }
  } else {
    assert(isDefined(level.potgglobals.eventtable[eventref]), "<dev string:x21b>" + eventref);
  }

  if(!isDefined(starttime)) {
    starttime = gettime();
  }

  if(!isDefined(endtime)) {
    endtime = starttime;
  }

  assert(endtime >= starttime);
  assert(starttime <= gettime());
  assert(endtime <= gettime());
  entdata = getentitypotgdata(self);
  assert(isDefined(entdata));

  if(!isrecordingenabled(entdata)) {
    return;
  }

  newevent = spawnStruct();
  player = self;
  score = undefined;

  if(isDefined(scoreoverride)) {
    score = scoreoverride;
  } else {
    score = eventtable_getscore(eventref, player);
  }

  if(isDefined(scoremultiplier)) {
    score *= scoremultiplier;
  }

  if(isDefined(level.gamemodebundle.var_296d43831b436c4c) && level.gamemodebundle.var_296d43831b436c4c != 1 && eventref == #"kill") {
    equipmentref = equipment_mp::getequipmentreffromweapon(objweapon);

    if(isDefined(equipmentref)) {
      islethal = equipment_mp::isequipmentlethal(equipmentref);
      istactical = equipment_mp::isequipmenttactical(equipmentref);

      if(islethal || istactical) {
        score *= level.gamemodebundle.var_296d43831b436c4c;
      }
    }
  }

  playerhealthratio = int(clamp(player.health / player.maxhealth * 127, 0, 127));
  newevent.eventref = eventref;
  newevent.starttime = starttime;
  newevent.endtime = endtime;
  newevent.score = score;
  newevent.psoffsettime = psoffsettime;
  newevent.playerhealthratio = playerhealthratio;
  newevent.ismultikill = istrue(eventinfo.ismultikill);
  newevent.var_2627d300cc19e67e = function_2627d300cc19e67e(eventref);
  newevent.smeansofdeath = smeansofdeath;
  newevent.var_5df854f1f75793cf = game["potg"].var_ee79af9acc5f435f[eventref];
  newevent.attackerorigin = player.origin;

  if(isDefined(objweapon)) {
    newevent.objweapon = objweapon;
  }

  if(isDefined(eventinfo)) {
    newevent.var_9f71c6384859861d = istrue(eventinfo.var_9f71c6384859861d);

    if(isDefined(eventinfo.killcamentindex)) {
      newevent.killcamentindex = eventinfo.killcamentindex;
      newevent.killcamentstarttime = eventinfo.killcamentstarttime;
      newevent.killcamentstickstolookatent = eventinfo.killcamentstickstolookatent;
      newevent.killcamlookatentityindex = eventinfo.killcamlookatentityindex;

      if(!newevent.var_5df854f1f75793cf) {
        newevent.starttime = eventinfo.killcamentstarttime;
      }
    }
  }

  eventid = entdata.nexteventid;
  entdata.events[eventid] = newevent;
  entdata.nexteventid++;
  removeoldevents(entdata);
  verifymultikills(entdata);

  function_a6db4721e3a8cb3d(eventref);

  function_4eebea166979d05f(self, eventref, score, starttime, endtime);

  if(!eventtable_isaddonevent(eventref)) {
    thread waitandnominatepotg(entdata);
  }
}

function verifymultikills(entdata) {
  var_e89baebcebae2576 = [];

  foreach(eventid, event in entdata.events) {
    if(event.ismultikill) {
      if(!function_ef56bdd7cea9f0bd(event, entdata)) {
        var_e89baebcebae2576[var_e89baebcebae2576.size] = eventid;
      }
    }
  }

  foreach(var_f312dd1c7a4c603a in var_e89baebcebae2576) {
    entdata.events[var_f312dd1c7a4c603a] = undefined;
  }
}

function function_ef56bdd7cea9f0bd(multikillevent, entdata) {
  var_71b3def4493e577d = 0;

  switch (multikillevent.eventref) {
    case #"double":
      var_71b3def4493e577d = 2;
      break;
    case #"triple":
      var_71b3def4493e577d = 3;
      break;
    case #"four":
      var_71b3def4493e577d = 4;
      break;
    case #"five":
      var_71b3def4493e577d = 5;
      break;
    case #"six":
      var_71b3def4493e577d = 6;
      break;
    case #"seven":
      var_71b3def4493e577d = 7;
      break;
    case #"eight":
      var_71b3def4493e577d = 8;
      break;
    default:
      break;
  }

  var_5c3587a0244c7df0 = 0;

  foreach(event in entdata.events) {
    if(event.eventref == multikillevent.eventref) {
      break;
    }

    if(event.var_9f71c6384859861d) {
      var_5c3587a0244c7df0 += 1;
    }
  }

  return var_5c3587a0244c7df0 >= var_71b3def4493e577d;
}

function waitandnominatepotg(entdata) {
  entity = entdata.entity;
  entity endon(#"disconnect");
  entity endon(#"hash_34f1ace26713b3b2");
  entity notify(#"hash_3c8e39d8e1200cb5");
  entity endon(#"hash_3c8e39d8e1200cb5");
  waittillframeend();

  if(!isrecordingenabled(entdata)) {
    return;
  }

  totalscore = calculatepotgscore(entdata.events);

  if(totalscore > getminimumscorerequired() && (totalscore > getbestpotgscore() || totalscore > level.potgglobals.entities[entity.potgid ?? getentityid(entity)].var_192e5329efb5972c)) {
    newscene = createscenefromnewevent(entdata, totalscore);

    if(isDefined(newscene)) {
      entity thread waitformorerecordingtimeforscene(newscene);
    }

    return;
  }

  function_ae6d8e82bd7a79ce(entity, totalscore, entdata.events.size);
}

function removeoldevents(entdata) {
  oldesttime = getcurwindowstarttime();

  foreach(eventkey, eventdata in entdata.events) {
    if(eventdata.starttime < oldesttime) {
      entdata.events[eventkey] = undefined;
    }
  }
}

function removeallevents(entdata) {
  entdata.events = [];
}

function createscenefromnewevent(entdata, totalscore) {
  scene = spawnStruct();
  scene.primaryentity = entdata.entity;
  scene.events = entdata.events;
  scene.score = totalscore;
  scene.sceneid = level.potgglobals.nextsceneid;
  level.potgglobals.nextsceneid++;
  assert(entdata.events.size > 0);
  scene.actionstarttime = undefined;
  scene.actionendtime = undefined;
  scene.playerhealthratio = undefined;
  scene.var_df0519c0d8a13bbb = 0;
  scene.var_f12d8ea92054e01e = 0;
  scene.objweapon = undefined;
  function_396fd56d2837f07b(entdata.events, scene);

  if(scene.actionendtime < scene.actionstarttime) {
    return;
  }

  assert(isDefined(entdata.lastrecordingstarttime));
  scene.recordingstarttime = entdata.lastrecordingstarttime;
  scene.playbackstarttime = undefined;
  scene.playbackendtime = undefined;
  return scene;
}

function function_396fd56d2837f07b(events, scene) {
  foreach(event in events) {
    if(!isDefined(scene.actionstarttime) || event.starttime < scene.actionstarttime) {
      scene.actionstarttime = event.starttime;
    }

    if(!isDefined(scene.actionendtime) || event.endtime > scene.actionendtime) {
      scene.actionendtime = event.endtime;
    }

    if(event.var_9f71c6384859861d && event.endtime >= scene.var_f12d8ea92054e01e) {
      function_abc612f6b1659fd3(event, scene);
    }

    if(isDefined(event.playerhealthratio)) {
      if(scene.playerhealthratio != event.playerhealthratio) {
        scene.playerhealthratio = event.playerhealthratio;
      }
    } else {
      scene.playerhealthratio = 127;
    }

    if(isDefined(event.objweapon)) {
      if(scene.objweapon != event.objweapon) {
        scene.objweapon = event.objweapon;
      }
    }
  }
}

function function_6150b67a9fc857c3(events, scene) {
  foreach(event in events) {
    if(event.var_2627d300cc19e67e) {
      function_abc612f6b1659fd3(event, scene);
    }
  }
}

function function_471631964d9ac318(events, scene) {
  foreach(event in events) {
    if(event.var_5df854f1f75793cf) {
      scene.var_df0519c0d8a13bbb = event.starttime;
      scene.var_f12d8ea92054e01e = event.endtime;
      scene.actionendtime = event.endtime;
      scene.smeansofdeath = event.smeansofdeath;

      if(event.killcamentstarttime <= scene.playbackstarttime) {
        scene.var_5df854f1f75793cf = event.var_5df854f1f75793cf;
        scene.killcamentstarttime = scene.playbackstarttime;
      } else {
        scene.var_5df854f1f75793cf = undefined;
        scene.killcamentstarttime = event.killcamentstarttime;
      }

      scene.killcamentindex = event.killcamentindex;
      scene.killcamentstickstolookatent = event.killcamentstickstolookatent;
      scene.killcamlookatentityindex = event.killcamlookatentityindex;
    }
  }
}

function function_abc612f6b1659fd3(event, scene) {
  scene.var_df0519c0d8a13bbb = event.starttime;
  scene.var_f12d8ea92054e01e = event.endtime;
  scene.actionendtime = event.endtime;
  scene.smeansofdeath = event.smeansofdeath;

  if(isDefined(event.killcamentindex)) {
    scene.killcamentindex = event.killcamentindex;
    scene.killcamentstarttime = event.killcamentstarttime;
    scene.killcamentstickstolookatent = event.killcamentstickstolookatent;
    scene.killcamlookatentityindex = event.killcamlookatentityindex;
    return;
  }

  scene.killcamentindex = undefined;
  scene.killcamentstarttime = undefined;
  scene.killcamentstickstolookatent = undefined;
  scene.killcamlookatentityindex = undefined;
}

function doesscenehaveenoughtotalrecordingtime(scene) {
  return getmaxsceneduration(scene) >= getwholescenedurationmin();
}

function doesscenehaveenoughbufferrecordingtime(scene) {
  assert(isDefined(scene.playbackstarttime));
  assert(isDefined(scene.playbackendtime));
  var_af28c091cc4d26df = scene.actionstarttime - scene.playbackstarttime >= function_bafc3c79c3176080();
  var_38df27a73192b244 = scene.playbackendtime - scene.actionendtime >= function_bafc3c79c3176080();
  return var_af28c091cc4d26df && var_38df27a73192b244;
}

function getmaxsceneduration(scene) {
  assert(isDefined(scene.recordingstarttime));
  assert(isDefined(scene.playbackendtime));
  return scene.playbackendtime - scene.recordingstarttime;
}

function waitformorerecordingtimeforscene(scene) {
  self endon(#"disconnect");
  self endon(#"hash_34f1ace26713b3b2");
  level endon(#"game_ended");
  actionendtime = scene.actionstarttime + getactionscenedurationmax();
  scene.lastspawntime = self.lastspawntime;
  function_fe55157f3ef56c71(scene, "Waiting... (" + actionendtime - gettime() + "ms)");
  result = "no_wait";

  if(actionendtime > gettime()) {
    thread watchpendingscenetimeout(actionendtime);
    result = utility::waittill_any_return_no_endon_death("potg_pending_scene_timeout", "potg_stop_recording");
    self notify(#"hash_e8344174e879a585");
  }

  function_fe55157f3ef56c71(scene, "Done (" + result + ")");
  function_396fd56d2837f07b(scene.events, scene);
  function_6150b67a9fc857c3(scene.events, scene);
  calcsceneplaybacktimes(scene);
  function_471631964d9ac318(scene.events, scene);
  scene.lastplayerdeathtime = self.deathtime;
  function_4ddfc83650ff4338(scene);

  if(!doesscenehaveenoughtotalrecordingtime(scene)) {
    function_948be00de9108e99(scene.primaryentity, scene, "Not enough recording time");
    return;
  }

  if(!doesscenehaveenoughbufferrecordingtime(scene)) {
    function_948be00de9108e99(scene.primaryentity, scene, "Not enough buffer time");
    return;
  }

  entityid = scene.primaryentity.potgid ?? getentityid(scene.primaryentity);

  if(scene.score > level.potgglobals.entities[entityid].var_192e5329efb5972c) {
    level.potgglobals.entities[entityid].var_192e5329efb5972c = scene.score;
    level.potgglobals.entities[entityid].var_48122f38d549fb4b = scene.events;
  }

  if(scene.score > getminimumscorerequired() && scene.score > getbestpotgscore()) {
    setcurpotgscene(scene);
    return;
  }

  function_948be00de9108e99(scene.primaryentity, scene, "Worse than current POTG (Delayed)");
}

function function_4ddfc83650ff4338(scene) {
  if(!isDefined(scene.lastplayerdeathtime) || scene.var_5df854f1f75793cf) {
    return;
  }

  if(scene.lastplayerdeathtime <= scene.playbackendtime && scene.lastplayerdeathtime >= scene.playbackstarttime) {
    var_ac17a9f4bdfa0209 = level.gametypebundle.var_342f3331bbeb5c9b ?? 1;
    scene.score *= var_ac17a9f4bdfa0209;
    scene.var_19cf2377656a41fa = 1;
  }
}

function watchpendingscenetimeout(endtime) {
  self endon(#"hash_e8344174e879a585");
  timetowait = endtime - gettime();
  wait timetowait * 0.001;
  self notify(#"potg_pending_scene_timeout");
}

function calculatepotgscore(events) {
  killcount = 0;
  scoretotal = 0;

  foreach(eventdata in events) {
    scoretotal += eventdata.score;

    if(eventdata.eventref == "kill" || eventdata.eventref == #"kill") {
      killcount++;
    }
  }

  if(killcount > 2) {
    score = eventtable_getscore("triple_kill");
    scoretotal += score;
  }

  return scoretotal;
}

function setcurpotgscene(scene) {
  assert(doesscenehaveenoughtotalrecordingtime(scene));

  if(!isDefined(level.potgglobals.curpotgscene)) {
    if(!isDefined(level.potgglobals.var_4a42bed215732bce) || scene.score > level.potgglobals.var_4a42bed215732bce) {
      level.potgglobals.var_4a42bed215732bce = scene.score;
    }
  }

  thread requestarchive(scene);
}

function getcurpotgscene() {
  if(!level.potgenabled) {
    logstring("^5[POTG] END MATCH FLOW -- Cannot get current POTG scene because POTG is disabled on the level");
    return;
  }

  return level.potgglobals.curpotgscene;
}

function getbestpotgscore() {
  if(!level.potgenabled) {
    return -1;
  }

  globals = level.potgglobals;

  if(!isDefined(globals.curpotgscene)) {
    if(!isDefined(globals.var_4a42bed215732bce)) {
      return -1;
    }

    return globals.var_4a42bed215732bce;
  }

  return globals.curpotgscene.score;
}

function getcurwindowstarttime() {
  return gettime() - getactionscenedurationmax();
}

function function_4758d0aee5ea85d0() {
  if(self.connectedpostgame) {
    return true;
  }

  if(!isDefined(self.timeplayed) || self.timeplayed["total"] < 1 || self.pers["participation"] < 1) {
    return true;
  }

  if(!self.pers["hasDoneAnyCombat"]) {
    return true;
  }

  return !isDefined(level.placement);
}

function eventtable_getscore(eventref, player) {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    if(!isxhash(eventref)) {
      eventref = getxhash(eventref);
    }

    if(!isDefined(level.scoreinfo[eventref])) {
      return 0;
    }

    basescore = level.scoreinfo[eventref][#"potgscore"];
    scoremodifier = function_f4d4793a74e2c59(eventref, player);
    return (basescore * scoremodifier);
  }

  return level.potgglobals.eventtable[eventref]["score"];
}

function function_2627d300cc19e67e(eventref) {
  if(!isDefined(level.scoreinfo[eventref])) {
    return false;
  }

  return istrue(level.scoreinfo[eventref][#"hash_ddc6a1b45a3259d9"]);
}

function function_f4d4793a74e2c59(eventref, player) {
  scoremodifier = 1;
  scoremodifier *= function_6a1588cbcf0543ae(eventref);
  scoremodifier *= function_372fdd3fa94fe7ef(player);
  scoremodifier *= function_a442325ca9a7a69(player);
  return scoremodifier;
}

function function_6a1588cbcf0543ae(eventref) {
  if(!game_utility_mp::isroundbased() || level.currentround == 1) {
    return 1;
  }

  if(!isDefined(level.gametypebundle.var_d3b41dd4ad3d596a)) {
    return 1;
  }

  if(!isDefined(game["potg"].catalystevents[level.currentround - 1])) {
    return 1;
  }

  if(!isDefined(eventref)) {
    return 1;
  }

  prevevent = game["potg"].catalystevents[level.currentround - 1];
  var_116a123abf103d99 = prevevent == eventref;

  if(var_116a123abf103d99) {
    return level.gametypebundle.var_d3b41dd4ad3d596a;
  }

  return 1;
}

function function_372fdd3fa94fe7ef(player) {
  if(!game_utility_mp::isroundbased() || level.currentround == 1) {
    return 1;
  }

  if(!isDefined(level.gametypebundle.var_4cc42d1a3023e18f)) {
    return 1;
  }

  if(!isDefined(player)) {
    return 1;
  }

  if(player.var_4d0b7799aa2e868b) {
    return level.gametypebundle.var_4cc42d1a3023e18f;
  }

  return 1;
}

function function_a442325ca9a7a69(player) {
  if(!isDefined(level.gametypebundle.var_52f5fc301487c282) || level.gametypebundle.var_52f5fc301487c282.size == 0) {
    return 1;
  }

  if(!isPlayer(player)) {
    return 1;
  }

  var_3d6cc86c3a810fd7 = player getplayerdata(level.var_6f9b00680ed002d8, "roundsSinceLastPOTG");
  var_6f4a3c0baa6503dc = game["potg"].var_c6661476672b530d;

  if(var_3d6cc86c3a810fd7 < var_6f4a3c0baa6503dc[0].roundssincelastpotg) {
    return 1;
  }

  for(i = var_6f4a3c0baa6503dc.size - 1; i >= 0; i--) {
    if(var_3d6cc86c3a810fd7 >= var_6f4a3c0baa6503dc[i].roundssincelastpotg) {
      return var_6f4a3c0baa6503dc[i].modifier;
    }
  }

  return 1;
}

function function_af8afd2fd11b3b25() {
  var_263cc2dcec41e2e8 = game["potg"].recipients[level.currentround];
  var_44c6d1ffb152c319 = level.potgglobals.entities[var_263cc2dcec41e2e8].entity;
  var_44c6d1ffb152c319 setplayerdata(level.var_6f9b00680ed002d8, "roundsSinceLastPOTG", 0);

  foreach(player in level.players) {
    if(!isPlayer(player)) {
      continue;
    }

    if(player == var_44c6d1ffb152c319) {
      continue;
    }

    roundssincelastpotg = player getplayerdata(level.var_6f9b00680ed002d8, "roundsSinceLastPOTG");
    player setplayerdata(level.var_6f9b00680ed002d8, "roundsSinceLastPOTG", roundssincelastpotg + 1);
  }
}

function function_e242cf869d6baaa4(var_ff3161a1b8c58664, var_4ab7088ed158eab1) {
  return var_ff3161a1b8c58664.modifier < var_4ab7088ed158eab1.modifier;
}

function eventtable_isaddonevent(eventref) {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return 0;
  }

  return istrue(level.potgglobals.eventtable[eventref]["addOn"]);
}

function eventtable_isevent(eventref) {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    if(!isxhash(eventref)) {
      eventref = getxhash(eventref);
    }

    potgscore = level.scoreinfo[eventref][#"potgscore"];

    if(!isDefined(potgscore)) {
      return 0;
    }

    return (potgscore > 0);
  }

  return isDefined(level.potgglobals.eventtable[eventref]);
}

function function_29e13e23551bccd() {
  level endon(#"game_ended");
  level flags::gameflagwait("prematch_done");
  currround = level.currentround;
  prevround = currround - 1;
  cooldownrounds = level.gametypebundle.var_891e42f30fdc94ac;

  for(round = 1; round < currround; round++) {
    var_263cc2dcec41e2e8 = game["potg"].recipients[round];
    var_44c6d1ffb152c319 = level.potgglobals.entities[var_263cc2dcec41e2e8].entity;

    if(!isDefined(var_44c6d1ffb152c319)) {
      continue;
    }

    var_3d6cc86c3a810fd7 = prevround - round;

    if(var_3d6cc86c3a810fd7 >= cooldownrounds) {
      var_44c6d1ffb152c319.var_4d0b7799aa2e868b = 0;
      continue;
    }

    var_44c6d1ffb152c319.var_4d0b7799aa2e868b = 1;
  }
}

function finalizescene(scene) {
  assert(issystemfinalized() || getdvarint(@ "hash_a8d6f0b654204b81"));
  scene.finalized = 1;

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    game["potg"].recipients[level.currentround] = scene.primaryentity.potgid ?? getentityid(scene.primaryentity);
    game["potg"].catalystevents[level.currentround] = utility::array_get_first_item(scene.events).eventref;
    level function_af8afd2fd11b3b25();
  }

  calcscenepsoffset(scene);
  resetscorefeedcontrolomnvar();
  function_df9a8e746f1ad8c4(scene);
}

function resetscorefeedcontrolomnvar() {
  foreach(player in level.players) {
    player setclientomnvar("ui_potg_score_event_control", -1);
    player setclientomnvar("ui_score_event_list_0", -1);
    player setclientomnvar("ui_score_event_list_1", -1);
    player setclientomnvar("ui_score_event_list_2", -1);
    player setclientomnvar("ui_score_event_list_3", -1);
    player setclientomnvar("ui_score_event_list_4", -1);
  }
}

function calcsceneplaybacktimes(scene) {
  idealstarttime = scene.actionstarttime - function_e00ccbdcccb98ad2();
  idealendtime = scene.actionendtime + function_66c368e2a3500fb5();

  if(idealstarttime < scene.lastspawntime && scene.lastspawntime < scene.actionendtime) {
    scene.playbackstarttime = scene.lastspawntime;
    logstring("^5[POTG] CLAMPING IDEAL START TIME ( " + idealstarttime + "ms ) to last spawn time ( " + scene.lastspawntime + "ms ) -- Scene #" + scene.sceneid);
  } else {
    scene.playbackstarttime = idealstarttime;
  }

  scene.playbackendtime = idealendtime;
}

function calcscenepsoffset(scene) {
  psoffsettimes = [];

  foreach(event in scene.events) {
    if(isDefined(event.psoffsettime) && !isDefined(psoffsettimes[event.endtime])) {
      psoffsettimes[event.endtime] = event.psoffsettime;
    }
  }

  if(psoffsettimes.size <= 0) {
    scene.psoffsettime = 0;
    return;
  }

  var_bd9b077c40d007d2 = 0;

  foreach(time in psoffsettimes) {
    var_bd9b077c40d007d2 += time;
  }

  var_dd0ea8288be58e20 = var_bd9b077c40d007d2 / psoffsettimes.size;
  scene.psoffsettime = int(var_dd0ea8288be58e20);
}

function getfinalpotginfo() {
  assert(level.potgenabled, "<dev string:x234>");
  assert(issystemfinalized() || getdvarint(@ "hash_a8d6f0b654204b81"));
  potgscene = getcurpotgscene();

  if(!isDefined(potgscene)) {
    return;
  }

  info = spawnStruct();
  info.potgscene = potgscene;
  info.starttime = potgscene.playbackstarttime;
  info.endtime = potgscene.playbackendtime;
  info.spectateentity = potgscene.primaryentity;
  info.psoffsettime = potgscene.psoffsettime ?? 0;
  info.var_df0519c0d8a13bbb = potgscene.var_df0519c0d8a13bbb;
  info.var_f12d8ea92054e01e = potgscene.var_f12d8ea92054e01e;
  info.killcamentstarttime = potgscene.killcamentstarttime;
  info.killcamentindex = potgscene.killcamentindex;
  info.killcamentstickstolookatent = potgscene.killcamentstickstolookatent;
  info.killcamlookatentityindex = potgscene.killcamlookatentityindex;
  info.objweapon = potgscene.objweapon;
  info.smeansofdeath = potgscene.smeansofdeath;
  info.var_5df854f1f75793cf = potgscene.var_5df854f1f75793cf;
  killtimes = [];
  var_901cd0b4a47d0da8 = 0;

  foreach(event in potgscene.events) {
    if(event.eventref == #"kill") {
      killtimes[killtimes.size] = event.endtime;

      function_3e9ba993b6fac381("<dev string:x262>", "<dev string:x1b8>", "<dev string:x26c>" + "<dev string:x277>" + event.endtime + "<dev string:x1e0>" + (isDefined(event.objweapon) ? event.objweapon.basename : "<dev string:x211>") + "<dev string:x282>" + isDefined(info.firstweapon), undefined);

      if(!var_901cd0b4a47d0da8) {
        info.var_691e7e9e310bf4c9 = event.attackerorigin;
        var_901cd0b4a47d0da8 = 1;
      }

      if(!isDefined(info.firstweapon) && isDefined(event.objweapon)) {
        info.firstweapon = function_296c5de29e610d83(info.spectateentity, event.objweapon);
        info.scene_node = function_aadca4cf85492afd(getweapontype(info.firstweapon));

        function_3e9ba993b6fac381("<dev string:x262>", "<dev string:x1b8>", "<dev string:x29b>" + "<dev string:x2c0>" + (isDefined(event.objweapon) ? event.objweapon.basename : "<dev string:x211>") + "<dev string:x2cf>" + (isDefined(info.firstweapon) ? info.firstweapon.basename : "<dev string:x211>"), undefined);
      }
    }
  }

  info.killtimes = killtimes;

  if(!isDefined(info.firstweapon) && isDefined(potgscene.objweapon)) {
    info.firstweapon = function_296c5de29e610d83(info.spectateentity, potgscene.objweapon);
    info.scene_node = function_aadca4cf85492afd(getweapontype(info.firstweapon));

    function_3e9ba993b6fac381("<dev string:x262>", "<dev string:x2de>", "<dev string:x2e1>" + "<dev string:x337>" + (isDefined(potgscene.objweapon) ? potgscene.objweapon.basename : "<dev string:x211>") + "<dev string:x2cf>" + (isDefined(info.firstweapon) ? info.firstweapon.basename : "<dev string:x211>"), undefined);
  }

  if(!isDefined(info.firstweapon)) {
    function_3e9ba993b6fac381("<dev string:x262>", "<dev string:x346>", "<dev string:x349>" + "<dev string:x380>" + (isDefined(info.spectateentity) ? info.spectateentity.name : "<dev string:x211>") + "<dev string:x39e>" + isDefined(potgscene.objweapon), undefined);
  }

  function_3e9ba993b6fac381("<dev string:x262>", "<dev string:x1b8>", "<dev string:x3bc>" + "<dev string:x3d6>" + (isDefined(info.spectateentity) ? info.spectateentity.name : "<dev string:x211>") + "<dev string:x3e8>" + (isDefined(info.firstweapon) ? info.firstweapon.basename : "<dev string:x211>") + "<dev string:x3fa>" + (isDefined(info.objweapon) ? info.objweapon.basename : "<dev string:x211>") + "<dev string:x40c>" + killtimes.size, undefined);

  if(isDefined(info.spectateentity)) {
    function_b9862652ed6904ce(info.spectateentity, info.starttime, info.endtime);
  }

  return info;
}

function function_296c5de29e610d83(var_a637d39c187d8f0b, weaponobj) {
  weapongroup = weapon::function_820c0dca2415bd8(weaponobj);

  if(!weapon::iscacprimaryorsecondary(weaponobj, weapongroup) || weapon::function_ea250bfa8e4c904b(weaponobj, weapongroup)) {
    primaryweapon = var_a637d39c187d8f0b.primaryweaponobj;

    if(isDefined(primaryweapon)) {
      function_3e9ba993b6fac381("<dev string:x41e>", "<dev string:x2de>", "<dev string:x428>" + "<dev string:x46e>" + (isDefined(weaponobj) ? weaponobj.basename : "<dev string:x211>") + "<dev string:x47d>" + primaryweapon.basename, undefined);

      return primaryweapon;
    } else {
      function_3e9ba993b6fac381("<dev string:x41e>", "<dev string:x2de>", "<dev string:x48c>" + "<dev string:x4c1>" + (isDefined(weaponobj) ? weaponobj.basename : "<dev string:x211>") + "<dev string:x4d3>" + (isDefined(var_a637d39c187d8f0b.classstruct.loadoutprimary) ? var_a637d39c187d8f0b.classstruct.loadoutprimary.basename : "<dev string:x211>"), undefined);

      return var_a637d39c187d8f0b.classstruct.loadoutprimary;
    }
  }

  function_3e9ba993b6fac381("<dev string:x41e>", "<dev string:x1b8>", "<dev string:x4e5>" + "<dev string:x4f5>" + (isDefined(weaponobj) ? weaponobj.basename : "<dev string:x211>"), undefined);

  return weaponobj;
}

function getweapontype(weaponobj) {
  weapongroup = weapon::function_820c0dca2415bd8(weaponobj);

  if(weapon::iscacmeleeweapon(weaponobj, weapongroup)) {
    return "knife";
  } else if(weapon::iscacsecondaryweapongroup(weapongroup, weaponobj)) {
    return "pistol";
  }

  class = weaponclass(weaponobj);

  if(isDefined(class)) {
    switch (class) {
      case #"hash_8cdaf2e4ecfe5b51":
        return "ar";
      case #"hash_fa24dff6bd60a12d":
        return "lmg";
      case #"hash_900cb96c552c5e8e":
        return "smg";
      case #"hash_690c0d6a821b42e":
        return "shotgun";
      case #"hash_6191aaef9f922f96":
        return "sniper";
      default:

        function_3e9ba993b6fac381("<dev string:x502>", "<dev string:x2de>", "<dev string:x50d>" + "<dev string:x4f5>" + (isDefined(weaponobj) ? weaponobj.basename : "<dev string:x211>") + "<dev string:x53e>" + class, undefined);

        return;
    }
  }

  function_3e9ba993b6fac381("<dev string:x502>", "<dev string:x2de>", "<dev string:x54b>" + "<dev string:x4f5>" + (isDefined(weaponobj) ? weaponobj.basename : "<dev string:x211>"), undefined);
}

function function_860e1cd14d89a6da(potginfo, var_ab468eb700fb827a = undefined) {
  if(!var_ab468eb700fb827a && isDefined(potginfo.firstweapon)) {
    return potginfo.firstweapon;
  }

  if(isDefined(potginfo.spectateentity)) {
    return potginfo.spectateentity.currentweapon;
  }

  return gamelogic_mp::gethostplayer(1).currentweapon;
}

function function_a11140419dec8bfc(potginfo, duration) {
  if(isDefined(potginfo)) {
    var_691e7e9e310bf4c9 = potginfo.var_691e7e9e310bf4c9;

    foreach(player in level.players) {
      player thread streamhint::playerstreamhintlocation(var_691e7e9e310bf4c9, duration);
    }
  }
}

function function_99a290ec4fc479c(weapontype) {
  if(isDefined(weapontype)) {
    if(namespace_6c750c29e7368686::is_enabled()) {
      scene_struct_array = utility::getStructArray("scene_potg_loc_" + weapontype, "script_label");
      var_14e1ecbb20de0af4 = [];

      if(scene_struct_array.size > 0) {
        for(i = 0; i < scene_struct_array.size; i++) {
          struct = scene_struct_array[i];
          var_27e78f1799c9fd3e = "scene_potg_loc_" + weapontype;

          if(struct.script_label == var_27e78f1799c9fd3e && isDefined(struct.script_noteworthy) && getxhash(struct.script_noteworthy) == namespace_6c750c29e7368686::function_60f529ee14660726()) {
            var_14e1ecbb20de0af4[var_14e1ecbb20de0af4.size] = struct;
          }
        }
      }

      return var_14e1ecbb20de0af4;
    } else {
      scene_struct_array = utility::getStructArray("scene_potg_loc_" + weapontype, "script_noteworthy");
      return scene_struct_array;
    }

    return;
  }

  return;
}

function function_aadca4cf85492afd(weapontype) {
  if(isDefined(weapontype)) {
    scene_struct_array = function_99a290ec4fc479c(weapontype);

    if(scene_struct_array.size > 0) {
      randomindex = randomint(scene_struct_array.size);
      return scene_struct_array[randomindex];
    }
  }

  scene_struct_array = utility::getStructArray("bestplay_loc", "script_noteworthy");

  if(scene_struct_array.size > 0) {
    randomindex = randomint(scene_struct_array.size);
    return scene_struct_array[randomindex];
  }

  scene_node = utility::getStruct("match_end_cam", "targetname");

  if(isDefined(scene_node)) {
    return scene_node;
  }
}

function function_f3e3504d21033a7(weapontype) {
  if(isDefined(weapontype)) {
    scene_struct_array = function_99a290ec4fc479c(weapontype);

    if(scene_struct_array.size > 0) {
      return scene_struct_array.size;
    }
  }

  return 0;
}

function function_55bc1ddd313f9156(potginfo, weapontype = undefined, var_f14f4382f9da2832 = undefined) {
  if(isDefined(weapontype)) {
    scene_struct_array = function_99a290ec4fc479c(weapontype);

    if(scene_struct_array.size > 0) {
      if(var_f14f4382f9da2832 >= 0 && var_f14f4382f9da2832 < scene_struct_array.size) {
        return scene_struct_array[var_f14f4382f9da2832];
      } else {
        randomindex = randomint(scene_struct_array.size);
        return scene_struct_array[randomindex];
      }
    }
  }

  if(isDefined(potginfo)) {
    return potginfo.scene_node;
  }
}

function requestarchive(scene) {
  level endon(#"hash_2c7fd1cd5bb4ecd0");
  scene.primaryentity endon(#"disconnect");
  level notify(#"hash_9e3be118cd1f5ff6");
  level endon(#"hash_9e3be118cd1f5ff6");
  starttime = scene.playbackstarttime;
  endtime = scene.playbackendtime;
  archivetimems = getdvarint(@ "hash_a8bb6306d8624c5c") * 1000;
  assert(endtime > starttime);
  assert(endtime - starttime <= archivetimems, "<dev string:x581>");
  assert(gettime() - archivetimems <= starttime, "<dev string:x5d6>");
  var_5bccb81b78534c94 = starttime + archivetimems;
  var_cac26d6835064601 = var_5bccb81b78534c94 - gettime();
  assert(var_cac26d6835064601 >= 0);
  function_fbfa0c121ef06b30(var_cac26d6835064601 * 0.001);
  level utility::waittill_any_timeout(var_cac26d6835064601 * 0.001, "start_game_ended", "game_ended", "round_end");

  if(scene.score >= getbestpotgscore()) {
    if(level.potgglobals.archiveinprogress) {
      logstring("^5[POTG] CANNOT ARCHIVE SCENE #" + scene.sceneid + " WHILE ANOTHER SCENE IS IN THE PROCESS OF BEING ARCHIVED ----- timestamp: " + gettime());
      return;
    }

    thread archivecurrentgamestate(scene);
  }
}

function archivecurrentgamestate(scene) {
  level endon(#"game_ended");
  level.potgglobals.archiveinprogress = 1;
  logstring("^5[POTG] ARCHIVING IN PROGRESS... timestamp: " + gettime());
  savepotgdata();
  level waittill(#"hash_f5f843fcb7f5dbc", archiveresult);

  if(archiveresult) {
    logstring("^5[POTG] ARCHIVE RESULT: SUCCESSFUL. ----- timestamp: " + gettime());
    archivestarttimems = getpotgstarttime();
    potgduration = getpotgduration();
    archiveendtimems = archivestarttimems + potgduration;
    logstring("^5[POTG] ARCHIVE START TIME (ms): " + archivestarttimems);
    logstring("^5[POTG] ARCHIVE END TIME (ms): " + archiveendtimems);
    logstring("^5[POTG] POTG DURATION (ms): " + potgduration);
    level.potgglobals.curpotgscene = scene;
    function_7a991e71a1c7dae7(scene);

    function_3e9ba993b6fac381("<dev string:x62d>", "<dev string:x1b8>", "<dev string:x635>" + "<dev string:x661>" + (isDefined(scene.primaryentity) ? scene.primaryentity.name : "<dev string:x211>") + "<dev string:x672>" + scene.score + "<dev string:x683>" + archivestarttimems + "<dev string:x694>" + archiveendtimems, undefined);

    if(level.gamemodebundle.var_9d5788eccc5658fb) {
      if(isDefined(level.var_e5c1a60c8fcb0e03) && level.var_e5c1a60c8fcb0e03 != scene.primaryentity) {
        level.var_e5c1a60c8fcb0e03 thread hud_message::showsplash("callout_best_play_lost", undefined, level.var_e5c1a60c8fcb0e03);
      }

      level.var_e5c1a60c8fcb0e03 = scene.primaryentity;
      scene.primaryentity thread hud_message::showsplash("callout_best_play_earned", undefined, scene.primaryentity);
    }

    var_719c3dce472f847a = level.potgglobals.lastarchivetime;
    level.potgglobals.lastarchivetime = gettime();
    timesincelastarchive = -1;

    if(var_719c3dce472f847a > 0) {
      timesincelastarchive = level.potgglobals.lastarchivetime - var_719c3dce472f847a;

      if(timesincelastarchive < getrapidarchivewarningrate()) {
        logstring("^5[POTG] ARCHIVING TOO FREQUENTLY -- " + timesincelastarchive + "MS since last archive");
      }
    }

    function_c8fd14643a45cafa(scene, archivestarttimems, archiveendtimems, potgduration);
  } else {
    level.potgglobals.var_4a42bed215732bce = undefined;
    logstring("^5[POTG] ARCHIVE RESULT: FAILED... DISCARDING THIS SCENE AND REVERTING TO PREVIOUS BEST PLAY");

    function_3e9ba993b6fac381("<dev string:x62d>", "<dev string:x346>", "<dev string:x6a5>" + "<dev string:x661>" + (isDefined(scene.primaryentity) ? scene.primaryentity.name : "<dev string:x211>") + "<dev string:x672>" + scene.score, undefined);

    function_ca29ca2e12f1901f(scene);
  }

  level.potgglobals.archiveinprogress = 0;
}

function function_c8fd14643a45cafa(scene, archivestarttimems, archiveendtimems, potgduration) {
  var_a8c36f66c485273b = function_b489dd728d45043e(scene.events);
  var_16ce39a3fe33e26c = ["total_score", scene.score, "scene_start_time", scene.playbackstarttime, "scene_end_time", scene.playbackendtime, "archive_start_time", archivestarttimems, "archive_end_time", archiveendtimems, "initial_time_clamping", archivestarttimems - scene.playbackstarttime, "end_time_clamping", scene.playbackendtime - archiveendtimems];

  if(isPlayer(scene.primaryentity)) {
    scene.primaryentity dlog_recordplayerevent("dlog_event_mp_potg_archive_success", ["potg_score_events", var_a8c36f66c485273b, "potg_info", var_16ce39a3fe33e26c]);
  }
}

function function_b489dd728d45043e(events) {
  var_a8c36f66c485273b = [];
  idx = 0;

  foreach(event in events) {
    potg_score_event = [];
    potg_score_event[0] = "event_ref";
    potg_score_event[1] = event.eventref;
    potg_score_event[2] = "event_score";
    potg_score_event[3] = event.score;
    potg_score_event[4] = "start_time";
    potg_score_event[5] = event.starttime;
    potg_score_event[6] = "end_time";
    potg_score_event[7] = event.endtime;
    potg_score_event[8] = "highlight_event";
    potg_score_event[9] = event.var_2627d300cc19e67e;
    var_a8c36f66c485273b[idx] = potg_score_event;
    idx++;
  }

  return var_a8c36f66c485273b;
}

function function_ca29ca2e12f1901f(scene) {
  var_a8c36f66c485273b = function_b489dd728d45043e(scene.events);
  var_16ce39a3fe33e26c = ["total_score", scene.score, "scene_start_time", scene.playbackstarttime, "scene_end_time", scene.playbackendtime, "archive_start_time", -1, "archive_end_time", -1, "initial_time_clamping", -1, "end_time_clamping", -1];

  if(isPlayer(scene.primaryentity)) {
    scene.primaryentity dlog_recordplayerevent("dlog_event_mp_potg_archive_failure", ["potg_score_events", var_a8c36f66c485273b, "potg_info", var_16ce39a3fe33e26c]);
  }
}

function getrapidarchivewarningrate() {
  return getdvarint(@ "hash_a8bb6306d8624c5c") * 1000 - getwholescenedurationmax();
}

function function_b81e83c33eb842b0(starttimems, endtimems, var_74f7df8e07c18fdd, var_ba3b32fb2c49af54) {
  if(getdvarint(@ "potg_debug_print", 0) == 0) {
    return;
  }

  if(var_74f7df8e07c18fdd != starttimems) {
    logstring("^5[POTG] Clamping playback start time...");
    logstring("^5[POTG] Designated start time: " + starttimems);
    logstring("^5[POTG] Clamped start time: " + var_74f7df8e07c18fdd);
  }

  if(var_ba3b32fb2c49af54 != endtimems) {
    logstring("^5[POTG] Clamping playback end time...");
    logstring("^5[POTG] Designated end time: " + endtimems);
    logstring("^5[POTG] Clamped end time: " + var_ba3b32fb2c49af54);
  }
}

function datalog_getlogversion() {
  if(getdvarint(@ "scr_playtest_qa", 0) != 0) {
    return -1;
  }

  if(getdvarint(@ "scr_playtest", 0) != 0) {
    return 9;
  }

  return -1;
}

function datalog_isloggingenabled() {
  return getdvarint(@ "potg_datalog") != 0;
}

function datalog_scenefinalized(scene) {
  if(!datalog_isloggingenabled()) {
    return;
  }

  scriptversion = datalog_getlogversion();
  dlog_recordevent("mpscript_potg", ["score", scene.score, "duration", scene.playbackendtime - scene.playbackstarttime, "start_time", scene.playbackstarttime, "action_start_offset", scene.actionstarttime - scene.playbackstarttime, "action_end_offset", scene.actionendtime - scene.playbackstarttime, "entity_id", scene.primaryentity.potgid ?? getentityid(scene.primaryentity), "script_version", scriptversion]);

  foreach(event in scene.events) {
    dlog_recordevent("mpscript_potg_final_events", ["event_ref", event.eventref, "score", event.score, "start_time", event.playbackstarttime, "end_time", event.playbackendtime, "script_version", scriptversion]);
  }
}

function datalog_newevent(event, id, entity) {
  if(!datalog_isloggingenabled()) {
    return;
  }

  dlog_recordevent("mpscript_potg_events", ["event_ref", event.eventref, "score", event.score, "start_time", event.starttime, "end_time", event.endtime, "event_id", id, "entity_id", entity.potgid ?? getentityid(entity), "script_version", datalog_getlogversion()]);
}

function datalog_archivesaved(requesttime, archivestarttime, archiveduration, desiredscenestarttime, desiredsceneendtime) {
  if(getdvarint(@ "potg_debug_archive", 0) == 0) {
    return;
  }

  dlog_recordevent("mpscript_potg_archive", ["requestTime", requesttime, "archiveStartTime", archivestarttime, "archiveDuration", archiveduration, "desiredSceneStartTime", desiredscenestarttime, "desiredSceneEndTime", desiredsceneendtime, "playerCount", level.players.size, "tickRate", int(1 / level.framedurationseconds), "dedi", isdedicatedserver() ? 1 : 0, "version", 0]);
}

function debug_watcharchivesize(prevstarttime, scene) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  requesttime = gettime();
  thread debug_watcharchivefinished(requesttime, prevstarttime, scene);
  thread debug_watcharchiveinterrupted(requesttime, scene);
}

function debug_watcharchivefinished(requesttime, prevstarttime, scene) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  level notify(#"hash_a073e52cf1272bc2");
  level endon(#"hash_a073e52cf1272bc2");

  while(true) {
    curstarttime = getpotgstarttime();

    if(curstarttime != prevstarttime) {
      level notify(#"hash_63e034b7c55b4a29");
      debug_logarchiveresult(1, scene, requesttime, curstarttime, getpotgduration());
      break;
    }

    waitframe();
  }
}

function debug_watcharchiveinterrupted(requesttime, scene) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  level endon(#"hash_63e034b7c55b4a29");
  level waittill(#"hash_a073e52cf1272bc2");
  debug_logarchiveresult(0, scene, requesttime);
}

function debug_logarchiveresult(result, scene, requesttime, finalstarttime, finalduration) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  if(result) {
    thread datalog_archivesaved(requesttime, finalstarttime, finalduration, scene.playbackstarttime, scene.playbackendtime);
  }

  logstring("^5[POTG] Archive Result: ");
  logstring("^5[POTG]\tResult: " + (result ? "Finished" : "Interrupted"));
  logstring("^5[POTG]\tRequest Time: " + requesttime);
  logstring("^5[POTG]\tRequest Processing Time: " + gettime() - requesttime);

  if(result) {
    logstring("^5[POTG]\tArchive Start Time: " + finalstarttime);
    logstring("^5[POTG]\tArchive Duration: " + finalduration);
    logstring("^5[POTG]\tRequested Duration: " + scene.playbackendtime - scene.playbackstarttime);
    logstring("^5[POTG]\tScene Start Time: " + scene.playbackstarttime);
    logstring("^5[POTG]\tScene End Time: " + scene.playbackendtime);
    logstring("^5[POTG]\tStart Clipping: " + finalstarttime - scene.playbackstarttime);
    logstring("^5[POTG]\tEnd Clipping: " + scene.playbackendtime - finalstarttime + finalduration);
  }
}

function debug_print(text, entity) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  entitytext = function_ceee585761848687(entity);

  if(entitytext != "") {
    entitytext = "(" + entitytext + ")";
  }

  logstring("^5[POTG]" + entitytext + ": " + text);
}

function function_ceee585761848687(entity) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  entitytext = "";

  if(isent(entity)) {
    if(isPlayer(entity)) {
      entitytext = entity.name;
    } else {
      entitytext = string(entity.potgid ?? getentityid(entity));
    }
  }

  return entitytext;
}

function function_e8b8c5ac26c646b3(entity, registered) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  debug_print("Register - " + registered, entity);
}

function function_14b11fe54592d39c(entity, changetype) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  filterid = getdvarint(@ "hash_c50427c6f2e00c08", -1);

  if(filterid != -1 && getentityid(entity) != filterid) {
    return;
  }

  debug_print("Recording - " + changetype, entity);
}

function function_888d91c84eda8969() {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  debug_print("Recording FINALIZED");
}

function function_4eebea166979d05f(entity, eventref, eventscore, starttime, endtime) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  filterid = getdvarint(@ "hash_c50427c6f2e00c08", -1);

  if(filterid != -1 && getentityid(entity) != filterid) {
    return;
  }

  if(isxhash(eventref)) {
    eventref = getxhashhexname(eventref);
  }

  debug_print("New Event: " + eventref + " +" + eventscore + " pts (S: " + starttime + ", E: " + endtime + ")", entity);
}

function function_ae6d8e82bd7a79ce(entity, score, eventcount) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  filterid = getdvarint(@ "hash_c50427c6f2e00c08", -1);

  if(filterid != -1 && getentityid(entity) != filterid) {
    return;
  }

  debug_print("New Scene Rejected", entity);
  debug_print("\tScore: " + score, entity);
  debug_print("\tBest Score: " + getbestpotgscore(), entity);
  debug_print("\tEventCount: " + eventcount, entity);
}

function function_948be00de9108e99(entity, scene, reason) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  filterid = getdvarint(@ "hash_c50427c6f2e00c08", -1);

  if(filterid != -1 && getentityid(entity) != filterid) {
    return;
  }

  debug_print("Pending Scene #" + scene.sceneid + " Rejected - " + reason, entity);
  debug_print("\tScore: " + scene.score, entity);
  debug_print("\tBest Score: " + getbestpotgscore(), entity);
  debug_print("\tEventCount: " + scene.events.size, entity);
  function_6ab70ccc40b1e349(scene);
  function_deb3cddfbf4998d6(scene.events);
  debug_print("\n");
}

function function_fe55157f3ef56c71(scene, text) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  filterid = getdvarint(@ "hash_c50427c6f2e00c08", -1);

  if(filterid != -1 && getentityid(scene.primaryentity) != filterid) {
    return;
  }

  debug_print("Pending Scene #" + scene.sceneid + " - " + text, scene.primaryentity);
}

function function_7a991e71a1c7dae7(scene) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  debug_print("NEW POTG: Scene #" + scene.sceneid + ", Score: " + scene.score + ", Entity: " + function_ceee585761848687(scene.primaryentity));
  debug_print("MAP: " + level.mapname + " -- GAMETYPE: " + level.gametype);
  function_7bb100d0a2edb8bd(scene);
  function_6ab70ccc40b1e349(scene);
  function_deb3cddfbf4998d6(scene.events);
  debug_print("\n");
}

function function_df9a8e746f1ad8c4(scene) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  debug_print("Viewing POTG: Scene #" + scene.sceneid + ", Score: " + scene.score + ", Entity: " + function_ceee585761848687(scene.primaryentity));
  debug_print("MAP: " + level.mapname + " -- GAMETYPE: " + level.gametype);
  function_7bb100d0a2edb8bd(scene);
  function_6ab70ccc40b1e349(scene);
  function_deb3cddfbf4998d6(scene.events);
  debug_print("\n");
}

function function_7bb100d0a2edb8bd(scene) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  debug_print("\tPlayback Start Time: " + scene.playbackstarttime);
  debug_print("\tPlayback End Time: " + scene.playbackendtime);
  debug_print("\tTotal Duration: " + scene.playbackendtime - scene.playbackstarttime);
  debug_print("\tAction Start Time: " + scene.actionstarttime);
  debug_print("\tAction End Time: " + scene.actionendtime);
  debug_print("\tAction Duration: " + scene.actionendtime - scene.actionstarttime);
  debug_print("\tPre-Action Duration: " + scene.actionstarttime - scene.playbackstarttime);
  debug_print("\tPost-Action Duration: " + scene.playbackendtime - scene.actionendtime);
  debug_print("\tAction End Offset: " + scene.actionendtime - scene.playbackstarttime);
}

function function_6ab70ccc40b1e349(scene) {
  if(!isDefined(scene)) {
    return;
  }

  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  if(!level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  if(isDefined(scene.events) && utility::array_get_first_item(scene.events).eventref) {
    debug_print("\tCatalyst Event: " + getxhashhexname(utility::array_get_first_item(scene.events).eventref));
  }

  if(isDefined(scene.primaryentity)) {
    debug_print("\tIn-Match Player Featuring Debuff Modifier: " + function_372fdd3fa94fe7ef(scene.primaryentity));
    debug_print("\tPersistent Player Profile Weighting Modifier: " + function_a442325ca9a7a69(scene.primaryentity));
  }

  if(scene.var_19cf2377656a41fa) {
    debug_print("\tPlayer Death Debuff Modifier: " + (level.gametypebundle.var_342f3331bbeb5c9b ?? 1));
    debug_print("\tTime of death: " + scene.lastplayerdeathtime);
  }
}

function function_deb3cddfbf4998d6(events) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  debug_print("\tEvents:");

  foreach(event in events) {
    var_436b64213d137818 = getxhashhexname(event.eventref);

    if(level.gametypebundle.var_2e615b9703b5b0be) {
      if(function_6a1588cbcf0543ae(event.eventref) == 1) {
        debug_print("\t\t" + var_436b64213d137818 + " = +" + event.score + " pts" + "\t\t( timestamp: " + event.endtime + ")");
      } else {
        debug_print("\t\t" + var_436b64213d137818 + " = +" + event.score + " pts" + "\t\t(Event Debuff Modifier = " + function_6a1588cbcf0543ae(event.eventref) + ")" + "\t( timestamp: " + event.endtime + ")");
      }

      continue;
    }

    debug_print("\t\t" + var_436b64213d137818 + " = +" + event.score + " pts");
  }
}

function function_fbfa0c121ef06b30(waittime) {
  if(getdvarint(@ "potg_debug_print") == 0) {
    return;
  }

  debug_print("POTG Requesting Archive, waiting " + waittime + "s ");
}

function function_b75793cc5721fc6c() {
  if(getdvarint(@ "nodebug", 0) >= 1) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"disconnect");
  self.var_20fd030eb7ada77e = [];
  self.var_4fbf6790a1f1d110 = [];
  self.var_570c6cab071d43ef = 0;

  if(isai(self)) {
    return;
  }

  while(true) {
    if(getdvarint(@ "hash_c2407250e6c4bbbc") == 1 && self ishost()) {
      foreach(id, time in self.var_4fbf6790a1f1d110) {
        if(gettime() - time > 5000) {
          self.var_4fbf6790a1f1d110[id] = undefined;
          self.var_20fd030eb7ada77e[id] = undefined;
        }
      }

      displaycount = int(min(10, self.var_20fd030eb7ada77e.size));

      if(displaycount > 0) {
        startid = self.var_570c6cab071d43ef - 1;
        endid = int(max(0, startid - displaycount - 1));
        texty = 400;

        for(id = startid; id >= endid; id--) {
          printtoscreen2d(100, texty, self.var_20fd030eb7ada77e[id], (1, 0.5, 0.7), 1.5);
          texty += 20;
        }
      }
    }

    waitframe();
  }
}

function function_a6db4721e3a8cb3d(eventref) {
  dvarvalue = getdvarint(@ "hash_c2407250e6c4bbbc");

  if(isxhash(eventref)) {
    eventref = getxhashsourcename(eventref);
  }

  if(dvarvalue == 1) {
    self.var_20fd030eb7ada77e[self.var_570c6cab071d43ef] = eventref;
    self.var_4fbf6790a1f1d110[self.var_570c6cab071d43ef] = gettime();
    self.var_570c6cab071d43ef++;
    return;
  }

  if(dvarvalue == 2) {
    debug_print(eventref);
  }
}

# /