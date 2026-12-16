/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\laststand.gsc
**************************************/

#using script_124cc8e9fbd972b9;
#using script_14d76aa023628152;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using scripts\mp\swim_cp_mp.gsc;
#using script_2b51dca51198db31;
#using script_2bf5529af94c9a0;
#using script_353e34c229ca1589;
#using script_376710f138a3aae7;
#using script_3c73e783818a9a01;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_4f69ac46e7de953a;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using script_5ad24b30e5045cbe;
#using script_6276e85e5a96fa38;
#using script_629fd7d4479d556d;
#using script_6549c4611bbb9960;
#using scripts\mp\quickprompt.gsc;
#using script_762e73cd6088bff;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using scripts\mp\health_chunks.gsc;
#using script_c81008889f9230;
#using script_d661692006989e6;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_collision;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\ai_behavior;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\bots\bots_util;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\codcasterclientmatchdata;
#using scripts\mp\damage;
#using scripts\mp\entityheadicons;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\playerhealth;
#using scripts\mp\playerlogic;
#using scripts\mp\rank;
#using scripts\mp\supers;
#using scripts\mp\teamrevive;
#using scripts\mp\weapons;

#namespace laststand;

function init() {
  initvalues();
  setdvarifuninitialized(@ "hash_ddbf6f11fc2231f2", 3);
  setdvarifuninitialized(@ "hash_6cc46c78f1221930", 100);

  setdevdvarifuninitialized(@ "hash_f1bef8e461ed63f", 0);
  level thread function_890862c8bafd8718();

  level.interrogationcount = 0;

  if(!isDefined(level.removeselfrevivetoken)) {
    level.removeselfrevivetoken = &function_7a1a4fa42d3ac8e3;
  }

  if(level.gamemodebundle.var_3313c68489eb451b) {
    level.var_894cf9c132c87505 = 1;
  }
}

