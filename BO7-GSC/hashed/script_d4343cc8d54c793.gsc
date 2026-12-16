/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_d4343cc8d54c793.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_2d7afcaab397c334;
#using script_3c8ea7f78632414c;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_6549c4611bbb9960;
#using scripts\mp\common\equipment\flash_grenade.gsc;
#using script_762e73cd6088bff;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\equipment_interact;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\loot\common_item;
#using scripts\mp\outofbounds;
#using scripts\mp\rank;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\supers;
#using scripts\mp\telemetry_mp;
#using scripts\mp\weapons;

#namespace combat_hologram;

function private autoexec main() {
  level callback::add(#"register_super", &function_651e7b335b4f4805);
}

function function_651e7b335b4f4805(params) {
  if(!isDefined(level.superglobals.staticsuperdata["super_combat_hologram"].bundle)) {
    return;
  }

  supers_mp::function_48aaa60b2ce7b8a1("super_combat_hologram", &function_582af21e79220c4e, &function_4991f73438496833, &function_871cceab1af15a6a, undefined, undefined, undefined, undefined, &function_fb661ca00e3caa76);
  weapons::registerusedcallback("combat_hologram", &function_246e92bc144211ca);
  level callback::add(#"hash_2709fd1dd4cef88d", &function_38cf8364e4d8e652);
  level callback::add(#"hash_eb54ccc016130a88", &function_6d7acbafb1f4d32d);
  level callback::add(#"player_disconnect", &function_a46633bdee965a65);
  utility::registersharedfunc(#"combat_hologram", #"hack", &function_6f0c74ff1846dde);

  if(!isDefined(level.var_fac89da8d0c9e82f)) {
    level.var_fac89da8d0c9e82f = [];
  }

  var_1f3d0fa875f80f72 = level.superglobals.staticsuperdata["super_combat_hologram"].bundle.var_43e80329a9a3fa13;

  if(weaponexists(var_1f3d0fa875f80f72)) {
    weaponrootname = getweaponrootstring(var_1f3d0fa875f80f72);
  }

  if(weaponrootname) {
    var_7134bc8346073af3 = weapon::buildweapon(weaponrootname);
  }

  if(isweapon(var_7134bc8346073af3) && !isnullweapon(var_7134bc8346073af3)) {
    level.var_45e605ee1bcfe0f5 = var_7134bc8346073af3;
  }

  setdevdvarifuninitialized(@ "hash_cd5d60a88e91cfee", 0, 0, 1);

  thread function_11477fda3d7e5956();
}

function function_11477fda3d7e5956() {
  utility::flag_wait("equipment_initialized");
  bundle = level.equipment.table["equip_combat_hologram"].bundle;

  if(!bundle.equipmentinteractions) {
    return;
  }

  utility::registersharedfunc(getxhash("equip_combat_hologram"), #"interactdisable", &function_dcc1fb830fc5f6e);
  utility::registersharedfunc(getxhash("equip_combat_hologram"), #"interactenable", &function_1b370507dd7e53e5);
  utility::registersharedfunc(getxhash("equip_combat_hologram"), #"interactdestroy", &function_a1760bfbab69a563);
}

function function_dcc1fb830fc5f6e(data) {
  function_f2fdd019aa1d97a6(self);
}

function function_1b370507dd7e53e5(data) {
  function_655bd8caffa5d850(self);
}

function function_582af21e79220c4e() {
  if(!isDefined(self.var_6a2d9548aeda69ae)) {
    self.var_6a2d9548aeda69ae = [];
  }

  bundle = level.superglobals.staticsuperdata["super_combat_hologram"].bundle;

  if(bundle.var_c7709714d768097c && supers_mp::function_d45945781d29204a("super_combat_hologram", bundle.var_c7709714d768097c)) {
    self.var_6a2d9548aeda69ae["super_combat_hologram"] = 1;
    multiplier = bundle.var_95d092921525ae5e ?? 1.2;
    perk::giveperk("specialty_faster_field_upgrade");
    val::set("super_combat_hologram", "field_upgrade_recharge_mult", multiplier);
    return;
  }

  self.var_6a2d9548aeda69ae["super_combat_hologram"] = 0;
}

function function_4991f73438496833() {
  if(self.var_6a2d9548aeda69ae["super_combat_hologram"]) {
    val::reset("super_combat_hologram", "field_upgrade_recharge_mult");
    perk::removeperk("specialty_faster_field_upgrade");
  }

  self.var_6a2d9548aeda69ae["super_combat_hologram"] = undefined;
}

function function_871cceab1af15a6a() {
  self endon(#"death_or_disconnect");
  results = utility::function_61754ffd8e0a4959(5, "combat_holo_deploy_success", "combat_holo_deploy_failed");
  result = results["message"];
  return result == "combat_holo_deploy_success";
}

function function_fb661ca00e3caa76(super) {
  superowner = super.owner;
  superowner supers_mp::function_8cb3b4861e05f17(super.superref, super.ammo, super.timeremaining);
  superowner br_pickups::forcegivesuper("super_combat_hologram", 1, 0, 0, 0);
  super supers_mp::function_e2c263f3ee5d2d92(super.damagetaken, super.bundle.var_ead9bcfecbd8c1a, super.ammo);
  level thread common_item::function_e8dfe5e68a7a03b4(superowner, supers_mp::function_5ffd3dfa9cc1e8de("super_combat_hologram"));
  superowner thread supers_mp::function_5c28588f733c7388(super.timeremaining, super.bundle.var_ead9bcfecbd8c1a);
  super thread function_a1760bfbab69a563(undefined, 1);
  return true;
}

function function_9af7e665ed29a13f() {
  thread function_a1760bfbab69a563(undefined, 1);
}

function function_246e92bc144211ca(CombatHolo) {
  CombatHolo endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended", #"round_end");
  CombatHolo.var_20fb6d9e02a1d35 = 1;
  CombatHolo.var_b5ff937ea7459936 = &function_ad6eb827fa7fbd;
  CombatHolo.superref = "super_combat_hologram";

  if(self.CombatHolo) {
    self.CombatHolo thread function_a1760bfbab69a563(undefined, 0);
  }

  CombatHolo thread equipment_mp::function_81b73085ebfc1bd(&function_9af7e665ed29a13f);
  CombatHolo.var_30656af96b2ac2a4 = [];
  CombatHolo.add_buff = &add_buff;
  CombatHolo.remove_buff = &remove_buff;
  CombatHolo waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, hitvelocity, position, hitnormal);
  utility::callsharedfunc(#"hash_a4329d0012f0accf", #"hash_b50f0f1668fc8491", CombatHolo, stuckto);
  axis = anglestoaxis(CombatHolo.angles);
  axis["forward"] = rotatepointaroundvector(axis["up"], axis["forward"], 90);
  axis["right"] = rotatepointaroundvector(axis["up"], axis["right"], 90);
  newangles = axistoangles(axis["forward"], axis["right"], axis["up"]);
  CombatHolo.angles = newangles;
  utility::function_969f9f5596dba07a(CombatHolo, &function_a1760bfbab69a563);

  if(!function_a610c535c5dc1ea2(stuckto) || CombatHolo outofbounds::istouchingoobtrigger() || CombatHolo equipment_mp::function_c2a3ca0d571472a3()) {
    CombatHolo thread function_a1760bfbab69a563(undefined, 1);
    self notify(#"combat_holo_deploy_failed");
    return;
  }

  self notify(#"combat_holo_deploy_success");

  if(isent(stuckto) && stuckto ismovingplatform()) {
    CombatHolo linkTo(stuckto);
  }

  self.CombatHolo = CombatHolo;
  level.var_fac89da8d0c9e82f[CombatHolo getentitynumber()] = CombatHolo;
  CombatHolo setscriptablepartstate(#"visibility", #"show", 0);
  CombatHolo.issuper = 1;
  CombatHolo.superref = "super_combat_hologram";
  CombatHolo.owner = self;
  CombatHolo.team = self.team;
  CombatHolo.bundle = level.superglobals.staticsuperdata["super_combat_hologram"].bundle;
  CombatHolo.superid = CombatHolo.bundle.id;
  CombatHolo setentityowner(self);
  CombatHolo setotherent(self);
  CombatHolo function_28bf72d5a6dace11((0, CombatHolo.owner.angles[1], 0));
  weapons::onequipmentplanted(CombatHolo, "equip_combat_hologram", &function_a1760bfbab69a563);

  if(!CombatHolo.invulnerable) {
    CombatHolo function_bf8ef04e771fcdbc();
    CombatHolo sentientpoolmanager::registersentient("Tactical_Static", CombatHolo.owner);
  }

  CombatHolo callback::add(#"hash_a4b2d4dcbb4cda95", &function_12f7e3a1c915cc4d);
  CombatHolo namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(CombatHolo, &function_6d782c4afe079c98);
  CombatHolo.empremovecallback = &function_94670a06c46124d1;
  utility::callsharedfunc(#"jamming_system", #"hash_ca0042e3cac99672", CombatHolo, &function_f2fdd019aa1d97a6, &function_655bd8caffa5d850);
  CombatHolo.var_2764df4e5bece7e4 = CombatHolo function_6fb0602e3daaef27();

  if(CombatHolo.var_2764df4e5bece7e4) {
    CombatHolo thread function_e0dec82b884dc166();
    CombatHolo function_4d84a6523c59bb8a();
    CombatHolo.decoy thread function_46e531d5690b2d47(1);
    CombatHolo.var_c3c4d711e69d5ab9 = 1;
  }

  if(CombatHolo.var_7568cab78e4268cc || CombatHolo.var_2764df4e5bece7e4) {
    if(isDefined(CombatHolo.var_ad4eb9f85798b7a7)) {
      CombatHolo entityheadicons::setheadicon_deleteicon(CombatHolo.var_ad4eb9f85798b7a7);
    }

    CombatHolo.var_ad4eb9f85798b7a7 = undefined;

    if(isDefined(CombatHolo.var_505a6bc6f580454c)) {
      CombatHolo entityheadicons::setheadicon_deleteicon(CombatHolo.var_505a6bc6f580454c);
    }

    CombatHolo.var_505a6bc6f580454c = CombatHolo function_72a1bd67cc9bf1b8();
  } else {
    CombatHolo thread function_de660d0273d87c86(self);
  }

  if(CombatHolo.bundle.var_bead9b1c34058722) {
    var_aacb78da5016573c = CombatHolo.bundle.var_9d83d7a2c4169a01 ?? 0.3;
    destroyrange = CombatHolo.bundle.var_d698fcfe464f1b17 ?? 128;
    hintstring = CombatHolo.bundle.var_dfc5df4b445d78b1 ?? &"super_mp/destroy_super";
    CombatHolo thread equipment_interact::function_226793772d245e96(var_aacb78da5016573c, destroyrange, hintstring, CombatHolo.team);
  }

  CombatHolo thread function_3e061898a6ca42a9(self);
  CombatHolo function_128475e3ddbe758e(self);
  CombatHolo utility::callsharedfunc(#"threatbias", #"hash_a1bb26444c471b10", CombatHolo);

  if(CombatHolo.bundle.var_67296742aaa265f9) {
    CombatHolo thread supers_mp::function_24bd67c384c2e606(CombatHolo.bundle.var_ead9bcfecbd8c1a);
    CombatHolo thread supers_mp::function_3a21005bdaf91ac2(CombatHolo.bundle);
  }
}

function function_a610c535c5dc1ea2(var_20da6e5e207349a) {
  if(isent(var_20da6e5e207349a) && var_20da6e5e207349a vehicle::is_vehicle() && !level.superglobals.staticsuperdata["super_combat_hologram"].bundle.var_748c9f912bd90890) {
    return false;
  }

  return true;
}

function function_128475e3ddbe758e(ownerplayer) {
  var_9d11534ddcd153c5 = {
    #var_510021432bebbe7b: self getentitynumber(), #weaponobj: self.weapon_object, #var_1a6c7de4dc0d7c23: 0, #ownerplayer: ownerplayer
  };
  thread function_a504d57870a93f2(var_9d11534ddcd153c5);
}

function function_a504d57870a93f2(var_9d11534ddcd153c5) {
  level endon(#"game_ended", #"round_end");
  self endon(#"death");

  while(true) {
    self waittill(#"hash_a981377deaf648f3", victim);
    victim thread function_6864379a8124b546(var_9d11534ddcd153c5, gettime());
    victim thread function_f06e375e645ec30c(var_9d11534ddcd153c5, victim);
  }
}

function function_f06e375e645ec30c(var_9d11534ddcd153c5, victim) {
  level endon(#"game_ended", #"round_end");
  self endon(#"disconnect");
  var_510021432bebbe7b = var_9d11534ddcd153c5.var_510021432bebbe7b;
  var_169b25c57f1b2336 = var_9d11534ddcd153c5.weaponobj;
  telemetry_mp::function_594cbdc6a4d8098a(victim, var_9d11534ddcd153c5.ownerplayer, var_169b25c57f1b2336, var_510021432bebbe7b);
  thread telemetry_mp::function_c66882927ed29e53(victim, var_169b25c57f1b2336, var_510021432bebbe7b, 7);
}

function function_6864379a8124b546(var_9d11534ddcd153c5, var_7a2d35b57eae93c9) {
  level endon(#"game_ended", #"round_end");
  self endon(#"disconnect");
  self waittill(#"death");
  var_4d52a2390f216919 = var_9d11534ddcd153c5.ownerplayer;

  if(self.attacker == var_4d52a2390f216919) {
    if(self.attacker.modifiers["wasTricked"]) {
      var_9d11534ddcd153c5.var_1a6c7de4dc0d7c23++;

      if(var_9d11534ddcd153c5.var_1a6c7de4dc0d7c23 == 2) {
        var_4d52a2390f216919 thread points::doscoreevent(#"combat_holo_catfish", var_9d11534ddcd153c5.weaponobj);
      }
    }
  }
}

function function_de660d0273d87c86(owner, showheadicon = 1) {
  self notify(#"hash_a72079c151dc4640");
  self endon(#"hash_a72079c151dc4640");

  if(!(isDefined(self) && isDefined(owner)) || self.var_918f5731d316cbc) {
    return;
  }

  self endon(#"death");
  level endon(#"game_ended", #"round_end");
  owner endon(#"disconnect");
  self endon(#"hash_11081dcf02bd8cab");
  thread function_28a1be9b590503d5();

  if(self.triggervolume && !self.triggervolume.var_8d0020d46c3e06b8) {
    self.decoy thread function_b3081550a6f4d862();
  }

  bundle = level.superglobals.staticsuperdata["super_combat_hologram"].bundle;
  delaytime = bundle.var_ca33da63f2aba3bd ?? 0;
  wait delaytime;
  self notify(#"hash_739087185a2a7bf9");

  if(isDefined(self.var_ad4eb9f85798b7a7)) {
    entityheadicons::setheadicon_deleteicon(self.var_ad4eb9f85798b7a7);
  }

  if(showheadicon) {
    imageoverride = self.var_30656af96b2ac2a4.size > 0 ? self.bundle.buffedheadicon : undefined;
    self.var_ad4eb9f85798b7a7 = entityheadicons::setheadicon_fieldupgrade(self, imageoverride);
  }

  if(isDefined(self.var_505a6bc6f580454c)) {
    entityheadicons::setheadicon_deleteicon(self.var_505a6bc6f580454c);
  }

  if(showheadicon) {
    self.var_505a6bc6f580454c = function_72a1bd67cc9bf1b8();
  }

  if(bundle.var_e36b84555e7df1d3 && owner supers_mp::function_d45945781d29204a("super_combat_hologram", bundle.var_e36b84555e7df1d3)) {
    self.decoy thread function_ef46303028fba0fe();
  }
}

function private function_3e061898a6ca42a9(owner) {
  self notify(#"hash_23fc42815473c7a3");
  self endon(#"hash_23fc42815473c7a3");
  self endon(#"death");
  owner endon(#"disconnect");
  self endon(#"hash_11081dcf02bd8cab");
  lifetime = self.var_71ef7a5805150f86 ?? self.bundle.var_ead9bcfecbd8c1a ?? 0;

  if(lifetime == 0) {
    level utility::waittill_any("game_ended", "round_end");
  } else {
    level utility::waittill_any_timeout(lifetime, "game_ended", "round_end");
  }

  if(self) {
    function_a1760bfbab69a563(undefined, 0);
  }
}

function function_28bf72d5a6dace11(var_bbbf0b9300a12c7a, var_beeec41193f50549 = 1, skinoverride = undefined, var_8d46d13edeada490 = undefined, var_bba1a181899c8b7a = undefined, weaponoverride = undefined, var_ab480b4eb2caa474 = undefined, showheadicon = 1) {
  CombatHolo = self;
  player = self.owner;
  var_e37decb7880dc140 = CombatHolo isscriptable() ? CombatHolo gettagorigin("tag_base") : CombatHolo.origin;
  CombatHolo.decoy = spawn("script_model", var_e37decb7880dc140);
  bundle = level.superglobals.staticsuperdata["super_combat_hologram"].bundle;
  skinname = skinoverride ?? player.operatorcustomization.skinref;
  assert(bundle.var_650fafb5bf403e5c, "<dev string:x24>");
  CombatHolo.decoy function_ce21f4102d5d17f6(skinname, bundle.var_650fafb5bf403e5c);
  CombatHolo.decoy function_5240ca87211d537e();
  CombatHolo.decoy.var_aa82c7f64e626133 = 1;
  CombatHolo.decoy.team = player.team;
  CombatHolo.decoy.owner = player;
  CombatHolo.decoy setentityowner(player);
  CombatHolo.decoy setotherent(player);
  CombatHolo.decoy.grenadeowner = CombatHolo;
  CombatHolo.decoy.angles = var_bbbf0b9300a12c7a;
  var_b9cf6ef6b832c3c2 = CombatHolo isscriptable() ? "tag_base" : "tag_origin";
  CombatHolo.decoy linkTo(CombatHolo, var_b9cf6ef6b832c3c2);
  weaponobj = weaponoverride ?? level.var_45e605ee1bcfe0f5;

  if(!weaponobj) {
    gamemodebundle = getgamemodescriptbundle();

    if(gamemodebundle.weaponlist) {
      weaponlistbundle = getscriptbundle(gamemodebundle.weaponlist);
      var_907cbe52a4f7eced = weaponlistbundle.defaultprimaryweapon;

      if(var_907cbe52a4f7eced) {
        weaponrootname = getscriptbundlefieldvalue(getxhashasset("weapondata:" + var_907cbe52a4f7eced), #"ref") ?? var_907cbe52a4f7eced ?? "none";
      } else {
        weaponrootname = "none";
      }

      weaponobj = weapon::buildweapon(weaponrootname);

      if(isweapon(weaponobj) && !isnullweapon(weaponobj)) {
        level.var_45e605ee1bcfe0f5 = weaponobj;
      }
    }
  }

  if(isweapon(weaponobj) && !isnullweapon(weaponobj)) {
    weaponent = spawn("script_weapon", CombatHolo.decoy.origin, 0, 0, weaponobj);
    weaponent makeunusable();
    weaponent linkTo(CombatHolo.decoy, "j_gun", (0, 0, 0), (0, 0, 0));
    CombatHolo.decoy.weaponent = weaponent;
  } else {
    assertmsg("<dev string:x63>");
  }

  if(player getstance() == "crouch") {
    assert(bundle.var_fa16205775935d5e, "<dev string:xa0>");
    var_d0e7b3e5f7755989 = var_bba1a181899c8b7a ?? removesubstr(bundle.var_fa16205775935d5e.name, "@sbundle");
    CombatHolo.decoy scriptmodelplayanim(var_d0e7b3e5f7755989, "combatHolo_notify");
    CombatHolo.decoy.spawnedtype = 1;
  } else {
    assert(bundle.var_91710ac1896fd3ba, "<dev string:xe2>");
    var_63239cf8ec75e917 = var_8d46d13edeada490 ?? removesubstr(bundle.var_91710ac1896fd3ba.name, "@sbundle");
    CombatHolo.decoy scriptmodelplayanim(var_63239cf8ec75e917, "combatHolo_notify");
    CombatHolo.decoy.spawnedtype = 0;
  }

  CombatHolo.decoy.var_78e27236c1491e1f = spawn("script_model", var_e37decb7880dc140);
  assert(bundle.var_4cba468ac777af58, "<dev string:x123>");
  CombatHolo.decoy.var_78e27236c1491e1f setModel(bundle.var_4cba468ac777af58);
  CombatHolo.decoy.var_78e27236c1491e1f.team = player.team;
  CombatHolo.decoy.var_78e27236c1491e1f.owner = player;
  CombatHolo.decoy.var_78e27236c1491e1f setentityowner(player);
  CombatHolo.decoy.var_78e27236c1491e1f setotherent(player);
  CombatHolo.decoy.var_78e27236c1491e1f linkTo(CombatHolo.decoy, "tag_origin", (0, 0, 0), (0, 0, 0));
  CombatHolo.decoy thread function_f4d9cb4623219410();
  CombatHolo function_7fb88a403ed43138(var_ab480b4eb2caa474, showheadicon);

  if(var_beeec41193f50549) {
    CombatHolo.decoy function_493086e37a3370dd();
  }

  if(utility::issharedfuncdefined(#"combat_hologram", #"hash_b849ff3525b658f1")) {
    var_1dacf53663e63f6c = utility::getsharedfunc(#"combat_hologram", #"hash_b849ff3525b658f1");
    CombatHolo.decoy.var_cc208bbfff8ff140 = zombie_attractor_manager::add_attractor(CombatHolo.decoy, undefined, 128, 1, undefined, var_1dacf53663e63f6c);
    var_94b0d41c57e93c3d = CombatHolo.decoy.spawnedtype == 1 ? 48 : 64;
    zombie_attractor_manager::function_a2aab3762aaa055f(CombatHolo.decoy.var_cc208bbfff8ff140, CombatHolo.decoy.origin + (0, 0, var_94b0d41c57e93c3d / 2), (16, 16, var_94b0d41c57e93c3d / 2), CombatHolo.decoy.angles);
    CombatHolo.decoy thread function_3d9b9c7406cc251d();
    CombatHolo.decoy thread function_c1baf4650534f732();
  }
}

function private function_3d9b9c7406cc251d() {
  self waittill(#"death");
  zombie_attractor_manager::remove_attractor(self.var_cc208bbfff8ff140);
}

function private function_c1baf4650534f732() {
  self endon(#"death");
  hitstokill = self.grenadeowner.bundle.var_418d0de0fe719d04 ?? 5;

  for(hitcount = 0; hitcount < hitstokill; hitcount++) {
    self waittill(#"hash_68387e7b9e2202cb");
  }

  if(self.grenadeowner) {
    self.grenadeowner thread function_a1760bfbab69a563(undefined, 0);
  }
}

function private function_493086e37a3370dd() {
  bundle = level.superglobals.staticsuperdata["super_combat_hologram"].bundle;
  assert(bundle.var_316f7cc32e16930d && bundle.var_2110de22336f1e4e, "<dev string:x161>");
  var_941cd5c5cc5448ca = self.grenadeowner.team ?? self.owner.team;

  if(!isDefined(self.var_a5a8615f53766fa9)) {
    self.var_a5a8615f53766fa9 = outline::outlineenableforteam(self, var_941cd5c5cc5448ca, bundle.var_316f7cc32e16930d, "equipment");
  }

  if(!isDefined(self.var_ce66719dd1aaa231)) {
    self.var_ce66719dd1aaa231 = outline::outlineenableforteam(self.weaponent, var_941cd5c5cc5448ca, bundle.var_316f7cc32e16930d, "equipment");
  }

  enemyteams = team_utility::getenemyteams(var_941cd5c5cc5448ca);

  if(!isDefined(self.var_262974bc36aa2c8a)) {
    self.var_262974bc36aa2c8a = outline::function_6901ecad424487e8(self, enemyteams, bundle.var_2110de22336f1e4e, "equipment");
  }

  if(!isDefined(self.var_c6a5b26e87c0be52)) {
    self.var_c6a5b26e87c0be52 = outline::function_6901ecad424487e8(self.weaponent, enemyteams, bundle.var_2110de22336f1e4e, "equipment");
  }
}

function function_7fb88a403ed43138(radiusoverride = undefined, showheadicon = 1) {
  radius = radiusoverride ?? self.bundle.var_6528ae7425ee84af ?? 40;
  height = self.decoy.spawnedtype == 1 ? 48 : 64;
  self.triggervolume = spawn("trigger_radius", self.origin, 0, radius, height);
  self.triggervolume.owner = self.owner;
  self.triggervolume.grenadeowner = self;
  self.triggervolume enablelinkTo();
  var_b9cf6ef6b832c3c2 = self isscriptable() ? "tag_base" : "tag_origin";
  self.triggervolume linkTo(self, var_b9cf6ef6b832c3c2, (0, 0, 0), (0, 0, 0));
  self.triggervolume setentityowner(self.owner);
  self.triggervolume setotherent(self.owner);
  self.triggervolume thread function_289695cc2b5d54ef(showheadicon);

  thread function_f8d3fcace9e2fab4(radius, height);
}

function private function_f8d3fcace9e2fab4(radius, height) {
  self notify(#"hash_9f58dd49ef56d0a4");
  self endon(#"hash_9f58dd49ef56d0a4");
  self endon(#"death");
  self.owner endon(#"disconnect");
  level endon(#"game_ended", #"round_end");
  upvector = vectorNormalize(anglestoup(self.angles)) * height;

  while(true) {
    if(getdvarint(@ "hash_cd5d60a88e91cfee") == 1) {
      cylinder(self.origin, self.origin + upvector, radius, (1, 1, 0), 0);
    }

    waitframe();
  }
}

function private function_6fb0602e3daaef27() {
  if(!self.decoy) {
    return false;
  }

  if(outofbounds::ispointinoutofbounds(self.origin, self.team)) {
    return true;
  }

  if(self.var_e296b7ab52cd76c7 && gettime() - self.var_e296b7ab52cd76c7 < 300) {
    return false;
  }

  self.var_e296b7ab52cd76c7 = gettime();
  tracestartoffset = 10;
  traceradius = 0.3;
  var_94b0d41c57e93c3d = self.decoy.spawnedtype == 1 ? 48 : 64;
  var_9f4d680e7366eedb = var_94b0d41c57e93c3d - tracestartoffset;
  tracestartpos = self.origin + (0, 0, 1) * tracestartoffset;
  traceendpos = tracestartpos + (0, 0, 1) * var_9f4d680e7366eedb;
  tracecontent = trace::create_contents(0, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 0);
  ignorelist = [self, self.decoy, self.owner, self.decoy.weaponent];
  traceback = trace::sphere_trace(tracestartpos, traceendpos, traceradius, ignorelist, tracecontent);

  if(getdvarint(@ "hash_cd5d60a88e91cfee") == 1) {
    utility::draw_capsule(tracestartpos, traceradius, 0, (0, 0, 0), (1, 0, 0), undefined, int(1000));
    utility::draw_capsule(traceendpos, traceradius, 0, (0, 0, 0), (0, 1, 0), undefined, int(1000));
  }

  if(traceback["hittype"] != "hittype_none" && isDefined(traceback["entity"])) {
    traceent = traceback["entity"];

    if(isPlayer(traceent)) {
      return false;
    }

    if(self.bundle.var_748c9f912bd90890 && traceent vehicle::is_vehicle() && self islinked() && self getlinkedparent() == traceent) {
      return false;
    }

    return true;
  }

  return false;
}

function private function_289695cc2b5d54ef(showheadicon = 1) {
  self notify(#"hash_898867acb5272e6e");
  self endon(#"hash_898867acb5272e6e");
  self endon(#"death");
  self.owner endon(#"disconnect");
  level endon(#"game_ended", #"round_end");

  while(true) {
    self waittill(#"trigger", ent);

    if(ent vehicle::is_vehicle() && self.grenadeowner getlinkedparent() != ent) {
      if(self.grenadeowner function_6fb0602e3daaef27()) {
        self.grenadeowner thread function_a1760bfbab69a563(undefined, 1);
      }

      continue;
    }

    if(isPlayer(ent) && isDefined(self.grenadeowner) && !self.grenadeowner.var_7568cab78e4268cc) {
      if(self.grenadeowner.var_2764df4e5bece7e4) {
        continue;
      }

      if(isDefined(self.grenadeowner.decoy)) {
        self.grenadeowner thread function_e0dec82b884dc166();
        self.grenadeowner.decoy thread function_46e531d5690b2d47();
        self.var_8d0020d46c3e06b8 = 1;

        if(isDefined(self.grenadeowner.var_ad4eb9f85798b7a7)) {
          entityheadicons::setheadicon_deleteicon(self.grenadeowner.var_ad4eb9f85798b7a7);
        }

        self.grenadeowner.var_ad4eb9f85798b7a7 = undefined;

        if(isDefined(self.owner) && self.owner != ent && player_utility::playersareenemies(self.owner, ent)) {
          self.grenadeowner.decoy thread function_2170ea7264e10277(ent);
        } else if(self.grenadeowner.decoy.var_78e27236c1491e1f) {
          if(self.grenadeowner.decoy.var_78e27236c1491e1f getscriptablepartstate(#"hitreact_fx", 1, 1) == #"neutral") {
            self.grenadeowner.decoy.var_78e27236c1491e1f setscriptablepartstate(#"hitreact_fx", #"ally_triggered", 0);
          }
        }
      }

      while(isDefined(ent) && ent istouching(self)) {
        waitframe();
      }

      if(self.grenadeowner && showheadicon) {
        if(!isDefined(self.grenadeowner.var_ad4eb9f85798b7a7)) {
          self.grenadeowner.var_ad4eb9f85798b7a7 = entityheadicons::setheadicon_fieldupgrade(self.grenadeowner);
        }
      }

      if(isDefined(self.grenadeowner.decoy)) {
        if(self.grenadeowner) {
          self.grenadeowner thread function_28a1be9b590503d5();
        }

        self.grenadeowner.decoy thread function_b3081550a6f4d862();
        self.var_8d0020d46c3e06b8 = undefined;
      }
    }
  }
}

function private function_11958aa3a2f98512() {
  return level.gametypebundle.var_d551cdb6b861bdf;
}

function private function_185ad580c06ca0bd() {
  if(isDefined(level.objectives)) {
    foreach(obj in level.objectives) {
      if(function_4c96295bf65b714d(obj)) {
        var_c318ac8c951046c4 = {
          #var_82432a3d1ea1e360: #""};

        if(function_c24e0b97a3c60ad(obj, var_c318ac8c951046c4)) {
          if(var_c318ac8c951046c4.var_82432a3d1ea1e360 == #"hash_4adcea5a675cbb59") {
            thread function_8c281cfc528934d6(obj);
          }

          continue;
        }

        function_30efcbf8c0f08b06(obj);
        return;
      }
    }

    self setscriptablepartstate(#"objective", #"neutral", 0);
  }
}

function private function_8c281cfc528934d6(obj) {
  self endon(#"death");
  self endon(#"hash_ded5d1246d00a0a1");
  level endon(#"game_ended", #"round_end");

  while(obj.trigger.trigger_off) {
    wait 1;
  }

  if(!function_c24e0b97a3c60ad(obj) && function_4c96295bf65b714d(obj)) {
    function_30efcbf8c0f08b06(obj);
  }
}

function private function_30efcbf8c0f08b06(obj) {
  self.var_325b10d7c325f3b4 = 1;

  if(!self.var_2b687e67457307) {
    self.pers = [];
    self.pers["team"] = self.owner.team;
    self.touchtriggers = [];
    self.guid = "CombatHolo" + self getentitynumber();
    self.objectivescaler = 1;
    self.clientid = self.owner.clientid;
    self.var_2b687e67457307 = 1;
  }

  thread function_17c4a802ef96db74(obj);

  if(isDefined(obj.objectivekey)) {
    self.currenttargetobjid = obj.objectivekey;
    self.owner.var_e111c8f072108f5b = obj.objidnum;
  }
}

function private function_9bf2cd96d9754fd1() {
  if(function_11958aa3a2f98512()) {
    self.var_57b273c971318b8f = 1;
    function_185ad580c06ca0bd();
  }
}

function private function_4d84a6523c59bb8a() {
  self notify(#"hash_ded5d1246d00a0a1");

  if(isDefined(self.var_325b10d7c325f3b4)) {
    self.var_325b10d7c325f3b4 = undefined;
  }

  if(isDefined(self.currenttargetobjid)) {
    self.currenttargetobjid = undefined;
  }

  if(self.var_57b273c971318b8f) {
    self.var_57b273c971318b8f = 0;
  }
}

function private function_17c4a802ef96db74(obj) {
  self notify(#"hash_5732ad2ba4862658");
  self endon(#"hash_5732ad2ba4862658");
  self endon(#"death");
  self endon(#"hash_ded5d1246d00a0a1");
  level endon(#"game_ended", #"round_end");

  while(function_ad6eb827fa7fbd(obj)) {
    obj gameobjects::processtouchent(self, obj.entnum);

    if(obj.stalemate || obj gameobjects::caninteractwith(self.pers["team"], self)) {
      if(self getscriptablepartstate(#"objective") != "on_objective") {
        self setscriptablepartstate(#"objective", #"on_objective", 0);
      }
    } else if(self getscriptablepartstate(#"objective") == "on_objective") {
      self setscriptablepartstate(#"objective", #"neutral", 0);
    }

    waitframe();
  }

  self setscriptablepartstate(#"objective", #"neutral", 0);
}

function private function_c24e0b97a3c60ad(obj, var_c318ac8c951046c4) {
  if(!obj.trigger) {
    if(var_c318ac8c951046c4) {
      var_c318ac8c951046c4.var_82432a3d1ea1e360 = #"hash_ecd990d0b2948821";
    }

    return true;
  }

  if(isDefined(obj.cancontestclaim) && !obj.cancontestclaim) {
    if(var_c318ac8c951046c4) {
      var_c318ac8c951046c4.var_82432a3d1ea1e360 = #"hash_9a1b73c1e1b0b6be";
    }

    return true;
  }

  if(obj.id == "bomb_zone") {
    if(var_c318ac8c951046c4) {
      var_c318ac8c951046c4.var_82432a3d1ea1e360 = #"hash_a07f45ed67250d55";
    }

    return true;
  }

  if(obj.activitytype == #"destroy") {
    if(var_c318ac8c951046c4) {
      var_c318ac8c951046c4.var_82432a3d1ea1e360 = #"hash_d34a151cedb21254";
    }

    return true;
  }

  if(obj.trigger.trigger_off) {
    if(var_c318ac8c951046c4) {
      var_c318ac8c951046c4.var_82432a3d1ea1e360 = #"hash_4adcea5a675cbb59";
    }

    return true;
  }

  return false;
}

function private function_4c96295bf65b714d(obj) {
  if(function_11958aa3a2f98512()) {
    if(!obj.trigger) {
      return 0;
    }

    return self istouching(obj.trigger);
  }

  return 0;
}

function function_ad6eb827fa7fbd(obj) {
  return self.var_57b273c971318b8f && !self.var_918f5731d316cbc && self.var_325b10d7c325f3b4 && !function_c24e0b97a3c60ad(obj) && function_4c96295bf65b714d(obj);
}

function private function_2170ea7264e10277(victim, var_70cb8a3bc7b6708b) {
  self endon(#"death");
  self.owner endon(#"disconnect");
  level endon(#"game_ended", #"round_end");
  var_f39f0b5d791a8c28 = 0;
  currenttime = gettime();
  var_ae29e78a3d944179 = level.superglobals.staticsuperdata["super_combat_hologram"].bundle.var_6dce5b01e9a8563b ?? 7;
  var_ae29e78a3d944179 *= 1000;

  if(isDefined(victim)) {
    if(!isDefined(victim.var_3a29ed04cfdf5c2)) {
      var_f39f0b5d791a8c28 = 1;
    } else if(currenttime - victim.var_3a29ed04cfdf5c2 > var_ae29e78a3d944179) {
      var_f39f0b5d791a8c28 = 1;
    } else {
      var_f39f0b5d791a8c28 = 0;
    }

    victim.var_3a29ed04cfdf5c2 = currenttime;
    victim.var_b5d86c7faddcaeb = self;
  }

  var_2d59a5c1c13f34a1 = {
    #var_1de856a0b3f076d1: self, #time: currenttime, #var_4d52a2390f216919: self.owner
  };
  victim.var_8f711e8aa29675bb[victim getentitynumber()] = var_2d59a5c1c13f34a1;

  if(self.var_78e27236c1491e1f) {
    if(self.var_78e27236c1491e1f getscriptablepartstate(#"hitreact_fx", 1, 1) == #"neutral") {
      self.var_78e27236c1491e1f setscriptablepartstate(#"hitreact_fx", #"enemy_triggered", 0);
    }
  }

  if(var_70cb8a3bc7b6708b) {
    victim playlocalsound("fup_combat_holo_impact_2d");
  }

  thread function_2d68a3b0478102fb(1);
  victim.var_483315f90a71728e[self.owner getentitynumber()] = currenttime;
  waitframe();

  if(var_f39f0b5d791a8c28 && self.owner) {
    self.grenadeowner notify(#"hash_a981377deaf648f3", victim);

    if(self.grenadeowner.var_64440c60068942c4) {
      basepoints = rank::getscoreinfovalue(#"hash_c448a3b5652c2767") ?? 0;
      self.owner thread points::doscoreevent(#"hash_c448a3b5652c2767", self.grenadeowner.weapon_object, basepoints + self.grenadeowner.var_64440c60068942c4);
    } else {
      self.owner thread points::doscoreevent(#"hash_c448a3b5652c2767", self.grenadeowner.weapon_object);
    }

    self.owner thread challenges::function_a0936b0e5b4550f3("super_combat_hologram", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"hit"));
  }
}

function private function_ef46303028fba0fe() {
  self notify(#"hash_1d31290088689cf1");
  self endon(#"hash_1d31290088689cf1");
  self endon(#"death");
  self.owner endon(#"disconnect");
  level endon(#"game_ended", #"round_end");
  checkinterval = 1;
  cooldown = self.grenadeowner.bundle.var_17adc2d74156fee1 ?? 7;
  detectionradius = self.grenadeowner.bundle.var_94dc2a1ac6e1ce79 ?? 300;
  var_dbdffdc4c5932fdd = 0;

  while(true) {
    if(self.grenadeowner.var_7568cab78e4268cc || !self.isvisible) {
      wait checkinterval;
      continue;
    }

    enemiesinrange = [];

    foreach(player in getplayersinradius(self.origin, detectionradius)) {
      if(player::isreallyalive(player) && player_utility::playersareenemies(player, self.owner) && !isDefined(player.perks["specialty_ghost"])) {
        enemiesinrange[enemiesinrange.size] = player;
      }
    }

    if(enemiesinrange.size > 0) {
      var_dbdffdc4c5932fdd = 1;
      thread function_5b1d95e12cd9f275(enemiesinrange);
    }

    wait var_dbdffdc4c5932fdd ? cooldown : checkinterval;
  }
}

function private function_5b1d95e12cd9f275(enemiesinrange) {
  self notify(#"hash_14dd2894ed22761b");
  self endon(#"hash_14dd2894ed22761b");
  self endon(#"death");
  self.owner endon(#"disconnect");
  level endon(#"game_ended", #"round_end");
  bundle = level.superglobals.staticsuperdata["super_combat_hologram"].bundle;
  assert(bundle.var_a0652728c2c212a, "<dev string:x1aa>");
  assert(bundle.var_57cc19b430454f8, "<dev string:x1f5>");
  var_94b0d41c57e93c3d = self.spawnedtype == 1 ? 48 : 64;
  var_404e35c35105ba43 = self.origin + (0, 0, var_94b0d41c57e93c3d);
  Flashbang = magicgrenademanual(bundle.var_a0652728c2c212a, var_404e35c35105ba43, (0, 0, 0), 0.1, self.owner);
  duration = 2;
  interruptdelayms = 500;
  Flashbang.owner = self.owner;
  Flashbang setentityowner(self.owner);
  Flashbang setotherent(self.owner);
  var_880115487e410e7f = 120;
  var_78f174dc0614a880 = cos(var_880115487e410e7f / 2);
  tracecontents = trace::create_contents(0, 1, 0, 1, 1, 1, 0, 1);

  foreach(victim in enemiesinrange) {
    if(!victim player::isreallyalive(victim) || victim utility::isusingremote() || !function_af84c424532750db(victim, Flashbang, var_404e35c35105ba43, var_78f174dc0614a880, tracecontents)) {
      continue;
    }

    thread function_2170ea7264e10277(victim);

    if(!victim usingtouch()) {
      victim utility::hidehudenable();
    }

    victim shellshock_utility_cpmp::_shellshock(bundle.var_57cc19b430454f8, #"flash", duration, 1, interruptdelayms);
    victim player::codcastersetplayerstatuseffect("flash", duration);
    victim thread flash_grenade::function_c9bd8e0a8c61894a(duration, !player::isreallyalive(victim));
  }
}

function private function_af84c424532750db(enemy, Flashbang, var_404e35c35105ba43, var_78f174dc0614a880, tracecontents) {
  ignorelist = [self, self.weaponent, Flashbang, enemy];

  if(!enemy math::point_in_fov(var_404e35c35105ba43, var_78f174dc0614a880, 0)) {
    return false;
  }

  if(!trace::ray_trace_passed(enemy getEye(), var_404e35c35105ba43, ignorelist, tracecontents)) {
    return false;
  }

  return true;
}

function private function_2d68a3b0478102fb(time) {
  self notify(#"hash_8e11e8aec06c8ff7");
  self endon(#"hash_8e11e8aec06c8ff7");
  self endon(#"death");
  self.owner endon(#"disconnect");
  level endon(#"game_ended", #"round_end");
  bundle = level.superglobals.staticsuperdata["super_combat_hologram"].bundle;
  assert(bundle.var_570e82bd3cc3bff0, "<dev string:x231>");

  if(!isDefined(self.var_b3ea506586f0a592)) {
    self.var_b3ea506586f0a592 = outline::outlineenableforall(self, bundle.var_570e82bd3cc3bff0, "equipment");
  }

  if(!isDefined(self.var_90fc86371c7af80a)) {
    self.var_90fc86371c7af80a = outline::outlineenableforall(self.weaponent, bundle.var_570e82bd3cc3bff0, "equipment");
  }

  wait time;

  if(self.var_b3ea506586f0a592) {
    outline::outlinedisable(self.var_b3ea506586f0a592, self);
    self.var_b3ea506586f0a592 = undefined;
  }

  if(self.var_90fc86371c7af80a) {
    outline::outlinedisable(self.var_90fc86371c7af80a, self.weaponent);
    self.var_90fc86371c7af80a = undefined;
  }
}

function private function_bf8ef04e771fcdbc() {
  self.health = level.superglobals.staticsuperdata["super_combat_hologram"].bundle.var_d866eea5f822e4ae ?? 1;
  self setCanDamage(1);
  thread damage::monitordamage(self.health, "hitequip", &function_a1760bfbab69a563, &function_34ede7ad2dc7b96d);
  self.decoy.health = 100;
  self.decoy setCanDamage(1);
  self.decoy thread damage::monitordamage(self.decoy.health, "hitequip", &function_387b2f9a569a54ac, &function_cd9d0a58ab997ef9);
}

function function_34ede7ad2dc7b96d(damagedata) {
  if(damagedata.meansofdeath == "MOD_IMPACT" && !damagedata.inflictor.bundle.var_d7447c5141ad301c || damagedata.damage <= 1) {
    return 0;
  }

  attacker = damagedata.attacker;
  owner = self.owner;

  if(!(isDefined(attacker) && isDefined(owner))) {
    return 0;
  }

  if(attacker.team && owner != attacker && !player_utility::playersareenemies(owner, attacker) && !attacker.var_f8f3389a826c5d19) {
    return 0;
  }

  if(damagedata.inflictor.classname == "rocket") {
    return self.maxhealth;
  }

  return 1;
}

function function_cd9d0a58ab997ef9(damagedata) {
  attacker = damagedata.attacker;
  owner = self.owner;

  if(!(isDefined(attacker) && isDefined(owner))) {
    return false;
  }

  if(owner == attacker || !player_utility::playersareenemies(owner, attacker)) {
    return false;
  }

  thread function_2170ea7264e10277(attacker, 1);
  return false;
}

function add_buff(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    self.var_30656af96b2ac2a4[self.var_30656af96b2ac2a4.size] = params.combatlink;

    if(!self.var_2695e71ddf32816c[params.combatlink.owner getentitynumber()]) {
      basepoints = rank::getscoreinfovalue(#"hash_f1bd7a2ddbd3f4a") ?? 0;
      params.combatlink.owner thread points::doscoreevent(#"hash_f1bd7a2ddbd3f4a", params.combatlink.weapon_object, basepoints * params.combatlink.var_352099d9d2836866);

      if(!isDefined(self.var_2695e71ddf32816c)) {
        self.var_2695e71ddf32816c = [];
      }

      self.var_2695e71ddf32816c[params.combatlink.owner getentitynumber()] = 1;
    }

    if(params.combatlink.owner != self.owner && !self.var_2b2f786d6b12c032) {
      self.owner thread points::doscoreevent(#"hash_5ffd6a7c85f19d10", params.combatlink.weapon_object);
      self.var_2b2f786d6b12c032 = 1;
    }

    if(self.var_30656af96b2ac2a4.size == 1) {
      if(isDefined(self.var_ad4eb9f85798b7a7) && isDefined(self.bundle.buffedheadicon)) {
        setheadiconimage(self.var_ad4eb9f85798b7a7, self.bundle.buffedheadicon, 1);
      }

      self.var_51188edb12d4a1e2 = params.bundle.var_b44cb84a7d9e2dda ?? undefined;
      self.var_64440c60068942c4 = params.bundle.var_67dd432c1993434c ?? undefined;
    }
  }
}

function remove_buff(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    if(arraycontains(self.var_30656af96b2ac2a4, params.combatlink)) {
      self.var_30656af96b2ac2a4 = arrayremove(self.var_30656af96b2ac2a4, params.combatlink);

      if(self.var_30656af96b2ac2a4.size <= 0) {
        if(isDefined(self.var_ad4eb9f85798b7a7) && isDefined(level.gamemodebundle.var_a43747faa623d1b0)) {
          setheadiconimage(self.var_ad4eb9f85798b7a7, level.gamemodebundle.var_a43747faa623d1b0, 1);
        }

        self.var_51188edb12d4a1e2 = undefined;
        self.var_64440c60068942c4 = undefined;
      }
    }
  }
}

function function_38cf8364e4d8e652(params) {
  var_ae29e78a3d944179 = level.superglobals.staticsuperdata["super_combat_hologram"].bundle.var_6dce5b01e9a8563b ?? 7;
  var_ae29e78a3d944179 += params.victim.var_b5d86c7faddcaeb.grenadeowner.var_51188edb12d4a1e2 ?? 0;
  var_ae29e78a3d944179 *= 1000;

  if(params.victim.var_8f711e8aa29675bb) {
    foreach(var_2d59a5c1c13f34a1 in params.victim.var_8f711e8aa29675bb) {
      if(var_2d59a5c1c13f34a1.time >= gettime() - var_ae29e78a3d944179) {
        if(var_2d59a5c1c13f34a1.var_4d52a2390f216919 == self) {
          self.modifiers["wasTricked"] = 1;
          self.modifiers["wasTrickedEchoWeapon"] = var_2d59a5c1c13f34a1.var_1de856a0b3f076d1.grenadeowner.weapon_object;
          continue;
        }

        if(!isDefined(self.modifiers["wasTrickedAssistList"])) {
          self.modifiers["wasTrickedAssistList"] = [];
        }

        if(!function_978bde7975eb37(self.modifiers["wasTrickedAssistList"], var_2d59a5c1c13f34a1.var_4d52a2390f216919)) {
          var_32687339cd7ffa62 = spawnStruct();
          var_32687339cd7ffa62.player = var_2d59a5c1c13f34a1.var_4d52a2390f216919;
          var_32687339cd7ffa62.var_e3738721eb238df3 = var_2d59a5c1c13f34a1.var_1de856a0b3f076d1.grenadeowner.weapon_object;
          self.modifiers["wasTrickedAssistList"][self.modifiers["wasTrickedAssistList"].size] = var_32687339cd7ffa62;
        }
      }
    }

    params.victim.var_8f711e8aa29675bb = undefined;
  }
}

function function_6d7acbafb1f4d32d(params) {
  if(self.modifiers["wasTricked"]) {
    thread points::doscoreevent(#"super_combat_hologram_kill", self.modifiers["wasTrickedEchoWeapon"]);
  }

  if(self.modifiers["wasTrickedAssistList"].size > 0) {
    foreach(struct in self.modifiers["wasTrickedAssistList"]) {
      struct.player thread points::doscoreevent(#"super_combat_hologram_assist", struct.var_e3738721eb238df3);
    }
  }
}

function function_978bde7975eb37(structarray, targetplayer) {
  foreach(struct in structarray) {
    if(struct.player == targetplayer) {
      return true;
    }
  }

  return false;
}

function function_a46633bdee965a65(params) {
  if(isDefined(self.CombatHolo)) {
    self.CombatHolo thread function_a1760bfbab69a563(undefined, 0);
  }
}

function function_12f7e3a1c915cc4d(params) {
  if(self.owner) {
    weaponobject = isweapon(params.capturebot.weapon_object) ? params.capturebot.weapon_object : undefined;
    self.owner points::doscoreevent(#"combat_holo_capture", weaponobject);

    if(weaponobject) {
      self.owner thread gamelogic_mp::threadedsetweaponstatbyname(weaponobject, 1, "objective_captures");
    }
  }
}

function function_a1760bfbab69a563(damagedata, immediate) {
  if(!isDefined(self) || self.var_918f5731d316cbc) {
    return;
  }

  if(damagedata) {
    attacker = isPlayer(damagedata) ? damagedata : damagedata.attacker;
    objweapon = isPlayer(damagedata) ? undefined : damagedata.objweapon;
  }

  if(attacker && player_utility::playersareenemies(self.owner, attacker)) {
    if(self.owner) {
      self.owner thread equipment_utility::function_72a91d0610eb601c("super_combat_hologram", #"destroyed", #"destroyed_multiple");
    }

    attacker thread points::doscoreevent(#"super_combat_hologram_destroyed", objweapon);
  }

  function_4d84a6523c59bb8a();
  self setCanDamage(0);
  equipment_interact::function_2e1b95de8d0440b9();

  if(!isDefined(immediate)) {
    immediate = !self.planted;
  }

  deletiondelay = 0.3;

  if(!immediate) {
    thread function_e0dec82b884dc166();

    if(self.decoy) {
      self.decoy thread function_46e531d5690b2d47();
    }
  }

  self setscriptablepartstate(#"destroy", #"active", 0);

  if(isDefined(self.decoy) && !self.decoy.var_918f5731d316cbc) {
    self.decoy thread function_387b2f9a569a54ac(damagedata, immediate);
  }

  if(isDefined(self.triggervolume)) {
    self.triggervolume thread function_8ed3726e78e0d073();
  }

  if(attacker) {
    attacker.var_3a29ed04cfdf5c2 = gettime();
    attacker.var_b5d86c7faddcaeb = self;
  }

  thread function_6e4673d949d933a2(deletiondelay);
}

function function_6e4673d949d933a2(deletiondelay) {
  self notify(#"hash_88ee3e64655ae9ca");
  self endon(#"hash_88ee3e64655ae9ca");
  self notify(#"death");
  self.var_918f5731d316cbc = 1;
  utility::callsharedfunc(#"jamming_system", #"hash_c33ceb91d0ca7a9d", self);

  if(isDefined(self.var_ad4eb9f85798b7a7)) {
    entityheadicons::setheadicon_deleteicon(self.var_ad4eb9f85798b7a7);
    self.var_ad4eb9f85798b7a7 = undefined;
  }

  if(isDefined(self.var_505a6bc6f580454c)) {
    entityheadicons::setheadicon_deleteicon(self.var_505a6bc6f580454c);
    self.var_505a6bc6f580454c = undefined;
  }

  if(self.owner) {
    self.owner.CombatHolo = undefined;
    self.owner weapons::removeequip(self);
  }

  level.var_fac89da8d0c9e82f[self getentitynumber()] = undefined;
  wait deletiondelay;

  if(self) {
    self delete();
  }
}

function function_387b2f9a569a54ac(damagedata, immediate) {
  if(!isDefined(self) || self.var_918f5731d316cbc) {
    return;
  }

  self setCanDamage(0);
  deletiondelay = 0.1;
  thread function_89921bee7c5140e7(deletiondelay);
}

function private function_89921bee7c5140e7(deletiondelay) {
  self notify(#"hash_a00099899351684a");
  self endon(#"hash_a00099899351684a");
  self notify(#"death");
  self.var_918f5731d316cbc = 1;

  if(self.var_a5a8615f53766fa9) {
    outline::outlinedisable(self.var_a5a8615f53766fa9, self);
    self.var_a5a8615f53766fa9 = undefined;
  }

  if(self.var_ce66719dd1aaa231) {
    outline::outlinedisable(self.var_ce66719dd1aaa231, self.weaponent);
    self.var_ce66719dd1aaa231 = undefined;
  }

  if(self.var_262974bc36aa2c8a) {
    outline::outlinedisable(self.var_262974bc36aa2c8a, self);
    self.var_262974bc36aa2c8a = undefined;
  }

  if(self.var_c6a5b26e87c0be52) {
    outline::outlinedisable(self.var_c6a5b26e87c0be52, self.weaponent);
    self.var_c6a5b26e87c0be52 = undefined;
  }

  if(self.var_b3ea506586f0a592) {
    outline::outlinedisable(self.var_b3ea506586f0a592, self);
    self.var_b3ea506586f0a592 = undefined;
  }

  if(self.var_90fc86371c7af80a) {
    outline::outlinedisable(self.var_90fc86371c7af80a, self.weaponent);
    self.var_90fc86371c7af80a = undefined;
  }

  if(self.grenadeowner) {
    self.grenadeowner.decoy = undefined;
  }

  wait deletiondelay;

  if(self.weaponent) {
    self.weaponent delete();
  }

  if(self.var_78e27236c1491e1f) {
    self.var_78e27236c1491e1f delete();
  }

  if(self) {
    self delete();
  }
}

function private function_8ed3726e78e0d073() {
  self notify(#"hash_4538ce5d0da56d1e");
  self endon(#"hash_4538ce5d0da56d1e");
  self notify(#"death");
  self.grenadeowner.triggervolume = undefined;
  waitframe();

  if(isDefined(self) && isDefined(self.grenadeowner)) {
    self delete();
  }
}

function private function_28a1be9b590503d5() {
  self notify(#"hash_c43219b8c790e161");
  self endon(#"hash_c43219b8c790e161");
  self endon(#"death");
  self.owner endon(#"disconnect");
  level endon(#"game_ended", #"round_end");

  if(self.var_2764df4e5bece7e4 || !self isscriptable()) {
    return;
  }

  self setscriptablepartstate(#"deactivate", #"neutral", 0);
  self setscriptablepartstate(#"emped", #"off", 0);
  self setscriptablepartstate(#"activate", #"activate", 0);
  self setscriptablepartstate(#"active", #"active", 0);
}

function private function_e0dec82b884dc166(var_fecc00ce5ad91c96) {
  self notify(#"hash_7f402705a555549e");
  self endon(#"hash_7f402705a555549e");
  self endon(#"death");
  self.owner endon(#"disconnect");
  level endon(#"game_ended", #"round_end");

  if(!self isscriptable()) {
    return;
  }

  self setscriptablepartstate(#"objective", #"neutral", 0);
  self setscriptablepartstate(#"activate", #"neutral", 0);
  self setscriptablepartstate(#"active", #"neutral", 0);
  self setscriptablepartstate(#"deactivate", #"deactivate", 0);

  if(!self.var_2764df4e5bece7e4 && var_fecc00ce5ad91c96) {
    self setscriptablepartstate(#"emped", #"on", 0);
  }
}

function function_b3081550a6f4d862() {
  self endon(#"death", #"hash_cf86568d0a6b1f06");
  self.owner endon(#"disconnect");
  level endon(#"game_ended", #"round_end");

  if(self.grenadeowner.var_2764df4e5bece7e4) {
    return;
  }

  var_1b5e3111cf500f3e = self getscriptablepartstate(#"fade", 1, 1);

  if(var_1b5e3111cf500f3e == #"transition_in") {
    return;
  }

  self setscriptablepartstate(#"fx", #"on", 0);

  if(var_1b5e3111cf500f3e == #"in_final") {
    self show();

    if(self.weaponent) {
      self.weaponent show();
    }
  } else {
    self notify(#"hash_32c701a246e49883");
    self hide();

    if(self.weaponent) {
      self.weaponent hide();
    }

    self setscriptablepartstate(#"fade", #"transition_in", 0);
    wait 0.1;
    self show();
    wait 0.1;

    if(self.weaponent) {
      self.weaponent show();
    }

    wait 0.1;
  }

  if(self.spawnedtype == 1) {
    self setscriptablepartstate(#"collider", #"crouch", 0);
  } else {
    self setscriptablepartstate(#"collider", #"idle", 0);
  }

  if(self.grenadeowner) {
    self.grenadeowner function_9bf2cd96d9754fd1();
  }

  self.isvisible = 1;
}

function function_46e531d5690b2d47(immediate) {
  self endon(#"death", #"hash_32c701a246e49883");
  self.owner endon(#"disconnect");
  level endon(#"game_ended", #"round_end");
  var_1b5e3111cf500f3e = self getscriptablepartstate(#"fade", 1, 1);

  if(var_1b5e3111cf500f3e == #"transition_out") {
    return;
  }

  self setscriptablepartstate(#"collider", #"none", 0);
  self setscriptablepartstate(#"fx", #"off", 0);

  if(var_1b5e3111cf500f3e == #"out_final") {
    self hide();

    if(self.weaponent) {
      self.weaponent hide();
    }
  } else {
    self notify(#"hash_cf86568d0a6b1f06");

    if(immediate) {
      self setscriptablepartstate(#"fade", #"out_final", 0);

      if(self.weaponent) {
        self.weaponent hide();
      }
    } else {
      self show();
      self setscriptablepartstate(#"fade", #"transition_out", 0);
      wait 0.1;

      if(self.weaponent) {
        self.weaponent hide();
      }

      wait 0.1;
    }
  }

  self hide();

  if(self.grenadeowner) {
    self.grenadeowner function_4d84a6523c59bb8a();
  }

  self.isvisible = 0;
}

function private function_a2e263ee0a04a97d(var_1f7221ca68934cd0) {
  if(var_1f7221ca68934cd0.var_7568cab78e4268cc) {
    var_1f7221ca68934cd0 function_4d84a6523c59bb8a();
    var_1f7221ca68934cd0 thread function_e0dec82b884dc166(1);

    if(var_1f7221ca68934cd0.decoy) {
      var_1f7221ca68934cd0.decoy thread function_46e531d5690b2d47();
    }

    if(isDefined(var_1f7221ca68934cd0.var_ad4eb9f85798b7a7)) {
      entityheadicons::setheadicon_deleteicon(var_1f7221ca68934cd0.var_ad4eb9f85798b7a7);
    }

    var_1f7221ca68934cd0.var_ad4eb9f85798b7a7 = undefined;
    return;
  }

  var_1f7221ca68934cd0 thread function_de660d0273d87c86(var_1f7221ca68934cd0.owner);

  if(!isDefined(var_1f7221ca68934cd0.var_ad4eb9f85798b7a7)) {
    var_1f7221ca68934cd0.var_ad4eb9f85798b7a7 = entityheadicons::setheadicon_fieldupgrade(var_1f7221ca68934cd0);
  }
}

function private function_f2fdd019aa1d97a6(var_1f7221ca68934cd0) {
  if(!isDefined(var_1f7221ca68934cd0.var_7568cab78e4268cc)) {
    var_1f7221ca68934cd0.var_7568cab78e4268cc = 0;
  }

  var_1f7221ca68934cd0.var_7568cab78e4268cc++;
  function_a2e263ee0a04a97d(var_1f7221ca68934cd0);
}

function private function_655bd8caffa5d850(var_1f7221ca68934cd0) {
  var_1f7221ca68934cd0.var_7568cab78e4268cc--;
  function_a2e263ee0a04a97d(var_1f7221ca68934cd0);
}

function function_6d782c4afe079c98(empstruct) {
  if(!isDefined(self.var_7568cab78e4268cc)) {
    self.var_7568cab78e4268cc = 0;
  }

  self.var_7568cab78e4268cc++;
  function_a2e263ee0a04a97d(self);
}

function function_94670a06c46124d1(empstruct) {
  self.var_7568cab78e4268cc--;
  function_a2e263ee0a04a97d(self);
}

function private function_f4d9cb4623219410() {
  self notify(#"hash_7714e0501fde0f19");
  self endon(#"hash_7714e0501fde0f19");
  self endon(#"death");
  self.owner endon(#"disconnect");
  level endon(#"game_ended", #"round_end");

  while(true) {
    self waittill(#"hash_fcabc713fb442a93", var_de862b26f7457062);

    if(player_utility::playersareenemies(self.owner, var_de862b26f7457062)) {
      thread function_2170ea7264e10277(var_de862b26f7457062);
    }
  }
}

function function_6f0c74ff1846dde(hackeffect, attacker) {
  self notify(#"hash_11081dcf02bd8cab");

  if(!hackeffect.var_30e7de3d76d5a085) {
    return;
  }

  self.owner thread equipment_utility::function_364a1a0e0c018518(self.equipmentref, #"stolen_hacked");
  equipment_interact::function_2e1b95de8d0440b9();
  self.owner.CombatHolo = undefined;

  if(isDefined(self.decoy) && !self.decoy.var_918f5731d316cbc) {
    self.decoy thread function_387b2f9a569a54ac(undefined, 1);
  }

  if(isDefined(self.triggervolume)) {
    self.triggervolume thread function_8ed3726e78e0d073();
  }

  function_4d84a6523c59bb8a();

  if(attacker.CombatHolo) {
    attacker.CombatHolo thread function_a1760bfbab69a563(undefined, 0);
  }

  self.owner = attacker;
  self.team = attacker.team;
  self.pers["team"] = attacker.team;
  self setentityowner(attacker);
  self setotherent(attacker);
  attacker.CombatHolo = self;
  function_28bf72d5a6dace11((0, self.owner.angles[1], 0));
  thread function_de660d0273d87c86(attacker);
  thread function_3e061898a6ca42a9(attacker);

  if(!self.invulnerable) {
    function_bf8ef04e771fcdbc();
  }

  if(self.bundle.var_bead9b1c34058722) {
    var_aacb78da5016573c = self.bundle.var_9d83d7a2c4169a01 ?? 0.3;
    destroyrange = self.bundle.var_d698fcfe464f1b17 ?? 128;
    hintstring = self.bundle.var_dfc5df4b445d78b1 ?? &"super_mp/destroy_super";
    thread equipment_interact::function_226793772d245e96(var_aacb78da5016573c, destroyrange, hintstring, self.team);
  }

  utility::callsharedfunc(#"jamming_system", #"hash_bdfef7c0d312ab04", self);

  if(level.teambased) {
    self filteroutplayermarks(attacker.team);
  } else {
    self filteroutplayermarks(attacker);
  }

  self setscriptablepartstate(#"hacked", #"stolen", 0);
}

function function_72a1bd67cc9bf1b8() {
  showto = teams::getenemyplayers(self.team);
  image = level.gamemodebundle.var_a43747faa623d1b0 ?? "ui_hud_icon_field_upgrade";
  offset = 10;
  drawthroughgeo = 0;
  maxdrawdist = 250;
  naturaldist = 0;
  delaytime = 0;
  var_c6bd58f878e4420a = 0;
  var_6275850de36415ea = 0;
  overrideorigin = undefined;
  showonminimap = 0;
  iconsize = "icon_small";
  var_2647798941f03f3b = 1;
  var_36f6867c83910042 = undefined;
  var_ec2e1175c694fcf6 = -1;
  return entityheadicons::setheadicon_singleimage(showto, image, offset, drawthroughgeo, maxdrawdist, naturaldist, delaytime, var_c6bd58f878e4420a, var_6275850de36415ea, overrideorigin, showonminimap, iconsize, var_2647798941f03f3b, var_36f6867c83910042, var_ec2e1175c694fcf6);
}