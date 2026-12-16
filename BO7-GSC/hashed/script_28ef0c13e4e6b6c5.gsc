/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_28ef0c13e4e6b6c5.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\br\gametypes\br_dev.gsc;
#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using script_2d110487966779fc;
#using scripts\mp\loot\common_kiosk.gsc;
#using script_3c8ea7f78632414c;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5419a3cef3ae9d6;
#using script_5efe37e054c73937;
#using script_63a08d721a3267bc;
#using script_727f5065e5780977;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using script_7b1e082b2533e255;
#using scripts\mp\br\gametypes\br_deployable_kiosk.gsc;
#using scripts\common\ae_utility;
#using scripts\common\gasmask;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\analyticslog;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\emp_debuff;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment_interact;
#using scripts\mp\loot\common_item;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace decon_station;

function autoexec main() {
  level thread function_be327c5400799dca();
}

function function_be327c5400799dca() {
  level endon(#"game_ended");
  level waittill(#"hash_79e93e074b2893dc");
  utility::registersharedfunc(#"decon_station", #"grenadeused", &function_5a7f53b1b4b9785);
  supers_mp::function_48aaa60b2ce7b8a1("super_decon_station", undefined, undefined, undefined, undefined, undefined, undefined, undefined, &function_cad1fd6567b1c995, &supers_mp::function_484ca0a545e40e20);
  utility::registersharedfunc("super_decon_station", #"getammo", &function_2adb938ed8bf5b64);
  utility::registersharedfunc("super_decon_station", #"setammo", &function_c56aed4d0e3c8fa8);
  function_f989d206d822a8f9();
  level thread function_be38710c6b384ad9();
  level thread function_bcd905863699e059();
  level._effect["vfx_br_decontamination_station_circle_aura"] = loadfxasset("vfx_iw8_br_island_equip_decon_br3_aura");
}

function function_cad1fd6567b1c995(super) {
  superowner = super.owner;
  superowner supers_mp::function_8cb3b4861e05f17(super.superref, super.ammo, undefined);
  superowner br_pickups::forcegivesuper("super_decon_station", 1, 0, 0, 0);
  super supers_mp::function_e2c263f3ee5d2d92(super.damagetaken, level.decon_station.idle_lifetime, super.ammo);
  level thread common_item::function_e8dfe5e68a7a03b4(superowner, supers_mp::function_5ffd3dfa9cc1e8de("super_decon_station"));
  super thread function_f622ffd10c52f6e7();
  return true;
}

function function_f989d206d822a8f9() {
  if(!isDefined(level.decon_station)) {
    level.decon_station = spawnStruct();
    level.decon_station.instances = [];
    level.decon_station.tracked_loot = [];
  }

  level.decon_station.idle_lifetime = getdvarfloat(@ "hash_be9f6d4e1b158bb4", 180);
  level.decon_station.var_43d88c72cfe29d7 = getdvarfloat(@ "hash_dcc4c6adcb09a2bb", 15);
  level.decon_station.var_6a728236cc24a03d = getdvarfloat(@ "hash_1a5d6dc2676025fa", 7.5);
  level.decon_station.active_lifetime = level.decon_station.var_43d88c72cfe29d7;
  level.decon_station.pct = 100;
  level.decon_station.var_e6550c205b3c5c5f = getdvarfloat(@ "hash_2dfdd17871783bdd", 2);
  level.decon_station.var_648b25b27aba60f8 = getdvarfloat(@ "hash_e9c9b712bb876886", 1);
  level.decon_station.visibility_delay = getdvarfloat(@ "hash_22132f9a26c58f74", 0.1);
  level.decon_station.infinite_ammo = getdvarint(@ "hash_ca77644dc451154f", 0);
  level.decon_station.aura_enabled = getdvarint(@ "hash_ec721cc3212bbddd", 1);
  level.decon_station.height = getdvarint(@ "hash_5d6c033ffb1cbfd3", 500);
  level.decon_station.radius = getdvarint(@ "hash_d4eb320d5b33cc5e", 250);
  level.decon_station.radius_sq = squared(level.decon_station.radius);
}

function function_bcd905863699e059() {
  level endon(#"game_ended");
  level waittill(#"hash_e80a8aa24006069e");
  level.decon_station.loot_id = loot::function_d3e3bcaea591a6a2("brloot_offhand_deconstation");
  br_pickups::registerpickupcreatedcallback("brloot_offhand_deconstation", &function_5769ca549da498e9, 1);
}

function update_dvars() {
  level endon(#"game_ended");

  while(true) {
    function_f989d206d822a8f9();
    wait 1;
  }
}

function function_be38710c6b384ad9() {
  level endon(#"game_ended");
  utility::flag_wait("onStartGameTypeFinished");

  if(level.br_circle_disabled || !isDefined(level.br_level.br_circleclosetimes)) {
    return;
  }

  num_circles = level.br_level.br_circleclosetimes.size;
  level.decon_station.var_6cd8f24e33adaba0 = num_circles - level.decon_station.var_e6550c205b3c5c5f;
  level.decon_station.var_8727f52dc6bded31 = num_circles - level.decon_station.var_648b25b27aba60f8;
  diff = level.decon_station.var_8727f52dc6bded31 - level.decon_station.var_6cd8f24e33adaba0;

  for(;;) {
    level waittill(#"br_circle_set");

    if(level.br_circle.circleindex < level.decon_station.var_6cd8f24e33adaba0) {
      continue;
    }

    current_circle = level.br_circle.circleindex + 1;
    t = clamp((current_circle - level.decon_station.var_6cd8f24e33adaba0) / diff, 0, 1);
    level.decon_station.active_lifetime = math::lerp(level.decon_station.var_43d88c72cfe29d7, level.decon_station.var_6a728236cc24a03d, t);
    level.decon_station.pct = int(level.decon_station.active_lifetime / level.decon_station.var_43d88c72cfe29d7 * 100);

    foreach(player in level.players) {
      player function_daf5c59f10789dcb(level.decon_station.pct);
      super = player supers_mp::getcurrentsuper();

      if(isDefined(super) && super.staticdata.ref == "super_decon_station") {
        player supers_mp::function_b8c330b10d1729bb(level.decon_station.pct, "all");
        player item_super::function_4c6bf43db9f13d3d();
      }
    }

    level.decon_station.tracked_loot = function_5713d46873b29625(level.decon_station.tracked_loot);

    foreach(loot in level.decon_station.tracked_loot) {
      common_item::items_setitemcount(loot, level.decon_station.pct);
    }
  }
}

function function_daf5c59f10789dcb(newhealth) {
  var_e768d4a656ca04a0 = [];
  var_e768d4a656ca04a0 = namespace_b89e5a196c93a093::function_8ca9685ec86d37c1([level.decon_station.loot_id]);

  foreach(index in var_e768d4a656ca04a0) {
    namespace_b89e5a196c93a093::function_d625d28b11a26654(self, index, int(min(namespace_b89e5a196c93a093::getquantityatbackpackindex(index), newhealth)));
  }
}

function function_5769ca549da498e9() {
  level.decon_station.tracked_loot[level.decon_station.tracked_loot.size] = self;
  common_item::items_setitemcount(self, level.decon_station.pct);
}

function function_c56aed4d0e3c8fa8(pct) {
  self.var_e7e7c50b3853052b = pct;
}

function function_2adb938ed8bf5b64() {
  return self.var_e7e7c50b3853052b;
}

function function_7b57147f6cb9e3dd() {
  function_3b074b6cc1656690(undefined, 0);
}

function function_e3b3028a1ea5a8d7() {
  function_3b074b6cc1656690(undefined, 0);
}

function function_5a7f53b1b4b9785(instance) {
  level endon(#"game_ended");
  instance endon(#"death");
  self endon(#"disconnect");
  instance.owner = self;
  instance setotherent(instance.owner);
  instance setnodeploy(1);
  instance.issuper = isDefined(instance.owner.super) && instance.owner.super.staticdata.weapon == "decon_station_mp" || utility::callsharedfunc(#"game", #"iscommonitemenabled");
  instance.superid = level.superglobals.staticsuperdata["super_decon_station"].id;
  instance.usedcount = 0;
  instance.deploytime = gettime();
  instance.playersaffected = [];
  instance.kiosksaffected = [];
  instance ent_manager::registerspawn(2, &function_7b57147f6cb9e3dd);
  instance thread function_fa3e854b8fe45471();
  instance thread function_e59338d1d6b102c8();
  thread function_9a543f24de548357();
  instance thread function_a0f730f0f33af72c(instance.owner);
  instance waittill(#"missile_stuck", stuckto);

  if(level.gameended) {
    instance thread function_3b074b6cc1656690(undefined, 0, 0);
    return;
  }

  instance.owner thread weapons::monitordisownedgrenade(instance.owner, instance);

  print::printgameaction("<dev string:x24>", self);

  instance.owner weapons::onequipmentplanted(instance, "equip_decon_station", &function_e3b3028a1ea5a8d7);
  instance thread weapons::monitordisownedequipment(instance.owner, instance);
  instance sentientpoolmanager::registersentient("Tactical_Static", instance.owner);
  instance.explosion = function_d6df93f12b2bda05();
  var_780303e63ea9cec8 = isDefined(instance.owner.perks["specialty_rugged_eqp"]);

  if(var_780303e63ea9cec8) {
    instance.hasruggedeqp = 1;
  }

  maxhealth = var_780303e63ea9cec8 ? 200 : 100;
  instance.var_736c0b69e68cc5a0 = isDefined(self.perks["specialty_mod_rugged_equipment"]);

  if(isDefined(self.perks["specialty_mod_health_max"])) {
    maxhealth = instance.var_736c0b69e68cc5a0 ? 200 : 100;
  }

  damagefeedback = "hitequip";
  instance thread damage::monitordamage(maxhealth, damagefeedback, &function_2ee373f8020db37c, &function_37b6e7bf20741821, 0);
  instance emp_debuff::set_apply_emp_callback(&function_d13bd2c5ef8d6f3a);
  instance setscriptablepartstate("visibility", "show", 0);
  instance thread function_99dfc00061c0b470();
  utility::function_969f9f5596dba07a(instance, &function_3b074b6cc1656690);
  circle_index = level.br_circle.circleindex ?? -1;
  function_75d47e4aba0e82ad(self, instance.origin, circle_index);
}

function function_9a543f24de548357() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(self isthrowinggrenade()) {
    waitframe();
  }

  self.var_e7e7c50b3853052b = 0;

  if(isbrgamemode()) {
    self[[utility::getsharedfunc(#"player", #"resetsuper")]]();
  }
}

function function_99dfc00061c0b470() {
  self endon(#"death");
  self setscriptablepartstate("effects", "activeLand");
  thread function_fa8709283c1053fd();
  self.owner challenges::function_a0936b0e5b4550f3("super_decon_station", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
  self.headiconid = entityheadicons::setheadicon_factionimage(0, 20, undefined, undefined, undefined, undefined, 1);
  thread weapons::outlineequipmentforowner(self);
  thread function_753950fdb5d1b2f5();
  wait 0.2;
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_decon_station");

  if(bundle.var_67296742aaa265f9 && !getdvarint(@ "hash_325ab39aa939a8c5", 0)) {
    thread supers_mp::function_24bd67c384c2e606(level.decon_station.idle_lifetime);
    thread supers_mp::function_3a21005bdaf91ac2(bundle);
  }

  if(!function_c554f3ee0083497a()) {
    thread function_b15efc409047b0ae();
    self waittill(#"hash_780f63ece8e778ba");
  }

  function_ac1bc2264a09d3a7();
}

function function_b15efc409047b0ae() {
  self endon(#"death");
  self endon(#"hash_780f63ece8e778ba");
  var_2366c8bd76bf8c37 = 0.5;

  while(true) {
    wait var_2366c8bd76bf8c37;

    if(function_c554f3ee0083497a()) {
      self notify(#"hash_780f63ece8e778ba");
      break;
    }
  }
}

function function_c554f3ee0083497a() {
  if(getdvarint(@ "hash_325ab39aa939a8c5", 0)) {
    return true;
  }

  if(!br_circle_util::function_9c40d80155aa568e(self.origin)) {
    return true;
  } else if(isarray(level.var_9f723c1b2e8c3484) && level.var_9f723c1b2e8c3484.size > 0) {
    foreach(trigger in level.var_9f723c1b2e8c3484) {
      var_6d5baab9981064b5 = trigger.radius ?? 0;
      var_8d8aa787c0f4799b = level.decon_station.radius + var_6d5baab9981064b5;
      distancesq = distancesquared(self.origin, trigger.origin);
      var_d52a8ef7af87eb21 = var_8d8aa787c0f4799b * var_8d8aa787c0f4799b;

      if(distancesq <= var_d52a8ef7af87eb21) {
        return true;
      }
    }
  } else if(!utility::callsharedfunc(#"game", #"isfeaturedisabled", #"hash_5aaafc2b620d773c") && br_circle_util::function_4c6afbf2b757376a(self.origin, 1)) {
    return true;
  }

  return false;
}

function function_753950fdb5d1b2f5() {
  self endon(#"death");
  self endon(#"hash_780f63ece8e778ba");
  wait level.decon_station.idle_lifetime;
  function_3b074b6cc1656690(undefined, 0);
}

function function_ac1bc2264a09d3a7() {
  self endon(#"death");
  supers_mp::function_867458c6f9c3d1f5();
  function_6b42bebf16b08b8e();
  wait 0.6;
  self setscriptablepartstate("effects", "activeSpinStart");
  self.timestamp_start = gettime();
  self.timestamp_end = gettime() + level.decon_station.active_lifetime * 1000;
  level.decon_station.instances[level.decon_station.instances.size] = self;
  trigger = spawn("trigger_radius", self.origin - (0, 0, level.decon_station.height / 2), 19, level.decon_station.radius, level.decon_station.height);
  trigger.instance = self;
  trigger enablelinkTo();
  trigger linkTo(self);
  self.registeredplayers = [];
  trigger thread function_410b237b6a7af9ab(self);
  self.trigger = trigger;
  game_utility::questcircle_create("DeconStation_Br", self.origin, level.decon_station.radius);

  if(game_utility::function_985c90b550503e0d()) {
    game_utility::questcircle_hidefromall();
    self.mapcircle linkTo(self);
    thread function_3acaca3cacd01b00(level.decon_station.active_lifetime, 5);
    game_utility::function_5b1f02a1690aa24c(self.team);
  }

  self.enemycircle = spawnStruct();
  self.enemycircle game_utility::questcircle_create("DeconStation_Br_Enemy", self.origin, level.decon_station.radius);

  if(self.enemycircle game_utility::function_985c90b550503e0d()) {
    self.enemycircle game_utility::questcircle_showtoall();
    self.enemycircle.mapcircle linkTo(self);
    self.enemycircle game_utility::function_1f7fc1f084e4ee44(self.team);
  }

  thread function_512a005f910667();
  thread function_5843c37208e553fb();
  wait level.decon_station.active_lifetime;
  function_3b074b6cc1656690(undefined, 0);
  function_cd927b844c7008f5();
  thread equipment_interact::remoteinteractsetup(&function_3b074b6cc1656690, 1, 1);
  thread perk_equipmentping::runequipmentping();
}

function function_d2f80b52d6f42f1(instance) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self notify(#"hash_14abc1dca95dc68d");
  self endon(#"hash_14abc1dca95dc68d");
  endon_key = "exit_decon_station_aura" + instance getentitynumber();
  self endon(endon_key);
  function_686dd58fcc3ffb2();
  function_7760346213047ad4();

  if(arraycontains(teams::getteamdata(instance.owner.team, "players"), self) && self != instance.owner) {
    childthread function_c777811e1050a814(instance);
  }

  self waittill(#"death");
  function_d648e8bf423cd056();
  function_a7ca59455a70eb52();
}

function function_c777811e1050a814(instance) {
  if(!isDefined(instance.var_bb6c7f63d24cf4a0)) {
    instance.var_bb6c7f63d24cf4a0 = [];
  }

  index = self getentitynumber();

  if(!isDefined(instance.var_bb6c7f63d24cf4a0[index])) {
    instance.var_bb6c7f63d24cf4a0[index] = 0;
  }

  while(isalive(self)) {
    wait 1;
    instance.var_bb6c7f63d24cf4a0[index] += 1;

    if(instance.var_bb6c7f63d24cf4a0[index] >= 7.5 && instance.var_bb6c7f63d24cf4a0[index] < 8.5) {
      instance.owner thread points::doscoreevent(#"br_pds_assist");
    }
  }
}

function function_7a1213d134b7f521(instance) {
  notify_key = "exit_decon_station_aura" + instance getentitynumber();
  self notify(notify_key);
  function_d648e8bf423cd056();
  function_a7ca59455a70eb52();
}

function function_410b237b6a7af9ab(var_da51e4d2f61fe7bd) {
  level endon(#"game_ended");
  self endon(#"death");
  var_da51e4d2f61fe7bd endon(#"death");
  instance = self.instance;

  while(true) {
    self waittill(#"trigger", ent);
    ent_id = ent getentitynumber();

    if(isDefined(instance.registeredplayers[ent_id]) && ent getinairpocket()) {
      continue;
    }

    if(!isPlayer(ent) && !ent vehicle::is_vehicle()) {
      continue;
    }

    if(ent vehicle::is_vehicle()) {
      occupants = vehicle_occupancy::function_b6077e40739ebc4b(ent);

      foreach(occupant in occupants) {
        if(isPlayer(occupant)) {
          occupant_id = occupant getentitynumber();

          if(isDefined(instance.registeredplayers[occupant_id]) && occupant getinairpocket()) {
            continue;
          }

          if(!instance function_4caeac931a30a9f9(occupant getEye())) {
            continue;
          }

          instance.registeredplayers[occupant_id] = occupant;
          occupant function_686dd58fcc3ffb2();
          occupant thread function_d2f80b52d6f42f1(instance);

          if(!ent.var_c7bf4af6240a235 && gasmask::hasgasmask(ent)) {
            occupant br_pickups::function_1c7e4aca3fe152c0("br_circle");
          }

          occupant thread function_7e250af21d592efa(instance);
        }
      }

      continue;
    }

    if(!instance function_4caeac931a30a9f9(ent getEye())) {
      continue;
    }

    instance.registeredplayers[ent_id] = ent;
    ent function_686dd58fcc3ffb2();
    ent thread function_d2f80b52d6f42f1(instance);

    if(!ent.var_c7bf4af6240a235 && gasmask::hasgasmask(ent)) {
      ent br_pickups::function_1c7e4aca3fe152c0("br_circle");
    }

    ent thread function_7e250af21d592efa(instance);
  }
}

function function_7e250af21d592efa(instance) {
  level endon(#"game_ended");
  instance endon(#"death");
  self endon(#"disconnect");

  while(player::isreallyalive(self)) {
    if(!instance function_4caeac931a30a9f9(self getEye())) {
      break;
    }

    waitframe();
  }

  function_63c77d0c0cd7c47f(instance);
}

function function_63c77d0c0cd7c47f(instance) {
  instance.registeredplayers[self getentitynumber()] = undefined;

  if(function_bbf4c140b64ab805(self)) {
    function_7a1213d134b7f521(instance);
  }
}

function function_bbf4c140b64ab805(ent) {
  return isPlayer(ent) || isagent(ent) || isbot(ent);
}

function function_6b42bebf16b08b8e() {
  if(level.decon_station.aura_enabled) {
    playFXOnTag(utility::getfx("vfx_br_decontamination_station_circle_aura"), self, "tag_origin");
  }

  for(i = 1; i <= 6; i++) {
    partname = "canister" + string(i);
    self setscriptablepartstate(partname, "active");
  }

  self.var_40520cec73c7ea5 = 6;
  thread function_a048f70747523ec2();
}

function function_a048f70747523ec2() {
  self endon(#"death");
  self endon(#"hash_202dc83ece3a2044");
  level endon(#"game_ended");
  timeinterval = level.decon_station.active_lifetime / float(6);

  for(var_bfac748e0463c35a = 1; var_bfac748e0463c35a <= 6; var_bfac748e0463c35a++) {
    partname = "canister" + string(var_bfac748e0463c35a);
    wait timeinterval;
    self setscriptablepartstate(partname, "hidden");
    self.var_40520cec73c7ea5--;
  }
}

function function_7a038f671127b2c6() {
  self endon(#"death");
  level endon(#"game_ended");
  self notify(#"hash_202dc83ece3a2044");

  if(self.var_40520cec73c7ea5 > 0) {
    timeinterval = 0.1 / float(6);

    for(var_bfac748e0463c35a = 6 - self.var_40520cec73c7ea5 + 1; var_bfac748e0463c35a <= 6; var_bfac748e0463c35a++) {
      partname = "canister" + string(var_bfac748e0463c35a);
      self setscriptablepartstate(partname, "hidden");
      self.var_40520cec73c7ea5--;

      if(self.var_40520cec73c7ea5 > 0) {
        wait timeinterval;
      }
    }
  }

  waitframe();
  self notify(#"hash_d2c2e2451389f82");
}

function function_4328b61b83c31cd6() {
  if(level.decon_station.aura_enabled) {
    killfxontag(utility::getfx("vfx_br_decontamination_station_circle_aura"), self, "tag_origin");
  }
}

function function_fa8709283c1053fd() {
  self endon(#"death");
  self setscriptablepartstate("effects", "activeDeployStart");
  wait function_63c14db9a2f65ced();
  self setscriptablepartstate("effects", "activeDeployEnd");
}

#using_animtree("scriptables");

function function_63c14db9a2f65ced() {
  return getanimlength(%wm_decon_station_deploy_landing);
}

function function_d13bd2c5ef8d6f3a(data) {
  instance = data.victim;
  instance function_c2dbf4677c53319f(data.attacker);
  instance function_cd927b844c7008f5();
  instance thread function_3b074b6cc1656690(data.attacker, 1);
}

function function_7760346213047ad4() {
  if(!isPlayer(self)) {
    return;
  }

  self.var_cbbc5fc11be1891d = 1;
  self setscriptablepartstate("decon_station_fx", "on");
}

function function_a7ca59455a70eb52() {
  if(!self.var_cbbc5fc11be1891d) {
    return;
  }

  self.var_cbbc5fc11be1891d = 0;
  self setscriptablepartstate("decon_station_fx", "off");
}

function function_37b6e7bf20741821(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  modifieddamage = damage;
  modifieddamage = damage::handleapdamage(objweapon, type, modifieddamage);
  weapons::equipmenthit(self.owner, attacker, objweapon, type);
  return modifieddamage;
}

function function_cd927b844c7008f5() {
  if(isDefined(self.registeredplayers)) {
    foreach(player in self.registeredplayers) {
      if(isDefined(player)) {
        player function_7a1213d134b7f521(self);
      }
    }
  }

  function_4328b61b83c31cd6();
  level.decon_station.instances = arrayremove(level.decon_station.instances, self);

  if(isDefined(self.trigger)) {
    self.trigger delete();
  }

  game_utility::questcircle_delete();
  self.enemycircle game_utility::questcircle_delete();
  self notify(#"hash_a432b1e864d5babe");

  if(isDefined(self.armorykiosks)) {
    foreach(kiosk in self.armorykiosks) {
      kiosk function_513a3a389ea65abc();
    }
  }

  if(isDefined(self.gasmasks)) {
    foreach(mask in self.gasmasks) {
      if(isDefined(mask)) {
        mask.inairpocket = 0;
      }
    }
  }
}

function function_2ee373f8020db37c(data) {
  attacker = data.attacker;
  function_c2dbf4677c53319f(attacker);
  thread function_3b074b6cc1656690(attacker, 1);
}

function function_3b074b6cc1656690(attacker, wasdestroyed, delay) {
  level endon(#"game_ended");
  thread function_7a038f671127b2c6();
  self waittill(#"hash_d2c2e2451389f82");
  thread function_f326aa7b00f960cb(0.1, wasdestroyed);
  self setscriptablepartstate("effects", "activeDestroyStart", 0);

  if(!isDefined(delay)) {
    delay = 0.1;
  }

  if(delay >= level.framedurationseconds) {
    wait delay;
  }

  if(isDefined(self.explosion)) {
    self.explosion delete();
  }

  if(isDefined(self)) {
    self setscriptablepartstate("effects", "activeDestroyEnd", 0);
  }

  analytics_params = {
    #kiosks_affected: self.kiosksaffected.size, #players_affected: self.playersaffected.size, #was_destroyed: wasdestroyed, #total_lifetime: gettime() - self.deploytime
  };
  function_fd40bdc7f1556e57(analytics_params);
}

function function_f326aa7b00f960cb(deletiondelay, wasdestroyed) {
  level endon(#"game_ended");
  self notify(#"hash_a432b1e864d5babe");
  self notify(#"death");
  self setscriptablepartstate("hack_usable", "off");

  if(utility::issharedfuncdefined(#"challenges", #"onfieldupgradeend")) {
    var_d688e00f6cfaa9e5 = {
      #value: self.usedcount, #var_5d07cd20f83ad137: "super_decon_station", #var_36b1322197cbf723: self, #var_119c1af3974f84a5: self.owner
    };
    self.owner[[utility::getsharedfunc(#"challenges", #"onfieldupgradeend")]](var_d688e00f6cfaa9e5);
  }

  if(isDefined(self.maxhealth)) {
    dmg = int(self.damagetaken ?? self.maxhealth);
    self.owner challenges::function_a0936b0e5b4550f3("super_decon_station", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), dmg);
    analyticslog::logevent_fieldupgradeexpired(self.owner, self.superid, self.usedcount, istrue(wasdestroyed));
  }

  weapon::deregistermine();
  self setCanDamage(0);

  if(!self.issuper) {
    self makeunusable();
    weapons::makeexplosiveunusuabletag();
  }

  entityheadicons::setheadicon_deleteicon(self.headiconid);
  self.headiconid = undefined;
  self.exploding = 1;

  if(isDefined(self.owner)) {
    self.owner notify(#"trophy_update", 0);
    self.owner weapons::removeequip(self);
  }

  function_cd927b844c7008f5();
  self setscriptablepartstate("anims", "neutral", 0);
  self setscriptablepartstate("effects", "activeDestroyEnd", 0);

  if(isDefined(deletiondelay)) {
    wait deletiondelay;
  }

  ent_manager::deregisterspawn();
  thread utility::function_439f7faeb95d2028(2.5);
}

function function_f622ffd10c52f6e7() {
  level endon(#"game_ended");
  self setscriptablepartstate("hack_usable", "off");

  if(utility::issharedfuncdefined(#"challenges", #"onfieldupgradeend")) {
    var_d688e00f6cfaa9e5 = {
      #value: self.usedcount, #var_5d07cd20f83ad137: "super_decon_station", #var_36b1322197cbf723: self, #var_119c1af3974f84a5: self.owner
    };
    self.owner[[utility::getsharedfunc(#"challenges", #"onfieldupgradeend")]](var_d688e00f6cfaa9e5);
  }

  if(isDefined(self.maxhealth)) {
    dmg = int(self.damagetaken ?? self.maxhealth);
    self.owner challenges::function_a0936b0e5b4550f3("super_decon_station", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), dmg);
    analyticslog::logevent_fieldupgradeexpired(self.owner, self.superid, self.usedcount, 0);
  }

  weapon::deregistermine();
  self setCanDamage(0);

  if(!self.issuper) {
    self makeunusable();
    weapons::makeexplosiveunusuabletag();
  }

  entityheadicons::setheadicon_deleteicon(self.headiconid);
  self.headiconid = undefined;
  self.exploding = 1;

  if(isDefined(self.owner)) {
    self.owner notify(#"trophy_update", 0);
    self.owner weapons::removeequip(self);
  }

  function_cd927b844c7008f5();
  ent_manager::deregisterspawn();
  self delete();
}

function function_c2dbf4677c53319f(attacker) {
  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread points::giveunifiedpoints(#"destroyed_equipment");
    attacker thread battlechatter_mp::equipmentdestroyed(self);
  }
}

function function_d6df93f12b2bda05() {
  explosion = spawn("script_model", self.origin);
  explosion.killcament = self;
  explosion.owner = self.owner;
  explosion.team = self.team;
  explosion.equipmentref = self.equipmentref;
  explosion.weapon_name = self.weapon_name;
  explosion setotherent(explosion.owner);
  explosion setentityowner(explosion.owner);
  explosion setModel("trophy_system_mp_explode");
  explosion.explode1available = 1;
  return explosion;
}

function function_fa3e854b8fe45471() {
  self endon(#"death");
  self endon(#"missile_stuck");
  hideduration = getdvarfloat(@ "scr_trophy_proj_hide_duration", 0);
  self setscriptablepartstate("visibility", "hide", 0);
  wait hideduration;
  self setscriptablepartstate("visibility", "show", 0);
}

function function_e59338d1d6b102c8() {
  self endon(#"death");
  level utility::waittill_any("game_ended", "br_ending_start");
  thread function_3b074b6cc1656690(undefined, 0, 0);
}

function function_a0f730f0f33af72c(player) {
  self endon(#"death");
  self endon(#"missile_stuck");
  player endon(#"disconnect");
  msg = utility::waittill_any_timeout(2, "touching_platform");

  if(msg == "timeout") {
    return;
  }

  groundentity = undefined;
  ignoreents = vehicle_getarrayinradius(self.origin, 500, 500);
  ignoreents[ignoreents.size] = self;
  tracecontents = trace::create_contents(0, 1, 1, 1, 0, 1, 1, 0, 1);
  tracestart = self.origin;
  var_fbaf852c9cb6dff8 = -2000;
  traceend = self.origin + (0, 0, var_fbaf852c9cb6dff8);
  traceresults = trace::ray_trace(tracestart, traceend, ignoreents, tracecontents);

  if(traceresults["fraction"] < 1) {
    groundentity = traceresults["entity"];

    if(isDefined(groundentity)) {
      if(utility::function_c88d082fda96f51b(groundentity)) {
        self.origin = player.origin;
      }
    }
  }
}

function function_512a005f910667() {
  self endon(#"death");
  self endon(#"hash_a432b1e864d5babe");
  self.armorykiosks = [];

  while(true) {
    function_83da3dece39ae370();
    wait 0.5;
  }
}

function function_3acaca3cacd01b00(time, offset) {
  self endon(#"death");
  self endon(#"hash_a432b1e864d5babe");
  wait time - offset;
  game_utility::function_27df4a8c168476e9("ExpiringDeconStation_Br");
}

function function_83da3dece39ae370() {
  foreach(kiosk in self.armorykiosks) {
    if(!function_4caeac931a30a9f9(kiosk)) {
      kiosk function_513a3a389ea65abc();
      arrayremove(self.armorykiosks, kiosk);
    }
  }

  self.armorykiosks = function_5713d46873b29625(self.armorykiosks);
  armorykiosks = common_kiosk::function_5c2447fa1580c330();

  if(isDefined(armorykiosks)) {
    foreach(kiosk in armorykiosks) {
      if(!isDefined(kiosk) || arraycontains(self.armorykiosks, kiosk)) {
        continue;
      }

      if(function_4caeac931a30a9f9(kiosk)) {
        if(kiosk.disabled) {
          self.kiosksaffected[kiosk.index] = 1;
        }

        kiosk function_5ea0621fc332a030();
        self.armorykiosks[self.armorykiosks.size] = kiosk;
      }
    }
  }

  if(isDefined(level.deployablekiosks.buystations)) {
    foreach(deployablekiosk in level.deployablekiosks.buystations) {
      if(!isDefined(deployablekiosk) || arraycontains(self.armorykiosks, deployablekiosk)) {
        continue;
      }

      if(function_4caeac931a30a9f9(deployablekiosk)) {
        deployablekiosk function_5ea0621fc332a030(1);
        self.armorykiosks[self.armorykiosks.size] = deployablekiosk;
      }
    }
  }
}

function function_5ea0621fc332a030(isdeployablekiosk) {
  self notify(#"hash_e2ff56ca88498c14");

  if(!isDefined(self.deconeffectcount)) {
    self.deconeffectcount = 0;

    if(isdeployablekiosk) {
      br_deployable_kiosk::function_c7f9cff185ce87e5(self);
    } else {
      common_kiosk::function_50a87808f478947f(self);
    }
  }

  self.deconeffectcount++;
}

function function_513a3a389ea65abc() {
  self.deconeffectcount--;

  if(self.deconeffectcount == 0) {
    thread function_497d56960adf52b9();
  }
}

function function_497d56960adf52b9() {
  self endon(#"hash_e2ff56ca88498c14");
  wait 2;
  self.deconeffectcount = undefined;
}

function function_686dd58fcc3ffb2() {
  if(!self getinairpocket()) {
    self setinairpocket(1);
    white_phosphorus::enableloopingcoughaudiosupression();
  }
}

function function_d648e8bf423cd056() {
  if(self getinairpocket()) {
    self setinairpocket(0);
    white_phosphorus::disableloopingcoughaudiosupression();
  }
}

function function_4caeac931a30a9f9(target) {
  if(isvector(target)) {
    return (distancesquared(target, self.origin) < level.decon_station.radius_sq);
  }

  return distancesquared(target.origin, self.origin) < level.decon_station.radius_sq;
}

function function_75d47e4aba0e82ad(player, position, circle_index) {
  event_data = ["pos_x", position[0], "pos_y", position[1], "pos_z", position[2], "circle_index", circle_index];
  player dlog_recordplayerevent("dlog_event_br_decon_station_deployed", event_data);
}

function function_fd40bdc7f1556e57(params) {
  event_data = ["total_lifetime", params.total_lifetime, "was_destroyed", params.was_destroyed, "players_affected", params.players_affected, "kiosks_affected", params.kiosks_affected];
  dlog_recordevent("dlog_event_br_decon_station_end", event_data);
}

function function_5843c37208e553fb() {
  level endon(#"game_ended");
  self endon(#"hash_a432b1e864d5babe");
  self endon(#"death");

  while(true) {
    function_f9cbdedd5d0e33ac();
    waitframe();
  }
}

function function_f9cbdedd5d0e33ac() {
  self.gasmasks = [];

  foreach(gasmask in level.droppedgasmasks) {
    if(isDefined(gasmask)) {
      if(function_4caeac931a30a9f9(gasmask)) {
        if(gasmask getscriptablepartstate("damage_fx") == "active") {
          gasmask setscriptablepartstate("damage_fx", "inactive");
        }

        gasmask.inairpocket = 1;
        self.gasmasks[self.gasmasks.size] = gasmask;
        continue;
      }

      gasmask.inairpocket = 0;
    }
  }
}

function init_debug() {
  br_dev::registerhandlecommand(&function_11d7b4eba66512a6);
  level thread setup_devgui();
}

function setup_devgui() {
  level endon(#"game_ended");

  while(!isDefined(level.player)) {
    waitframe();
  }

  adddebugcommand("<dev string:x3a>");
  adddebugcommand("<dev string:xb9>");
}

function function_11d7b4eba66512a6(command, args) {
  command_result = "<dev string:x13a>";

  switch (command) {
    case #"hash_d935a215264f7d83":
      level.allowsupers = 1;
      var_8e308433df778d17 = level.player.origin + anglesToForward(level.player.angles) * 300 + (0, 0, 25);
      spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(var_8e308433df778d17, level.player.angles);
      namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("<dev string:x15f>", undefined, spawnoptions);
      break;
    case #"hash_110b6dd8c0a49189":
      level.allowsupers = 1;
      level.player supers_mp::clearsuper(1);
      level.player br_pickups::forcegivesuper("<dev string:x1a0>");
      level.player supers_mp::givesuperpoints(level.player supers_mp::getsuperpointsneeded());
      break;
  }

  iprintln("<dev string:x1b4>" + command + (command_result != "<dev string:x13a>" ? "<dev string:x1c5>" : "<dev string:x13a>") + command_result);
}

# /