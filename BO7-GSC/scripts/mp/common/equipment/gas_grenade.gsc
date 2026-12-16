/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\gas_grenade.gsc
*******************************************************/

#using script_16703a7a81b5d957;
#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using scripts\mp\br\gametypes\br.gsc;
#using script_2bf5529af94c9a0;
#using script_2d110487966779fc;
#using scripts\mp\common\weapons\underbarrel.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\agents\agent_utils.gsc;
#using script_3c8ea7f78632414c;
#using scripts\mp\scripted_weapons.gsc;
#using script_4ca4a30b15eb95bb;
#using script_4f9ce8d249a99f4a;
#using script_5ad24b30e5045cbe;
#using script_5efe37e054c73937;
#using script_629fd7d4479d556d;
#using script_6549c4611bbb9960;
#using script_72b7a9ef90d206fc;
#using script_734dce84c468439b;
#using script_74b851b7aa1ef32d;
#using script_7b1e082b2533e255;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\gasmask;
#using scripts\common\math;
#using scripts\common\script;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\armor;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\ent_manager;
#using scripts\mp\equipment;
#using scripts\mp\gametypes\common;
#using scripts\mp\supers;
#using scripts\mp\telemetry_mp;
#using scripts\mp\weapons;

#namespace gas_grenade;

