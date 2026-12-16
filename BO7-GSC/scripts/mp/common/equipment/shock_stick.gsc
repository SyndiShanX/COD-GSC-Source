/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\shock_stick.gsc
*******************************************************/

#using script_16ea1b94f0f381b3;
#using script_208a12cbcccbfa63;
#using scripts\mp\superdeploy.gsc;
#using script_2b51dca51198db31;
#using script_2bf5529af94c9a0;
#using script_2d7afcaab397c334;
#using scripts\mp\common\weapons\underbarrel.gsc;
#using script_3528d80049ffbcc0;
#using script_353e34c229ca1589;
#using script_3c8ea7f78632414c;
#using scripts\mp\mtx_weapon.gsc;
#using script_4312f2cd6172b2a7;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using scripts\mp\common\equipment\haywire.gsc;
#using script_5ad24b30e5045cbe;
#using script_5b21ba28a2525703;
#using script_6276e85e5a96fa38;
#using script_629fd7d4479d556d;
#using script_734dce84c468439b;
#using script_74b851b7aa1ef32d;
#using script_785265c2027066bf;
#using scripts\mp\common\equipment\nvg.gsc;
#using script_7b1e082b2533e255;
#using scripts\asm\asm_bb;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\dev;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\events;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\rescue;
#using scripts\mp\laststand;
#using scripts\mp\meatshield;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\supers;
#using scripts\mp\telemetry_mp;
#using scripts\mp\weapons;

#namespace shock_stick;

function function_7030c7a052b7bf7f() {
  owner = self.owner;

  if(!isDefined(owner)) {
    return 0;
  }

  self.fuseoverride = 0;
  owner shockstick_use(self);
}

