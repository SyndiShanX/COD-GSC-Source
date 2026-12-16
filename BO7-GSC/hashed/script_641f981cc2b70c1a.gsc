/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_641f981cc2b70c1a.gsc
**********************************************/

#using scripts\mp\chaff_debuff.gsc;
#using scripts\mp\loot\common_inventory.gsc;
#using scripts\mp\outofrange.gsc;
#using script_2bf5529af94c9a0;
#using script_33e3590e7eb028f3;
#using script_35ea2ad71d73089b;
#using script_49e4a4c208f44b76;
#using script_4bc071ceee4f6a86;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using script_56e2519a4d33f9a2;
#using scripts\mp\common\equipment\haywire.gsc;
#using script_69b805511ed79cb8;
#using script_70d399b96f8edd30;
#using script_785265c2027066bf;
#using script_7b1e082b2533e255;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\snapshot;
#using scripts\common\swim_common;
#using scripts\common\targetmarkergroups;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_tracking;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\challenges;
#using scripts\mp\emp_debuff;
#using scripts\mp\entityheadicons;
#using scripts\mp\flags;
#using scripts\mp\loot\common_item;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace recon_drone;

function autoexec preinit() {
  init();
}

function init() {
  utility::flag_wait("supers_initialized");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_recon_drone");
  beginusefunc = &recondrone_beginsuper;

  if(bundle.weapontype == "OFFHANDWEAPON") {
    beginusefunc = undefined;
  }

  supers_mp::function_48aaa60b2ce7b8a1("super_recon_drone", undefined, &recondrone_unsetsuper, beginusefunc, &recondrone_endsuper, &function_b3f40a817a5cf2e4, undefined, undefined, undefined, undefined);
  function_50423a39147f7827("radar_drone_recon", bundle, "radar_drone_recon");
  var_1f0159931b8957d = supers_mp::function_5ffd3dfa9cc1e8de("super_recon_drone_dmz_mission");
  beginusefunc = &recondrone_beginsuper;

  if(var_1f0159931b8957d.weapontype == "OFFHANDWEAPON") {
    beginusefunc = undefined;
  }

  supers_mp::function_48aaa60b2ce7b8a1("super_recon_drone_dmz_mission", undefined, &recondrone_unsetsuper, beginusefunc, &recondrone_endsuper, &function_b3f40a817a5cf2e4, undefined, undefined, undefined, undefined);
  function_50423a39147f7827("recon_drone_dmz_mission", var_1f0159931b8957d, "recon_drone_dmz_mission", "rex_ks_remote_device_mp");
  function_50423a39147f7827("recon_drone_infiltration", bundle, "recon_drone_infiltration");
  function_9c9b19560a9445c5(bundle.var_9177f56e99fb6f9d);
  function_9be0797c67c079d();
  function_237209443f032def();
  function_4f37e92c8f9d7b7f();
  weapons::registerusedcallback("recon_drone", &function_61677f012ceb23c0);
  weapons::registerusedcallback("recon_drone_dmz_mission", &function_b4345f3be72b784b);
  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #customhit: 1, #var_b130132e5ed6d96a: 1, #var_5552a43f1597f9ff: 1, #equipref: "equip_recondrone"});

  init_debug();
}

function private init_debug() {
  if(getdvarint(@ "nodebug", 0) >= 1) {
    return;
  }

  setdevdvarifuninitialized(@ "hash_b23e7bb60bbe76a6", 0);
  setdevdvarifuninitialized(@ "hash_7d1382405485d79f", 0);
  setdevdvarifuninitialized(@ "hash_60a091e2e6da3352", 0);
  setdevdvarifuninitialized(@ "hash_b432ce13c8a2cac9", 0);
  setdevdvarifuninitialized(@ "hash_2013691227d032f7", 0);
  level thread function_7fdb1abda1c40d93();
}

function function_50423a39147f7827(key, bundle, streakname, deployweaponname = "ks_remote_drone_mp") {
  level.helperdronesettings[key] = spawnStruct();
  level.helperdronesettings[key].repeatuse = getdvarint(@ "hash_b82bd719c6e7913", 0);
  level.helperdronesettings[key].timeout = bundle.usetime;
  level.helperdronesettings[key].maxhealth = 45;
  level.helperdronesettings[key].hitstokill = 1;
  level.helperdronesettings[key].speed = 140;
  level.helperdronesettings[key].accel = 20;
  level.helperdronesettings[key].halfsize = 27;
  level.helperdronesettings[key].spawndist = 30;
  level.helperdronesettings[key].streakname = streakname ?? "radar_drone_recon";
  level.helperdronesettings[key].modelbase = bundle.var_2edc8e4795898757;
  level.helperdronesettings[key].teamsplash = "used_" + (streakname ?? "radar_drone_recon");
  level.helperdronesettings[key].destroyedsplash = "callout_destroyed_" + (streakname ?? "radar_drone_recon");
  level.helperdronesettings[key].scorepopup = "destroyed_" + (streakname ?? "radar_drone_recon");
  level.helperdronesettings[key].primarymode = "MANUAL";
  level.helperdronesettings[key].primarymodestring = &"killstreaks_hints/rcd_manual";
  level.helperdronesettings[key].primarymodefunc = &function_faa3adfd4489b4a1;
  level.helperdronesettings[key].premoddamagefunc = undefined;
  level.helperdronesettings[key].postmoddamagefunc = &helper_drone::function_b6dec9528eb0126c;
  level.helperdronesettings[key].var_9765e1eeacd819d8 = &function_58cfa4f7f03503c8;
  level.helperdronesettings[key].exitfunc = &recondrone_exit;
  level.helperdronesettings[key].leavefunc = &recondrone_leave;
  level.helperdronesettings[key].explodefunc = &recondrone_explode;
  level.helperdronesettings[key].var_cfcf43d3af2ceb93 = &function_93d7c3cc158b79e9;
  level.helperdronesettings[key].deathfunc = &helper_drone::helperdrone_handledeathdamage;
  level.helperdronesettings[key].playfxcallback = &helper_drone::helperdrone_playfx;
  level.helperdronesettings[key].var_a2bdd1c0e927f10e = &function_5a4c81b00c16e3c6;
  level.helperdronesettings[key].var_d188942a41771ea1 = &function_2ddb10f79088ca52;
  level.helperdronesettings[key].var_beb5cf9815327759 = 1;
  level.helperdronesettings[key].var_8882e489606fbd21 = 1;
  level.helperdronesettings[key].var_56f14c50d828adbe = 3062500;
  level.helperdronesettings[key].var_c069a84757495b12 = 6250000;
  level.helperdronesettings[key].colorvision = "recon_drone_color_mp";
  level.helperdronesettings[key].var_9fa8a04fa6a7af05 = "recon_drone_color_dark_mp";
  level.helperdronesettings[key].var_eaf7aed3b097c78d = 1;
  level.helperdronesettings[key].voontimeout = 1;
  level.helperdronesettings[key].vehicleinfo = bundle.var_14fa65357f4c0f7c;
  level.helperdronesettings[key].var_17e473e12ced7138 = bundle.var_9177f56e99fb6f9d;
  level.helperdronesettings[key].targetname = streakname;
  level.helperdronesettings[key].var_30e7bbc9ee1bd839 = bundle.var_a20dba7db0385e38;
  level.helperdronesettings[key].var_ced7a8b7675971ac = bundle.var_f26a0df067496cc3;
  level.helperdronesettings[key].var_aba9bc938c318aa0 = bundle.var_d22a350a16fb6513;
  level.helperdronesettings[key].var_c9532252f020d459 = bundle.var_9cab0ed9cb391322;
  level.helperdronesettings[key].var_730dfeef4773c015 = &function_5f4550b9b550fab9;
  level.helperdronesettings[key].deployweaponname = deployweaponname;

  level.helperdronesettings[key].var_5656d6269df25e83 = 0;

  if(isbrgamemode()) {
    level.helperdronesettings[key].diewithowner = 1;
  }
}