function autoexec gasgrenade_init() {
  utility::flag_wait("equipment_initialized");

  if(!isDefined(level.var_ef6fc50ff40f47a8)) {
    level.var_ef6fc50ff40f47a8 = [];
  }

  level.var_ef6fc50ff40f47a8[level.var_ef6fc50ff40f47a8.size] = "gas";
  perkfunctions::function_deeb2f40153920c7("gas", &function_8ac87a6ce246f3e3);
  weapons::registerusedcallback("gas", &gas_used);
  underbarrel::function_ad8d55243cf37b5b("specialty_ub_gas", &gas_used);
  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #var_b130132e5ed6d96a: 1, #equipref: "equip_gas_grenade"});
  level callback::add(#"on_ai_killed", &function_bb45e2a0e2a4bf43);
  bundle = level.equipment.table["equip_gas_grenade"].bundle;

  if(!bundle) {
    return;
  }

  level.var_d010b06c3c14eb1d = getxhashasset(bundle.useweapon);
  equipment_mp::registercallback("equip_gas_grenade", "onPlayerDamaged", &gas_onplayerdamaged);

  if(utility::callsharedfunc(#"gas", #"hash_43bf0d88a1c3c9b8", bundle)) {
    data = utility::callsharedfunc(#"gas", #"hash_b1acc2201b601807", "gas_grenade", bundle.gassettings, &function_30a5ccb26ebe5c64, &function_c05e808ce6343d0e, undefined, &function_521f3138a5a67658, &function_ca1a5849471f6394, &function_2eeef3a721b936d7);
    level.equipment.table["equip_gas_grenade"].var_2cf49c620396dd3c = data.var_5f26d89dc71b6d0a;
    level.equipment.table["equip_gas_grenade"].var_5a57daa69c661479 = 1;
  }
}

function function_8ac87a6ce246f3e3() {
  owner = self.owner;

  if(!isDefined(owner)) {
    return 0;
  }

  owner thread gas_used(self);
  weapons::_detonate();
}

function gas_used(grenade, isgl, objweapon) {
  self endon(#"disconnect");
  grenade endon(#"death");
  team = grenade.owner.team;
  challenges::function_3d7a169dbae062fb("equip_gas_grenade", self, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));

  print::printgameaction("<dev string:x24>", grenade.owner);

  thread weapons::monitordisownedgrenade(self, grenade);
  thread gas_watchexplode(grenade, team);
  grenade thread equipment_mp::function_81b73085ebfc1bd(&function_4ab67ff5e3cc3980);
}

function function_4ab67ff5e3cc3980() {
  if(self) {
    self delete();
  }
}

function gas_watchexplode(grenade, team) {
  grenade thread script::notifyafterframeend("death", "end_explode");
  grenade endon(#"end_explode");
  owner = grenade.owner;
  grenade waittill(#"explode", position);
  duration = getdvarfloat(@ "hash_6cf4a762721de876", 6.5);
  var_e4bc9f07d4d51106 = {
    #weaponobj: grenade.weapon_object
  };

  if(level.equipment.table["equip_gas_grenade"].var_5a57daa69c661479 && level.equipment.table["equip_gas_grenade"].var_2cf49c620396dd3c) {
    trigger = [[level.equipment.table["equip_gas_grenade"].var_2cf49c620396dd3c]]("gas_grenade", position, owner, team, duration, undefined, undefined, undefined, undefined, var_e4bc9f07d4d51106);
    trigger.eventid = grenade.eventid;
    return;
  }

  grenade thread gas_createtrigger(position, owner, team, duration, undefined, undefined, undefined, undefined, undefined, undefined, grenade.weapon_name, var_e4bc9f07d4d51106);
}

function gas_onplayerdamaged(data) {
  if(data.meansofdeath == "MOD_IMPACT") {
    return true;
  }

  if(data.attacker == data.victim) {
    if(distancesquared(data.point, data.victim.origin) > 30625) {
      return false;
    }
  } else if(isPlayer(data.attacker)) {
    data.attacker damage::combatrecordtacticalstat("equip_gas_grenade");

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(data.attacker))) {
      if(isDefined(data.attacker.leaderboarddata["gasHits"])) {
        data.attacker.leaderboarddata["gasHits"] = data.attacker.leaderboarddata["gasHits"] + 1;
      }

      if(isDefined(level.leaderboardfunc["gasHits"])) {
        [[level.leaderboardfunc["gasHits"]]](data.attacker, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x35>");

      if(isDefined(data.attacker.pers["gasHits"])) {
        data.attacker.pers["gasHits"] = data.attacker.pers["gasHits"] + 1;
      }
    }

    challenges::function_3d7a169dbae062fb("equip_gas_grenade", data.attacker, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"hit"));

    if(isDefined(data.victim.perks["specialty_gas_grenade_resist"])) {
      data.attacker damagefeedback::updatedamagefeedback("hittacresist", undefined, undefined, undefined, 1);
    }
  }

  if(level.equipment.table["equip_gas_grenade"].var_5a57daa69c661479) {
    return true;
  }

  if(function_7ae095a698691834() && isDefined(self.gasmaskhealth) && self.gasmaskhealth > 0) {
    return true;
  }

  if(isDefined(self.perks["specialty_gas_immunity"])) {
    return true;
  }

  data.victim thread gas_applycough(data.attacker, 1);
  return true;
}

function gas_clear(fromdeath) {
  bundle = equipment_mp::function_c90a9aa89b223dd7("equip_gas_grenade");

  if(bundle.var_9a68372899d8bbbd ?? 1) {
    gas_clearspeedredux(fromdeath);
  }

  gas_clearblur(fromdeath);
  gas_clearcough(fromdeath);

  if(isDefined(level.var_548004405d16dcf8) && isDefined(self)) {
    self[[level.var_7518fcc73a6d4676]]("gas_grenade");
  }

  player::codcastersetplayerstatuseffect("gas", 0);
  white_phosphorus::disableloopingcoughaudio();

  if(self.var_fbd9557189406237 && self getscriptablehaspart(#"cradle_gas") && self getscriptablepartstate(#"cradle_gas", 1, 1) != #"exit_gas") {
    self setscriptablepartstate(#"cradle_gas", #"exit_gas");
  }

  self.var_fbd9557189406237 = undefined;
  self notify(#"gas_exited");

  if(self && (bundle.var_9a68372899d8bbbd ?? 1)) {
    if(function_7a528b347ace56de()) {
      val::reset("gas_grenade_supersprint", "supersprint");
    }
  }

  if(isDefined(self.gastriggerstouching)) {
    foreach(trigger in self.gastriggerstouching) {
      if(!isDefined(trigger)) {
        continue;
      }

      trigger.playersintrigger[self getentitynumber()] = undefined;
    }
  }

  self.gastriggerstouching = undefined;
}

function gas_createtrigger(position, owner, team, duration, scale, iscrossbow = 0, crossbowlevel = 0, radius, height = 225, offset = -74.25, var_16cc78819ad00385, var_e4bc9f07d4d51106) {
  if(!isDefined(position)) {
    return;
  }

  bundle = equipment_mp::function_c90a9aa89b223dd7("equip_gas_grenade");

  if(!isDefined(duration)) {
    duration = bundle.gas_grenade_lifetime ?? 6.5;
  }

  if(!isDefined(radius)) {
    radius = bundle.gas_grenade_radius ?? 256;
  }

  if(bundle.var_c7709714d768097c && owner equipment_mp::function_e6b75548c2c3c6cf("equip_gas_grenade", bundle.var_c7709714d768097c)) {
    duration *= bundle.var_4906a0f655f194f1 ?? 1.1;
  }

  if(!isDefined(scale)) {
    scale = 1;
  }

  radius = int(radius * scale);
  height = int(height * scale);
  offset = int(offset * scale);
  triggerorigin = position + (0, 0, offset);
  trigger = spawn("trigger_radius", triggerorigin, 0, radius, height);
  trigger ent_manager::registerspawn(1, &sweepgas);

  if(!isDefined(level.var_3d90777bfb7fc504)) {
    badplace = createnavbadplacebybounds(triggerorigin, (radius, radius, height), (0, 0, 0));
    trigger.badplace = badplace;
  }

  trigger.var_ba0e4b835e09578 = position;
  trigger.height = height;
  trigger.radius = radius;
  trigger.duration = duration;
  trigger.creationtime = gettime();
  trigger.eventid = self.eventid;
  trigger endon(#"death");
  trigger.owner = owner;
  trigger.team = team;
  trigger.iscrossbow = iscrossbow;
  trigger.crossbowlevel = crossbowlevel;
  trigger.playersintrigger = [];
  trigger.var_a8d0289a93e5a155 = [];
  trigger.var_36e2083970c45fd4 = [];
  trigger.var_16cc78819ad00385 = var_16cc78819ad00385;
  trigger.weaponobj = var_e4bc9f07d4d51106.weaponobj;
  trigger.var_4a204f123199db39 = bundle.var_8fbc6cd387dc389;

  if(bundle.var_4e416eaec1522362) {
    trigger.var_e4bcca7ae7bbff3a = bundle.var_4e416eaec1522362 * 1000;
  }

  if(owner) {
    if(!isDefined(owner.var_76859c7605be8ce0)) {
      owner.var_76859c7605be8ce0 = [];
    }

    owner.var_76859c7605be8ce0[owner.var_76859c7605be8ce0.size] = trigger;
  }

  if(isDefined(level.equipment.table["equip_gas_grenade"])) {
    trigger.weapon = level.equipment.table["equip_gas_grenade"].weaponname;
  }

  if(function_7ae095a698691834()) {
    trigger thread br::function_ce601d6f64265108(position);
  }

  trigger thread gas_watchtriggerenter(bundle);
  trigger thread gas_watchtriggerexit();

  if(bundle.var_e36b84555e7df1d3 && owner equipment_mp::function_e6b75548c2c3c6cf("equip_gas_grenade", bundle.var_e36b84555e7df1d3)) {
    trigger thread function_cf2564bde6b65120(bundle);
  }

  draw_version = getdvarint(@ "hash_94521eb2fc22ae59", 0);

  switch (draw_version) {
    case 1:
      drawentitybounds(trigger, (1, 0, 0), 0, int(duration / level.framedurationseconds));
      break;
    case 2:
      cylinder(trigger.origin, trigger.origin + (0, 0, height), radius, (1, 0, 0), 0, int(duration / level.framedurationseconds));
      break;
  }

  trigger thread function_27dbd758b4acdfcc(duration, "gas_cleared");

  if(!isDefined(level.var_9f723c1b2e8c3484)) {
    level.var_9f723c1b2e8c3484 = [];
  }

  level.var_9f723c1b2e8c3484[level.var_9f723c1b2e8c3484.size] = trigger;
}

function function_7ae095a698691834() {
  return isbrgamemode() && getdvarint(@ "scr_gas_grenade_gas_mask_protection", 1);
}

function function_e83dcafd317914fb() {
  return isbrgamemode() && getdvarint(@ "hash_93c3a50d09e1989b", 0);
}

function sweepgas() {
  thread gas_destroytrigger();
}

function gas_destroytrigger() {
  if(isDefined(self) && self.owner && self.eventid) {
    thread utility::callsharedfunc(#"analytics", #"hash_e348d92f8fdade0c", {
      #position: self.origin, #attacker: self.owner, #eventid: self.eventid
    });
  }

  if(isDefined(self)) {
    foreach(player in self.playersintrigger) {
      if(!isDefined(player)) {
        continue;
      }

      self.playersintrigger[player getentitynumber()] = undefined;
      player thread gas_onexittrigger(self);

      if(player function_5c766d1d0140b86("ui_br_player_is_in_gas_from_grenade")) {
        player setclientomnvar("ui_br_player_is_in_gas_from_grenade", 0);
      }
    }

    foreach(agent in self.var_a8d0289a93e5a155) {
      if(agent) {
        agent.var_daa128602a7fab36 = 0;
        agent.var_a60c1db83eacc9d5 = undefined;
      }
    }

    if(self.var_906d028196e17aa4) {
      self.owner.var_587f167e300a3f5 = undefined;
      self.var_906d028196e17aa4 = undefined;
      self.owner utility::callsharedfunc(#"zombie_utils", #"hash_632d2cdf31504cf3", &function_9025f3a5cad2263e);
      self.owner agent_utils::function_def5273cfe3c9109(&function_9025f3a5cad2263e);
    }

    if(self.owner utility::callsharedfunc("equip_gas_grenade", #"hash_95fcd19aa80083b2")) {
      self.var_f11a0565ec4721fc = undefined;
    }

    self.var_b45ec83004b91323 = undefined;
  }

  ent_manager::deregisterspawn();

  if(isDefined(self.badplace)) {
    destroynavobstacle(self.badplace);
  }

  if(isDefined(self)) {
    if(self.owner && self.owner.var_76859c7605be8ce0) {
      self.owner.var_76859c7605be8ce0 = arrayremove(self.owner.var_76859c7605be8ce0, self);
    }

    self delete();
  }

  if(isarray(level.var_9f723c1b2e8c3484)) {
    level.var_9f723c1b2e8c3484 = function_5713d46873b29625(level.var_9f723c1b2e8c3484);
  }
}

function function_27dbd758b4acdfcc(delaytime, var_7bf155b448f3de04) {
  self endon(#"death");

  if(isDefined(self.owner)) {
    self.owner utility::waittill_notify_or_timeout("disconnect", delaytime);
  } else {
    wait delaytime;
  }

  if(isDefined(var_7bf155b448f3de04)) {
    self notify(var_7bf155b448f3de04);
  }

  thread gas_destroytrigger();
}

function gas_onentertrigger(trigger) {
  if(!isDefined(self.gastriggerstouching)) {
    self.gastriggerstouching = [];
  }

  entnum = trigger getentitynumber();
  self.gastriggerstouching[entnum] = trigger;
  self.lastgastouchtime = gettime();
  self notify(#"hash_9292d26860c37712");

  if(trigger.weaponobj) {
    telemetry_mp::function_594cbdc6a4d8098a(self, trigger.owner, trigger.weaponobj, entnum);
  }

  thread function_5f57379dc2327524(trigger.owner, trigger);

  if(getdvarint(@ "hash_9ae216012f64affd") && isDefined(trigger.owner.chemist)) {
    if(utility::issharedfuncdefined(#"warlord_chemist", #"hash_7ef70708834b835d")) {
      thread utility::callsharedfunc(#"warlord_chemist", #"hash_7ef70708834b835d", trigger.owner.chemist.gasdamage, trigger.owner.chemist.var_2c66d0398d75957f, trigger.owner);
    }

    if(isDefined(self.gasmaskhealth)) {
      if(self.gasmaskhealth > 0) {
        if(isDefined(level.var_548004405d16dcf8)) {
          self[[level.var_548004405d16dcf8]]("gas_grenade");
        }

        return entnum;
      }
    }

    if(utility::issharedfuncdefined(#"warlord_chemist", #"hash_2ad4ca7499ce1811") && !self.gasmaskequipped) {
      thread utility::callsharedfunc(#"warlord_chemist", #"hash_2ad4ca7499ce1811");
    }
  }

  if(function_7ae095a698691834() && isDefined(self.gasmaskhealth) && self.gasmaskhealth > 0) {
    thread function_d71594ef42208c09(trigger);
    return entnum;
  }

  if(function_e83dcafd317914fb()) {
    thread function_1505269c0f0de5aa(trigger);
  }

  if(self.gastriggerstouching.size >= 1) {
    bundle = equipment_mp::function_c90a9aa89b223dd7("equip_gas_grenade");

    if(bundle.var_9a68372899d8bbbd ?? 1) {
      thread gas_applyspeedredux();
    }

    thread gas_applyblur();

    if(bundle.var_1aadfb29005ffaa4) {
      thread function_f45f8371a30fea6b(trigger.owner);
    }
  }

  if(self.gastriggerstouching.size == 1) {
    if(function_7a528b347ace56de()) {
      thread function_a44651426befb4e2(trigger.owner);
    } else {
      thread gas_applycough(trigger.owner, 0);
    }
  }

  if(!isDefined(self.loopingcoughaudio)) {
    white_phosphorus::enableloopingcoughaudio(trigger.owner);
  }

  if(!trigger.var_36e2083970c45fd4[self.entnum ?? utility::get_entity_number(self)] && self.team != trigger.owner.team) {
    trigger.var_36e2083970c45fd4[self.entnum] = 1;
    trigger.owner namespace_5f4bb62dbf67ff87::doonactionscoreevent(0, "gasGrenadeHit", 0, {
      #objweapon: trigger.weaponobj
    });
  }

  player::codcastersetplayerstatuseffect("gas", -1);

  if(getdvarint(@ "hash_9ae216012f64affd") && !self.var_14914c04d961f6ca && utility::issharedfuncdefined(#"warlord_chemist", #"hash_32b9b34a4ceaf5bb")) {
    self.var_14914c04d961f6ca = 1;
    thread utility::callsharedfunc(#"warlord_chemist", #"hash_32b9b34a4ceaf5bb");
  }

  if(self getscriptablehaspart(#"cradle_gas") && self getscriptablepartstate(#"cradle_gas", 1, 1) != #"enter_gas") {
    self.var_fbd9557189406237 = 1;
    self setscriptablepartstate(#"cradle_gas", #"enter_gas");
  }

  return entnum;
}

function function_5f57379dc2327524(owner, trigger) {
  utility::waittill_any("death_or_disconnect", "last_stand_enter", "start_hallucination_immunity");
  fromdeath = !player::isreallyalive(self);
  function_6f02931058892606(owner, trigger, fromdeath);
  gas_clear(fromdeath);
}

function function_6f02931058892606(owner, trigger, fromdeath) {
  if(fromdeath) {
    var_95b0d6118738c579 = trigger.weaponobj;
    waitframe();

    if(!(isDefined(self) && isDefined(self.gastriggerstouching) && isDefined(self.gastriggerstouching)) || self.gastriggerstouching.size < 1) {
      return;
    } else if(isDefined(self.attackers)) {
      var_8f12d39b82e09e5d = self.attackers;

      if(var_8f12d39b82e09e5d.size > 1) {
        var_8f12d39b82e09e5d = arrayremove(var_8f12d39b82e09e5d, owner);
      }

      foreach(attacker in var_8f12d39b82e09e5d) {
        if(isDefined(attacker)) {
          function_e829dd56611dd0b4(attacker, owner, var_95b0d6118738c579);
        }
      }
    }

    return;
  }

  var_ee539a28857f82e = player::isinlaststand(self);

  if(var_ee539a28857f82e) {
    if(!(isDefined(self) && isDefined(self.gastriggerstouching)) || self.gastriggerstouching.size < 1) {
      return;
    }

    thread function_158f8c3c4fd58761(owner, trigger);
  }
}

function function_158f8c3c4fd58761(owner, trigger) {
  self endon(#"disconnect");
  self endon(#"laststand_revived");
  var_ce1219a4fd42d4ec = trigger.weaponobj;
  self waittill(#"death");
  waitframe();

  if(isDefined(self.attackers)) {
    foreach(attacker in self.attackers) {
      if(isDefined(attacker)) {
        function_e829dd56611dd0b4(attacker, owner, var_ce1219a4fd42d4ec);
      }
    }
  }
}

function function_e829dd56611dd0b4(attacker, owner, var_ce1219a4fd42d4ec) {
  victim = self;

  if(!isDefined(owner)) {
    return;
  }

  if(!isDefined(damage::_validateattacker(attacker))) {
    return;
  }

  if(!player_utility::playersareenemies(attacker, victim)) {
    return;
  }

  if(!isDefined(attacker.var_5d7ed9f2a7fdd8cb)) {
    attacker.var_5d7ed9f2a7fdd8cb = victim;
  }

  if(attacker.var_5d7ed9f2a7fdd8cb != victim) {
    attacker thread points::doscoreevent(#"gas_trap_double");
    attacker.var_5d7ed9f2a7fdd8cb = undefined;
  } else {
    attacker thread function_44bfa879113d89f6();
  }

  if(attacker == owner) {
    owner thread points::doscoreevent(#"gas_finished", var_ce1219a4fd42d4ec);
    return;
  }

  owner thread points::doscoreevent(#"hash_867f6f6254ec9309", var_ce1219a4fd42d4ec);
}

function private function_44bfa879113d89f6() {
  self notify(#"hash_9657fd148f23285d");
  self endon(#"hash_9657fd148f23285d");
  self endon(#"death_or_disconnect");
  wait 2;
  self.var_5d7ed9f2a7fdd8cb = undefined;
}

function function_a8de0edde17b52f1(trigger, bundledata) {
  if(!isalive(self)) {
    return;
  }

  var_f701773818298fb4 = 1;

  if(isPlayer(trigger.owner) && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
    var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](trigger.owner, self);
  }

  if(!var_f701773818298fb4) {
    return;
  }

  agenttier = namespace_56c17948148b183f::function_93ea8042dfa88681();
  var_b1e090996828dbd9 = bundledata.var_725116ad251753ba ?? 0;
  var_b0454d018092840 = trigger.owner utility::callsharedfunc("equip_gas_grenade", #"hash_3999244ea26d60b1");
  var_6559bcb974ad8e84 = var_b0454d018092840 ? var_b1e090996828dbd9 + 1 : var_b1e090996828dbd9;

  if(bundledata.var_3ea7f749cdd49370 && !isDefined(self.var_fb2e0070ae6f04e4) && (!var_b1e090996828dbd9 || agenttier <= var_6559bcb974ad8e84)) {
    if(bundledata.var_d5d0e03168cccb0a && self.var_daa128602a7fab36) {
      return;
    }

    if(function_58dce3a196ac4d8b(bundledata, self.aicategory)) {
      return;
    }

    self.var_daa128602a7fab36 = 1;

    if(!self.aisettings.var_abb7ad1e6db7fa37) {
      return;
    }

    var_1baa53f2742ba4d3 = agenttier == var_b1e090996828dbd9 + 1;

    if(var_1baa53f2742ba4d3) {
      var_f437d74b541eb787 = trigger.owner utility::callsharedfunc("equip_gas_grenade", #"hash_95fcd19aa80083b2");

      if(trigger.var_f11a0565ec4721fc >= var_f437d74b541eb787) {
        return;
      }
    }

    probability = var_1baa53f2742ba4d3 ? var_b0454d018092840 : trigger.var_b45ec83004b91323;
    var_564e18baf30a92cc = trigger.owner utility::callsharedfunc("equip_gas_grenade", #"hash_fd15fd23829c9df7");
    var_5760450bf6ef13e0 = trigger.var_7d4b90c36d11819a < var_564e18baf30a92cc;

    if(!isDefined(self.var_a60c1db83eacc9d5)) {
      if(!var_5760450bf6ef13e0 && randomfloat(1) > probability) {
        return;
      }

      if(!var_5760450bf6ef13e0 && trigger.owner.var_c102323125f3aa38) {
        trigger.var_b45ec83004b91323 = max(trigger.owner.var_310e9c36300a34b6, trigger.var_b45ec83004b91323 - trigger.owner.var_c102323125f3aa38);
      }
    } else if(!self.var_a60c1db83eacc9d5) {
      return;
    }

    if(bundledata.var_b31ef781986c2f56 && !function_aad3f9ba4ac6be30(trigger)) {
      return;
    }

    var_ecd432e37d3770ce = trigger.owner utility::callsharedfunc("equip_gas_grenade", #"hash_8c6386b772caad1d") ?? bundledata.var_b6533dc2c75d64b8;

    if(!var_ecd432e37d3770ce || trigger.var_7d4b90c36d11819a < var_ecd432e37d3770ce) {
      trigger.var_7d4b90c36d11819a++;

      if(var_1baa53f2742ba4d3) {
        trigger.var_f11a0565ec4721fc++;
      }

      brainrotdata = spawnStruct();
      brainrotdata.trigger = trigger;
      brainrotdata.brainrotduration = trigger.owner utility::callsharedfunc("equip_gas_grenade", #"hash_6ab81a5a8df063b1") ?? bundledata.var_b56042d67ad05c53;
      brainrotdata.var_2570f353fae877d0 = bundledata.var_ddf57c1945e91df9;
      brainrotdata.var_e77dccd76216b0bd = bundledata.var_fe2fd15b0c7638c0;
      brainrotdata.var_5076313ebb1f3fbf = bundledata.var_5555fecf00912ec8;
      brainrotdata.var_ec548528e2dd8d5d = bundledata.var_30aafdb408ad56c6;
      brainrotdata.owner = trigger.owner;
      brainrotdata.ignored = bundledata.var_ef1916648342851c;
      brainrotdata.weapon = bundledata.useweapon;
      brainrotdata.kill_enemy = bundledata.var_9cb95ccabe1ea6b9;
      self.var_fb2e0070ae6f04e4 = trigger.owner;
      self.var_e797f68de73ece4e = "_gas_grenade";
      self.var_344665762f5ab202 = trigger.creationtime;
      utility::callsharedfunc(#"challenges", #"hash_8ec698d92f03a49a", "equip_gas_grenade", trigger.owner, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"hit"), undefined, undefined, undefined, self);
      utility::delaythreadendon(brainrotdata.brainrotduration + 1, "death", &function_3184eae4516d79c);

      if(bundledata.var_fc765712be32f9c2) {
        if(utility::callsharedfunc(#"brainrot", #"hash_a8325ae4a081c092") && self.aicategory != "hvt" && self.aicategory != "boss") {
          self thread[[utility::getsharedfunc(#"gas_hallucination", #"hash_8d11dd86e8c44217")]](brainrotdata);
        } else {
          return;
        }
      }

      var_d2f64acfaec981b7 = trigger.owner.var_f6ce3f6c3c2ead86.bundle.var_c85f8a289117843d ?? bundledata.var_fa03f499c082fd09;

      if(var_d2f64acfaec981b7) {
        function_f38a3f608270ef13(var_d2f64acfaec981b7);
      }

      if(trigger.owner.var_587f167e300a3f5.var_906d028196e17aa4) {
        trigger.owner.var_587f167e300a3f5.var_906d028196e17aa4 = arraycombineunique(trigger.owner.var_587f167e300a3f5.var_906d028196e17aa4, [self]);
      }

      self thread[[utility::getsharedfunc(#"gas_hallucination", #"hash_8d11dd86e8c44217")]](brainrotdata);
    }
  }
}

function private function_f38a3f608270ef13(roundnumber) {
  if(utility::issharedfuncdefined(#"region_difficulty_manager", #"hash_92c9697fbfaef62e")) {
    self.difficulty = utility::callsharedfunc(#"region_difficulty_manager", #"hash_92c9697fbfaef62e", roundnumber);
  }

  utility::callsharedfunc(#"zombie_utils", #"hash_26ee8b7489552ac7", roundnumber);
}

function private function_3184eae4516d79c() {
  waitframe();

  if(self) {
    self.var_fb2e0070ae6f04e4 = undefined;
    self.var_e797f68de73ece4e = undefined;
    self.var_344665762f5ab202 = undefined;
  }
}

function function_dcb13d23fa969d90() {
  var_e5e3f7fdc72e8f26 = level.equipment.table["equip_gas_grenade"].bundle.var_b45d254cca07a4d3;

  if(!var_e5e3f7fdc72e8f26) {
    return;
  }

  shellshock_utility_cpmp::_shellshock(var_e5e3f7fdc72e8f26, #"stun", 0.75, 0, 100);
}

function gas_onexittrigger(trigger) {
  triggerid = trigger getentitynumber();
  assert(isDefined(triggerid), "<dev string:x5b>");

  if(!isDefined(self.gastriggerstouching)) {
    return;
  }

  self.gastriggerstouching[triggerid] = undefined;
  self.lastgastouchtime = gettime();

  if(trigger.weaponobj) {
    telemetry_mp::function_edb43d25c7bd56c6(self, trigger.weaponobj, triggerid);
  }

  if(self.gastriggerstouching.size == 0) {
    thread function_a72b7cc6cf273c45(trigger);
  }
}

function function_a72b7cc6cf273c45(trigger) {
  self endon(#"hash_9292d26860c37712");
  var_ac255db0656a7936 = trigger.owner.entnum ?? utility::get_entity_number(trigger.owner);
  bundle = equipment_mp::function_c90a9aa89b223dd7("equip_gas_grenade");
  var_88c8920200789866 = max(bundle.gas_hallucination_settings.var_47a7035712dd1d84 ?? 0, self.var_3cf892ce051156a4 ?? 0);

  if(self.var_3cf892ce051156a4) {
    self.var_3cf892ce051156a4 = var_88c8920200789866;
  }

  wait var_88c8920200789866;

  while(self.var_3cf892ce051156a4 && self.var_3cf892ce051156a4 > 0 && !self.var_193dad851d6389a4) {
    wait 0.1;
  }

  if(!isDefined(self)) {
    return;
  }

  if(isDefined(level.var_548004405d16dcf8)) {
    self[[level.var_7518fcc73a6d4676]]("gas_grenade");
  }

  player::codcastersetplayerstatuseffect("gas", 0);
  bundle = equipment_mp::function_c90a9aa89b223dd7("equip_gas_grenade");

  if(bundle.var_9a68372899d8bbbd ?? 1) {
    thread gas_removespeedredux();
  }

  thread gas_removeblur(var_ac255db0656a7936);
  white_phosphorus::disableloopingcoughaudio();

  if(self getscriptablehaspart(#"cradle_gas") && self getscriptablepartstate(#"cradle_gas", 1, 1) != #"exit_gas") {
    self setscriptablepartstate(#"cradle_gas", #"exit_gas");
  }

  self notify(#"gas_exited");
}

function private function_22bb6fe5edb928() {
  if(!utility::issharedfuncdefined(#"ai", #"hash_28d452ebde67664b")) {
    return false;
  }

  if(self.owner utility::callsharedfunc("equip_gas_grenade", #"hash_15540c4bc4150e68")) {
    return false;
  }

  return true;
}

function gas_watchtriggerenter(bundle) {
  self endon(#"death");
  self.var_7d4b90c36d11819a = 0;
  assert(!self.owner.var_310e9c36300a34b6 || self.owner.var_310e9c36300a34b6 < bundle.var_fa85b03a3c33b612, "<dev string:x90>");
  self.var_b45ec83004b91323 = bundle.var_fa85b03a3c33b612;

  if(self.owner utility::callsharedfunc("equip_gas_grenade", #"hash_95fcd19aa80083b2")) {
    self.var_f11a0565ec4721fc = 0;
  }

  if(bundle.var_3ea7f749cdd49370 && bundle.var_e137c81f1b0f19eb && function_22bb6fe5edb928()) {
    self.owner.var_587f167e300a3f5 = self;
    self.var_906d028196e17aa4 = [];
    self.owner utility::callsharedfunc(#"zombie_utils", #"registerdamagecallback", &function_9025f3a5cad2263e);
    self.owner agent_utils::function_bc89b9076dd93902(&function_9025f3a5cad2263e);
  }

  while(true) {
    self waittill(#"trigger", player);

    if(!isalive(player)) {
      continue;
    }

    if(!isPlayer(player)) {
      if(isagent(player)) {
        if(isDefined(self.owner) && player utility::function_92f6c5dd7f8b6166("tear_gas", self.owner.team)) {
          continue;
        }

        if(!arraycontains(self.var_a8d0289a93e5a155, player) || player.flashendtime < gettime()) {
          self.var_a8d0289a93e5a155[self.var_a8d0289a93e5a155.size] = player;

          if(player.radimmune) {
            continue;
          }

          player notify(#"flashbang", player.origin, 1, 1, self.owner, "axis", 9);
        }

        if(function_22bb6fe5edb928()) {
          player thread[[utility::getsharedfunc(#"ai", #"hash_28d452ebde67664b")]](self, bundle);

          if(player.var_a60c1db83eacc9d5) {
            player.var_77e3d8b60993d1fa = undefined;
          }
        }

        player thread function_a8de0edde17b52f1(self, bundle);
      }

      continue;
    }

    if(isDefined(player.perks["specialty_tac_mask"]) && isDefined(player.perks["specialty_gas_immunity"])) {
      if(level.gamemodebundle.var_7aa3d55e72a5c0d1 == #"right") {
        player perks::function_142df1226093bce0("specialty_tac_mask");
      } else {
        player perks::activateperk("specialty_tac_mask");
      }

      continue;
    }

    if(isDefined(player.perks["specialty_gas_immunity"])) {
      continue;
    }

    if(player.var_193dad851d6389a4) {
      continue;
    }

    if(player killstreak::isjuggernaut() && !game_utility_mp::isjuggermoshgamemode()) {
      continue;
    }

    if(function_8de1f4bd0dc11222(player)) {
      continue;
    }

    if(!player player::isreallyalive()) {
      continue;
    }

    if(isDefined(self.playersintrigger[player getentitynumber()])) {
      continue;
    }

    if(player.var_e6815fe05e87b11a) {
      continue;
    }

    if(bundle.gas_hallucination_settings.var_fffe60466a6a319b) {
      continue;
    }

    if(level.teambased) {
      if(isalive(self.owner)) {
        if(player != self.owner && !player_utility::playersareenemies(player, self.owner)) {
          continue;
        }
      } else if(player_utility::isfriendly(self.team, player)) {
        continue;
      }
    }

    self.playersintrigger[player getentitynumber()] = player;

    if(player function_5c766d1d0140b86("ui_br_player_is_in_gas_from_grenade")) {
      player setclientomnvar("ui_br_player_is_in_gas_from_grenade", 1);
    }

    player thread gas_onentertrigger(self);
  }
}

function private function_9025f3a5cad2263e(params) {
  bundledata = level.equipment.table["equip_gas_grenade"].bundle;

  if(bundledata.useweapon != params.objweapon.basename) {
    return params.idamage;
  }

  agenttier = namespace_56c17948148b183f::function_93ea8042dfa88681();
  var_b1e090996828dbd9 = bundledata.var_725116ad251753ba ?? 0;
  var_ecd432e37d3770ce = params.eattacker utility::callsharedfunc("equip_gas_grenade", #"hash_8c6386b772caad1d") ?? bundledata.var_b6533dc2c75d64b8;

  if(params.eattacker.var_587f167e300a3f5.var_906d028196e17aa4.size >= var_ecd432e37d3770ce) {
    return params.idamage;
  }

  if(function_58dce3a196ac4d8b(bundledata, self.aicategory)) {
    return params.idamage;
  }

  if(!self.aisettings.var_abb7ad1e6db7fa37) {
    return params.idamage;
  }

  var_1baa53f2742ba4d3 = agenttier == var_b1e090996828dbd9 + 1;

  if(agenttier > var_b1e090996828dbd9) {
    var_b0454d018092840 = params.eattacker utility::callsharedfunc("equip_gas_grenade", #"hash_3999244ea26d60b1");
    var_f437d74b541eb787 = params.eattacker utility::callsharedfunc("equip_gas_grenade", #"hash_95fcd19aa80083b2");
    var_50c2ae46b5f31b09 = var_1baa53f2742ba4d3 && var_b0454d018092840 && params.eattacker.var_587f167e300a3f5.var_f11a0565ec4721fc < var_f437d74b541eb787;

    if(!var_50c2ae46b5f31b09) {
      return params.idamage;
    }
  }

  if(arraycontains(params.eattacker.var_587f167e300a3f5.var_906d028196e17aa4, self)) {
    return 1;
  }

  var_564e18baf30a92cc = params.eattacker utility::callsharedfunc("equip_gas_grenade", #"hash_fd15fd23829c9df7");
  var_5760450bf6ef13e0 = params.eattacker.var_587f167e300a3f5.var_906d028196e17aa4.size < var_564e18baf30a92cc;
  var_1958dbc87fd04f02 = var_50c2ae46b5f31b09 ? var_b0454d018092840 : params.eattacker.var_587f167e300a3f5.var_b45ec83004b91323;
  var_657f8e1c76f43d9b = params.idamage;

  if(!isDefined(self.var_a60c1db83eacc9d5)) {
    self.var_a60c1db83eacc9d5 = 0;

    if(var_5760450bf6ef13e0 || randomfloat(1) < var_1958dbc87fd04f02) {
      self.var_77e3d8b60993d1fa = 1;
      var_657f8e1c76f43d9b = 1;
      self.var_a60c1db83eacc9d5 = 1;

      if(!var_5760450bf6ef13e0 && params.eattacker.var_c102323125f3aa38) {
        params.eattacker.var_587f167e300a3f5.var_b45ec83004b91323 = max(params.eattacker.var_310e9c36300a34b6, params.eattacker.var_587f167e300a3f5.var_b45ec83004b91323 - params.eattacker.var_c102323125f3aa38);
      }
    }
  }

  return var_657f8e1c76f43d9b;
}

function function_cf2564bde6b65120(bundle) {
  self notify(#"hash_678190af740298f8");
  self endon(#"hash_678190af740298f8");
  level endon(#"game_ended");
  self endon(#"death");
  gasdamage = bundle.var_e931c9889fca5ac ?? 20;
  var_8330395bbba18546 = bundle.var_ae08ef4f76b22db0 ?? 5;
  var_c0db39d69d09fc9f = bundle.var_ef1e7fa7d1b1e5c5 ?? 1;
  var_c57316ce07ad6a5e = (bundle.var_c04026595d9808c4 ?? 5) * 1000;

  while(true) {
    currenttime = gettime();

    foreach(player in self.playersintrigger) {
      if(!(isDefined(player) && isDefined(player.origin))) {
        continue;
      }

      if(!player::isreallyalive(player)) {
        continue;
      }

      if(currenttime - player.lastspawntime < var_c57316ce07ad6a5e) {
        continue;
      }

      if(!isDefined(player.perks["specialty_gas_immunity"])) {
        if(isDefined(player.perks["specialty_gas_grenade_resist"])) {
          player dodamage(var_8330395bbba18546, player.origin, self.owner, self, "MOD_GRENADE", self.weapon);
          continue;
        }

        player dodamage(gasdamage, player.origin, self.owner, self, "MOD_GRENADE", self.weapon);
      }
    }

    wait var_c0db39d69d09fc9f;
  }
}

function gas_watchtriggerexit() {
  self endon(#"death");

  while(true) {
    foreach(id, player in self.playersintrigger) {
      if(!isDefined(player)) {
        self.playersintrigger[id] = undefined;
        continue;
      }

      if(!player player::isreallyalive()) {
        continue;
      }

      if(player istouching(self) && !function_8de1f4bd0dc11222(player) && !player.var_193dad851d6389a4) {
        continue;
      }

      self.playersintrigger[player getentitynumber()] = undefined;

      if(player function_5c766d1d0140b86("ui_br_player_is_in_gas_from_grenade")) {
        player setclientomnvar("ui_br_player_is_in_gas_from_grenade", 0);
      }

      player thread gas_onexittrigger(self);
    }

    waitframe();
  }
}

function function_d71594ef42208c09(trigger) {
  self notify(#"hash_2fd822af062f9738");
  self endon(#"hash_2fd822af062f9738");
  self endon(#"death");

  while(true) {
    wait 1;

    if(!isDefined(self.gastriggerstouching) || self.gastriggerstouching.size == 0) {
      return;
    }

    if(!isDefined(self.gasmaskhealth) || self.gasmaskhealth <= 0) {
      break;
    }
  }

  foreach(trigger in self.gastriggerstouching) {
    trigger.playersintrigger[self getentitynumber()] = undefined;
    self.gastriggerstouching[trigger getentitynumber()] = undefined;
  }
}

function function_8de1f4bd0dc11222(player) {
  if(player function_65267a768ced48a0()) {
    return true;
  }

  return false;
}

function gas_applycough(attacker, fromimpact) {
  var_f51647acde95eb6d = isDefined(self.perks["specialty_gas_grenade_resist"]);
  var_b660048a0793257a = self == attacker;

  if(!var_b660048a0793257a && var_f51647acde95eb6d || self getinairpocket()) {
    return;
  }

  isheavy = 0;

  if(fromimpact) {
    isheavy = 1;

    if(var_b660048a0793257a) {
      isheavy = 0;

      if(getdvarint(@ "hash_6c7fd12a611ca1e8", 0) == 1) {
        isheavy = 1;
      }
    }
  }

  if(!self.gascoughinprogress || fromimpact) {
    thread gas_queuecough(isheavy);
  }
}

function gas_queuecough(isheavy) {
  self endon(#"death_or_disconnect");
  self endon(#"gas_clear_cough");
  self endon(#"gas_exited");
  self notify(#"hash_bb760103ee0ee43f");
  self endon(#"hash_bb760103ee0ee43f");
  var_458c575e2b8c77cf = gettime() + 1000;

  while(gas_coughisblocked()) {
    waitframe();
  }

  if(isheavy && gettime() > var_458c575e2b8c77cf) {
    isheavy = 0;
  }

  var_6b728440205d689a = getdvarint(@ "hash_827901421ad0679", 1) == 1;

  if(utility::issharedfuncdefined(#"br_circle", #"hash_e2f87d36729a4f5a") && getdvarint(@ "hash_ae9ab8441d241bbc", 1)) {
    thread utility::callsharedfunc(#"br_circle", #"hash_e2f87d36729a4f5a");
  }

  bundle = equipment_mp::function_c90a9aa89b223dd7("equip_gas_grenade");

  if(bundle.var_bb4a62b2df5cfeee) {
    return;
  }

  if(var_6b728440205d689a) {
    thread gas_begincoughing(isheavy);
    return;
  }

  if(function_7a528b347ace56de()) {
    thread function_a64bbeae7f0f4957(isheavy);
    return;
  }

  self endon(#"gas_begin_coughing");
  currweapon = self getcurrentweapon();

  if(currweapon.basename != "none") {
    self.gascoughinprogress = 1;

    if(isheavy) {
      self playgestureviewmodel("iw9_ges_gas_cough_long");
      wait 3.33;
    } else {
      self playgestureviewmodel("iw9_ges_gas_cough");
      wait 1.833;
    }

    self.gascoughinprogress = undefined;
  }
}

function function_a64bbeae7f0f4957(isheavy) {
  self notify(#"hash_df27ba7edf85d012");
  self endon(#"hash_df27ba7edf85d012");
  self endon(#"death_or_disconnect");
  gesture = isheavy ? "iw9_ges_gas_cough_long" : "iw9_ges_gas_cough";
  duration = isheavy ? 3.33 : 1.833;
  bundle = equipment_mp::function_c90a9aa89b223dd7("equip_gas_grenade");
  var_31581a5769ec159 = bundle.var_9a68372899d8bbbd ?? 1;

  if(var_31581a5769ec159) {
    val::set("gas_grenade_supersprint", "supersprint", 0);
  }

  currweapon = self getcurrentweapon();

  if(currweapon.basename != "none") {
    self playgestureviewmodel(gesture, undefined, 1);
  }

  wait duration;

  if(var_31581a5769ec159) {
    val::reset("gas_grenade_supersprint", "supersprint");
  }
}

function gas_begincoughing(isheavy) {
  self endon(#"death_or_disconnect");
  self endon(#"gas_clear_cough");
  self notify(#"gas_begin_coughing");
  self endon(#"gas_begin_coughing");

  if(!isnullweapon(self getheldoffhand())) {
    childthread gas_takeheldoffhand();
  }

  self.gascoughinprogress = 1;
  var_af26ed837ee66f07 = scripted_weapons::function_caecacdee1ff27f4(#"gas_cough_light");
  var_4e22443d07a9c648 = scripted_weapons::function_caecacdee1ff27f4(#"gas_cough_heavy");

  if(self hasweapon(var_af26ed837ee66f07)) {
    inventory_utility::_takeweapon(var_af26ed837ee66f07);
  }

  if(self hasweapon(var_4e22443d07a9c648)) {
    inventory_utility::_takeweapon(var_4e22443d07a9c648);
  }

  weaponobj = isheavy ? var_4e22443d07a9c648 : var_af26ed837ee66f07;
  duration = isheavy ? 3.33 : 1.833;
  val::set("gas_grenade", "supers", 0);
  bundle = level.equipment.table["equip_gas_grenade"].bundle;

  if(bundle.var_9408e40664fbbb65 ?? 1) {
    self giveandfireoffhand(weaponobj);
  }

  childthread gas_monitorcoughweaponfired(weaponobj);
  childthread gas_monitorcoughweapontaken(weaponobj);
  childthread gas_monitorcoughduration(duration);
  utility::waittill_any("gas_coughWeaponFired", "gas_coughWeaponTaken", "gas_coughDuration");
  val::reset("gas_grenade", "supers");

  if(self hasweapon(weaponobj)) {
    inventory_utility::_takeweapon(weaponobj);
  }

  self.gascoughinprogress = undefined;
}

function gas_removecough(fromdeath) {
  self notify(#"hash_bb760103ee0ee43f");
  self notify(#"gas_begin_coughing");
  self.gascoughinprogress = undefined;

  if(!fromdeath) {
    if(isDefined(self.gastakenweaponobj)) {
      gas_restoreheldoffhand();
    }
  }
}

function gas_clearcough(fromdeath) {
  self notify(#"hash_bb760103ee0ee43f");
  self notify(#"gas_begin_coughing");
  self.gascoughinprogress = undefined;

  if(!fromdeath) {
    var_6b728440205d689a = getdvarint(@ "hash_827901421ad0679", 1) == 1;
    var_af26ed837ee66f07 = scripted_weapons::function_caecacdee1ff27f4(#"gas_cough_light");
    var_4e22443d07a9c648 = scripted_weapons::function_caecacdee1ff27f4(#"gas_cough_heavy");

    if(var_6b728440205d689a) {
      if(self hasweapon(var_af26ed837ee66f07)) {
        inventory_utility::_takeweapon(var_af26ed837ee66f07);
      }

      if(self hasweapon(var_4e22443d07a9c648)) {
        inventory_utility::_takeweapon(var_4e22443d07a9c648);
      }

      if(isDefined(self.gastakenweaponobj)) {
        gas_restoreheldoffhand();
      }

      return;
    }

    self stopgestureviewmodel("iw9_ges_gas_cough");
    self stopgestureviewmodel("iw9_ges_gas_cough_long");
  }
}

function function_a44651426befb4e2(triggerowner) {
  self endon(#"gas_exited");
  self endon(#"death_or_disconnect");
  var_d11a327929f8b79 = getdvarfloat(@ "hash_2ef09b292af0ff6d", 1);
  var_52d22ca9520a034b = getdvarfloat(@ "hash_e0de3305bf9cea1b", 1.5);

  while(true) {
    childthread gas_applycough(triggerowner, 0);
    wait randomfloatrange(var_d11a327929f8b79, var_52d22ca9520a034b);
  }
}

function gas_monitorcoughweaponfired(var_2d0bf388453117d1) {
  self endon(#"gas_coughWeaponTaken");
  self endon(#"gas_coughDuration");

  while(true) {
    self waittill(#"offhand_fired", weaponobj);

    if(issameweapon(weaponobj, var_2d0bf388453117d1)) {
      break;
    }
  }

  self notify(#"gas_coughWeaponFired");
}

function gas_monitorcoughweapontaken(var_2d0bf388453117d1) {
  self endon(#"gas_coughWeaponFired");
  self endon(#"gas_coughDuration");

  while(self hasweapon(var_2d0bf388453117d1)) {
    waitframe();
  }

  self notify(#"gas_coughWeaponTaken");
}

function gas_monitorcoughduration(coughduration) {
  self endon(#"gas_coughWeaponTaken");
  self endon(#"gas_coughWeaponFired");
  wait coughduration;
  self notify(#"gas_coughDuration");
}

function gas_takeheldoffhand() {
  if(isDefined(self.gastakenweaponobj)) {
    gas_restoreheldoffhand();
  }

  self endon(#"gas_restoreheldoffhand");
  self.gastakenweaponobj = self getheldoffhand();
  equipmentref = equipment_mp::getequipmentreffromweapon(self.gastakenweaponobj);

  if(isDefined(equipmentref) && equipment_mp::hasequipment(equipmentref)) {
    self.gastakenweaponammo = equipment_mp::getequipmentammo(equipmentref);
    inventory_utility::_takeweapon(self.gastakenweaponobj);
    wait 0.05;
    thread gas_restoreheldoffhand();
  }

  superref = supers_mp::getsuperrefforsuperoffhand(self.gastakenweaponobj);

  if(isDefined(superref)) {
    currentsuperref = supers_mp::getcurrentsuperref();

    if(currentsuperref == superref) {
      self.gastakenweaponammo = self getammocount(self.gastakenweaponobj);
      inventory_utility::_takeweapon(self.gastakenweaponobj);
      wait 0.05;
      thread gas_restoreheldoffhand();
    }
  }

  isgesture = weapon::isgesture(self.gastakenweaponobj);

  if(isgesture) {
    inventory_utility::_takeweapon(self.gastakenweaponobj);
    wait 0.05;
    thread gas_restoreheldoffhand();
  }

  self.gastakenweaponammo = self getammocount(self.gastakenweaponobj);
  inventory_utility::_takeweapon(self.gastakenweaponobj);
  wait 0.05;
  thread gas_restoreheldoffhand();
}

function gas_restoreheldoffhand() {
  self notify(#"gas_restoreheldoffhand");
  superref = supers_mp::getsuperrefforsuperoffhand(self.gastakenweaponobj);

  if(isDefined(superref)) {
    currentsuperref = supers_mp::getcurrentsuperref();

    if(currentsuperref == superref) {
      inventory_utility::_giveweapon(self.gastakenweaponobj);
      self assignweaponoffhandspecial(self.gastakenweaponobj);
      self setweaponammoclip(self.gastakenweaponobj, self.gastakenweaponammo);
      self.gastakenweaponobj = undefined;
      self.gastakenweaponammo = undefined;
    }

    return;
  }

  equipmentref = equipment_mp::getequipmentreffromweapon(self.gastakenweaponobj);

  if(isDefined(equipmentref) && equipment_mp::hasequipment(equipmentref)) {
    if(equipment_mp::hasequipment(equipmentref)) {
      inventory_utility::_giveweapon(self.gastakenweaponobj);
      slot = equipment_mp::findequipmentslot(equipmentref);
      assert(slot == "<dev string:xda>" || slot == "<dev string:xe2>", "<dev string:xec>" + equipmentref + "<dev string:x111>");

      if(slot == "primary") {
        self assignweaponoffhandprimary(self.gastakenweaponobj);
      } else if(slot == "secondary") {
        self assignweaponoffhandsecondary(self.gastakenweaponobj);
      }

      equipment_mp::setequipmentammo(equipmentref, self.gastakenweaponammo);
      self.gastakenweaponobj = undefined;
      self.gastakenweaponammo = undefined;
    }

    return;
  }

  isgesture = weapon::isgesture(self.gastakenweaponobj);

  if(isgesture) {
    if(self.gestureweapon == self.gastakenweaponobj.basename) {
      inventory_utility::_giveweapon(self.gastakenweaponobj);
      self.gastakenweaponobj = undefined;
    }

    return;
  }

  var_b9d1c21ecd1b752 = supers_mp::function_328cd660d9471655(self.gastakenweaponobj);

  if(var_b9d1c21ecd1b752) {
    self.gastakenweaponobj = undefined;
    return;
  }

  inventory_utility::_giveweapon(self.gastakenweaponobj);
  self setweaponammoclip(self.gastakenweaponobj, self.gastakenweaponammo);
  self.gastakenweaponobj = undefined;
  self.gastakenweaponammo = undefined;
}

function gas_applyspeedredux() {
  self endon(#"death_or_disconnect");
  self notify(#"hash_defec5afdedf5c89");
  self endon(#"hash_defec5afdedf5c89");
  bundle = level.equipment.table["equip_gas_grenade"].bundle;

  if(isDefined(self.gasspeedmod)) {
    if(self.gasspeedmod < (bundle.var_b7ea3e7f8f896913 ?? -0.15)) {
      if(isDefined(self.perks["specialty_gas_grenade_resist"])) {
        if(isDefined(self.perks["specialty_veteran"])) {
          namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_veteran");
        } else {
          namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_tac_resist");
        }

        self.gasspeedmod = bundle.var_b7ea3e7f8f896913 ?? -0.15;
        common::function_a0f5c85d465c5f0a("gasSpeedMod", self.gasspeedmod);
        common::function_11a0a06c67c80f4d("gasSpeedMod", 2);
        weapons::updatemovespeedscale();
        return;
      }

      if(isDefined(self.gastriggerstouching)) {
        foreach(trigger in self.gastriggerstouching) {
          if(isDefined(trigger) && trigger.owner == self) {
            if(getdvarint(@ "hash_6c7fd12a611ca1e8", 0) == 1) {
              self.gasspeedmod = 0;
              common::function_a0f5c85d465c5f0a("<dev string:x12c>", self.gasspeedmod);
              common::function_11a0a06c67c80f4d("<dev string:x12c>", 2);
              break;
            }

            self.gasspeedmod = bundle.var_b7ea3e7f8f896913 ?? -0.15;
            common::function_a0f5c85d465c5f0a("gasSpeedMod", self.gasspeedmod);
            common::function_11a0a06c67c80f4d("gasSpeedMod", 2);
            weapons::updatemovespeedscale();
            return;
          }
        }
      }
    }
  } else {
    self.gasspeedmod = 0;

    if(!common::function_8ff835bf23198a0("gasSpeedMod")) {
      common::function_ac4bf3256b2545e3("gasSpeedMod", self.gasspeedmod);
      common::function_11a0a06c67c80f4d("gasSpeedMod", 2);
    }
  }

  var_eff79089a25249fe = bundle.var_2636db1918a68a6c ?? -0.35;

  if(isDefined(self.perks["specialty_gas_grenade_resist"])) {
    var_eff79089a25249fe = bundle.var_b7ea3e7f8f896913 ?? -0.15;
  } else if(isDefined(self.gastriggerstouching)) {
    foreach(trigger in self.gastriggerstouching) {
      if(isDefined(trigger) && trigger.owner == self) {
        if(getdvarint(@ "hash_6c7fd12a611ca1e8", 0) == 1) {
          break;
        }

        var_eff79089a25249fe = bundle.var_b7ea3e7f8f896913 ?? -0.15;
      }
    }
  }

  gas_modifyspeed(var_eff79089a25249fe);
  self.gasspeedmod = var_eff79089a25249fe;
  weapons::updatemovespeedscale();
}

function gas_removespeedredux() {
  self endon(#"death_or_disconnect");
  self notify(#"hash_defec5afdedf5c89");
  self endon(#"hash_defec5afdedf5c89");

  if(!isDefined(self.gasspeedmod)) {
    return;
  }

  gas_modifyspeed(0);
  self.gasspeedmod = undefined;

  if(common::function_8ff835bf23198a0("gasSpeedMod")) {
    common::function_d85a92c557ea5a52("gasSpeedMod");
  }

  weapons::updatemovespeedscale();
}

function gas_modifyspeed(var_eff79089a25249fe) {
  timeelapsed = 0;

  while(timeelapsed <= 0.65) {
    timeelapsed += 0.05;
    self.gasspeedmod = math::lerp(self.gasspeedmod, var_eff79089a25249fe, min(1, timeelapsed / 0.65));
    common::function_a0f5c85d465c5f0a("gasSpeedMod", self.gasspeedmod);
    common::function_11a0a06c67c80f4d("gasSpeedMod", 2);
    weapons::updatemovespeedscale();
    wait 0.05;
  }
}

function gas_clearspeedredux(fromdeath) {
  self notify(#"hash_defec5afdedf5c89");

  if(!isDefined(self)) {
    return;
  }

  self.gasspeedmod = undefined;

  if(common::function_8ff835bf23198a0("gasSpeedMod")) {
    common::function_d85a92c557ea5a52("gasSpeedMod");
  }

  if(!fromdeath) {
    weapons::updatemovespeedscale();
  }
}

function gas_applyblur(var_5186742118aeb984) {
  self endon(#"death_or_disconnect");
  self notify(#"gas_modify_blur");
  self endon(#"gas_modify_blur");

  if(isDefined(self.perks["specialty_hallucination_immunity"])) {
    return;
  }

  bundle = var_5186742118aeb984 ?? level.equipment.table["equip_gas_grenade"].bundle;
  shockassetname = bundle.var_b45d254cca07a4d3 ?? % "gas_grenade_heavy_mp";

  if(bundle.gasgrenadepbgpostfxbundle) {
    [[level.sharedfuncs[#"fullscreenfx"][#"hash_382df7654f0561bd"]]]({
      #postfxbundlename: bundle.gasgrenadepbgpostfxbundle
    }, 1, 1);
  }

  if(isDefined(self.perks["specialty_gas_grenade_resist"])) {
    shockassetname = bundle.gas_grenade_light_shock ?? % "gas_grenade_light_mp";
  } else if(isDefined(self.gastriggerstouching)) {
    foreach(trigger in self.gastriggerstouching) {
      if(isDefined(trigger) && trigger.owner == self) {
        if(getdvarint(@ "hash_6c7fd12a611ca1e8", 0) == 1) {
          break;
        }

        shockassetname = bundle.gas_grenade_light_shock ?? % "gas_grenade_light_mp";
      }
    }
  }

  var_e5e3812591216de2 = getdvarint(@ "hash_e72c615f3e82fac8", 1) == 1;

  if(trigger.weapon == "bunker_buster_proj_jup_mp") {
    shockassetname = % "gas_kls_bunker_buster_mp";
  }

  if(var_e5e3812591216de2) {
    if(bundle.var_1aadfb29005ffaa4) {
      self.var_955518e3fd692fbd = 1;

      if(!isDefined(self.var_221bcd7e6f8830f8)) {
        self.var_221bcd7e6f8830f8 = {};
      }

      self.var_221bcd7e6f8830f8.weapon = trigger.weapon_object;

      foreach(trigger in self.gastriggerstouching) {
        self.var_221bcd7e6f8830f8.attackers[trigger.owner.entnum ?? utility::get_entity_number(trigger.owner)] = trigger.owner;
      }

      var_32dbca3143d9c4a5 = level.sharedfuncs[#"gas_hallucination"][#"hash_fafb93cf2eff0b4b"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        self[[var_32dbca3143d9c4a5]](level.equipment.table["equip_gas_grenade"].bundle);
      }
    }

    function_dcb13d23fa969d90();

    while(true) {
      shellshock_utility_cpmp::_shellshock(shockassetname, #"gas", 0.75, 0);
      wait 0.3;
    }
  }
}

function function_f45f8371a30fea6b(attacker) {
  self endon(#"death_or_disconnect");
  self notify(#"gas_modify_blur");
  self endon(#"gas_modify_blur");

  while(self.var_955518e3fd692fbd) {
    gas_trap::function_ecdaac79558cbea0(attacker);
  }
}

function gas_removeblur(var_ac255db0656a7936) {
  bundle = level.equipment.table["equip_gas_grenade"].bundle;

  if(bundle.gasgrenadepbgpostfxbundle) {
    [[level.sharedfuncs[#"fullscreenfx"][#"hash_494b07757cd511a5"]]]({
      #postfxbundlename: bundle.gasgrenadepbgpostfxbundle
    });
  }

  if(bundle.var_1aadfb29005ffaa4) {
    if(!isDefined(self.perks["specialty_hallucination_immunity"])) {
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"gas_hallucination"][#"hash_f00f78b8f103a397"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        self[[var_32dbca3143d9c4a5]](level.equipment.table["equip_gas_grenade"].bundle);
      }

      if(!self.var_193dad851d6389a4) {
        function_dcb13d23fa969d90();
      }
    }

    self.var_955518e3fd692fbd = undefined;

    if(isDefined(self.var_221bcd7e6f8830f8)) {
      self.var_221bcd7e6f8830f8.attackers[var_ac255db0656a7936] = undefined;
    }
  }

  self notify(#"gas_modify_blur");
}

function gas_clearblur(fromdeath) {
  bundle = level.equipment.table["equip_gas_grenade"].bundle;

  if(bundle.gasgrenadepbgpostfxbundle) {
    [[level.sharedfuncs[#"fullscreenfx"][#"hash_494b07757cd511a5"]]]({
      #postfxbundlename: bundle.gasgrenadepbgpostfxbundle
    });
  }

  if(bundle.var_1aadfb29005ffaa4) {
    if(!isDefined(self.perks["specialty_hallucination_immunity"])) {
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"gas_hallucination"][#"hash_f00f78b8f103a397"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        self[[var_32dbca3143d9c4a5]](level.equipment.table["equip_gas_grenade"].bundle);
      }
    }

    self.var_955518e3fd692fbd = undefined;

    if(isDefined(self.var_221bcd7e6f8830f8)) {
      self.var_221bcd7e6f8830f8 = undefined;
    }
  }

  self notify(#"gas_modify_blur");

  if(!fromdeath) {
    shellshock_utility_cpmp::_stopshellshock();
  }
}

function gas_shouldtakeheldoffhand() {
  switch (self getheldoffhand().basename) {
    case #"hash_3102ab88c5c102fc":
      return false;
    default:
      return true;
  }

  return false;
}

function gas_coughisblocked() {
  if(!val::get("cough_gesture")) {
    return true;
  }

  if(!val::get("offhand_weapons")) {
    return true;
  }

  if(!isnullweapon(self getheldoffhand()) && !gas_shouldtakeheldoffhand()) {
    return true;
  }

  if(player::isinlaststand(self)) {
    return true;
  }

  if(self isreloading()) {
    return true;
  }

  return false;
}

function gas_isintrigger() {
  if(!isDefined(self.gastriggerstouching)) {
    return false;
  }

  if(self.gastriggerstouching.size == 0) {
    return false;
  }

  return true;
}

function gas_updateplayereffects() {
  if(killstreak::isjuggernaut() && !game_utility_mp::isjuggermoshgamemode()) {
    gas_clear();
    return;
  }

  if(gas_isintrigger()) {
    bundle = equipment_mp::function_c90a9aa89b223dd7("equip_gas_grenade");

    if(bundle.var_9a68372899d8bbbd ?? 1) {
      thread gas_applyspeedredux();
    }

    thread gas_applyblur();
  }
}

function gas_getblurinterruptdelayms(duration) {
  return 300;
}

function function_7a528b347ace56de() {
  bundle = level.equipment.table["equip_gas_grenade"].bundle;

  if(!isDefined(bundle)) {
    return false;
  }

  if(!bundle.var_3d5968300b24ade3) {
    return false;
  }

  if(function_4042d2fbe6237835(#"hash_d89414a5aef24585")) {
    return false;
  }

  if(!getdvarint(@ "hash_f3446fadfb80717a", 0)) {
    return false;
  }

  return true;
}

function function_58dce3a196ac4d8b(bundledata, aicategory) {
  foreach(var_4c856b353a96c05c in bundledata.var_1da235cea8c28166) {
    if(var_4c856b353a96c05c.category == aicategory) {
      return true;
    }
  }

  return false;
}

function function_aad3f9ba4ac6be30(var_39bc414888da0b04) {
  assert(isagent(self));
  var_4607be400b4c2316 = self gettagorigin("j_spine4", 1) ?? self.origin;
  var_3f84922f3337d757 = (var_39bc414888da0b04.var_ba0e4b835e09578 ?? var_39bc414888da0b04.origin) + (0, 0, 30);
  contents = trace::create_solid_ai_contents(1);

  if(getdvarint(@ "hash_bb1e132abbbedb60", 0)) {
    sphere(var_3f84922f3337d757, 6, (0, 1, 0), 0, int(var_39bc414888da0b04.duration / level.framedurationseconds));
  }

  return trace::ray_trace_passed(var_3f84922f3337d757, var_4607be400b4c2316, undefined, contents);
}

function function_1505269c0f0de5aa(trigger) {
  victim = self;
  attacker = trigger.owner;
  victim endon(#"death_or_disconnect");
  victim endon(#"hash_da63487f41fc6510");
  victim endon(#"hash_c6d7d19ba26910a7");
  victim notify(#"hash_3a7c894c0e673662");
  victim endon(#"hash_3a7c894c0e673662");
  victim thread function_5dd789acb83d824e(trigger);
  var_989a843c172bfd6d = isDefined(victim.perks["specialty_gas_grenade_resist"]);
  var_2c01a3fbe95f29c8 = isDefined(victim.perks["specialty_outlander"]);
  var_a8698ce9146799c0 = victim == attacker;
  bundle = level.equipment.table["equip_gas_grenade"].bundle;
  damagetick = bundle.gas_grenade_damage_heavy ?? 10;

  if(var_989a843c172bfd6d || var_2c01a3fbe95f29c8 || var_a8698ce9146799c0) {
    damagetick = bundle.gas_grenade_damage_light ?? 8;
  }

  damagetick = int(max(1, damagetick));

  while(isDefined(trigger)) {
    if(victim getinairpocket() || gasmask::function_a062bf98847b605a(victim)) {
      wait 1;
      continue;
    }

    victim dodamage(damagetick, trigger.origin, trigger.owner, trigger, "MOD_TRIGGER_HURT", "danger_circle_br", "none");
    victim armor::damagearmor(damagetick);

    if(var_989a843c172bfd6d && isDefined(self.perks["specialty_veteran"])) {
      namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_veteran");
    }

    wait 1;
  }
}

function function_5dd789acb83d824e(trigger) {
  victim = self;
  level endon(#"game_ended");
  victim endon(#"death_or_disconnect");
  victim notify(#"hash_66e176a4c1859655");
  victim endon(#"hash_66e176a4c1859655");
  victim utility::waittill_notify_or_timeout("gas_exited", trigger.duration);
  victim notify(#"hash_da63487f41fc6510");
}

function private function_bb45e2a0e2a4bf43(params) {
  var_f20c72ca635e6a48 = 0;

  if(isPlayer(params.eattacker.var_fb2e0070ae6f04e4) && val::get("allow_give_point") && isDefined(self.kiastring)) {
    var_8930b281aa93a31b = hashcat(self.kiastring, "_gas_grenade");
    player = params.eattacker.var_fb2e0070ae6f04e4;
    victim = self;
    player thread utility::callsharedfunc(#"player", #"doscoreevent", var_8930b281aa93a31b, undefined, undefined, undefined, victim);
    var_f20c72ca635e6a48 = 1;
    var_344665762f5ab202 = params.eattacker.var_344665762f5ab202;
  }

  if(isPlayer(self.var_fb2e0070ae6f04e4) || var_f20c72ca635e6a48) {
    if(!isDefined(var_344665762f5ab202)) {
      var_344665762f5ab202 = self.var_344665762f5ab202;
    }

    if(!isDefined(player)) {
      player = self.var_fb2e0070ae6f04e4;
    }

    if(isPlayer(player) && var_344665762f5ab202) {
      if(!isDefined(player.var_7a14a582c0d46f63[var_344665762f5ab202])) {
        player.var_7a14a582c0d46f63[var_344665762f5ab202] = 0;
      }

      player.var_7a14a582c0d46f63[var_344665762f5ab202]++;

      if(player.var_7a14a582c0d46f63[var_344665762f5ab202] == 10) {
        player namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_chokedup");
      }

      player thread function_51a6f589b5eb597d(var_344665762f5ab202, 30);
    }
  }
}

function private function_51a6f589b5eb597d(index, duration) {
  self notify(#"hash_9c6bd7836acc0785");
  self endon(#"hash_9c6bd7836acc0785");
  self endon(#"disconnect");
  self notify("gas_kills_tracking" + index);
  self endon("gas_kills_tracking" + index);
  wait duration;

  if(isPlayer(self)) {
    self.var_7a14a582c0d46f63[index] = undefined;
  }
}

function function_30a5ccb26ebe5c64(trigger) {
  if(self function_5c766d1d0140b86("ui_br_player_is_in_gas_from_grenade")) {
    self setclientomnvar("ui_br_player_is_in_gas_from_grenade", self.gastriggerstouching && self.gastriggerstouching.size > 0);
  }

  if(!trigger.var_36e2083970c45fd4[self.entnum ?? utility::get_entity_number(self)] && self.team != trigger.owner.team) {
    trigger.var_36e2083970c45fd4[self.entnum] = 1;
    trigger.owner namespace_5f4bb62dbf67ff87::doonactionscoreevent(0, "gasGrenadeHit", 0);
  }

  entnum = trigger getentitynumber();

  if(trigger.weaponobj) {
    telemetry_mp::function_594cbdc6a4d8098a(self, trigger.owner, trigger.weaponobj, entnum);
  }
}

function function_c05e808ce6343d0e(trigger) {
  if(self function_5c766d1d0140b86("ui_br_player_is_in_gas_from_grenade")) {
    self setclientomnvar("ui_br_player_is_in_gas_from_grenade", self.gastriggerstouching && self.gastriggerstouching.size > 0);
  }

  entnum = trigger getentitynumber();

  if(trigger.weaponobj) {
    telemetry_mp::function_edb43d25c7bd56c6(self, trigger.weaponobj, entnum);
  }
}

function function_521f3138a5a67658(trigger) {
  if(trigger.owner && trigger.eventid) {
    thread utility::callsharedfunc(#"analytics", #"hash_e348d92f8fdade0c", {
      #position: trigger.origin, #attacker: trigger.owner, #eventid: trigger.eventid
    });
  }
}

function function_2eeef3a721b936d7(player) {
  player thread points::doscoreevent(#"gas_finished");
}

function function_ca1a5849471f6394(player) {
  if(player == self.lastkilledby) {
    player thread points::doscoreevent(#"gas_finished");

    if(!isDefined(player.var_5d7ed9f2a7fdd8cb)) {
      player.var_5d7ed9f2a7fdd8cb = self;
    }

    if(player.var_5d7ed9f2a7fdd8cb != self) {
      player thread points::doscoreevent(#"gas_trap_double");
      player.var_5d7ed9f2a7fdd8cb = undefined;
    }

    return;
  }

  player thread points::doscoreevent(#"gas_assist");
}