/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\smoke_grenade.gsc
*********************************************************/

#using script_16703a7a81b5d957;
#using script_16ea1b94f0f381b3;
#using script_2d110487966779fc;
#using scripts\mp\common\weapons\underbarrel.gsc;
#using script_34d8cc089bba023e;
#using script_3528d80049ffbcc0;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\common\equipment\molotov.gsc;
#using script_5ad24b30e5045cbe;
#using script_629fd7d4479d556d;
#using script_734dce84c468439b;
#using script_74b851b7aa1ef32d;
#using script_762e73cd6088bff;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using scripts\common\ae_utility;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\ent_manager;
#using scripts\mp\equipment;
#using scripts\mp\gamelogic;
#using scripts\mp\telemetry_mp;
#using scripts\mp\weapons;

#namespace smoke_grenade;

function autoexec smokegrenade_init() {
  utility::flag_wait("equipment_initialized");
  perkfunctions::function_deeb2f40153920c7("smoke_grenade", &function_19249817199475c);
  weapons::registerusedcallback("smoke_grenade", &smokegrenadeused);

  if(game_utility::function_c446c60d2979dbfe()) {
    weapons::registeragentusedcallback("smoke_grenade", &smokegrenadeused);
  }

  if(!utility::callsharedfunc(#"hash_d17d31abbd59d905", #"hash_93bde91ae637affe")) {
    level callback::add(#"hash_851f50ff5797e453", &function_52037f1beb2ed379);
  }

  underbarrel::function_ad8d55243cf37b5b("specialty_ub_smoke", &smokegrenadeused);
}

function function_19249817199475c() {
  tableinfo = weapon::getequipmenttableinfo("equip_smoke");
  self.bundle = tableinfo.bundle;
  thread function_2d71fed989bc3e22();
  self detonate();
}

function smokegrenadeused(grenade, isgl, objweapon) {
  grenade thread script::notifyafterframeend("death", "end_explode");
  grenade endon(#"end_explode");

  if(isgl) {
    tableinfo = weapon::getequipmenttableinfo("equip_smoke_gl");
    assert(isDefined(tableinfo), "<dev string:x24>");
    grenade.bundle = tableinfo.bundle;
    grenade.isgl = 1;
  } else {
    bundle = equipment::function_3637cad9a44ab42("equip_smoke");
    assert(isDefined(bundle), "<dev string:x82>");
    grenade.bundle = bundle;
    grenade.isgl = 0;
  }

  grenade thread function_f20c1cb519af4d7c(grenade.bundle);

  if(isgl) {
    grenade waittill(#"missile_stuck", stuckto, hitent, surfacetype, velocity, position, normal);

    if(!isDefined(self)) {
      grenade delete();
      return;
    }

    grenade = grenade.owner function_edace11ebd352748(grenade);
  } else if(grenade.bundle.var_e36b84555e7df1d3 && grenade.weapon_object hasattachmenthash(grenade.bundle.var_e36b84555e7df1d3)) {
    grenade waittill(#"missile_stuck", stuckto, hitent, surfacetype, velocity, position, normal);
    grenade detonate();
  } else {
    grenade waittill(#"explode", position);
  }

  bundle = equipment::function_3637cad9a44ab42(grenade.equipmentref);

  if(level.equipment.protable[grenade.equipmentref]) {
    if(!isDefined(level.equipment.protable[grenade.equipmentref].var_b56563f040bb2ae0)) {
      level.equipment.protable[grenade.equipmentref].var_b56563f040bb2ae0 = bundle.smokeduration;
    }
  } else if(!isDefined(level.equipment.table[grenade.equipmentref].var_b56563f040bb2ae0)) {
    level.equipment.table[grenade.equipmentref].var_b56563f040bb2ae0 = bundle.smokeduration;
  }

  grenade thread function_2d71fed989bc3e22(position);

  if(self) {
    self.var_30ecd6092c6ceb96 = grenade.bundle.useweapon;
  }
}

function function_2d71fed989bc3e22(position = self.origin) {
  bundle = self.bundle;
  assert(isDefined(bundle), "<dev string:xea>");
  self.owner notify(#"hash_16149e56dde49598", position, bundle);
  thread smokegrenadeexplode(position, self.owner, bundle);
  thread sfx_smoke_grenade_smoke(position, bundle);

  if(isDefined(self.owner)) {
    self.owner thread monitorsmokeactive(bundle);
  }

  challenges::function_3d7a169dbae062fb("equip_smoke", self.owner, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
}

function sfx_smoke_grenade_smoke(position, bundle) {
  wait 0.2;
  soundorg = spawn("script_origin", position);
  soundorg.targetname = "sfx_smoke_grenade_smoke";
  soundorg playLoopSound(bundle.var_cb7e332a23700744 ?? "smoke_grenade_smoke_lp");
  soundorg ent_manager::registerspawncount(1);
  waittime = bundle.smokeduration - 4;

  if(waittime > 0) {
    wait waittime;
  }

  thread utility::play_sound_in_space(bundle.var_7c0ba4a1b6413274 ?? "smoke_grenade_smoke_tail", position);
  wait 0.3;

  if(isDefined(soundorg)) {
    soundorg stoploopsound();
  }

  soundorg ent_manager::deregisterspawn();
  soundorg delete();
}

function private function_f20c1cb519af4d7c(bundle) {
  self endon(#"explode");
  self endon(#"death");
  self waittill(#"missile_water_impact", impactdata);
  self notify(#"end_explode");
  thread function_4d140625619072c2(bundle);
}

function private function_4d140625619072c2(bundle) {
  self endon(#"explode");
  self endon(#"death");

  if(self.isgl) {
    if(!isDefined(self.owner)) {
      self delete();
      return;
    }

    grenade = self.owner function_edace11ebd352748(self);
  } else {
    self waittill(#"missile_stuck", stuckdata);
    grenade = self;
  }

  position = grenade.origin;
  grenade thread smokegrenadeexplode(position, undefined, bundle);
  grenade thread sfx_smoke_grenade_smoke(position, bundle);

  if(isDefined(grenade.owner)) {
    grenade.owner thread monitorsmokeactive(grenade.bundle);
  }
}

function smokegrenadeexplode(position, owner, bundle) {
  level endon(#"game_ended");

  if(isDefined(self.owner)) {
    broadcaststealthevent(self.owner, "explosion_small", 0, self.origin);
  }

  thread smoke_grenade_createtrigger(position, self.owner, self.team, bundle);
  smokedelay = isDefined(bundle) && isDefined(bundle.smokedelay) ? self.bundle.smokedelay : 1;
  smokeduration = isDefined(bundle) && isDefined(bundle.smokeduration) ? bundle.smokeduration : 9.25;
  wait smokedelay;
  thread smokegrenadegiveblindeye(position, owner, bundle);

  if(bundle.smokeduration > 0) {
    smokeduration = bundle.smokedelay ? bundle.smokeduration - bundle.smokedelay : bundle.smokeduration;
    params = {
      #endtime: gettime() + smokeduration * 1000, #smokeradius: bundle.smokeradius, #position: position
    };
    level callback::callback("smoke_grenade_explode", params);
  }

  ai::function_5b4f66c4d86eea91(position, bundle.smokeduration, bundle.smokeradius, bundle.var_c350f7193dc273ef, owner);
  id = outline::addoutlineoccluder(position, bundle.smokeradius);
  wait smokeduration - smokedelay;
  outline::removeoutlineoccluder(id);
}

function function_edace11ebd352748(glgrenade) {
  useweapon = glgrenade.bundle.useweapon;
  smokegrenade = weapon::_launchgrenade(useweapon, glgrenade.origin, (0, 0, 0));
  weapons::grenadeinitialize(smokegrenade, makeweapon(useweapon));
  glgrenade hide();
  smokegrenade.bundle = glgrenade.bundle;
  glgrenade thread entity::deleteatframeend();
  return smokegrenade;
}

function onplayerdeath(deathdata) {
  victim = deathdata.victim;

  if(!victim || player::isreallyalive(victim) || !level.teambased) {
    return;
  }

  if(victim.var_f7d4c6d621ac90af.size > 0) {
    foreach(trigger in victim.var_f7d4c6d621ac90af) {
      if(trigger.owner) {
        if(victim.attackers) {
          foreach(attacker in victim.attackers) {
            victim function_c5c70e16046f5b4d(deathdata, attacker, trigger, trigger.owner, trigger.smokegrenadebundle.useweapon);
          }

          continue;
        }

        if(victim.attacker) {
          victim function_c5c70e16046f5b4d(deathdata, victim.attacker, trigger, trigger.owner, trigger.smokegrenadebundle.useweapon);
        }
      }
    }
  } else if(victim.attackers) {
    foreach(attacker in victim.attackers) {
      if(!(attacker.var_f7d4c6d621ac90af.size > 0)) {
        continue;
      }

      foreach(trigger in attacker.var_f7d4c6d621ac90af) {
        if(trigger.owner) {
          victim function_c5c70e16046f5b4d(deathdata, attacker, trigger, trigger.owner, trigger.smokegrenadebundle.useweapon);
        }
      }
    }
  } else if(victim.attacker.var_f7d4c6d621ac90af.size > 0) {
    foreach(trigger in victim.attacker.var_f7d4c6d621ac90af) {
      if(trigger.owner) {
        victim function_c5c70e16046f5b4d(deathdata, attacker, trigger, trigger.owner, trigger.smokegrenadebundle.useweapon);
      }
    }
  }

  if(issentient(deathdata.attacker) && issentient(victim)) {
    var_87837b3f71996862 = sighttracepassed(deathdata.attacker getEye(), victim getEye(), 0, deathdata.attacker, victim, 1, "all", 1);
  }

  if(var_87837b3f71996862) {
    if(victim.attackers) {
      foreach(attacker in victim.attackers) {
        victim function_c5c70e16046f5b4d(deathdata, attacker, undefined, var_87837b3f71996862, var_87837b3f71996862.var_30ecd6092c6ceb96);
      }

      return;
    }

    if(victim.attacker) {
      victim function_c5c70e16046f5b4d(deathdata, victim.attacker, undefined, var_87837b3f71996862, var_87837b3f71996862.var_30ecd6092c6ceb96);
    }
  }
}

function smokegrenadegiveblindeye(position, owner, bundle) {
  level endon(#"game_ended");
  struct = spawnStruct();
  struct.blindeyerecipients = [];
  smokegrenademonitorblindeyerecipients(struct, position, owner, bundle);

  foreach(recipient in struct.blindeyerecipients) {
    if(player::isreallyalive(recipient) && isDefined(recipient.perks["specialty_blindeye"])) {
      recipient perk::removeperk("specialty_blindeye");
      recipient perk::removeperk("specialty_snapshot_counter_smoke");
      recipient callback::callback("smokeGrenade_playerRemoveBlindeye");
    }
  }
}

function smokegrenademonitorblindeyerecipients(struct, position, owner, bundle) {
  level endon(#"game_ended");
  var_4e97201786d0d066 = bundle.smokeduration;
  var_d6f3950b536e8358 = bundle.smokeradius;

  if(bundle.var_7671bb90b98282dd) {
    var_4e97201786d0d066 = bundle.var_3d6f62310757442f ?? 0;
    var_d6f3950b536e8358 = bundle.var_f9611360705b6fc9 ?? 0;
  }

  smokedelay = 0;

  if(isDefined(bundle.smokedelay)) {
    smokedelay = bundle.smokedelay;
  }

  endtime = gettime() + (var_4e97201786d0d066 - smokedelay) * 1000;

  if(isDefined(bundle) && isDefined(bundle.var_94c4793021065f16)) {
    endtime += bundle.var_94c4793021065f16 * 1000;
  }

  if(!isDefined(endtime)) {
    iprintlnbold("<dev string:x110>");

    return;
  }

  scoregiven = 0;
  players = [];

  while(gettime() < endtime) {
    players = getplayersinradius(position, var_d6f3950b536e8358);

    if(!scoregiven) {
      if(players.size > 0) {
        if(isDefined(owner) && !arraycontains(players, owner)) {
          scoregiven = 1;
          smokegrenadeequipment = equipment_mp::function_fdc4a655fbde0dec(bundle.useweapon);
          var_66a278f74bdc1621 = weapon::getequipmenttableinfo(smokegrenadeequipment);
          owner namespace_5f4bb62dbf67ff87::doonactionscoreevent(0, "smokeGrenadeBlinded", 0, {
            #objweapon: var_66a278f74bdc1621.objweapon
          });
        }
      }
    }

    foreach(var_4264d66b92995614, recipient in struct.blindeyerecipients) {
      if(!isDefined(recipient)) {
        struct.blindeyerecipients[var_4264d66b92995614] = undefined;
        continue;
      }

      playersid = function_f02c63b99c9614c9(players, recipient);

      if((!isDefined(playersid) || !player::isreallyalive(recipient)) && isDefined(recipient.perks["specialty_blindeye"])) {
        recipient perk::removeperk("specialty_blindeye");
        recipient perk::removeperk("specialty_snapshot_counter_smoke");
        recipient callback::callback("smokeGrenade_playerRemoveBlindeye");
        struct.blindeyerecipients[var_4264d66b92995614] = undefined;
      }

      if(isDefined(playersid)) {
        players[playersid] = undefined;
      }
    }

    time_left = (endtime - gettime()) * 0.001;

    foreach(player in players) {
      if(!isPlayer(player)) {
        continue;
      }

      player.lastinsmoketime = gettime();
      playerentitynum = player getentitynumber();

      if(isDefined(struct.blindeyerecipients[playerentitynum])) {
        continue;
      }

      if(!player::isreallyalive(player)) {
        continue;
      }

      player perk::giveperk("specialty_blindeye");
      player perk::giveperk("specialty_snapshot_counter_smoke");
      params = {
        #time_left: time_left
      };
      player callback::callback("smokeGrenade_playerGiveBlindeye", params);
      struct.blindeyerecipients[playerentitynum] = player;
    }

    waitframe();
  }
}

function monitorsmokeactive(bundle) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self notify(#"hash_ffd2c3d4a750b83f");
  self endon(#"hash_ffd2c3d4a750b83f");

  print::printgameaction("<dev string:x134>", self);

  self.hasactivesmokegrenade = 1;
  result = utility::waittill_any_timeout(bundle.smokeduration, "death");
  self.hasactivesmokegrenade = 0;

  print::printgameaction("<dev string:x14c>", self);
}

function smoke_grenade_createtrigger(position, owner, team, bundle) {
  if(!isDefined(level.smokegrenadesettings)) {
    level.smokegrenadesettings = {
      #var_930cdb7d4b9312d2: 0
    };
  }

  triggermaxsize = bundle.smokeradius;
  trigger = spawn("trigger_radius", position, 0, triggermaxsize, triggermaxsize);
  trigger ent_manager::registerspawn(1, &sweepsmoke);
  trigger endon(#"death");
  trigger.owner = owner;
  trigger.team = team;
  trigger.smokegrenadebundle = bundle;
  trigger.grenade = self;

  if(bundle.var_c7709714d768097c && self.weapon_object hasattachmenthash(bundle.var_c7709714d768097c)) {
    trigger.var_341c7de33aaf015d = 1;
  }

  trigger.playersintrigger = [];

  if(utility::issharedfuncdefined(#"game", #"makeenterexittrigger")) {
    [[utility::getsharedfunc(#"game", #"makeenterexittrigger")]](trigger, &function_56ca448dca08569d, &function_449ca741441193f5);
  }

  if(level.smokegrenadesettings.var_930cdb7d4b9312d2 == 0) {
    level callback::add(#"hash_244314ef9125e636", &onplayerdeath);
  }

  if(bundle.var_b671ca41265c3b96) {
    if(utility::callsharedfunc(#"hash_d17d31abbd59d905", #"hash_93bde91ae637affe")) {
      utility::callsharedfunc(#"hash_d17d31abbd59d905", #"register", trigger, trigger.origin, triggermaxsize, triggermaxsize, bundle.smokeduration * 1000);
    } else {
      function_ddf1350eb373cb5b(position, triggermaxsize);
      var_184e4da13be19a8c = bundle.var_184e4da13be19a8c ?? 0.5;
      owner thread function_ca33847e29ecb4fc(position, triggermaxsize, var_184e4da13be19a8c, trigger);
    }
  }

  if(isDefined(level.var_fac89da8d0c9e82f)) {
    foreach(CombatHolo in level.var_fac89da8d0c9e82f) {
      if(isDefined(CombatHolo.decoy) && !CombatHolo.decoy.var_918f5731d316cbc) {
        if(CombatHolo.decoy istouching(trigger)) {
          CombatHolo.decoy notify(#"hash_fcabc713fb442a93", owner);
        }
      }
    }
  }

  level.smokegrenadesettings.var_930cdb7d4b9312d2++;
  wait bundle.smokeduration;
  level.smokegrenadesettings.var_930cdb7d4b9312d2--;

  if(level.smokegrenadesettings.var_930cdb7d4b9312d2 == 0) {
    level callback::remove(#"hash_244314ef9125e636", &onplayerdeath);
  }

  trigger thread smoke_grenade_destroytrigger();
}

function function_52037f1beb2ed379(params) {
  params.grenade endon(#"death");
  params.grenade waittill(#"hash_23a6896c6991e7b7");
  params.grenade molotov::function_884f345c3db7df55(1);
}

function function_ca33847e29ecb4fc(position, triggermaxsize, var_184e4da13be19a8c, trigger) {
  trigger endon(#"hash_c432d749097dcda4");

  while(true) {
    self waittill(#"molotov_used", grenade);
    wait var_184e4da13be19a8c;
    function_5de00c431b0983d8(position, triggermaxsize, grenade);
  }
}

function function_ddf1350eb373cb5b(position, triggermaxsize) {
  foreach(grenade in level.grenades) {
    function_5de00c431b0983d8(position, triggermaxsize, grenade);
  }
}

function function_5de00c431b0983d8(position, triggermaxsize, grenade) {
  if(isDefined(grenade.origin) && distancesquared(grenade.origin, position) < triggermaxsize * triggermaxsize && trace::ray_trace_passed(grenade.origin, position)) {
    grenade notify(#"hash_23a6896c6991e7b7", grenade);
  }
}

function sweepsmoke() {
  thread smoke_grenade_destroytrigger();
}

function smoke_grenade_destroytrigger() {
  self notify(#"hash_c432d749097dcda4");

  foreach(player in self.playersintrigger) {
    if(!isDefined(player)) {
      continue;
    }

    player thread function_6b627e558ba57716(self, 1);
  }

  ent_manager::deregisterspawn();
  utility::callsharedfunc(#"hash_d17d31abbd59d905", #"hash_8f0ee43079ae77e3", self);
  self delete();
}

function function_ce56ffe79e60fa8c(player, trigger) {
  if(!isDefined(player.var_f7d4c6d621ac90af)) {
    player.var_f7d4c6d621ac90af = [];
  }

  if(player.var_f7d4c6d621ac90af.size == 0 && isDefined(trigger.smokegrenadebundle.smokepostfxbundle)) {
    pbgpostfxbundlestart(player, trigger.smokegrenadebundle.smokepostfxbundle);
  }

  entnum = trigger getentitynumber();
  player.var_f7d4c6d621ac90af[entnum] = trigger;
  player.var_ac6830fc9a3124c2 = 1;

  if(!isDefined(player.challengedata)) {
    player.challengedata = {};
  }

  if(!isDefined(player.challengedata.var_6a4ef82c9fb1fcf9)) {
    player.challengedata.var_6a4ef82c9fb1fcf9 = [];
  }

  player.challengedata.var_2b356a409291ef2f = gettime();

  if(utility::callsharedfunc(#"hash_d17d31abbd59d905", #"hash_93bde91ae637affe")) {
    callback::callback(#"hash_68c2b2b3fda7e07f", {
      #bundle: trigger.smokegrenadebundle, #trigger: trigger, #player: player
    });
  } else if(trigger.smokegrenadebundle.var_9e40ef6aa8652378) {
    player utility::callsharedfunc(#"molotov", #"hash_4083464def81198e", 1);
    player utility::callsharedfunc(#"napalm_strike", #"hash_50a3e263ce95377", 0.1, 1);
  }

  return entnum;
}

function function_6b627e558ba57716(trigger, var_d31fd99f458f8329) {
  assert(isDefined(trigger), "<dev string:x166>");

  if(isagent(self)) {
    self.var_616dfb87dac698a6 = 0;
  } else if(isPlayer(self) && self.var_ac6830fc9a3124c2) {
    if(!isDefined(trigger)) {
      return;
    }

    self.var_ac6830fc9a3124c2 = 0;

    if(!var_d31fd99f458f8329) {
      self.var_8464c08cbf25a47c = 1;

      if(!isDefined(self.challengedata)) {
        self.challengedata = {};
      }

      if(!isDefined(self.challengedata.var_6a4ef82c9fb1fcf9)) {
        self.challengedata.var_6a4ef82c9fb1fcf9 = [];
      }
    }

    self.challengedata.var_ae20800a5a45c347 = gettime();
    self.challengedata.var_4e9796d05376ef4b = self.challengedata.var_2b356a409291ef2f - self.challengedata.var_ae20800a5a45c347;
    var_d688e00f6cfaa9e5 = {
      #var_7281b8c7ce2d07b0: "smoked", #duration: self.challengedata.var_4e9796d05376ef4b, #equipmentref: "equip_smoke", #var_546340eb02d7811f: trigger.grenade, #victim: self, #attacker: trigger.owner
    };
    callback::callback(#"hash_10e686549630fd9f", var_d688e00f6cfaa9e5);
  }

  if(isDefined(self.var_f7d4c6d621ac90af)) {
    self.var_f7d4c6d621ac90af[trigger getentitynumber()] = undefined;
  }

  var_9a67c11db2c29649 = !isDefined(self.var_f7d4c6d621ac90af) || self.var_f7d4c6d621ac90af.size == 0;

  if(isPlayer(self) && var_9a67c11db2c29649 && isDefined(trigger.smokegrenadebundle.smokepostfxbundle)) {
    pbgpostfxbundleend(self, trigger.smokegrenadebundle.smokepostfxbundle);
  }

  callback::callback(#"hash_94c378f17366e439", {
    #trigger: trigger, #player: self
  });
}

function function_56ca448dca08569d(player, trigger) {
  if(isagent(player)) {
    player.var_616dfb87dac698a6 = 1;
  }

  if(!isPlayer(player)) {
    return;
  }

  if(player killstreak::isjuggernaut()) {
    return;
  }

  if(!player player::isreallyalive()) {
    return;
  }

  if(isDefined(trigger.playersintrigger[player getentitynumber()])) {
    return;
  }

  trigger.playersintrigger[player getentitynumber()] = player;
  player thread function_ce56ffe79e60fa8c(player, trigger);
}

function function_449ca741441193f5(player, trigger) {
  trigger.playersintrigger[player getentitynumber()] = undefined;
  player thread function_6b627e558ba57716(trigger);
}

function smoke_grenade_clear() {
  if(isDefined(self.var_f7d4c6d621ac90af)) {
    foreach(smoke_trigger in self.var_f7d4c6d621ac90af) {
      if(!isDefined(smoke_trigger)) {
        continue;
      }

      smoke_trigger.playersintrigger[self getentitynumber()] = undefined;
    }
  }

  self.var_f7d4c6d621ac90af = undefined;
}

function function_c5c70e16046f5b4d(deathdata, attacker, trigger, owner, useweapon) {
  victim = self;
  attackerinsmoke = attacker.var_f7d4c6d621ac90af.size > 0;

  if(!useweapon) {
    return;
  }

  if(!damage::_validateattacker(attacker)) {
    return;
  }

  if(!player_utility::playersareenemies(owner, victim) || !player_utility::playersareenemies(attacker, victim)) {
    return;
  }

  smokegrenadeequipment = equipment_mp::function_fdc4a655fbde0dec(useweapon);
  var_66a278f74bdc1621 = weapon::getequipmenttableinfo(smokegrenadeequipment);
  var_7ad07e4ea1e907a7 = var_66a278f74bdc1621.objweapon;

  if(!isDefined(deathdata.var_9ddf871be4cec067)) {
    deathdata.var_9ddf871be4cec067 = [];
    victim thread gamelogic_mp::threadedsetweaponstatbyname(var_7ad07e4ea1e907a7, 1, "killed_while_debuffed_by", undefined, attacker);
  }

  entnum = owner getentitynumber();

  if(isDefined(deathdata.var_9ddf871be4cec067[entnum])) {
    return;
  }

  if(attacker == owner) {
    if(attackerinsmoke) {
      attacker.var_99732766273aec20 = 1;
    }

    triggerid = isent(trigger) ? trigger getentitynumber() : undefined;
    attacker thread gamelogic_mp::threadedsetweaponstatbyname(var_7ad07e4ea1e907a7, 1, "debuff_kills");
    attacker telemetry_mp::function_89a5d8fb8ed3a4fe(deathdata, attacker, triggerid, var_7ad07e4ea1e907a7);
    attacker thread namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"smoke_finished", var_7ad07e4ea1e907a7);
  } else {
    var_1e117d916013e4b7 = undefined;

    if(trigger.var_341c7de33aaf015d && trigger.smokegrenadebundle.var_c1d023c87ec6f3cf) {
      var_1e117d916013e4b7 = trigger.smokegrenadebundle.var_c1d023c87ec6f3cf;
    }

    owner thread namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_eb91b774466711b0", var_7ad07e4ea1e907a7, var_1e117d916013e4b7);
    owner thread gamelogic_mp::threadedsetweaponstatbyname(var_7ad07e4ea1e907a7, 1, "debuff_assists");
  }

  deathdata.var_9ddf871be4cec067[entnum] = owner;
}

function function_99543ad5d551cdb5() {
  if(!isDefined(self.var_f7d4c6d621ac90af)) {
    return;
  }

  foreach(smoke_trigger in self.var_f7d4c6d621ac90af) {
    if(!isDefined(smoke_trigger.owner)) {
      continue;
    }

    if(self == smoke_trigger.owner) {
      smokegrenadeequipment = equipment_mp::function_fdc4a655fbde0dec(smoke_trigger.smokegrenadebundle.useweapon);
      var_66a278f74bdc1621 = weapon::getequipmenttableinfo(smokegrenadeequipment);
      smoke_trigger.owner thread namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"eqpmt_smoke_capture", var_66a278f74bdc1621.objweapon);
      smoke_trigger.owner thread gamelogic_mp::threadedsetweaponstatbyname(var_66a278f74bdc1621.objweapon, 1, "objective_captures");
      return;
    }
  }
}