function autoexec shockstick_init() {
  level._effect["shock_stick_arc"] = loadfxasset("vfx_rex_core_equip_shockstick_connection_beam_01");
  val::register("allow_haywire", 1, 0);
  utility::flag_wait("equipment_initialized");
  utility::registersharedfunc(#"shockstick", #"shockstick_applyhaywire", &shockstick_applyhaywire);
  utility::registersharedfunc(#"shockstick", #"shockstick_canbehaywire", &shockstick_canbehaywire);
  callback::add(#"player_laststand", &onplayerlaststand);
  callback::add(#"hash_244314ef9125e636", &onplayerdeath);
  callback::add(#"hash_dff7cb7b68f75deb", &function_c90e70e30bd900f7);
  callback::add(#"hash_eb54ccc016130a88", &function_b57c3fb941587ca5);
  weapons::registerusedcallback("shock_stick", &shockstick_use);
  equipment_mp::registercallback("equip_shockstick", "onPlayerDamaged", &function_47a3e37a5ae5e930);
  utility::registersharedfunc(#"shock_charge", #"hack", &hack);
  underbarrel::function_ad8d55243cf37b5b("specialty_ub_shock", &shockstick_use);
  level.shocksticks = [];
  level.var_77a0719d5dc121a4 = [];
  level.var_fca38a9adcb119d1 = [];
  level.var_51913637670f48a7 = [];
  level.var_b3b5ef046f1a8dcf = [];

  foreach(entry in level.equipment.table["equip_shockstick"].bundle.var_fca38a9adcb119d1) {
    level.var_fca38a9adcb119d1[entry.var_c5dcde0a75982f4e] = entry.var_4673c50a0cf09258;
  }

  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #customhit: 1, #equipref: "equip_shockstick"});

  level thread function_259533db18bf7ed6();

  function_11477fda3d7e5956();
}

function function_11477fda3d7e5956() {
  bundle = level.equipment.table["equip_shockstick"].bundle;

  if(!bundle.equipmentinteractions) {
    return;
  }

  utility::registersharedfunc(getxhash("equip_shockstick"), #"interactdestroy", &shockstick_destroy);
}

function private hack(hackeffect, attacker) {
  if(!hackeffect.var_30e7de3d76d5a085) {
    return;
  }

  self.owner thread equipment_utility::function_364a1a0e0c018518(self.equipmentref, #"stolen_hacked");
  equipment_mp::hackequipment(attacker, hackeffect.var_fe6111ff085b2063);
  self setscriptablepartstate(#"hacked", #"stolen", 0);
}

function private function_c90e70e30bd900f7(params) {
  game_object = params.game_object;
  player = params.player;

  if(gameobjects_common::function_4ef76e3b34a88a08(game_object) != #"hash_2095ec3bdbd63649") {
    return true;
  }

  return !player::function_b74144f42a797c3(player);
}

function function_259533db18bf7ed6() {
  while(true) {
    var_8543400d81f8007e = getdvarint(@ "hash_4fa4d9014bdc9130", 0);

    if(var_8543400d81f8007e) {
      setDvar(@ "hash_4fa4d9014bdc9130", 0);
      player = dev_mp::devfindhost();
      shockstick = player weapon::_launchgrenade("<dev string:x24>", player.origin, (0, 0, 0), undefined, 1);
      shockstick.tableinfo = weapon::getequipmenttableinfo("<dev string:x33>");
      player weapons::grenadeinitialize(shockstick, makeweapon("<dev string:x24>"), 0, player);
      shockstick setscriptablepartstate(#"electric", #"active", 0);
      shockstick setscriptablepartstate(#"detonate", #"detonate", 0);
      shockstick thread function_1d426c8b1b9484bb();
    }

    wait 0.25;
  }
}

function shockstick_use(grenade, isgl, objweapon) {
  grenade endon(#"death");

  setdevdvarifuninitialized(@ "hash_d677956e73b3bfb4", 0.8);

  ref = equipment_mp::function_fdc4a655fbde0dec(grenade.weapon_name);
  grenade.tableinfo = weapon::getequipmenttableinfo(ref);

  if(!isDefined(grenade.tableinfo.bundle)) {
    assertmsg("<dev string:x44>");
  }

  grenade.tableinfo.stowedweapons = grenade.tableinfo.bundle.stowedweapons;
  grenade.tableinfo.var_5c22a55131667a8d = grenade.tableinfo.bundle.var_5c22a55131667a8d;
  grenade.tableinfo.var_e877025b8a47dca0 = grenade.tableinfo.bundle.var_51913637670f48a7;
  grenade.tableinfo.var_a4f3cecf73e509a = grenade.tableinfo.bundle.var_1fc5ecee144e14ae;
  bundle = level.equipment.table["equip_shockstick"].bundle;

  if(!isDefined(level.equipment.table["equip_shockstick"].var_b56563f040bb2ae0)) {
    level.equipment.table["equip_shockstick"].var_b56563f040bb2ae0 = bundle.var_3286379ecf01e5d3;
  }

  if(grenade.tableinfo.bundle.var_f3447a3874df563f) {
    if(!isDefined(self.shocksticks)) {
      self.shocksticks = [];
      callback::add("onPlayerSpawn_destroyEquipment", &function_32bd4b0c52431420);
    }

    self.shocksticks[self.shocksticks.size] = grenade;
    weapons::onequipmentplanted(grenade, "equip_shockstick", undefined);
  }

  namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(grenade, &function_699af82ea31acb13);
  grenade thread function_b6a8bebe58983389();
  grenade thread function_34c8c5da455ee281();
  grenade thread equipment_mp::function_81b73085ebfc1bd(&function_5c9427eb5e28ff10);
  challenges::function_3d7a169dbae062fb("equip_shockstick", self, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
  thread function_4b279e5ebdfb0ff8(grenade);
  grenade utility::function_8a74027bdea84771(&function_5ea9a3b277397a1b);
  utility::callsharedfunc(#"jamming_system", #"hash_ca0042e3cac99672", grenade, &function_1cfbc03f537d2451, &function_50c48f547b740df9);
}

function private function_1cfbc03f537d2451(var_2a4a10c1b8e916ee) {
  var_2a4a10c1b8e916ee setscriptablepartstate(#"jammed", #"on", 0);
  var_2a4a10c1b8e916ee.isjammed = 1;
}

function private function_50c48f547b740df9(var_2a4a10c1b8e916ee) {
  var_2a4a10c1b8e916ee setscriptablepartstate(#"jammed", #"off", 0);
  var_2a4a10c1b8e916ee.isjammed = undefined;
}

function function_699af82ea31acb13(empstruct) {
  victim = empstruct.victim;
  attacker = empstruct.attacker;
  objweapon = empstruct.objweapon;

  if(isDefined(attacker) && player_utility::playersareenemies(self.owner, attacker)) {
    attacker equipment_mp::function_ada7da3083a6c593(self, objweapon);
  }

  self notify(#"hash_59d20f63d8740ef8", attacker);
  victim shockstick_destroy(1);
}

function function_b6a8bebe58983389() {
  self endon(#"death");
  self endon(#"hash_cc914272102be1de");
  self.owner utility::waittill_any("joined_team", "joined_spectators", "disconnect");
  thread shockstick_destroy();
}

function function_34c8c5da455ee281() {
  self endon(#"death");
  self endon(#"hash_cc914272102be1de");
  self waittill(#"forcedeath");
  thread shockstick_destroy();
}

function function_5ea9a3b277397a1b() {
  shockstick_destroy(1);
}

function shockstick_destroy(isimmediate) {
  if(self.exploding) {
    return;
  }

  var_6c22d099760d3535 = function_5eb527187eac436e(self);

  foreach(var_fefc7ff898a18bf6 in var_6c22d099760d3535) {
    function_1ada9a8fb9da6962(var_fefc7ff898a18bf6);
    level.var_77a0719d5dc121a4 = arrayremove(level.var_77a0719d5dc121a4, var_fefc7ff898a18bf6);

    if(isDefined(var_fefc7ff898a18bf6)) {
      var_fefc7ff898a18bf6 = undefined;
    }
  }

  time = 0.25;

  if(isimmediate) {
    time = 0;
  }

  self.exploding = 1;
  self setscriptablepartstate(#"destroy", #"on", 0);
  thread shockstick_delete(time);
}

function shockstick_delete(deletiondelay) {
  level endon(#"game_ended");

  if(!isDefined(self)) {
    return;
  }

  utility::callsharedfunc(#"jamming_system", #"hash_c33ceb91d0ca7a9d", self);
  namespace_9d8e359c3b1041e5::emp_debuff_deregister_sharedfunc(self);

  if(self.tableinfo.bundle.var_404ff032f30bebd9) {
    self setscriptablepartstate(#"electric", #"neutral", 0);
    chaindelay = self.tableinfo.bundle.var_3591f7f96806cb7d ?? 1;
    wait chaindelay + 0.5;
    self notify(#"death");
    wait deletiondelay;

    if(isDefined(self)) {
      if(isDefined(self.badplace)) {
        destroynavobstacle(self.badplace);
      }

      self.var_d6b8b3b84549fb9f = undefined;
      entityheadicons::setheadicon_deleteicon(self.headiconid);
      self delete();
    }

    return;
  }

  self notify(#"death");

  if(deletiondelay > 0) {
    wait deletiondelay;
  }

  if(isDefined(self)) {
    if(isDefined(self.badplace)) {
      destroynavobstacle(self.badplace);
    }

    if(isDefined(self.var_7f6609e00b2987a6)) {
      self.var_7f6609e00b2987a6 delete();
    }

    entityheadicons::setheadicon_deleteicon(self.headiconid);
    self.var_d6b8b3b84549fb9f = undefined;
    self setscriptablepartstate(#"electric", #"neutral", 0);
    level.shocksticks = arrayremove(level.shocksticks, self);
    self delete();
  }
}

function function_47a3e37a5ae5e930(data) {
  if(data.meansofdeath == "MOD_IMPACT") {
    return true;
  }

  data.victim thread function_741ca0f98c3d4857(0.2);
  return true;
}

function function_32bd4b0c52431420(params) {
  if(isDefined(self.shocksticks)) {
    foreach(shockstick in self.shocksticks) {
      if(isDefined(shockstick)) {
        shockstick shockstick_destroy();
      }
    }

    self.shocksticks = [];
  }
}

function function_ae828c2e06b3f120(grenade) {
  weaponname = utility::function_d0cb6b33aff40a94(#"shock_stick_underwater");
  newgrenade = weapon::_launchgrenade(weaponname, grenade.origin, (0, 0, 0), undefined, 1);
  weapons::grenadeinitialize(newgrenade, makeweapon(weaponname), 0, self);
  ref = equipment_mp::function_fdc4a655fbde0dec(grenade.weapon_name);
  newgrenade.tableinfo = weapon::getequipmenttableinfo(ref);
  newgrenade.owner = self;
  grenade notify(#"hash_cc914272102be1de");
  grenade delete();
  newgrenade setscriptablepartstate(#"danger-icon", #"on", 0);
  newgrenade thread function_83a8956283a76206();
  return newgrenade;
}

function function_4b279e5ebdfb0ff8(grenade) {
  if(isPlayer(self)) {
    self endon(#"disconnect");
  } else {
    self endon(#"death");
  }

  level endon(#"game_ended");
  grenade endon(#"death");
  bundle = grenade.tableinfo.bundle;
  stuckdata = grenade equipment_mp::function_ea51ae6c8436d3cd();

  if(!isDefined(stuckdata)) {
    return;
  }

  stucktoplayer = 0;

  if(isDefined(stuckdata.stuckto)) {
    stuckto = stuckdata.stuckto;

    if(stuckdata.stuckto.weapon_name == "deployed_decoy_mp" && stuckdata.stuckto.var_db9d0a769662b075) {
      grenade thread shockstick_destroy(1);
      return;
    }

    if(isent(stuckto) && utility::function_c88d082fda96f51b(stuckto)) {
      grenade setmissileantilagged(1);
    }

    if(isPlayer(stuckto) || isagent(stuckto)) {
      if(challenges::challengesenabledforplayer()) {
        challenges::function_37e945722d6497f3(self, "shock_stick_stuck", 1);
      }

      weapons::grenadestuckto(grenade, stuckdata.stuckto);
      stucktoplayer = 1;
    } else {
      grenade thread equipment_mp::function_2c8f51009c3dd68f(stuckto, &shockstick_destroy, 1);
    }

    grenade.stuckto = stuckto;

    if(isPlayer(self)) {
      callbackparams = {
        #stuckto: stuckto, #equipmentref: "equip_shockstick", #attacker: self
      };
      callback::callback(#"equipment_stuck", callbackparams);
    }
  }

  if(stucktoplayer) {
    if(isPlayer(grenade.owner)) {
      grenade.owner thread gamelogic_mp::threadedsetweaponstatbyname(grenade.weapon_object, 1, "special_hits");
    }

    if(!isalive(stuckto)) {
      grenade thread function_e1cdfa5b95818e57();
    }
  } else {
    grenade thread function_83a8956283a76206();
    utility::function_969f9f5596dba07a(grenade, &shockstick_destroy);
    fusetime = bundle.var_77100b2bc42bcfdd ?? 0.35;
    fusetime = getdvarfloat(@ "hash_b3e986ad3c157f80", fusetime);
    grenade setscriptablepartstate(#"electric", #"fuse", 0);
    var_ef4a801aee63ac1c = grenade.tableinfo.bundle.var_8820685fbc1f0239;
    level.shocksticks[level.shocksticks.size] = grenade;
    grenade sentientpoolmanager::registersentient("Tactical_Static", grenade.owner, 1);

    if(isDefined(self.perks["specialty_cricket"])) {
      msg = utility::waittill_any_return("detonate", "death");

      if(msg == "death") {
        grenade thread shockstick_destroy(1);
        return;
      }
    } else {
      grenade.headiconid = entityheadicons::setheadicon_equipment(grenade);
      wait fusetime;
    }
  }

  thread function_9dcb3416596f6f59(grenade, stuckdata);
  params = {
    #Stick: grenade
  };
  callback::callback(#"hash_12e46fcd7fde23b", params);
}

function private function_5c9427eb5e28ff10() {
  if(isDefined(self)) {
    self.var_5bfbf66c36d852bb = 1;
  }
}

function private function_9dcb3416596f6f59(grenade, stuckdata) {
  if(isPlayer(self)) {
    self endon(#"disconnect");
  } else {
    self endon(#"death");
  }

  level endon(#"game_ended");
  bundle = grenade.tableinfo.bundle;
  var_1ea58d8060ea779c = istrue(bundle.var_f3447a3874df563f);

  if(grenade.exploding) {
    return;
  }

  if(isDefined(stuckdata.isunderwater)) {
    if(var_1ea58d8060ea779c) {
      grenade shockstick_destroy();
    } else if(grenade.var_5bfbf66c36d852bb) {
      grenade = function_ae828c2e06b3f120(grenade);
    }
  }

  grenade endon(#"death");

  if(var_1ea58d8060ea779c) {
    if(!isDefined(stuckdata.isunderwater)) {
      grenade function_a19ec6b53a18c3c5(stuckdata);
    }

    return;
  }

  grenade setscriptablepartstate(#"electric", #"active", 0);
  grenade setscriptablepartstate(#"detonate", #"detonate", 0);
  grenade thread function_1d426c8b1b9484bb();
}

function private function_83a8956283a76206() {
  maxhp = self.tableinfo.bundle.shockstick_maxhealth ?? 100;
  thread damage::monitordamage(maxhp, "hitequip", &function_1ffbf4d1088d658a, undefined);
}

function private function_1ffbf4d1088d658a(data) {
  self notify(#"hash_59d20f63d8740ef8", data.attacker);

  if(player_utility::playersareenemies(self.owner, data.attacker)) {
    data.attacker equipment_mp::function_ada7da3083a6c593(self, data.objweapon);
    data.attacker battlechatter_mp::equipmentdestroyed(self);
  }

  shockstick_destroy();
}

function private function_e1cdfa5b95818e57() {
  wait 2;

  if(isDefined(self)) {
    thread shockstick_destroy();
  }
}

function shockstick_canbehaywire(shockstick, ignoresight) {
  if(self == shockstick) {
    return 0;
  }

  if(!isDefined(self) || !val::get("allow_haywire")) {
    return 0;
  }

  if(isPlayer(self)) {
    return function_a0ce1f526d77cda5(shockstick, ignoresight);
  } else if(self.exploding) {
    return 0;
  } else if(self.var_91eefe62b94cf0c6) {
    return 0;
  } else {
    return function_3588005512de4d42(shockstick);
  }

  return 1;
}

function function_3588005512de4d42(shockstick) {
  if(!isDefined(self.classname)) {
    return 0;
  }

  if(!isDefined(self.owner) && !isagent(self) && self.classname != "misc_turret" && self.classname != "script_vehicle") {
    return 0;
  }

  if(shockstick == self) {
    return 0;
  }

  bundle = shockstick.tableinfo.bundle;

  if(!bundle.var_9891ed88bcd38fd2) {
    return 0;
  }

  if(self.classname == "misc_turret" && !bundle.var_cd1e9f6afbf90d3a) {
    return 0;
  }

  if(self.classname == "script_vehicle" && !bundle.var_c6920ebeb7833310) {
    return 0;
  }

  if(function_eef06a47a34edfd(shockstick)) {
    return 0;
  }

  if(level.teambased) {
    if(shockstick.team == self.team) {
      if(isagent(self) || isDefined(self.owner) && self.owner != shockstick.owner) {
        return 0;
      }
    }
  }

  if(isDefined(self.weapon_name)) {
    if(!utility::function_7f690e0232a045fa(self.weapon_name)) {
      return 0;
    }

    weapontype = weapon::getweapontype(self.weapon_name);

    if(isDefined(weapontype)) {
      if(weapontype != "lethal" && weapontype != "tactical" && weapontype != "super" && !cluster_spike::function_3d02e6de6e66d2a3(self.weapon_name) && weapontype == "killstreak" && !haywire::function_8238cd34bd133b52(self)) {
        return 0;
      }
    }
  }

  if(isagent(self) && !trace::ray_trace_passed(shockstick.origin, self.origin + (0, 0, 50), undefined, trace::create_default_contents(1))) {
    return 0;
  }

  if(utility::issharedfuncdefined(#"shockstick", #"hash_282a95fe348c0434")) {
    return utility::callsharedfunc(#"shockstick", #"hash_282a95fe348c0434", shockstick);
  }

  return 1;
}

function function_a0ce1f526d77cda5(shockstick, ignoresight) {
  print("<dev string:x60>");
  bundle = shockstick.tableinfo.bundle;

  if((killstreak::isjuggernaut() || killstreak::function_27766a07ce1d112a()) && !game_utility_mp::isjuggermoshgamemode()) {
    return false;
  }

  if(bundle.var_f3447a3874df563f && (function_eef06a47a34edfd(shockstick) || self == shockstick.owner)) {
    return false;
  }

  if(self.spawnprotection) {
    return false;
  }

  if(level.teambased) {
    if(!isDefined(self.team)) {
      return true;
    }

    if(shockstick.team == self.team && self != shockstick.owner) {
      return false;
    }
  }

  if(utility::isusingremote() || self.isusingcamera) {
    return false;
  }

  isalive = player::isreallyalive();
  haywireduration = shockstick function_bef03b8a4a022955(self);
  maxhaywireduration = bundle.var_c8bb02c8c8cd0442 ?? 100;

  if(!isalive || haywireduration >= maxhaywireduration) {
    return false;
  }

  if(!ignoresight) {
    if(self sightconetrace(shockstick.origin, shockstick) <= 0) {
      return false;
    }
  }

  return istrue(function_6978e1294bb94402(shockstick));
}

function function_16865da2b6cd8ad9(shockstick, chainorigin) {
  if(!(isDefined(shockstick.tableinfo.bundle) && isDefined(chainorigin))) {
    return false;
  }

  bundle = shockstick.tableinfo.bundle;

  if(bundle.var_f3447a3874df563f && (function_eef06a47a34edfd(shockstick) || self == shockstick.owner)) {
    return false;
  }

  isalive = player::isreallyalive();
  haywireduration = shockstick function_bef03b8a4a022955(self);
  maxhaywireduration = bundle.var_c8bb02c8c8cd0442 ?? 100;

  if(!isalive || haywireduration >= maxhaywireduration) {
    return false;
  }

  if(self sightconetrace(chainorigin.origin, chainorigin) <= 0) {
    return false;
  }

  return istrue(function_6978e1294bb94402(shockstick));
}

function function_bef03b8a4a022955(target) {
  if(!isDefined(self.var_d6b8b3b84549fb9f) || !isDefined(target)) {
    return 0;
  }

  duration = self.var_d6b8b3b84549fb9f[target getentitynumber()];

  if(!isDefined(duration)) {
    return 0;
  }

  return duration;
}

function function_eef06a47a34edfd(shockstick) {
  if(!isDefined(self.var_edb5c4a39b495853)) {
    return false;
  }

  bundle = shockstick.tableinfo.bundle;
  var_e8d7be9188871358 = bundle.var_f232776b54e76cfa ?? 0.3;
  var_e8d7be9188871358 *= 1000;
  return gettime() - self.var_edb5c4a39b495853 <= var_e8d7be9188871358;
}

function function_1136b799aad87bb9() {
  self endon(#"death");
  self.owner endon(#"disconnect");
  bundle = self.tableinfo.bundle;

  foreach(shockstick in level.shocksticks) {
    if(shockstick == self) {
      continue;
    }

    if(!trace::ray_trace_passed(shockstick.origin, self.origin + (0, 0, 50), undefined, trace::create_default_contents(1))) {
      var_fefc7ff898a18bf6 = function_9f342824ea9b32ef(self, shockstick);

      if(isDefined(var_fefc7ff898a18bf6)) {
        function_1ada9a8fb9da6962(var_fefc7ff898a18bf6);
      }

      continue;
    }

    if(distance(shockstick.origin, self.origin) > bundle.var_776d6259bbeedaaf && distance(shockstick.origin, self.origin) < bundle.var_d2ce111b4cd7cc4d) {
      if(!function_fdcbae7456ac9efc(self, shockstick)) {
        var_fefc7ff898a18bf6 = spawnStruct();
        var_fefc7ff898a18bf6.var_438f209a845e8c57 = self;
        self.var_81d0a60161a5a53c = shockstick;
        var_fefc7ff898a18bf6.var_438f219a845e8e8a = shockstick;
        shockstick.var_81d0a60161a5a53c = self;
        var_fefc7ff898a18bf6.owners = [];
        var_fefc7ff898a18bf6.owners = arraycombineunique(var_fefc7ff898a18bf6.owners, [var_fefc7ff898a18bf6.var_438f209a845e8c57.owner]);
        var_fefc7ff898a18bf6.owners = arraycombineunique(var_fefc7ff898a18bf6.owners, [var_fefc7ff898a18bf6.var_438f219a845e8e8a.owner]);
        self.var_9a80172827e94fb6 = 1;
        self.var_7c47b66738f4d4ab = bundle.var_fe19f16459ee8fe9 ?? 0;
        var_fefc7ff898a18bf6.var_5132fef7a6b978e5 = distance(var_fefc7ff898a18bf6.var_438f219a845e8e8a.origin, var_fefc7ff898a18bf6.var_438f209a845e8c57.origin);
        var_fefc7ff898a18bf6.var_38dbae0502170102 = ((var_fefc7ff898a18bf6.var_438f219a845e8e8a.origin[0] + var_fefc7ff898a18bf6.var_438f209a845e8c57.origin[0]) / 2, (var_fefc7ff898a18bf6.var_438f219a845e8e8a.origin[1] + var_fefc7ff898a18bf6.var_438f209a845e8c57.origin[1]) / 2, (var_fefc7ff898a18bf6.var_438f219a845e8e8a.origin[2] + var_fefc7ff898a18bf6.var_438f209a845e8c57.origin[2]) / 2);
        var_7f6609e00b2987a6 = spawn("trigger_rotatable_radius", var_fefc7ff898a18bf6.var_438f219a845e8e8a.origin, 0, 50, var_fefc7ff898a18bf6.var_5132fef7a6b978e5);
        var_7f6609e00b2987a6.angles = vectortoangles(var_fefc7ff898a18bf6.var_438f209a845e8c57.origin - var_fefc7ff898a18bf6.var_438f219a845e8e8a.origin) + (90, 0, 0);
        var_7f6609e00b2987a6.owners = var_fefc7ff898a18bf6.owners;
        var_fefc7ff898a18bf6.var_7f6609e00b2987a6 = var_7f6609e00b2987a6;
        trigger::makeenterexittrigger(var_fefc7ff898a18bf6.var_7f6609e00b2987a6, &function_30b85490f96d9af1, &function_90a21a08c2edf491);

        if(!isDefined(var_fefc7ff898a18bf6.var_c30ee673e2c80706)) {
          wait 0.35;

          if(isDefined(var_fefc7ff898a18bf6.var_438f209a845e8c57) && isDefined(var_fefc7ff898a18bf6.var_438f219a845e8e8a) && !isDefined(var_fefc7ff898a18bf6.var_c30ee673e2c80706)) {
            var_fefc7ff898a18bf6.var_c30ee673e2c80706 = playfxontagsbetweenclients(level._effect["shock_stick_arc"], var_fefc7ff898a18bf6.var_438f209a845e8c57, "tag_fx", var_fefc7ff898a18bf6.var_438f219a845e8e8a, "tag_fx");
          }
        }

        level.var_77a0719d5dc121a4 = arraycombineunique(level.var_77a0719d5dc121a4, [var_fefc7ff898a18bf6]);
      } else if(isDefined(self.stuckto)) {
        var_fefc7ff898a18bf6 = function_9f342824ea9b32ef(self, shockstick);
        bundle = self.tableinfo.bundle;

        if(!trace::ray_trace_passed(shockstick.origin, self.origin, undefined, trace::create_default_contents(1)) || var_fefc7ff898a18bf6.var_5132fef7a6b978e5 < bundle.var_776d6259bbeedaaf || var_fefc7ff898a18bf6.var_5132fef7a6b978e5 > bundle.var_d2ce111b4cd7cc4d) {
          var_fefc7ff898a18bf6 = function_9f342824ea9b32ef(self, shockstick);

          if(isDefined(var_fefc7ff898a18bf6)) {
            function_1ada9a8fb9da6962(var_fefc7ff898a18bf6);
          }

          continue;
        }

        function_c99c58a7cfce78a8(var_fefc7ff898a18bf6);
      }

      continue;
    }

    var_fefc7ff898a18bf6 = function_9f342824ea9b32ef(self, shockstick);

    if(isDefined(var_fefc7ff898a18bf6)) {
      function_1ada9a8fb9da6962(var_fefc7ff898a18bf6);
      level.var_77a0719d5dc121a4 = arrayremove(level.var_77a0719d5dc121a4, var_fefc7ff898a18bf6);
      var_fefc7ff898a18bf6 = undefined;
    }
  }
}

function function_1d426c8b1b9484bb() {
  self endon(#"death");
  self.owner endon(#"disconnect");
  var_6dd1cac20dc0a3ad = 0;

  if(isbrgamemode()) {
    var_6dd1cac20dc0a3ad = getdvarint(@ "hash_25b486e84d3b2909", 0);
  }

  bundle = self.tableinfo.bundle;

  if(!arraycontains(level.shocksticks, self)) {
    level.shocksticks[level.shocksticks.size] = self;
  }

  self.ticks = 0;
  objweapon = makeweapon(bundle.useweapon);
  contents = ["physicscontents_item", "physicscontents_vehicle", "physicscontents_characterproxy", "physicscontents_explosionclip", "physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_explosionclip"];
  self.totalduration = bundle.var_3286379ecf01e5d3 ?? 5;
  self.totalduration = getdvarfloat(@ "shockstick_duration", self.totalduration);
  self.tickrate = bundle.shockstick_tickinterval ?? 0.2;
  self.tickrate = getdvarfloat(@ "shockstick_tick_rate", self.tickrate);
  self.tickcount = self.totalduration / self.tickrate;
  self.var_c3c4d711e69d5ab9 = 1;

  if(isDefined(self.var_81d0a60161a5a53c)) {
    self.ticks = 0;
    self.var_81d0a60161a5a53c.ticks = 0;
  }

  detonationradius = bundle.shockstick_detonationradius ?? 125;
  electrocutedamage = bundle.var_fcbedb2a111f91fd ?? 6;
  var_eec5eb1cbf64e024 = istrue(bundle.var_404ff032f30bebd9);

  if(var_eec5eb1cbf64e024) {
    self.var_c38f40f0c8b6348d = [];
  }

  self.badplace = function_5b61227da88e5d17(self.origin, detonationradius);
  stealtheventbroadcastbytacsight("decoy_grenade", self.owner, self.origin, 512);

  while(self.ticks < self.tickcount) {
    if(bundle.var_8820685fbc1f0239) {
      thread function_1136b799aad87bb9();
    }

    ents = entity::getentitiesinradius(self.origin, detonationradius, undefined, undefined, physics_createcontents(contents));

    if(isDefined(self.var_14bf95cccf0dfb2f)) {
      foreach(victim in self.var_14bf95cccf0dfb2f) {
        ents = arraycombineunique(ents, [victim]);
      }
    }

    print("<dev string:x82>" + ents.size);

    foreach(ent in ents) {
      if(!isDefined(ent)) {
        print("<dev string:x9b>" + ent getentitynumber() + "<dev string:xa4>");
        continue;
      }

      if(ent == self) {
        print("<dev string:x9b>" + ent getentitynumber() + "<dev string:xb2>");
        continue;
      }

      if(var_6dd1cac20dc0a3ad) {
        if(isDefined(ent.domflag.trigger.var_5b3dbacfeda0fd01)) {
          if(ent.domflag.trigger.stronghold.capturedteam == self.owner.team) {
            continue;
          }

          applied = function_ac59483930ae100b(ent.domflag.trigger);

          if(!applied) {
            continue;
          }
        }

        if(level.var_c7c34c7053a29846) {
          if(ent.var_1c57fa0c3418118a && isDefined(ent.var_5b3dbacfeda0fd01)) {
            applied = function_ac59483930ae100b(ent);

            if(!applied) {
              continue;
            }
          }
        }

        if(level.deployablekiosks.var_fe3437bbc52ad866) {
          if(ent.type == "portable_buy_drone" && isDefined(ent.var_5b3dbacfeda0fd01)) {
            if(ent.team == self.owner.team) {
              continue;
            }

            applied = function_ac59483930ae100b(ent);

            if(!applied) {
              continue;
            }
          }
        }

        if(level.deployablekiosks.var_e253c9f921155d75) {
          if(ent.type == "deployable_buystation" && isDefined(ent.var_5b3dbacfeda0fd01)) {
            if(ent.team == self.owner.team) {
              continue;
            }

            applied = function_ac59483930ae100b(ent);

            if(!applied) {
              continue;
            }
          }
        }
      }

      if(!ent shockstick_canbehaywire(self)) {
        print("<dev string:x9b>" + ent getentitynumber() + "<dev string:xc5>");
        continue;
      }

      print("<dev string:x9b>" + ent getentitynumber() + "<dev string:xd3>");

      if(isagent(ent) || isPlayer(ent)) {
        damagedone = 0;
        isswimming = ent isswimming();

        if(isswimming) {
          ent dodamage(electrocutedamage, self.origin, self.owner, self, "MOD_ELEMENTAL_ELEC", objweapon, "torso_upper");
          damagedone += electrocutedamage;
        }

        if(self.var_9a80172827e94fb6) {
          ent dodamage(self.var_7c47b66738f4d4ab, self.origin, self.owner, self, "MOD_ELEMENTAL_ELEC", objweapon, "torso_upper");
          damagedone += self.var_7c47b66738f4d4ab;
        }

        if(isDefined(ent.perks["specialty_shock_immunity"])) {
          if(damagedone > 0) {
            thread utility::callsharedfunc(#"analytics", #"hash_c7076e2f7f3569a0", {
              #healthdamage: damagedone, #victim: ent, #attacker: self.owner, #grenade: self
            });
          }

          continue;
        }

        thread utility::callsharedfunc(#"analytics", #"hash_c7076e2f7f3569a0", {
          #healthdamage: damagedone, #victim: ent, #attacker: self.owner, #grenade: self
        });

        if(!isswimming) {
          if(ent != self.owner) {
            if(isDefined(ent.perks["specialty_tac_resist"]) || isDefined(ent.perks["specialty_shock_resist"])) {
              if(damagefeedback::isusingstackablehitmarker()) {
                stackablehitmarkerdata = damagefeedback::function_63bdec1d3fd95d25(1, ent, 0, objweapon);
                stackablehitmarkerdata.soundtypeoverride = 3;
                self.owner damagefeedback::updatedamagefeedback("hittacresist", undefined, undefined, undefined, 1, undefined, undefined, undefined, stackablehitmarkerdata, undefined, undefined, 2);
              } else {
                self.owner damagefeedback::updatedamagefeedback("hittacresist", undefined, undefined, undefined, 1);
              }
            } else if(damagefeedback::isusingstackablehitmarker()) {
              stackablehitmarkerdata = damagefeedback::function_63bdec1d3fd95d25(1, ent, 0);
              stackablehitmarkerdata.soundtypeoverride = 3;
              self.owner damagefeedback::updatedamagefeedback("", undefined, undefined, undefined, undefined, undefined, undefined, undefined, stackablehitmarkerdata, undefined, undefined, 2);
            } else {
              self.owner damagefeedback::updatedamagefeedback("");
            }
          }
        }

        if(ent != self.owner) {
          if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self.owner))) {
            if(isDefined(self.owner.leaderboarddata["shockStickHits"])) {
              self.owner.leaderboarddata["shockStickHits"] = self.owner.leaderboarddata["shockStickHits"] + 1;
            }

            if(isDefined(level.leaderboardfunc["shockStickHits"])) {
              [[level.leaderboardfunc["shockStickHits"]]](self.owner, 1);
            }

            assert(isint(1) || isfloat(1), "<dev string:xe3>");

            if(isDefined(self.owner.pers["shockStickHits"])) {
              self.owner.pers["shockStickHits"] = self.owner.pers["shockStickHits"] + 1;
            }
          }
        }

        self.owner thread function_fa14725672b3e4ff(ent getentitynumber(), self getentitynumber());
      }

      if(var_eec5eb1cbf64e024) {
        self.var_c38f40f0c8b6348d[self.var_c38f40f0c8b6348d.size] = ent;
      }

      print("<dev string:x9b>" + ent getentitynumber() + "<dev string:x109>");
      thread shockstick_applyhaywire(ent, objweapon, var_eec5eb1cbf64e024);
      function_6c143baef8998c80(ent);
      waitframe();
    }

    if(var_6dd1cac20dc0a3ad) {
      scriptables = getentitylessscriptablearray(undefined, undefined, self.origin, detonationradius);

      foreach(scriptable in scriptables) {
        if(!level.var_c7c34c7053a29846 && scriptable.var_1c57fa0c3418118a) {
          continue;
        }

        if(isDefined(scriptable.var_5b3dbacfeda0fd01)) {
          if(scriptable.activeteam == self.owner.team) {
            continue;
          }

          applied = function_ac59483930ae100b(scriptable);

          if(!applied) {
            continue;
          }
        }

        waitframe();
      }
    }

    self.ticks++;
    wait self.tickrate;
  }

  if(self isscriptable()) {
    shockstick_destroy();
  }
}

function function_30b85490f96d9af1(ent, trigger) {
  if(!(isDefined(ent) && isDefined(trigger))) {
    return;
  }

  if(!isDefined(trigger.var_14bf95cccf0dfb2f)) {
    trigger.var_14bf95cccf0dfb2f = [];
  }

  trigger.var_14bf95cccf0dfb2f = arraycombineunique(trigger.var_14bf95cccf0dfb2f, [ent]);

  foreach(owner in trigger.owners) {
    owner thread points::doscoreevent(#"hash_48a9288d80d93e78");
  }
}

function function_90a21a08c2edf491(ent, trigger) {
  if(!(isDefined(ent) && isDefined(trigger))) {
    return;
  }

  trigger.var_14bf95cccf0dfb2f = arrayremove(trigger.var_14bf95cccf0dfb2f, ent);
}

function function_ac59483930ae100b(ent) {
  if(!isDefined(ent.var_ff890acb9669e9a0)) {
    ent.var_ff890acb9669e9a0 = self;
  } else if(ent.var_ff890acb9669e9a0 == self) {
    return false;
  } else {
    ent.var_ff890acb9669e9a0 = self;
  }

  data = spawnStruct();
  data.time = 5;
  data.attacker = self.owner;
  data.reason = "SHOCK_STICK";
  ent thread[[ent.var_5b3dbacfeda0fd01]](data);
  return true;
}

function private function_fa14725672b3e4ff(victimentnum, var_b16d6d53beaa897f) {
  self endon(#"disconnect");

  if(!isDefined(self.var_4f1c15d757e28f37)) {
    self.var_4f1c15d757e28f37 = [];
  }

  if(!isDefined(victimentnum) || !isDefined(var_b16d6d53beaa897f)) {
    return;
  }

  self.var_4ae408b3e79fd97f[victimentnum] = [gettime(), var_b16d6d53beaa897f];

  if(!arraycontains(self.var_4f1c15d757e28f37, var_b16d6d53beaa897f)) {
    self.var_4f1c15d757e28f37[self.var_4f1c15d757e28f37.size] = var_b16d6d53beaa897f;
  }

  wait 2;

  if(isDefined(self.var_4f1c15d757e28f37)) {
    ss_index = function_f02c63b99c9614c9(self.var_4f1c15d757e28f37, var_b16d6d53beaa897f);

    if(isDefined(ss_index)) {
      self.var_4f1c15d757e28f37[ss_index] = undefined;
      function_5713d46873b29625(self.var_4f1c15d757e28f37);

      if(self.var_4f1c15d757e28f37.size == 0) {
        self.var_4f1c15d757e28f37 = undefined;
      }
    }
  }

  if(isDefined(self.var_4ae408b3e79fd97f)) {
    if(gettime() - (self.var_4ae408b3e79fd97f[victimentnum][0] ?? 0) >= 2000) {
      self.var_4ae408b3e79fd97f[victimentnum] = undefined;
      function_5713d46873b29625(self.var_4ae408b3e79fd97f);

      if(self.var_4ae408b3e79fd97f.size == 0) {
        self.var_4ae408b3e79fd97f = undefined;
      }
    }
  }
}

function private function_1b56b9866489f0bc(var_b16d6d53beaa897f) {
  self notify(#"hash_cb20ea4f9543ece4");
  self endon(#"hash_cb20ea4f9543ece4");
  self endon(#"disconnect");
  wait 2;

  if(isDefined(self.var_418bbadd7a23d27d)) {
    self.var_418bbadd7a23d27d[var_b16d6d53beaa897f] = undefined;

    if(self.var_418bbadd7a23d27d.size == 0) {
      self.var_418bbadd7a23d27d = undefined;
    }
  }

  if(isDefined(self.var_4f1c15d757e28f37[var_b16d6d53beaa897f])) {
    self.var_4f1c15d757e28f37[var_b16d6d53beaa897f] = undefined;

    if(self.var_4f1c15d757e28f37.size == 0) {
      self.var_4f1c15d757e28f37 = undefined;
    }
  }
}

function onplayerlaststand(data) {
  attacker = data.attacker;
  victim = data.victim;

  if(!function_fc585aa2ae70c760(attacker, victim)) {
    return;
  }

  function_a7e25c172287a9d5(victim, attacker);
  var_b16d6d53beaa897f = function_9c16e67c9b5444db(attacker, victim);

  if(!isDefined(var_b16d6d53beaa897f)) {
    return;
  }

  var_3938dec37fd6b75d = {};

  if(!isDefined(data.callbackeventdata)) {
    data.callbackeventdata = [];
  }

  data.callbackeventdata["equip_shockstick"] = var_3938dec37fd6b75d;

  if(attacker.var_418bbadd7a23d27d[var_b16d6d53beaa897f] == 2) {
    var_3938dec37fd6b75d.var_851e18fd344212db = 1;
  }

  if(attacker.var_418bbadd7a23d27d[var_b16d6d53beaa897f] == 3) {
    var_3938dec37fd6b75d.var_b50e303a13353a38 = 1;
  }

  attacker.var_421ca81478fc2aef = 1;
  attacker thread function_1b56b9866489f0bc(var_b16d6d53beaa897f);
}

function onplayerdeath(data) {
  attacker = data.attacker;
  victim = data.victim;

  if(data.iskillstreakweapon && !weapon::function_1344ad15d2d7bd21(data.objweapon)) {
    return;
  }

  if(victim.inlaststand) {
    laststanddowneddata = victim.laststanddowneddata;
    var_3938dec37fd6b75d = laststanddowneddata.callbackeventdata["equip_shockstick"];

    if(!isDefined(var_3938dec37fd6b75d)) {
      return;
    }

    laststanddowneddata.attacker events::function_1df78f8cb7d682d0(victim.laststanddowneddata.objweapon);

    if(var_3938dec37fd6b75d.var_851e18fd344212db) {
      laststanddowneddata.attacker thread points::doscoreevent(#"double_shocked", victim.laststanddowneddata.objweapon);
    }

    if(var_3938dec37fd6b75d.var_b50e303a13353a38) {
      laststanddowneddata.attacker thread points::doscoreevent(#"triple_tactical_kill", victim.laststanddowneddata.objweapon);
    }

    return;
  }

  if(!function_fc585aa2ae70c760(attacker, victim)) {
    return;
  }

  function_a7e25c172287a9d5(victim, attacker);
  var_b16d6d53beaa897f = function_9c16e67c9b5444db(attacker, victim);

  if(!isDefined(var_b16d6d53beaa897f)) {
    return;
  }

  attacker events::function_1df78f8cb7d682d0(data.objweapon);

  if(attacker.var_418bbadd7a23d27d[var_b16d6d53beaa897f] == 2) {
    attacker thread points::doscoreevent(#"double_shocked");
  }

  if(attacker.var_418bbadd7a23d27d[var_b16d6d53beaa897f] == 3) {
    attacker thread points::doscoreevent(#"triple_tactical_kill");
  }

  attacker.var_421ca81478fc2aef = 1;
  attacker thread function_1b56b9866489f0bc(var_b16d6d53beaa897f);
}

function private function_fc585aa2ae70c760(attacker, victim) {
  if(!player_utility::playersareenemies(attacker, victim)) {
    return false;
  }

  if(!isDefined(attacker.var_4f1c15d757e28f37)) {
    return false;
  }

  return true;
}

function private function_a7e25c172287a9d5(victim, attacker) {
  if(isDefined(victim.var_bb304f1ca9b3491a)) {
    victim thread gamelogic_mp::threadedsetweaponstatbyname(victim.var_bb304f1ca9b3491a, 1, "killed_while_debuffed_by", undefined, attacker);
  }
}

function private function_9c16e67c9b5444db(attacker, victim) {
  victimentnum = victim getentitynumber();

  foreach(ssentnum in attacker.var_4f1c15d757e28f37) {
    if(ssentnum === attacker.var_4ae408b3e79fd97f[victimentnum][1]) {
      var_b16d6d53beaa897f = ssentnum;
      break;
    }
  }

  if(!isDefined(var_b16d6d53beaa897f)) {
    return;
  }

  if(!isDefined(attacker.var_418bbadd7a23d27d)) {
    attacker.var_418bbadd7a23d27d = [];
  }

  if(!isDefined(attacker.var_418bbadd7a23d27d[var_b16d6d53beaa897f])) {
    attacker.var_418bbadd7a23d27d[var_b16d6d53beaa897f] = 0;
  }

  attacker.var_418bbadd7a23d27d[var_b16d6d53beaa897f] += 1;
  return var_b16d6d53beaa897f;
}

function function_6c143baef8998c80(ent) {
  entisvehicle = ent vehicle::is_vehicle();

  if(!entisvehicle) {
    if(ent === self.owner) {
      return;
    } else if(level.teambased) {
      if(!(isDefined(ent.team) && isDefined(self.team)) || !isenemyteam(ent.team, self.team)) {
        return;
      }
    }
  } else if(!vehicle::function_8266feb1ae1c46bd(ent, self.owner)) {
    return;
  }

  cooldownseconds = self.tableinfo.bundle.var_923956080b9c633b ?? 6;
  self.owner namespace_5f4bb62dbf67ff87::doonactionscoreevent(0, "shockStickHit", cooldownseconds);
}

function function_a58153495f7f4240(victim) {
  self endon(#"death");
  self.owner endon(#"disconnect");
  var_76ef953de2ba340e = self.tableinfo.bundle.var_9be7618649ee616f ?? 1;
  var_76cc873de293cd8c = self.tableinfo.bundle.var_9bc44f8649c7f221 ?? 1;
  chaindelay = var_76ef953de2ba340e < var_76cc873de293cd8c ? randomfloatrange(var_76ef953de2ba340e, var_76cc873de293cd8c) : var_76ef953de2ba340e;
  wait chaindelay;

  if(!isDefined(victim)) {
    return;
  }

  bundle = self.tableinfo.bundle;
  objweapon = makeweapon("shock_stick_mp");
  contents = ["physicscontents_item", "physicscontents_characterproxy", "physicscontents_explosionclip", "physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_explosionclip"];
  electrocutedamage = bundle.var_fcbedb2a111f91fd ?? 6;
  var_5d86fc37d682061a = bundle.var_2eaf6e9c4885615 ?? 3;
  var_d347aa4dc9f212f4 = bundle.var_6591f2c82f84f6b5 ?? 125;
  ents = entity::getentitiesinradius(victim.origin, var_d347aa4dc9f212f4, undefined, undefined, physics_createcontents(contents));
  targets = [];
  victimorigin = victim.origin;
  firsttimecheck = 1;
  maxdistance = -1;
  maxdistanceindex = 0;

  foreach(ent in ents) {
    if(!isDefined(ent)) {
      continue;
    }

    if(ent == victim) {
      continue;
    }

    if(isagent(ent) || isPlayer(ent)) {
      if(!ent function_16865da2b6cd8ad9(self, victim)) {
        continue;
      }

      if(level.teambased) {
        if(self.team == ent.team) {
          continue;
        }
      }

      if(arraycontains(self.var_c38f40f0c8b6348d, ent)) {
        continue;
      }

      if(ent isswimming()) {
        ent dodamage(electrocutedamage, self.origin, self.owner, self, "MOD_ELEMENTAL_ELEC", objweapon, "torso_upper");
      } else if(ent != self.owner) {
        self.owner damagefeedback::updatedamagefeedback("");
      }

      if(targets.size < var_5d86fc37d682061a) {
        targetstruct = spawnStruct();
        targetstruct.ent = ent;
        targets[targets.size] = targetstruct;
        continue;
      }

      if(firsttimecheck) {
        firsttimecheck = 0;

        for(i = 0; i < targets.size; i++) {
          targets[i].dist = distancesquared(victimorigin, targets[i].ent.origin);

          if(targets[i].dist > maxdistance) {
            maxdistance = targets[i].dist;
            maxdistanceindex = i;
          }
        }
      }

      targetdist = distancesquared(victimorigin, ent.origin);

      if(targetdist < maxdistance) {
        targets[maxdistanceindex].ent = ent;
        targets[maxdistanceindex].dist = targetdist;
        maxdistance = -1;
        maxdistanceindex = -1;

        for(i = 0; i < targets.size; i++) {
          if(targets[i].dist > maxdistance) {
            maxdistance = targets[i].dist;
            maxdistanceindex = i;
          }
        }
      }
    }
  }

  foreach(target in targets) {
    thread shockstick_applyhaywire(target.ent, objweapon, 0);
  }
}

function function_a19ec6b53a18c3c5(stuckdata) {
  self endon(#"death");
  self setscriptablepartstate(#"beacon", #"active", 0);
  contents = ["physicscontents_item", "physicscontents_characterproxy", "physicscontents_explosionclip", "physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_explosionclip"];
  var_8543400d81f8007e = 0;
  bundle = self.tableinfo.bundle;
  triggerradius = bundle.var_5893c8e694c3c228 ?? 125;

  while(!var_8543400d81f8007e) {
    if(!isDefined(self.owner)) {
      shockstick_destroy();
    }

    if(self.isjammed) {
      waitframe();
      continue;
    }

    ents = entity::getentitiesinradius(self.origin, triggerradius, undefined, undefined, physics_createcontents(contents));

    if(isDefined(self.var_14bf95cccf0dfb2f)) {
      foreach(victim in self.var_14bf95cccf0dfb2f) {
        ents = arraycombineunique(ents, [victim]);
      }
    }

    foreach(ent in ents) {
      if(!isDefined(ent)) {
        continue;
      }

      if(ent == self) {
        continue;
      }

      if(!isagent(ent) && !isPlayer(ent)) {
        continue;
      }

      if(isDefined(ent.perks["specialty_lightfoot"]) && self.stuckto != ent) {
        continue;
      }

      if(ent.var_ff102e941e8065c) {
        var_6814ea48363b4e56 = equipment_mp::function_84f2f5566ba29655(ent, ent.var_ff102e941e8065c, triggerradius);

        if(var_6814ea48363b4e56) {
          continue;
        }
      }

      if(!ent shockstick_canbehaywire(self)) {
        continue;
      }

      var_8543400d81f8007e = 1;
    }

    if(!var_8543400d81f8007e) {
      waitframe();
    }
  }

  self setscriptablepartstate(#"electric", #"active", 0);
  self setscriptablepartstate(#"detonate", #"detonate", 0);
  thread function_1d426c8b1b9484bb();
}

function function_4b12e71f283462c4(victim) {
  victim endon(#"haywire_cleared");
  self endon(#"death");

  if(!isDefined(self.var_d6b8b3b84549fb9f)) {
    self.var_d6b8b3b84549fb9f = [];
  }

  if(!isDefined(self.var_d6b8b3b84549fb9f[victim getentitynumber()])) {
    self.var_d6b8b3b84549fb9f[victim getentitynumber()] = 0;
  }

  bundle = self.tableinfo.bundle;
  maxduration = bundle.var_c8bb02c8c8cd0442 ?? 100;

  while(true) {
    self.var_d6b8b3b84549fb9f[victim getentitynumber()] += 0.05;

    if(player::function_74a9f49efde97961(victim)) {
      if(!isDefined(self.challengedata)) {
        self.challengedata = {};
      }

      if(!isDefined(self.challengedata.var_6a4ef82c9fb1fcf9)) {
        self.challengedata.var_6a4ef82c9fb1fcf9 = [];
      }

      self.challengedata.var_6a4ef82c9fb1fcf9 = arraycombineunique(self.challengedata.var_6a4ef82c9fb1fcf9, [#"hash_4b588ee27b41bd0f"]);
    }

    if(self.var_d6b8b3b84549fb9f[victim getentitynumber()] >= maxduration) {
      victim notify(#"haywire_max_duration");
      break;
    }

    wait 0.05;
  }
}

function shockstick_applyhaywire(victim, objweapon, chain, var_5a9e08f211af4f27) {
  level endon(#"game_ended");
  victim endon(#"disconnect");
  victim notify(#"hash_e575f8f569474a8");
  victim endon(#"hash_e575f8f569474a8");
  assert(isDefined(victim), "<dev string:x11a>");
  assert(isDefined(objweapon), "<dev string:x14c>");

  if(isPlayer(victim)) {
    victim thread mtx_weapon::function_3c5b3042f8d8a4f7();

    if(level.equipment.var_aeff9a3b25965912) {
      callback::callback(#"hash_5bfa36b3dc1a524b", {
        #ref: "shocked", #attacker: self.owner, #victim: victim, #equipment: "equip_shockstick"});
    }
  }

  data = damage_utility::packdamagedata(self.owner, victim, 1, objweapon, "MOD_EXPLOSIVE", self, self.origin);

  if(var_5a9e08f211af4f27) {
    data.var_5a9e08f211af4f27 = var_5a9e08f211af4f27;
  }

  function_c3e4ab2f908e3421();

  if(chain) {
    childthread function_a58153495f7f4240(victim);
  }

  if(isPlayer(victim) || isagent(victim)) {
    childthread function_4b12e71f283462c4(victim);
  }

  function_d030392726991e97(data);
  result = function_91912910551a1283(data);
  fromdeath = 0;

  if(isPlayer(data.victim) || isagent(data.victim)) {
    fromdeath = !player::isreallyalive(data.victim) || player::isinlaststand(data.victim);
    data.victim function_3b842f42dbb783cf(fromdeath, self.owner, objweapon);
  }

  var_d688e00f6cfaa9e5 = {
    #var_7281b8c7ce2d07b0: "shocked", #duration: 0, #equipmentref: "equip_shockstick", #var_546340eb02d7811f: self, #victim: victim, #attacker: self.owner
  };
  callback::callback(#"hash_10e686549630fd9f", var_d688e00f6cfaa9e5);
  function_396a585ccd7071f5(data, fromdeath);
}

function function_3b842f42dbb783cf(fromdeath, shockowner, objweapon) {
  if(fromdeath) {
    waitframe();

    if(!(isDefined(self) && isDefined(shockowner))) {
      return;
    } else if(isDefined(self.attackers)) {
      foreach(attacker in self.attackers) {
        function_821af06722c9bf17(attacker, self, shockowner, objweapon);
      }
    } else if(isDefined(attacker)) {
      function_821af06722c9bf17(attacker, self, shockowner, objweapon);
    }

    if(self.lastkilledby == shockowner) {
      var_2af095c1d27d568d = gettime();
      shockowner thread gamelogic_mp::threadedsetweaponstatbyname(objweapon, 1, "debuff_kills");
      shockowner telemetry_mp::function_89a5d8fb8ed3a4fe(undefined, shockowner, var_2af095c1d27d568d, objweapon);
      return;
    }

    shockowner thread gamelogic_mp::threadedsetweaponstatbyname(objweapon, 1, "debuff_assists");
  }
}

function function_821af06722c9bf17(attacker, victim, owner, objweapon) {
  if(!isDefined(damage::_validateattacker(attacker))) {
    return;
  }

  if(attacker == owner) {
    return;
  }

  if(!player_utility::playersareenemies(attacker, victim)) {
    return;
  }

  if(player::isinlaststand(victim)) {
    if(!isDefined(victim.var_4b1550856e654943)) {
      victim.var_4b1550856e654943 = [];
    }

    victim.var_4b1550856e654943 = arraycombineunique(victim.var_4b1550856e654943, [owner]);
    return;
  }

  owner thread namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_105b493d63214015");
}

function function_c3e4ab2f908e3421() {
  self.var_3ded14e19d81ef7e = undefined;
}

function function_d030392726991e97(data) {
  assert(isDefined(data), "<dev string:x188>");
  assert(isDefined(data.attacker), "<dev string:x1bd>");
  assert(isDefined(data.victim), "<dev string:x1fd>");
  assert(isDefined(data.objweapon), "<dev string:x23b>");
  assert(isweapon(data.objweapon), "<dev string:x27c>");
  assert(isDefined(data.inflictor), "<dev string:x2c3>");

  if(!isDefined(data.damage)) {
    data.damage = 1;
  }

  if(!isDefined(data.meansofdeath)) {
    data.meansofdeath = "MOD_EXPLOSIVE";
  }

  if(!isDefined(data.point)) {
    data.point = (0, 0, 0);
  }

  if(!isDefined(data.direction_vec)) {
    data.direction_vec = (0, 0, 0);
  }

  if(!isDefined(data.modelname)) {
    data.modelname = 0;
  }

  if(!isDefined(data.partname)) {
    data.partname = "";
  }

  if(!isDefined(data.tagname)) {
    data.tagname = 0;
  }

  if(!isDefined(data.damageflags)) {
    data.damageflags = 0;
  }

  if(!isDefined(data.hitloc)) {
    data.hitloc = "none";
  }

  if(!isDefined(data.timeoffset)) {
    data.timeoffset = 0;
  }

  if(!data.var_b688bbdf5036e88e) {
    data.var_b688bbdf5036e88e = 0;
  }

  if(!data.var_f3b6e148094e7137) {
    data.var_f3b6e148094e7137 = 0;
  }

  if(isagent(data.victim)) {
    thread shockstick_haywireagent(data);
    return;
  }

  if(isPlayer(data.victim)) {
    thread function_5f89a63c19349cd5(data);
    return;
  }

  if(entity::isturret(data.victim) && !haywire::function_8238cd34bd133b52(data.victim)) {
    thread function_cd1e9f6afbf90d3a(data);
    return;
  }

  thread function_9891ed88bcd38fd2(data);
}

function function_cd1e9f6afbf90d3a(data) {
  level endon(#"game_ended");
  data.victim endon(#"death");
  data.victim endon(#"haywire_cleared");

  if(data.victim.ishaywire) {
    return;
  }

  data.victim.ishaywire = 1;
  data.victim.var_bb304f1ca9b3491a = self.weapon_object;
  turretweapon = data.victim.objweapon;

  if(!isDefined(turretweapon)) {
    return;
  }

  turretuser = data.victim.owner;

  if(!isDefined(turretuser)) {
    return;
  }

  turretuser startforcedfire();
}

function function_91912910551a1283(data, var_363e132bd47a1fc2) {
  data.victim endon(#"death_or_disconnect");
  level endon(#"game_ended");
  data.victim childthread function_308429e4f8b00b34();
  bundle = self.tableinfo.bundle;
  haywireduration = var_363e132bd47a1fc2 ?? bundle.var_860545b754d7ecc0 ?? 0.25;
  haywireduration = getdvarfloat(@ "hash_e66e541920ac9101", haywireduration);
  result = data.victim utility::waittill_any_timeout(haywireduration, "haywire_cleared", "haywire_max_duration", "shockstick_interrupt", "killed_player", "last_stand_enter");
  return result;
}

function function_308429e4f8b00b34() {
  self endon(#"haywire_cleared");
  self endon(#"haywire_max_duration");

  while(true) {
    if(isPlayer(self)) {
      if(self isinexecutionvictim()) {
        self notify(#"shockstick_interrupt");
        break;
      }
    }

    waitframe();
  }
}

function function_904e61c3aefb61c2(ishaywire, var_7117a3496062c73d) {
  if(ishaywire) {
    val::set("haywire_controls", "sprint", 0);
    val::set("haywire_controls", "supersprint", 0);
    val::set("haywire_controls", "ads", 0);
    val::set("haywire_controls", "weapon_switch", 0);
    val::set("haywire_controls", "weapon_pickup", 0);
    val::set("haywire_controls", "ascender_use", 0);
    val::set("haywire_controls", "autoreload", 0);
    val::set("haywire_controls", "reload", 0);
    val::set("haywire_controls", "mantle", 0);
    val::set("haywire_controls", "weapon_switch_clip", 0);
    val::set("haywire_controls", "melee", 0);
    val::set("haywire_controls", "offhand_throwback", 0);
    val::set("haywire_controls", "offhand_weapons", 0);
    val::set("haywire_controls", "supers", 0);
    val::set("haywire_controls", "usability", 0);
    val::set("haywire_controls", "interactions", 0);
    val::set("haywire_controls", "ladder", 0);
    val::set("haywire_controls", "execution_attack", 0);

    if(nvg::function_c58b7b66805088f5()) {
      val::set("haywire_controls", "nvg", 0);
    }

    player::codcastersetplayerstatuseffect("shock", -1);

    if(var_7117a3496062c73d) {
      val::set("haywire_controls", "fire", 0);
    }

    self function_219773419e833525(1, 0.5);
    return;
  }

  val::reset_all("haywire_controls");
  self function_219773419e833525(0, 0.5);
  player::codcastersetplayerstatuseffect("shock", 0);
}

function function_5f89a63c19349cd5(var_ed2c165091bf4dd5, bundle) {
  victim = var_ed2c165091bf4dd5.victim;
  attacker = var_ed2c165091bf4dd5.attacker;
  objweapon = var_ed2c165091bf4dd5.objweapon;
  print("<dev string:x304>");
  level endon(#"game_ended");

  if(victim.ishaywire || victim utility::isusingremote() || !player::isreallyalive(victim)) {
    return;
  }

  if(isDefined(attacker.var_c36269996253c559.var_4e0caacb60f9e217) && victim[[attacker.var_c36269996253c559.var_4e0caacb60f9e217]](objweapon, attacker, "MOD_GRENADE_SPLASH")) {
    if(isDefined(attacker.var_c36269996253c559.var_11a45d4b82e41038)) {
      victim thread[[attacker.var_c36269996253c559.var_11a45d4b82e41038]](attacker, self);
    }
  }

  victim.ishaywire = 1;
  victim.var_bb304f1ca9b3491a = self.weapon_object;

  if(!isDefined(bundle)) {
    bundle = level.equipment.table["equip_shockstick"].bundle;
  }

  victim thread function_85325bfe497746ba(var_ed2c165091bf4dd5, bundle);

  if(objweapon && !bundle.var_4c6cc0f99efbb64f && weapon_utility::isgrenadeweapon(objweapon)) {
    challenges::function_3d7a169dbae062fb("equip_shockstick", self.owner, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"hit"));
  }
}

function private function_85325bfe497746ba(var_ed2c165091bf4dd5, bundle) {
  attacker = var_ed2c165091bf4dd5.attacker;
  objweapon = var_ed2c165091bf4dd5.objweapon;
  level endon(#"game_ended");

  if(game_utility::getgametype() == "rescue") {
    if(isDefined(self.carryobject)) {
      hostage = self.carryobject;
      hostage gameobjects::setdropped(0);
      hostage rescue::hostage_forcedrop(self);

      if(isnullweapon(self getcurrentweapon())) {
        foreach(weap in self.primaryweapons) {
          if(!isnullweapon(weap)) {
            inventory_utility::domonitoredweaponswitch(weap, 1);
            break;
          }
        }
      }
    }
  } else if(isDefined(self.carryobject)) {
    self notify(#"force_manual_drop");
  }

  if(self ishanging()) {
    self clearhanging();
  }

  var_3166aa89082d16f4 = haywire::function_8238cd34bd133b52(self);

  if(var_3166aa89082d16f4) {
    self thread[[var_3166aa89082d16f4]](var_ed2c165091bf4dd5);
  }

  curweapon = self getcurrentweapon();
  gestureref = bundle.var_48a550bf2b8d7af3 ?? "vm_ges_shockstick_react";
  var_cecb8a84cc5afcc4 = isDefined(curweapon) && function_cebf276742140d1d(curweapon);
  var_c7687d465794b18d = 0;

  if(var_cecb8a84cc5afcc4 && self isalternatemode(curweapon)) {
    self setalternatemode(curweapon, 0);
    var_c7687d465794b18d = 1;
    waitframe();
  }

  if(weapon::isfistweapon(curweapon)) {
    gestureref = bundle.var_84e04f4a22bdb425 ?? "vm_ges_shockstick_react_fists";
  }

  if(level.var_fca38a9adcb119d1) {
    weaponref = "";

    if(weapon::function_170e300815e9c1a2(curweapon)) {
      weaponref = weapon::function_170e300815e9c1a2(curweapon);
    }

    if(level.var_fca38a9adcb119d1[weaponref]) {
      gestureref = level.var_fca38a9adcb119d1[weaponref];
    }
  }

  islauncher = isDefined(curweapon) && weaponclass(curweapon) == "rocketlauncher";
  var_ed91cd75e13e489c = isDefined(curweapon) && function_f626ad1bef78c107(curweapon);
  var_7117a3496062c73d = islauncher || var_ed91cd75e13e489c;
  var_c32821c8bb63e729 = getdvarint(@ "hash_9eeb398153f70e19", 1);

  if(var_c32821c8bb63e729) {
    function_904e61c3aefb61c2(1, var_7117a3496062c73d);
  }

  self function_61089c118e376955(1);

  if(player_utility::function_cdedd9a19069ca4c(self)) {
    self.var_45ab03788f1a0a4d = 1;
  }

  if(isDefined(bundle.var_e92504c2b2f419a8)) {
    [[bundle.var_e92504c2b2f419a8]]();
  } else {
    function_a986163e6356d32a(objweapon, var_ed2c165091bf4dd5.var_5a9e08f211af4f27);
  }

  childthread function_4cd1590989d6701(bundle);

  if(var_c32821c8bb63e729) {
    childthread function_2ea7dfd90ad1b57d(gestureref, undefined);
  }

  if(!self.var_192ff6d823148f9a && !attacker.var_f134573d7e5fed4f) {
    childthread function_fd690ed96d43dd99(bundle);
  }

  childthread function_5a06848ea4a5dd80(bundle);
  childthread function_97f59ce5db3d42a6(bundle, var_7117a3496062c73d, var_cecb8a84cc5afcc4);
  meatshield::function_db06fbfec0ffa2eb();
  self notify(#"player_isHaywire");
}

function function_4cd1590989d6701(bundle) {
  self endon(#"death_or_disconnect");
  movespeedscale = getdvarfloat(@ "hash_d677956e73b3bfb4", 0.8);
  movespeedscale = bundle.var_9342451ed3d7db03 ?? movespeedscale;

  if(!isDefined(self.perks["specialty_tac_resist"]) && !isDefined(self.perks["specialty_shock_resist"])) {
    self setmovespeedscale(movespeedscale);

    while(!self isswimming() && self.ishaywire) {
      wait 0.1;
    }

    weapons::updatemovespeedscale();
    return;
  }

  if(isDefined(self.perks["specialty_veteran"])) {
    namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_veteran");
    return;
  }

  namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_tac_resist");
}

function function_2ea7dfd90ad1b57d(gestureref, grenade) {
  self endon(#"death_or_disconnect");
  self endon(#"haywire_cleared");

  while(self function_7d9f109338409783()) {
    waitframe();
  }

  while(self isgestureplaying(gestureref)) {
    if(!self.ishaywire) {
      return;
    }

    waitframe();
  }

  curweapon = utility::function_64003742d8f5c781(self getcurrentweapon());
  weaponref = weapon::function_170e300815e9c1a2(curweapon);

  if(self isswitchingweapon()) {
    var_c872f0924b2c4aeb = self function_ca1904a5dd87fd53();

    if(var_c872f0924b2c4aeb) {
      curweapon = utility::function_64003742d8f5c781(var_c872f0924b2c4aeb);
      weaponref = weapon::function_170e300815e9c1a2(curweapon);
    }
  }

  var_82d487f644ca8867 = self getheldoffhand();

  if(isDefined(curweapon) && curweapon.basenamehash != % "none" && !weapon::isakimbo(curweapon) && curweapon.basenamehash != % "iw9_me_sword01_mp" && (isnullweapon(var_82d487f644ca8867) || !var_82d487f644ca8867.var_ce6d3fe64c890912)) {
    gestureref = function_272df1526383be08(curweapon);

    if(self.var_386d13820628c200 != weaponref) {
      curweapon = utility::function_64003742d8f5c781(var_c872f0924b2c4aeb);
      weaponref = weapon::function_170e300815e9c1a2(curweapon);
      gestureref = function_272df1526383be08(curweapon);
    }

    self forceplaygestureviewmodel(gestureref);
    self.var_ac0eae4ff18c28e5 = gestureref;
  }
}

function function_97f59ce5db3d42a6(bundle, var_7117a3496062c73d, var_c7687d465794b18d) {
  self endon(#"death_or_disconnect");

  if(bundle.var_49bb7ce47fe491e0) {
    self setaimspreadmovementscale(bundle.var_6c1eb73e3429f18f);
    self function_3c23baaaad4a0695(bundle.var_cdecaa2fadd9b51d);
  }

  if(bundle.var_bd94b71ffdfd39c && !var_7117a3496062c73d) {
    self startforcedfire();
  }
}

function function_fd690ed96d43dd99(bundle) {
  self endon(#"death_or_disconnect");

  if(bundle.var_f3447a3874df563f) {
    self setempjammed(1);
    self.var_edb5c4a39b495853 = gettime();
  }

  self waittill(#"haywire_cleared");

  if(bundle.var_f3447a3874df563f) {
    self setempjammed(0);
  }
}

function function_5a06848ea4a5dd80(bundle) {
  self endon(#"death_or_disconnect");

  if(bundle.var_b110dbf60f7e2c47) {
    function_ef03efbecb279b8a(1);
  }

  self waittill(#"haywire_cleared");

  if(bundle.var_b110dbf60f7e2c47) {
    function_ef03efbecb279b8a(0);
  }
}

function function_7197db4cd82cbd52(weapon) {
  weapobj = utility::function_64003742d8f5c781(weapon);

  if(function_6ca968da6531e6a4(weapobj)) {
    return 1;
  }

  if(weapon::issuperuseweapon(weapobj)) {
    return 0;
  }

  if(weapon::function_42e884104fc16220(weapobj)) {
    return 1;
  }

  if(weapon::isdeploytablet(weapobj)) {
    return 1;
  }

  if(weapon::iskillstreakweapon(weapobj) || weapon::issuperweapon(weapobj)) {
    return 1;
  }

  if(killstreak_utility::function_8bec29aceea719c3(weapobj) || superdeploy::function_dac4a41a0ff10a48(weapobj)) {
    return 1;
  }

  if(helper_drone::function_91d1cd88e72287(weapobj)) {
    return 1;
  }

  return 0;
}

function function_6ca968da6531e6a4(weapon) {
  tableinfo = level.equipment.table["equip_shockstick"];

  if(isDefined(tableinfo.stowedweapons)) {
    foreach(stowedweapon in tableinfo.stowedweapons) {
      if(stowedweapon.stowedweapon == weapon.basename) {
        return 1;
      }
    }

    return 0;
  }

  switch (weapon.basenamehash) {
    case % "c4_mp":
    case % "hb_sensor_mp":
    case % "adrenaline_mp":
    case % "teammate_revive_stim_mp":
    case % "offhand_spotter_scope_mp":
    case % "briefcase_bomb_mp":
      return 1;
    default:
      return 0;
  }
}

function function_3bd9867060459c34(weaponnamehash) {
  switch (weaponnamehash) {
    case % "electric_discharge_mp":
    case % "super_laser_charge_mp":
      return 0;
    default:
      return 1;
  }
}

function private function_9e91207191c2a1af(shockstick) {
  currentweapon = undefined;

  if(weapon::grenadeinpullback()) {
    currentweapon = weapon::getgrenadeinpullback();
  }

  if(!isDefined(currentweapon)) {
    currentweapon = self.currentweapon;
  }

  return currentweapon;
}

function function_6978e1294bb94402(shockstick) {
  print("<dev string:x315>");
  self endon(#"death_or_disconnect");
  shockstick endon(#"death");
  currentweapon = function_9e91207191c2a1af(shockstick);

  if(!isDefined(currentweapon) || isnullweapon(currentweapon)) {
    return 1;
  }

  if(shockstick.owner == self && currentweapon.basenamehash == % "shock_stick_mp") {
    return 1;
  }

  if(!function_3bd9867060459c34(currentweapon.basenamehash)) {
    return 0;
  }

  if(!currentweapon.var_3d24307493bd5ab) {
    return 1;
  }

  ammocount = self getweaponammoclip(currentweapon);

  if(ammocount <= 0) {
    return 1;
  }

  if(self.var_9d46480598e68297) {
    return 0;
  }

  shouldstowweapon = function_7197db4cd82cbd52(currentweapon);
  prevweapon = self.prevweaponobj;

  if(!isDefined(prevweapon)) {
    prevweapon = level.defaultfist;
  }

  print("<dev string:x9b>" + self getentitynumber() + "<dev string:x32e>");

  if(!shouldstowweapon) {
    print("<dev string:x9b>" + self getentitynumber() + "<dev string:x34f>");
    var_bc953e90a77f36e = self.origin;
    equipmenttype = weapon::getequipmenttype(currentweapon);
    shoulddropweapon = !self function_7d9f109338409783();

    if(!isDefined(equipmenttype)) {
      return 1;
    }

    if(equipmenttype == "tactical") {
      var_bc953e90a77f36e = self gettagorigin("tag_accessory_right");
    } else if(equipmenttype == "lethal") {
      var_bc953e90a77f36e = self gettagorigin("tag_accessory_left");
    }

    if(shoulddropweapon) {
      velocityvec = (0, 0, 0);
      velocityvec += anglesToForward(self.angles) * getdvarfloat(@ "hash_c7f7fb9ea22e108f", 200);
      velocityvec += anglestoup(self.angles) * getdvarfloat(@ "hash_b2d4c6bd7da9e85f", 100);

      if(!getdvarint(@ "hash_a72432771f3b4378", 0) && self isthrowinggrenade()) {
        self canceloffhands();

        while(self isthrowinggrenade()) {
          waitframe();
        }
      } else {
        inventory_utility::getridofweapon(currentweapon, 1);
      }

      inventory_utility::_giveweapon(currentweapon, undefined, undefined, 1);
      droppedgrenade = weapon::_launchgrenade(currentweapon.basename, var_bc953e90a77f36e, velocityvec);
      self setweaponammoclip(currentweapon, ammocount - 1);
      weapons::grenadeinitialize(droppedgrenade, currentweapon, 0, self);
      weapons::grenadeused(droppedgrenade);
    }

    return 1;
  }

  return function_774e8c70c50cca4f(currentweapon);
}

function function_56af225f9add06c5() {
  return isDefined(self.var_100d1ec32fd4d973) && gettime() - self.var_100d1ec32fd4d973 < 0.5;
}

function function_774e8c70c50cca4f(currentweapon) {
  print("<dev string:x35d>");

  if(killstreak_utility::function_8bec29aceea719c3(currentweapon)) {
    return 0;
  }

  if(helper_drone::function_91d1cd88e72287(currentweapon)) {
    return 0;
  }

  if(weapon::function_42e884104fc16220(currentweapon)) {
    self.var_45ab03788f1a0a4d = 1;
    self notify(#"cancel_location");
    return 0;
  }

  if(currentweapon.basenamehash == % "deploy_sentry_mp" || currentweapon.basenamehash == % "deploy_remote_turret_mp") {
    self notify(#"equip_deploy_cancel");
    return 1;
  }

  if(currentweapon.basenamehash == % "deploy_loadout_drop_mp") {
    print("<dev string:x377>");
    self notify(#"cancel_all_killstreak_deployments");
    return 1;
  }

  if(function_72205f1742102d05(currentweapon)) {
    function_c6fbe3f220755dd9(currentweapon);

    if(weapon::issuperweapon(currentweapon)) {
      if(function_56af225f9add06c5()) {
        supers_mp::refundsuper();

        if(isDefined(self.var_c4c535d1f47c26f2)) {
          self.var_c4c535d1f47c26f2 delete();
        }
      }
    }

    return 1;
  }

  if(laststand::function_295e836848881036(currentweapon)) {
    self.var_3ded14e19d81ef7e = 1;
  }

  inventory_utility::getridofweapon(currentweapon, 1);
  return 1;
}

function function_c6fbe3f220755dd9(weapon) {
  self endon(#"death_or_disconnect");
  self endon(#"killed_player");
  level endon(#"game_ended");
  ammoclip = self getweaponammoclip(weapon);
  ammostock = self getweaponammostock(weapon);
  inventory_utility::_takeweapon(weapon);
  wait 0.05;
  inventory_utility::_giveweapon(weapon, undefined, undefined);
  self setweaponammoclip(weapon, ammoclip);
  self setweaponammostock(weapon, ammostock);

  if(weapon::issuperweapon(weapon)) {
    self assignweaponoffhandspecial(weapon);
    return;
  }

  equipmentref = equipment_mp::getequipmentreffromweapon(weapon);

  if(isDefined(equipmentref)) {
    slot = equipment_mp::findequipmentslot(equipmentref);
    assert(slot == "<dev string:x394>" || slot == "<dev string:x39c>", "<dev string:x3a6>" + equipmentref + "<dev string:x3bf>");

    if(slot == "primary") {
      self assignweaponoffhandprimary(weapon);
      return;
    }

    if(slot == "secondary") {
      self assignweaponoffhandsecondary(weapon);
    }
  }
}

function function_cebf276742140d1d(weapon) {
  tableinfo = level.equipment.table["equip_shockstick"];

  if(tableinfo.var_e877025b8a47dca0) {
    foreach(var_81ee6fcf3b8fc2f7 in tableinfo.var_e877025b8a47dca0) {
      if(var_81ee6fcf3b8fc2f7.var_4d89ac6507b866e9 == weapon.basename) {
        if(self isalternatemode(weapon)) {
          return true;
        }
      }
    }
  }

  return false;
}

function function_f626ad1bef78c107(weapon) {
  tableinfo = level.equipment.table["equip_shockstick"];

  if(tableinfo.var_a4f3cecf73e509a) {
    foreach(var_31b825d617d8aefe in tableinfo.var_a4f3cecf73e509a) {
      if(var_31b825d617d8aefe.var_5b4f9b416fc423f6 == weapon.basename) {
        if(self isalternatemode(weapon)) {
          return true;
        }
      }
    }
  }

  return false;
}

function function_72205f1742102d05(weapon) {
  weaponobj = utility::function_64003742d8f5c781(weapon);
  tableinfo = level.equipment.table["equip_shockstick"];

  if(tableinfo.var_5c22a55131667a8d) {
    foreach(var_958f26d4f272504c in tableinfo.var_5c22a55131667a8d) {
      if(var_958f26d4f272504c.var_958f26d4f272504c == weapon.basename) {
        return 1;
      }
    }
  }

  if(weapon::issuperweapon(weaponobj)) {
    return 1;
  }

  switch (weaponobj.var_5e3a1c87edc1edd5) {
    case #"c4":
    case #"hash_63b55de388107abb":
    case #"adrenaline":
    case #"hb_sensor":
      return 1;
    default:
      return 0;
  }
}

function shockstick_haywireagent(var_ed2c165091bf4dd5) {
  level endon(#"game_ended");
  victim = var_ed2c165091bf4dd5.victim;
  attacker = var_ed2c165091bf4dd5.attacker;
  objweapon = var_ed2c165091bf4dd5.objweapon;
  inflictor = var_ed2c165091bf4dd5.inflictor;
  var_b688bbdf5036e88e = var_ed2c165091bf4dd5.var_b688bbdf5036e88e ?? 0;
  var_f3b6e148094e7137 = var_ed2c165091bf4dd5.var_f3b6e148094e7137 ?? 0;
  var_d7e160d46b65574f = var_ed2c165091bf4dd5.var_d7e160d46b65574f;
  victim.var_edb5c4a39b495853 = gettime();

  if(isstruct(inflictor)) {
    inflictor = attacker;
  }

  if(victim.health > 0 && !(victim asm_bb::bb_isanimScripted() && !victim.var_b88c60078c599375)) {
    firstshock = gettime() > victim._blackboard.var_ba9517cfc0287af8 + getdvarint(@ "ai_shockduration");
    victim._blackboard.var_ba9517cfc0287af8 = gettime();
    victim._blackboard.shockedendtime = gettime() + getdvarint(@ "ai_shockduration") + var_b688bbdf5036e88e;
    var_428804d73586049e = 0;

    if(!isDefined(victim.var_81b406cea4293e1d)) {
      victim.var_81b406cea4293e1d = [];
    }

    if(!arraycontains(victim.var_81b406cea4293e1d, self)) {
      victim.var_81b406cea4293e1d[victim.var_81b406cea4293e1d.size] = self;
      var_428804d73586049e = 1;
    }

    params = spawnStruct();
    params.var_ed2c165091bf4dd5 = var_ed2c165091bf4dd5;
    params.firstshock = firstshock;
    params.var_428804d73586049e = var_428804d73586049e;
    victim callback::callback("shockStick_agentApplyHaywire", params);

    if(!isDefined(self.var_aed1f09804388af2)) {
      self.var_aed1f09804388af2 = int(0);
    }

    self.var_aed1f09804388af2++;

    if(victim.allowpain && victim asmhaspainstate(victim.asmname) && firstshock) {
      victim asmevalpaintransition(victim.asmname);
    }

    if(!var_f3b6e148094e7137) {
      victim function_a986163e6356d32a(objweapon);
    }

    if(firstshock) {
      if(!isDefined(level.shockstick_haywireagent_throttle)) {
        level.shockstick_haywireagent_throttle = throttle::throttle_initialize("shockStick_haywireAgent", 1, level.framedurationseconds);
      }

      throttle::throttle_wait_in_queue(level.shockstick_haywireagent_throttle, victim);

      if(isDefined(victim) && isDefined(attacker) && isDefined(inflictor)) {
        if(var_d7e160d46b65574f) {
          victim dodamage(var_d7e160d46b65574f, victim.origin, attacker, inflictor, "MOD_ELEMENTAL_ELEC", objweapon, "torso_upper");
        } else {
          victim dodamage(1, victim.origin, attacker, inflictor, "MOD_ELEMENTAL_ELEC", objweapon, "torso_upper");
        }
      }
    }

    victim.ishaywire = 1;
    victim.var_bb304f1ca9b3491a = self.weapon_object;
  }
}

function function_9891ed88bcd38fd2(data) {
  level endon(#"game_ended");
  var_3166aa89082d16f4 = haywire::function_8238cd34bd133b52(data.victim);

  if(var_3166aa89082d16f4) {
    data.victim thread[[var_3166aa89082d16f4]](data);
  }
}

function function_396a585ccd7071f5(data, fromdeath, bundle) {
  if(data.victim.ishaywire) {
    if(data.victim.var_81b406cea4293e1d.size > 0) {
      data.victim.var_81b406cea4293e1d = arrayremove(data.victim.var_81b406cea4293e1d, self);
      data.victim.var_81b406cea4293e1d = function_5713d46873b29625(data.victim.var_81b406cea4293e1d);

      if(data.victim.var_81b406cea4293e1d.size > 0) {
        return;
      }
    }

    data.victim.ishaywire = undefined;
    data.victim.var_bb304f1ca9b3491a = undefined;
    var_daaf54b453aef55c = haywire::function_57b88bc7394677d8(data.victim);

    if(isagent(data.victim)) {
      params = spawnStruct();
      params.var_ed2c165091bf4dd5 = data;
      params.fromdeath = fromdeath;
      data.victim callback::callback("shockStick_agentClearHaywire", params);

      if(data.victim isscriptable() && data.victim getscriptablehaspart("shockStickVfx")) {
        scriptablepart = data.victim getscriptablepartstate("shockStickVfx", 1);

        if(isDefined(scriptablepart)) {
          data.victim setscriptablepartstate(#"shockstickvfx", #"off", 0);
        }
      }
    } else if(isPlayer(data.victim)) {
      data.victim thread function_a509214050ca03a5(fromdeath, bundle);
    } else if(entity::isturret(data.victim)) {
      if(isDefined(data.victim.owner)) {
        data.victim.owner stopforcedfire();
      }
    } else if(isDefined(var_daaf54b453aef55c)) {
      data.victim[[var_daaf54b453aef55c]](data);
    }

    if(entity::isturret(data.victim) && isDefined(var_daaf54b453aef55c)) {
      data.victim[[var_daaf54b453aef55c]](data);
    }

    bundle = self.tableinfo.bundle;

    if(bundle.var_875c853f191e72ea && isDefined(self) && isPlayer(data.victim)) {
      self setscriptablepartstate(#"electric", #"neutral", 0);
      shockstick_destroy(0);
    }

    data.victim notify(#"haywire_cleared");
  }
}

function function_ad017d743c743e73(applycallback) {
  self.var_3166aa89082d16f4 = applycallback;
}

function function_211b949b06482e81(removecallback) {
  self.var_26a4e8521d226be = removecallback;
}

function function_a509214050ca03a5(fromdeath, bundle) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self stopforcedfire();
  self function_61089c118e376955(0);

  if(!isDefined(bundle)) {
    bundle = level.equipment.table["equip_shockstick"].bundle;
  }

  if(isDefined(bundle.var_e92504c2b2f419a8)) {
    [[bundle.var_e92504c2b2f419a8]]();
  } else {
    self setscriptablepartstate(#"shockstickvfx", #"off", 0);
  }

  curweapon = self getcurrentweapon();
  weaponref = "";

  if(weapon::function_170e300815e9c1a2(curweapon)) {
    weaponref = weapon::function_170e300815e9c1a2(curweapon);
  }

  var_edeb989fc4439ce4 = bundle.var_48a550bf2b8d7af3 ?? "vm_ges_shockstick_react";
  var_bce72bce5af120da = bundle.var_84e04f4a22bdb425 ?? "vm_ges_shockstick_react_fists";

  if(self isgestureplaying(var_edeb989fc4439ce4)) {
    self stopgestureviewmodel(var_edeb989fc4439ce4, 0.7);
  } else if(self isgestureplaying(var_bce72bce5af120da)) {
    self stopgestureviewmodel(var_bce72bce5af120da, 0.7);
  } else if(weaponref && isDefined(level.var_fca38a9adcb119d1[weaponref]) && self isgestureplaying(level.var_fca38a9adcb119d1[weaponref])) {
    self stopgestureviewmodel(level.var_fca38a9adcb119d1[weaponref], 0.7);
  }

  if(isDefined(self.var_ac0eae4ff18c28e5)) {
    if(self isgestureplaying(self.var_ac0eae4ff18c28e5)) {
      self stopgestureviewmodel(self.var_ac0eae4ff18c28e5, 0.7);
    }

    self.var_ac0eae4ff18c28e5 = undefined;
  }

  if(bundle.var_49bb7ce47fe491e0) {
    self setaimspreadmovementscale(0);
    self function_985a80734a98d286();
  }

  weapons::updatemovespeedscale();

  if(!fromdeath || getdvarint(@ "hash_fd1dfe2f46113506", 1)) {
    function_904e61c3aefb61c2(0);
  }

  var_daaf54b453aef55c = haywire::function_57b88bc7394677d8(self);

  if(var_daaf54b453aef55c) {
    self thread[[var_daaf54b453aef55c]]();
  }
}

function function_ef03efbecb279b8a(lock) {
  stance = "stand";

  if(self issprintsliding()) {
    stance = "crouch";
  } else if(self isdiving()) {
    stance = "prone";
  } else {
    stance = self getstance();
  }

  if(lock) {
    if(stance == "stand") {
      val::set("shockstick_stance", "crouch", 0);
      val::set("shockstick_stance", "prone", 0);
    } else if(stance == "crouch") {
      val::set("shockstick_stance", "stand", 0);
      val::set("shockstick_stance", "prone", 0);
    } else if(stance == "prone") {
      val::set("shockstick_stance", "crouch", 0);
      val::set("shockstick_stance", "stand", 0);
    }

    return;
  }

  val::reset_all("shockstick_stance");
}

function function_5b61227da88e5d17(impactorigin, radius) {
  if(!bots_util::bot_bots_enabled_or_added() && !utility::level_supports_ai()) {
    return;
  }

  if(isDefined(level.var_3d90777bfb7fc504)) {
    badplace = function_30c25bea1909556f(impactorigin, (radius, radius, 125), (0, 0, 0), level.var_3d90777bfb7fc504);
  } else {
    badplace = createnavbadplacebybounds(impactorigin, (radius, radius, 125), (0, 0, 0));
  }

  return badplace;
}

function function_741ca0f98c3d4857(duration) {
  self endon(#"hash_7210705d3fd1826e");
  self endon(#"disconnect");
  self notify(#"hash_3bf102931eafbb2");
  self endon(#"hash_3bf102931eafbb2");
  thread function_813e886c38b4d382();
  wait duration;
  stopshockfx();
}

function function_813e886c38b4d382() {
  self notify(#"hash_d9ac569867239077");
  self endon(#"disconnect");
  self endon(#"hash_d9ac569867239077");

  while(true) {
    if(!player::isreallyalive(self)) {
      return;
    }

    var_6c3b2d1cd405d80c = !self isswimming();
    var_2749a0d97d87e9bc = istrue(self.var_2749a0d97d87e9bc);

    if(var_6c3b2d1cd405d80c && var_2749a0d97d87e9bc) {
      damage::dequeuecorpsetablefunc("shockStickDeath");
      self.var_2749a0d97d87e9bc = undefined;
    } else if(!var_6c3b2d1cd405d80c && !var_2749a0d97d87e9bc) {
      damage::enqueuecorpsetablefunc("shockStickDeath", &function_54f311799849992b);
      self.var_2749a0d97d87e9bc = 1;
    }

    waitframe();
  }
}

function stopshockfx() {
  self notify(#"hash_d9ac569867239077");
  damage::dequeuecorpsetablefunc("shockStickDeath");
  self.var_2749a0d97d87e9bc = undefined;
}

function function_54f311799849992b(corpsetable) {
  corpsetable setscriptablepartstate(#"shockstickdeath", #"vfx_start", 0);
}

function function_a986163e6356d32a(objweapon, var_5a9e08f211af4f27) {
  shockevent = var_5a9e08f211af4f27 ?? "vfx_start";

  if(isDefined(objweapon.basenamehash)) {
    switch (objweapon.basenamehash) {
      case % "electric_discharge_mp":
        shockevent = "vfx_start_super";
        break;
    }
  }

  utility::function_7c10ea82c1e305b8("shockStickVfx", shockevent);
}

function function_fdcbae7456ac9efc(var_4cfc44bae9fff5c7, var_c3e982682b7b81fe) {
  foreach(var_fefc7ff898a18bf6 in level.var_77a0719d5dc121a4) {
    if(var_fefc7ff898a18bf6.var_438f209a845e8c57 == var_4cfc44bae9fff5c7 || var_fefc7ff898a18bf6.var_438f219a845e8e8a == var_4cfc44bae9fff5c7) {
      if(var_fefc7ff898a18bf6.var_438f219a845e8e8a == var_c3e982682b7b81fe || var_fefc7ff898a18bf6.var_438f209a845e8c57 == var_c3e982682b7b81fe) {
        return true;
      }
    }
  }

  return false;
}

function function_5eb527187eac436e(shockstick) {
  var_6c22d099760d3535 = [];

  foreach(var_fefc7ff898a18bf6 in level.var_77a0719d5dc121a4) {
    if(var_fefc7ff898a18bf6.var_438f209a845e8c57 == shockstick || var_fefc7ff898a18bf6.var_438f219a845e8e8a == shockstick) {
      var_6c22d099760d3535 = arraycombineunique(var_6c22d099760d3535, [var_fefc7ff898a18bf6]);
    }
  }

  return var_6c22d099760d3535;
}

function function_9f342824ea9b32ef(var_438f209a845e8c57, var_438f219a845e8e8a) {
  foreach(var_fefc7ff898a18bf6 in level.var_77a0719d5dc121a4) {
    if(var_fefc7ff898a18bf6.var_438f209a845e8c57 == var_438f209a845e8c57 || var_fefc7ff898a18bf6.var_438f219a845e8e8a == var_438f209a845e8c57) {
      if(var_fefc7ff898a18bf6.var_438f219a845e8e8a == var_438f219a845e8e8a || var_fefc7ff898a18bf6.var_438f209a845e8c57 == var_438f219a845e8e8a) {
        return var_fefc7ff898a18bf6;
      }
    }
  }
}

function function_1ada9a8fb9da6962(var_fefc7ff898a18bf6) {
  if(isDefined(var_fefc7ff898a18bf6.var_7f6609e00b2987a6)) {
    var_fefc7ff898a18bf6.var_7f6609e00b2987a6 delete();
  }

  if(isDefined(var_fefc7ff898a18bf6.var_c30ee673e2c80706)) {
    var_fefc7ff898a18bf6.var_c30ee673e2c80706 delete();
  }
}

function function_c99c58a7cfce78a8(var_fefc7ff898a18bf6) {
  if(isDefined(var_fefc7ff898a18bf6.var_7f6609e00b2987a6)) {
    var_fefc7ff898a18bf6.var_7f6609e00b2987a6 delete();
  }

  var_fefc7ff898a18bf6.var_5132fef7a6b978e5 = distance(var_fefc7ff898a18bf6.var_438f219a845e8e8a.origin, var_fefc7ff898a18bf6.var_438f209a845e8c57.origin);
  var_fefc7ff898a18bf6.var_38dbae0502170102 = ((var_fefc7ff898a18bf6.var_438f219a845e8e8a.origin[0] + var_fefc7ff898a18bf6.var_438f209a845e8c57.origin[0]) / 2, (var_fefc7ff898a18bf6.var_438f219a845e8e8a.origin[1] + var_fefc7ff898a18bf6.var_438f209a845e8c57.origin[1]) / 2, (var_fefc7ff898a18bf6.var_438f219a845e8e8a.origin[2] + var_fefc7ff898a18bf6.var_438f209a845e8c57.origin[2]) / 2);
  var_7f6609e00b2987a6 = spawn("trigger_rotatable_radius", var_fefc7ff898a18bf6.var_438f219a845e8e8a.origin, 0, 50, var_fefc7ff898a18bf6.var_5132fef7a6b978e5);
  var_7f6609e00b2987a6.angles = vectortoangles(var_fefc7ff898a18bf6.var_438f209a845e8c57.origin - var_fefc7ff898a18bf6.var_438f219a845e8e8a.origin) + (90, 0, 0);
  var_fefc7ff898a18bf6.var_7f6609e00b2987a6 = var_7f6609e00b2987a6;
  trigger::makeenterexittrigger(var_fefc7ff898a18bf6.var_7f6609e00b2987a6, &function_30b85490f96d9af1, &function_90a21a08c2edf491);
  wait 0.35;

  if(isDefined(var_fefc7ff898a18bf6.var_438f209a845e8c57) && isDefined(var_fefc7ff898a18bf6.var_438f219a845e8e8a)) {
    if(isDefined(var_fefc7ff898a18bf6.var_c30ee673e2c80706)) {
      var_fefc7ff898a18bf6.var_c30ee673e2c80706 delete();
    }

    var_fefc7ff898a18bf6.var_c30ee673e2c80706 = playfxontagsbetweenclients(level._effect["shock_stick_arc"], var_fefc7ff898a18bf6.var_438f209a845e8c57, "tag_fx", var_fefc7ff898a18bf6.var_438f219a845e8e8a, "tag_fx");
  }
}

function function_b57c3fb941587ca5(params) {
  if(!params.victim.var_4b1550856e654943) {
    return;
  }

  foreach(player in params.victim.var_4b1550856e654943) {
    if(player::isreallyalive(player)) {
      player thread namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_105b493d63214015");
    }
  }

  params.victim.var_4b1550856e654943 = undefined;
}

function function_8db896e6f63b004b(attacker, objweapon, bundle, duration) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  assert(isPlayer(self), "<dev string:x3da>");
  assert(isDefined(objweapon) && isweapon(objweapon), "<dev string:x419>");

  if(self.ishaywire || utility::isusingremote() || !player::isreallyalive(self)) {
    return;
  }

  self notify(#"hash_e575f8f569474a8");
  self endon(#"hash_e575f8f569474a8");

  if(!isDefined(bundle)) {
    bundle = level.equipment.table["equip_shockstick"].bundle;
  }

  if(!isDefined(duration)) {
    duration = bundle.var_860545b754d7ecc0 ?? 0.25;
  }

  duration = getdvarfloat(@ "hash_e66e541920ac9101", duration);
  thread mtx_weapon::function_3c5b3042f8d8a4f7();

  if(level.equipment.var_aeff9a3b25965912) {
    callback::callback(#"hash_5bfa36b3dc1a524b", {
      #ref: "shocked", #attacker: attacker, #victim: self, #equipment: "equip_shockstick"});
  }

  self.ishaywire = 1;
  self.var_bb304f1ca9b3491a = objweapon;
  var_ed2c165091bf4dd5 = {
    #objweapon: objweapon, #attacker: attacker, #victim: self
  };
  function_85325bfe497746ba(var_ed2c165091bf4dd5, bundle);
  childthread function_308429e4f8b00b34();
  utility::waittill_any_timeout(duration, #"haywire_cleared", #"haywire_max_duration", #"shockstick_interrupt", #"killed_player", #"last_stand_enter");
  fromdeath = !player::isreallyalive(self) || player::isinlaststand(self);

  if(self.ishaywire) {
    self.ishaywire = undefined;
    self.var_bb304f1ca9b3491a = undefined;
    thread function_a509214050ca03a5(fromdeath, bundle);
    self notify(#"haywire_cleared");
  }
}

function function_272df1526383be08(currentweapon) {
  if(weapon::function_170e300815e9c1a2(currentweapon)) {
    weaponref = weapon::function_170e300815e9c1a2(currentweapon);
    self.var_386d13820628c200 = weaponref;
  }

  if(level.var_fca38a9adcb119d1[weaponref]) {
    gestureref = level.var_fca38a9adcb119d1[weaponref];
  } else {
    if(!isDefined(bundle)) {
      bundle = level.equipment.table["equip_shockstick"].bundle;
    }

    if(weapon::isfistweapon(currentweapon)) {
      var_edeb989fc4439ce4 = bundle.var_84e04f4a22bdb425 ?? "vm_ges_shockstick_react_fists";
    } else {
      var_edeb989fc4439ce4 = bundle.var_48a550bf2b8d7af3 ?? "vm_ges_shockstick_react";
    }

    gestureref = var_edeb989fc4439ce4;
  }

  return gestureref;
}