function function_9c9b19560a9445c5(var_2b7c04ac7a00d9c) {
  var_3dfe676467787e1f = ["allow_jump", "supers", "killstreaks", "offhand_weapons"];

  if(!var_2b7c04ac7a00d9c) {
    var_3dfe676467787e1f[var_3dfe676467787e1f.size] = "vehicle_use";
    var_3dfe676467787e1f[var_3dfe676467787e1f.size] = "allow_movement";
  }

  val::group_register("reconDrone_switch", var_3dfe676467787e1f);
  var_5045e2bb56920e3e = ["usability", "melee", "offhand_weapons", "weapon_switch"];

  if(!var_2b7c04ac7a00d9c) {
    var_5045e2bb56920e3e[var_5045e2bb56920e3e.size] = "vehicle_use";
  }

  val::group_register("reconDrone_deploy", var_5045e2bb56920e3e);
  var_98c46480cecce8e6 = ["fire", "shellshock", "melee"];

  if(utility::issharedfuncdefined(#"equipment", #"hash_abbcd9152e41d77f") && [[utility::getsharedfunc(#"equipment", #"hash_abbcd9152e41d77f")]]()) {
    var_98c46480cecce8e6[var_98c46480cecce8e6.size] = "nvg";
  }

  if(!var_2b7c04ac7a00d9c) {
    var_98c46480cecce8e6[var_98c46480cecce8e6.size] = "vehicle_use";
  }

  val::group_register("reconDrone_use", var_98c46480cecce8e6);
}

function function_9be0797c67c079d() {
  game["dialog"]["radar_drone_recon" + "_teamleader_friendly_inbound"] = "fieldupgrade_team_leader" + "_ally_callout";
  game["dialog"]["radar_drone_recon" + "_teamleader_enemy_inbound"] = "fieldupgrade_team_leader" + "_enemy_callout";
  game["dialog"]["radar_drone_recon" + "_timeout"] = "fieldupgrade_team_leader" + "_timeout";
  game["dialog"]["radar_drone_recon" + "_destroyed"] = "fieldupgrade_team_leader" + "_crash";
}

function function_237209443f032def() {}

function function_4f37e92c8f9d7b7f() {
  killstreak_shared::function_28d986de72ce85f8("recon_drone_color_mp");
  killstreak_shared::function_28d986de72ce85f8("recon_drone_color_dark_mp");
}

function function_d2d064687d98409d() {
  streakinfo = killstreak_utility::createstreakinfo("radar_drone_recon", self);
  return function_58cfa4f7f03503c8(streakinfo);
}

function function_58cfa4f7f03503c8(streakinfo, var_27451f7144707023) {
  if(!vehicle_tracking::reserve_vehicle()) {
    return false;
  }

  helperdronetype = streakinfo.streakname;
  startpos = helper_drone::function_a5f95568df49cf66(helperdronetype, var_27451f7144707023);
  var_627fb43f841ec021 = utility::callsharedfunc(#"map", #"hash_b4fafa9d5f310a7e", self, startpos);

  if(!isDefined(startpos) || var_627fb43f841ec021) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("KILLSTREAKS/NOT_ENOUGH_SPACE");
    }

    return false;
  }

  if(!isDefined(var_27451f7144707023)) {
    deployweaponobj = makeweapon(streakinfo.bundle.deployweaponname ?? "ks_remote_drone_mp");
    deployresult = killstreakdeploy::streakdeploy_doweaponswitchdeploy(streakinfo, deployweaponobj, 1, &helper_drone::weapongivenhelperdrone);

    if(!deployresult) {
      vehicle_tracking::function_4f76f5b4541acef1();
      return false;
    }
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      vehicle_tracking::function_4f76f5b4541acef1();
      return false;
    }
  }

  var_fd467b160103911b = 0.6;
  fullanimtime = 2;
  result = utility::waittill_any_timeout(var_fd467b160103911b, "death", "weapon_switch_started");

  if(result != "timeout") {
    vehicle_tracking::function_4f76f5b4541acef1();
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    return false;
  }

  result = utility::waittill_any_timeout(fullanimtime - var_fd467b160103911b, "death");

  if(result != "timeout") {
    vehicle_tracking::function_4f76f5b4541acef1();
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    return false;
  }

  startpos = helper_drone::function_a5f95568df49cf66(helperdronetype);
  startangles = self.angles;
  recondrone = recondrone_create(startpos, startangles, helperdronetype, streakinfo);

  if(!isDefined(recondrone)) {
    return false;
  }

  recondrone.var_35cd117a28c7cb78 = streakinfo.var_35cd117a28c7cb78;
  thread helper_drone::helperdrone_giveplayerfauxremote(streakinfo);
  utility::callsharedfunc(#"jamming_system", #"hash_b99e77a93a09b9d5", recondrone, &function_52ef4af6e1bf6ef2, &function_2825613e791fef04);

  if(utility::issharedfuncdefined(#"killstreak", #"hash_de16ac2d879bf9ae")) {
    self[[utility::getsharedfunc(#"killstreak", #"hash_de16ac2d879bf9ae")]]("recon_drone");
  }

  if(isDefined(level.gametypebundle) && level.gametypebundle.var_e360b168744d9b7) {
    recondrone vehicleshowonminimap(0);
    killstreak_utility::playkillstreakusedialog(helperdronetype);
    recondrone helper_drone::helperdrone_notifyenemyplayersinrange(helperdronetype);
  }

  helper_drone::function_bc4c01fe510bb495(streakinfo);
  thread helper_drone::starthelperdrone(recondrone);
  return true;
}

function recondrone_create(startpos, startang, helperdronetype, streakinfo, startingvelocity) {
  recondrone = helper_drone::createhelperdrone(startpos, startang, helperdronetype, streakinfo, 0, 1, startingvelocity);

  if(recondrone vehicle_isphysveh()) {
    level thread killstreak_utility::function_6348c97b79ee8a08(recondrone, self, &function_92b1d5858bf6f8de, undefined, 0);
  }

  if(!isDefined(recondrone)) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/not_enough_space");
    }

    helper_drone::helperdronecreationfailedfx(helperdronetype, startpos);
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");

    if(utility::issharedfuncdefined(#"vehicle", #"decrementfauxvehiclecount")) {
      [[utility::getsharedfunc(#"vehicle", #"decrementfauxvehiclecount")]]();
    }

    helper_drone::function_bc4c01fe510bb495(streakinfo);
    return;
  }

  recondrone.superref = streakinfo.superref;
  streakinfo.headiconid = entityheadicons::setheadicon_fieldupgrade(recondrone);
  recondrone.superref = undefined;
  thread utility::callsharedfunc(#"analytics", #"hash_22a37c3ed1cf5035", {
    #owner: self, #equipref: "equip_recondrone", #ent: recondrone
  });
  config = level.helperdronesettings[recondrone.helperdronetype];
  recondrone function_ebaf928aa3a94a34(config);
  return recondrone;
}

function function_5a4c81b00c16e3c6(streakname) {
  hitstokill = level.helperdronesettings[streakname].hitstokill;
  vehicle_damage::set_vehicle_hit_damage_data(streakname, hitstokill);
}

function function_2ddb10f79088ca52(streakname) {
  hitstokill = level.helperdronesettings[streakname].hitstokill;
  weaponname = "emp_grenade_mp";
  weaponhitsperattack = hitstokill;
  var_ffcfe5819a7a67f1 = hitstokill;

  if(utility::issharedfuncdefined(#"vehicle_damage", #"vehicle_setuphitdamageoverrideforweapon")) {
    [[utility::getsharedfunc(#"vehicle_damage", #"vehicle_setuphitdamageoverrideforweapon")]](weaponname, weaponhitsperattack, var_ffcfe5819a7a67f1, streakname);
  }
}

function function_faa3adfd4489b4a1(config) {
  self.repeatuse = config.repeatuse;

  if(!isDefined(self.enemiesmarked)) {
    self.enemiesmarked = [];
  }

  if(!isDefined(self.usedcount)) {
    self.usedcount = 0;
  }

  if(!isDefined(self.var_4dd568ec84193dd2)) {
    self.var_4dd568ec84193dd2 = [];
  }

  thread function_d6d11153072bc6b1(config);
}

function function_d6d11153072bc6b1(config) {
  if(isDefined(level.var_d8f10f1cfdbaac7e)) {
    thread[[level.var_d8f10f1cfdbaac7e]](self.streakinfo);
  }

  self.owner notify(#"hash_7b75a8f3a36c4883");

  if(getdvarint(@ "hash_fbbf89bc8f18c20", 1)) {
    self.owner thread player_utility::watchthermalinputchange(1);
  }

  self.targetmarkergroup = targetmarkergroups::targetmarkergroup_on(%"overlaytargetmarkerenemy", self.owner, undefined, self.owner, 0, 0, 0);
  self.var_4dd568ec84193dd2 = self.owner getspectators();
  self.playersfx = spawn("script_origin", self.origin);
  self.playersfx showonlytoplayer(self.owner);
  self.playersfx linkTo(self);
  self.playersfx playLoopSound("recon_drone_overlay");
  self.owner setsoundsubmix("mp_recon_drone", 0.2);

  if(self getscriptableparthasstate("engine_sfx", "plr_sfx")) {
    self setscriptablepartstate("engine_sfx", "plr_sfx", 1);
  }

  self.ispiloted = 1;

  if(utility::issharedfuncdefined(#"supers", #"setsuperisactive") && !self.var_35cd117a28c7cb78) {
    self.owner thread[[utility::getsharedfunc(#"supers", #"setsuperisactive")]](1);
  }

  if(!config.var_17e473e12ced7138) {
    self.owner val::group_set("reconDrone_use", 0);
    self.owner player::_freezecontrols(0, 1, "reconDrone");
    self.owner player::_freezelookcontrols(0, 1);
  }

  var_f7f0673a9c02ca39 = 0;

  var_be458bc45c02fda5 = getdvarint(@ "hash_b23e7bb60bbe76a6", 0);

  if(var_be458bc45c02fda5) {
    var_f7f0673a9c02ca39 = 1;
  }

  self.owner.restoreangles = self.owner.angles;

  if(config.var_17e473e12ced7138) {
    self.owner usevehicle(self, 0);
  } else {
    self.owner setplayerangles(self.angles);
    self.owner cameralinkTo(self, "tag_origin");
    self.owner remotecontrolvehicle(self);
  }

  self.owner common_item::function_f3fdebbb09f39fb1(&function_6a4b42d42c4b133e);
  self.owner render_utility::function_2636a65c7f96feff(1, 0, 0.015, 0.15);
  self.owner setclientomnvar("ui_killstreak_health", self.currenthealth / self.maxhealth);

  if(emp_debuff::is_empd()) {
    helper_drone::function_f3897bba9c46b35f(1);
  }

  self.owner painvisionoff();
  self.owner killstreak_shared::killstreak_savenvgstate();
  self setscriptablepartstate("ddos", "neutral", 0);
  emp_debuff::set_start_emp_callback(&recondrone_empstarted);
  emp_debuff::set_apply_emp_callback(&recondrone_empapplied);
  emp_debuff::function_6e0986f750cd4259(&function_53fdbf1c2d9339df);

  if(level.killstreak_emp_initialized) {
    self.var_5b3dbacfeda0fd01 = &recondrone_empstarted;
  }

  if(level.killstreak_emp_initialized) {
    self.ksempapplycallback = &recondrone_empapplied;
  }

  emp_debuff::set_clear_emp_callback(&recondrone_empcleared);

  if(level.killstreak_emp_initialized) {
    self.ksempclearcallback = &recondrone_empcleared;
  }

  chaff_debuff::function_4118b0299dc40ea(&function_db9b1c92c85ca739);
  chaff_debuff::function_3860212a5ec36b56(&function_b99f4377fc054089);
  chaff_debuff::function_324dd42a2703bc25(&function_2ae1776e2d374ba0);

  if(utility::issharedfuncdefined(#"chaff", #"add_ent_to_overlapping_chaff_triggers")) {
    self[[utility::getsharedfunc(#"chaff", #"add_ent_to_overlapping_chaff_triggers")]](self);
  }

  haywire::function_7f69a1eb3d590f76(&function_e0361dc34073958e);
  killstreak_utility::movingplatform_playerlink(self.owner);

  if(!var_f7f0673a9c02ca39) {
    if(false) {
      outofrange::setupoutofrangewatcher(self, undefined, self.owner, undefined, 2250000, 9000000);
    }

    self.owner helper_drone::function_686284be4293a73a(1, self);
    self.owner setclientomnvar("ui_rcd_outer_ring", 0);
    self.owner enableusability();
    thread function_79cffad9943d904d(config);
    thread function_348e75efd55b653f(config);
    thread function_a35d4d18f8290186(config);

    if(utility::issharedfuncdefined(#"helper_drone", #"mark_players")) {
      self thread[[utility::getsharedfunc(#"helper_drone", #"mark_players")]](config);
    } else {
      thread function_d03899ca975b59c3(config);
    }

    thread function_baee522ffb64c56f(config);
    thread function_88c8d23ab444a839();
  }

  if(self.oob) {
    killstreak_utility::function_6824a8404514032c();
  }

  return true;
}

function function_ebaf928aa3a94a34(config) {
  if(!config.var_17e473e12ced7138 || !common_inventory::inventory_isenabled()) {
    return;
  }

  spawnoptions = common_item::function_bc5ff2958b71a708(self.origin, self.angles);
  container = common_item::function_57b88e025e5fb03e(%"hash_f797b63f4dceaa0", 1, spawnoptions);
  self.container = container;
}

function function_6a4b42d42c4b133e(item) {
  common_inventory_groups::function_d1ad55b9507ab500(0, 0, 0, 31, 31, self.container, 1, undefined, item);
  common_item::function_6b392f3e5fc53c0d(item, common_item::function_6b8ff3d5f2688336(item), 0);
  return true;
}

function function_b3f40a817a5cf2e4() {
  if(!isDefined(self.recondronesuper)) {
    return false;
  } else {
    drone = self.recondronesuper;

    if(!drone.repeatuse) {
      return false;
    }

    if(!isnullweapon(self getheldoffhand())) {
      return false;
    }

    if(!self isonground()) {
      if(function_d3ca5bf7385a2bcf()) {
        return false;
      }

      if(!player_utility::function_2e61ffcf29281b15()) {
        return false;
      }
    }

    if(vehicle::is_in_vehicle(1)) {
      return false;
    }

    if(self ismeatshieldactive() || self isinexecutionattack() || self isinexecutionvictim()) {
      return false;
    }

    superinfo = self.super;

    if(!isDefined(superinfo)) {
      return false;
    }

    if(isDefined(superinfo) && superinfo.usepercent < 0.05) {
      return false;
    }

    drone.var_99e2d83f9d0b250a = 1;
    drone notify(#"hash_2bbef33a0253bc19");
    config = level.helperdronesettings[drone.helperdronetype];

    if(!config.var_17e473e12ced7138) {
      player::_freezelookcontrols(1);
    }

    result = recondrone_givedeployweapon("ks_remote_device_mp", drone);
    thread helper_drone::helperdrone_giveplayerfauxremote(drone.streakinfo);

    if(!result) {
      if(!config.var_17e473e12ced7138) {
        player::_freezelookcontrols(0, 1);
      }

      val::group_reset("reconDrone_switch");
      thread recondrone_takedeployweapon(1, "ks_remote_device_mp");

      if(utility::isusingremote()) {
        thread helper_drone::helperdrone_takeplayerfauxremote(drone.streakinfo);
      }

      return false;
    } else {
      self.vehicle = drone;
    }

    drone killstreak_utility::function_6824a8404514032c();
    drone function_d6d11153072bc6b1(config);

    if(drone.var_d2bfd30f061e7f56) {
      drone thread[[drone.var_d2bfd30f061e7f56]](drone);
    }

    helper_drone::function_98cd33662c8f413d(drone);

    if(drone.isthermalenabled) {
      player_utility::setthermalvision(1, 12, 1000);
    }
  }

  return true;
}

function function_88c8d23ab444a839() {
  droneowner = self.owner;
  droneowner endon(#"disconnect");
  self endon(#"death");
  self endon(#"explode");
  self endon(#"switch_modes");
  smokegrenadefeature = getdvarint(@ "hash_b432ce13c8a2cac9", 0);

  if(smokegrenadefeature) {
    droneowner notifyonplayercommand("recon_smoke_launch", "+attack");
    droneowner setclientomnvar("ui_killstreak_weapon_1_ammo", 3);
    smokecount = 3;

    while(smokecount > 0) {
      droneowner waittill(#"recon_smoke_launch");

      if(!self.ispiloted) {
        continue;
      }

      launchorigin = self.origin + anglesToForward(self.angles) * 50;
      launchgoal = gunship::function_131d5f9dccd445b3(droneowner);
      launchvelocity = launchgoal - launchorigin;

      thread debug_utility::drawsphere(launchgoal, 20, 10, (1, 1, 1));

      magicgrenademanual("smoke_grenade_stick_mp", launchorigin, launchvelocity, 2);
      smokecount--;
      droneowner setclientomnvar("ui_killstreak_weapon_1_ammo", smokecount);
    }

    return;
  }

  droneowner setclientomnvar("ui_killstreak_weapon_1_ammo", 0);
}

function function_d03899ca975b59c3(config) {
  droneowner = self.owner;
  droneowner endon(#"disconnect");
  self endon(#"death");
  self endon(#"explode");
  self endon(#"switch_modes");
  var_54e4405a5938ecfc = 0;
  self.markingtarget = undefined;

  while(true) {
    if(!isDefined(self.targetmarkergroup)) {
      var_54e4405a5938ecfc = 0;
      waitframe();
    }

    self.targethascoldblooded = 0;
    self.targetisnotinmarkingrange = 0;
    self.anyoneisinmarkingrange = 0;
    targets = self.targetsinouterradius;

    foreach(player in targets) {
      if(var_54e4405a5938ecfc >= 3) {
        var_54e4405a5938ecfc = 0;
        waitframe();
      }

      if(!player) {
        continue;
      }

      if(emp_debuff::is_empd()) {
        continue;
      }

      if(isPlayer(player) && !player::isreallyalive(player)) {
        continue;
      }

      if(isagent(player)) {
        if(!isalive(player)) {
          continue;
        }

        if(isDefined(player.agent_type) && issubstr(player.agent_type, "civilian")) {
          helper_drone::function_59e8ba745c0ce27d(self.targetmarkergroup, player, 3);
          continue;
        }
      }

      if(function_76ecedd053b87c1(player)) {
        continue;
      }

      if(recondrone_ismarked(player)) {
        continue;
      }

      var_54e4405a5938ecfc++;
      helper_drone::function_59e8ba745c0ce27d(self.targetmarkergroup, player, 1);
      isvisible = helper_drone::helperdrone_canseetarget(player);
      isinreticle = droneowner function_fe4d398293d70efc(player, 70, 50);
      isinrange = function_5c048b824a93d619(player);
      hascoldblooded = isPlayer(player) && isDefined(player.perks["specialty_noscopeoutline"]) || player.var_c3b902d41fc3529d;

      if(isinreticle && hascoldblooded) {
        self.targethascoldblooded = 1;
      }

      if(isinreticle && !isinrange) {
        self.targetisnotinmarkingrange = 1;
      }

      if(isinrange) {
        self.anyoneisinmarkingrange = 1;
      }

      if(hascoldblooded) {
        helper_drone::function_59e8ba745c0ce27d(self.targetmarkergroup, player, 3);
        continue;
      }

      if((!isinrange || !isvisible) && self.ispiloted) {
        helper_drone::function_59e8ba745c0ce27d(self.targetmarkergroup, player, 0);

        if(self.repeatuse) {
          player thread function_bc8c8dad3d7d1027(self);
        }

        continue;
      }

      if(!isinreticle) {
        continue;
      }

      if(self.markingtarget) {
        continue;
      }

      thread function_a128781df7b61a20(player, function_fa52912722ef59ae());
      droneowner callback::callback(#"hash_8727d50d5602d56a", {
        #objweapon: self, #idamage: 0, #inflictor: droneowner, #attacker: droneowner, #victim: player
      });
    }

    var_54e4405a5938ecfc = 0;
    waitframe();
  }
}

function private function_fa52912722ef59ae() {
  if(!self.var_83f598b130c2ce49) {
    return "enemy";
  }

  switch (self.var_83f598b130c2ce49) {
    case #"hash_f22e325ccd2fb214":
      return "vehicle";
    default:
      return "enemy";
  }
}

function function_79cffad9943d904d(config) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"switch_modes");
  self.owner endon(#"disconnect");
  reticlestate = 0;

  while(true) {
    if(self.markingtarget && reticlestate == 0) {
      self.owner setclientomnvar("ui_rcd_outer_ring", 1);
      reticlestate = 1;
    } else if(!self.markingtarget && reticlestate == 1) {
      self.owner setclientomnvar("ui_rcd_outer_ring", 0);
      reticlestate = 0;
    }

    waitframe();
  }
}

function function_348e75efd55b653f(config) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"switch_modes");
  self.owner endon(#"disconnect");

  while(true) {
    if(self.targethascoldblooded) {
      self.owner setclientomnvar("ui_rcd_notification", 3);
    } else if(self.targetisnotinmarkingrange) {
      self.owner setclientomnvar("ui_rcd_notification", 1);
    } else if(!self.anyoneisinmarkingrange) {
      self.owner setclientomnvar("ui_rcd_notification", 2);
    } else {
      self.owner setclientomnvar("ui_rcd_notification", 0);
    }

    waitframe();
  }
}

function function_a35d4d18f8290186(config) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"explode");
  self endon(#"switch_modes");
  self.owner endon(#"disconnect");
  self.targetsinouterradius = [];

  while(true) {
    if(!self.owner) {
      return;
    }

    targetarray = function_71ffb393cf1aee15();

    if(level.additionalrecondronetargets) {
      var_5e22077dad694eaa = [];

      foreach(target in level.additionalrecondronetargets) {
        if(isDefined(target.datakey)) {
          if(flags::gameflag("prematch_done")) {
            if(utility::issharedfuncdefined(#"player", #"isplayeronintelchallenge")) {
              if([[utility::getsharedfunc(#"player", #"isplayeronintelchallenge")]](self.owner, target.datakey)) {
                var_5e22077dad694eaa[var_5e22077dad694eaa.size] = target;
              }
            }
          }

          continue;
        }

        var_5e22077dad694eaa[var_5e22077dad694eaa.size] = target;
      }

      combinedarray = arraycombine(targetarray, var_5e22077dad694eaa);
    } else {
      combinedarray = targetarray;
    }

    if(utility::issharedfuncdefined(#"helper_drone", #"hash_8b555f9284e25f65")) {
      combinedarray = self[[utility::getsharedfunc(#"helper_drone", #"hash_8b555f9284e25f65")]](config);
    }

    foreach(ent in combinedarray) {
      if(!function_f21d4db944da7a2(ent)) {
        continue;
      }

      thread function_23629954d9425187(ent);
    }

    waitframe();
  }
}

function function_23629954d9425187(target) {
  droneowner = self.owner;
  droneowner endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"explode");
  self endon(#"switch_modes");

  if(!isDefined(self.targetmarkergroup)) {
    return;
  }

  self.targetsinouterradius[self.targetsinouterradius.size] = target;
  targetmarkergroups::targetmarkergroup_markentity(target, self.targetmarkergroup, 0);

  while(isDefined(target)) {
    if(isPlayer(target)) {
      if(!player::isreallyalive(target)) {
        break;
      }
    }

    if(isagent(target) && !isalive(target)) {
      break;
    }

    config = level.helperdronesettings[self.helperdronetype];

    if(config.var_8882e489606fbd21 && !self.owner function_fe4d398293d70efc(target, 70, 300)) {
      break;
    }

    if(!recondrone_isindetectrange(target)) {
      break;
    }

    if(!targetmarkergroups::function_8057fbde5c4ad4d2(target, self.targetmarkergroup)) {
      break;
    }

    waitframe();
  }

  if(isDefined(target)) {
    if(targetmarkergroups::targetmarkergroupexists(self.targetmarkergroup) && targetmarkergroups::function_8057fbde5c4ad4d2(target, self.targetmarkergroup) && !recondrone_ismarked(target)) {
      targetmarkergroups::targetmarkergroup_unmarkentity(target, self.targetmarkergroup);
    }

    if(arraycontains(self.targetsinouterradius, target)) {
      self.targetsinouterradius = arrayremove(self.targetsinouterradius, target);
    }

    return;
  }

  self.targetsinouterradius = function_5713d46873b29625(self.targetsinouterradius);
}

function function_baee522ffb64c56f(config) {
  self endon(#"death");
  self endon(#"explode");
  self endon(#"leaving");
  self endon(#"hash_2bbef33a0253bc19");
  self.owner endon(#"disconnect");
  self waittill(#"switch_modes");
  groundtracestart = self.origin;
  groundtraceend = self.origin - (0, 0, 10000);
  contentoverride = trace::create_world_contents();
  groundtrace = trace::ray_trace(groundtracestart, groundtraceend, self, contentoverride);
  markingorigin = groundtraceend;

  if(isDefined(groundtrace["hittype"]) && groundtrace["hittype"] != "hittype_none") {
    markingorigin = groundtrace["position"];
  }

  markingradius = 1750;
  markingheight = self.origin[2] - markingorigin[2];

  while(true) {
    potentialtargets = undefined;

    if(utility::issharedfuncdefined(#"helper_drone", #"hash_8b555f9284e25f65")) {
      potentialtargets = self[[utility::getsharedfunc(#"helper_drone", #"hash_8b555f9284e25f65")]](config);
    } else if(level.teambased) {
      potentialtargets = utility::playersincylinder(markingorigin, markingradius, undefined, markingheight, self.team);
    } else {
      potentialtargets = utility::playersincylinder(markingorigin, markingradius, self.owner, markingheight);
    }

    waitforcooldown = 0;

    foreach(target in potentialtargets) {
      if(function_481ac92b9a249bdf(target)) {
        function_a128781df7b61a20(target, "enemy", 1);
        waitforcooldown = 1;
        break;
      }
    }

    if(waitforcooldown) {
      wait 3;
      continue;
    }

    wait 0.5;
  }
}

function function_bc8c8dad3d7d1027(drone) {
  drone.owner endon(#"disconnect");
  level endon(#"game_ended");
  drone endon(#"death");
  drone endon(#"explode");
  drone endon(#"switch_modes");
  self notify(#"hash_3465a667e1624869");
  self endon(#"hash_3465a667e1624869");

  if(!isDefined(drone.targetmarkergroup)) {
    return;
  }

  while(drone.ispiloted) {
    if(level.var_9ba524a5a23203ac) {
      var_e0c119446b0595b9 = drone helper_drone::helperdrone_canseetarget(self);

      if(!var_e0c119446b0595b9) {
        break;
      }
    }

    waitframe();
  }

  while(true) {
    if(isPlayer(self)) {
      if(!player::isreallyalive(self)) {
        break;
      }
    }

    if(!drone helper_drone::helperdrone_canseetarget(self, 1) || !drone function_5c048b824a93d619(self)) {
      break;
    }

    waitframe();
  }

  targetmarkergroups::targetmarkergroup_unmarkentity(self, drone.targetmarkergroup);
}

function function_a128781df7b61a20(target, targettype, automarker) {
  droneowner = self.owner;
  droneowner endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"explode");
  self endon(#"switch_modes");
  markdata = spawnStruct();
  markdata.target = target;
  markdata.targetnum = target function_f7fe248d4f134ebe();
  markdata.markingent = self;
  markdata.owner = droneowner;
  markdata.ownerteam = droneowner.team;
  markdata.outlineid = undefined;
  markdata.headicon = undefined;
  markdata.beingmarked = undefined;
  markdata.reconmarked = undefined;
  markdata.notifytoendmark = "unmarked_" + markdata.targetnum;

  if(!isDefined(markdata.targetnum)) {
    return;
  }

  if(int(markdata.targetnum) && markdata.targetnum > function_baaf37c0fcd605c1() - 1) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(!isDefined(self.targetmarkergroup) && !automarker) {
    return;
  }

  markdata.beingmarked = 1;
  self.markingtarget = 1;
  self.owner notify(#"marking_target");
  var_943be17e54d3e21 = function_637e42fd8cfc4a04();
  self.owner playlocalsound("recon_drone_marking_owner", undefined, 1);
  self setscriptablepartstate("target_glint", "on");

  if(automarker) {
    self setlookatent(target);
  }

  while(var_943be17e54d3e21 > 0) {
    if(!isDefined(target)) {
      return;
    }

    isstillvalidtarget = (!isPlayer(target) && !isagent(target) || player::isreallyalive(target)) && (automarker && helper_drone::helperdrone_canseetarget(target, 1) && function_5c048b824a93d619(target) || droneowner function_fe4d398293d70efc(target, 70, 50));

    if(!isstillvalidtarget) {
      markdata.beingmarked = undefined;
      self.markingtarget = undefined;
      self.owner stoplocalsound("recon_drone_marking_owner");

      foreach(spectator in self.var_4dd568ec84193dd2) {
        if(!isDefined(spectator)) {
          continue;
        }

        spectator stoplocalsound("recon_drone_marking_owner");
      }

      self setscriptablepartstate("target_glint", "off");
      self clearlookatent();
      return;
    }

    var_943be17e54d3e21 -= 0.05;
    wait 0.05;
  }

  if(isDefined(target.recondronemarkedcb)) {
    [[target.recondronemarkedcb]](droneowner, target);
  }

  droneowner callback::callback(#"hash_2fe6e340a46bbf0f", {
    #target: target, #droneowner: droneowner
  });
  self clearlookatent();
  self setscriptablepartstate("target_glint", "off");
  thread function_536b4910f7f91426();
  markdata.reconmarked = 1;
  self.markingtarget = undefined;
  function_2cfcbc130f2dd570(markdata, undefined, automarker);
  self.owner playlocalsound("recon_drone_marked_owner", undefined, 1);
  self.owner stoplocalsound("recon_drone_marking_owner");

  foreach(spectator in self.var_4dd568ec84193dd2) {
    if(!spectator) {
      continue;
    }

    spectator stoplocalsound("recon_drone_marking_owner");
  }

  function_84e271a577fb97cc(1, markdata.targetnum, markdata.ownerteam, 1);

  if(!automarker) {
    helper_drone::function_59e8ba745c0ce27d(self.targetmarkergroup, target, 2);
  }

  function_b8e29e2875b45661(target, targettype);

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self.owner))) {
    if(isDefined(self.owner.leaderboarddata["reconDroneMarks"])) {
      self.owner.leaderboarddata["reconDroneMarks"] = self.owner.leaderboarddata["reconDroneMarks"] + 1;
    }

    if(isDefined(level.leaderboardfunc["reconDroneMarks"])) {
      [[level.leaderboardfunc["reconDroneMarks"]]](self.owner, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x7b>");

    if(isDefined(self.owner.pers["reconDroneMarks"])) {
      self.owner.pers["reconDroneMarks"] = self.owner.pers["reconDroneMarks"] + 1;
    }
  }

  if(utility::issharedfuncdefined(#"supers", #"hash_fc677b6b2e7fd6bf")) {
    self.owner[[utility::getsharedfunc(#"supers", #"hash_fc677b6b2e7fd6bf")]]("super_recon_drone");
  }

  self.usedcount++;
  timeout = 5;

  if(utility::issharedfuncdefined(#"helper_drone", #"custommarkduration")) {
    timeout = [[utility::getsharedfunc(#"helper_drone", #"custommarkduration")]]();
  }

  if(isDefined(self.owner.perks["specialty_improved_target_mark"])) {
    timeout += 2;
  }

  target.var_829239c4c3a4a64[markdata.ownerteam] = gettime() + timeout * 1000;
  thread function_a8cd2b1fd2d9ebe(markdata, timeout);
  thread utility::callsharedfunc(#"analytics", #"hash_c7076e2f7f3569a0", {
    #eventid: self.eventid, #equipref: "equip_recondrone", #victim: target, #ent: self, #owner: droneowner
  });
}

function function_b8e29e2875b45661(target, targettype) {
  if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
    self.owner thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](hashcat(getxhash(self.helperdronetype), "_", targettype, "_marked"));
  }

  if(utility::issharedfuncdefined(#"player", #"playerhasmoved")) {
    self.owner thread[[utility::getsharedfunc(#"player", #"playerhasmoved")]]();
  }
}

function function_a8cd2b1fd2d9ebe(markdata, timeout) {
  level endon(#"game_ended");
  target = markdata.target;
  target endon(markdata.notifytoendmark);
  function_c8ae6bd452680293(markdata, timeout);
  function_19e4b75067119bdc(markdata);
}

function function_c8ae6bd452680293(markdata, timeout) {
  droneowner = self.owner;
  droneowner endon(#"disconnect");
  target = markdata.target;
  target endon(#"death");
  starttime = gettime();

  while(gettime() <= starttime + timeout * 1000) {
    if(isDefined(self) && isDefined(self.owner) && self.ispiloted && self.owner function_fe4d398293d70efc(target, 70, 50) && function_5c048b824a93d619(target) && helper_drone::helperdrone_canseetarget(target)) {
      starttime = gettime();
    }

    wait 0.05;
  }
}

function function_2de5f68835eaa77e(markingdrone, target) {
  return arraycontains(markingdrone.targetsinouterradius, target);
}

function function_5c048b824a93d619(target) {
  config = level.helperdronesettings[self.helperdronetype];
  isbigmap = game_utility::islargemap();
  var_26961689c3c3ddea = isbigmap ? config.var_c069a84757495b12 : config.var_56f14c50d828adbe;
  var_26961689c3c3ddea = target function_d3ca5bf7385a2bcf() ? 250000 : var_26961689c3c3ddea;

  if(isDefined(target.markdistanceoverride)) {
    var_26961689c3c3ddea = target.markdistanceoverride;
  }

  targetpos = target.origin;

  if(isPlayer(target)) {
    targetpos = target utility::function_68061c3d21a6d57a();
  }

  return distancesquared(self.origin, targetpos) < var_26961689c3c3ddea;
}

function recondrone_isindetectrange(target) {
  detectrange = 25000000;

  if(target function_d3ca5bf7385a2bcf()) {
    detectrange = 562500;
  }

  return distancesquared(self.origin, target.origin) < detectrange;
}

function function_b02810a901ee4809(target) {
  detectrange = 3062500;

  if(target function_d3ca5bf7385a2bcf()) {
    detectrange = 250000;
  }

  return distancesquared(self.origin, target.origin) < detectrange;
}

function function_76ecedd053b87c1(target) {
  if(!isDefined(self.enemiesmarked)) {
    return false;
  }

  markdata = self.enemiesmarked[target function_f7fe248d4f134ebe()];

  if(!isDefined(markdata)) {
    return false;
  }

  return isDefined(markdata.beingmarked);
}

function recondrone_ismarked(target) {
  if(!isDefined(self.enemiesmarked)) {
    return false;
  }

  markdata = self.enemiesmarked[target function_f7fe248d4f134ebe()];

  if(!isDefined(markdata)) {
    return false;
  }

  return istrue(markdata.reconmarked);
}

function function_637e42fd8cfc4a04() {
  return self.ispiloted ? 0.75 : 1;
}

function function_8b9dcee2d6965764(target, markpos, drone, timeout) {
  markdata = spawnStruct();
  markdata.target = target;
  markdata.targetnum = target function_f7fe248d4f134ebe();
  markdata.outlineid = undefined;
  markdata.headicon = undefined;
  var_23187a3aebf42293 = spawn("script_model", markpos);
  var_23187a3aebf42293 setModel("tag_origin");
  showto = undefined;

  if(level.teambased) {
    showto = [];

    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      if(player.team != self.team) {
        continue;
      }

      showto[showto.size] = player;
    }
  } else {
    showto = self.owner;
  }

  if(!isDefined(showto)) {
    assertmsg("<dev string:xa1>");
    return;
  }

  if(isarray(showto) && showto.size == 0) {
    assertmsg("<dev string:xdd>");
    return;
  }

  if(true) {
    markicon = "hud_icon_new_marked";

    if(entityheadicons::function_aeb3fc6af7792562()) {
      markicon = "hud_icon_head_marked";
    }

    markdata.headicon = var_23187a3aebf42293 entityheadicons::setheadicon_singleimage(showto, markicon, 15, 1, 5000, 500, undefined, 1, 1);
  }

  thread function_acc81c39fcf7add5(markdata, var_23187a3aebf42293, timeout);
}

function function_acc81c39fcf7add5(markdata, var_74edcdf8b319dfa4, timeout) {
  level endon(#"game_ended");
  utility::waittill_any_timeout(timeout, "death", "explode");

  if(isDefined(markdata.icon)) {
    entityheadicons::setheadicon_deleteicon(markdata.icon);

    if(isDefined(var_74edcdf8b319dfa4)) {
      var_74edcdf8b319dfa4 delete();
    }
  }

  if(isDefined(markdata.target)) {
    markdata.target.locationmarked = undefined;
  }

  self.enemiesmarked[markdata.targetnum] = undefined;
}

function function_2cfcbc130f2dd570(markdata, timeout, var_c6417d5673431a4) {
  target = markdata.target;
  self.enemiesmarked[markdata.targetnum] = markdata;
  markicon = "hud_icon_new_marked";

  if(entityheadicons::function_aeb3fc6af7792562()) {
    markicon = "hud_icon_head_marked";
  }

  var_f973a055a629002d = 8;

  if(isPlayer(target)) {
    if(false) {
      if(level.teambased) {
        if(utility::issharedfuncdefined(#"outline", #"outlineenableforteam")) {
          markdata.outlineid = [[utility::getsharedfunc(#"outline", #"outlineenableforteam")]](target, "orange", self.owner.team, 0, 1, 0, "killstreak");
        }
      } else if(utility::issharedfuncdefined(#"outline", #"outlineenableforplayer")) {
        markdata.outlineid = [[utility::getsharedfunc(#"outline", #"outlineenableforplayer")]](target, "orange", self.owner, 0, 1, 0, "killstreak");
      }

      if(utility::issharedfuncdefined(#"outline", #"hash_ad068ada1bc7aadd")) {
        target[[utility::getsharedfunc(#"outline", #"hash_ad068ada1bc7aadd")]](5, 0, 1);
      }
    }

    target thread snapshot::function_23f4614f16363579();
    target snapshot::function_c802f1ac50040a2c();
    target playlocalsound("recon_drone_spotted_plr");
  } else if(false) {
    markstruct = function_a8442262d245b063(markicon, var_f973a055a629002d, target);
    markicon = markstruct.weaponicon;
    var_f973a055a629002d = markstruct.weaponoffset;
  }

  if(self.isthermalenabled) {
    challenges::function_4fd386d590e901d8(self, #"hash_c50cf868c6994df3", #"hash_332d889bbbece284");
  }

  if(var_c6417d5673431a4) {
    challenges::function_4fd386d590e901d8(self, #"hash_c50cf868c6994df3", #"hash_cc7b1a310d04d349");
  }

  challenges::function_4fd386d590e901d8(self, #"hash_c50cf868c6994df3", #"mark_target");
  var_d688e00f6cfaa9e5 = {
    #var_5d07cd20f83ad137: "super_recon_drone", #var_36b1322197cbf723: self, #victim: target, #attacker: self.owner
  };
  callback::callback(#"hash_bc9881286e7ea276", var_d688e00f6cfaa9e5);
  self.owner challenges::function_a0936b0e5b4550f3("super_recon_drone", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"hit"));
  self.owner notify(#"hash_fda4babd805450fb");

  if(true) {
    markdata.headicon = target entityheadicons::setheadicon_singleimage([], markicon, var_f973a055a629002d, 1, 4000, 500, undefined, 1, 1);
    function_88952d70abec2f91(markdata);
  }

  if(utility::issharedfuncdefined(#"helper_drone", #"watchmarkingentstatus")) {
    self thread[[utility::getsharedfunc(#"helper_drone", #"watchmarkingentstatus")]](markdata);
  }
}

function function_a8442262d245b063(defaulticon, defaultoffset, target) {
  weaponicon = defaulticon;
  weaponoffset = defaultoffset;
  weaponstruct = spawnStruct();

  if(isDefined(target.weapon_name)) {
    weaponref = undefined;

    if(issubstr(target.weapon_name, "claymore")) {
      weaponref = "equip_claymore";
    } else if(issubstr(target.weapon_name, "c4")) {
      weaponref = "equip_c4";
    } else if(issubstr(target.weapon_name, "atMine")) {
      weaponref = "equip_at_mine";
    } else if(issubstr(target.weapon_name, "trophy")) {
      weaponref = "equip_trophy";
    }

    if(isDefined(weaponref)) {
      equipinfo = undefined;

      if(utility::issharedfuncdefined(#"equipment", #"getequipmenttableinfo")) {
        equipinfo = [[utility::getsharedfunc(#"equipment", #"getequipmenttableinfo")]](weaponref);
      }

      weaponicon = equipinfo.image;
    }
  } else if(isDefined(target.streakinfo)) {
    streakref = target.streakinfo.streakname;
    streakbundle = level.streakglobals.streakbundles[streakref];
    weaponicon = isDefined(streakbundle) && isDefined(streakbundle.overheadicon) ? streakbundle.overheadicon : "";
    weaponoffset = 75;
  }

  weaponstruct.weaponicon = weaponicon;
  weaponstruct.weaponoffset = weaponoffset;
  return weaponstruct;
}

function function_88952d70abec2f91(markdata) {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      return;
    }

    function_27f725feb4b40f2d(markdata, player);
  }
}

function function_27f725feb4b40f2d(markdata, player) {
  isfriendly = player_utility::isfriendly(markdata.ownerteam, player);

  if(!level.teambased) {
    if(markdata.owner == player) {
      isfriendly = 1;
    }
  }

  isowner = isDefined(markdata.markingent) && player == markdata.markingent.owner;
  ispiloted = isDefined(markdata.markingent) && markdata.markingent.ispiloted;
  ispilot = isowner && ispiloted;

  if(isDefined(markdata.headicon)) {
    if(isfriendly && !ispilot) {
      entityheadicons::setheadicon_addclienttomask(markdata.headicon, player);
      return;
    }

    entityheadicons::setheadicon_removeclientfrommask(markdata.headicon, player);
  }
}

function function_19e4b75067119bdc(markdata) {
  entityheadicons::setheadicon_deleteicon(markdata.headicon);

  if(isDefined(markdata.target)) {
    markdata.reconmarked = undefined;
    markdata.beingmarked = undefined;
    function_84e271a577fb97cc(1, markdata.targetnum, markdata.ownerteam, 0);

    if(isDefined(self)) {
      self.enemiesmarked[markdata.targetnum] = undefined;
    }

    if(isPlayer(markdata.target) && 0) {
      if(utility::issharedfuncdefined(#"outline", #"outlinedisable")) {
        [[utility::getsharedfunc(#"outline", #"outlinedisable")]](markdata.outlineid, markdata.target);
      }

      if(utility::issharedfuncdefined(#"outline", #"hash_ce25f2d2639fdd76")) {
        markdata.target[[utility::getsharedfunc(#"outline", #"hash_ce25f2d2639fdd76")]]();
      }
    }

    if(isDefined(self) && isDefined(self.targetmarkergroup)) {
      targetmarkergroups::targetmarkergroup_unmarkentity(markdata.target, self.targetmarkergroup);
    }

    markdata.target notify(markdata.notifytoendmark);
    return;
  }

  if(self) {
    self.enemiesmarked[markdata.targetnum] = undefined;
  }
}

function recondrone_exit() {
  if(self.repeatuse && !self.var_35cd117a28c7cb78) {
    self.owner player_utility::stopwatchingthermalinputchange();
    self.owner common_item::function_b03dfc0306cdc37();
    self.owner setclientomnvar("ui_block_fu_not_ready_error", 1);
    self notify(#"switch_modes");

    if(isDefined(self.targetmarkergroup)) {
      targetmarkergroups::targetmarkergroup_off(self.targetmarkergroup);
      self.targetmarkergroup = undefined;
    }

    if(emp_debuff::is_empd()) {
      helper_drone::function_f3897bba9c46b35f(0);
    }

    killstreak_utility::function_82efbf260da9f6f();
    function_93d7c3cc158b79e9(self.owner);

    if(isDefined(self.owner.super) && isDefined(self.owner.super.staticdata) && isDefined(self.owner.super.staticdata.id)) {
      self.owner setclientomnvar("ui_field_upgrade_use", self.owner.super.staticdata.id);
    }

    if(self getscriptableparthasstate("engine_sfx", "npc_sfx")) {
      self setscriptablepartstate("engine_sfx", "npc_sfx", 1);
    }

    self.owner clearsoundsubmix("mp_recon_drone", 0.2);
    config = level.helperdronesettings[self.helperdronetype];

    if(!config.var_17e473e12ced7138) {
      thread function_2563c620d2a20161(self.origin);
    }

    return;
  }

  thread recondrone_leave();
}

function function_2563c620d2a20161(var_1d9891be8ab55a12) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"explode");
  self.owner endon(#"hash_7b75a8f3a36c4883");
  wait 0.05;
  recondronesettings = level.helperdronesettings[self.helperdronetype];
  autospeed = recondronesettings.speed * 0.5;
  autoaccel = recondronesettings.accel * 2;
  autodecel = autoaccel * 0.5;
  self vehicle_setspeed(autospeed, autoaccel, autodecel);
  self sethoverparams(1, 5, 5);
  self setvehgoalpos(var_1d9891be8ab55a12, 1);
  self waittill(#"goal");
  var_879d6f3b2b3146cd = 200;
  var_cd46785a36fec111 = var_879d6f3b2b3146cd * var_879d6f3b2b3146cd;

  while(true) {
    if(distancesquared(self.origin, var_1d9891be8ab55a12) >= var_cd46785a36fec111) {
      self setvehgoalpos(var_1d9891be8ab55a12, 1);
      self waittill(#"goal");
    }

    waitframe();
  }
}

function function_5f4550b9b550fab9(config) {
  self setscriptablepartstate("body_damage_heavy", "on", 0);
  msg = utility::waittill_notify_or_timeout_return("collision", 0.5);
  function_92b1d5858bf6f8de(config);
}

function function_92b1d5858bf6f8de(config) {
  self setscriptablepartstate("hide_body", "on", 0);
  helper_drone::function_e44894e06827a3a9();
  wait 0.25;
}

function recondrone_leave(timeout) {
  thread helper_drone::helperdrone_explode(0, 1, timeout);
}

function recondrone_explode(config, wasdestroyed, wasexited, wastimedout, wasdetonated, thirdperson, damagedata) {
  if(utility::issharedfuncdefined(#"game", #"clearoob")) {
    [[utility::getsharedfunc(#"game", #"clearoob")]](self, 1);
  }

  if(isDefined(self.container)) {
    spawnoptions = common_item::function_b5f9898fe07a29f9(self.container);

    foreach(item in self.container.contents) {
      if(item.lootid) {
        itembundle = common_item::function_b202b16941992cca(item.lootid);
        common_item::function_61c2c0251e742ffd(itembundle, item.quantity, spawnoptions);
      }
    }
  }

  self.var_7152fee8d1f4f54a = undefined;
  utility::callsharedfunc(#"jamming_system", #"hash_216d35a250cd860", self);
  emp_debuff::clear_emp(1);

  if(self.ispiloted) {
    function_93d7c3cc158b79e9(self.owner);
  }

  if(isDefined(self.owner) && isDefined(self.owner.super)) {
    self.owner setclientomnvar("ui_block_fu_not_ready_error", 0);
    self.owner setclientomnvar("ui_field_upgrade_use", 0);
  }

  thread utility::callsharedfunc(#"analytics", #"hash_e348d92f8fdade0c", {
    #position: self.origin, #equipref: "equip_recondrone", #ent: self, #owner: self.owner
  });

  if(config.var_17e473e12ced7138) {
    self setscriptablepartstate("lights", "off", 0);
    self vehphys_enablecollisioncallback(1);
    self.iscrashing = 1;
    self vehphys_crash();
    return;
  }

  helper_drone::function_e44894e06827a3a9();
}

function function_93d7c3cc158b79e9(player) {
  if(!isDefined(player)) {
    return;
  }

  player val::group_reset("reconDrone_deploy");

  if(self.var_73cce24380743112) {
    self thread[[self.var_73cce24380743112]](self, 1);
  }

  dronetype = self.helperdronetype;
  config = level.helperdronesettings[dronetype];
  self.ispiloted = 0;

  if(utility::issharedfuncdefined(#"supers", #"setsuperisactive") && !self.var_35cd117a28c7cb78) {
    self.owner thread[[utility::getsharedfunc(#"supers", #"setsuperisactive")]](0);
  }

  if(isDefined(self.playersfx)) {
    self.playersfx delete();
  }

  if(isDefined(self.enemiesmarked)) {
    foreach(markdata in self.enemiesmarked) {
      function_27f725feb4b40f2d(markdata, player);
    }
  }

  tabletweapon = "ks_remote_drone_mp";

  if(self.var_99e2d83f9d0b250a) {
    tabletweapon = "ks_remote_device_mp";
  }

  player thread recondrone_takedeployweapon(1, tabletweapon);
  player helper_drone::helperdrone_takeplayerfauxremote(self.streakinfo);
  player painvisionon();

  if(config.var_30e7bbc9ee1bd839 && config.var_ced7a8b7675971ac) {
    pbgpostfxbundleend(player, config.var_ced7a8b7675971ac);
  } else {
    player killstreak_utility::killstreak_setmainvision("");
  }

  if(self.isthermalenabled) {
    player player_utility::setthermalvision(0);
  }

  player thread helper_drone::function_ab65cb511ffc8807();

  if(!config.var_17e473e12ced7138) {
    player cameraunlink();
    player player::_freezecontrols(0, 1, "reconDrone");
    player player::_freezelookcontrols(0, 1);
    player val::group_reset("reconDrone_use");
  }

  if(!self.var_a680c9885358541d) {
    if(config.var_17e473e12ced7138) {
      player leavevehicle(0);
    } else {
      player remotecontrolvehicleoff();
    }
  }

  player val::group_reset("reconDrone_switch");
  self.owner common_item::function_b03dfc0306cdc37();
  player render_utility::function_7d5ac95f0cd3294a();
  killstreak_utility::movingplatform_playerunlink(player);

  if(player::isreallyalive(player) && isDefined(player.restoreangles)) {
    player setplayerangles((player.restoreangles[0], player.restoreangles[1], 0));
  }

  player.restoreangles = undefined;
  player killstreak_shared::killstreak_restorenvgstate();
}

function function_b4345f3be72b784b(var_27451f7144707023) {
  var_27451f7144707023.var_35cd117a28c7cb78 = 1;
  thread function_61677f012ceb23c0(var_27451f7144707023, "recon_drone_dmz_mission", "super_recon_drone_dmz_mission");
}

function function_61677f012ceb23c0(var_27451f7144707023, streakname = "radar_drone_recon", supername = "super_recon_drone") {
  forward = anglesToForward(self getplayerangles()) * getdvarint(@ "hash_501a58001996afaf", 200);
  upvelocity = getdvarint(@ "hash_1134c17dc93bd4a5", 180);
  velocity = self getvelocity() + forward + (0, 0, upvelocity);
  var_715897adf964bd99 = getdvarfloat(@ "hash_6fe18edd9fa8d32f", 0);
  wait var_715897adf964bd99;

  if(getdvarint(@ "hash_91d9d9cd261c02dc", 0) == 1) {
    return;
  }

  thread function_f532fca6dd33c285(var_27451f7144707023);
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  success = 0;
  streakinfo = killstreak_utility::createstreakinfo(streakname, self);
  streakinfo.issuper = 1;
  streakinfo.superid = level.superglobals.staticsuperdata[supername ?? "super_recon_drone"].id;
  streakinfo.superref = level.superglobals.staticsuperdata[supername ?? "super_recon_drone"].ref;
  val::group_set("reconDrone_deploy", 0);
  explodedata = function_ed0d6a08a44478aa(var_27451f7144707023);
  spawndata = function_f3ac06b9127affd9(explodedata, streakname);
  velocity *= getdvarfloat(@ "hash_3b3975617ba25768", 1);

  if(!isDefined(spawndata) || self.isinsideelevator || train_utility::player_standing_on_train()) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("KILLSTREAKS/NOT_ENOUGH_SPACE");
    }

    success = 0;
  } else if(!function_3efdf5bbd83ef068(streakinfo, 1)) {
    thread recondrone_watchcleanupreserved(streakinfo, 0);

    if(vehicle_tracking::reserve_vehicle()) {
      self.reconvehiclereserved = 1;
      var_cf2b4c1b2e7d9885 = spawndata;
      challenges::function_4fd386d590e901d8(var_cf2b4c1b2e7d9885, #"hash_c50cf868c6994df3", #"use");
      var_d688e00f6cfaa9e5 = {
        #var_5d07cd20f83ad137: "super_recon_drone", #var_36b1322197cbf723: var_cf2b4c1b2e7d9885, #var_ed563b14e3256429: var_cf2b4c1b2e7d9885.owner
      };
      callback::callback(#"hash_2af4adf11224c49a", var_d688e00f6cfaa9e5);
      thread recondrone_watchcleanupreserved(streakinfo, 1);
      thread function_a900c4a0299aa10c(streakinfo, spawndata, velocity);
      success = 1;
    } else {
      thread recondrone_cleanupreserved(streakinfo, 0);
    }
  }

  if(!success) {
    if(!spawndata.var_35cd117a28c7cb78) {
      supers_mp::refundsuper();
    }

    val::group_reset("reconDrone_deploy");

    if(isDefined(var_27451f7144707023)) {
      thread function_684efeafe7c09ec1(var_27451f7144707023);
    }
  }
}

function private function_a35607bea26772ee(var_14e6975ef9e52a72, origin, var_4fc5416d09348232, newstruct = {}) {
  newstruct.origin = origin;
  newstruct.angles = var_14e6975ef9e52a72.angles;

  if(!var_4fc5416d09348232) {
    newstruct.velocity = var_14e6975ef9e52a72.velocity;
  }

  newstruct.var_dd760a4d42dd5369 = var_14e6975ef9e52a72.var_dd760a4d42dd5369;
  newstruct.var_35cd117a28c7cb78 = var_14e6975ef9e52a72.var_35cd117a28c7cb78;
  newstruct.var_513996341b409991 = var_14e6975ef9e52a72.var_513996341b409991;
  newstruct.var_83f598b130c2ce49 = var_14e6975ef9e52a72.var_83f598b130c2ce49;
  newstruct.var_c247804f6ab05021 = var_14e6975ef9e52a72.var_c247804f6ab05021;
  newstruct.owner = var_14e6975ef9e52a72.owner;
  return newstruct;
}

function function_f3ac06b9127affd9(explodedata, streakname) {
  var_379d73ba7ebbf076 = level.helperdronesettings[streakname ?? "radar_drone_recon"] ?? level.helperdronesettings["radar_drone_recon"];
  explodedata.angles = self.angles;
  contents = physics_createcontents(["physicscontents_glass", "physicscontents_vehicleclip", "physicscontents_missileclip", "physicscontents_clipshot"]);
  ignorearray = [self];
  position = explodedata.origin;
  var_79d1e5a09c003853 = position - utility::function_f02ebab438642e16();
  fwddir = utility::flatten_vector(var_79d1e5a09c003853);
  projdist = vectordot(var_79d1e5a09c003853, fwddir);
  extradist = 0;

  if(projdist < var_379d73ba7ebbf076.spawndist) {
    extradist = var_379d73ba7ebbf076.spawndist - projdist;
  }

  traceforward = trace::ray_trace(position, position + fwddir * extradist, ignorearray, contents);

  if(var_379d73ba7ebbf076.var_5656d6269df25e83) {
    level thread debug_utility::drawangles(position, explodedata.angles, 30, 4);
  }

  if(traceforward["hittype"] != "hittype_none") {
    if(var_379d73ba7ebbf076.var_5656d6269df25e83) {
      level thread debug_utility::drawsphere(traceforward["<dev string:x127>"], 2, 30, (1, 0, 0));
    }

    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("KILLSTREAKS/NOT_ENOUGH_SPACE");
    }

    return;
  }

  orientation = vectortoangles(fwddir);
  leftdir = anglestoleft(orientation);
  rightdir = anglestoright(orientation);
  updir = anglestoup(orientation);
  downdir = anglestoup(orientation) * -1;
  var_6f46dab7eea7751d = vectorNormalize(updir + leftdir);
  var_31bdc83fc174bb7a = vectorNormalize(updir + rightdir);
  var_c657b7b0fb4483b3 = vectorNormalize(downdir + rightdir);
  var_eea16f3afe0a8852 = vectorNormalize(downdir + leftdir);
  var_b8f007676eb5a36 = vectorNormalize(explodedata.velocity) * -2;
  dirvecs = [updir, var_6f46dab7eea7751d, var_31bdc83fc174bb7a, var_b8f007676eb5a36, leftdir, rightdir, var_c657b7b0fb4483b3, var_eea16f3afe0a8852, downdir];
  var_53d03402676acb78 = trace::sphere_trace_passed(position, position, 14, ignorearray, contents);

  if(var_53d03402676acb78) {
    return function_a35607bea26772ee(explodedata, position);
  }

  var_4508c55eab7eed9c = 26.775;
  saferadius = 8.925;

  foreach(dirvec in dirvecs) {
    startpos = position;
    endpos = startpos + dirvec * var_4508c55eab7eed9c;
    trace = trace::ray_trace(startpos, endpos, ignorearray, contents);
    var_b4e8bc115cca4840 = trace["position"];
    var_1022e337d835afac = trace::sphere_trace_passed(var_b4e8bc115cca4840, var_b4e8bc115cca4840, saferadius, ignorearray, contents);

    level thread debug_utility::drawsphere(var_b4e8bc115cca4840, saferadius, 2, var_1022e337d835afac ? (0, 1, 0) : (1, 0, 0));

    if(var_1022e337d835afac) {
      return function_a35607bea26772ee(explodedata, var_b4e8bc115cca4840);
    }
  }
}

function function_ed0d6a08a44478aa(var_27451f7144707023) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  explodedata = spawnStruct();
  childthread function_de0dfd2336e6bd2e(explodedata, var_27451f7144707023);
  explodetime = getdvarfloat(@ "hash_a58f7787fb9e6db8", 0.1);
  wait explodetime;
  function_a35607bea26772ee(var_27451f7144707023, var_27451f7144707023.origin, 1, explodedata);
  self notify(#"hash_8e856665b5d426a4");
  var_27451f7144707023 delete();
  return explodedata;
}

function function_de0dfd2336e6bd2e(explodedata, var_27451f7144707023) {
  self endon(#"hash_8e856665b5d426a4");
  explodedata.velocity = (0, 0, 0);

  while(true) {
    if(!isDefined(self)) {
      return;
    }

    if(!(isDefined(var_27451f7144707023) && isDefined(var_27451f7144707023.origin))) {
      return;
    }

    if(!isDefined(explodedata.lastorigin)) {
      explodedata.lastorigin = var_27451f7144707023.origin;
    }

    if(explodedata.lastorigin != var_27451f7144707023.origin) {
      explodedata.velocity = (var_27451f7144707023.origin - explodedata.lastorigin) / level.framedurationseconds;
      explodedata.lastorigin = var_27451f7144707023.origin;
    }

    waitframe();
  }
}

function function_f532fca6dd33c285(var_27451f7144707023) {
  level endon(#"game_ended");
  var_27451f7144707023 endon(#"death");
  utility::waittill_any("death_or_disconnect", "failed_recon_deployment");
  var_27451f7144707023 delete();
}

function recondrone_beginsuper() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a2af9a96a6611aca");
  self endon(#"recondroneunset");
  streakinfo = spawnStruct();
  streakinfo.streakname = "radar_drone_recon";
  streakinfo.weaponname = "ks_remote_drone_mp";
  streakinfo.issuper = 1;
  streakinfo.superid = level.superglobals.staticsuperdata["super_recon_drone"].id;
  streakinfo.superref = level.superglobals.staticsuperdata["super_recon_drone"].ref;

  if(isbrgamemode()) {
    streakinfo.var_9384480e6997afd7 = 1;
  }

  childthread helper_drone::function_a5f95568df49cf66(streakinfo.streakname);

  if(!isDefined(self.recondronesafespawn)) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]]("KILLSTREAKS/NOT_ENOUGH_SPACE");
    }

    return false;
  }

  if(!helper_drone::tryusehelperdroneearlyout(streakinfo, 1)) {
    self.recondronereserved = 1;
    thread recondrone_watchcleanupreserved(streakinfo, 0);

    if(vehicle_tracking::reserve_vehicle()) {
      self.reconvehiclereserved = 1;
      thread recondrone_watchcleanupreserved(streakinfo, 1);

      if(recondrone_givedeployweapon("ks_remote_drone_mp")) {
        thread recondrone_watchsuper(streakinfo);
        challenges::function_a0936b0e5b4550f3("super_recon_drone", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
        return true;
      } else {
        val::group_reset("reconDrone_switch");
        thread recondrone_takedeployweapon(1, "ks_remote_drone_mp");
        thread recondrone_cleanupreserved(streakinfo, 1);
      }
    } else {
      thread recondrone_cleanupreserved(streakinfo, 0);
    }
  }

  return false;
}

function function_3efdf5bbd83ef068(streakinfo, showerror) {
  if(utility::isusingremote()) {
    return true;
  }

  if(self.drones_disabled) {
    if(showerror) {
      if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
        self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/unavailable");
      }
    }

    return true;
  }

  var_5348e955fb6f2aa5 = helper_drone::function_82d83598f8412a9d(streakinfo, showerror);

  if(!var_5348e955fb6f2aa5) {
    return true;
  }

  var_ae9e5bcd4df7ca7 = helper_drone::function_522905ceb07e70e0(streakinfo, showerror);

  if(!var_ae9e5bcd4df7ca7) {
    if(utility::issharedfuncdefined(#"vehicle", #"decrementfauxvehiclecount")) {
      [[utility::getsharedfunc(#"vehicle", #"decrementfauxvehiclecount")]](1);
    }

    return true;
  }

  return false;
}

function recondrone_endsuper(fromdeath, attacker) {
  self notify(#"hash_a2af9a96a6611aca");
  self.recondronesafespawn = undefined;
  headiconid = self.recondronesuper.streakinfo.headiconid;

  if(isDefined(headiconid)) {
    entityheadicons::setheadicon_deleteicon(headiconid);
  }

  if(isDefined(self.recondronerefund)) {
    self.recondronerefund = undefined;

    if(utility::issharedfuncdefined(#"supers", #"givesuperpoints") && utility::issharedfuncdefined(#"supers", #"getsuperpointsneeded")) {
      self[[utility::getsharedfunc(#"supers", #"givesuperpoints")]]([[utility::getsharedfunc(#"supers", #"getsuperpointsneeded")]]());
    }
  }

  if(isDefined(self.recondronereserved)) {
    self.recondronereserved = undefined;
    streakinfo = spawnStruct();
    streakinfo.streakname = "radar_drone_recon";
    recondrone_cleanupreserved(streakinfo);
  }

  if(isDefined(self.reconvehiclereserved)) {
    self.reconvehiclereserved = undefined;
    vehicle_tracking::function_4f76f5b4541acef1();
  }
}

function function_a900c4a0299aa10c(streakinfo, spawndata, startingvelocity) {
  self endon(#"disconnect");
  result = function_69347a06f200511c(streakinfo, spawndata, startingvelocity);

  if(!result) {
    val::group_reset("reconDrone_switch");
    val::group_reset("reconDrone_deploy");

    if(utility::issharedfuncdefined(#"supers", #"superusefinished")) {
      self thread[[utility::getsharedfunc(#"supers", #"superusefinished")]](1);
    }

    return;
  }

  if(!level.helperdronesettings[streakinfo.streakname].repeatuse && utility::issharedfuncdefined(#"supers", #"superusefinished")) {
    self thread[[utility::getsharedfunc(#"supers", #"superusefinished")]](0);
  }
}

function function_69347a06f200511c(streakinfo, spawndata, startingvelocity) {
  self endon(#"death");
  self endon(#"hash_a2af9a96a6611aca");
  self endon(#"recondroneunset");

  if(utility::issharedfuncdefined(#"reconDrone", #"hash_66946d6fe4c28180")) {
    self[[utility::getsharedfunc(#"reconDrone", #"hash_66946d6fe4c28180")]]();
  }

  config = level.helperdronesettings[streakinfo.streakname];

  if(!config.var_17e473e12ced7138) {
    player::_freezecontrols(1, undefined, "reconDrone");
  }

  isinlaststand = player::isinlaststand(self);

  if(isDefined(spawndata) && !isinlaststand && !swim_common::isplayerunderwater()) {
    self.reconvehiclereserved = undefined;
    thread recondrone_watchcleanupreserved(streakinfo, 0);
    recondrone = recondrone_create(spawndata.origin, spawndata.angles, streakinfo.streakname, streakinfo, startingvelocity);
    recondrone.var_35cd117a28c7cb78 = spawndata.var_35cd117a28c7cb78;
    recondrone.var_513996341b409991 = spawndata.var_513996341b409991;
    recondrone.var_83f598b130c2ce49 = spawndata.var_83f598b130c2ce49;
    recondrone.var_c247804f6ab05021 = spawndata.var_c247804f6ab05021;

    if(isDefined(recondrone)) {
      recondrone.var_4b70483c15214db8 = 1;
      thread helper_drone::helperdrone_giveplayerfauxremote(streakinfo);
      utility::callsharedfunc(#"jamming_system", #"hash_b99e77a93a09b9d5", recondrone, &function_52ef4af6e1bf6ef2, &function_2825613e791fef04);
      recondrone recondrone_addtolists(recondrone, self);
      helper_drone::function_bc4c01fe510bb495(streakinfo);
      thread helper_drone::starthelperdrone(recondrone);
      thread recondrone_givedeployweapon("ks_remote_drone_mp", recondrone, 1, 1);
      battlechatter_mp::playkillstreakdeploydialog(streakinfo.streakname);

      if(isDefined(level.gametypebundle) && level.gametypebundle.var_e360b168744d9b7) {
        recondrone vehicleshowonminimap(0);
      }

      killstreak_utility::playkillstreakusedialog(streakinfo.streakname);
      recondrone helper_drone::helperdrone_notifyenemyplayersinrange(streakinfo.streakname);
      self notify(#"hash_e18b63d1eac1331b");
      return true;
    } else {
      if(!config.var_17e473e12ced7138) {
        player::_freezecontrols(0, 1, "reconDrone");
        helper_drone::helperdronecreationfailedfx(streakinfo.streakname);
      } else {
        thread function_684efeafe7c09ec1(spawndata.var_dd760a4d42dd5369);
      }

      return false;
    }
  } else if(!config.var_17e473e12ced7138) {
    helper_drone::helperdronecreationfailedfx(streakinfo.streakname);
    player::_freezecontrols(0, 1, "reconDrone");
  } else {
    thread function_684efeafe7c09ec1(spawndata.var_dd760a4d42dd5369);
  }

  if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
    self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/not_enough_space");
  }

  self notify(#"failed_recon_deployment");
  return false;
}

function function_684efeafe7c09ec1(var_dd760a4d42dd5369) {
  level endon(#"game_ended");
  var_dd760a4d42dd5369 setscriptablepartstate("exit", "on", 0);
  wait 0.25;

  if(isDefined(var_dd760a4d42dd5369)) {
    var_dd760a4d42dd5369 delete();
  }
}

function recondrone_watchsuper(streakinfo) {
  self endon(#"disconnect");
  result = recondrone_watchsuperinternal(streakinfo);

  if(!result) {
    val::group_reset("reconDrone_switch");
    val::group_reset("reconDrone_deploy");
    thread recondrone_takedeployweapon(1, "ks_remote_drone_mp");

    if(utility::issharedfuncdefined(#"supers", #"superusefinished")) {
      self thread[[utility::getsharedfunc(#"supers", #"superusefinished")]](1);
    }

    return;
  }

  if(!level.helperdronesettings[streakinfo.streakname].repeatuse && utility::issharedfuncdefined(#"supers", #"superusefinished")) {
    self thread[[utility::getsharedfunc(#"supers", #"superusefinished")]](0);
  }
}

function recondrone_watchsuperinternal(streakinfo) {
  self endon(#"death");
  self endon(#"hash_a2af9a96a6611aca");
  self endon(#"recondroneunset");
  thread recondrone_watchsuperendfromswitch();

  if(utility::issharedfuncdefined(#"reconDrone", #"hash_66946d6fe4c28180")) {
    self[[utility::getsharedfunc(#"reconDrone", #"hash_66946d6fe4c28180")]]();
  }

  val::group_set("reconDrone_deploy", 0);
  config = level.helperdronesettings[streakinfo.streakname];

  if(!config.var_17e473e12ced7138) {
    player::_freezecontrols(1, undefined, "reconDrone");
  }

  wait 1.85;
  childthread helper_drone::function_a5f95568df49cf66(streakinfo.streakname);
  wait 0.15;

  if(level.gameended) {
    self.recondronesafespawn = undefined;
  }

  isinlaststand = player::isinlaststand(self);

  if(isDefined(self.recondronesafespawn) && !isinlaststand) {
    self.reconvehiclereserved = undefined;
    thread recondrone_watchcleanupreserved(streakinfo, 0);
    recondrone = recondrone_create(self.recondronesafespawn, self.angles, streakinfo.streakname, streakinfo);
    self.recondronesafespawn = undefined;

    if(isDefined(recondrone)) {
      thread helper_drone::helperdrone_giveplayerfauxremote(streakinfo);
      utility::callsharedfunc(#"jamming_system", #"hash_b99e77a93a09b9d5", recondrone, &function_52ef4af6e1bf6ef2, &function_2825613e791fef04);
      recondrone recondrone_addtolists(recondrone, self);
      helper_drone::function_bc4c01fe510bb495(streakinfo);
      thread helper_drone::starthelperdrone(recondrone);
      battlechatter_mp::playkillstreakdeploydialog(streakinfo.streakname);

      if(isDefined(level.gametypebundle) && level.gametypebundle.var_e360b168744d9b7) {
        recondrone vehicleshowonminimap(0);
      }

      killstreak_utility::playkillstreakusedialog(streakinfo.streakname);
      recondrone helper_drone::helperdrone_notifyenemyplayersinrange(streakinfo.streakname);
      self notify(#"hash_e18b63d1eac1331b");
      return true;
    } else {
      if(!config.var_17e473e12ced7138) {
        player::_freezecontrols(0, 1, "reconDrone");
      }

      helper_drone::helperdronecreationfailedfx(streakinfo.streakname);
    }
  } else {
    helper_drone::helperdronecreationfailedfx(streakinfo.streakname);

    if(!config.var_17e473e12ced7138) {
      player::_freezecontrols(0, 1, "reconDrone");
    }
  }

  if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
    self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/not_enough_space");
  }

  self notify(#"failed_recon_deployment");
  return false;
}

function recondrone_watchsuperendfromswitch() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_a2af9a96a6611aca");
  self endon(#"recondroneunset");
  self endon(#"recondrone_watchsuperendfromswitch");
  objweapon = makeweapon("ks_remote_drone_mp");

  while(true) {
    if(self getcurrentweapon() != objweapon) {
      break;
    }

    waitframe();
  }
}

function recondrone_unsetsuper(fromdeath) {
  self notify(#"recondroneunset");

  if(true) {
    recondrone = self.recondronesuper;

    if(isDefined(recondrone)) {
      if(!recondrone.isdestroyed) {
        recondrone helper_drone::helperdrone_handledeathdamage();
      }
    }
  }

  thread recondrone_endsuper(fromdeath);
}

function recondrone_givedeployweapon(deployweaponname, existingdrone, switchimmediate, var_e90b0e794aa74425) {
  self endon(#"death_or_disconnect");
  self endon(#"recondroneweapontaken");
  self endon(#"hash_415fe527337747c2");
  self notify(#"hash_8836e7beaef873e3");
  self endon(#"hash_8836e7beaef873e3");
  objweapon = makeweapon(deployweaponname);

  if(!self hasweapon(objweapon) && objweapon.basename != "none") {
    inventory_utility::_giveweapon(objweapon);
  }

  config = level.helperdronesettings[existingdrone.helperdronetype];

  if(!config.var_17e473e12ced7138) {
    val::group_set("reconDrone_switch", 0);
  }

  thread function_b2610e2cf4508a59("melee_swipe_start", objweapon);
  thread function_b2610e2cf4508a59("weapon_change", objweapon);
  thread function_b2610e2cf4508a59("player_isHaywire", objweapon);

  if(isDefined(existingdrone)) {
    thread function_a16f57aeb68a4e3d(existingdrone, objweapon);
  }

  result = inventory_utility::domonitoredweaponswitch(objweapon, switchimmediate, var_e90b0e794aa74425, 1);
  return result;
}

function function_b2610e2cf4508a59(actionnotify, deployweapon) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_770e8c2349e3eac4");
  self endon(#"hash_7b75a8f3a36c4883");
  level endon(#"game_ended");
  self waittill(actionnotify);

  if(inventory_utility::isswitchingtoweaponwithmonitoring(deployweapon)) {
    inventory_utility::abortmonitoredweaponswitch(deployweapon);
  }

  self notify(#"hash_770e8c2349e3eac4");
}

function function_a16f57aeb68a4e3d(drone, deployweapon) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_770e8c2349e3eac4");
  self endon(#"hash_7b75a8f3a36c4883");
  level endon(#"game_ended");
  drone utility::waittill_any("death", "explode");

  if(inventory_utility::isswitchingtoweaponwithmonitoring(deployweapon)) {
    inventory_utility::abortmonitoredweaponswitch(deployweapon);
  }

  config = level.helperdronesettings[drone.helperdronetype];

  if(!config.var_17e473e12ced7138) {
    player::_freezelookcontrols(0, 1);
  }

  val::group_reset("reconDrone_switch");
  self notify(#"hash_770e8c2349e3eac4");
}

function recondrone_takedeployweapon(forceremove, deployweaponname) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_8836e7beaef873e3");
  self notify(#"recondroneweapontaken");
  self endon(#"recondroneweapontaken");

  if(!isDefined(deployweaponname)) {
    return 0;
  }

  objweapon = makeweapon(deployweaponname);

  if(forceremove) {
    if(inventory_utility::isswitchingtoweaponwithmonitoring(objweapon)) {
      inventory_utility::abortmonitoredweaponswitch(objweapon);
      return;
    }
  }

  if(forceremove) {
    inventory_utility::getridofweapon(objweapon);
  }

  val::group_reset("reconDrone_switch");
}

function recondrone_watchcleanupreserved(streakinfo, vehiclereserved) {
  self notify(#"recondrone_cleanupreserved");
  self endon(#"recondrone_cleanupreserved");
  self waittill(#"disconnect");
  thread recondrone_cleanupreserved(streakinfo, vehiclereserved);
}

function recondrone_cleanupreserved(streakinfo, vehiclereserved) {
  self notify(#"recondrone_cleanupreserved");

  if(utility::issharedfuncdefined(#"vehicle", #"decrementfauxvehiclecount")) {
    [[utility::getsharedfunc(#"vehicle", #"decrementfauxvehiclecount")]](1);
  }

  helper_drone::function_bc4c01fe510bb495(streakinfo);

  if(vehiclereserved) {
    if(self.reconvehiclereserved) {
      self.reconvehiclereserved = undefined;
    }

    vehicle_tracking::function_4f76f5b4541acef1();
  }
}

function recondrone_addtolists(drone, owner) {
  owner.recondronesuper = drone;
  owner.pausesuperpointsovertime = 1;
  id = drone function_f7fe248d4f134ebe();

  if(!isDefined(level.recondronesupers)) {
    level.recondronesupers = [];
  }

  level.recondronesupers[id] = drone;
  thread recondrone_removefromlistsondeath(drone, owner, id);
}

function recondrone_removefromlists(drone, owner, id) {
  if(isDefined(drone)) {
    drone notify(#"recondrone_removefromlists");
    id = drone function_f7fe248d4f134ebe();
  }

  if(isDefined(owner)) {
    owner.recondronesuper = undefined;
    owner.pausesuperpointsovertime = 0;
  }

  if(isDefined(level.recondronesupers)) {
    level.recondronesupers[id] = undefined;
  }
}

function recondrone_removefromlistsondeath(drone, owner, id) {
  drone endon(#"recondrone_removefromlists");
  drone waittill(#"death");
  thread recondrone_removefromlists(drone, owner, id);
}

function function_488bc5e1a3cb4c23() {
  return self.recondronesuper;
}

function recondrone_istargetmarked() {
  if(level.supportdrones.size > 0) {
    foreach(drone in level.supportdrones) {
      if(player_utility::playersareenemies(self, drone.owner)) {
        if(isDefined(drone.enemiesmarked) && isDefined(drone.enemiesmarked[function_f7fe248d4f134ebe()])) {
          return true;
        }
      }
    }
  }

  return false;
}

function function_fe4d398293d70efc(scantarget, scanfov, var_aa7184ffa413de37) {
  inreticle = 0;
  defaultorigin = scantarget.origin;

  if(isDefined(scantarget.recondronetraceoffset)) {
    defaultorigin += scantarget.recondronetraceoffset;
  }

  pointstocheck = [defaultorigin];

  if(isPlayer(scantarget)) {
    headpos = scantarget utility::function_f02ebab438642e16();
    centerpos = scantarget utility::function_68061c3d21a6d57a();
    pointstocheck = [headpos, centerpos, defaultorigin];
  } else if(isagent(scantarget)) {
    pointstocheck = [defaultorigin + (0, 0, 1)];
  }

  foreach(point in pointstocheck) {
    if(self worldpointinreticle_circle(point, scanfov, var_aa7184ffa413de37)) {
      inreticle = 1;
      break;
    }
  }

  return inreticle;
}

function function_f21d4db944da7a2(potentialtarget) {
  config = level.helperdronesettings[self.helperdronetype];

  if(function_802932eaf45c70b1(self)) {
    return 0;
  }

  if(isPlayer(potentialtarget)) {
    if(!player::isreallyalive(potentialtarget)) {
      return 0;
    }

    if(!config.var_beb5cf9815327759) {
      if(isDefined(potentialtarget.perks["specialty_noscopeoutline"])) {
        return 0;
      }
    }
  }

  if(isagent(potentialtarget)) {
    if(!isalive(potentialtarget)) {
      return 0;
    }

    if(isDefined(potentialtarget.agent_type) && issubstr(potentialtarget.agent_type, "civilian")) {
      return 0;
    }
  }

  if(level.teambased) {
    if(potentialtarget.team == self.team) {
      return 0;
    }
  } else {
    if(isPlayer(potentialtarget) && potentialtarget == self.owner) {
      return 0;
    }

    if(potentialtarget.owner == self.owner) {
      return 0;
    }
  }

  if(!recondrone_isindetectrange(potentialtarget)) {
    return 0;
  }

  if(recondrone_ismarked(potentialtarget)) {
    return 0;
  }

  if(function_2de5f68835eaa77e(self, potentialtarget)) {
    return 0;
  }

  if(level.var_9ba524a5a23203ac) {
    var_e0c119446b0595b9 = helper_drone::helperdrone_canseetarget(potentialtarget);
    return var_e0c119446b0595b9;
  }

  config = level.helperdronesettings[self.helperdronetype];

  if(config.var_8882e489606fbd21 && !self.owner function_fe4d398293d70efc(potentialtarget, 70, 300)) {
    return 0;
  }

  return 1;
}

function function_481ac92b9a249bdf(potentialtarget) {
  config = level.helperdronesettings[self.helperdronetype];

  if(function_802932eaf45c70b1(self)) {
    return false;
  }

  if(isPlayer(potentialtarget)) {
    if(!player::isreallyalive(potentialtarget)) {
      return false;
    }

    if(isDefined(potentialtarget.perks["specialty_noscopeoutline"])) {
      return false;
    }
  }

  if(isagent(potentialtarget)) {
    if(!isalive(potentialtarget)) {
      return false;
    }

    if(isDefined(potentialtarget.agent_type) && issubstr(potentialtarget.agent_type, "civilian")) {
      return false;
    }
  }

  if(!helper_drone::helperdrone_canseetarget(potentialtarget, 1)) {
    return false;
  }

  if(recondrone_ismarked(potentialtarget)) {
    return false;
  }

  return true;
}

function function_536b4910f7f91426() {
  self endon(#"death");
  level endon(#"game_ended");
  self setscriptablepartstate("flash_glint", "on");
  wait 0.3;
  self setscriptablepartstate("flash_glint", "off");
}

function function_e0361dc34073958e(data) {
  self endon(#"death");
  self.owner endon(#"disconnect");
  level endon(#"game_ended");

  if(!isDefined(self.owner)) {
    return;
  }

  if(isDefined(data.attacker) && isDefined(data.inflictor) && self.currenthealth > 0) {
    self dodamage(self.maxhealth, self.origin, data.attacker, data.inflictor);
  }
}

function private function_802932eaf45c70b1(recondrone) {
  return istrue(recondrone.var_7152fee8d1f4f54a);
}

function private function_52ef4af6e1bf6ef2(recondrone) {
  function_3665dc9d0b3420b5(recondrone);
}

function private function_2825613e791fef04(recondrone, var_dd47d0e5e35a6751) {
  function_3665dc9d0b3420b5(recondrone, var_dd47d0e5e35a6751);
}

function function_3665dc9d0b3420b5(recondrone, var_dd47d0e5e35a6751) {
  isemped = recondrone.empcount > 0;
  isjammed = istrue(recondrone.isjammed);
  var_251d8987261025ac = (isemped || isjammed) && !var_dd47d0e5e35a6751;

  if(var_251d8987261025ac && !recondrone.isdisabled) {
    recondrone.isdisabled = 1;
    recondrone.var_7152fee8d1f4f54a = 1;
    recondrone_empstarted(recondrone);
    return;
  }

  if(!var_251d8987261025ac && recondrone.isdisabled) {
    if(!var_dd47d0e5e35a6751) {
      recondrone.var_7152fee8d1f4f54a = undefined;
    }

    recondrone.isdisabled = 0;
    recondrone_empcleared(recondrone);
    return;
  }

  if(!var_dd47d0e5e35a6751 && !recondrone.isdisabled) {
    recondrone.var_7152fee8d1f4f54a = undefined;
  }
}

function recondrone_empstarted(data) {
  self setscriptablepartstate("ddos", "disabled", 0);

  if(!isDefined(self.owner)) {
    return;
  }

  if(self.ispiloted) {
    config = level.helperdronesettings[self.helperdronetype];

    if(!config.var_17e473e12ced7138) {
      self.owner player::_freezecontrols(1);
    }

    thread emp_debuff::play_scramble_for_player_until_cleared(self.owner, 5);
    helper_drone::function_f3897bba9c46b35f(1);
    self.owner val::set("recondrone_crash", "allow_movement", 0);
  }
}

function recondrone_empapplied(data) {
  if(!isDefined(self.owner)) {
    return;
  }

  if(isDefined(data.attacker)) {
    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      data.attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"disabled_recon_drone", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 1);
    }
  }
}

function function_53fdbf1c2d9339df(data) {
  if(!isDefined(self.owner)) {
    return;
  }

  if(!isDefined(self.var_2737d4b124b49cf)) {
    self.var_2737d4b124b49cf = 0;
  }

  self.var_2737d4b124b49cf++;

  if(self.var_2737d4b124b49cf >= 1) {
    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      data.attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"disabled_recon_drone", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 1);
    }

    thread helper_drone::helperdrone_leave(0);
  }
}

function recondrone_empcleared(isdeath) {
  self setscriptablepartstate("ddos", "neutral", 0);

  if(!isDefined(self.owner)) {
    return;
  }

  if(self.ispiloted) {
    config = level.helperdronesettings[self.helperdronetype];

    if(!config.var_17e473e12ced7138) {
      self.owner player::_freezecontrols(0);
    }

    self notify(#"emp_cleared");
    helper_drone::function_f3897bba9c46b35f(0);
    self.owner val::set("turretdrone_crash", "allow_movement", 1);
  }
}

function function_db9b1c92c85ca739(data) {
  self setscriptablepartstate("ddos", "disabled", 0);

  if(!isDefined(self.owner)) {
    return;
  }

  if(self.ispiloted) {
    config = level.helperdronesettings[self.helperdronetype];

    if(!config.var_17e473e12ced7138) {
      self.owner player::_freezecontrols(1);
    }

    thread chaff_debuff::play_scramble_for_player_until_cleared(self.owner, 5);
    helper_drone::function_f3897bba9c46b35f(1);
  }
}

function function_b99f4377fc054089(data) {
  if(!isDefined(self.owner)) {
    return;
  }

  if(isDefined(data.attacker)) {
    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      data.attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]]("disabled_recon_drone");
    }
  }
}

function function_2ae1776e2d374ba0(isdeath) {
  self setscriptablepartstate("ddos", "neutral", 0);

  if(!isDefined(self.owner)) {
    return;
  }

  if(self.ispiloted) {
    config = level.helperdronesettings[self.helperdronetype];

    if(!config.var_17e473e12ced7138) {
      self.owner player::_freezecontrols(0);
    }

    helper_drone::function_f3897bba9c46b35f(0);
  }
}

function function_71ffb393cf1aee15() {
  targetarray = [];
  contentoverride = trace::create_world_contents();
  config = level.helperdronesettings[self.helperdronetype];

  if(config.var_17e473e12ced7138) {
    cameraorigin = self gettagorigin("tag_driver_camera");
  } else {
    cameraorigin = self.owner getvieworigin();
  }

  detectionorigin = cameraorigin + anglesToForward(self.owner getplayerangles()) * 5000;
  ignoreents = [self];
  viewtrace = trace::ray_trace(cameraorigin, detectionorigin, ignoreents, contentoverride);

  if(viewtrace["hittype"] != "hittype_none") {
    detectionorigin = viewtrace["position"];
  }

  if(getdvarint(@ "hash_39582696895063e7", 0)) {
    level thread debug_utility::drawline(cameraorigin, detectionorigin, 0.05, (1, 1, 1));
    level thread debug_utility::drawsphere(detectionorigin, 50, 0.05, (1, 1, 1));
  }

  if(self.var_83f598b130c2ce49) {
    switch (self.var_83f598b130c2ce49) {
      case #"hash_f22e325ccd2fb214":
        targetarray = vehicle_getarrayinradius(detectionorigin, 2500);
        break;
      default:
        targetarray = utility::function_1b1340a94b43b874(detectionorigin, 2500);
        break;
    }
  } else {
    targetarray = utility::function_1b1340a94b43b874(detectionorigin, 2500);
  }

  if(self.var_513996341b409991) {
    foreach(target in self.var_513996341b409991) {
      if(distancesquared(target.origin, detectionorigin) <= 6.25e+06) {
        targetarray[targetarray.size] = target;
      }
    }
  }

  return targetarray;
}

function function_ec5bc8c2dd7b60b4() {
  recondrone = self.recondronesuper;
  return isDefined(recondrone) && !recondrone.isdestroyed;
}

function private function_f7fe248d4f134ebe() {
  target = self;

  if(isPlayer(target) || isagent(target)) {
    return target getentitynumber();
  }

  if(!target.var_6650ae36d965ca7) {
    if(!isDefined(level.var_5e0fcddd5f1f9a93)) {
      level.var_5e0fcddd5f1f9a93 = 0;
    }

    target.var_6650ae36d965ca7 = "drone_key_" + string(level.var_5e0fcddd5f1f9a93);
    level.var_5e0fcddd5f1f9a93++;
  }

  return target.var_6650ae36d965ca7;
}

function private function_d3ca5bf7385a2bcf() {
  if(isPlayer(self) || isagent(self)) {
    return player_utility::isswimmingunderwater();
  }

  return 0;
}

function private function_84e271a577fb97cc(var_1574779da62fbef, targetnum, ownerteam, var_ed4d9e8e5378b93a) {
  if(!isint(targetnum)) {
    return;
  }

  function_46225a4984a1bcc4(var_1574779da62fbef, targetnum, ownerteam, var_ed4d9e8e5378b93a);
}

function function_7fdb1abda1c40d93() {
  setdevdvar(@ "hash_60a091e2e6da3352", 0);

  while(true) {
    if(getdvarint(@ "hash_60a091e2e6da3352") != 0) {
      setdevdvar(@ "hash_60a091e2e6da3352", 0);

      if(level.players.size < 1) {
        iprintlnbold("<dev string:x130>");
        continue;
      }

      firstplayer = level.players[0];
      firstplayer thread snapshot::function_23f4614f16363579();
      firstplayer snapshot::function_c802f1ac50040a2c();
      firstplayer playlocalsound("<dev string:x16b>");
    }

    waitframe();
  }
}

# /