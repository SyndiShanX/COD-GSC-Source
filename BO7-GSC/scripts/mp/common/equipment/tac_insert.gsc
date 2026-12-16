/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\tac_insert.gsc
******************************************************/

#using script_2d7afcaab397c334;
#using script_3528d80049ffbcc0;
#using script_353e34c229ca1589;
#using script_3c8ea7f78632414c;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_56e2519a4d33f9a2;
#using scripts\mp\common\equipment\haywire.gsc;
#using script_60e83c26eb0cc317;
#using script_6995a3eb7d571a9f;
#using script_734dce84c468439b;
#using script_7b1e082b2533e255;
#using script_d661692006989e6;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\elevators;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\analyticslog;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\emp_debuff;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\equipment_interact;
#using scripts\mp\gamelogic;
#using scripts\mp\hud_message;
#using scripts\mp\outofbounds;
#using scripts\mp\playerlogic;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\spectating;
#using scripts\mp\supers;
#using scripts\mp\telemetry_mp;
#using scripts\mp\weapons;

#namespace tac_insert;

function autoexec tacinsert_init() {
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_tac_insert", &tacinsert_set, &tacinsert_unset, undefined, undefined, undefined, undefined, undefined, undefined, undefined);
  level.tacinserts = [];
  join_team_aggregator::registeronplayerjointeamcallback(&tacinsert_onjoinedteam);
  callback::add(#"hash_244314ef9125e636", &onplayerdeath);

  if(isbrgamemode()) {
    level thread tacinsert_deleteontoofar();
  }

  weapons::registerusedcallback("flare", &tacinsert_used);
  weapons::registerusedcallback("tac_insert", &tacinsert_used);
  utility::registersharedfunc(#"hash_ddfd165eca1acbee", #"hash_34e67067fbad9026", &function_c9582650e463d8d9);
  equipment_mp::registercallback("equip_tac_insert", "onGive", &tacinsert_set);
  equipment_mp::registercallback("equip_tac_insert", "onTake", &tacinsert_unset);
  utility::registersharedfunc(#"tac_insert", #"respawn", &tacinsert_respawn);
  utility::registersharedfunc(#"tac_insert", #"canspawn", &function_bfb1133e7eb35725);
  utility::registersharedfunc(#"tac_insert", #"hash_1cd8856916e83d3f", &function_f536d7ab98e3f294);
  utility::registersharedfunc(#"tac_insert", #"destroy", &tacinsert_destroy);
  utility::registersharedfunc(#"tac_insert", #"hack", &hack);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"train"][#"hash_2edafff898b3de81"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]](#"tac_insert", &deletetacinsert);
  }
}

function private hack(hackeffect, attacker) {
  if(!hackeffect.var_30e7de3d76d5a085) {
    return;
  }

  self.owner thread equipment_utility::function_364a1a0e0c018518(self.equipmentref, #"stolen_hacked");

  if(self.owner) {
    self.owner.setspawnpoint = undefined;
    self.owner weapons::removeequip(self);
    self.owner setclientomnvar("ui_super_tac_insert_active", 0);
  }

  equipment_mp::hackequipment(attacker, hackeffect.var_fe6111ff085b2063);
  attacker playerlogic::spawnpoint_clearspawnpoint(0, 0, 1);
  attacker thread function_d74aac91ae233771(self);
  attacker setclientomnvar("ui_super_tac_insert_active", 1);
  self.team = attacker.team;
  self.owner = attacker;
  self setotherent(attacker);
  thread tacinsert_damagelistener(attacker);
  thread tacinsert_destroyuselistener(attacker);
  self setscriptablepartstate(#"visibility", #"show", 0);
  self setscriptablepartstate(#"smoke", #"active", 0);
  sentientpoolmanager::registersentient("Tactical_Static", attacker);
  thread weapons::monitordisownedequipment(attacker, self, 0);
  attacker playerlogic::spawnpoint_setspawnpoint(self.playerspawnpos, self.playerspawnangles, self, 1, self.var_18b7235092c7464);
  attacker thread function_27e9cc440c3c8c4a(self);

  if(isDefined(level.tacinsert_gamemode_callback)) {
    attacker[[level.tacinsert_gamemode_callback]]();
  }

  self setscriptablepartstate(#"hacked", #"stolen", 0);
}

function function_c9582650e463d8d9() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_tac_insert");
  return bundle.var_2fab490ac336845e;
}

function tacinsert_onjoinedteam(player) {
  foreach(tacinsert in level.tacinserts) {
    tacinsert tacinsert_updatepickupusability(player);
    tacinsert tacinsert_updatedestroyusability(player);
  }
}

function tacinsert_deleteontoofar() {
  level endon(#"game_ended");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_tac_insert");

  while(true) {
    tacinserts = level.tacinserts;
    checks = 0;

    foreach(tacinsert in tacinserts) {
      if(!isDefined(tacinsert)) {
        continue;
      }

      if(tacinsert.isdestroyed) {
        continue;
      }

      if(!isDefined(tacinsert.owner)) {
        continue;
      }

      distsq = distance2dsquared(tacinsert.origin, tacinsert.owner.origin);
      var_cae3f3ebd5c488ed = bundle.var_55cf8d45a54b83c3 * bundle.var_55cf8d45a54b83c3;

      if(distsq >= var_cae3f3ebd5c488ed) {
        tacinsertsplash = "tac_insert_fail_br_too_far";

        if(isDefined(tacinsert.bundle)) {
          tacinsertsplash = tacinsert.bundle.var_c674f33c2ea89f14 ?? "tac_insert_fail_br_too_far";
        }

        tacinsert.owner thread hud_message::showsplash(tacinsertsplash);
        tacinsert tacinsert_destroy(0);
      }

      checks++;

      if(checks >= 5) {
        checks = 0;
        waitframe();
      }
    }

    waitframe();
  }
}

function tacinsert_set(ref, slot, variantid, attachments) {
  thread tacinsert_monitorupdatespawnposition();
}

function tacinsert_unset(ref, slot) {
  self notify(#"end_monitortiuse");
}

function tacinsert_monitorupdatespawnposition() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"end_monitortiuse");
  self.tispawnposition = [];
  weaponname = supers_mp::function_5ffd3dfa9cc1e8de("super_tac_insert").tacinsert_weaponname;

  if(!isDefined(weaponname)) {
    weaponname = level.equipment.table["equip_tac_insert"].bundle.tacinsert_weaponname ?? "flare_mp";
  }

  while(true) {
    tacinsert_updatespawnposition();
    currentweapon = self getheldoffhand();
    var_aff188de6a93384f = currentweapon.basename == weaponname;
    var_866524226d65fb94 = var_aff188de6a93384f ? 0.05 : 1;
    utility::waittill_any_timeout(var_866524226d65fb94, "offhand_pullback");
  }
}

function function_c45b733c1af19c8c(player) {
  player endon(#"disconnect");
  level endon(#"game_ended");
  player endon(#"end_monitortiuse");
  player endon(#"hash_28a7bf6591914550");

  while(true) {
    wait 1;
    player playerlogic::function_8d15c151f143de4e(self, 1);
  }
}

function tacinsert_updatespawnposition() {
  spawnpos = self.origin;
  result = tacinsert_isvalidspawnposition(spawnpos);

  if(result) {
    tacinsert_cachespawnposition(spawnpos);
  }
}

function function_bfb1133e7eb35725(spawnpos) {
  spawnposoffset = spawnpos + (0, 0, 3);

  if(!canspawn(spawnposoffset)) {
    return false;
  }

  return true;
}

function tacinsert_isvalidspawnposition(spawnpos, isonspawn) {
  if(!function_bfb1133e7eb35725(spawnpos)) {
    return false;
  }

  if(!isalive(self)) {
    return true;
  }

  if(outofbounds::istouchingoobtrigger()) {
    return false;
  }

  if(!self isonground() && !self isswimming()) {
    return false;
  }

  if(!isonspawn) {
    waitframe();
  }

  if(!self) {
    return false;
  }

  if(!self isonground() && !self isswimming()) {
    return false;
  }

  return true;
}

function tacinsert_cachespawnposition(newposition) {
  if(self.tispawnposition[0] == newposition) {
    return;
  }

  self.tispawnposition[1] = self.tispawnposition[0];
  self.tispawnposition[0] = newposition;
}

function tacinsert_getspawnposition() {
  if(isDefined(self.tispawnposition)) {
    if(isDefined(self.tispawnposition[1])) {
      return self.tispawnposition[1];
    }

    if(isDefined(self.tispawnposition[0])) {
      return self.tispawnposition[0];
    }
  }
}

function deletetacinsert() {
  tacinsert_destroy();
}

function tacinsert_used(grenade) {
  if(self.var_463ba322f1f34d4) {
    self.var_463ba322f1f34d4 = 0;
    grenade delete();
    return;
  }

  result = tacinsert_deploy(grenade);

  if(!result) {
    if(isDefined(grenade)) {
      grenade delete();
    }
  }
}

function tacinsert_deploy(grenade) {
  grenade.superref = "super_tac_insert";
  grenade setscriptablepartstate(#"visibility", #"hide", 0);
  tacinsert_updatespawnposition();

  if(!isDefined(grenade)) {
    return false;
  }

  if(!self) {
    return false;
  }

  spawnposition = tacinsert_getspawnposition();

  if(!isDefined(spawnposition)) {
    hud_message::showerrormessage(%"mp/tac_insert_cannot_place");
    thread function_bb671cb7dccbdb4e();
    return false;
  }

  distfromplayersq = distancesquared(self.origin, spawnposition);

  if(distfromplayersq >= 65536) {
    hud_message::showerrormessage(%"mp/tac_insert_cannot_place");
    thread function_bb671cb7dccbdb4e();
    return false;
  }

  if(entity::touchingbadtrigger()) {
    hud_message::showerrormessage(%"mp/tac_insert_cannot_place");
    thread function_bb671cb7dccbdb4e();
    return false;
  }

  startpos = spawnposition + (0, 0, 16);
  endpos = spawnposition + (0, 0, -16);

  if(!function_9f6372bc2a81e44d(grenade, startpos, endpos)) {
    hud_message::showerrormessage(%"mp/tac_insert_cannot_place");
    thread function_bb671cb7dccbdb4e();
    return false;
  }

  if(isDefined(level.var_59abd25eeb5b2fed)) {
    canplant = grenade[[level.var_59abd25eeb5b2fed]]();

    if(!canplant) {
      hud_message::showerrormessage(%"mp/tac_insert_cannot_place");
      thread function_bb671cb7dccbdb4e();
      return false;
    }
  }

  if(isDefined(level.var_55e3eacb4bfeaea6)) {
    if(!self[[level.var_55e3eacb4bfeaea6]](spawnposition)) {
      hud_message::showerrormessage(%"mp/tac_insert_cannot_place");
      thread function_bb671cb7dccbdb4e();
      return false;
    }
  }

  playerlogic::spawnpoint_clearspawnpoint(0, 0, 1);
  isplayerunderwater = self isswimunderwater();
  isplayerswimming = self isswimming();
  var_237c99f29e250143 = function_95ba343c270ca525(grenade);
  tacinsert = undefined;

  if(isplayerunderwater || var_237c99f29e250143) {
    tacinsert = function_366e97a990c450a2(grenade, startpos, endpos);
  } else {
    tacinsert = function_aa97fe86878e9716(grenade, startpos, endpos, isplayerswimming);
  }

  if(!isDefined(tacinsert)) {
    hud_message::showerrormessage(%"mp/tac_insert_cannot_place");
    thread function_bb671cb7dccbdb4e();
    return false;
  }

  thread function_d74aac91ae233771(tacinsert);
  self setclientomnvar("ui_super_tac_insert_active", 1);
  tacinsert setscriptablepartstate(#"visibility", #"show", 0);
  function_446c0362b37d507f(tacinsert);
  tacinsert sentientpoolmanager::registersentient("Tactical_Static", self);

  if(isDefined(tacinsert.bundle.var_dac8670e23cdcd48)) {
    var_431a00625150bda2 = tacinsert.bundle.var_dac8670e23cdcd48;

    if(!isxhash(var_431a00625150bda2)) {
      var_431a00625150bda2 = getxhash(var_431a00625150bda2);
    }

    level thread battlechatter_mp::trysaylocalsound(self, var_431a00625150bda2);
  }

  weapons::onequipmentplanted(tacinsert, "equip_tac_insert", &tacinsert_destroy);
  var_6637462580611fe3 = game_utility::getgametype() == "siege";
  thread weapons::monitordisownedequipment(self, tacinsert, var_6637462580611fe3);
  tacinsert emp_debuff::set_apply_emp_callback(&tacinsert_empapplied);

  if(level.killstreak_emp_initialized) {
    tacinsert.ksempapplycallback = &tacinsert_empapplied;
  }

  tacinsert haywire::function_7f69a1eb3d590f76(&tacinsert_empapplied);
  tacinsert function_a4ebfb83ec0621b9(&tacinsert_destroy);

  if(isDefined(level.elevators)) {
    foreach(elevators in level.elevators) {
      elevators thread elevators::isentitytouchingdoortrigger(tacinsert);
    }
  }

  utility::function_969f9f5596dba07a(tacinsert, &tacinsert_destroy);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"push_zone"][#"hash_4f146fe3a20624d1"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    tacinsert[[var_32dbca3143d9c4a5]](&tacinsert_destroy);
  }

  tacinsert thread weapons::function_4e52e334301e8205(&function_5b2baa5af4db93b5, "tacInsert_stuckOnGround");
  tacinsert thread function_bdc25553dede1f71();
  var_d9edd592b9be77e9 = self isswimming();
  playerlogic::spawnpoint_setspawnpoint(spawnposition, self.angles, tacinsert, 1, var_d9edd592b9be77e9);
  thread function_27e9cc440c3c8c4a(grenade);
  entnum = tacinsert getentitynumber();
  level.tacinserts[entnum] = tacinsert;

  if(isDefined(level.tacinsert_gamemode_callback)) {
    self[[level.tacinsert_gamemode_callback]]();
  }

  challenges::function_4fd386d590e901d8(grenade, #"hash_c50cf868c6994df3", #"use");
  var_d688e00f6cfaa9e5 = {
    #var_5d07cd20f83ad137: "super_tac_insert", #var_36b1322197cbf723: grenade, #var_ed563b14e3256429: grenade.owner
  };
  callback::callback(#"hash_2af4adf11224c49a", var_d688e00f6cfaa9e5);
  return true;
}

function function_bdc25553dede1f71() {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    result = utility::waittill_any_return_params("missile_stuck");

    if(result[2] == "water") {
      continue;
    }

    if(isDefined(result[0])) {
      continue;
    }

    self notify(#"tacInsert_stuckOnGround");
    return;
  }
}

function function_5b2baa5af4db93b5() {
  tacinsert_destroy(0, 0, 1);
}

function function_d74aac91ae233771(tacinsert) {
  tacinsert endon(#"tacinsert_destroyed");
  utility::waittill_any("disconnect", "joined_team", "joined_spectators");
  tacinsert tacinsert_destroy(0, 1, 1);
}

function function_366e97a990c450a2(grenade, startpos, endpos) {
  ignoreents = [self, grenade];
  watercontents = trace::create_contents(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
  waterstarttrace = self.origin + (0, 0, 3000);
  waterendtrace = self.origin;
  var_1eae59483969e6d3 = trace::ray_trace(waterstarttrace, waterendtrace, ignoreents, watercontents, 0);
  assert(var_1eae59483969e6d3["<dev string:x24>"] != "<dev string:x2c>", "<dev string:x39>");
  var_c172df3536224b46 = var_1eae59483969e6d3["position"];
  geostarttrace = self.origin;
  geocontents = physics_createcontents(["physicscontents_itemclip", "physicscontents_item"]);
  var_aa07718f9f1cb969 = trace::ray_trace(geostarttrace, var_c172df3536224b46, ignoreents, geocontents, 1);

  if(var_aa07718f9f1cb969["hittype"] != "hittype_none") {
    return;
  }

  if(!canspawn(var_c172df3536224b46, self)) {
    return;
  }

  tacinsertpos = self.origin;
  tacinsertangles = self.angles;
  grenade.angles = tacinsertangles;
  weaponname = supers_mp::function_5ffd3dfa9cc1e8de("super_tac_insert").tacinsert_weaponname;

  if(!isDefined(weaponname)) {
    weaponname = grenade.bundle.tacinsert_weaponname ?? "flare_mp";
  }

  tacinsert = weapon::_launchgrenade(weaponname, tacinsertpos, (0, 0, 0), undefined, 1, grenade);
  tacinsert.angles = tacinsertangles;
  tacinsert.var_89668eeac4f1c75b = 1;
  tacinsert thread function_c45b733c1af19c8c(self);
  thread function_b07958a39bc4a4e3(tacinsert);
  return tacinsert;
}

function function_95ba343c270ca525(grenade) {
  ignoreents = [self, grenade];
  watercontents = trace::create_contents(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
  waterstarttrace = self.origin + (0, 0, 3000);
  waterendtrace = self.origin;
  var_1eae59483969e6d3 = trace::ray_trace(waterstarttrace, waterendtrace, ignoreents, watercontents, 0);

  if(var_1eae59483969e6d3["hittype"] == "hittype_none") {
    return false;
  }

  var_c172df3536224b46 = var_1eae59483969e6d3["position"];
  geostarttrace = self.origin;
  geocontents = physics_createcontents(["physicscontents_itemclip", "physicscontents_item"]);
  var_aa07718f9f1cb969 = trace::ray_trace(geostarttrace, var_c172df3536224b46, ignoreents, geocontents, 1);

  if(var_aa07718f9f1cb969["hittype"] != "hittype_none") {
    return false;
  }

  return true;
}

function function_446c0362b37d507f(tacinsert) {
  tacinsert.team = self.team;
  tacinsert.owner = self;
  tacinsert ent_manager::registerspawn(3, &deletetacinsert);

  if(tacinsert.var_89668eeac4f1c75b) {
    tacinsert setscriptablepartstate(#"smoke", #"active_water", 0);
  } else {
    tacinsert setscriptablepartstate(#"smoke", #"active", 0);
  }

  tacinsert.issuper = isDefined(self.super) && self.super.staticdata.ref == "super_tac_insert";
  tacinsert.superid = level.superglobals.staticsuperdata["super_tac_insert"].id;
  tacinsert thread tacinsert_setupandwaitfordeath(self);
  tacinsert thread tacinsert_destroyongameended();
  tacinsert setotherent(self);
  self.var_9745f8b2edbbeddc = tacinsert;
}

function function_aa97fe86878e9716(grenade, startpos, endpos, var_ff6f80818ac90f50) {
  ignoreents = [self, grenade];
  contentoverride = trace::create_contents(0, 1, 1, 1, 0, 1, 0);
  traceresult = trace::ray_trace_detail(startpos, endpos, ignoreents, contentoverride, 0);

  if(traceresult["hittype"] == "hittype_none") {
    waitframe();
    radius = 14;
    traceresult = trace::sphere_trace(startpos, endpos, radius, ignoreents, contentoverride, 0);
  }

  if(traceresult["hittype"] == "hittype_none") {
    return;
  }

  normal = traceresult["normal"];
  tacinsertpos = traceresult["position"] + normal * (0, 0, 0.5);
  spawnposition = tacinsert_getspawnposition();
  distancesq = distancesquared(spawnposition, tacinsertpos);

  if(distancesq > 196) {
    return;
  }

  weaponname = supers_mp::function_5ffd3dfa9cc1e8de("super_tac_insert").tacinsert_weaponname;

  if(!isDefined(weaponname)) {
    weaponname = grenade.bundle.tacinsert_weaponname ?? "flare_mp";
  }

  tacinsert = weapon::_launchgrenade(weaponname, tacinsertpos, (0, 0, 0), undefined, 1, grenade);
  tacinsert.angles = self.angles;

  if(var_ff6f80818ac90f50) {
    thread function_b07958a39bc4a4e3(grenade);
  }

  traceresultent = traceresult["entity"];

  if(isDefined(traceresultent) && killstreak_utility::function_947e7b15331fd6e3(traceresultent)) {
    tacinsert linkTo(traceresultent);
    var_ff0e1289702098c3 = getdvarint(@ "hash_956f65ae92f862e", 1);

    if(var_ff0e1289702098c3) {
      tacinsert thread function_c45b733c1af19c8c(self);
    }
  }

  return tacinsert;
}

function function_27e9cc440c3c8c4a(tacinsertent) {
  tacinsertent endon(#"missile_water_impact");
  level endon(#"game_ended");
  timer = 0;
  destroyti = 0;

  while(true) {
    msg = tacinsertent utility::waittill_notify_or_timeout_return("missile_stuck", 0.25);

    if(msg == "missile_stuck") {
      break;
    }

    if(timer >= 2) {
      break;
    }

    spawnpoint = self.setspawnpoint;

    if(!isDefined(spawnpoint)) {
      destroyti = 1;
    } else {
      level thread utility::draw_angles(tacinsertent.angles, tacinsertent.origin, (1, 0, 0), 1000, 100);
      distancesq = distancesquared(tacinsertent.origin, spawnpoint.playerspawnpos);

      if(distancesq > 196 && !tacinsertent.var_89668eeac4f1c75b) {
        destroyti = 1;
      }
    }

    if(destroyti) {
      break;
    }

    timer += 0.25;
  }

  if(destroyti) {
    hud_message::showerrormessage(%"mp/tac_insert_cannot_place");
    tacinsertent tacinsert_destroy(0, 0, 1);
    function_bb671cb7dccbdb4e();
  }
}

function function_b07958a39bc4a4e3(grenade) {
  self endon(#"disconnect");
  grenade endon(#"death");
  level endon(#"game_ended");
  grenade waittill(#"missile_stuck");
  grenade setscriptablepartstate(#"splash", #"splash", 0);
}

function tacinsert_setupandwaitfordeath(owner) {
  profilestart();
  self.headiconid = entityheadicons::setheadicon_equipment(self);
  profilestop();
  thread tacinsert_damagelistener(owner);
  thread tacinsert_destroyuselistener(owner);

  if(!self.issuper) {
    thread tacinsert_pickuplistener(owner);
  }
}

function tacinsert_damagelistener(owner) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_tac_insert") ?? self.bundle;
  damage::monitordamage(bundle.maxhealth, "hitequip", &tacinsert_handledeathdamage, &tacinsert_modifydamage, 1);
}

function tacinsert_modifydamage(data) {
  objweapon = data.objweapon;
  type = data.meansofdeath;
  return utility::handlemeleedamage(objweapon, type, data.damage);
}

function tacinsert_handledeathdamage(data) {
  attacker = data.attacker;

  if(self.owner player_utility::isenemy(attacker)) {
    self.owner thread equipment_utility::function_72a91d0610eb601c(self.superref, #"destroyed", #"destroyed_multiple");
  }

  self notify(#"hash_59d20f63d8740ef8", attacker);
  utility::callsharedfunc(#"supers", #"hash_28aeb93023a8a138", attacker, data.objweapon);

  if(!isDefined(self.owner) || player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread points::doscoreevent(#"destroyed_equipment");
    tacinsert_givepointsfordeath(attacker, 0);
  }

  if(damagefeedback::isusingstackablehitmarker()) {
    var_7731d58f6f82f082 = {
      #mod: data.meansofdeath, #direction_vec: data.direction_vec, #point: data.point, #objweapon: data.objweapon, #victim: self
    };
    attacker damagefeedback::updatedamagefeedback("", 1, undefined, undefined, undefined, undefined, undefined, undefined, undefined, var_7731d58f6f82f082, undefined, 3);
  }

  thread tacinsert_destroy(1);
}

function tacinsert_pickuplistener(owner) {
  self endon(#"death");
  level endon(#"game_ended");
  owner endon(#"disconnect");
  self.pickuptrigger = spawn("script_origin", self.origin);
  self.pickuptrigger.targetname = "tacInsert_pickupListener";
  self.pickuptrigger makeusable();
  self.pickuptrigger setCursorHint("HINT_NOICON");
  self.pickuptrigger setHintString(&"mp_patch/pickup_ti");
  self.pickuptrigger linkTo(self);
  pickupsound = "iw9_tactical_insert_flare_pu";

  if(isDefined(self.bundle)) {
    pickupsound = self.bundle.tacinsert_pickupsound ?? "iw9_tactical_insert_flare_pu";
  }

  foreach(player in level.players) {
    tacinsert_updatepickupusability(player);
  }

  while(self.pickuptrigger) {
    self.pickuptrigger waittill(#"trigger", player);

    if(player) {
      player playSound(pickupsound);
      player equipment_mp::giveequipment("equip_tac_insert", "secondary");
    }

    if(self) {
      thread tacinsert_destroy(0, 0, 1);
    }
  }
}

function tacinsert_updatepickupusability(player) {
  if(!isDefined(player)) {
    return;
  }

  if(!(isDefined(self) && isDefined(self.pickuptrigger))) {
    return;
  }

  if(self.isdestroyed) {
    return;
  }

  isowner = player == self.owner;

  if(isowner) {
    self.pickuptrigger enableplayeruse(player);
    return;
  }

  self.pickuptrigger disableplayeruse(player);
}

function tacinsert_destroy(wasdestroyed, var_5644e579357ab063, hidefeedback) {
  if(!isDefined(self) || self.isdestroyed) {
    return;
  }

  self.isdestroyed = 1;
  self.ti_timer = undefined;
  self.var_ae9100af7ee2e95b = undefined;

  if(isDefined(self.owner)) {
    if(var_5644e579357ab063) {
      thread tacinsert_brrespawnsplash();

      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self.owner))) {
        if(isDefined(self.owner.leaderboarddata["tacticalInsertionSpawns"])) {
          self.owner.leaderboarddata["tacticalInsertionSpawns"] = self.owner.leaderboarddata["tacticalInsertionSpawns"] + 1;
        }

        if(isDefined(level.leaderboardfunc["tacticalInsertionSpawns"])) {
          [[level.leaderboardfunc["tacticalInsertionSpawns"]]](self.owner, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x78>");

        if(isDefined(self.owner.pers["tacticalInsertionSpawns"])) {
          self.owner.pers["tacticalInsertionSpawns"] = self.owner.pers["tacticalInsertionSpawns"] + 1;
        }
      }

      self.owner supers_mp::combatrecordsupermisc("super_tac_insert");
      self.owner challenges::function_a0936b0e5b4550f3("super_tac_insert", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"hit"));
      analyticslog::logevent_fieldupgradeexpired(self.owner, self.superid, 1, istrue(wasdestroyed));
    } else {
      analyticslog::logevent_fieldupgradeexpired(self.owner, self.superid, 0, istrue(wasdestroyed));
    }

    if(!var_5644e579357ab063 && !hidefeedback) {
      self.owner thread tacinsert_tacinsertdestroyedfeedback();
    }

    self.owner.setspawnpoint = undefined;
  }

  self makeunusable();

  if(isDefined(self.pickuptrigger)) {
    self.pickuptrigger delete();
  }

  self notify(#"death");

  if(isDefined(self.owner)) {
    self.owner notify(#"tacinsert_destroyed");
  }

  if(!self.skipscriptable) {
    self setscriptablepartstate(#"smoke", #"neutral", 0);
  }

  if(self.var_89668eeac4f1c75b) {
    self setscriptablepartstate(#"destroy", #"active_water", 1);
  } else {
    self setscriptablepartstate(#"destroy", #"active", 1);
  }

  self setscriptablepartstate(#"visibility", #"hide", 1);

  if(isDefined(self.owner)) {
    self.owner weapons::removeequip(self);
    self.owner setclientomnvar("ui_super_tac_insert_active", 0);
  }

  thread tacinsert_delayeddelete();
}

function tacinsert_tacinsertdestroyedfeedback() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  extrawait = 0;

  while(!player::isreallyalive(self) || player::isinkillcam()) {
    extrawait = 1;
    waitframe();
  }

  if(extrawait) {
    wait 0.3;
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_tac_insert");
  feedbackicon = bundle.var_377e910ef3e480f0 ?? "tacinsert_destroyed";
  damagefeedback::hudicontype(feedbackicon);
}

function tacinsert_brrespawnsplash() {
  if(!isbrgamemode()) {
    return;
  }

  owner = self.owner;
  level endon(#"game_ended");
  owner endon(#"death_or_disconnect");
  wait 1.5;
  tacinsertsplash = "tac_insert_success_br";

  if(isDefined(self.bundle)) {
    tacinsertsplash = self.bundle.var_1886b4c02842d344 ?? "tac_insert_success_br";
  }

  owner thread hud_message::showsplash(tacinsertsplash);
}

function tacinsert_destroyongameended() {
  self endon(#"death");
  level waittill(#"game_ended");
  thread tacinsert_destroy(0, 0, 1);
}

function tacinsert_delayeddelete() {
  wait 1;
  ent_manager::deregisterspawn();
  self delete();
}

function tacinsert_destroyuselistener(owner) {
  self endon(#"death");
  level endon(#"game_ended");
  owner endon(#"disconnect");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_tac_insert");
  var_aacb78da5016573c = bundle.var_9d83d7a2c4169a01 ?? 0.3;
  destroyrange = bundle.var_d698fcfe464f1b17 ?? 128;
  hintstring = bundle.var_dfc5df4b445d78b1 ?? &"super_mp/destroy_super";
  thread equipment_interact::function_226793772d245e96(var_aacb78da5016573c, destroyrange, hintstring, self.team);
}

function tacinsert_respawn(var_422c4930bf58c377) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!isDefined(self.setspawnpoint)) {
    return 0;
  }

  if(game_utility_mp::isteamreviveenabled()) {
    return 0;
  }

  if(game_utility::isinfectedgametype() && getdvarint(@ "hash_b8bb29ae58a355f1", 1)) {
    return 0;
  }

  timeout = function_fc8d03d1d82b2393();

  if(isDefined(var_422c4930bf58c377)) {
    timeout = var_422c4930bf58c377;
  }

  thread function_d488a4b369a36cf8();

  if(self.setspawnpoint.var_89668eeac4f1c75b) {
    self.setspawnpoint setscriptablepartstate(#"respawning", #"active_water", 0);
  } else {
    self.setspawnpoint setscriptablepartstate(#"respawning", #"active", 0);
  }

  if(timeout == 0) {
    return 0;
  }

  cameraent = undefined;
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_tac_insert");

  if(isDefined(bundle) && bundle.var_7fd393576874ab33) {
    cameraent = tacinsert_createspawncamera();
  }

  thread tacinsert_activatespawncamera(cameraent, timeout);
  childthread function_882181014a63af0d(timeout);
  childthread function_ac331d3e119a59f2();
  childthread function_41dff9a6b9b0bb9d(timeout);
  msg = utility::waittill_any_return_no_endon_death("use_ti_spawn", "tacInsert_destroyed", "force_spawn", "use_normal_spawn", "joined_team", "joined_spectators");
  self setclientomnvar("ui_super_tac_insert_respawn", 0);
  self setclientomnvar("ui_tom_ti_respawnTimer", 0);

  if(msg == "force_spawn" || msg == "use_normal_spawn" || msg == "tacInsert_destroyed" || msg == "joined_team" || msg == "joined_spectators") {
    notdestroyed = msg != "tacInsert_destroyed";
    function_62ba0ca21148229c(cameraent);
    playerlogic::spawnpoint_clearspawnpoint(1, 0, notdestroyed);
    self.var_3ce5ee980d4c5036 = undefined;
  } else if(msg == "use_ti_spawn") {
    thread tacinsert_onspawncameraslamzoom(cameraent);
    self.var_3ce5ee980d4c5036 = 1;
    function_b4190a35039fd46e(self.var_9745f8b2edbbeddc, self);
  }

  if(isDefined(self.ti_timer)) {
    return self.ti_timer;
  }

  return 0;
}

function function_fc8d03d1d82b2393() {
  var_d2a1c791ad5ef59f = equipment_mp::function_c90a9aa89b223dd7("equip_tac_insert");
  var_1987c7099916574e = supers_mp::function_5ffd3dfa9cc1e8de("super_tac_insert");

  if(var_d2a1c791ad5ef59f && isDefined(var_d2a1c791ad5ef59f.var_83d55bc112690137)) {
    return var_d2a1c791ad5ef59f.var_83d55bc112690137;
  }

  if(var_1987c7099916574e && isDefined(var_1987c7099916574e.var_83d55bc112690137)) {
    return var_1987c7099916574e.var_83d55bc112690137;
  }

  return level.tispawndelay;
}

function function_41dff9a6b9b0bb9d(timeout) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  timeelapsed = 0;

  while(!self.var_fd88460f03feb34a) {
    timeelapsed += level.framedurationseconds;
    waitframe();
  }

  lower_message::setlowermessageomnvar(level.var_791076e7de107dc2, int(gettime() + (timeout - timeelapsed) * 1000));
}

function tacinsert_activatespawncamera(cameraent, timeout) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"joined_team");
  self endon(#"joined_spectators");
  player::printspawnmessage("tac Insert Spawn::tacInsert_activateSpawnCamera() START");

  if(isai(self)) {
    return;
  }

  if(level.gameended) {
    return;
  }

  if(!isDefined(cameraent)) {
    self.var_97174dbd51b73ea5 = 0;
    self notify(#"use_normal_spawn");
    return;
  }

  self.var_97174dbd51b73ea5 = 1;
  waitframe();

  if(!isDefined(cameraent)) {
    self.var_97174dbd51b73ea5 = 0;
    self notify(#"use_normal_spawn");
    return;
  }

  spectating::setdisabled();
  childthread function_3ef6b8b454abe424(0, 0);

  while(!self.var_fd88460f03feb34a) {
    waitframe();
  }

  waitframe();
  var_615ab6c67eca655 = int(gettime() + timeout * 1000);
  self setclientomnvar("ui_tom_ti_respawnTimer", var_615ab6c67eca655);
  self setclientomnvar("ui_super_tac_insert_respawn", 1);
  playerlogic::respawn_asspectator(self.origin, self.angles);
  player::setdof_default();
  player::updatesessionstate("spectator");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_tac_insert");

  if(bundle.var_dfc3eb4a930a7d27 && bundle.var_8c1656fded41a2ee) {
    pbgpostfxbundlestart(self, bundle.var_8c1656fded41a2ee);
  } else if(utility::isnightmap()) {
    self visionsetkillstreakforplayer("iw9_mp_nvg_base_color");
  } else {
    self visionsetkillstreakforplayer("recon_drone_color_mp");
  }

  self cameralinkTo(cameraent, "tag_origin", 0, 1);
  childthread function_285b7a25ce7f30db(cameraent);
}

function tacinsert_onspawncameraslamzoom(cameraent) {
  if(!isDefined(cameraent)) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"joined_spectators");
  self waittill(#"hash_4d0be4e33ca5350e");
  self cameralinkTo(cameraent, "tag_origin", 1, 1);
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_tac_insert");

  if(bundle.var_dfc3eb4a930a7d27 && bundle.var_8c1656fded41a2ee) {
    pbgpostfxbundlestart(self, bundle.var_8c1656fded41a2ee);
  } else if(utility::isnightmap()) {
    self visionsetkillstreakforplayer("iw9_mp_nvg_base_color");
  } else {
    self visionsetkillstreakforplayer("recon_drone_color_mp");
  }

  player::_freezecontrols(1, undefined, "slamZoom");
  player_utility::function_dbe5a52a6654a982();
  player_utility::function_9d378d725bb4831e("tac_insert::tacInsert_onSpawnCameraSlamZoom()");
  self useinvisibleplayerduringspawnselection(1);
  self.plotarmor = 1;
  val::set("slamZoom", "vehicle_use", 0);
  assert(isDefined(self.spawndata), "<dev string:x9e>");
  assert(isDefined(cameraent), "<dev string:xde>");
  targetpos = self.spawndata.spawnorigin + (0, 0, 64);
  targetangles = self.spawndata.spawnangles;
  var_9a9419731e646a41 = getdvarfloat(@ "hash_2552d1d61db3c4aa", 0.75);
  childthread function_37f920823aa42048(cameraent, targetpos, targetangles, var_9a9419731e646a41);
  function_52300097879b2479(cameraent, targetpos, targetangles, var_9a9419731e646a41);
  function_62ba0ca21148229c(cameraent);
  player::updatesessionstate("playing");
  player::_freezecontrols(0, undefined, "slamZoom");
  player_utility::function_b54a1e23734ef07();
  player_utility::function_4688d689820ff1ed("tac_insert::tacInsert_onSpawnCameraSlamZoom()");
  self useinvisibleplayerduringspawnselection(0);
  self.plotarmor = 0;
  val::reset_all("slamZoom");
  self notify(#"spawned_player");
  challenges::function_a0936b0e5b4550f3("super_tac_insert", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"activate"));
  level notify(#"player_spawned", self, self.wasrevivespawn);
  thread playerlogic::setspawnnotifyomnvar();
  callback::callback(#"player_spawned", {
    #player: self, #revivespawn: 1
  });
  self.wasrevivespawn = undefined;
  self.delayedspawnedplayernotify = undefined;
  self.spawndata = undefined;
}

function function_d488a4b369a36cf8() {
  self.var_9d6efdb5f933a6be = gettime();
  result = utility::waittill_notify_or_timeout_return("death_or_disconnect", 10);
  self.var_9d6efdb5f933a6be = undefined;
}

function private onplayerdeath(deathdata) {
  attacker = deathdata.attacker;
  victim = deathdata.victim;
  victim.var_3ce5ee980d4c5036 = undefined;

  if(!player_utility::playersareenemies(attacker, victim)) {
    return;
  }

  if(!isDefined(attacker.var_9d6efdb5f933a6be)) {
    return;
  }

  objweapon = level.equipment.table["equip_tac_insert"].objweapon;
  attacker thread gamelogic_mp::threadedsetweaponstatbyname(objweapon, 1, "buff_kills");
  attacker telemetry_mp::function_89a5d8fb8ed3a4fe(deathdata, attacker, attacker.var_9d6efdb5f933a6be, objweapon);
  victim thread gamelogic_mp::threadedsetweaponstatbyname(objweapon, 1, "killed_by", undefined, attacker);
}

function function_f536d7ab98e3f294(revivespawn) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!isDefined(self)) {
    return;
  }

  delay = getdvarfloat(@ "hash_128ea8c781fb5fb8", 0.65);
  wait delay;
  class::giveloadout(self.team, self.class, undefined, undefined, revivespawn);
}

function function_62ba0ca21148229c(cameraent) {
  if(!isDefined(cameraent)) {
    return;
  }

  self cameraunlink();
  self.var_97174dbd51b73ea5 = undefined;
  self.var_fd88460f03feb34a = undefined;
  cameraent delete();
}

function function_52300097879b2479(cameraent, targetpos, targetangles, var_9a9419731e646a41) {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_tac_insert");
  wait 0.05;
  cameraent moveTo(targetpos, var_9a9419731e646a41, 0.1, 0.1);
  rotateblendtime = getdvarfloat(@ "hash_5474294e363a8320", 0.25);
  wait var_9a9419731e646a41 - rotateblendtime;
  cameraent rotateTo(targetangles, rotateblendtime, 0.075, 0.075);
  wait 0.25;

  if(bundle.var_dfc3eb4a930a7d27 && bundle.var_8c1656fded41a2ee) {
    pbgpostfxbundleend(self, bundle.var_8c1656fded41a2ee);
  } else {
    self visionsetkillstreakforplayer("");
  }

  wait 0.05;
}

function function_37f920823aa42048(cameraent, targetpos, targetangles, var_9a9419731e646a41) {
  content = ["physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_vehicle", "physicscontents_characterproxy", "physicscontents_glass", "physicscontents_itemclip"];
  contentoverride = physics_createcontents(content);
  airtrace = trace::ray_trace(cameraent.origin, targetpos, undefined, contentoverride);
  groundtrace = trace::ray_trace(targetpos, cameraent.origin, undefined, contentoverride);
  airfrac = airtrace["fraction"];
  groundfrac = groundtrace["fraction"];
  var_1e1b800543e6488e = 0.11;

  if(airfrac < 1) {
    if(airfrac - 0.22 > 0) {
      wait airfrac - 0.22;
    }

    holdtime = var_9a9419731e646a41 - airfrac - groundfrac + var_1e1b800543e6488e;
    thread function_3ef6b8b454abe424(0.1, holdtime, 0.25);
  }
}

function function_285b7a25ce7f30db(cameraent) {
  self endon(#"use_ti_spawn");
  self endon(#"tacinsert_destroyed");
  self endon(#"force_spawn");
  self endon(#"use_normal_spawn");
  self endon(#"joined_team");
  self endon(#"joined_spectators");
  counter = 0;
  var_371529f81065bcf3 = getdvarint(@ "hash_96cda220c7b9c3b8", 50);
  var_7a37b873fd5897f1 = getdvarfloat(@ "hash_a7b33246bb4a88ce", 5);
  var_fa32e137cc9dd41e = var_371529f81065bcf3 / 2;
  offset = 0;

  while(true) {
    if(counter == 0) {
      offset = var_fa32e137cc9dd41e;
    } else {
      offset = var_371529f81065bcf3;

      if(counter % 2 == 1) {
        offset *= -1;
      }
    }

    if(!isDefined(cameraent)) {
      return;
    }

    destination = cameraent.origin + anglestoright(cameraent.angles) * offset;
    cameraent moveTo(destination, counter == 0 ? var_7a37b873fd5897f1 / 2 : var_7a37b873fd5897f1, 0.25, 0.25);

    while(distancesquared(cameraent.origin, destination) > 0.5) {
      waitframe();
    }

    counter++;
  }
}

function function_3ef6b8b454abe424(var_18c45282e4d29bc6, holdtime, var_d6b515d704706460) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!isDefined(var_18c45282e4d29bc6)) {
    var_18c45282e4d29bc6 = 0;
  }

  if(!isDefined(holdtime)) {
    holdtime = 0;
  }

  if(!isDefined(var_d6b515d704706460)) {
    var_d6b515d704706460 = 0.5;
  }

  fadeval = 0;
  totalframes = int(floor(var_18c45282e4d29bc6 / level.framedurationseconds));
  currentframe = 0;

  while(currentframe <= totalframes) {
    if(totalframes == 0) {
      break;
    }

    fadeval = currentframe / totalframes;
    self setclientomnvar("ui_world_fade", fadeval);
    currentframe++;
    waitframe();
  }

  self.var_fd88460f03feb34a = 1;

  if(holdtime > 0) {
    wait holdtime;
  }

  totalframes = int(ceil(var_d6b515d704706460 / level.framedurationseconds));
  currentframe = 0;
  fadeval = 1;

  while(currentframe <= totalframes) {
    fadeval = (totalframes - currentframe) / totalframes;
    self setclientomnvar("ui_world_fade", fadeval);
    currentframe++;
    waitframe();
  }
}

function tacinsert_createspawncamera() {
  spawndirection = anglestoup(self.setspawnpoint.angles);
  var_f5c1f3f946c98f8a = getdvarint(@ "hash_2ace60ec27da45be", 50);
  upoffset = getdvarint(@ "hash_27a03e1f75a3fdda", 2000);
  var_aa9ed90f642ab310 = self.setspawnpoint.origin + spawndirection * var_f5c1f3f946c98f8a + (0, 0, 1) * upoffset;
  spawncameraangles = vectortoangles(self.setspawnpoint.origin - var_aa9ed90f642ab310);
  cameraent = spawn("script_model", var_aa9ed90f642ab310);
  cameraent setModel("tag_origin");
  cameraent.angles = spawncameraangles;
  return cameraent;
}

function function_882181014a63af0d(timeout) {
  self endon(#"tacinsert_destroyed");
  self endon(#"force_spawn");
  self endon(#"use_normal_spawn");
  wait timeout;
  self.ti_timer = timeout;
  self notify(#"use_ti_spawn");
}

function function_ac331d3e119a59f2() {
  self endon(#"tacinsert_destroyed");
  self endon(#"force_spawn");
  self endon(#"use_ti_spawn");
  timeheld = 0;
  timeelapsed = 0;

  while(self useButtonPressed()) {
    waitframe();
  }

  while(isDefined(self)) {
    timeelapsed += level.framedurationseconds;

    if(self useButtonPressed()) {
      timeheld += level.framedurationseconds;
      self setclientomnvar("ui_exit_progress", timeheld / 0.45);

      if(timeheld > 0.45) {
        self notify(#"use_normal_spawn");
        self.ti_timer = timeelapsed;
        return;
      }
    } else if(timeheld > 0) {
      timeheld -= level.framedurationseconds;
      self setclientomnvar("ui_exit_progress", timeheld / 0.45);

      if(timeheld <= 0) {
        timeheld = 0;
      }
    }

    waitframe();
  }
}

function function_263b4dec4386010b(origin, angles) {
  baseangles = angles;
  angstep = 30;
  maxsteps = 360 / angstep;
  stepcount = 0;
  var_e6a0bdc68d45c2f4 = 1;
  cameradistance = getdvarint(@ "hash_984d01a22fdb9767", 50);
  testvec = undefined;
  camerapos = origin;
  cameraangles = angles;
  radius = 2;

  while(stepcount < maxsteps) {
    if(stepcount == 0) {
      testvec = anglesToForward(baseangles);
      stepcount++;
    } else {
      testvec = anglesToForward(baseangles + (0, (var_e6a0bdc68d45c2f4 ? angstep : angstep * -1) * stepcount, 0));
      var_e6a0bdc68d45c2f4 = !var_e6a0bdc68d45c2f4;

      if(var_e6a0bdc68d45c2f4) {
        stepcount++;
      }
    }

    tracestart = origin + (0, 0, 2);
    var_9442577a31dd6173 = getdvarfloat(@ "hash_9e4c984d178a39ed", 0.75);
    var_fb47758d5e67cd2e = getdvarfloat(@ "hash_6a4a8ac28728f9ec", 0.5);
    traceend = origin + testvec * cameradistance * var_9442577a31dd6173 + (0, 0, cameradistance * var_fb47758d5e67cd2e);
    trace = trace::sphere_trace(tracestart, traceend, radius, [self.setspawnpoint], undefined, 1);
    hitpos = trace["position"];

    if(trace["fraction"] > 0.99) {
      camerapos = hitpos;
      cameraangles = vectortoangles(vectorNormalize(origin - camerapos));
      break;
    }
  }

  cameraent = spawn("script_model", camerapos);
  cameraent setModel("tag_player");
  cameraent.angles = cameraangles;
  return cameraent;
}

function tacinsert_updatedestroyusability(player) {
  if(!isDefined(player)) {
    return;
  }

  if(!isDefined(self)) {
    return;
  }

  if(self.isdestroyed) {
    return;
  }

  isenemy = player_utility::playersareenemies(self.owner, player);

  if(isenemy) {
    self enableplayeruse(player);
    return;
  }

  self disableplayeruse(player);
}

function tacinsert_empapplied(data) {
  attacker = data.attacker;
  self notify(#"hash_59d20f63d8740ef8", attacker);
  tacinsert_givepointsfordeath(attacker, 1);
  thread tacinsert_destroy(1);
}

function tacinsert_givepointsfordeath(attacker, fromemp) {
  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread killstreaks::givescorefordestroyedtacinsert(fromemp);
    self.owner thread dialog::leaderdialogonplayer("ti_destroyed", undefined, undefined, self.origin);
  }
}

function function_9f6372bc2a81e44d(grenade, starttracepos, endtracepos) {
  validsurface = 1;
  radius = 14;
  ignoreent = [self, grenade];
  contentoverride = trace::create_contents(0, 1, 1, 1, 1, 1, 1, 1, 1);
  traceresult = trace::sphere_trace(starttracepos, endtracepos, radius, ignoreent, contentoverride, 1);

  if(isDefined(traceresult)) {
    if(isDefined(traceresult["hittype"]) && traceresult["hittype"] != "hittype_none") {
      surfacetype = traceresult["surfacetype"];

      if(isDefined(surfacetype) && surfacetype != "surftype_none") {
        surfacetype = traceresult["surfacetype"];

        if(surfacetype == "surftype_glass_pane") {
          validsurface = 0;
        }
      }

      ent = traceresult["entity"];

      if(isDefined(ent)) {
        istrain = utility::function_c88d082fda96f51b(ent);

        if(ent vehicle::is_vehicle() && !istrain) {
          validsurface = 0;
        }

        var_ff0e1289702098c3 = getdvarint(@ "hash_956f65ae92f862e", 1);

        if(!var_ff0e1289702098c3 && istrain) {
          validsurface = 0;
        }

        if(getdvarint(@ "hash_9b8b6a0216965e80", 1) == 1 && self.isinsideelevator) {
          validsurface = 0;
        }

        if(isDefined(ent.classname)) {
          switch (ent.classname) {
            case #"hash_81903cb95a447b8c":
            case #"hash_e224d0b635d0dadd":
              validsurface = 0;
              break;
            case #"hash_3872eb7d97592cac":
              if(isDefined(ent.crate)) {
                validsurface = 0;
              }

              break;
          }
        }
      }
    }
  }

  return istrue(validsurface);
}

function function_bb671cb7dccbdb4e() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  var_215487f7c2a7fef9 = getdvarint(@ "hash_3ab7920059d1179a", 1);

  if(var_215487f7c2a7fef9 == 0) {
    return;
  }

  if(level.isgroundwarinfected || game_utility::isinfectedgametype()) {
    if(level.infectedtactical == "equip_tac_insert") {
      equipment_mp::giveequipment(level.infectedtactical, "secondary");
    }

    return;
  }

  thread supers_mp::refundsuper();
}

function function_a4ebfb83ec0621b9(callbackfunction) {
  self.elevatordoorsclosecallback = callbackfunction;
}

function private function_b4190a35039fd46e(tac_insert, var_6601a88d4996f1dc) {
  if(!isDefined(tac_insert.challengedata)) {
    tac_insert.challengedata = {};
  }

  if(!isDefined(tac_insert.challengedata.var_6a4ef82c9fb1fcf9)) {
    tac_insert.challengedata.var_6a4ef82c9fb1fcf9 = [];
  }

  tac_insert.challengedata.var_6a4ef82c9fb1fcf9 = arraycombineunique(tac_insert.challengedata.var_6a4ef82c9fb1fcf9, [#"hash_44e0797641b53240"]);
  var_d688e00f6cfaa9e5 = {
    #var_5d07cd20f83ad137: "super_tac_insert", #var_36b1322197cbf723: tac_insert, #var_6601a88d4996f1dc: var_6601a88d4996f1dc
  };
  callback::callback(#"hash_bbc970d30d9a0c9b", var_d688e00f6cfaa9e5);
}