function private initvalues() {
  level.laststandreviveents = [];
  laststandallows = ["usability", "weapon_switch", "supers", "gesture", "killstreaks", "offhand_primary_weapons", "offhand_secondary_weapons", "melee"];
  var_e9159ea5e462b94c = [];
  var_e8f6e6b36d9bc2c5 = ["allow_movement", "usability", "reload", "fire", "offhand_weapons", "offhand_primary_weapons", "offhand_secondary_weapons", "killstreaks", "supers", "gesture", "allow_jump", "sprint", "melee"];
  var_b36c2ecefe20b782 = ["allow_movement"];
  var_d6520d0773789096 = [];
  level.laststandhealth = int(getmatchrulesdata("commonOption", "lastStandHealth"));
  level.laststandrevivehealth = int(getmatchrulesdata("commonOption", "lastStandReviveHealth"));
  level.laststandinvulntime = getmatchrulesdata("commonOption", "lastStandInvulnTime");
  level.laststandrevivetimer = getmatchrulesdata("commonOption", "lastStandReviveTimer");
  level.lastStandTourniquetReviveTimer = getmatchrulesdata("commonOption", "lastStandTourniquetReviveTimer");
  level.laststandtimer = getmatchrulesdata("commonOption", "lastStandTimer");
  level.laststandsuicidetimer = getmatchrulesdata("commonOption", "lastStandSuicideTimer");
  level.laststandoutlineenabled = getmatchrulesdata("commonOption", "lastStandOutlineEnabled");
  level.laststandselfreviveanim = getmatchrulesdata("commonOption", "lastStandSelfReviveAnim");
  level.var_9c52ff443b88448b = getmatchrulesdata("commonOption", "aiDisperseWhenPlayerDowned");
  level.lastStandDamageTakenScalar = getmatchrulesdata("commonOption", "lastStandDamageTakenScalar");

  level.laststandrevivetimer = getdvarfloat(@ "hash_6dccd7aa96ecca06", level.laststandrevivetimer);

  if(level.gametypebundle.var_f7284509ebf06d6) {
    level.gametypebundle.var_f7284509ebf06d6 = makeweapon(level.gametypebundle.var_f7284509ebf06d6);
  }

  if(level.gametypebundle.var_2c44e241e79c2ae5) {
    level.gametypebundle.var_2c44e241e79c2ae5 = makeweapon(level.gametypebundle.var_2c44e241e79c2ae5);
  }

  if(level.gametypebundle.var_2fd140faf0ba7b8f) {
    level.gametypebundle.var_2fd140faf0ba7b8f = makeweapon(level.gametypebundle.var_2fd140faf0ba7b8f);
  }

  if(bots_util::function_deef484b5b3a3977()) {
    level.var_6a8e88d5a8429194.var_ccafe692270ab7cd = int(level.laststandrevivetimer * 1000);
  }

  if(level.var_9c52ff443b88448b) {
    level.var_d5f7e5f1356e78e4 = getmatchrulesdata("commonOption", "aiDisperseInitialRange");
    level.var_b23f2dff710a71ce = getmatchrulesdata("commonOption", "aiDisperseRange");
    level.var_85106271d80e943c = getmatchrulesdata("commonOption", "aiDisperseTimeout");
  }

  if(isDefined(level.gametypebundle)) {
    level.laststandrevivedecayscale = level.gametypebundle.laststandrevivedecayscale;
    level.laststandweapon = level.gametypebundle.laststandweapon;
    level.var_e81084285fb4b6c9 = level.gametypebundle.var_e81084285fb4b6c9;
    level.var_28e3415171f7169b = level.gametypebundle.var_28e3415171f7169b;
    level.var_7b86745abab35c1b = level.gametypebundle.var_fe359ff30f671d52;
    level.var_5f302c2ba0dcf24f = level.gametypebundle.var_5f302c2ba0dcf24f;
    level.var_60f16545279443d6 = level.gametypebundle.var_60f16545279443d6;

    if(isDefined(level.gametypebundle.laststandallows) && level.gametypebundle.laststandallows.size > 0) {
      laststandallows = [];

      foreach(allow in level.gametypebundle.laststandallows) {
        laststandallows[laststandallows.size] = allow.value;
      }
    }

    if(level.gametypebundle.var_e9159ea5e462b94c && level.gametypebundle.var_e9159ea5e462b94c.size > 0) {
      var_e9159ea5e462b94c = [];

      foreach(allow in level.gametypebundle.var_e9159ea5e462b94c) {
        var_e9159ea5e462b94c[var_e9159ea5e462b94c.size] = allow.value;
      }
    }

    if(isDefined(level.gametypebundle.var_e8f6e6b36d9bc2c5) && level.gametypebundle.var_e8f6e6b36d9bc2c5.size > 0) {
      var_e8f6e6b36d9bc2c5 = [];

      foreach(allow in level.gametypebundle.var_e8f6e6b36d9bc2c5) {
        var_e8f6e6b36d9bc2c5[var_e8f6e6b36d9bc2c5.size] = allow.value;
      }
    }

    if(isDefined(level.gametypebundle.var_b36c2ecefe20b782) && level.gametypebundle.var_b36c2ecefe20b782.size > 0) {
      var_b36c2ecefe20b782 = [];

      foreach(allow in level.gametypebundle.var_b36c2ecefe20b782) {
        var_b36c2ecefe20b782[var_b36c2ecefe20b782.size] = allow.value;
      }
    }

    if(isDefined(level.gametypebundle.var_d6520d0773789096) && level.gametypebundle.var_d6520d0773789096.size > 0) {
      var_d6520d0773789096 = [];

      foreach(allow in level.gametypebundle.var_d6520d0773789096) {
        var_d6520d0773789096[var_d6520d0773789096.size] = allow.value;
      }
    }
  }

  if(isDefined(level.gamemodebundle)) {
    level.var_4815c4eaafd6d12c = level.gamemodebundle.var_4815c4eaafd6d12c;
  }

  if(!isDefined(level.laststandrevivedecayscale)) {
    level.laststandrevivedecayscale = 0.5;
  }

  if(!isDefined(level.var_28e3415171f7169b)) {
    level.var_28e3415171f7169b = 0;
  }

  if(!isDefined(level.var_7b86745abab35c1b)) {
    level.var_7b86745abab35c1b = 0.5;
  }

  if(!isDefined(level.var_4815c4eaafd6d12c)) {
    level.var_4815c4eaafd6d12c = 1.7;
  }

  if(!isDefined(level.var_60f16545279443d6)) {
    level.var_60f16545279443d6 = 0;
  }

  if(!isDefined(level.var_55e4db63d87c12c1)) {
    level.var_55e4db63d87c12c1 = 0;
  }

  if(!isDefined(level.var_92b9a0cbf749d8c6)) {
    level.var_92b9a0cbf749d8c6 = 200;
  }

  if(!isDefined(level.var_3c7a3634fcc7331b)) {
    level.var_3c7a3634fcc7331b = 128;
  }

  if(!isDefined(level.var_8a6748b072b9c6c4)) {
    level.var_8a6748b072b9c6c4 = 1;
  }

  level.var_99884af80074e803 = level.gametypebundle.var_99884af80074e803 ?? "teammate_revive_stim_mp";

  if(!getdvarint(@ "hash_794a59acd7c0c68f", 1)) {
    level.laststandhealth = int(min(level.laststandhealth, getmatchrulesdata("commonOption", "maxHealth")));
    level.laststandrevivehealth = int(min(level.laststandrevivehealth, getmatchrulesdata("commonOption", "maxHealth")));
  }

  val::group_register("laststand", laststandallows);
  val::group_register("laststand_disallows", var_e9159ea5e462b94c);
  val::group_register("laststand_revive", var_e8f6e6b36d9bc2c5);
  val::group_register("laststand_being_revived", var_b36c2ecefe20b782);
  val::group_register("laststand_being_revived_disallows", var_d6520d0773789096);
  level.var_3e5605730504d2c = "laststand_revive";
  level thread laststandmonitor();
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_5de0d51d6bf7fcc7", &function_c14202a5cdad535f);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"revive_player", &function_c778039ea5bbf0e0);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_a0117a7eb00ead75", &function_1c3b24c5be40760f);

  if(level.gametypebundle.var_beecd443c84bb043) {
    scriptable::scriptable_addusedcallbackbypart("laststand", &function_a3617bdebbe3ea9f);
    level.var_34882926662de79c = level.gametypebundle.var_34882926662de79c && getdvarint(@ "hash_401608892a93634e", 1) == 1;

    if(level.var_34882926662de79c) {
      scriptable::scriptable_addusedcallbackbypart("drag_enemy", &function_6aa666d855e5c1a9);
    }
  }

  if(level.gametypebundle.var_fc0ae8074178e65a) {
    callback::add(#"player_damaged", &onplayerdamaged);
  }

  callback::add(#"player_spawned", &function_3c0e58d5c6da29d7);

  level thread function_eb11297dab3c50b8();
  level thread function_cd6ad26967e91ea3();
  level thread function_28aaad601277e9e3();
  level thread function_21cdfa577756413b();
}

function private function_cdd86fac23561cba() {
  var_64b40884f17cdabc = getdvarint(@ "hash_9ff69b2a319da87b", 0);

  if(var_64b40884f17cdabc > 0) {
    return var_64b40884f17cdabc;
  }

  if(self.var_5629b291aa700093) {
    return (level.perkbundles["specialty_rally_point"].var_dea1e41890f371c5 ?? 3);
  }

  var_b0dba9ac1d04119f = self.var_57e1d1441440e957 ?? level.laststandtimer;

  if(isDefined(self.perks["specialty_longer_bleedout"]) && isDefined(self.var_18f4ebec6ae0c1db)) {
    var_b0dba9ac1d04119f *= self.var_18f4ebec6ae0c1db;
  }

  return var_b0dba9ac1d04119f;
}

function private function_28b3c8c74cdc4caa() {
  if(!isDefined(level.var_bb98e423798b037d)) {
    level.var_bb98e423798b037d = isDefined(level.gametypebundle) && level.gametypebundle.bleedoutinlaststand;
    level.var_bb98e423798b037d = getdvarint(@ "hash_1711fa4ed632433a", level.var_bb98e423798b037d);
  }

  return level.var_bb98e423798b037d;
}

function enter(params) {
  self endon(#"disconnect");
  self endon(#"last_stand_exit");
  self.var_cc09887c7db65ab5 = 0;
  self.inlaststand = 1;
  self.playergoingintols = undefined;
  self.hasshownlaststandicon = 0;
  self.laststandstarttime = gettime();
  self.var_2acdae9aaa7c06db = {
    #attackerorigin: params.attacker.origin, #victimorigin: self.origin
  };
  function_c26a7c4bf9ba9d98(self, "Enter");
  self notify(#"last_stand_enter");
  self setclientomnvar("ui_is_laststand", 1);
  self setclientomnvar("ui_perk_fast_reviver_25", 0);

  if(self isonladder()) {
    self clearladderstate();
  }

  if(self ishanging()) {
    self clearhanging();
  }

  if(!level.var_27d1beb8576f49c4) {
    level thread battlechatter_mp::trysaylocalsound(self, #"bc_status_player_last_stand", 0.25, undefined, undefined, undefined, undefined, 1);
  }

  if(utility::issharedfuncdefined(#"hash_a4d82011a2a333b3", #"hash_9a7b477b93d1a6ad")) {
    var_a9c57737c2b9710d = self[[utility::getsharedfunc(#"hash_a4d82011a2a333b3", #"hash_9a7b477b93d1a6ad")]]();
    self.var_5f87feddcabb8ed = var_a9c57737c2b9710d && !self.hasselfrevivetoken;
  }

  if(isDefined(self.perks["specialty_survivor"])) {
    self.var_300ce019f5fb0cb0 = 1;
  }

  if(isDefined(self.perks["specialty_ping_attacker_on_laststand"]) && self.var_2acdae9aaa7c06db.attackerorigin) {
    var_6675b0888e2dbc2 = function_1bf3a084cfe14025(4);
    pingindex = calloutmarkerping::function_a3f0d6526c09f579(var_6675b0888e2dbc2, self.var_2acdae9aaa7c06db.attackerorigin + (0, 0, 50));
    thread calloutmarkerping::predicted_timeout(pingindex);
  }

  healthvalue = level.laststandhealth;

  if(isDefined(self.laststandhealth)) {
    healthvalue = self.laststandhealth;
  }

  if(isDefined(self.var_e6220c70b7e9204e)) {
    if(getdvarint(@ "hash_794a59acd7c0c68f", 1) && !isDefined(self.defaultmaxhealth) && self.var_e6220c70b7e9204e < self.maxhealth) {
      self.defaultmaxhealth = self.maxhealth;
    }

    self.maxhealth = self.var_e6220c70b7e9204e;
  }

  thread function_7612381720074a92();
  thread last_stand_sfx();
  var_5489eeafe1e4a59f = player::function_73fe5f51164eb3ca(self);

  if(var_5489eeafe1e4a59f) {
    healthvalue = level.laststand_syringe_params.laststandhealth;
  }

  if(self.var_c9d64d44c487df08) {
    healthvalue += self.var_c9d64d44c487df08;
  }

  if(healthvalue > self.maxhealth) {
    if(getdvarint(@ "hash_794a59acd7c0c68f", 1) && !isDefined(self.defaultmaxhealth)) {
      self.defaultmaxhealth = self.maxhealth;
    }

    self.maxhealth = healthvalue;
  }

  function_c26a7c4bf9ba9d98(self, "Enter Health State -- lastStandMaxHealth: " + (self.var_e6220c70b7e9204e ?? "undefined") + ", defaultMaxHealth: " + (self.defaultmaxhealth ?? "undefined") + ", maxHealth: " + self.maxhealth + ", healthValue: " + healthvalue + ", syringe: " + var_5489eeafe1e4a59f);
  self.health = healthvalue;
  killstreak_utility::function_bea4bda17e40ffb0(self);
  var_d0d106ec8d7a3b2a = level.laststandinvulntime;

  if(var_5489eeafe1e4a59f) {
    var_d0d106ec8d7a3b2a = utility::callsharedfunc(#"super_laststand_syringe", #"hash_21904dd7b76e4e86");
  }

  thread makelaststandinvuln(var_d0d106ec8d7a3b2a);
  perk::giveperk("specialty_block_health_regen");

  if(!level.gametypebundle.var_e079856e0e676726) {
    perk::giveperk("specialty_blindeye");
    self.var_749da53869a2455a = 1;
  }

  self.ignoreafkcheck = 1;

  if(self.var_6798be769a21cff4) {
    thread utility::callsharedfunc(#"perks", #"dropsmoke");
  }

  if(isbrgamemode() && !self.hasselfrevivetoken && !self.var_5f87feddcabb8ed) {
    if(isDefined(level.checkforlaststandfinish)) {
      [[level.checkforlaststandfinish]]();
    }
  }

  if(level.var_9c52ff443b88448b) {
    range = level.var_d5f7e5f1356e78e4 ?? 1200;
    squadindices = [];
    nearbyenemies = getaiarrayinradius(self.origin, range, "team_hundred_ninety_four");

    foreach(enemy in nearbyenemies) {
      squadindex = function_8398629a6c526ce3(enemy);
      squadindices = arraycombineunique(squadindices, [squadindex]);
    }

    foreach(squad in squadindices) {
      leader = function_252fa45066454603(squad);

      if(!leader) {
        [leader] = aigetsquadmembers(squad);
      }

      if(leader) {
        leader thread ai_behavior::function_3ac31cb42020b04b(self, squad);
      }
    }
  }

  self.var_43e908b7c0cde1b1 = 0;

  if(utility::callsharedfunc(#"specialty_survivor", #"hasselfrevive")) {
    self.timeuntilbleedout = function_cdd86fac23561cba();
    lower_message::setlowermessageomnvar("survivor_revive", int(gettime() + self.timeuntilbleedout * 1000));
  }

  if(utility::issharedfuncdefined(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb") && utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_quickrevive") && utility::issharedfuncdefined(#"zombie", #"hash_5b5c73998683a47") && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"quick_revive_die_hard")) {
    extratime = level.zombie_augments[#"quick_revive_die_hard"].var_8e4c8379db0d055c ?? 0;
    self.var_57e1d1441440e957 = level.laststandtimer + extratime;
  }

  var_5b6610c7c3f7c74c = self.var_6548468bdfcab076.bundle.var_dd06a65897fbddd3 ?? self.var_2dafacf75779fa44;

  if(var_5b6610c7c3f7c74c) {
    self.var_57e1d1441440e957 = var_5b6610c7c3f7c74c;
  }

  self.laststandoldweaponobj = inventory::getlastweapon();

  if(self.laststandoldweaponobj == level.var_f8ac15ada97a702a) {
    self.laststandoldweaponobj = inventory::getfirstprimaryweapon();
  }

  if(getdvarint(@ "g_laststandgrenadecancel", 0) != 0) {
    self canceloffhands();
  } else if(getdvarint(@ "g_laststandgrenaderelease", 0) != 0) {
    self releaseoffhand();
  }

  laststandweapon = level.laststandweapon;

  if(var_5489eeafe1e4a59f) {
    laststandweapon = self[[level.laststand_syringe_params.laststandweaponcallback]]();
  } else if(isDefined(level.var_449c32a0f392eed7)) {
    laststandweapon = self[[level.var_449c32a0f392eed7]]();
  } else if(isDefined(level.laststandweaponcallback) && getdvarint(@ "hash_ddd02929770fcc8c", 0)) {
    laststandweapon = self[[level.laststandweaponcallback]]();
  }

  if(!isweapon(laststandweapon)) {
    laststandweapon = weapon_utility::function_d2c8356dc369d9ce(laststandweapon);
  }

  self.laststandweaponobj = laststandweapon;

  if(!self.usingascender) {
    self stopanimscriptsceneevent();
  }

  if(self isviewmodelanimplaying()) {
    self stopviewmodelanim();
  }

  if(isDefined(level.modeonlaststandfunc)) {
    self[[level.modeonlaststandfunc]]();
  }

  if(vehicle::is_in_vehicle()) {
    vehicle = vehicle::get_vehicle();
    vehicle_seat = vehicle_occupancy::function_338f50d73ebf6fe4(vehicle, self);
    waittillframeend();

    if(!isDefined(self) || !isalive(self)) {
      thread exit("death_or_disconnect");
      return;
    }

    assert(!vehicle::is_in_vehicle(), "<dev string:x24>");
  }

  val::group_set("laststand", 0);
  val::group_set("laststand_disallows", 1);
  callback::callback(#"hash_9741c7ee14b21924", params);
  thread handlelaststandweapongivepipeline(laststandweapon);

  if(isDefined(level.gametypebundle) && level.gametypebundle.var_10b665eb486248a0) {
    addoverheadicon(var_5489eeafe1e4a59f);
  }

  function_d26c92ad0232d340();
  var_26236525b4c44696 = level.laststandsuicidetimer;
  shellshock_utility_cpmp::_shellshock(%"last_stand_mp", #"damage", var_26236525b4c44696, 0);
  thread function_6c04467360c60454();
  thread function_e85a9db170dab695();
  thread function_f2a02b3b33e52ebb();
  thread function_15b441f84b01abfb();
  self.fastcrouchspeedmod = getdvarfloat(@ "hash_1a0de898609317b4", 0);

  if(isDefined(self.laststandattacker) && isDefined(self.laststandattacker.perks["specialty_reduce_regen_delay_on_kill"])) {
    self.laststandattacker utility::callsharedfunc(#"specialty_reduce_regen_delay_on_kill", #"hash_476f143ee84af97a");
  }

  if(!self.var_1b44e655388ae22f) {
    if(!function_28b3c8c74cdc4caa()) {
      childthread stucktime(var_26236525b4c44696);
    } else {
      if(isDefined(self.sessionuimemberindex) && level.laststandoutlineenabled) {
        outlinename = "outline_nodepth_brplayer" + self.sessionuimemberindex + 1;
        self.laststandoutlineid = outline::outlineenableforteam(self, self.team, outlinename, "laststand");
      }

      childthread dodamagewhiledown();
    }

    setplayerdownedextrainfo(1);
  }

  function_4cc4db36852a8494();
  challenges::function_5d58465654e002f2(self);
  thread utility::callsharedfunc(#"hash_5df2d15eef04f666", #"hash_5384b6d3e37af71e", {
    #var_5e71ad89a39b802c: "last_stand_exit", #timeout: 90, #amount: 3, #name: "laststand"});
  callback::callback(#"player_laststand", params);

  if(params.attacker) {
    params.attacker callback::callback(#"hash_d878d6ba342dc1b", params);

    if(isPlayer(params.attacker) && params.attacker != self) {
      if(isDefined(vehicle) && isDefined(vehicle_seat) && vehicle_occupancy::function_d4f0603190ab379f(vehicle, vehicle_seat)) {
        params.var_48fa51f4669ad6c7 = 1;
      }

      params.attacker events::function_a2d92a4b5cb17d36(self, params.objweapon, params.weapongroup, params.meansofdeath, params.inflictor, params);
      self.laststandattackermodifiers = params.attacker.modifiers;
    }
  }
}

function function_d6eb0953f405b9a5(vehicle, vehicle_seat, data) {
  waittillframeend();

  if(self && vehicle) {
    vehicle_occupancy::exit(vehicle, vehicle_seat, self, data);
  }
}

function exit(reason, reviver) {
  if(isDefined(self) && getdvarint(@ "hash_355efad440af5d80", 1)) {
    self selfrevivingdoneanimevent();
  }

  if(!player::isinlaststand(self)) {
    return;
  }

  function_c26a7c4bf9ba9d98(self, "Exit " + (reason ?? "unknown"));
  revived = 0;

  switch (reason) {
    case #"hash_70efd3e705769a7":
    case #"hash_a7951892dd77e7b":
    case #"hash_dccb21d8e667c89":
    case #"hash_43be764b02f25029":
    case #"hash_509b89c1ae7a9f0c":
    case #"hash_78e2c6651e575b62":
    case #"hash_79af97a8e2e98459":
    case #"hash_b243780976de8aa7":
    case #"hash_d95fe2980633f282":
    case #"hash_e2044478fd7c558e":
      revived = 1;
      break;
    default:
      if(isDefined(level.var_eab5686cd39afa9b)) {
        foreach(s_validation in level.var_eab5686cd39afa9b) {
          if(reason === s_validation.reason) {
            revived = 1;
          }
        }
      }

      break;
  }

  params = {
    #reason: reason, #revived: revived
  };
  callback::callback(#"player_laststand_exit", params);

  if(isDefined(self.laststandreviveent)) {
    function_c33e886a836f5aea(self.laststandreviveent, self);
    self.laststandreviveent selfrevivebuttonpresscleanup(reason == "health_chunk_revive");
    self.laststandreviveent useholdthinkcleanup("last_stand_exit");

    if(level.gametypebundle.var_beecd443c84bb043) {
      self.laststandreviveent freescriptable();
    } else {
      self.laststandreviveent delete();
    }
  }

  if(!isDefined(self)) {
    return;
  }

  if(function_71ad4ea4ebadba11(reason)) {
    reviver = self;
  }

  self.isselfreviving = 0;
  player::setbeingrevivedinternal(0);

  if(function_71ad4ea4ebadba11(reason)) {
    self selfrevivingdoneanimevent();
  }

  if(level.var_894cf9c132c87505) {
    setplayerbeingrevivedextrainfo(0);
    setplayerselfrevivingextrainfo(0);
  }

  val::group_reset("laststand");
  val::group_reset("laststand_disallows");
  setplayerdownedextrainfo(0);

  if(revived) {
    if(!level.gameended) {
      events::revivedplayer(reviver, self);
      challenges::function_ecd6ed381762a4eb(reviver, self);

      if(reviver != self) {
        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(reviver))) {
          if(isDefined(reviver.leaderboarddata["rescues"])) {
            reviver.leaderboarddata["rescues"] = reviver.leaderboarddata["rescues"] + 1;
          }

          if(isDefined(level.leaderboardfunc["rescues"])) {
            [[level.leaderboardfunc["rescues"]]](reviver, 1);
          }

          assert(isint(1) || isfloat(1), "<dev string:x53>");

          if(isDefined(reviver.pers["rescues"])) {
            reviver.pers["rescues"] = reviver.pers["rescues"] + 1;
          }
        }

        reviver codcasterclientmatchdata::function_8ecc753b54a5740f(17, 1);

        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
          if(isDefined(self.leaderboarddata["rescued"])) {
            self.leaderboarddata["rescued"] = self.leaderboarddata["rescued"] + 1;
          }

          if(isDefined(level.leaderboardfunc["rescued"])) {
            [[level.leaderboardfunc["rescued"]]](self, 1);
          }

          assert(isint(1) || isfloat(1), "<dev string:x53>");

          if(isDefined(self.pers["rescued"])) {
            self.pers["rescued"] = self.pers["rescued"] + 1;
          }
        }
      }
    }

    var_d0481c7a6236aee = 0;

    if(reviver.var_4a593d6aa991b3e2 && reviver != self) {
      var_d0481c7a6236aee = reviver.var_4a593d6aa991b3e2.isoverride;

      if(reviver.var_4a593d6aa991b3e2.alias && soundexists(reviver.var_4a593d6aa991b3e2.alias)) {
        playsoundatpos(self.origin, reviver.var_4a593d6aa991b3e2.alias);
      }
    }

    if(!var_d0481c7a6236aee && level.gamemodebundle.var_73831f7a8d88a6ed && soundexists(level.gamemodebundle.var_73831f7a8d88a6ed)) {
      var_daf98418d6bb68b3 = level.gamemodebundle.var_8a0f9a2dc82bdcb3 ?? "";

      switch (var_daf98418d6bb68b3) {
        case #"hash_f7617d2fbcadfb4c":
          self playsoundtoteam(level.gamemodebundle.var_73831f7a8d88a6ed, self.team, undefined, self);
          break;
        default:
          playsoundatpos(self.origin, level.gamemodebundle.var_73831f7a8d88a6ed);
          break;
      }
    }

    if(reviver != self) {
      if(isDefined(level.gamemodebundle.var_7047696edb2f2de7) && soundexists(level.gamemodebundle.var_7047696edb2f2de7)) {
        reviver playlocalsound(level.gamemodebundle.var_7047696edb2f2de7);
      }

      if(self.team == reviver.team) {
        if(quickprompt::function_a253620b369915ec() && quickprompt::function_b9b3aad14238043d()) {
          thread quickprompt::function_b2ba1b35da6568d6(2);
        }

        if(!level.var_27d1beb8576f49c4) {
          level thread battlechatter_mp::trysaylocalsound(self, #"bc_status_player_revived");
        }
      } else if(!level.var_27d1beb8576f49c4) {
        level thread battlechatter_mp::trysaylocalsound(self, #"bc_status_player_revived_hostile");
      }
    } else {
      level thread battlechatter_mp::trysaylocalsound(self, #"bc_status_player_selfrevived");
    }

    self.var_bb32c697bfd2450d = reviver;
  }

  takelaststandtransitionweapon();
  thread function_6f62cb98d5e9b776();
  thread function_7ee2bc98c2a16455();

  switch (reason) {
    case #"hash_70efd3e705769a7":
    case #"hash_a7951892dd77e7b":
    case #"hash_dccb21d8e667c89":
    case #"hash_43be764b02f25029":
    case #"hash_509b89c1ae7a9f0c":
    case #"hash_78e2c6651e575b62":
    case #"hash_79af97a8e2e98459":
    case #"hash_7a3f5c1586f73c31":
    case #"hash_b243780976de8aa7":
    case #"hash_d95fe2980633f282":
    case #"hash_e2044478fd7c558e":
      onrevive(reason == "last_stand_self_revive", 0, reason);
      break;
    case #"hash_3bdc47f2a9a60e34":
    case #"hash_cbbbbafae54d0dd6":
      ondeath();
      break;
    default:
      if(isDefined(level.var_eab5686cd39afa9b)) {
        foreach(s_validation in level.var_eab5686cd39afa9b) {
          if(reason === s_validation.reason) {
            onrevive(s_validation.var_7fd1dbb779d0c734, s_validation.var_b2b5c6713127c937, reason);
          }
        }
      }

      break;
  }

  self.defaultmaxhealth = undefined;
  self.var_c3ca6e1ab237a810 = undefined;
  killstreak_utility::function_c463ddccb4054cc2(self);
  thread clearlaststandinvuln();
  self.fastcrouchspeedmod = 0;
  weapons::updatemovespeedscale();

  if(isDefined(self.perks["specialty_block_health_regen"])) {
    perk::removeperk("specialty_block_health_regen");
  }

  if(self.var_749da53869a2455a) {
    if(isDefined(self.perks["specialty_blindeye"])) {
      perk::removeperk("specialty_blindeye");
    }

    self.var_749da53869a2455a = undefined;
  }

  if(revived) {
    if(self.health / self.maxhealth >= (level.var_b487d47112fa93d ?? 0.7)) {
      damage_effects::onexitdeathsdoor(1);
    } else {
      playerhealth::function_7d6457fb2e45f88c();
      playerhealth::function_422b3e88b85c7745();
    }
  }

  laststandweapon = isweapon(self.laststandweaponobj) ? self.laststandweaponobj : weapon_utility::function_d2c8356dc369d9ce(level.laststandweapon);

  if(!self.var_348359045a2cf8e1 && (!isDefined(self.laststand_syringe_status.var_450c442291e5ba1d) || self.laststand_syringe_status.var_450c442291e5ba1d == 0)) {
    if(!inventory_utility::iscurrentweapon(laststandweapon)) {
      self notify(#"hash_74efa09e6ddc75c1");
      inventory_utility::abortmonitoredweaponswitch(laststandweapon);
    } else {
      inventory_utility::_takeweapon(laststandweapon);
    }
  }

  foreach(weapon in [level.gametypebundle.var_f7284509ebf06d6, level.gametypebundle.var_2c44e241e79c2ae5, level.gametypebundle.var_2fd140faf0ba7b8f]) {
    if(weapon && self hasweapon(weapon)) {
      inventory_utility::_takeweapon(weapon);
    }
  }

  function_868e31a5bb6baef();
  last_stand_exit_sfx();
  self notify(#"last_stand_exit");

  if(game_utility::getgametype() == "dmz") {
    if(getdvarint(@ "hash_ddb64d51c29ea5d7", 0)) {
      nearbyai = getaiarrayinradius(self.origin, 1200);

      if(nearbyai.size > 0) {
        foreach(ai in nearbyai) {
          ai notify(#"hash_dae76b320a1fb12f");
        }
      }
    }
  }

  if(player::getbeingrevivedinternal()) {
    player::setbeingrevivedinternal(0);
  }

  if(level.var_894cf9c132c87505) {
    updatesquadmemberlaststandreviveprogress(self, self, 0, 1);
    setplayerbeingrevivedextrainfo(0);
    self.brdownedbyairstriketime = undefined;
  }

  self setclientomnvar("ui_is_laststand", 0);
  function_7727fd17a0e3edc(0);
  function_14c751583f500b19();
  lower_message::setlowermessageomnvar("clear_lower_msg");

  if(isDefined(level.modeonexitlaststandfunc)) {
    self[[level.modeonexitlaststandfunc]](revived);
  }

  self.laststandattacker = undefined;
  self.var_740235324f9c0800 = undefined;
  self.var_24c4c756a0d798dd = undefined;
  self.laststandmeansofdeath = undefined;
  self.laststandweaponobj = undefined;
  self.var_3242e03bf1b09197 = undefined;
  self.var_8f849ee66df5a544 = undefined;
  self.laststandattackermodifiers = undefined;
  self.laststandoldweapon = undefined;
  self.var_5f87feddcabb8ed = undefined;
  self.var_db30b7b119be2144 = undefined;
  self.var_2acdae9aaa7c06db = undefined;
  waittillframeend();

  if(!isDefined(self)) {
    return;
  }

  self.var_49304bdaae61fc63 = undefined;
  self.inlaststand = 0;
  self.ignoreafkcheck = 0;
  self notify(#"hash_ff5483b2c74a7fd5");
  val::reset("_group_laststand", "fire");
  callback::remove(#"player_weapon_change", &function_3c926a15e6e1148f);
  self notify(#"last_stand_finished");
}

function function_b734119dc28cca1a(str_reason, var_7fd1dbb779d0c734 = 0, var_b2b5c6713127c937 = 0) {
  if(!isDefined(level.var_eab5686cd39afa9b)) {
    level.var_eab5686cd39afa9b = [];
  }

  s_revive = spawnStruct();
  s_revive.reason = str_reason;
  s_revive.var_7fd1dbb779d0c734 = var_7fd1dbb779d0c734;
  s_revive.var_b2b5c6713127c937 = var_b2b5c6713127c937;
  level.var_eab5686cd39afa9b = arraycombineunique(level.var_eab5686cd39afa9b, [s_revive]);
}

function private function_6c04467360c60454() {
  self endon(#"last_stand_exit");
  self waittill(#"death_or_disconnect");
  thread exit("death_or_disconnect");
}

function private function_e85a9db170dab695() {
  self endon(#"last_stand_exit");
  self waittill(#"meatshield_victim_start");
  thread exit("last_stand_meatshield");
}

function private function_f2a02b3b33e52ebb() {
  self endon(#"last_stand_exit");
  level waittill(#"game_ended");
  thread exit("game_ended");
}

function private function_15b441f84b01abfb() {
  self endon(#"last_stand_exit");
  level waittill(#"last_stand_map_restart");
  thread last_stand_exit_sfx();
}

function private function_7612381720074a92() {
  if(isarray(level.gametypebundle.var_74449a611af9eda2)) {
    foreach(fx in level.gametypebundle.var_74449a611af9eda2) {
      if(fx.laststandpbgpostfxbundle) {
        pbgpostfxbundlestart(self, fx.laststandpbgpostfxbundle);
      }
    }
  }
}

function private last_stand_sfx() {
  if(isbrgamemode()) {
    if(!self.deathsdoorsfx && !self.var_38620c16757519d1) {
      self.deathsdoorsfx = 1;

      if(isDefined(level.gamemodebundle.var_9d44880cfd22ca3c) && soundexists(level.gamemodebundle.var_9d44880cfd22ca3c)) {
        self playlocalsound(level.gamemodebundle.var_9d44880cfd22ca3c);
      }

      if(isDefined(level.gamemodebundle.var_ba8ee46a4a66aee2) && soundexists(level.gamemodebundle.var_ba8ee46a4a66aee2)) {
        self stoplocalsound(level.gamemodebundle.var_ba8ee46a4a66aee2);
      }

      damage_effects::function_1c301d9880ec1528();
      self enableplayerbreathsystem(0);
      thread damage_effects::playerbreathingpainsound();
    }

    return;
  }

  if(isDefined(level.gamemodebundle.var_5e0ecbebf776a69f) && soundexists(level.gamemodebundle.var_5e0ecbebf776a69f)) {
    self playlocalsound(level.gamemodebundle.var_5e0ecbebf776a69f);
  }

  if(isDefined(level.gamemodebundle.var_2280d17362853516) && soundexists(level.gamemodebundle.var_2280d17362853516)) {
    self playSound(level.gamemodebundle.var_2280d17362853516);
  }
}

function private function_a7deacb1af775bc4() {
  self endon(#"last_stand_exit");
  self endon(#"hash_61c88ed3aeb9d30b");
  self endon(#"death_or_disconnect");

  if(!self.timeuntilbleedout) {
    return;
  }

  var_e3602800b7eed14a = isDefined(level.gamemodebundle.var_e6ac64d21bc1f6de);
  var_ed133ac187bf238f = isDefined(level.gamemodebundle.var_1b4e173a4071de0b);
  var_b9a6d5975f048e16 = isDefined(level.gamemodebundle.var_96ca464cbef7c61);
  n_max_time = self.timeuntilbleedout;
  var_a819f55699d7d11e = 20;

  if(isDefined(level.gamemodebundle.var_47f87eb74262ef76)) {
    var_a819f55699d7d11e = int(level.gamemodebundle.var_47f87eb74262ef76 / 0.1);
  }

  counter = 0;
  var_c716571e4e03be3d = 0;

  if(var_b9a6d5975f048e16) {
    self setsoundsubmix(level.gamemodebundle.var_96ca464cbef7c61);
  }

  while(true) {
    if(counter <= 0) {
      counter = var_a819f55699d7d11e;
      self playlocalsound(level.gamemodebundle.var_52784ae849efc80f);
    }

    var_d36a3fd08cc40da9 = abs(1 - self.timeuntilbleedout / n_max_time);

    if(var_c716571e4e03be3d <= 0) {
      var_c716571e4e03be3d = 5;

      if(var_e3602800b7eed14a) {
        self function_70576dbab4f88e19(level.gamemodebundle.var_e6ac64d21bc1f6de, var_d36a3fd08cc40da9);
      }

      if(var_ed133ac187bf238f) {
        self setsoundsubmix(level.gamemodebundle.var_1b4e173a4071de0b, -1, var_d36a3fd08cc40da9);
      }
    }

    wait 0.1;
    counter--;
    var_c716571e4e03be3d--;
  }
}

function function_30a352a0f8de3f3d(enableoutline) {
  var_abf1566d547bcbfa = isDefined(self.laststandoutlineid);

  if(var_abf1566d547bcbfa == enableoutline) {
    return;
  }

  if(enableoutline) {
    outlinename = "outline_nodepth_brplayer" + self.sessionuimemberindex + 1;
    self.laststandoutlineid = outline::outlineenableforteam(self, self.team, outlinename, "laststand");
    return;
  }

  outline::outlinedisable(self.laststandoutlineid, self);
  self.laststandoutlineid = undefined;
}

function function_868e31a5bb6baef() {
  if(isarray(level.gametypebundle.var_74449a611af9eda2)) {
    foreach(fx in level.gametypebundle.var_74449a611af9eda2) {
      if(fx.laststandpbgpostfxbundle) {
        pbgpostfxbundlekill(self, fx.laststandpbgpostfxbundle);
      }
    }
  }
}

function private last_stand_exit_sfx() {
  if(!isDefined(self)) {
    return;
  }

  self notify(#"hash_61c88ed3aeb9d30b");

  if(isDefined(level.gamemodebundle.var_5e0ecbebf776a69f) && soundexists(level.gamemodebundle.var_5e0ecbebf776a69f)) {
    self stoplocalsound(level.gamemodebundle.var_5e0ecbebf776a69f);
  }

  if(isDefined(level.gamemodebundle.var_52530e2e838a636d) && soundexists(level.gamemodebundle.var_52530e2e838a636d)) {
    self stoplocalsound(level.gamemodebundle.var_52530e2e838a636d);
  }

  if(isDefined(level.gamemodebundle.var_87d8541321f8aa72) && soundexists(level.gamemodebundle.var_87d8541321f8aa72)) {
    self stoplocalsound(level.gamemodebundle.var_87d8541321f8aa72);
  }

  if(isDefined(level.gamemodebundle.var_52784ae849efc80f) && soundexists(level.gamemodebundle.var_52784ae849efc80f)) {
    self stoplocalsound(level.gamemodebundle.var_5e0ecbebf776a69f);
  }

  if(isDefined(level.gamemodebundle.var_1b4e173a4071de0b)) {
    self clearsoundsubmix(level.gamemodebundle.var_1b4e173a4071de0b);
  }

  if(isDefined(level.gamemodebundle.var_96ca464cbef7c61)) {
    self clearsoundsubmix(level.gamemodebundle.var_96ca464cbef7c61);
  }

  if(isDefined(level.gamemodebundle.var_e6ac64d21bc1f6de)) {
    self function_70576dbab4f88e19(level.gamemodebundle.var_e6ac64d21bc1f6de);
  }
}

function function_c26a7c4bf9ba9d98(player, str) {
  if(getdvarint(@ "hash_c94019d606cd4977", isbrgamemode())) {
    logstring("[LASTSTAND_FLOW] " + (player.name ?? "Unknown") + ": " + str);
  }
}

function private function_c33e886a836f5aea(reviveent, player) {
  if(!isDefined(player)) {
    return;
  }

  if(!isDefined(reviveent)) {
    function_c26a7c4bf9ba9d98(player, "Revive Setup -- Revive Ent was undefined");
    return;
  }

  if(isDefined(reviveent.origin) && isDefined(player.origin)) {
    function_c26a7c4bf9ba9d98(player, "Revive Setup -- Entity Origin: " + reviveent.origin + ", Player Origin: " + player.origin);
  }

  if(level.gametypebundle.var_beecd443c84bb043) {
    linkedparent = player getlinkedparent();
    isusable = reviveent getscriptablepartstate("laststand") == "usable";
  } else {
    linkedparent = reviveent getlinkedparent();
    isusable = reviveent isusable();
  }

  if(isDefined(linkedparent)) {
    function_c26a7c4bf9ba9d98(player, "Revive Setup -- Revive Ent Parent Entity: " + (linkedparent.name ?? "undefined"));
  }

  if(isusable) {
    function_c26a7c4bf9ba9d98(player, "Revive Setup -- Revive Ent is Usable");
    return;
  }

  function_c26a7c4bf9ba9d98(player, "Revive Setup -- Revive Ent is NOT Usable");
}

function private function_1f848c9267c2fd3c() {
  if(isDefined(self.currentweapon) && isDefined(self.currentweapon.basename) && (self.currentweapon.basename == "iw9_armor_plate_deploy_mp" || self.currentweapon.basename == level.var_99884af80074e803)) {
    return false;
  }

  return true;
}

function private handlelaststandweapongivepipeline(laststandweapon) {
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_exit");
  level endon(#"game_ended");

  if(!isweapon(self.currentweapon) || !isweapon(laststandweapon) || self.currentweapon.basename != laststandweapon.basename) {
    val::set("_group_laststand", "fire", 0);
    callback::add(#"player_weapon_change", &function_3c926a15e6e1148f);
  }

  var_a90a3f7a06a6fdca = gettime();

  if(getdvarint(@ "hash_310a17c347a78780", 0)) {
    var_a90a3f7a06a6fdca = undefined;
  }

  while(!function_1f848c9267c2fd3c()) {
    if(var_a90a3f7a06a6fdca && gettime() - var_a90a3f7a06a6fdca > 8000) {
      if(getdvarint(@ "hash_cc0dce678e5bb10d", 0) == 1) {
        throw ("handleLastStandWeaponGivePipeline() looping forever for player " + self.name + " with weapon " + self.currentweapon.basename);
      } else {
        function_c26a7c4bf9ba9d98(self, "handleLastStandWeaponGivePipeline() looping forever with weapon " + self.currentweapon.basename);

        if(inventory_utility::isanymonitoredweaponswitchinprogress()) {
          weapon = inventory_utility::getcurrentmonitoredweaponswitchweapon();
          function_c26a7c4bf9ba9d98(self, "handleLastStandWeaponGivePipeline() potentially blocked due a stuck weapon switch with weapon " + (weapon ?? "undefined"));
        }

        break;
      }

      var_a90a3f7a06a6fdca = undefined;
    }

    waitframe();
  }

  waitframe();
  var_bf9cf0944929e506 = makeweapon("iw8_gunless_last_stand_enter");
  inventory_utility::_giveweapon(var_bf9cf0944929e506, undefined, undefined, 0);
  thread inventory_utility::_switchtoweaponimmediate(var_bf9cf0944929e506);
  function_c26a7c4bf9ba9d98(self, "Transition weapon");
  wait level.var_4815c4eaafd6d12c;
  revivesetup();
  callback::callback(#"hash_62e975ebd86bc162");
  inventory_utility::_takeweapon(var_bf9cf0944929e506);
  laststandweapondelay = 0;

  if(!isweapon(laststandweapon) && (laststandweapon == "none" || laststandweapon == level.laststandweapon)) {
    laststandweapon = givedefaultlaststandweapon();
  } else {
    laststandweapon = givelaststandweapon(laststandweapon);
  }

  callback::callback(#"hash_2dc336c43ab3674a", {
    #weapon: laststandweapon
  });
  wait laststandweapondelay;
  self.var_cc09887c7db65ab5 = 1;
}

function private function_3c926a15e6e1148f(params) {
  val::reset("_group_laststand", "fire");
  callback::remove(#"player_weapon_change", &function_3c926a15e6e1148f);
}

function private takelaststandtransitionweapon() {
  player = self;
  var_bf9cf0944929e506 = makeweapon("iw8_gunless_last_stand_enter");

  if(player hasweapon(var_bf9cf0944929e506)) {
    player inventory_utility::_takeweapon(var_bf9cf0944929e506);
  }
}

function private handlelaststandweapongivedelay(laststandweapondelay, laststandweapon) {
  self endon(#"death");
  self endon(#"last_stand_exit");
  level endon(#"game_ended");
  defaultlaststandweapon = givedefaultlaststandweapon();

  if(issameweapon(defaultlaststandweapon, laststandweapon)) {
    return;
  }

  wait laststandweapondelay;
  self notify(#"hash_74efa09e6ddc75c1");
  inventory_utility::_takeweapon(defaultlaststandweapon);
  givelaststandweapon(laststandweapon);
}

function givedefaultlaststandweapon() {
  defaultlaststandweapon = makeweapon(level.laststandweapon);

  if(isDefined(level.var_e81084285fb4b6c9) && defaultlaststandweapon canuseattachment(level.var_e81084285fb4b6c9) && !defaultlaststandweapon hasattachment(level.var_e81084285fb4b6c9)) {
    defaultlaststandweapon = defaultlaststandweapon withattachment(level.var_e81084285fb4b6c9);
  }

  if(!getdvarint(@ "hash_4326092f73174099", 1)) {
    if(utility::issharedfuncdefined(#"damage_upgrade", #"hash_b39175d78cf5b360")) {
      attachment = self[[utility::getsharedfunc(#"damage_upgrade", #"hash_63169c0f05e29c6a")]](defaultlaststandweapon);

      if(attachment && !defaultlaststandweapon hasattachment(attachment)) {
        defaultlaststandweapon = defaultlaststandweapon withattachment(attachment);
      }
    }
  }

  inventory_utility::_giveweapon(defaultlaststandweapon, undefined, undefined, 1, 1);
  thread inventory_utility::_switchtoweaponimmediate(defaultlaststandweapon);
  return defaultlaststandweapon;
}

function givelaststandweapon(laststandweapon) {
  if(!isweapon(laststandweapon)) {
    laststandweapon = weapon::buildweapon(laststandweapon);
  }

  oldweaponobj = laststandweapon;
  var_97fa7d941f11b82b = self hasweapon(laststandweapon);

  if(var_97fa7d941f11b82b) {
    var_26c49c9a1acb1813 = self function_8eb1b5d840aac85d(laststandweapon);
  }

  if(!getdvarint(@ "hash_4326092f73174099", 1)) {
    if(utility::issharedfuncdefined(#"damage_upgrade", #"hash_b39175d78cf5b360")) {
      attachment = self[[utility::getsharedfunc(#"damage_upgrade", #"hash_b39175d78cf5b360")]](laststandweapon);

      if(attachment && !laststandweapon hasattachment(attachment)) {
        laststandweapon = laststandweapon withattachment(attachment);
      }
    }
  }

  fullname = getcompleteweaponname(laststandweapon);

  if(!self hasweapon(fullname)) {
    if(var_97fa7d941f11b82b) {
      inventory_utility::_takeweapon(oldweaponobj);
    }

    var_84bf3b404e028597 = var_26c49c9a1acb1813 ?? 1;
    inventory_utility::_giveweapon(laststandweapon, undefined, undefined, 1, var_84bf3b404e028597);
    self.laststandweaponobj = laststandweapon;
  }

  thread inventory_utility::_switchtoweaponimmediate(fullname);
  return laststandweapon;
}

function private disableweaponsovertime(t) {
  level endon(#"game_ended");
  val::set("disable_weapons_for_time", "weapon", 0);
  utility::waittill_any_timeout(t, "death_or_disconnect");
  val::reset_all("disable_weapons_for_time");
}

function switchtofists(laststandweapon) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_74efa09e6ddc75c1");

  while(inventory_utility::domonitoredweaponswitch(laststandweapon, 1) == 0) {
    waitframe();
  }
}

function private dodamagewhiledown() {
  self endon(#"laststand_revived");
  self endon(#"disconnect");
  self endon(#"squad_wipe_death");
  basehealth = level.laststandhealth;
  bleedouttime = function_cdd86fac23561cba();

  if(player::function_73fe5f51164eb3ca(self)) {
    bleedouttime = level.laststand_syringe_params.var_9521f626fcc1a680;
  }

  if(bleedouttime <= 0) {
    bleedout();
    return;
  }

  var_cd3c16cf48d2d22f = float(basehealth) / float(bleedouttime);
  var_cd3c16cf48d2d22f /= max(level.lastStandDamageTakenScalar, 0.01);
  wait 1;

  if(!level.var_93f23aa79405966) {
    thread suicidesetup();
  }

  var_e32f061e1333fd02 = {
    #var_8ad6422844d77fb1: 0
  };
  damagedealt = 0;

  while(self.health > 0) {
    if(getdvarint(@ "hash_312c93a94bab8ee", 0) != 0) {
      wait 1;
      continue;
    }

    if(self isinexecutionvictim() || self ismeatshieldvictim()) {
      wait 1;
      continue;
    }

    var_e32f061e1333fd02.var_8ad6422844d77fb1 = 0;
    level callback::callback(#"hash_e03b7ef9f05c63b6", var_e32f061e1333fd02);

    if(var_e32f061e1333fd02.var_8ad6422844d77fb1) {
      wait 1;
      continue;
    }

    if(!player::getbeingrevivedinternal()) {
      var_222f61153ccd51d7 = int(damagedealt + var_cd3c16cf48d2d22f) - int(damagedealt);
      damagedealt += var_cd3c16cf48d2d22f;
      self.islaststandbleedoutdmg = 1;
      self dodamage(var_222f61153ccd51d7, self.origin, self, undefined, "MOD_TRIGGER_HURT", level.laststandweapon, "none", undefined, 8589934592);
      self playlocalsound("mvmt_heartbeat_plr_laststand");
      self.islaststandbleedoutdmg = undefined;

      if(level.gamemodebundle.var_9fca605755fb380a == #"hash_6b808ce6a5a4ce47") {
        childthread function_750e53852ab24bb1();
      }
    }

    if(self.health <= 0 || self.liveragdoll) {
      bleedout();
      break;
    }

    wait 1;
  }
}

function private function_750e53852ab24bb1() {
  if(self.health <= 7 && self.health > 1) {
    self playlocalsound("deaths_door_heartrate_beep_04");
    return;
  }

  if(self.health <= 10) {
    self playlocalsound("deaths_door_heartrate_beep_03");
    return;
  }

  if(self.health <= 13) {
    self playlocalsound("deaths_door_heartrate_beep_02");
    return;
  }

  if(self.health <= 16) {
    self playlocalsound("deaths_door_heartrate_beep_01");
  }
}

function private stucktime(var_26236525b4c44696) {
  if(level.var_bf82e408b7a0e3c3) {
    bleedout();
  }

  self setclientomnvar("ui_laststand_bleedout_progress", 1);
  self.stuckinlaststand = 1;
  wait var_26236525b4c44696;
  self.stuckinlaststand = 0;
  timeleft = function_cdd86fac23561cba();

  if(getdvarint(@ "hash_312c93a94bab8ee", 0) != 0 || getdvarfloat(@ "scr_player_laststandtimer", 10) == -1) {
    return;
  }

  if(player::function_73fe5f51164eb3ca(self)) {
    timeleft = level.laststand_syringe_params.var_9521f626fcc1a680;
  }

  if(isbrgamemode()) {
    assert(timeleft > 0, "<dev string:x79>");
  }

  if(!isbrgamemode() && timeleft != 0) {
    timeleft = max(timeleft - level.laststandsuicidetimer, 1);
  } else {
    timeleft = 0;
  }

  self.timeuntilbleedout = timeleft;

  if(isDefined(level.gamemodebundle.var_52784ae849efc80f) && soundexists(level.gamemodebundle.var_52784ae849efc80f)) {
    thread function_a7deacb1af775bc4();
  }

  if(isDefined(level.var_cea48c906bf4064c)) {
    self thread[[level.var_cea48c906bf4064c]]();
    return;
  }

  thread bleedoutthink();
  thread suicidesetup();
}

function private selfrevivebuttonPressed(downedplayer) {
  if(level.var_bf82e408b7a0e3c3) {
    return 0;
  }

  if(isbot(downedplayer) && downedplayer.var_d58dcecf776f41ff) {
    return 1;
  }

  if(getdvarint(@ "hash_51d681fbc88502b9", 0) == 1) {
    return 1;
  }

  if(downedplayer.var_ca5395c82bface3c || downedplayer.var_26d9e22abfa6be43) {
    return 1;
  }

  if(downedplayer usinggamepad()) {
    if(level.var_5a32b792b8e156b0) {
      return downedplayer useButtonPressed();
    } else {
      return downedplayer weaponswitchbuttonPressed();
    }

    return;
  }

  return downedplayer activatekeypressed() || downedplayer.toggleuse;
}

function selfrevivethink(var_6779a2f075a575a3 = 0) {
  triggerent = self;
  downedplayer = triggerent.owner;
  level endon(#"game_ended");
  triggerent endon(#"death");
  downedplayer endon(#"death_or_disconnect");
  downedplayer endon(#"last_stand_exit");

  if(!var_6779a2f075a575a3) {
    wait 0.3;
  }

  function_b6fc039c81a23fce(triggerent, 0, function_21539f7d3fd7080a(triggerent, 0));

  while(true) {
    if(selfrevivebuttonPressed(downedplayer) && !downedplayer.isselfreviving && !downedplayer.beingrevived && !downedplayer ismeleeing() && (downedplayer isonground() || downedplayer isswimming())) {
      triggerent notify(#"hash_be49f7d04abd5152");
      triggerent.lastvaliduser = undefined;

      if(level.laststandselfreviveanim) {
        downedplayer setlaststandselfreviving(1, istrue(downedplayer.var_5f87feddcabb8ed));
      }

      downedplayer callback::callback(#"hash_ecec5f3302949219", {
        #reviver: downedplayer
      });

      if(level.var_894cf9c132c87505) {
        downedplayer setplayerselfrevivingextrainfo(1);
      }

      triggerent selfrevivemonitorrevivebuttonPressed();

      while(isDefined(downedplayer)) {
        var_f431a990a7fe62ca = 0;
        var_d68a19794203298 = downedplayer getgestureviewmodel();

        if(arraycontains(var_d68a19794203298, %"ges_equip_stim_self_revive")) {
          var_f431a990a7fe62ca = 1;
        }

        if(arraycontains(var_d68a19794203298, %"iw9_vm_ges_stimpistol_self_revive")) {
          var_f431a990a7fe62ca = 1;
        }

        if(isDefined(level.gametypebundle.var_ec6116c438de4090) && arraycontains(var_d68a19794203298, level.gametypebundle.var_ec6116c438de4090)) {
          var_f431a990a7fe62ca = 1;
        }

        if(downedplayer isswitchingweapon()) {
          var_f431a990a7fe62ca = 1;
        }

        if(!var_f431a990a7fe62ca) {
          break;
        }

        waitframe();
      }
    }

    waitframe();
  }
}

function private function_aac05c45b8c6a3d(downedplayer, var_e6560ea297b06638 = 0) {
  usetime = (var_e6560ea297b06638 ? level.lastStandTourniquetReviveTimer : level.laststandrevivetimer) * 1000;
  usetime *= downedplayer function_ef7bc47aca6f1c51(0, 1, downedplayer);

  if(isDefined(downedplayer.var_3e398b71be70e3c6)) {
    usetime *= downedplayer.var_3e398b71be70e3c6;
  }

  if(isDefined(downedplayer.var_ee80ad773b7fac32.var_81cdaf2a2b747524)) {
    usetime *= downedplayer.var_ee80ad773b7fac32.var_81cdaf2a2b747524;
  }

  return usetime;
}

function function_aab0a23ef041d1f9() {
  assert(self.inlaststand);
  var_15709cad1bda987b = function_7072b516e6cffb7c() > 0 || hasselfrevivetoken() || self.var_5f87feddcabb8ed || utility::callsharedfunc(#"specialty_survivor", #"hasselfrevive") || health_chunks::function_4ff6cb509967e92() || level.var_2acb9af1663be697;
  return istrue(var_15709cad1bda987b);
}

function private onplayerdamaged(params) {
  if(player::isinlaststand(params.victim) && params.smeansofdeath == "MOD_MELEE") {
    params.victim.var_5272648cec878438 = 1;
    waitframe();

    if(params.victim) {
      params.victim.var_5272648cec878438 = undefined;
    }
  }
}

function function_f2bf1b505a78c70b() {
  downedplayer = self;

  if(downedplayer isinexecutionvictim()) {
    return true;
  }

  if(downedplayer ismeatshieldvictim()) {
    return true;
  }

  if(downedplayer.ishaywire) {
    return true;
  }

  if(level.gametypebundle.var_fc0ae8074178e65a && downedplayer.var_5272648cec878438) {
    return true;
  }

  if(downedplayer.var_7d669fe7ba2f028f || downedplayer.var_378691f0603feecf) {
    return true;
  }

  if(downedplayer.beingrevived) {
    return true;
  }

  if(!(downedplayer isonground() || downedplayer isswimming())) {
    return true;
  }

  return false;
}

function function_39844c1e879cc048(self_revive_count) {
  self_revive_count = int(max(self_revive_count, 0));
  self.var_b0fb333ac92f692a = self_revive_count;

  if(self function_5c766d1d0140b86("ui_self_revive_count")) {
    self setclientomnvar("ui_self_revive_count", int(min(self.var_b0fb333ac92f692a, 10)));
  }

  if(self.var_b0fb333ac92f692a > 0) {
    allowselfrevive(1);
    return;
  }

  allowselfrevive(0);
}

function function_a40d280a3420d81() {
  var_41a5059d7623989 = level.gametypebundle.var_a6e51b07b899b200;
  return var_41a5059d7623989;
}

function function_7072b516e6cffb7c() {
  return self.var_b0fb333ac92f692a ?? 0;
}

function function_16a34021e980083d() {
  return "last_stand_self_revive";
}

function function_71ad4ea4ebadba11(reason) {
  return reason == "last_stand_self_revive" || reason == "health_chunk_revive";
}

function function_a2e03a85015b1897(n_count = 1, var_21f1f7b27ae8c4d8 = 1) {
  if(var_21f1f7b27ae8c4d8 && isDefined(self.var_4877be4da79014b0)) {
    self.var_4877be4da79014b0 += n_count;
    self.var_63cd4b355dddbeba += n_count;
  }

  function_39844c1e879cc048(function_7072b516e6cffb7c() + n_count);
}

function function_7a1a4fa42d3ac8e3(n_count = 1, b_revived = 0) {
  if(b_revived) {
    if(!isDefined(self.var_aecc486f34e4dd66)) {
      self.var_aecc486f34e4dd66 = 0;
    }

    self.var_aecc486f34e4dd66++;
  }

  function_39844c1e879cc048(function_7072b516e6cffb7c() - n_count);
}

function function_ed4da7e5751eed47() {
  var_41a5059d7623989 = function_a40d280a3420d81();

  if(function_7072b516e6cffb7c() < var_41a5059d7623989) {
    return true;
  }

  return false;
}

function allowselfrevive(allow) {
  self.allowselfrevive = allow;
  self setclientomnvar("ui_self_revive", allow);
  sethasselfrevivetokenextrainfo(allow);
}

function private function_8889d5fcc0ae296() {
  if(!function_478231ebea935bee()) {
    var_1479f07b528e4ff7 = level.gametypebundle.var_31ae6219b998e40d ?? "offhand_1h_wm_stim_v0";
    utility::player_prestream_assets("laststand", "model", [var_1479f07b528e4ff7], undefined, 3);
    self attach(var_1479f07b528e4ff7, "tag_accessory_left");
    self.var_cc53b164d9ca6852 = var_1479f07b528e4ff7;
  }
}

function private function_6885379789fd02bc() {
  if(!function_478231ebea935bee()) {
    self attach("misc_wm_stim_pistol_v0", "tag_accessory_left");
    self.var_cc53b164d9ca6852 = "misc_wm_stim_pistol_v0";
  }
}

function function_c502142c8e38766d() {
  if(function_478231ebea935bee()) {
    self detach(self.var_cc53b164d9ca6852, "tag_accessory_left");
    self.var_cc53b164d9ca6852 = undefined;
  }
}

function private function_478231ebea935bee() {
  return isDefined(self.var_cc53b164d9ca6852);
}

function private function_c18a27c77dca2a00() {
  return istrue(level.var_60f16545279443d6);
}

function private function_21539f7d3fd7080a(reviveent, var_e8603b7701237878) {
  if(!function_c18a27c77dca2a00()) {
    return (reviveent.curprogress ?? 0);
  }

  if(var_e8603b7701237878 == 0) {
    return (reviveent.var_141c02ff1ae5bf52 ?? 0);
  }

  return reviveent.var_ae2e7361a3e60114 ?? 0;
}

function private function_b6fc039c81a23fce(reviveent, var_e8603b7701237878, progress) {
  progress = max(progress, 0);

  if(function_c18a27c77dca2a00()) {
    if(var_e8603b7701237878 == 0) {
      reviveent.var_141c02ff1ae5bf52 = progress;
    } else {
      reviveent.var_ae2e7361a3e60114 = progress;
    }
  }

  reviveent.curprogress = progress;
}

function private selfrevivemonitorrevivebuttonPressed() {
  downedplayer = self.owner;
  triggerent = self;
  level endon(#"game_ended");
  downedplayer endon(#"death_or_disconnect");
  downedplayer endon(#"last_stand_exit");
  triggerent.waitingforteammaterevive = 0;
  var_e6560ea297b06638 = downedplayer health_chunks::function_4ff6cb509967e92();
  var_3aca24294d287bca = undefined;

  if(var_e6560ea297b06638) {
    var_3aca24294d287bca = "health_chunk_revive";
  }

  triggerent.usetime = function_aac05c45b8c6a3d(downedplayer, var_e6560ea297b06638);
  function_b6fc039c81a23fce(triggerent, 0, function_21539f7d3fd7080a(triggerent, 0));

  if(!level.var_27d1beb8576f49c4) {
    level thread battlechatter_mp::trysaylocalsound(downedplayer, #"bc_status_action_selfrevive");
  }

  if(downedplayer.var_c1cc5d06d218d38e) {
    downedplayer utility::callsharedfunc(downedplayer.var_c1cc5d06d218d38e.ref, #"hash_ff2d2762edd99b26");
  }

  var_4de81bcd5b7a319a = 0;
  downedplayer.toggleuse = 0;
  downedplayer.usepressed = 0;

  while(player::isreallyalive(downedplayer) && (selfrevivebuttonPressed(downedplayer) || downedplayer function_96e527529c5dcd37()) && triggerent.curprogress < triggerent.usetime) {
    downedplayer playerlogic::function_3765e79e200dd60f();

    while(!(downedplayer isonground() || downedplayer isswimming()) && selfrevivebuttonPressed(downedplayer) && !downedplayer.isselfreviving) {
      waitframe();
    }

    if(!selfrevivebuttonPressed(downedplayer) && !downedplayer function_96e527529c5dcd37()) {
      break;
    }

    if(downedplayer isinexecutionvictim()) {
      break;
    }

    if(downedplayer ismeatshieldvictim()) {
      break;
    }

    if(downedplayer.ishaywire) {
      break;
    }

    if(level.gametypebundle.var_fc0ae8074178e65a && downedplayer.var_5272648cec878438) {
      break;
    }

    if(downedplayer.var_7d669fe7ba2f028f || downedplayer.var_378691f0603feecf) {
      downedplayer player::setbeingrevivedinternal(0);
      downedplayer function_cc275a9fba9bf672();
      downedplayer resetomnvars();
      break;
    }

    if(downedplayer.beingrevived) {
      break;
    }

    if(!downedplayer.isselfreviving) {
      downedplayer val::group_reset("laststand");
      downedplayer val::group_reset("laststand_disallows");
      downedplayer val::set("_group_laststand", "weapon_pickup", 0);
      downedplayer val::set("_group_laststand", "usability", 0);
      downedplayer val::set("_group_laststand", "weapon_switch", 0);
      downedplayer val::set("_group_laststand", "melee", 0);
      downedplayer val::set("_group_laststand", "ignoreme", 1);
      downedplayer notify(#"self_revive_start");
      useweapon = undefined;

      if(downedplayer.var_5f87feddcabb8ed) {
        if(level.gametypebundle.var_2fd140faf0ba7b8f) {
          useweapon = level.gametypebundle.var_2fd140faf0ba7b8f;
        } else {
          downedplayer function_6885379789fd02bc();
          downedplayer thread pickups::playerplaygestureweaponanim("iw8_ges_plyr_self_revive_stim_pistol", 10);
        }

        downedplayer.var_c3ca6e1ab237a810 = 1;
        triggerent.inuse = 1;
      } else if(var_e6560ea297b06638) {
        useweapon = level.gametypebundle.var_f7284509ebf06d6;
      } else if(level.gametypebundle.var_2c44e241e79c2ae5) {
        useweapon = level.gametypebundle.var_2c44e241e79c2ae5;
      } else {
        downedplayer function_8889d5fcc0ae296();

        if(level.laststandselfreviveanim) {
          var_c1b519cd1c6832a0 = level.gametypebundle.var_ec6116c438de4090 ?? "iw8_ges_plyr_self_revive";
          downedplayer thread pickups::playerplaygestureweaponanim(var_c1b519cd1c6832a0, 10);
        }
      }

      if(useweapon) {
        if(!downedplayer hasweapon(useweapon)) {
          downedplayer inventory_utility::_giveweapon(useweapon, undefined, undefined, 0);
        }

        downedplayer switchtoweapon(useweapon);
      }

      downedplayer.isselfreviving = 1;
      downedplayer allowmovement(0);

      if(level.laststandselfreviveanim) {
        downedplayer allowfire(0);
      } else {
        downedplayer allowfire(1);
      }
    }

    if(!(downedplayer isonground() || downedplayer isswimming())) {
      break;
    }

    if(!isDefined(triggerent.userate)) {
      triggerent.userate = 0;
    }

    function_b6fc039c81a23fce(triggerent, 0, triggerent.curprogress + level.frameduration * triggerent.userate);
    triggerent.userate = 1;
    percentcomplete = triggerent.curprogress / triggerent.usetime;
    downedplayer function_2a6fde9dfe8639bc(undefined, percentcomplete, var_e6560ea297b06638);

    foreach(var_6a6d04449b311186 in [[level.gametypebundle.var_f7284509ebf06d6, 567], [level.gametypebundle.var_2fd140faf0ba7b8f, 1100], [level.gametypebundle.var_2c44e241e79c2ae5, 567]]) {
      if(!var_4de81bcd5b7a319a && var_6a6d04449b311186[0] && downedplayer hasweapon(var_6a6d04449b311186[0]) && triggerent.curprogress + var_6a6d04449b311186[1] >= triggerent.usetime) {
        var_4de81bcd5b7a319a = 1;
        downedplayer takeweapon(var_6a6d04449b311186[0]);
        downedplayer giveandfireoffhand(var_6a6d04449b311186[0]);
      }
    }

    if(triggerent.curprogress >= triggerent.usetime) {
      var_4f92b7bdfc95f850 = downedplayer getgestureviewmodel();

      if(arraycontains(var_4f92b7bdfc95f850, %"ges_equip_stim_self_revive")) {
        downedplayer stopgestureviewmodel(%"ges_equip_stim_self_revive");
      }

      if(arraycontains(var_4f92b7bdfc95f850, %"iw9_vm_ges_stimpistol_self_revive")) {
        downedplayer stopgestureviewmodel(%"iw9_vm_ges_stimpistol_self_revive");
      }

      if(isDefined(level.gametypebundle.var_ec6116c438de4090)) {
        downedplayer stopgestureviewmodel(level.gametypebundle.var_ec6116c438de4090);
      }

      if(!var_e6560ea297b06638) {
        if(downedplayer.var_5f87feddcabb8ed) {
          downedplayer thread[[utility::getsharedfunc(#"hash_a4d82011a2a333b3", #"onTake")]]();
        } else if(isDefined(level.removeselfrevivetoken)) {
          downedplayer[[level.removeselfrevivetoken]](1, 1);
        }
      }

      downedplayer utility::function_a9cdce367aa4fef5(#"hash_29a97a3a45b445e4", 2, #"death_or_disconnect");

      if(isDefined(level.gamemodebundle.var_c7b4ab329d482458) && soundexists(level.gamemodebundle.var_c7b4ab329d482458)) {
        downedplayer playlocalsound(level.gamemodebundle.var_c7b4ab329d482458);
      }

      var_4c243b175148586b = var_3aca24294d287bca ?? "last_stand_self_revive";
      downedplayer callback::callback(#"hash_1d25b1f60ee0c1b5", {
        #reason: var_4c243b175148586b
      });

      if(downedplayer.var_c1cc5d06d218d38e) {
        downedplayer utility::callsharedfunc(downedplayer.var_c1cc5d06d218d38e.ref, #"hash_7af14c40ee3152a3", 1);
      }

      downedplayer thread exit(var_4c243b175148586b);
      return;
    }

    waitframe();
  }

  if(downedplayer.var_c1cc5d06d218d38e) {
    downedplayer utility::callsharedfunc(downedplayer.var_c1cc5d06d218d38e.ref, #"hash_7af14c40ee3152a3", 0);
  }

  if(level.var_894cf9c132c87505) {
    updatesquadmemberlaststandreviveprogress(downedplayer, downedplayer, triggerent.curprogress, 1);
  }

  triggerent thread decayreviveprogress(0);
  selfrevivebuttonpresscleanup(var_e6560ea297b06638);
}

function function_77d6e5dd3afa0009(duration) {
  self notify(#"hash_415515cdc7931dc3");
  self endon(#"hash_415515cdc7931dc3");
  self.var_7d669fe7ba2f028f = 1;

  if(isDefined(duration)) {
    wait duration;
  } else {
    waitframe();
  }

  self.var_7d669fe7ba2f028f = 0;
  return true;
}

function private function_1d7c35bc34983a15(reviver) {
  if(isDefined(reviver)) {
    function_25a2e710b8054c1c(reviver);
    function_4809061347e8d7de(reviver);
    return;
  }

  self setclientomnvar("ui_reviver_id", self getentitynumber());
  function_7727fd17a0e3edc(16);
}

function private function_2a6fde9dfe8639bc(reviver, progress, var_edfe1b367c049945) {
  progress = clamp(progress, 0.01, 1);
  function_ca049c55ceacf84f(reviver ?? self, progress);

  if(isDefined(reviver)) {
    function_ca048955ceacce86(reviver, progress);
  } else if(var_edfe1b367c049945) {
    function_7727fd17a0e3edc(30);
  } else {
    function_7727fd17a0e3edc(16);
  }

  if(level.var_894cf9c132c87505) {
    updatesquadmemberlaststandreviveprogress(self, reviver ?? self, progress, 0);
  }
}

function private resetomnvars() {
  self setclientomnvar("ui_reviver_id", -1);
  function_7727fd17a0e3edc(0);
}

function private function_25a2e710b8054c1c(var_6bc526e564322ab9) {
  self setclientomnvar("ui_reviver_id", var_6bc526e564322ab9 getentitynumber());
  function_7727fd17a0e3edc(6);
}

function private function_ca049c55ceacf84f(var_6bc526e564322ab9, progress) {
  progress = clamp(progress, 0.01, 1);
  function_88f2cf43970c4a42(progress);
  callback::callback(#"hash_2f4476d05c5a28e6", {
    #progress: progress, #reviver: var_6bc526e564322ab9
  });
}

function private function_4809061347e8d7de(reviver) {
  if(isPlayer(reviver)) {
    reviver function_7727fd17a0e3edc(5);
  }
}

function private function_ca048955ceacce86(reviver, progress) {
  if(isPlayer(reviver)) {
    reviver function_88f2cf43970c4a42(progress);
  }
}

function private function_648891499d2e47a3(reviver) {
  if(isPlayer(reviver)) {
    reviver resetomnvars();
  }
}

function private function_96e527529c5dcd37() {
  return istrue(self.var_c3ca6e1ab237a810);
}

function private function_cc275a9fba9bf672() {
  self.var_c3ca6e1ab237a810 = 0;
  self stopgestureviewmodel("iw9_vm_ges_stimpistol_self_revive");
}

function private selfrevivebuttonpresscleanup(var_6161757f102a5fe3) {
  downedplayer = self.owner;

  if(!isDefined(downedplayer)) {
    return;
  }

  if(!downedplayer.isselfreviving) {
    return;
  }

  if(!downedplayer.beingrevived) {
    downedplayer resetomnvars();
    downedplayer allowmovement(1);
    downedplayer val::group_reset("laststand");
    downedplayer val::group_set("laststand", 0);
    downedplayer val::group_reset("laststand_disallows");
    downedplayer val::group_set("laststand_disallows", 1);
  }

  downedplayer allowfire(1);
  downedplayer function_c502142c8e38766d();

  if(isDefined(level.gametypebundle.var_ec6116c438de4090)) {
    downedplayer stopgestureviewmodel(level.gametypebundle.var_ec6116c438de4090);
  }

  var_4f92b7bdfc95f850 = downedplayer getgestureviewmodel();

  if(arraycontains(var_4f92b7bdfc95f850, %"ges_equip_stim_self_revive")) {
    downedplayer stopgestureviewmodel(%"ges_equip_stim_self_revive");
  }

  foreach(weapon in [level.gametypebundle.var_f7284509ebf06d6, level.gametypebundle.var_2c44e241e79c2ae5, level.gametypebundle.var_2fd140faf0ba7b8f]) {
    if(weapon && downedplayer hasweapon(weapon)) {
      downedplayer canceloffhands();
      downedplayer switchtoweapon(downedplayer.laststandweaponobj);
      break;
    }
  }

  if(level.laststandselfreviveanim) {
    downedplayer setlaststandselfreviving(0);
  }

  if(level.var_894cf9c132c87505) {
    downedplayer setplayerselfrevivingextrainfo(0);
  }

  downedplayer.isselfreviving = 0;
}

function private onrevive(var_7fd1dbb779d0c734, var_b2b5c6713127c937, reason = "none") {
  oldweaponobj = self.laststandoldweaponobj;
  var_8178b69fc70f6131 = self.maxhealth;
  self laststandrevive();
  self playsoundtoteam("npc_breath_revive", self.team, self, self);
  self playlocalsound("plr_breath_revive");
  self stoplocalsound("mvmt_heartbeat_plr_laststand");
  lower_message::setlowermessageomnvar("clear_lower_msg");
  self.fastcrouchspeedmod = 0;
  weapons::updatemovespeedscale();

  if(!level.gameended) {
    setplayerdownedextrainfo(0);

    if(reason != "health_chunk_revive") {
      damage_effects::onexitdeathsdoor(1);
    }
  }

  if(isDefined(self.laststandoutlineid)) {
    outline::outlinedisable(self.laststandoutlineid, self);
    self.laststandoutlineid = undefined;
  }

  self notify(#"laststand_revived");
  self.var_49304bdaae61fc63 = 1;
  laststandweapon = level.laststandweapon;

  if(laststandweapon != "none") {
    thread inventory_utility::domonitoredweaponswitch(oldweaponobj, 1);
  }

  thread function_cff5610aef553b5e();
  function_c26a7c4bf9ba9d98(self, "Revive Resync Attempt -- reason: " + reason + ", downedMax: " + var_8178b69fc70f6131 + ", defaultMaxHealth: " + (self.defaultmaxhealth ?? "undefined") + ", gscCurrentMaxBeforeResync: " + self.maxhealth + ", autoAdjustMaxHealth: " + getdvarint(@ "hash_794a59acd7c0c68f", 1));
  self.maxhealth = self.maxhealth;

  if(getdvarint(@ "hash_794a59acd7c0c68f", 1)) {
    if(isDefined(self.defaultmaxhealth)) {
      self.maxhealth = self.defaultmaxhealth;
    }
  }

  function_c26a7c4bf9ba9d98(self, "Revive Resync Result -- reason: " + reason + ", downedMax: " + var_8178b69fc70f6131 + ", defaultMaxHealth: " + (self.defaultmaxhealth ?? "undefined") + ", gscCurrentMaxAfterResync: " + self.maxhealth);

  if(player::function_73fe5f51164eb3ca(self)) {
    laststandrevivehealth = level.laststand_syringe_params.laststandrevivehealth;

    if(self.maxhealth < laststandrevivehealth) {
      self.maxhealth = laststandrevivehealth;
    }

    var_6404a65e0e8c65dd = laststandrevivehealth;

    if(var_6404a65e0e8c65dd > var_8178b69fc70f6131) {
      var_6404a65e0e8c65dd = var_8178b69fc70f6131;
    }

    function_c26a7c4bf9ba9d98(self, "Syringe Revive State -- reason: " + reason + ", downedMax: " + var_8178b69fc70f6131 + ", defaultMaxHealth: " + (self.defaultmaxhealth ?? "undefined") + ", currentMaxHealth: " + self.maxhealth + ", reviveHealth: " + laststandrevivehealth + ", safeHealth: " + var_6404a65e0e8c65dd);
    self.health = var_6404a65e0e8c65dd;
  } else if(!var_b2b5c6713127c937) {
    healthvalue = level.laststandrevivehealth;

    if(isDefined(self.laststandrevivehealth)) {
      healthvalue = self.laststandrevivehealth;
    }

    if(isDefined(self.var_b541f8c69a34639d)) {
      self.maxhealth = self.var_b541f8c69a34639d;
    }

    if(self.var_bb32c697bfd2450d.var_134bb5de38598223) {
      healthvalue = min(healthvalue + self.var_bb32c697bfd2450d.var_134bb5de38598223, self.maxhealth);
    }

    if(!getdvarint(@ "scr_player_laststandreviveretainhealth") || self.health < healthvalue) {
      self.health = healthvalue;
      naturalheal = getdvarint(@ "hash_5f6b9bbbb7545119", 1);
      playerhealth::forcehealthregen(self, naturalheal, undefined, {
        #var_97c708515ebd0b28: 1
      });
    }
  } else {
    self.health = self.maxhealth;
  }

  if(game_utility_mp::function_43d0b7eee27d70d(self) == "postgame") {
    assert(!level.intermission);
    gamelogic_mp::freezeplayerforroundend();
  }

  player::setbeingrevivedinternal(0);
  shellshock_utility_cpmp::_stopshellshock();

  if(var_7fd1dbb779d0c734 && level.allowselfrevive) {
    allowselfrevive(0);
  }

  self.defaultmaxhealth = undefined;
  challenges::function_f8bdac4d6cc2664f(self, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"hit"), "specialty_survivor", undefined);
  params = {
    #var_7a31cd6d73e2e170: var_b2b5c6713127c937, #selfrevive: var_7fd1dbb779d0c734, #reason: reason, #reviver: self.var_bb32c697bfd2450d, #victim: self
  };
  callback::callback(#"hash_8a9074faaf7b732f", params);
  self.var_bb32c697bfd2450d = undefined;
  self.laststanddowneddata = undefined;
  self.var_e988ab84618d4592 = undefined;
  self.var_9cf07436884eef22 = undefined;

  if(var_7fd1dbb779d0c734) {
    points::doscoreevent(#"field_last_stand_revive");
  }

  if(self.var_5629b291aa700093) {
    self.var_632993ff0d217e67 = 1;
  }
}

function private bleedout() {
  if(!isDefined(self)) {
    return;
  }

  if(isDefined(self.laststandattacker)) {
    self.laststandattacker thread rank::scoreeventpopup(#"kill_confirmed");
  }

  if(!isDefined(deathdata)) {
    deathdata = {};
  }

  deathdata.downedby = self.laststanddowneddata.attacker;
  deathdata.lastattacker = self.lastattacker;
  deathdata.victim = self;
  callback::callback(#"hash_1384af1e0796f01c", deathdata);

  if(self.var_b2b283c015cf3bd4) {
    self.var_b2b283c015cf3bd4 = undefined;
    return;
  }

  inflictor = undefined;

  if(isDefined(self.laststandattacker)) {
    inflictor = self.laststandattacker;
  } else if(isDefined(self.laststanddowneddata) && isDefined(self.laststanddowneddata.attacker)) {
    inflictor = self.laststanddowneddata.attacker;
  } else {
    inflictor = self;
  }

  if(level.var_62b49c3b2ec4111a) {
    damage::_suicide();
  } else {
    self dodamage(self.health + 1000, self.origin, self, inflictor, "MOD_TRIGGER_HURT", makeweapon(level.laststandweapon), "none");
  }

  survivorondeath(self.laststandattacker);
}

function private ondeath(deathdata) {
  if(!isDefined(self)) {
    return;
  }

  function_30a352a0f8de3f3d(0);

  if(isDefined(self.laststandattacker) && isDefined(self.perks["specialty_survivor"])) {
    survivorondeath(self.laststandattacker);
  }

  if(!isDefined(deathdata)) {
    deathdata = {};
  }

  deathdata.downedby = self.laststanddowneddata.attacker;
  deathdata.lastattacker = self.lastattacker;
  deathdata.victim = self;
  callback::callback(#"hash_71d665c8900d8802", deathdata);

  if(isDefined(level.gamemodebundle.var_51d4698eef52d713) && soundexists(level.gamemodebundle.var_51d4698eef52d713)) {
    self playlocalsound(level.gamemodebundle.var_51d4698eef52d713);
  }

  dropcarryobject();
}

function private dropcarryobject() {
  if(isDefined(self.carryobject)) {
    self.carryobject thread gameobjects::setdropped();
  }
}

function private revivesetup() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(level.gametypebundle.var_beecd443c84bb043) {
    reviveent = spawnscriptable(level.gametypebundle.var_beecd443c84bb043, self.origin);
    reviveent utility::scriptable_setparententity(self);
  } else {
    reviveent = spawn("script_model", self.origin);
    reviveent setModel("tag_origin");
  }

  self.var_8bec82459b31fc31 = reviveent;
  team = self.team;

  if(!level.gametypebundle.var_beecd443c84bb043) {
    reviveent.origin = self.origin + (0, 0, 20);
    reviveent linkTo(self);
  }

  reviveent.owner = self;
  reviveent.inuse = 0;
  reviveent.id = "laststand_reviver";
  reviveent.trigger = spawnStruct();
  reviveent.trigger.owner = self;
  reviveent.trigger.id = "laststand_reviver";
  reviveent.trigger.targetname = "revive_trigger";

  if(level.teambased && !level.var_55e4db63d87c12c1) {
    if(level.gametypebundle.var_beecd443c84bb043) {
      reviveent setscriptablepartstate("laststand", "usable");

      if(level.var_34882926662de79c) {
        reviveent setscriptablepartstate("drag_enemy", "usable");
      }
    } else {
      reviveent makeusable();
      function_31682488e2e93c93(reviveent);
    }
  }

  function_c33e886a836f5aea(reviveent, self);

  if(level.var_55e4db63d87c12c1) {
    reviveent.var_fa12d870598205f2 = spawn("trigger_radius", self.origin, 0, level.var_92b9a0cbf749d8c6, level.var_3c7a3634fcc7331b);
    reviveent.var_fa12d870598205f2 enablelinkTo();
    reviveent.var_fa12d870598205f2 linkTo(self);
    reviveent thread proximityrevivethink(team);
    reviveent thread function_c0d40067fd405f4a();
  } else {
    reviveent thread function_e6ca3b885527ace();
    reviveent thread revivetriggerthink(team);
  }

  if(getdvarint(@ "hash_7a493092f8a1c04c", 0) && getdvarint(@ "hash_ddd02929770fcc8c", 0) || player::function_73fe5f51164eb3ca(self)) {
    thread secondwindthink();
  }

  self.laststandreviveent = reviveent;

  if(level.var_efa66bf4df7d06c3) {
    if(level.gametypebundle.var_beecd443c84bb043) {
      self.laststandreviveent setscriptablepartstate("laststand", "off");

      if(level.var_34882926662de79c) {
        self.laststandreviveent setscriptablepartstate("drag_enemy", "off");
      }
    } else {
      self.laststandreviveent setusableenabled(0);
    }
  }

  if(level.gametypebundle.var_beecd443c84bb043) {
    entnum = reviveent.index;
  } else {
    entnum = reviveent getentitynumber();
  }

  level.laststandreviveents[entnum] = reviveent;
  reviveent thread function_cbd040befb7733af();
  thread function_f192de563464139c();

  if(function_aab0a23ef041d1f9()) {
    reviveent thread selfrevivethink();
  }

  function_c26a7c4bf9ba9d98(self, "Revive Setup");
}

function private function_31682488e2e93c93(reviveent) {
  assert(isDefined(reviveent));
  reviveent setCursorHint("HINT_NOICON");
  reviveent setusehideprogressbar(1);
  reviveent setuseholdduration("duration_none");
  reviveent setHintString(&"mp/laststand_revive_use");
  reviveent setusepriority(-3);
  reviveent sethintdisplayfov(90);
  reviveent setusefov(90);

  if(utility::callsharedfunc(#"interrogate", #"hash_6808d0b902e1f13d") && !isDefined(reviveent.headiconon) && !isDefined(reviveent.headiconoff)) {
    reviveent.headiconon = entityheadicons::setheadicon_singleimage([], "hud_icon_interrogation", 16, 0, 800, 100, undefined, 1, 1);
    reviveent.headiconoff = entityheadicons::setheadicon_singleimage([], "hud_icon_interrogation_active", 16, 0, 800, 100, undefined, 1, 1);
    setheadiconteam(reviveent.headiconon, reviveent.trigger.owner.team);
  }
}

function function_cff5610aef553b5e() {
  self notify(#"hash_9d2d22b7d61d9a4b");
  self endon(#"hash_9d2d22b7d61d9a4b");

  if(!utility::level_supports_ai() || !isDefined(level.var_5f302c2ba0dcf24f) || level.var_5f302c2ba0dcf24f <= 0) {
    return;
  }

  self endon(#"death_or_disconnect");
  utility::function_6f8a0dfa37023879(0);
  val::set("laststand_ignore", "dontmeleeme", 1);
  wait level.var_5f302c2ba0dcf24f;
  utility::function_6f8a0dfa37023879(1);
  val::reset("laststand_ignore", "dontmeleeme");
}

function function_da2b8eafac133316(deathdata) {
  victim = deathdata.victim;

  if(level.gamemodebundle.var_2fc669d4ccb1f63e && isDefined(victim.attackers)) {
    foreach(attacker in victim.attackers) {
      if(attacker.inlaststand) {
        attacker thread onlaststandkillenemy(deathdata);
      }
    }

    return;
  }

  if(isDefined(deathdata.attacker) && deathdata.attacker.inlaststand) {
    deathdata.attacker thread onlaststandkillenemy(deathdata);
  }
}

function secondwindthink() {
  downedplayer = self;
  downedplayer endon(#"death_or_disconnect");
  downedplayer endon(#"last_stand_exit");
  level endon(#"game_ended");
  starttimems = gettime();

  while(true) {
    downedplayer waittill(#"hash_ff482b4fc595cbb7", evictim, einflictor, objweapon, meansofdeath, weaponname, laststandmeansofdeath, laststandweaponname, attackermismatch, bsuicide);

    if(player::function_73fe5f51164eb3ca(downedplayer)) {
      laststandweapon = self[[level.laststand_syringe_params.laststandweaponcallback]]();

      if(laststandweapon === objweapon) {
        break;
      }

      continue;
    }

    if(!attackermismatch) {
      break;
    }
  }

  assert(downedplayer.inlaststand);
  var_27d4a3941580b2e4 = evictim.laststandattacker;

  if(!isDefined(var_27d4a3941580b2e4)) {
    var_27d4a3941580b2e4 = evictim;
  }

  var_8bdbcd3d7da5ab82 = isDefined(var_27d4a3941580b2e4) && var_27d4a3941580b2e4 != downedplayer;
  var_52b8bcac39b24683 = attackermismatch;
  bbledout = bsuicide || isDefined(einflictor) && einflictor getentitynumber() == worldentnumber();
  var_70cec376cef55e66 = gettime() - starttimems;
  var_b717015fd4296ea6 = float(var_70cec376cef55e66 / 1000);
  params = {
    #var_b717015fd4296ea6: var_b717015fd4296ea6, #bbledout: bbledout, #var_52b8bcac39b24683: var_52b8bcac39b24683, #var_8bdbcd3d7da5ab82: var_8bdbcd3d7da5ab82, #laststandweaponname: laststandweaponname, #laststandmeansofdeath: laststandmeansofdeath, #weaponname: weaponname, #meansofdeath: meansofdeath, #var_27d4a3941580b2e4: var_27d4a3941580b2e4, #evictim: evictim
  };
  downedplayer callback::callback(#"hash_d4e35c0ab858b283", params);
  playersonteam = teams::getteamdata(downedplayer.team, "players");

  foreach(player in playersonteam) {
    if(player != downedplayer && isalive(player)) {
      player thread hud_message::showsplash("br_teammate_second_wind", undefined, downedplayer);
    }
  }

  downedplayer thread exit("last_stand_self_revive");
}

function private onlaststandkillenemy(deathdata, laststandmeansofdeath, laststandweaponobj) {
  evictim = deathdata.victim;
  einflictor = deathdata.inflictor;
  objweapon = deathdata.objweapon;
  meansofdeath = deathdata.meansofdeath;
  weaponname = deathdata.weaponfullstring;
  attackermismatch = deathdata.attacker != self;
  bsuicide = istrue(deathdata.assistedsuicide);
  laststandweaponname = undefined;

  if(isDefined(laststandweaponobj)) {
    laststandweaponname = getcompleteweaponname(laststandweaponobj);
  }

  self notify(#"hash_ff482b4fc595cbb7", evictim, einflictor, objweapon, meansofdeath, weaponname, laststandmeansofdeath, laststandweaponname, attackermismatch, bsuicide);
}

function private function_cbd040befb7733af() {
  level endon(#"game_ended");

  if(level.gametypebundle.var_beecd443c84bb043) {
    entnum = self.index;
  } else {
    entnum = self getentitynumber();
  }

  self.owner utility::waittill_any("death_or_disconnect", "laststand_revived");
  level.laststandreviveents[entnum] = undefined;
}

function private updateusablebyteam(team) {
  function_4d99c68b969d3ec0();

  foreach(player in level.players) {
    if(player_utility::isfriendly(team, player) && player != self.owner) {
      function_868823d2f6a204d2(self, player);
      continue;
    }

    function_9199954e53abe5f(self, player);
  }

  function_c26a7c4bf9ba9d98(self.owner, "Updated team usability for team " + team);
}

function private function_e6ca3b885527ace() {
  self notify(#"hash_69691c61d7d193e1");
  self endon(#"hash_69691c61d7d193e1");
  self endon(#"death");
  self.owner endon(#"last_stand_exit");

  while(true) {
    updateusablebyteam(self.owner.team);
    function_b2d952f604f64ec8();
    self.owner utility::waittill_any("joined_team", "refresh_revives");
  }
}

function private function_b2d952f604f64ec8() {
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"gametype"][#"hash_d0478e891f1b7f12"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](self);
  }
}

function function_868823d2f6a204d2(var_340e80a71e910920, player) {
  if(level.gametypebundle.var_beecd443c84bb043) {
    var_340e80a71e910920 enablescriptablepartplayeruse("laststand", player);

    if(level.var_34882926662de79c) {
      var_340e80a71e910920 disablescriptablepartplayeruse("drag_enemy", player);
    }
  } else {
    var_340e80a71e910920 enableplayeruse(player);
  }

  function_c26a7c4bf9ba9d98(var_340e80a71e910920.owner, "Enabling revive entity use for player " + player.name);
}

function function_9199954e53abe5f(var_340e80a71e910920, player) {
  if(level.gametypebundle.var_beecd443c84bb043) {
    var_340e80a71e910920 disablescriptablepartplayeruse("laststand", player);

    if(level.var_34882926662de79c) {
      var_340e80a71e910920 enablescriptablepartplayeruse("drag_enemy", player);
    }

    return;
  }

  var_340e80a71e910920 disableplayeruse(player);
}

function function_ab17e316019897ca() {
  if(!isDefined(self)) {
    return false;
  }

  if(!self isonground() && !self isswimming()) {
    return false;
  }

  if(self isdiving()) {
    return false;
  }

  return true;
}

function function_22cc237617ddda56(revivee) {
  if(!isDefined(revivee)) {
    return false;
  }

  if(!isDefined(self)) {
    return false;
  }

  return self useButtonPressed() || self.var_73fc3c02a3004c94 || revivee.var_885f2644ce3eb19e || self.var_ca5395c82bface3c || revivee.var_85e846fdb8674638 || revivee.var_26d9e22abfa6be43;
}

function private function_6aa666d855e5c1a9(instance, part, state, player, bautouse, usestring) {
  instance notify(#"trigger", player, 1);
}

function private function_a3617bdebbe3ea9f(instance, part, state, player, bautouse, usestring) {
  instance notify(#"trigger", player);
}

function private revivetriggerthink(team) {
  self.owner endon(#"last_stand_exit");
  self.owner endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger", reviver, var_e0fcf3098be2abda);

    if(!level.var_34882926662de79c) {
      var_e0fcf3098be2abda = 0;
    }

    function_c26a7c4bf9ba9d98(self.owner, "Revive Entity Triggered");

    reviver notify(#"hash_e1ca0418f57dd9e3");

    if(self.owner.var_c3ca6e1ab237a810) {
      continue;
    }

    if(reviver.team != self.owner.team && !self.skipteamchecks && !var_e0fcf3098be2abda) {
      continue;
    }

    if(!reviver val::get("allow_revive_teammate")) {
      function_c26a7c4bf9ba9d98(self.owner, "Cancelled revive because VAL_ALLOW_REVIVE_TEAMMATE is false");
      continue;
    }

    if(self.owner.var_378691f0603feecf || reviver.var_a4b2552b9d71144f) {
      function_c26a7c4bf9ba9d98(self.owner, "Cancelled revive because the user is being interrogated");
      continue;
    }

    if(isactor(reviver) || isPlayer(reviver)) {
      revivermover = reviver getmovingplatformparent();
    }

    if(isactor(self.owner) || isPlayer(self.owner)) {
      reviveemover = self.owner getmovingplatformparent();
    }

    onmover = isDefined(revivermover) || isDefined(reviveemover);

    if(onmover && !trace::ray_trace_detail_passed(reviver getEye(), self.origin + (0, 0, 20), [reviver, self.owner], trace::create_contents(1, 0, 0, 0, 0, 1))) {
      if(isPlayer(reviver)) {
        reviver hud_message::showerrormessage(%"mp/revive_blocked");
      }

      continue;
    }

    if(isDefined(self.var_fc2c12f6a236b9db)) {
      var_fc2c12f6a236b9db = self.var_fc2c12f6a236b9db;
    }

    while(reviver function_22cc237617ddda56(self.owner) && !reviver function_ab17e316019897ca()) {
      waitframe();
    }

    var_28fd2832030be6ac = 0;

    if(utility::issharedfuncdefined(#"hash_a4d82011a2a333b3", #"hash_c646f570f2930be5")) {
      var_28fd2832030be6ac = self.owner[[utility::getsharedfunc(#"hash_a4d82011a2a333b3", #"hash_c646f570f2930be5")]]();
    }

    if(reviver.insertingarmorplate && !var_28fd2832030be6ac) {
      reviver notify(#"try_armor_cancel", "last_stand_reviver_start");

      while(reviver.insertingarmorplate && reviver function_22cc237617ddda56(self.owner)) {
        waitframe();
      }
    }

    var_f044f2f1e4f710f = isDefined(reviver) && reviver getcurrentweapon().basenamehash == level.var_19a48e23e837ab98;

    if(var_f044f2f1e4f710f && reviver isswitchingweapon()) {
      while(var_f044f2f1e4f710f && isDefined(reviver) && reviver isswitchingweapon() && reviver function_22cc237617ddda56(self.owner)) {
        waitframe();
        var_f044f2f1e4f710f = isDefined(reviver) && reviver getcurrentweapon().basenamehash == level.var_19a48e23e837ab98;
      }
    }

    if(!reviver function_22cc237617ddda56(self.owner)) {
      function_c26a7c4bf9ba9d98(self.owner, "Cancelled revive because the use button state is invalid");
      continue;
    }

    if(var_f044f2f1e4f710f) {
      if(!reviver utility::callsharedfunc(#"hash_f83d1f091b9a1e8e", #"hash_c6d5e8291138d06f", self.owner)) {
        continue;
      }

      self.owner thread exit("last_stand_revived", reviver);
      continue;
    }

    if(!isDefined(reviver.var_4d17c5af032d909a)) {
      reviver.var_4d17c5af032d909a = 0;
    }

    var_268854c98735f699 = function_b5502c5e2119ad7f(reviver, var_28fd2832030be6ac);

    if(var_268854c98735f699) {
      var_ce09e5fbebf1ae9 = reviver setstance("crouch", 0, 0);

      if(!var_ce09e5fbebf1ae9) {
        reviver.var_4d17c5af032d909a = 1;
        var_268854c98735f699 = 0;

        if(var_e0fcf3098be2abda) {
          continue;
        }
      }
    }

    self.owner player::setbeingrevivedinternal(1);
    self.owner callback::callback(#"hash_10f8de150ae73452", {
      #reviver: reviver
    });
    reviver callback::callback(#"hash_4cd04b297f3576a", {
      #revivee: self.owner
    });
    function_c26a7c4bf9ba9d98(self.owner, "Revive Start");

    if(isDefined(level.gamemodebundle.var_87d8541321f8aa72) && soundexists(level.gamemodebundle.var_87d8541321f8aa72)) {
      self.owner playlocalsound(level.gamemodebundle.var_87d8541321f8aa72);
    }

    if(!var_28fd2832030be6ac && !var_268854c98735f699) {
      reviver thread teamrevive::function_9aa67ac84cd92dc7(self.owner.origin);
    }

    self.owner function_a972f0e70d85b369();

    if(level.gametypebundle.var_beecd443c84bb043) {
      self setscriptablepartstate("laststand", "off");

      if(level.var_34882926662de79c) {
        self setscriptablepartstate("drag_enemy", "off");
      }
    } else {
      self makeunusable();
    }

    if(isPlayer(reviver) && reviver usingtouch()) {
      reviver function_6fde12b889a1f3f8(&"mp/laststand_revive_use");
    }

    if(isPlayer(reviver)) {
      reviver setlaststandreviving(1, var_28fd2832030be6ac);
    }

    reviver function_337aa8851af4f236(self.owner);

    if(isDefined(self.owner.perks["specialty_survivor"])) {
      self.owner namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_survivor");
    }

    reviver utility::callsharedfunc(#"hash_9029b3d3fbeda72", #"hash_688f5b29fcf2efb2", self.owner, &function_90d749febff3150);

    if(reviver && !var_28fd2832030be6ac && !reviver.usingremoterevive && !self.owner.var_885f2644ce3eb19e) {
      reviver thread switchtoteammatereviveweapon(self.owner, undefined, var_e0fcf3098be2abda, var_268854c98735f699);
    }

    if(level.var_894cf9c132c87505) {
      self.owner setplayerbeingrevivedextrainfo(1);
    }

    useholdthink(reviver, var_fc2c12f6a236b9db, var_e0fcf3098be2abda);
    waittillframeend();
  }
}

function proximityrevivethink(team) {
  self notify(#"hash_1a53bdb71818b481");
  self endon(#"hash_1a53bdb71818b481");
  revivee = self.owner;
  revivee endon(#"last_stand_exit");
  revivee endon(#"disconnect");
  level endon(#"game_ended");
  function_b6fc039c81a23fce(self, 1, function_21539f7d3fd7080a(self, 1));
  self.usetime = level.laststandrevivetimer * 1000;
  self.usetime *= revivee function_ef7bc47aca6f1c51(1, 0);
  var_162f3511e2fcd791 = 0;
  var_26dacdf8ae5f50a1 = [];
  var_6bc526e564322ab9 = undefined;
  friendlies = teams::getteamdata(team, "players");

  while(true) {
    var_b1c6244f2f0b2a94 = [];

    foreach(player in friendlies) {
      if(player == revivee) {
        continue;
      }

      if(!isalive(player) || player.team != team || player.inlaststand) {
        continue;
      }

      if(player istouching(self.var_fa12d870598205f2)) {
        var_b1c6244f2f0b2a94[var_b1c6244f2f0b2a94.size] = player;
      }
    }

    if(var_b1c6244f2f0b2a94.size > 0) {
      if(!isalive(var_6bc526e564322ab9) || !arraycontains(var_b1c6244f2f0b2a94, var_6bc526e564322ab9)) {
        var_6bc526e564322ab9 = var_b1c6244f2f0b2a94[0];
      }

      foreach(prev in var_26dacdf8ae5f50a1) {
        if(!arraycontains(var_b1c6244f2f0b2a94, prev)) {
          function_648891499d2e47a3(prev);
        }
      }

      if(!var_162f3511e2fcd791) {
        revivee player::setbeingrevivedinternal(1);
        revivee function_25a2e710b8054c1c(var_6bc526e564322ab9);

        foreach(reviver in var_b1c6244f2f0b2a94) {
          revivee function_4809061347e8d7de(reviver);
        }

        revivee function_a972f0e70d85b369();
        var_162f3511e2fcd791 = 1;
      } else {
        foreach(reviver in var_b1c6244f2f0b2a94) {
          if(!arraycontains(var_26dacdf8ae5f50a1, reviver)) {
            revivee function_4809061347e8d7de(reviver);
          }
        }
      }

      var_1bb4996deed5edc1 = level.var_8a6748b072b9c6c4;

      if(var_1bb4996deed5edc1 > 0 && var_b1c6244f2f0b2a94.size > 1) {
        var_1bb4996deed5edc1 *= var_b1c6244f2f0b2a94.size;
      }

      function_b6fc039c81a23fce(self, 1, self.curprogress + level.frameduration * var_1bb4996deed5edc1);
      var_95637ef67d14b8a8 = self.curprogress / self.usetime;
      revivee function_25a2e710b8054c1c(var_6bc526e564322ab9);
      revivee function_ca049c55ceacf84f(var_6bc526e564322ab9, var_95637ef67d14b8a8);

      foreach(reviver in var_b1c6244f2f0b2a94) {
        revivee function_ca048955ceacce86(reviver, var_95637ef67d14b8a8);
      }

      if(self.curprogress >= self.usetime) {
        revivee function_2dc568e2b533cb5d(revivee, var_6bc526e564322ab9, var_b1c6244f2f0b2a94);
        return;
      }

      var_26dacdf8ae5f50a1 = var_b1c6244f2f0b2a94;
    } else if(var_162f3511e2fcd791) {
      foreach(prev in var_26dacdf8ae5f50a1) {
        function_648891499d2e47a3(prev);
      }

      var_26dacdf8ae5f50a1 = [];
      var_6bc526e564322ab9 = undefined;
      revivee player::setbeingrevivedinternal(0);
      revivee resetomnvars();
      revivee val::group_reset("laststand_being_revived");
      revivee val::group_reset("laststand_being_revived_disallows");
      revivee.var_3ded14e19d81ef7e = undefined;
      var_162f3511e2fcd791 = 0;
    }

    waitframe();
  }
}

function private function_2dc568e2b533cb5d(revivee, var_6bc526e564322ab9, var_b1c6244f2f0b2a94) {
  foreach(reviver in var_b1c6244f2f0b2a94) {
    function_648891499d2e47a3(reviver);
  }

  if(var_6bc526e564322ab9 namespace_9d055687ffe7a8f4::function_944c6d9098e40dfb(revivee)) {
    var_6bc526e564322ab9 thread namespace_9f83e1fc3fb8a496::function_383cde919fd850c4("teamRevive", 2);
  }

  var_6bc526e564322ab9 callback::callback(#"hash_399a5fbd0e29ab64", {
    #revivee: revivee
  });

  if(var_6bc526e564322ab9.team == revivee.team) {
    var_6bc526e564322ab9 thread points::doscoreevent(#"reviver");
  }

  if(revivee.team == var_6bc526e564322ab9.team) {
    revivee thread rank::scoreeventpopup(#"revived");
  }

  revivee player::setbeingrevivedinternal(0);
  revivee resetomnvars();
  revivee val::group_reset("laststand_being_revived");
  revivee val::group_reset("laststand_being_revived_disallows");
  revivee.var_3ded14e19d81ef7e = undefined;
  params = {
    #result: "proximity_think_success", #reviver: var_6bc526e564322ab9
  };
  revivee callback::callback(#"hash_bca297ef8a461ca2", params);
  revivee.var_cc6476ac60a4ec2f = var_b1c6244f2f0b2a94;
  revivee thread exit("last_stand_revived", var_6bc526e564322ab9);
}

function private function_c0d40067fd405f4a() {
  self.owner utility::waittill_any("last_stand_exit", "death_or_disconnect");

  if(isDefined(self.var_fa12d870598205f2)) {
    self.var_fa12d870598205f2 delete();
    self.var_fa12d870598205f2 = undefined;
  }
}

function switchtoteammatereviveweapon(revivee, interrogation = 0, var_e0fcf3098be2abda = 0, var_268854c98735f699 = 0) {
  reviver = self;
  reviver endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(var_e0fcf3098be2abda) {
    reviver endon(#"hash_1878f568325c9cf7");

    while(reviver isgestureplaying()) {
      waitframe();
    }

    reviver forceplaygestureviewmodel("vm_ges_loot_container");
    return;
  } else if(var_268854c98735f699) {
    weaponobj = makeweapon("rex_me_teammate_drag_revive_shot_mp");
  } else if(interrogation) {
    weaponobj = makeweapon("interrogation_tools_mp");
  } else if(isDefined(self.perks["specialty_rally_point"])) {
    weaponobj = makeweapon(level.perkbundles["specialty_rally_point"].var_7ff470aa9ed5af31);
  } else {
    weaponobj = makeweapon(level.var_99884af80074e803);
  }

  reviver.var_7f69e029a144815e = weaponobj;
  reviver loadweaponsforplayer([weaponobj], 1);

  if(!reviver.var_1419a84d4c35f5d5) {
    reviver inventory_utility::_giveweapon(weaponobj, 0, 0, 0);
  }

  if(!reviver.var_1419a84d4c35f5d5) {
    inventory_utility::domonitoredweaponswitch(weaponobj, isbot(reviver), 1);
  }

  if(isDefined(reviver.var_1419a84d4c35f5d5)) {
    reviver.var_1419a84d4c35f5d5 = undefined;
  }
}

function private function_3ebb0a7a067d94c4() {
  currentweapon = self.lastdroppableweaponobj;

  if(self.super) {
    superinfo = supers_mp::getcurrentsuper(self.super.slot);

    if(superinfo.staticdata.var_99afe05c38b6392c) {
      currentweapon = self.super.var_7ef7600ff6978d76;
    }
  }

  return currentweapon;
}

function function_359bd937925a2e1d(weaponobj, restorelastweapon) {
  reviver = self;
  reviver endon(#"disconnect");
  level endon(#"game_ended");
  reviver notify(#"hash_1878f568325c9cf7");

  if(level.var_34882926662de79c && reviver isgestureplaying("vm_ges_loot_container")) {
    reviver stopgestureviewmodel("vm_ges_loot_container", 0.3);
    return;
  }

  if(level.var_8cf3d608117ef48e) {
    reviver[[level.var_8cf3d608117ef48e]](weaponobj, restorelastweapon);
    return;
  }

  if(level.gametypebundle.var_7847b88904f87324) {
    if(reviver hasweapon(weaponobj) && reviver gethighpriorityweapon() == weaponobj) {
      reviver clearhighpriorityweapon(weaponobj);
    }
  } else if(self hasweapon(weaponobj)) {
    if(reviver inventory_utility::isswitchingtoweaponwithmonitoring(weaponobj)) {
      reviver inventory_utility::abortmonitoredweaponswitch(weaponobj);
    } else {
      reviver inventory_utility::_takeweapon(weaponobj);
    }
  }

  if(restorelastweapon) {
    weapontoswitch = reviver function_3ebb0a7a067d94c4();
    reviver inventory_utility::domonitoredweaponswitch(weapontoswitch, isbot(reviver));
    currentweapon = reviver getcurrentweapon();

    if(currentweapon.basename == "none") {
      reviver inventory_utility::forcevalidweapon();
    }
  }

  if(level.gametypebundle.var_7847b88904f87324) {
    while(reviver getcurrentweapon() == weaponobj) {
      waitframe();
    }

    reviver takeweapon(weaponobj);
  }
}

function private function_f192de563464139c() {
  revivee = self;

  if(!isPlayer(revivee)) {
    return;
  }

  if(!isbrgamemode()) {
    return;
  }

  var_481e489ce1afebac = getdvarint(@ "hash_fa3a2702c11c396c", 0) == 1;

  if(!var_481e489ce1afebac) {
    return;
  }

  revivee endon(#"death_or_disconnect");
  revivee endon(#"last_stand_exit");

  if(!isai(revivee)) {
    revivee notifyonplayercommand("stanceChangePressed", "+stancedown");
    revivee notifyonplayercommand("stanceChangePressed", "+movedown");
    revivee notifyonplayercommand("stanceChangePressed", "+prone");
    revivee notifyonplayercommand("stanceChangePressed", "+stance");
    revivee notifyonplayercommand("stanceChangePressed", "+togglecrouch");
    revivee notifyonplayercommand("stanceChangeReleased", "-stancedown");
    revivee notifyonplayercommand("stanceChangeReleased", "-movedown");
    revivee notifyonplayercommand("stanceChangeReleased", "-prone");
    revivee notifyonplayercommand("stanceChangeReleased", "-stance");
    revivee notifyonplayercommand("stanceChangeReleased", "-togglecrouch");
  }

  for(;;) {
    revivee waittill(#"stanceChangePressed");
    timestarted = gettime();
    revivee waittill(#"stanceChangeReleased");
    durationheld = gettime() - timestarted;
    tap_threshold = 350;

    if(durationheld < tap_threshold) {
      function_e1a759d2125d835a(revivee);
    }
  }
}

function private function_e1a759d2125d835a(revivee) {
  revivee.var_37064d2e7bfab77c = !revivee.var_37064d2e7bfab77c;
  willprone = istrue(revivee.var_37064d2e7bfab77c);
  stancetext = willprone ? % "mp_br_ingame/will_revive_into_prone" : % "mp_br_ingame/will_revive_into_crouch";
  revivee hud_message::showerrormessage(stancetext);
}

function private function_6f62cb98d5e9b776() {
  self endon(#"death_or_disconnect");

  if(!isbrgamemode()) {
    return;
  }

  val::set("laststand", "offhand_secondary_weapons", 0);

  while(self isthrowingbackgrenade()) {
    self.var_7f11590a9240bfb5 = 1;
    self giveandfireoffhand("rock_mp");
    wait 1;
  }

  val::set("laststand", "offhand_secondary_weapons", 1);
}

function private function_7ee2bc98c2a16455() {
  self endon(#"death_or_disconnect");
  waitframe();
  function_4cc4db36852a8494();
}

function private function_4cc4db36852a8494() {
  if(!isDefined(level.gamemodebundle)) {
    self setstance("stand");
    return;
  }

  var_a4f7e55cfe3459e2 = level.gamemodebundle.var_48ba75867c5a20d2 ?? "NONE";

  var_157e62fabf276296 = getDvar(@ "hash_6362ce5499b7fb6f");

  if(isDefined(var_157e62fabf276296)) {
    var_a4f7e55cfe3459e2 = var_157e62fabf276296;
  }

  switch (var_a4f7e55cfe3459e2) {
    case #"hash_b5d4f2ac1b263b63":
      self setstance("stand");
      break;
    case #"hash_a8f9e4a698fa0eeb":
      self setstance("crouch");
      break;
    case #"hash_e85597ec7477d565":
      self setstance("prone");
      break;
    default:
      break;
  }
}

function decayreviveprogress(var_e8603b7701237878 = 1) {
  self.owner endon(#"last_stand_exit");
  self.owner endon(#"disconnect");
  self endon(#"hash_be49f7d04abd5152");
  self endon(#"death");
  level endon(#"game_ended");
  decayscale = level.laststandrevivedecayscale;
  function_b6fc039c81a23fce(self, var_e8603b7701237878, function_21539f7d3fd7080a(self, var_e8603b7701237878));

  if(decayscale <= 0) {
    return;
  }

  if(isDefined(self.lastvaliduser) && self.lastvaliduser function_22cc237617ddda56(self.owner)) {
    return;
  }

  function_b6fc039c81a23fce(self, var_e8603b7701237878, max(0, self.curprogress - (level.gametypebundle.var_641dd8c66b2ebede ?? 0) * 1000));

  while(true) {
    function_b6fc039c81a23fce(self, var_e8603b7701237878, self.curprogress - level.frameduration * decayscale);

    if(self.curprogress <= 0) {
      function_b6fc039c81a23fce(self, var_e8603b7701237878, 0);
      return;
    }

    waitframe();
  }
}

function private function_ef7bc47aca6f1c51(var_1fbcda1929575474, var_e52f502c898fe6eb, reviver) {
  revivee = self;
  var_5a846ccafe2f0f61 = [];
  var_5a846ccafe2f0f61[var_5a846ccafe2f0f61.size] = 1;

  if(var_1fbcda1929575474 && !level.var_538711d192c11c84) {
    if(isDefined(revivee.perks["specialty_medic"])) {
      var_5a846ccafe2f0f61[var_5a846ccafe2f0f61.size] = 0.5;
    }

    if(isDefined(revivee.perks["specialty_25_percent_faster_revive"])) {
      var_5a846ccafe2f0f61[var_5a846ccafe2f0f61.size] = 0.75;
    }

    if(revivee utility::ent_flag("dark_flare_active") && isDefined(revivee.var_16a6377471fb6976)) {
      var_5a846ccafe2f0f61[var_5a846ccafe2f0f61.size] = revivee.var_16a6377471fb6976;
    }

    if(isDefined(revivee.var_a12ec60b3cfebf6b)) {
      var_5a846ccafe2f0f61[var_5a846ccafe2f0f61.size] = revivee.var_a12ec60b3cfebf6b;
    }
  }

  if(var_e52f502c898fe6eb) {
    if(isPlayer(reviver) && isDefined(reviver.perks["specialty_fast_reviver_25"])) {
      var_5a846ccafe2f0f61[var_5a846ccafe2f0f61.size] = 0.75;
      reviver setclientomnvar("ui_perk_fast_reviver_25", 1);
      revivee setclientomnvar("ui_perk_fast_reviver_25", 1);
    }

    if(isDefined(reviver.perks["specialty_medic"])) {
      var_5a846ccafe2f0f61[var_5a846ccafe2f0f61.size] = 0.5;
    }

    if(isDefined(reviver.perks["specialty_25_percent_faster_revive"])) {
      var_5a846ccafe2f0f61[var_5a846ccafe2f0f61.size] = 0.75;
    }

    if(reviver utility::ent_flag("dark_flare_active") && isDefined(reviver.var_16a6377471fb6976)) {
      var_5a846ccafe2f0f61[var_5a846ccafe2f0f61.size] = reviver.var_16a6377471fb6976;
    }

    if(isDefined(reviver.var_a12ec60b3cfebf6b)) {
      var_5a846ccafe2f0f61[var_5a846ccafe2f0f61.size] = reviver.var_a12ec60b3cfebf6b;
    }
  }

  var_5a846ccafe2f0f61 = arraysort(var_5a846ccafe2f0f61);
  return var_5a846ccafe2f0f61[0];
}

function private useholdthink(reviver, var_fc2c12f6a236b9db, var_e0fcf3098be2abda = 0) {
  revivee = self.owner;
  level endon(#"game_ended");
  revivee endon(#"death_or_disconnect");
  revivee endon(#"last_stand_exit");
  self.lastvaliduser = reviver;
  var_28fd2832030be6ac = 0;

  if(utility::issharedfuncdefined(#"hash_a4d82011a2a333b3", #"hash_c646f570f2930be5")) {
    var_28fd2832030be6ac = self.owner[[utility::getsharedfunc(#"hash_a4d82011a2a333b3", #"hash_c646f570f2930be5")]]();
  }

  self.var_c23990f67f45ae58 = function_10f71e4322c49a0f(reviver, var_28fd2832030be6ac);

  if(!var_28fd2832030be6ac && !reviver.usingremoterevive && !self.owner.var_885f2644ce3eb19e) {
    reviver val::group_set(self.var_c23990f67f45ae58, 0);
  }

  revivee val::group_set("laststand_being_revived", 0);
  revivee val::group_set("laststand_being_revived_disallows", 1);
  self notify(#"hash_be49f7d04abd5152");
  revivee notify(#"revive_start");

  if(!var_28fd2832030be6ac) {}

  function_b6fc039c81a23fce(self, 1, function_21539f7d3fd7080a(self, 1));
  self.inuse = 1;
  self.userate = 0;
  self.usetime = level.laststandrevivetimer * 1000;

  if(isDefined(revivee.var_400070c824a25410)) {
    self.usetime = revivee.var_400070c824a25410 * 1000;
  }

  if(game_utility::function_3f43b9ae1e48e83f()) {
    self.usetime = getdvarint(@ "hash_fc87421e7a34d740", 2000);
  }

  if(isDefined(reviver.perks["specialty_combat_medic"])) {
    bundle = level.perkbundles["specialty_combat_medic"];
    revivefactor = bundle.var_6189f9d557ce572e;
    self.usetime *= revivefactor;
  }

  if(isDefined(reviver.var_3e398b71be70e3c6)) {
    self.usetime *= reviver.var_3e398b71be70e3c6;
  }

  if(isDefined(reviver.var_ee80ad773b7fac32.var_996add39bd6ff1a5)) {
    self.usetime *= reviver.var_ee80ad773b7fac32.var_996add39bd6ff1a5;
  }

  self.usetime *= revivee function_ef7bc47aca6f1c51(1, 1, reviver);

  if(isDefined(reviver.var_4cd26d897a2b876a)) {
    self.usetime = reviver.var_4cd26d897a2b876a;
  }

  var_a3a6911663b461e8 = max(500, self.usetime - 500);
  function_b6fc039c81a23fce(self, 1, min(self.curprogress, var_a3a6911663b461e8));

  if(!level.var_27d1beb8576f49c4) {
    if(revivee.team == reviver.team) {
      level thread battlechatter_mp::trysaylocalsound(reviver, #"bc_status_action_reviving");
    } else {
      level thread battlechatter_mp::trysaylocalsound(reviver, #"bc_status_action_reviving_hostile");
    }
  }

  shouldstay = getdvarint(@ "hash_a23e8f787d85f762", 0);
  mintime = getdvarfloat(@ "hash_15e9b25b07a2bbb6", 0.5) * 1000 + gettime();

  if(!var_e0fcf3098be2abda) {
    revivee function_1d7c35bc34983a15(reviver);
  }

  reviver.usepressed = 0;
  reviver.toggleuse = 0;

  while(useholdthinkisValid(reviver, revivee, mintime, shouldstay)) {
    reviver playerlogic::function_3765e79e200dd60f();

    if(!var_e0fcf3098be2abda) {
      function_b6fc039c81a23fce(self, 1, self.curprogress + level.frameduration * self.userate);
      self.userate = 1;
      revivee function_2a6fde9dfe8639bc(reviver, self.curprogress / self.usetime);

      if(self.curprogress >= self.usetime) {
        if(reviver namespace_9d055687ffe7a8f4::function_944c6d9098e40dfb(revivee)) {
          reviver thread namespace_9f83e1fc3fb8a496::function_383cde919fd850c4("teamRevive", 2);
        }

        reviver callback::callback(#"hash_399a5fbd0e29ab64", {
          #revivee: self.owner
        });
        useholdthinkcleanup("use_hold_think_success", var_fc2c12f6a236b9db);
        return;
      }
    }

    waitframe();
  }

  useholdthinkcleanup("use_hold_think_fail");
}

function private useholdthinkcleanup(result, var_fc2c12f6a236b9db) {
  if(!self.inuse) {
    return;
  }

  reviver = self.lastvaliduser;
  revivee = self.owner;

  if(reviver) {
    vehicleplatform = reviver vehicle_occupancy::function_bfb3bb62a0e41e66();

    if(vehicleplatform) {
      level thread vehicle_collision::function_e3bc60c772acd609(vehicleplatform, reviver);
    }
  }

  self.inuse = 0;

  if(reviver) {
    reviver teamrevive::function_578cb5a940497b93();

    if(isPlayer(reviver)) {
      reviver buddyrevivingdoneanimevent();
      reviver setlaststandreviving(0);
      reviver resetomnvars();

      if(reviver usingtouch()) {
        reviver forceusehintoff();
      }
    }

    reviver function_cced0113fddd8e8d(revivee);
    reviver notify(#"sfx_revive_done");
  }

  if(revivee) {
    revivee resetomnvars();
    revivee val::group_reset("laststand_being_revived");
    revivee val::group_reset("laststand_being_revived_disallows");
    revivee.var_3ded14e19d81ef7e = undefined;
    revivee player::setbeingrevivedinternal(0);

    if(level.var_894cf9c132c87505) {
      revivee setplayerbeingrevivedextrainfo(0);
    }
  }

  if(reviver && revivee && utility::issharedfuncdefined(#"hash_9029b3d3fbeda72", #"hash_baf67d7c3c63a5e7")) {
    reviver utility::callsharedfunc(#"hash_9029b3d3fbeda72", #"hash_baf67d7c3c63a5e7", revivee);
  }

  if(reviver) {
    reviver.var_4d17c5af032d909a = undefined;
  }

  if(reviver && player::isreallyalive(reviver)) {
    reviver val::group_reset(self.var_c23990f67f45ae58 ?? level.var_3e5605730504d2c);
  }

  self.var_c23990f67f45ae58 = undefined;

  if(result == "use_hold_think_success") {
    if(reviver.team == self.owner.team) {
      reviver thread points::doscoreevent(#"reviver");
    }

    if(level.allowselfrevive) {
      reviver allowselfrevive(1);
    }

    if(revivee.team == reviver.team) {
      revivee thread rank::scoreeventpopup(#"revived");
    }
  } else if(result == "use_hold_think_fail" && revivee) {
    revivee function_a972f0e70d85b369();
  }

  if(reviver) {
    reviver.var_3ded14e19d81ef7e = undefined;

    if(isPlayer(reviver) && reviver usingtouch()) {
      reviver forceusehintoff();
    }

    restorelastweapon = reviver player::isreallyalive() && !player::isinlaststand(reviver);
    var_58445c6c78ac9ddf = isDefined(reviver.var_7f69e029a144815e) ? reviver.var_7f69e029a144815e : makeweapon(level.var_99884af80074e803);
    reviver thread function_359bd937925a2e1d(var_58445c6c78ac9ddf, restorelastweapon);
    reviver.var_7f69e029a144815e = undefined;
  }

  if(result == "use_hold_think_success") {
    if(isDefined(var_fc2c12f6a236b9db)) {
      revivee thread exit(var_fc2c12f6a236b9db, reviver);
    } else {
      revivee thread exit("last_stand_revived", reviver);
    }
  } else if(result == "use_hold_think_fail") {
    thread decayreviveprogress(1);

    if(level.gametypebundle.var_beecd443c84bb043) {
      self setscriptablepartstate("laststand", "usable");

      if(level.var_34882926662de79c) {
        self setscriptablepartstate("drag_enemy", "usable");
      }
    } else {
      self makeusable();
      function_31682488e2e93c93(self);
    }

    if(isDefined(revivee)) {
      revivee setplayerdownedextrainfo(1);
    }

    updateusablebyteam(revivee.team);

    if(isDefined(level.gamemodebundle.var_87d8541321f8aa72) && soundexists(level.gamemodebundle.var_87d8541321f8aa72)) {
      revivee stoplocalsound(level.gamemodebundle.var_87d8541321f8aa72);
    }
  }

  params = {
    #result: result, #reviver: reviver
  };
  revivee callback::callback(#"hash_bca297ef8a461ca2", params);
}

function private sfx_revive_lp() {
  soundorg = spawn("script_origin", self.origin);
  soundorg.targetname = "sfx_revive_lp";
  soundorg linkTo(self);
  soundorg playLoopSound("eqp_revive_use_lp");

  if(isDefined(self.perks["specialty_pc_medic"]) && isDefined(self.origin)) {
    thread function_f02c525b629d4a55(soundorg);
  }

  utility::waittill_any("sfx_revive_done", "disconnect");

  if(isDefined(self.origin)) {
    soundorg stoploopsound("eqp_revive_br_medic_vest");
    waitframe();

    if(isDefined(self.origin)) {
      playsoundatpos(self.origin, "eqp_revive_use_end");
    }
  }

  soundorg delete();
}

function function_f02c525b629d4a55(soundorg) {
  wait 0.7;

  if(isDefined(soundorg)) {
    soundorg playLoopSound("eqp_revive_br_medic_vest");
  }
}

function useholdthinkisValid(reviver, revivee, mintime, shouldstay) {
  if(!player::isreallyalive(reviver)) {
    return false;
  }

  if(reviver.inlaststand && !reviver.var_847214b1ff739bfc && !reviver.usingremoterevive && !revivee.var_885f2644ce3eb19e) {
    return false;
  }

  if(reviver.extracted || revivee.extracted) {
    return false;
  }

  if(!reviver function_22cc237617ddda56(revivee) && !reviver.toggleuse && !shouldstay && !(gettime() < mintime)) {
    return false;
  }

  var_28fd2832030be6ac = 0;

  if(utility::issharedfuncdefined(#"hash_a4d82011a2a333b3", #"hash_c646f570f2930be5")) {
    var_28fd2832030be6ac = revivee[[utility::getsharedfunc(#"hash_a4d82011a2a333b3", #"hash_c646f570f2930be5")]]();
  }

  if(distancesquared(reviver.origin, self.origin) > (level.var_514a7139f92200 ?? 65536) && !var_28fd2832030be6ac && !reviver.usingremoterevive && !revivee.var_885f2644ce3eb19e && !revivee.usingremoterevive) {
    return false;
  }

  if(reviver.ishaywire) {
    return false;
  }

  if(reviver isinexecutionvictim()) {
    return false;
  }

  if(reviver ismeatshieldvictim()) {
    return false;
  }

  if(reviver.var_3ded14e19d81ef7e || revivee.var_3ded14e19d81ef7e) {
    return false;
  }

  return true;
}

function suicidesetup() {
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_exit");
  level endon(#"game_ended");

  if(level.gametypebundle.var_bf649e205a23431f) {
    return;
  }

  if(!level.var_894cf9c132c87505) {
    thread showsuicidehintstring();
  }

  var_26b53d0edfbca519 = getdvarint(@ "hash_45dbdc45bdf8f5ff", 0);
  var_aeaa27af02d7c397 = getdvarfloat(@ "hash_f36ad71f9fadec59", 300);

  level.var_13b0620070ce02a9 = getdvarfloat(@ "hash_9f647aa84d08a764", 3);

  if(!isbot(self) && getdvarint(@ "hash_c38a4336be9a7080", 0) == 1) {
    thread suicidemonitorcrouchbuttonpress();
  }

  holdtime = 0;
  use_hold_time = level.var_7b86745abab35c1b;

  if(utility::callsharedfunc(#"interrogate", #"hash_6808d0b902e1f13d")) {
    use_hold_time = level.var_13b0620070ce02a9;
  }

  while(true) {
    waitframe();

    if(self stancebuttonPressed() && self isinexecutionvictim() == 0 && self ismeatshieldvictim() == 0 && !player::getbeingrevivedinternal() && !selfrevivebuttonPressed(self) && !function_96e527529c5dcd37() && !self.var_daa8e6704828e14f) {
      if(utility::callsharedfunc(#"interrogate", #"hash_6808d0b902e1f13d")) {
        if(isDefined(self.laststandreviveent)) {
          if(self.laststandreviveent.var_9a9b244e39de18b6) {
            holdtime = 0;
            function_7727fd17a0e3edc(0);
            function_88f2cf43970c4a42(0);
            hud_message::showerrormessage(%"mp_br_ingame/interrogation_in_progress");
            wait 0.5;
            continue;
          }
        }

        if(var_26b53d0edfbca519) {
          players = getplayersinradius(self.origin, var_aeaa27af02d7c397);

          foreach(player in players) {
            if(player.team != self.team) {
              self iprintlnbold("There are enemies near by...");
              holdtime = 0;

              if(!selfrevivebuttonPressed(self) && !function_96e527529c5dcd37()) {
                function_7727fd17a0e3edc(0);
                function_88f2cf43970c4a42(0);
              }

              wait 0.5;
              break;
            }
          }
        }
      }

      function_7727fd17a0e3edc(20);

      if(holdtime >= use_hold_time) {
        function_7727fd17a0e3edc(0);
        function_88f2cf43970c4a42(0);
        break;
      }

      progress_ratio = holdtime / use_hold_time;
      function_88f2cf43970c4a42(progress_ratio);
      holdtime += level.framedurationseconds;
      continue;
    }

    holdtime = 0;

    if(!selfrevivebuttonPressed(self) && !self.beingrevived && !function_96e527529c5dcd37()) {
      function_7727fd17a0e3edc(0);
    }
  }

  bleedout();
}

function private giveupprogressbar(var_5cf248ca0b0d576c) {
  self endon(#"death_or_disconnect");
  self endon(#"stance_pressed_up");
  self endon(#"hash_874ea76c6bbb1666");
  self endon(#"self_revive_start");
  self endon(#"revive_start");
  level endon(#"game_ended");
  function_7727fd17a0e3edc(20);
  progress = 0;

  while(true) {
    if(progress >= var_5cf248ca0b0d576c) {
      break;
    }

    progress_ratio = progress / var_5cf248ca0b0d576c;
    function_88f2cf43970c4a42(progress_ratio);
    progress += level.frameduration;
    waitframe();
  }

  function_7727fd17a0e3edc(0);
  function_88f2cf43970c4a42(0);
}

function private suicidemonitorcrouchbuttonpress() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self notifyonplayercommand("stance_pressed_down", "+give_up");
  self notifyonplayercommand("stance_pressed_up", "-give_up");
  holdtime = gettime();
  giveup = 0;
  starttimer = 0;

  if(utility::callsharedfunc(#"interrogate", #"hash_6808d0b902e1f13d")) {
    use_hold_time = level.var_13b0620070ce02a9;
  } else {
    use_hold_time = level.var_7b86745abab35c1b;
  }

  var_5cf248ca0b0d576c = use_hold_time * 1000;
  endloop = 0;

  while(!endloop && !giveup) {
    giveup = 0;

    if(!starttimer) {
      holdtime = gettime();
    }

    ret = utility::waittill_any_timeout(use_hold_time, "stance_pressed_down", "stance_pressed_up", "last_stand_exit", "self_revive_start", "revive_start");

    switch (ret) {
      case #"hash_9b3673b33c822e31":
        if(!selfrevivebuttonPressed(self) && !player::getbeingrevivedinternal()) {
          holdtime = gettime();
          starttimer = 1;
          self notify(#"hash_ed1cea6a90c6e3c9");
          thread giveupprogressbar(var_5cf248ca0b0d576c);

          if(isDefined(level.gamemodebundle.var_52530e2e838a636d) && soundexists(level.gamemodebundle.var_52530e2e838a636d)) {
            self playlocalsound(level.gamemodebundle.var_52530e2e838a636d);
          }
        }

        break;
      case #"hash_f0a7edb65e311d04":
        self notify(#"hash_2e5c664dc104a548");
        starttimer = 0;

        if(isDefined(level.gamemodebundle.var_52530e2e838a636d) && soundexists(level.gamemodebundle.var_52530e2e838a636d)) {
          self stoplocalsound(level.gamemodebundle.var_52530e2e838a636d);
        }
      case #"hash_d4dde12b38318c68":
        if(starttimer && gettime() - holdtime >= var_5cf248ca0b0d576c) {
          self notify(#"hash_874ea76c6bbb1666");
          giveup = 1;
        }

        break;
      default:
        endloop = 1;
        break;
    }

    waitframe();
  }

  if(giveup) {
    if(self.allowselfrevive && !level.var_da5320efd1fd6732) {
      thread exit("last_stand_self_revive");
    } else {
      bleedout();
    }
  }

  self notifyonplayercommandremove("stance_pressed_down", "+movedown");
  self notifyonplayercommandremove("stance_pressed_up", "-movedown");
  self notifyonplayercommandremove("stance_pressed_down", "+stancedown");
  self notifyonplayercommandremove("stance_pressed_up", "-stancedown");
}

function private function_1f2e20f2b5e2849c(isshow) {
  if(isshow) {
    if(!isDefined(level.var_c80d33d05cd707c1)) {
      elem = hud_util::createfontstring("default", 0.7);
      elem hud_util::setpoint("CENTER", "CENTER", 0, 77);
      elem.label = &"mp/heroes_return";
      elem.archived = 0;
      elem.sort = 10;
      elem.showinkillcam = 0;
      level.var_c80d33d05cd707c1 = elem;
    }

    return;
  }

  if(isDefined(level.var_c80d33d05cd707c1)) {
    level.var_c80d33d05cd707c1 destroy();
    level.var_c80d33d05cd707c1 = undefined;
  }
}

function private showsuicidehintstring() {
  if(self.allowselfrevive) {
    function_1f2e20f2b5e2849c(1);
  }

  function_a972f0e70d85b369();
  utility::waittill_any_ents(self, "death_or_disconnect", self, "last_stand_exit", level, "game_ended");

  if(!isDefined(self)) {
    return;
  }

  lower_message::setlowermessageomnvar("clear_lower_msg");
  function_1f2e20f2b5e2849c(0);
}

function function_a972f0e70d85b369() {
  if(isbrgamemode() || isdmzgamemode() || level.projectbundle.var_bade1c40afa81c92) {
    return;
  }

  lower_message::setlowermessageomnvar("clear_lower_msg");

  if(player::getbeingrevivedinternal()) {
    lower_message::setlowermessageomnvar("being_revived");
    return;
  }

  if(self.laststandhealisactive) {
    lower_message::setlowermessageomnvar("reviving_self");
    return;
  }

  if(self.timeuntilbleedout) {
    if(game_utility::getgametype() != "dm") {
      if(self.pers["lives"] == 0 && game_utility_mp::isteamreviveenabled()) {
        lower_message::setlowermessageomnvar("spawn_revive_wait", int(gettime() + self.timeuntilbleedout * 1000));
      } else if(utility::callsharedfunc(#"specialty_survivor", #"hasselfrevive")) {
        lower_message::setlowermessageomnvar("survivor_revive", int(gettime() + self.timeuntilbleedout * 1000));
      } else {
        lower_message::setlowermessageomnvar("revive_or_respawn", int(gettime() + self.timeuntilbleedout * 1000));
      }
    } else if(utility::callsharedfunc(#"specialty_survivor", #"hasselfrevive")) {
      lower_message::setlowermessageomnvar("survivor_revive", int(gettime() + self.timeuntilbleedout * 1000));
    } else {
      lower_message::setlowermessageomnvar("ffa_down_give_up", int(gettime() + self.timeuntilbleedout * 1000));
    }

    return;
  }

  if(self.pers["lives"] == 0 && game_utility_mp::isteamreviveenabled()) {
    lower_message::setlowermessageomnvar("spawn_revive_wait_notimer");
    return;
  }

  if(utility::callsharedfunc(#"specialty_survivor", #"hasselfrevive")) {
    lower_message::setlowermessageomnvar("survivor_revive", int(gettime() + self.timeuntilbleedout * 1000));
    return;
  }

  lower_message::setlowermessageomnvar("revive_or_respawn");
}

function bleedoutthink() {
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_exit");
  level endon(#"game_ended");
  timeleft = self.timeuntilbleedout;
  var_6f17426f085da41a = self.timeuntilbleedout;
  var_d19fb06ec006002a = 0;
  totaltimeleft = timeleft;
  var_9b23aeb337ae82f7 = getdvarfloat(@ "hash_a7ebc1cac694850e", 5);
  var_c231190b222941b1 = 0;

  if(timeleft != 0) {
    while(true) {
      waitframe();

      if(self isinexecutionvictim()) {
        continue;
      }

      if(self ismeatshieldvictim()) {
        continue;
      }

      if(level.var_daa8e6704828e14f) {
        continue;
      }

      if(self.var_daa8e6704828e14f) {
        continue;
      }

      var_6d6cabc3ea455c9b = self.var_6d6cabc3ea455c9b ?? 1;

      if(!player::getbeingrevivedinternal()) {
        if(var_d19fb06ec006002a > 0) {
          timeleft -= var_d19fb06ec006002a;
          var_d19fb06ec006002a = 0;
        } else {
          timeleft -= level.framedurationseconds * var_6d6cabc3ea455c9b;
        }
      } else {
        var_d19fb06ec006002a += level.framedurationseconds * var_6d6cabc3ea455c9b;
      }

      params = {
        #progress: timeleft / var_6f17426f085da41a
      };
      callback::callback(#"hash_34d8a133c38aed30", params);
      self setclientomnvar("ui_laststand_bleedout_progress", timeleft / totaltimeleft);

      if(self.var_bf82e408b7a0e3c3 || timeleft <= level.framedurationseconds || level.var_bf82e408b7a0e3c3) {
        self.var_bf82e408b7a0e3c3 = undefined;

        if(level.var_d387a7914df3c24a.var_43c8defc5fca8698) {
          self.var_3ded14e19d81ef7e = 1;
        }

        bleedout();
        break;
      }

      if(!var_c231190b222941b1 && timeleft < var_9b23aeb337ae82f7) {
        level thread battlechatter_mp::trysaylocalsound(self, #"hash_1fd535762a94a767", undefined, undefined, undefined, undefined, undefined, 1);
        var_c231190b222941b1 = 1;
      }

      self.timeuntilbleedout = timeleft;
    }
  }
}

function private addoverheadicon(var_5489eeafe1e4a59f) {
  showto = self.team;
  image = "hud_realism_head_revive";
  offset = 25;
  drawthroughgeo = 1;
  maxdrawdist = self.var_5629b291aa700093 ? 0 : 1280;
  naturaldist = 250;
  delaytime = undefined;
  var_c6bd58f878e4420a = undefined;
  var_6275850de36415ea = self.var_5629b291aa700093;
  overrideorigin = undefined;
  showonminimap = 0;

  if(var_5489eeafe1e4a59f && utility::issharedfuncdefined(#"super_laststand_syringe", #"hash_c3a450a375ef24ea")) {
    image = utility::callsharedfunc(#"super_laststand_syringe", #"hash_c3a450a375ef24ea");
  }

  image = entityheadicons::setheadicon_singleimage(showto, image, offset, drawthroughgeo, maxdrawdist, naturaldist, delaytime, var_c6bd58f878e4420a, var_6275850de36415ea, overrideorigin, showonminimap);
  thread cleanupoverheadicon(image);
}

function private cleanupoverheadicon(image) {
  utility::waittill_any("death_or_disconnect", "last_stand_exit");
  entityheadicons::setheadicon_deleteicon(image);
}

function private function_d26c92ad0232d340() {
  self.statusicon = "hud_status_revive_wh";
  thread function_979244b22cf7018();
}

function private function_14c751583f500b19() {
  if(isDefined(self.statusicon)) {
    self.statusicon = "";
  }
}

function private function_979244b22cf7018() {
  utility::waittill_any("death_or_disconnect", "last_stand_finished");
  function_14c751583f500b19();
}

function private showwaverespawnmessage() {
  wavebased = getmatchrulesdata("commonOption", "waveRespawnDelay") > 0;

  if(!wavebased) {
    return;
  }

  self endon(#"last_stand_exit");

  while(true) {
    self.respawntimerstarttime = gettime();
    wavebased = getmatchrulesdata("commonOption", "waveRespawnDelay") > 0;

    if(wavebased) {
      timeuntilspawn = playerlogic::timeuntilwavespawn(0);
      lower_message::setlowermessageomnvar("next_team_spawn", int(gettime() + timeuntilspawn * 1000));
      wait timeuntilspawn;
      lower_message::setlowermessageomnvar("clear_lower_msg");
    }

    wait 2;
  }
}

function private laststandmonitor() {
  level endon(#"game_ended");

  if(!level.gametypebundle.var_11ae6843139d3a29) {
    return;
  }

  while(true) {
    waitframe();

    if(game_utility_mp::getgametypenumlives() == 0 && !level.disablespawning) {
      continue;
    }

    level thread laststandkillteamifdown();
  }
}

function private laststandkillteamifdown() {
  foreach(entry in level.teamnamelist) {
    playersonteam = teams::getfriendlyplayers(entry, 1);
    playersinlaststand = [];

    foreach(player in playersonteam) {
      if(player.inlaststand && !player::function_73fe5f51164eb3ca(player) && !isDefined(player.perks["specialty_survivor"])) {
        playersinlaststand[playersinlaststand.size] = player;
      }
    }

    if(playersinlaststand.size > 0 && playersonteam.size <= playersinlaststand.size) {
      level.laststandrequiresmelee = 0;

      foreach(player in playersinlaststand) {
        if(!isDefined(player)) {
          continue;
        }

        player bleedout();
      }
    }
  }
}

function private getclassiclaststandpistol() {
  weaponlist = self getweaponslistprimaries();

  foreach(weapon in weaponlist) {
    if(weaponclass(weapon) == "pistol") {
      return weapon;
    }
  }

  weapon = weapon::buildweapon(weapon::getweaponrootname("iw8_pi_golf21_mp"), [], "camo_none", "none", -1);
  return weapon;
}

function private makelaststandinvuln(duration) {
  clearlaststandinvuln();
  self endon(#"disconnect");
  self endon(#"hash_34289f9967692b2d");
  damage_utility::adddamagemodifier("last_stand_invuln", 0, 0, &laststandinvulnignorefunc);
  utility::waittill_notify_or_timeout("death", duration);
  thread clearlaststandinvuln();
}

function private clearlaststandinvuln() {
  self notify(#"hash_34289f9967692b2d");
  damage_utility::removedamagemodifier("last_stand_invuln", 0);
}

function private function_897cee7071d1daa1() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  wait 0.1;

  if(!isbot(self)) {
    utility::callsharedfunc(#"damage_effects", #"hash_7ff5e70e05a98fb0");
  }
}

function private laststandinvulnignorefunc(inflictor, attacker, victim, damage, meansofdeath, objweapon, hitloc) {
  if(meansofdeath == "MOD_TRIGGER_HURT") {
    return true;
  }

  return false;
}

function getdefaultlaststandrevivetimervalue() {
  return 5;
}

function getshellshockinterruptdelayms(duration) {
  return duration * 1000;
}

function function_858fb821b35c2efa(player, reason) {
  if(isDefined(player) && getdvarint(@ "hash_6d80c8821451e612", isbrgamemode())) {
    logstring("[lastStandFailureReason] player: " + (player.name ?? "") + ", reason: " + reason);
  }
}

function skipLastStandDuration(seconds) {
  self.var_c97b46ebf6b163e0 = gettime() + seconds * 1000;
}

function function_902b5a239dd4a73a(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration) {
  forcelaststand = damage::isforcedlaststand(self, einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc);

  if(!forcelaststand) {
    if(isDefined(self.var_c97b46ebf6b163e0)) {
      var_ae2806bbf61a8216 = gettime() <= self.var_c97b46ebf6b163e0;
      self.var_c97b46ebf6b163e0 = undefined;

      if(var_ae2806bbf61a8216) {
        function_858fb821b35c2efa(self, "skipLastStandDuration");
        return false;
      }
    }

    if(self.inlaststand || self.playergoingintols) {
      function_858fb821b35c2efa(self, "in_last_stand");
      return false;
    }

    if(swim_cp_mp::function_1e1adfdb14b5e1d1(objweapon)) {
      function_858fb821b35c2efa(self, "drown_weapon");
      return false;
    }

    if(!isbrgamemode() && !level.var_28e3415171f7169b && utility::callsharedfunc(#"specialty_survivor", #"hasselfrevive") && self.var_300ce019f5fb0cb0) {
      return false;
    }

    if(!isbrgamemode() && !game_utility_mp::ismutationgamemode() && !level.var_28e3415171f7169b && smeansofdeath == "MOD_MELEE" && !weapon::isfistweapon(objweapon)) {
      if(!(player::function_73fe5f51164eb3ca(self) && player::function_77ae038c7dbd566("melee"))) {
        function_858fb821b35c2efa(self, "melee");
        return false;
      }
    }

    if(game_utility_mp::ismutationgamemode() && game_utility_mp::ismutationgamemodezombie()) {
      return false;
    }

    if(!isbrgamemode() && !level.var_28e3415171f7169b && smeansofdeath == "MOD_FIRE") {
      if(!(player::function_73fe5f51164eb3ca(self) && player::function_77ae038c7dbd566("fire"))) {
        function_858fb821b35c2efa(self, "execution");
        return false;
      }
    }

    if(smeansofdeath == "MOD_EXECUTION" && !level.gametypebundle.var_d3bc9974d6de8fa0) {
      function_858fb821b35c2efa(self, "execution");
      return false;
    }

    if(smeansofdeath == "MOD_MELEE_TAKEDOWN" && !level.gametypebundle.var_feb018a94b8fd3d1) {
      function_858fb821b35c2efa(self, "melee_takedown");
      return false;
    }

    if(smeansofdeath == "MOD_MEATSHIELD") {
      function_858fb821b35c2efa(self, "meat_shield");
      return false;
    }

    if(damage_utility::isheadshot(shitloc, smeansofdeath, attacker) && !level.var_28e3415171f7169b && !isDefined(self.perks["specialty_survivor"])) {
      if(player::function_73fe5f51164eb3ca(self) && !player::function_77ae038c7dbd566("headshot")) {
        function_858fb821b35c2efa(self, "headshot");
        return false;
      } else if(level.gametypebundle.var_fe1498dd05e2e795) {
        function_858fb821b35c2efa(self, "headshot");
        return false;
      }
    }

    if(!isbrgamemode() && isexplosivedamagemod(smeansofdeath) && !level.var_28e3415171f7169b) {
      if(!(player::function_73fe5f51164eb3ca(self) && player::function_77ae038c7dbd566("explosive")) && !(game_utility::getgametype() == "xfire")) {
        function_858fb821b35c2efa(self, "explosive");
        return false;
      }
    }

    if(self.gulagarena) {
      if(getdvarint(@ "hash_8d6a8990465b92fc", 0)) {
        if(isDefined(self.name)) {
          playername = self.name;
        } else {
          playername = "";
        }

        if(isDefined(self.gulagarena)) {
          var_80a3610a0bfa8650 = self.gulagarena;
        } else {
          var_80a3610a0bfa8650 = "";
        }

        if(isDefined(self.gulag)) {
          playergulag = self.gulag;
        } else {
          playergulag = "";
        }

        stringtoprint = "[gulag_getPlayerStateWait] Player " + playername + " has .gulagArena : " + var_80a3610a0bfa8650 + " and .gulag : " + playergulag;
        logstring(stringtoprint);
      }

      function_858fb821b35c2efa(self, "gulag");
      return false;
    }

    if(isDefined(attacker) && isDefined(attacker.classname) && (attacker.classname == "trigger_hurt" || attacker.classname == "worldspawn")) {
      if(!(player::function_73fe5f51164eb3ca(self) && player::function_77ae038c7dbd566("world")) && !level.var_e24f88c6a48b65) {
        function_858fb821b35c2efa(self, "world");
        return false;
      }
    }

    if(attacker == self && !isbrgamemode() && !level.var_28e3415171f7169b) {
      function_858fb821b35c2efa(self, "suicide");
      return false;
    }

    if(isbrgamemode() && killstreak::isjuggernaut()) {
      function_858fb821b35c2efa(self, "juggernaut");
      return false;
    }

    if(isbrgamemode() && !flags::gameflag("prematch_done")) {
      function_858fb821b35c2efa(self, "br_prematch");
      return false;
    }

    if(isDefined(objweapon) && getweaponbasename(objweapon) == "nuke_mp") {
      function_858fb821b35c2efa(self, "nuke");
      return false;
    }

    if(isDefined(objweapon) && getweaponbasename(objweapon) == "dna_nuke_mp") {
      function_858fb821b35c2efa(self, "dna_nuke");
      return false;
    }

    if(isDefined(level.modelaststandallowed) && !self[[level.modelaststandallowed]](einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration)) {
      function_858fb821b35c2efa(self, "mode_allow");
      return false;
    }

    if(level.disablelaststand || self.disablelaststand) {
      return false;
    }

    var_9bece9424256f6dd = (utility::callsharedfunc(#"specialty_survivor", #"hasselfrevive") || isDefined(self.perks["specialty_pistoldeath"])) && !self.var_300ce019f5fb0cb0 || game_utility_mp::islaststandenabled() || self.var_5629b291aa700093 && !self.var_632993ff0d217e67;

    if(!isbrgamemode() && !level.var_28e3415171f7169b && !var_9bece9424256f6dd) {
      function_858fb821b35c2efa(self, "available");
      return false;
    }

    if(level.laststand == 2 && !var_9bece9424256f6dd) {
      function_858fb821b35c2efa(self, "laststand_2_available");
      return false;
    }

    if(attacker.smartguntargets.size && attacker.smartguntargets[self.entnum ?? utility::get_entity_number(self)]) {
      return false;
    }

    if(self.var_989cbec7b65bfb44) {
      function_858fb821b35c2efa(self, "<dev string:xaa>");
      return false;
    }
  }

  return true;
}

function function_337aa8851af4f236(revivee) {
  if(!isDefined(self)) {
    return;
  }

  if(!isDefined(self.var_45962d8f5a7ce2d6)) {
    self.var_45962d8f5a7ce2d6 = [];
  }

  self.var_45962d8f5a7ce2d6 = arraycombineunique(self.var_45962d8f5a7ce2d6, [revivee]);

  if(self.var_45962d8f5a7ce2d6.size > 0) {
    revivee.reviver = self;
    self.revivingteammate = 1;
  }
}

function function_cced0113fddd8e8d(revivee) {
  if(!isDefined(self.var_45962d8f5a7ce2d6)) {
    return;
  }

  self.var_45962d8f5a7ce2d6 = arrayremove(self.var_45962d8f5a7ce2d6, revivee);

  if(self.var_45962d8f5a7ce2d6.size <= 0) {
    self.revivingteammate = 0;
    revivee.reviver = undefined;
  }
}

function function_a21869b9fae62ee() {
  if(!isDefined(self.var_45962d8f5a7ce2d6)) {
    return;
  }

  return utility::array_get_first_item(self.var_45962d8f5a7ce2d6);
}

function private survivorondeath(attacker) {
  if(!isDefined(attacker)) {
    return;
  }

  callback::callback(#"hash_71281d183072c5e8", {
    #attacker: attacker, #victim: self
  });
}

function function_295e836848881036(weapon) {
  weapobj = utility::function_64003742d8f5c781(weapon);

  if(!isDefined(weapobj)) {
    return 0;
  }

  if(weapobj.basename == level.var_99884af80074e803) {
    return 1;
  }

  currentweapon = 0;

  switch (weapobj.basenamehash) {
    case % "iw8_ges_plyr_self_revive_stim_pistol":
    case % "iw8_ges_plyr_self_revive":
    case % "t10_ges_offhand_1h_stim_self_revive":
      currentweapon = 1;
      break;
  }

  return currentweapon;
}

function function_4d99c68b969d3ec0() {
  if(!isDefined(self.var_cbe52f440b3c911c)) {
    self.var_cbe52f440b3c911c = 1;
  }

  foreach(player in level.players) {
    if(!isDefined(player)) {
      return;
    }

    function_4736d3b0046a7e4f(player);
  }
}

function private function_4736d3b0046a7e4f(player) {
  if(!isDefined(self)) {
    return;
  }

  if(!isDefined(player)) {
    return;
  }

  var_e45a398cbab92003 = self.headiconon;

  if(!isDefined(var_e45a398cbab92003)) {
    return;
  }

  var_a3e2862dd217c28c = self.headiconoff;

  if(!isDefined(var_a3e2862dd217c28c)) {
    return;
  }

  isteammate = player_utility::isfriendly(self.owner.team, player);
  var_e2e2ecaf1911e119 = getdvarint(@ "hash_d0cbc658324b1dae", 0) != 0;

  if(isDefined(self.owner.laststandattacker) && !var_e2e2ecaf1911e119) {
    var_e2e2ecaf1911e119 = player_utility::isfriendly(self.owner.laststandattacker.team, player);
  } else {
    var_e2e2ecaf1911e119 = 1;
  }

  if(isteammate || !var_e2e2ecaf1911e119) {
    entityheadicons::setheadicon_removeclientfrommask(var_e45a398cbab92003, player);
    entityheadicons::setheadicon_removeclientfrommask(var_a3e2862dd217c28c, player);
    return;
  }

  if(!isDefined(self.var_cbe52f440b3c911c)) {
    return;
  }

  switch (self.var_cbe52f440b3c911c) {
    case 1:
      entityheadicons::setheadicon_addclienttomask(var_e45a398cbab92003, player);
      entityheadicons::setheadicon_removeclientfrommask(var_a3e2862dd217c28c, player);
      setheadicondrawthroughgeo(var_e45a398cbab92003, 0);
      break;
    case 2:
      entityheadicons::setheadicon_removeclientfrommask(var_e45a398cbab92003, player);
      entityheadicons::setheadicon_addclienttomask(var_a3e2862dd217c28c, player);
      setheadicondrawthroughgeo(var_e45a398cbab92003, 0);
      break;
    case 4:
      entityheadicons::setheadicon_addclienttomask(var_e45a398cbab92003, player);
      entityheadicons::setheadicon_removeclientfrommask(var_a3e2862dd217c28c, player);
      setheadicondrawthroughgeo(var_e45a398cbab92003, 1);
      break;
    case 3:
    default:
      entityheadicons::setheadicon_removeclientfrommask(var_e45a398cbab92003, player);
      entityheadicons::setheadicon_removeclientfrommask(var_a3e2862dd217c28c, player);
      break;
  }
}

function function_cef3b2d070289d07(attacker) {
  self endon(#"entitydeleted");
  self notify(#"hash_7f5db7c729bbf894");
  self endon(#"hash_7f5db7c729bbf894");
  cancelrange = level.gametypebundle.var_914d072e1a9c4702 ?? 185;
  self.trigger = spawn("trigger_radius", self.origin, 0, cancelrange, cancelrange);

  while(true) {
    self.trigger waittill(#"trigger", var_1b3b8bdbca74e9c4);

    if(var_1b3b8bdbca74e9c4.classname == "script_vehicle") {
      occupants = vehicle_occupancy::function_b6077e40739ebc4b(var_1b3b8bdbca74e9c4);

      if(isDefined(occupants) && occupants.size > 0) {
        attacker.var_3ded14e19d81ef7e = 1;
      }
    }
  }
}

function setplayerbeingrevivedextrainfo(value) {
  if(value) {
    self.game_extrainfo |= 512;
    return;
  }

  self.game_extrainfo &= ~512;
}

function setplayerselfrevivingextrainfo(value) {
  if(value) {
    self.game_extrainfo |= 1024;
    return;
  }

  self.game_extrainfo &= ~1024;
}

function private setplayerdownedextrainfo(value) {
  function_c26a7c4bf9ba9d98(self, "Downed icon set to " + value + " in laststand.gsc");

  if(value) {
    self.game_extrainfo |= 256;
    return;
  }

  self.game_extrainfo &= ~256;
}

function updatesquadmemberlaststandreviveprogress(revivee, reviver, progress, var_37bc0bdc16c2e345) {
  assert(isDefined(revivee) && isDefined(reviver));

  if(squad_utility::shouldmodesetsquads()) {
    if(!isDefined(level.var_4778934b0be4e0e5)) {
      level.var_4778934b0be4e0e5 = [];
    }

    var_56be85e59b1f5f55 = utility::get_int_or_0(level.var_4778934b0be4e0e5[revivee.team]);

    if(!isalive(revivee)) {
      var_37bc0bdc16c2e345 = 1;
      progress = 0;
    }

    var_9738d2094f398f79 = revivee == reviver;
    squadmemberindex = revivee.sessionuimemberindex;
    var_1b7451124b8b39da = int(ceil(clamp(progress, 0, 1) * 127));
    progresspayload = var_1b7451124b8b39da;

    if(var_37bc0bdc16c2e345) {
      revivee setplayerselfrevivingextrainfo(0);
    } else if(var_9738d2094f398f79) {
      revivee setplayerselfrevivingextrainfo(1);
    }

    if(squadmemberindex == -1) {
      return;
    }

    bitoffset = squadmemberindex * 8;
    var_9f8afdb95ae1f2df = (progresspayload & 255) << bitoffset;
    invertedmask = ~(255 << bitoffset);
    cleanedbase = var_56be85e59b1f5f55 &invertedmask;
    statuspayload = cleanedbase + var_9f8afdb95ae1f2df;
    level.var_4778934b0be4e0e5[revivee.team] = statuspayload;
    teammates = teams::function_d032b36d01bbbab3(revivee.team, revivee.sessionsquadid);

    if(isDefined(teammates) && teammates.size > 0) {
      foreach(teammate in teammates) {
        teammate setclientomnvar("ui_br_squad_revive_status", statuspayload);
      }
    }
  }
}

function private function_5b34ed9b51832b79() {
  uselookat = getdvarint(@ "hash_59092ebf13c1420b", 0);

  if(uselookat == 0) {
    return -1;
  }

  hostplayerentnum = int(getDvar(@ "hash_13d8008e8edc58d5"));

  if(hostplayerentnum == -1) {
    return -1;
  }

  player = utility::function_3bc2c606a1c39e2f(hostplayerentnum);
  startpos = player getEye();
  viewangles = player getplayerangles();
  fwd = anglesToForward(viewangles);
  endpos = startpos + fwd * 10000;
  playercontent = ["<dev string:xb3>"];
  var_e1c801cb433b89d0 = physics_createcontents(playercontent);
  playertrace = trace::sphere_trace(startpos, endpos, 5, player, var_e1c801cb433b89d0, 0);
  traceent = playertrace["<dev string:xd2>"];

  if(isPlayer(traceent)) {
    return traceent getentitynumber();
  }

  return -1;
}

function private function_be4ec480ce2acc32() {
  laststandentity = function_5b34ed9b51832b79();

  if(laststandentity != -1) {
    return laststandentity;
  }

  var_f0584ba3e8b9f59d = getdvarint(@ "hash_6a128609f81058c2", -1);

  if(var_f0584ba3e8b9f59d != -1) {
    return var_f0584ba3e8b9f59d;
  }

  return getdvarint(@ "hash_13d8008e8edc58d5", -1);
}

function private function_eb11297dab3c50b8() {
  level endon(#"game_ended");
  setdevdvarifuninitialized(@ "hash_9564fda23c9d6dbd", 0);
  setdevdvarifuninitialized(@ "hash_6a128609f81058c2", -1);
  setdevdvarifuninitialized(@ "hash_59092ebf13c1420b", 0);
  setdevdvarifuninitialized(@ "hash_a28e203d53e8292d", 0);

  while(true) {
    autolaststand = getdvarint(@ "hash_9564fda23c9d6dbd", 0);
    autorevive = getdvarint(@ "hash_a28e203d53e8292d", 0);

    if(!autolaststand && !autorevive) {
      waitframe();
      continue;
    }

    laststandentity = function_be4ec480ce2acc32();

    if(laststandentity != -1) {
      player = utility::function_3bc2c606a1c39e2f(laststandentity);

      if(isDefined(player)) {
        if(player player::isreallyalive()) {
          if(!player.inlaststand) {
            if(autolaststand) {
              player forcelaststand();
            }
          } else if(autorevive) {
            player exit("<dev string:xd9>");
          }
        }
      }
    } else {
      foreach(player in level.players) {
        if(!player player::isreallyalive()) {
          continue;
        }

        if(isagent(player)) {
          continue;
        }

        if(isbot(player)) {
          continue;
        }

        if(!player.inlaststand) {
          if(autolaststand) {
            player forcelaststand();
          }

          continue;
        }

        if(autorevive) {
          player exit("<dev string:xd9>");
        }
      }
    }

    setDvar(@ "hash_9564fda23c9d6dbd", 0);
    setDvar(@ "hash_a28e203d53e8292d", 0);
    setDvar(@ "hash_13d8008e8edc58d5", "<dev string:xf0>");
    waitframe();
  }
}

function private forcelaststand() {
  if(!isDefined(self.perks["<dev string:xf3>"])) {
    perk::giveperk("<dev string:xf3>");
  }

  self dodamage(self.maxhealth * 2, self.origin, self, undefined, "<dev string:x109>");
}

function private function_cd6ad26967e91ea3() {
  level endon(#"game_ended");
  setdvarifuninitialized(@ "hash_a9e6f66d5c357e7e", 0);

  while(true) {
    testval = getdvarint(@ "hash_a9e6f66d5c357e7e", 0);

    if(!testval) {
      wait 0.5;
      continue;
    }

    setDvar(@ "hash_a9e6f66d5c357e7e", 0);
    eplayer = level.players[0];
    var_bac0ba390669f6f2 = level.players[1];
    var_eb04aa539c0c2206 = level.players[2];
    assert(isPlayer(eplayer));

    switch (testval) {
      case 1:
        if(!isDefined(var_bac0ba390669f6f2)) {
          iprintlnbold("<dev string:x11a>");
          break;
        }

        pistolobj = eplayer player::function_bb5faf1c22bd8139();

        if(!isDefined(pistolobj)) {
          iprintlnbold("<dev string:x127>");
          break;
        }

        eplayer dodamage(eplayer.health + 200, var_bac0ba390669f6f2.origin, var_bac0ba390669f6f2, var_bac0ba390669f6f2, "<dev string:x13e>", var_bac0ba390669f6f2.primaryweaponobj, "<dev string:x14f>");
        var_bac0ba390669f6f2 hudoutlineenable("<dev string:x15b>");
        iprintlnbold("<dev string:x16f>");
        break;
      case 2:
        if(!(isDefined(var_bac0ba390669f6f2) && isDefined(var_eb04aa539c0c2206))) {
          iprintlnbold("<dev string:x179>");
          break;
        }

        pistolobj = eplayer player::function_bb5faf1c22bd8139();

        if(!isDefined(pistolobj)) {
          iprintlnbold("<dev string:x127>");
          break;
        }

        eplayer dodamage(eplayer.health + 200, var_bac0ba390669f6f2.origin, var_bac0ba390669f6f2, var_bac0ba390669f6f2, "<dev string:x13e>", var_bac0ba390669f6f2.primaryweaponobj, "<dev string:x14f>");
        wait 1;
        var_bac0ba390669f6f2 dodamage(var_bac0ba390669f6f2.health + 200, var_eb04aa539c0c2206.origin, var_eb04aa539c0c2206, var_eb04aa539c0c2206, "<dev string:x13e>", var_eb04aa539c0c2206.primaryweaponobj, "<dev string:x14f>");
        var_bac0ba390669f6f2 hudoutlineenable("<dev string:x15b>");
        iprintlnbold("<dev string:x16f>");
        break;
      case 3:
        if(!(isDefined(var_bac0ba390669f6f2) && isDefined(var_eb04aa539c0c2206))) {
          iprintlnbold("<dev string:x179>");
          break;
        }

        var_bac0ba390669f6f2 dodamage(var_bac0ba390669f6f2.health + 200, eplayer.origin, eplayer, eplayer, "<dev string:x13e>", eplayer.primaryweaponobj, "<dev string:x14f>");
        wait 1;
        eplayer dodamage(eplayer.health + 200, var_eb04aa539c0c2206.origin, var_eb04aa539c0c2206, var_eb04aa539c0c2206, "<dev string:x13e>", var_eb04aa539c0c2206.primaryweaponobj, "<dev string:x14f>");
        iprintlnbold("<dev string:x190>");
        break;
      case 4:
        if(!(isDefined(var_bac0ba390669f6f2) && isDefined(var_eb04aa539c0c2206))) {
          iprintlnbold("<dev string:x179>");
          break;
        }

        pistolobj = eplayer player::function_bb5faf1c22bd8139();

        if(!isDefined(pistolobj)) {
          iprintlnbold("<dev string:x127>");
          break;
        }

        eplayer dodamage(eplayer.health + 200, var_bac0ba390669f6f2.origin, var_bac0ba390669f6f2, var_bac0ba390669f6f2, "<dev string:x13e>", var_bac0ba390669f6f2.primaryweaponobj, "<dev string:x14f>");
        var_bac0ba390669f6f2 hudoutlineenable("<dev string:x15b>");
        iprintlnbold("<dev string:x16f>");
        var_bac0ba390669f6f2 waittill(#"last_stand_enter");
        wait 1;
        var_bac0ba390669f6f2 dodamage(var_bac0ba390669f6f2.health + 200, var_eb04aa539c0c2206.origin, var_eb04aa539c0c2206, var_eb04aa539c0c2206, "<dev string:x13e>", var_eb04aa539c0c2206.primaryweaponobj, "<dev string:x14f>");
        break;
      case 5:
        if(!(isDefined(var_bac0ba390669f6f2) && isDefined(var_eb04aa539c0c2206))) {
          iprintlnbold("<dev string:x179>");
          break;
        }

        var_eb04aa539c0c2206 dodamage(var_eb04aa539c0c2206.health + 200, var_bac0ba390669f6f2.origin, var_bac0ba390669f6f2, var_bac0ba390669f6f2, "<dev string:x13e>", var_bac0ba390669f6f2.primaryweaponobj, "<dev string:x14f>");
        var_bac0ba390669f6f2 hudoutlineenable("<dev string:x15b>");
        iprintlnbold("<dev string:x16f>");
        var_bac0ba390669f6f2 waittill(#"last_stand_enter");
        var_bac0ba390669f6f2 hudoutlinedisable();
        wait 1;
        bleedout();
        break;
    }
  }
}

function private function_28aaad601277e9e3() {
  while(true) {
    host = undefined;

    if(getdvarint(@ "hash_d475fd19488b5a6d", 0) == 1) {
      wait 1;

      foreach(player in level.players) {
        if(player ishost()) {
          host = player;
          break;
        }
      }

      if(player::isinlaststand(host) || host.liveragdoll) {
        foreach(player in level.players) {
          if(player.team == host.team && isbot(player) && isalive(player)) {
            player setOrigin(host.origin + (0, 0, 18));
            host.reviver = player;
            wait 0.5;
            break;
          }
        }

        if(isDefined(host.reviver)) {
          presstime = level.laststandrevivetimer + 1;
          host.reviver botpressbutton("<dev string:x1ad>", presstime);
          wait presstime + 0.5;

          if(player::isinlaststand(host) || host.liveragdoll) {
            host.reviver botpressbutton("<dev string:x1ad>", presstime);
          }
        }
      } else {
        iprintlnbold("<dev string:x1b1>");
      }

      setdevdvar(@ "hash_d475fd19488b5a6d", 0);
    } else if(getdvarint(@ "hash_b5de345e9da778b5", 0) == 1) {
      wait 1;

      while(true) {
        victim = undefined;

        foreach(player in level.players) {
          if(player::isinlaststand(player)) {
            victim = player;
            break;
          }
        }

        if(!isDefined(victim)) {
          iprintlnbold("<dev string:x21d>");
          break;
        }

        foreach(player in level.players) {
          if(isbot(player) && isalive(player) && player.team == victim.team) {
            player setOrigin(victim.origin + (0, 0, 18));
            victim.reviver = player;
            wait 0.5;
            break;
          }
        }

        if(isDefined(victim.reviver)) {
          presstime = level.laststandrevivetimer + 1;
          victim.reviver botpressbutton("<dev string:x1ad>", presstime);
          wait presstime + 0.5;

          if(player::isinlaststand(victim)) {
            victim.reviver botpressbutton("<dev string:x1ad>", presstime);
          }

          break;
        }

        setdevdvar(@ "hash_b5de345e9da778b5", 0);
      }
    } else if(getdvarint(@ "hash_d475fd19488b5a6d", 0) == 2) {
      foreach(player in level.players) {
        if(player ishost() && player::isinlaststand(player)) {
          player thread exit("<dev string:xd9>");
          break;
        }
      }

      setdevdvar(@ "hash_d475fd19488b5a6d", 0);
    } else if(getdvarint(@ "hash_d475fd19488b5a6d", 0) == 3) {
      wait 1;

      foreach(player in level.players) {
        if(player ishost()) {
          host = player;
          break;
        }
      }

      foreach(player in level.players) {
        if(player.team == host.team && isbot(player) && isalive(player)) {
          player setOrigin(host.origin + (0, 0, 18));
          host.reviver = player;
          wait 0.5;
          break;
        }
      }

      if(isDefined(host.reviver)) {
        host function_715e8b27564eeece(0);
        host stopliveragdoll();

        if(isDefined(host.var_306b244cebdf23e6)) {
          host.var_306b244cebdf23e6 setdevtext("<dev string:x24f>");
          host.var_306b244cebdf23e6.color = (1, 1, 1);
        } else {
          host iprintlnbold("<dev string:x24f>");
        }
      }

      setdevdvar(@ "hash_d475fd19488b5a6d", 0);
    }

    wait 1;
  }
}

function private function_890862c8bafd8718() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_eb12fbdb604176fb", 0) != 0) {
      setDvar(@ "hash_eb12fbdb604176fb", 0);
      localplayer = level.players[0];

      foreach(bot in level.players) {
        if(bot != localplayer && isbot(bot) && localplayer.team == bot.team) {
          function_625edf05d21d1ab9(bot, localplayer);
          break;
        }
      }
    }

    if(getdvarint(@ "hash_12b095ece3375ee2", 0) != 0) {
      setDvar(@ "hash_12b095ece3375ee2", 0);
      localplayer = level.players[0];

      if(!player::isinlaststand(localplayer)) {
        foreach(bot in level.players) {
          if(player::isinlaststand(bot)) {
            localplayer = bot;
            break;
          }
        }
      }

      foreach(bot in level.players) {
        if(bot != localplayer && isbot(bot) && localplayer.team != bot.team) {
          function_625edf05d21d1ab9(bot, localplayer);
          break;
        }
      }
    }

    if(getdvarint(@ "hash_b81bebd8a028bd0a", 0) != 0) {
      setDvar(@ "hash_b81bebd8a028bd0a", 0);
      localplayer = level.players[0];

      foreach(bot in level.players) {
        if(bot != localplayer && isbot(bot) && player::isaliveandnotinlaststand(bot) && bot.team == localplayer.team) {
          if(!bot.hasselfrevivetoken) {
            bot namespace_9d8e359c3b1041e5::addrespawntokensharedfunc();
          }

          bot forcelaststand();
          wait 1;
          bot.var_d58dcecf776f41ff = 1;
          bot utility::waittill_any_timeout(10, "<dev string:x273>");
          bot.var_d58dcecf776f41ff = undefined;
          break;
        }
      }
    }

    wait 1;
  }
}

function private function_625edf05d21d1ab9(bot, downedplayer, directionvector) {
  assert(isDefined(bot));
  assert(isDefined(downedplayer));

  if(!player::isinlaststand(downedplayer)) {
    return;
  }

  if(!isDefined(directionvector)) {
    directionvector = (1, 0, 0);
  }

  var_a9af1f4803673565 = downedplayer.origin + vectornormalize2(directionvector) * 50;
  bot setOrigin(var_a9af1f4803673565, 1);
  bot namespace_c54aa8935cdfac9f::function_cdc8a7497ee4f596(downedplayer.origin);
  wait 0.5;
  bot botpressbutton("<dev string:x1ad>", 8);
}

function private function_3c0e58d5c6da29d7(params) {
  if(level.laststand) {
    self endon(#"death");
    var_cb94c21bfbbeb6f = 16;

    if(level.laststand && !self.var_18fc04db96df577e) {
      if(!isDefined(level.var_187783ff070d52c9)) {
        level.var_187783ff070d52c9 = 0;
      }

      if(level.var_187783ff070d52c9 < var_cb94c21bfbbeb6f) {
        self.var_18fc04db96df577e = 1;
        var_85cc4ceee30acd7f = self.name;
        devgui::function_9082edeb5db93280("<dev string:x286>");
        devgui::function_cd4e263c1f3018ae(var_85cc4ceee30acd7f, "<dev string:x29c>" + var_85cc4ceee30acd7f + "<dev string:x2a9>" + self getentitynumber(), &function_c14202a5cdad535f);
        devgui::function_77df7fe7dd273e10();
        devgui::function_9082edeb5db93280("<dev string:x2ab>");
        devgui::function_cd4e263c1f3018ae(var_85cc4ceee30acd7f, "<dev string:x2c3>" + var_85cc4ceee30acd7f + "<dev string:x2a9>" + self getentitynumber(), &function_c778039ea5bbf0e0);
        devgui::function_77df7fe7dd273e10();
        devgui::function_9082edeb5db93280("<dev string:x2d2>");
        devgui::function_cd4e263c1f3018ae(var_85cc4ceee30acd7f, "<dev string:x2f4>" + var_85cc4ceee30acd7f + "<dev string:x2a9>" + self getentitynumber(), &function_1c3b24c5be40760f);
        devgui::function_77df7fe7dd273e10();
        level.var_187783ff070d52c9++;
      }
    }
  }
}

function private function_21cdfa577756413b() {
  if(level.laststand) {
    wait 0.5;
    devgui::function_9082edeb5db93280("<dev string:x30d>");
    devgui::function_cd4e263c1f3018ae("<dev string:x31e>", "<dev string:x334>", &debug_laststand, 1);
    devgui::function_77df7fe7dd273e10();
  }
}

function private debug_laststand(params) {
  var_36da1c526f24a2 = 5;

  while(true) {
    foreach(player in level.players) {
      if(isDefined(player.laststandreviveent)) {
        print3d(player.laststandreviveent.origin, "<dev string:x34a>", (1, 1, 1), 1, 0.25);
        print3d(player.laststandreviveent.origin - (0, 0, var_36da1c526f24a2), "<dev string:x35a>" + (player.laststandreviveent.curprogress ?? 0) / 1000 + "<dev string:x365>" + (player.laststandreviveent.usetime ?? 0) / 1000 + "<dev string:x367>", (1, 1, 1), 1, 0.25);
        print3d(player.laststandreviveent.origin - (0, 0, var_36da1c526f24a2 * 2), "<dev string:x370>" + (player.timeuntilbleedout ?? function_cdd86fac23561cba()), (1, 1, 1), 1, 0.25);
      }
    }

    waitframe();
  }
}

function private function_c14202a5cdad535f(params) {
  var_85cc4ceee30acd7f = params[0];
  n_ent_num = params[1];

  if(isDefined(n_ent_num)) {
    n_ent_num = int(n_ent_num);
  }

  foreach(player in level.players) {
    if(isDefined(var_85cc4ceee30acd7f) && player.name == var_85cc4ceee30acd7f || player getentitynumber() == n_ent_num) {
      if(player::isinlaststand(player)) {
        player.var_bf82e408b7a0e3c3 = 1;
      } else {
        player dodamage(player.health + 666, player.origin, player);
      }

      break;
    }
  }
}

function private function_c778039ea5bbf0e0(params) {
  var_85cc4ceee30acd7f = params[0];

  if(var_85cc4ceee30acd7f == "player:me") {
    var_85cc4ceee30acd7f = getDvar(@ "hash_6680968c4b8d69c3");
    setDvar(@ "hash_6680968c4b8d69c3", "");
  }

  n_ent_num = isDefined(params[1]) ? int(params[1]) : -1;
  var_ba4ff82a8b4ce781 = params[2];

  foreach(player in level.players) {
    if(isDefined(var_85cc4ceee30acd7f) && player.name == var_85cc4ceee30acd7f || n_ent_num != -1 && player getentitynumber() == n_ent_num) {
      reviver = undefined;

      foreach(other_player in level.players) {
        if(isalive(other_player) && player != other_player && player.team == other_player.team) {
          reviver = other_player;
          break;
        }
      }

      if(!isDefined(reviver)) {
        reviver = player;
      }

      if(player::isinlaststand(player)) {
        if(var_ba4ff82a8b4ce781) {
          player thread exit("last_stand_self_revive");
        } else if(isDefined(player.laststandreviveent)) {
          reviver.var_ca5395c82bface3c = 1;

          if(reviver == player) {
            reviver.var_847214b1ff739bfc = 1;
          }

          player.var_85e846fdb8674638 = 1;
          player.laststandreviveent notify(#"trigger", reviver);
          player utility::waittill_any_return_no_endon_death("death_or_disconnect", "last_stand_exit");
          reviver.var_ca5395c82bface3c = undefined;
          reviver.var_847214b1ff739bfc = undefined;
        }
      } else if(isDefined(player.var_9219230342b14e47)) {
        player.var_9219230342b14e47 notify(#"trigger", player);
      } else if(isDefined(level.revivetriggers) && isDefined(level.revivetriggers[player.guid])) {
        if(var_ba4ff82a8b4ce781) {
          var_e274c65ecec4cb4 = player.team ? player squad_utility::getsquadmembers(player.team, 1).size > 0 : 0;

          if(var_e274c65ecec4cb4) {
            player teamrevive::respawn();
          }
        } else {
          icon = level.revivetriggers[player.guid];
          icon.reviver = reviver;
          reviver.var_ca5395c82bface3c = 1;
          level teamrevive::function_6036ecefbef406f8(icon, "cyber_revive_icon", "usable", reviver, 1, "cyber_revive_icon");
          icon waittill(#"finished_use");
          reviver.var_ca5395c82bface3c = undefined;
        }
      }

      break;
    }
  }
}

function private function_1c3b24c5be40760f(params) {
  var_85cc4ceee30acd7f = params[0];
  n_ent_num = params[1];

  if(isDefined(n_ent_num)) {
    n_ent_num = int(n_ent_num);
  }

  foreach(player in level.players) {
    if(isDefined(var_85cc4ceee30acd7f) && player.name == var_85cc4ceee30acd7f || player getentitynumber() == n_ent_num) {
      if(player function_ed4da7e5751eed47()) {
        player function_a2e03a85015b1897();
      }

      break;
    }
  }
}

function hasselfrevivetoken() {
  player = self;

  if(common_item::items_isenabled()) {
    return (player function_7072b516e6cffb7c() > 0);
  }

  return false;
}

function sethasselfrevivetokenextrainfo(value) {
  if(value) {
    self.game_extrainfo |= 2048;
    return;
  }

  self.game_extrainfo &= ~2048;
}

function function_75e6bc3d39e1f2bb(reviver, var_32fdc9399bcba483) {
  self notify(#"hash_87cb633ab3fb7586");
  self endon(#"hash_87cb633ab3fb7586");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!player::isinlaststand(self)) {
    return;
  }

  self.var_5a6f47ef38f87fcd = 1;
  n_timeout = 8;

  while(player::isinlaststand(self) && !self.var_cc09887c7db65ab5) {
    if(n_timeout <= 0) {
      break;
    }

    waitframe();
    n_timeout -= level.framedurationseconds;
  }

  if(self.beingrevived) {
    player::setbeingrevivedinternal(0);
    var_5246423b9a484656 = reviver;

    if(!isDefined(reviver)) {
      reviver = self;
    }

    if(isDefined(self.reviver)) {
      reviver = self.reviver;
    }

    exit(var_32fdc9399bcba483, var_5246423b9a484656);
  } else {
    exit(var_32fdc9399bcba483, reviver);
  }

  if(level.var_894cf9c132c87505) {
    setplayerbeingrevivedextrainfo(0);
  }

  function_7727fd17a0e3edc(0);
  function_88f2cf43970c4a42(0);
  self.health = self.maxhealth;
}

function function_32c932b93ae81fa2() {
  return level.gametypebundle.var_2b3257587fa3130f;
}

function function_7727fd17a0e3edc(state) {
  omnvarname = function_32c932b93ae81fa2() ? "ui_reviving" : "ui_securing";
  self setclientomnvar(omnvarname, state);
}

function function_88f2cf43970c4a42(value) {
  omnvarname = function_32c932b93ae81fa2() ? "ui_reviving_progress" : "ui_securing_progress";
  self setclientomnvar(omnvarname, value);
}

function private function_90d749febff3150(revivee) {
  if(revivee.beingrevived) {
    revivee.var_3ded14e19d81ef7e = 1;
  }
}

function private function_10f71e4322c49a0f(reviver, var_28fd2832030be6ac) {
  if(function_b5502c5e2119ad7f(reviver, var_28fd2832030be6ac)) {
    return "player_drag_revive";
  }

  return level.var_3e5605730504d2c;
}

function private function_b5502c5e2119ad7f(reviver, var_28fd2832030be6ac) {
  if(var_28fd2832030be6ac) {
    return false;
  }

  if(!utility::issharedfuncdefined(#"hash_9029b3d3fbeda72", #"hash_688f5b29fcf2efb2")) {
    return false;
  }

  if(reviver.var_4d17c5af032d909a) {
    return false;
  }

  var_1275c6b9df04085e = getdvarint(@ "hash_9b3da8e8f843c25b", 0) > 0;
  var_29dee66c3334d4d3 = reviver val::get("crouch");
  return var_1275c6b9df04085e && var_29dee66c3334d4d3;
}