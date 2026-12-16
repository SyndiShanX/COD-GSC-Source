/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c1c075eae656377.gsc
**********************************************/

#using script_13131f7e98f45305;
#using script_2b51dca51198db31;
#using script_7ad2134e86d7d2a5;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\flags;

#namespace talking_gun;

function init() {
  callback::add(#"hash_8a9074faaf7b732f", &onplayerrevived);
  callback::add(#"round_ended", &function_176e3df363e0bba6);
  level callback::add(#"player_weapon_change", &function_5ebbb1f91e2134c2);
  level callback::add(#"player_spawned", &onplayerspawn);
}

function function_2def2f1ee721a0ac(event) {
  return event.delay ?? 0;
}

function function_567678816ceef204(event) {
  return event.cooldown ?? 20;
}

function function_ce9747d77638fa63(event) {
  return event.globalcooldown ?? 5;
}

function function_6f35f7c963a0551f(event) {
  return event.omnvar ?? "ui_talkinggun_faceid";
}

function function_e8a267c4e9cd60c9(event) {
  return event.value ?? 0;
}

function function_213fd6214610eede(weaponobj) {
  talkinggun_removeplayer(self);

  if(weaponobj) {
    var_ce3d2c8f8e6ddc56 = weaponobj.var_d6c5c33b303588a.talkinggunbundle;

    if(var_ce3d2c8f8e6ddc56 && var_ce3d2c8f8e6ddc56 != % "") {
      bundle = getscriptbundle(var_ce3d2c8f8e6ddc56);

      if(bundle) {
        function_7240e492db43ecc3(self, bundle, var_ce3d2c8f8e6ddc56);
      }
    }
  }
}

function onplayerspawn(params) {
  function_213fd6214610eede(self.spawnweaponobj);
}

function function_5ebbb1f91e2134c2(params) {
  function_213fd6214610eede(params.weapon);
}

function function_2e6782929b6e174a(eventname, stateid, omnvaroverride) {
  event = level.var_a8294d5810d1d837[eventname];

  if(isDefined(event) && isDefined(event.var_5be5b4bb025603e)) {
    return;
  }

  var_7793e6c10e771390 = spawnStruct();
  var_7793e6c10e771390.eventid = stateid;
  var_7793e6c10e771390.omnvar = omnvaroverride ?? "ui_talkinggun_faceid";

  if(!isDefined(level.event)) {
    level.var_a8294d5810d1d837[eventname] = spawnStruct();
  }

  level.var_a8294d5810d1d837[eventname].var_5be5b4bb025603e = var_7793e6c10e771390;
}

function function_81d5e4c7a8f3d408() {
  self.var_afe3127ca0b9e95a = spawnStruct();
  self.var_afe3127ca0b9e95a.var_af78e19f3eeaf1d0 = 0;
  self.var_afe3127ca0b9e95a.var_b485e53e898e4e3a = 0;
  self.var_afe3127ca0b9e95a.var_9a91eb08d7aa1b0f = [];
  self.var_afe3127ca0b9e95a.var_4854d2890f7b3624 = 0;
  self.var_afe3127ca0b9e95a.var_5d55620147102904 = 0;
  self.var_afe3127ca0b9e95a.var_25559a0ccfa6e87a = 0;
  self.var_afe3127ca0b9e95a.var_c1a895c956099289 = 0;
  self.var_afe3127ca0b9e95a.lastdamagedtime = 0;
  self.var_afe3127ca0b9e95a.var_210a06b1e0340e9f = 1;
  self.var_afe3127ca0b9e95a.lastdeploy = 0;
  self.var_afe3127ca0b9e95a.var_fc684e51af8023e4 = [];
}

function function_dc5c4f6406506684() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_4430c72f38b9e9e5");

  while(true) {
    wait 0.5;

    if(!self.var_afe3127ca0b9e95a) {
      continue;
    }

    carryinggameobject = isDefined(self.carryobject);
    touchinggameobject = self.touchinggameobjects.size > 0;
    usinggameobject = self.usinggameobjects.size > 0;
    activeobjective = carryinggameobject || touchinggameobject || usinggameobject;

    if(activeobjective) {
      if(!self.var_afe3127ca0b9e95a.onobj) {
        talkinggun_event(self, #"obj_capture");
      }
    }

    self.var_afe3127ca0b9e95a.onobj = activeobjective;
  }
}

function function_3113c666822955ef() {
  level endon(#"game_ended");

  while(true) {
    wait 1;
    time = gettime() / 1000;

    foreach(player in level.var_5dcbfe0cd9a376d0) {
      if(!(isDefined(player) && isDefined(player.var_afe3127ca0b9e95a) && isDefined(player.pers["totalDistTraveled"]))) {
        continue;
      }

      if(!isDefined(player.var_afe3127ca0b9e95a.currentidletime)) {
        player.var_afe3127ca0b9e95a.currentidletime = 0;
      }

      if(!isDefined(player.var_afe3127ca0b9e95a.var_d315b85ea2f06d0b)) {
        player.var_afe3127ca0b9e95a.var_d315b85ea2f06d0b = player.pers["totalDistTraveled"];
      }

      var_23532f086a5e0ad8 = player.pers["totalDistTraveled"] - player.var_afe3127ca0b9e95a.var_d315b85ea2f06d0b;
      player.var_afe3127ca0b9e95a.var_d315b85ea2f06d0b = player.pers["totalDistTraveled"];
      var_3cfb7f2fb3a348 = player getstance() == "prone";

      if(var_23532f086a5e0ad8 < 100) {
        player.var_afe3127ca0b9e95a.currentidletime += 1;

        if(time > player.var_afe3127ca0b9e95a.var_b485e53e898e4e3a + 30 && !var_3cfb7f2fb3a348 && player.var_afe3127ca0b9e95a.currentidletime > 15) {
          talkinggun_event(player, #"idle");
        }

        continue;
      }

      player.var_afe3127ca0b9e95a.currentidletime = 0;
    }
  }
}

function function_f40d6717a3a7e0bb() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_4430c72f38b9e9e5");

  while(true) {
    wait 0.1;
    time = gettime() / 1000;

    if(level.var_5dcbfe0cd9a376d0.size > 0) {
      foreach(player in level.var_5dcbfe0cd9a376d0) {
        if(!isDefined(player)) {
          continue;
        }

        isinads = player playerads() > 0.3;

        if(isinads) {
          if(player.var_afe3127ca0b9e95a.var_4854d2890f7b3624 == 0) {
            player.var_afe3127ca0b9e95a.var_4854d2890f7b3624 = time;
          }

          if(time - player.var_afe3127ca0b9e95a.var_4854d2890f7b3624 > 4) {
            talkinggun_event(player, #"aiming_idle");
          }

          continue;
        }

        if(player.var_afe3127ca0b9e95a.var_4854d2890f7b3624 != 0) {
          player.var_afe3127ca0b9e95a.var_4854d2890f7b3624 = 0;
        }
      }
    }
  }
}

function function_7d5bd14f7fd09859(player, eventname) {
  if(!isDefined(player.var_afe3127ca0b9e95a)) {
    return false;
  }

  if(!isDefined(player.var_afe3127ca0b9e95a.var_9a91eb08d7aa1b0f[eventname])) {
    return false;
  }

  timeseconds = gettime() / 1000;
  cooldown = function_567678816ceef204(player.var_afe3127ca0b9e95a.bundle.dialogevents[eventname]);
  return timeseconds < player.var_afe3127ca0b9e95a.var_9a91eb08d7aa1b0f[eventname] + cooldown;
}

function function_49e15c53304cb2ca(player) {
  if(!isDefined(player.var_afe3127ca0b9e95a)) {
    return false;
  }

  if(player.var_afe3127ca0b9e95a.active) {
    return true;
  }

  if(function_229286fe84b1abed(player)) {
    if(function_e7a1d4a0d08b143b(player.primaryweaponobj)) {
      return true;
    }

    foreach(weapon in player.primaryweapons) {
      if(function_e7a1d4a0d08b143b(weapon)) {
        return true;
      }
    }
  }

  return false;
}

function function_229286fe84b1abed(player) {
  if(vehicle_occupancy::function_3080323254ba6900(player)) {
    return true;
  }

  if(player utility::isusingremote()) {
    return true;
  }

  if(player ishanging()) {
    return true;
  }

  return false;
}

function function_9fc28abd5b88d804(player, delay, eventid, globalcooldown) {
  player endon(#"death_or_disconnect");
  wait delay;
  player setclientomnvar("ui_talkinggun_soundid", eventid + 1);
  wait globalcooldown * 0.5;
  player setclientomnvar("ui_talkinggun_soundid", 0);
  player notify(#"hash_ce87ee2e5be4327a");
}

function function_96ae8b7a7b92b41f(player, eventname) {
  if(!function_49e15c53304cb2ca(player)) {
    return false;
  }

  return isDefined(player.var_afe3127ca0b9e95a.var_410cde14c45f64a7[eventname]) && isDefined(player.var_afe3127ca0b9e95a.bundle.dialogevents[player.var_afe3127ca0b9e95a.var_410cde14c45f64a7[eventname]]);
}

function function_3d0efc85778691c5() {
  prematchdone = flags::gameflag("prematch_done");

  if(isbrgamemode() && !level.skipprematch && !prematchdone) {
    return 1;
  }

  return prematchdone;
}

function function_9feae165e52d03d3(player, eventname) {
  if(!function_49e15c53304cb2ca(player)) {
    return false;
  }

  if(!function_3d0efc85778691c5()) {
    return false;
  }

  eventid = player.var_afe3127ca0b9e95a.var_410cde14c45f64a7[eventname];
  event = player.var_afe3127ca0b9e95a.bundle.dialogevents[eventid];

  if(!isDefined(event)) {
    return false;
  }

  timeseconds = gettime() / 1000;

  if(timeseconds < player.var_afe3127ca0b9e95a.var_af78e19f3eeaf1d0) {
    return false;
  }

  if(function_7d5bd14f7fd09859(player, eventname)) {
    return false;
  }

  delay = function_2def2f1ee721a0ac(event);
  globalcooldown = function_ce9747d77638fa63(event);
  player.var_afe3127ca0b9e95a.var_af78e19f3eeaf1d0 = timeseconds + globalcooldown + delay;
  player.var_afe3127ca0b9e95a.var_b485e53e898e4e3a = timeseconds;
  player.var_afe3127ca0b9e95a.var_9a91eb08d7aa1b0f[eventname] = timeseconds + delay;
  return true;
}

function function_2c84f36aa7cd4b87(player, eventname) {
  if(!function_49e15c53304cb2ca(player)) {
    return;
  }

  if(!function_3d0efc85778691c5()) {
    return;
  }

  return player.var_afe3127ca0b9e95a.bundle.omnvarevents[eventname];
}

function talkinggun_event(player, eventname) {
  if(!isxhash(eventname)) {
    assertmsg("<dev string:x24>");
    eventname = getxhash(eventname);
  }

  screenevent = function_2c84f36aa7cd4b87(player, eventname);

  if(isDefined(screenevent)) {
    player setclientomnvar(function_6f35f7c963a0551f(screenevent), function_e8a267c4e9cd60c9(screenevent));
  }

  if(!function_9feae165e52d03d3(player, eventname)) {
    return false;
  }

  iprintlnbold("<dev string:x33>" + getxhashsourcename(eventname));

  eventid = player.var_afe3127ca0b9e95a.var_410cde14c45f64a7[eventname];
  event = player.var_afe3127ca0b9e95a.bundle.dialogevents[eventid];

  if(event) {
    delay = function_2def2f1ee721a0ac(event);
    thread function_9fc28abd5b88d804(player, delay, eventid, function_ce9747d77638fa63(event));
    return true;
  }

  return false;
}

function function_2cb0112543a9536a() {
  currentstock = self getweaponammostock(self.currentweapon);
  maxstock = weaponmaxammo(self.currentweapon);

  if(isbrgamemode() && utility::issharedfuncdefined(#"br_weapons", #"br_ammo_type_for_weapon")) {
    ammotype = [[utility::getsharedfunc(#"br_weapons", #"br_ammo_type_for_weapon")]](self.currentweapon);

    if(isDefined(ammotype)) {
      maxstock = level.var_9a6a4b42eba220f6[ammotype];
    }
  }

  if(currentstock > maxstock * 0.3) {
    talkinggun_event(self, #"reload_start");
    return;
  }

  talkinggun_event(self, #"ammo_reserve_low");
}

function function_e043166fb3a22498(player) {
  talkinggun_event(player, #"loot_found");
}

function function_8f186d78b8efdebd(team, activity) {
  if(isDefined(activity) && activity.name == "hold") {
    return;
  }

  wait 1;

  if(isDefined(level.var_5dcbfe0cd9a376d0)) {
    foreach(player in level.var_5dcbfe0cd9a376d0) {
      if(!isDefined(player)) {
        continue;
      }

      if(player.team == team) {
        talkinggun_event(player, #"contract_start");
      }
    }
  }
}

function function_a151347084cb61ff(player) {
  wait 2;
  talkinggun_event(player, #"activate_uav");
}

function function_5befa9a315d7d134(team) {
  if(isDefined(level.var_5dcbfe0cd9a376d0)) {
    foreach(player in level.var_5dcbfe0cd9a376d0) {
      if(!isDefined(player)) {
        continue;
      }

      if(player.team == team) {
        talkinggun_event(player, #"contract_complete");
      }
    }
  }
}

function function_c39c347d10f514d7(player, droppedweapon, soundposition) {
  eventid = player.var_afe3127ca0b9e95a.var_410cde14c45f64a7[#"no_user_bark"];
  alias = player.var_afe3127ca0b9e95a.bundle.dialogevents[eventid].alias;

  while(true) {
    wait 20;

    if(!isDefined(droppedweapon)) {
      return;
    }

    playsoundatpos(soundposition, alias);
  }
}

function function_2417dd5f3232aaf4(droppedweapon, objweapon, var_96f8a1eb4713445f) {
  if(!function_e7a1d4a0d08b143b(objweapon)) {
    return;
  }

  if(!function_9feae165e52d03d3(self, #"dropped")) {
    return;
  }

  if(isDefined(var_96f8a1eb4713445f)) {
    soundposition = var_96f8a1eb4713445f;
  } else if(droppedweapon.origin) {
    soundposition = droppedweapon.origin;
  } else {
    return;
  }

  eventid = self.var_afe3127ca0b9e95a.var_410cde14c45f64a7[#"dropped"];
  alias = self.var_afe3127ca0b9e95a.bundle.dialogevents[eventid].alias;
  playsoundatpos(soundposition, alias);
  thread function_c39c347d10f514d7(self, droppedweapon, soundposition);
}

function function_4fa73e5b1fa9defb(player) {
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");
  wait 2;
  talkinggun_event(player, #"player_death_revived_teammate");
}

function function_4fa7335b1fa9c6ca(player) {
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(isDefined(player.var_afe3127ca0b9e95a) && player.var_afe3127ca0b9e95a.var_210a06b1e0340e9f) {
    player.var_afe3127ca0b9e95a.var_210a06b1e0340e9f = 0;
  }

  wait 2;
  talkinggun_event(player, #"teammate_death_revived_me");
}

function talkinggun_onplayerdeath(data) {
  if(isDefined(data.victim.var_afe3127ca0b9e95a)) {
    data.victim.var_afe3127ca0b9e95a.var_c1a895c956099289 = 0;
    data.victim.var_afe3127ca0b9e95a.var_9a91eb08d7aa1b0f = [];
    data.victim.var_afe3127ca0b9e95a.var_210a06b1e0340e9f = 1;
    data.victim.var_afe3127ca0b9e95a.active = 0;
  }

  if(data.attacker == data.victim) {
    return;
  }

  if(!isPlayer(data.attacker)) {
    return;
  }

  foreach(otherplayer in level.var_5dcbfe0cd9a376d0) {
    if(!isDefined(otherplayer)) {
      continue;
    }

    if(otherplayer == data.attacker || otherplayer == data.victim) {
      continue;
    }

    if(!isDefined(otherplayer.var_afe3127ca0b9e95a)) {
      continue;
    }

    if(!isDefined(otherplayer.var_afe3127ca0b9e95a.var_fc684e51af8023e4[data.victim.guid])) {
      continue;
    }

    if(gettime() / 1000 < otherplayer.var_afe3127ca0b9e95a.var_fc684e51af8023e4[data.victim.guid] + 1) {
      talkinggun_event(otherplayer, #"kill_steal");
    }
  }

  if(!isDefined(data.attacker.var_afe3127ca0b9e95a)) {
    return;
  }

  data.attacker.var_afe3127ca0b9e95a.var_c1a895c956099289 += 1;

  if(function_96ae8b7a7b92b41f(data.attacker, #"close_call") && gettime() / 1000 < data.attacker.var_afe3127ca0b9e95a.lastdamagedtime + 2 && data.attacker.health < 50) {
    if(randomfloat(1) < 0.5) {
      talkinggun_event(data.attacker, #"close_call");
      return;
    }
  }

  if(isstartstr(data.weaponfullstring, "throwingknife_mp")) {
    talkinggun_event(data.attacker, #"throwing_knife_kill");
  }

  if(isDefined(data.attacker.vehicle) && data.meansofdeath == "MOD_CRUSH") {
    talkinggun_event(data.attacker, #"enemy_rammed");
  }

  if(!weapon::isspreadweapon(data.objweapon) && damage_utility::isheadshot(data.hitloc, data.meansofdeath, data.attacker)) {
    talkinggun_event(data.attacker, #"headshot_kill");
  } else if(data.objweapon issilenced()) {
    talkinggun_event(data.attacker, #"stealth_kill");
  } else if(data.meansofdeath == "MOD_MELEE") {
    talkinggun_event(data.attacker, #"melee_kill");
  }

  if(data.attacker.recentkillcount > 1) {
    if(data.attacker.recentkillcount == 2) {
      talkinggun_event(data.attacker, #"killed_enemy_double");
    } else if(data.attacker.recentkillcount == 3) {
      talkinggun_event(data.attacker, #"killed_enemy_triple");
    } else {
      talkinggun_event(data.attacker, #"killed_enemy_multi");
    }
  }

  if(data.attacker.var_afe3127ca0b9e95a.var_c1a895c956099289 == 5) {
    talkinggun_event(data.attacker, #"killed_enemy_5x");
    return;
  }

  if(data.attacker.var_afe3127ca0b9e95a.var_c1a895c956099289 == 10) {
    talkinggun_event(data.attacker, #"killed_enemy_10x");
    return;
  }

  if(data.attacker.var_afe3127ca0b9e95a.var_c1a895c956099289 == 15) {
    talkinggun_event(data.attacker, #"killed_enemy_15x");
    return;
  }

  if(data.attacker.var_afe3127ca0b9e95a.var_c1a895c956099289 == 20) {
    talkinggun_event(data.attacker, #"killed_enemy_20x");
    return;
  }

  talkinggun_event(data.attacker, #"killed_enemy");
}

function function_176e3df363e0bba6(params) {
  winner = params.winner;

  if(isDefined(level.var_5dcbfe0cd9a376d0)) {
    foreach(player in level.var_5dcbfe0cd9a376d0) {
      if(!isDefined(player)) {
        continue;
      }

      if(!isDefined(player.team)) {
        continue;
      }

      if(isPlayer(winner) ? player == winner : player.team == winner) {
        talkinggun_event(player, #"round_won");
        continue;
      }

      talkinggun_event(player, #"round_lost");
    }
  }
}

function function_7b61aecf06530760(player, var_d33f58cfe34f0377) {
  if(var_d33f58cfe34f0377) {
    switch (var_d33f58cfe34f0377) {
      case #"hash_5197246cbacb498f":
        talkinggun_event(self, #"activate_uav");
        break;
      case #"hash_8e5ee5ee68a42eee":
        talkinggun_event(self, #"activate_counter_uav");
        break;
      case #"hash_918e7807231d5e31":
        talkinggun_event(self, #"activate_rided");
        break;
      case #"hash_a70697e26a75779d":
        talkinggun_event(self, #"activate_guided");
        break;
      case #"hash_393db1cf20822811":
        talkinggun_event(self, #"activate_drone");
        break;
      default:
        talkinggun_event(self, #"killstreak_used");
        break;
    }

    return;
  }

  talkinggun_event(self, #"killstreak_used");
}

function function_aa1bbdd1f1aacbb5(player, event) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  wait 2;
  talkinggun_event(player, event);
}

function function_387fb62cdc8a529d(victim) {
  level endon(#"game_ended");
  victim endon(#"death_or_disconnect");
  self endon(#"death_or_disconnect");
  wait 0.5;
  talkinggun_event(self, #"enemy_armor_depleted");
}

function function_92050b7e4e1fc408(objweapon) {
  weapongroup = utility::callsharedfunc(#"weapons", #"hash_fdfca8c2fd92a9de", objweapon);
  return weapongroup == "weapon_sniper" || weapongroup == "weapon_dmr";
}

function function_5c2d9587eb3a6cd7(params) {
  victim = params.victim;
  eattacker = params.eattacker;
  objweapon = params.objweapon;
  smeansofdeath = params.smeansofdeath;

  if(!(isDefined(victim) && isDefined(eattacker))) {
    iprintln("<dev string:x62>");

    return;
  }

  if(!function_49e15c53304cb2ca(eattacker) && !function_49e15c53304cb2ca(victim)) {
    return;
  }

  if(eattacker == victim) {
    return;
  }

  brcircledamage = objweapon.basename == "danger_circle_br";

  if(brcircledamage) {
    return;
  }

  sniperdistance = distancesquared(victim.origin, eattacker.origin) > 250000;

  if(isPlayer(victim) && victim.health > 1) {
    if(smeansofdeath == "MOD_EXPLOSIVE" || smeansofdeath == "MOD_PROJECTILE_SPLASH" || smeansofdeath == "MOD_GRENADE_SPLASH") {
      thread function_aa1bbdd1f1aacbb5(victim, #"player_damaged_explosive");
    } else if(victim.health < 30) {
      thread function_aa1bbdd1f1aacbb5(victim, #"health_low");
    } else if(function_92050b7e4e1fc408(objweapon) && sniperdistance) {
      thread function_aa1bbdd1f1aacbb5(victim, #"player_damaged_sniper");
    } else {
      thread function_aa1bbdd1f1aacbb5(victim, #"player_damaged");
    }

    if(isDefined(victim.var_afe3127ca0b9e95a) && victim.var_afe3127ca0b9e95a.var_4854d2890f7b3624 != 0) {
      victim.var_afe3127ca0b9e95a.var_4854d2890f7b3624 = gettime() / 1000;
    }

    if(isDefined(victim.var_afe3127ca0b9e95a)) {
      victim.var_afe3127ca0b9e95a.lastdamagedtime = gettime() / 1000;
    }
  }

  if(isPlayer(eattacker) && victim.health > 1) {
    if(isDefined(eattacker.var_afe3127ca0b9e95a)) {
      eattacker.var_afe3127ca0b9e95a.var_fc684e51af8023e4[victim.guid] = gettime() / 1000;
    }

    if(function_92050b7e4e1fc408(objweapon) && sniperdistance) {
      thread function_aa1bbdd1f1aacbb5(eattacker, #"enemy_damaged_sniper");
      return;
    }

    thread function_aa1bbdd1f1aacbb5(eattacker, #"enemy_damaged");
  }
}

function function_de4dabdbd259516d() {
  self endon(#"game_ended");

  while(true) {
    currenttime = gettime() / 1000;

    for(k = 0; k < level.var_5dcbfe0cd9a376d0.size; k++) {
      if(!isPlayer(level.var_5dcbfe0cd9a376d0[k])) {
        continue;
      }

      if(currenttime < level.var_5dcbfe0cd9a376d0[k].var_afe3127ca0b9e95a.lastdeploy + 10) {
        continue;
      }

      if(level.var_5dcbfe0cd9a376d0[k] issprinting()) {
        if(randomfloat(1) < 0.3) {
          talkinggun_event(level.var_5dcbfe0cd9a376d0[k], #"sprint");
          continue;
        }

        function_9feae165e52d03d3(level.var_5dcbfe0cd9a376d0[k], #"sprint");
      }
    }

    wait 0.3;
  }
}

function function_7373f5076527c4de() {
  self endon(#"disconnect");
  self endon(#"hash_4430c72f38b9e9e5");

  while(true) {
    self waittill(#"weapon_fired");
    firetime = weaponfiretime(self.currentweapon.basename);
    time = gettime() * 0.001;

    if(isDefined(self.var_afe3127ca0b9e95a)) {
      if(self.var_afe3127ca0b9e95a.var_4854d2890f7b3624 != 0) {
        self.var_afe3127ca0b9e95a.var_4854d2890f7b3624 = time;
      }

      if(self.var_afe3127ca0b9e95a.var_5d55620147102904 == 0) {
        self.var_afe3127ca0b9e95a.var_5d55620147102904 = time;
        self.var_afe3127ca0b9e95a.var_25559a0ccfa6e87a = time + firetime + 0.1;
      } else if(time < self.var_afe3127ca0b9e95a.var_25559a0ccfa6e87a) {
        if(time > self.var_afe3127ca0b9e95a.var_5d55620147102904 + 1.5) {
          talkinggun_event(self, #"war_cry");
          self.var_afe3127ca0b9e95a.var_5d55620147102904 = 0;
        } else {
          self.var_afe3127ca0b9e95a.var_25559a0ccfa6e87a = time + firetime + 0.1;
        }
      } else {
        self.var_afe3127ca0b9e95a.var_5d55620147102904 = 0;
      }
    }

    if(self getcurrentweaponclipammo() == 0 && self getweaponammostock(self.currentweapon) == 0) {
      talkinggun_event(self, #"player_zero_ammo");
    }
  }
}

function function_eac79a089d874fe1() {
  self endon(#"disconnect");
  self endon(#"hash_4430c72f38b9e9e5");

  while(true) {
    self waittill(#"weapon_inspect");
    talkinggun_event(self, #"weapon_inspect");
  }
}

function function_10e3936e01d03fc9(sparams) {
  var_bdaae29beade57cf = isDefined(self.bossname);
  var_8e5b84c2af07fd01 = isDefined(sparams.eattacker) && sparams.eattacker vehicle::is_vehicle() && isPlayer(sparams.eattacker.owner);

  if(!isPlayer(sparams.eattacker) && !var_8e5b84c2af07fd01) {
    return;
  }

  if(var_bdaae29beade57cf) {
    talkinggun_event(sparams.eattacker, #"dmz_boss_kill");
    return;
  }

  if(function_96ae8b7a7b92b41f(sparams.eattacker, #"close_call") && gettime() / 1000 < sparams.eattacker.var_afe3127ca0b9e95a.lastdamagedtime + 2 && sparams.eattacker.health < 50) {
    if(randomfloat(1) < 0.5) {
      talkinggun_event(sparams.eattacker, #"close_call");
      return;
    }

    return;
  }

  if(var_8e5b84c2af07fd01 && sparams.smeansofdeath == "MOD_CRUSH") {
    talkinggun_event(sparams.eattacker.owner, #"enemy_rammed");
    return;
  }

  if(!weapon::isspreadweapon(sparams.sweapon) && damage_utility::isheadshot(sparams.shitloc, sparams.smeansofdeath, sparams.eattacker)) {
    talkinggun_event(sparams.eattacker, #"headshot_kill");
    return;
  }

  if(sparams.sweapon issilenced()) {
    talkinggun_event(sparams.eattacker, #"stealth_kill");
    return;
  }

  if(sparams.smeansofdeath == "MOD_MELEE") {
    talkinggun_event(sparams.eattacker, #"melee_kill");
    return;
  }

  talkinggun_event(sparams.eattacker, #"player_killed_agent");
}

function function_15f68c748db3d286() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_4430c72f38b9e9e5");
  self.var_afe3127ca0b9e95a.lastdeploy = gettime() / 1000;

  if(!flags::gameflag("prematch_done")) {
    level waittill(#"prematch_done");
    wait 5;
  }

  self.var_afe3127ca0b9e95a.lastdeploy = gettime() / 1000;
  talkinggun_event(self, #"deploy");
}

function function_e7a1d4a0d08b143b(droppedweapon) {
  if(!isDefined(droppedweapon)) {
    return false;
  }

  weapontocheck = undefined;

  if(isweapon(droppedweapon) && !isnullweapon(droppedweapon)) {
    weapontocheck = droppedweapon;
  } else if(isDefined(droppedweapon.objweapon)) {
    if(isnullweapon(droppedweapon.objweapon)) {
      return false;
    }

    weapontocheck = droppedweapon.objweapon;
  } else if(droppedweapon.classname == "scriptable") {
    if(!isDefined(droppedweapon.customweaponname)) {
      return false;
    }

    weapontocheck = droppedweapon.customweaponname;
  } else {
    iprintlnbold("<dev string:x9d>");

    return false;
  }

  var_ce3d2c8f8e6ddc56 = droppedweapon.var_d6c5c33b303588a.talkinggunbundle;

  if(var_ce3d2c8f8e6ddc56 && var_ce3d2c8f8e6ddc56 != % "") {
    bundle = getscriptbundle(var_ce3d2c8f8e6ddc56);

    if(bundle) {
      return true;
    }
  }

  perks = weapontocheck function_4effdad40704b4c5();

  foreach(perk in perks) {
    if(isstartstr(perk, "specialty_talkinggun")) {
      return true;
    }
  }

  return false;
}

function function_ba392768a27179a5() {
  self endon(#"game_ended");

  while(true) {
    level waittill(#"enter_vehicle", vehicle, player);
    talkinggun_event(player, #"vehicle_enter");
  }
}

function function_36fa4fb1077758dd() {
  self endon(#"game_ended");

  while(true) {
    level waittill(#"exit_vehicle", vehicle, player);
    wait 0.1;
    talkinggun_event(player, #"vehicle_exit");
  }
}

function function_697f74e9fbc2e604() {
  while(true) {
    level waittill(#"br_ending_start", winners);

    foreach(player in level.var_5dcbfe0cd9a376d0) {
      thread function_9ed50af46a3d4091(winners, player);
    }
  }
}

function function_9ed50af46a3d4091(winners, player) {
  player endon(#"disconnect");

  if(isDefined(winners) && arraycontains(winners, player)) {
    var_9d6f6f224828d5e8 = talkinggun_event(player, #"round_won");

    if(var_9d6f6f224828d5e8) {
      player waittill(#"hash_ce87ee2e5be4327a");
    }
  }

  talkinggun_removeplayer(player);
}

function function_f91612e697751a26(player, grenade) {
  issuper = utility::callsharedfunc(#"weapons", #"issuperweapon", grenade.weapon_object);

  if(issuper) {
    talkinggun_event(player, #"equipment_deployed");
    return;
  }

  if(grenade.equipmentref && equipment_mp::isequipmentlethal(grenade.equipmentref)) {
    if(grenade.equipmentref != "equip_throwing_knife") {
      talkinggun_event(player, #"grenade_lethal_used");
    }

    return;
  }

  if(grenade.equipmentref && equipment_mp::isequipmenttactical(grenade.equipmentref)) {
    if(grenade.equipmentref) {
      switch (grenade.equipmentref) {
        case #"hash_6d194c409057b2":
        case #"hash_4b4a6458f00d9319":
        case #"hash_7c09786dbc292c05":
        case #"hash_8770d1da0d7395b9":
        case #"hash_e8f9f1a42caca59a":
          break;
        default:
          talkinggun_event(player, #"grenade_tactical_used");
          break;
      }
    }
  }
}

function private function_22d1c1bee1118718(bundle, bundlehash) {
  if(!isDefined(level.var_539026f2480878f9)) {
    level.var_539026f2480878f9 = [];
  }

  var_7435776374772945 = level.var_539026f2480878f9[bundlehash];

  if(var_7435776374772945) {
    return var_7435776374772945;
  }

  var_7435776374772945 = [];

  foreach(i, event in bundle.dialogevents) {
    var_7435776374772945[event.eventname] = i;
  }

  level.var_539026f2480878f9[bundlehash] = var_7435776374772945;
  return var_7435776374772945;
}

function function_7240e492db43ecc3(player, bundle, bundlehash) {
  playdeploy = !isDefined(player.var_afe3127ca0b9e95a) || player.var_afe3127ca0b9e95a.var_210a06b1e0340e9f;

  if(!isDefined(level.var_5dcbfe0cd9a376d0)) {
    level.var_5dcbfe0cd9a376d0 = [];
  }

  if(!isDefined(player.var_afe3127ca0b9e95a)) {
    player function_81d5e4c7a8f3d408();

    player thread function_cecb52613c0364ba();
  }

  player.var_afe3127ca0b9e95a.bundle = bundle;
  player.var_afe3127ca0b9e95a.var_410cde14c45f64a7 = function_22d1c1bee1118718(bundle, bundlehash);
  player.var_afe3127ca0b9e95a.guntype = bundle.guntype;
  player.var_afe3127ca0b9e95a.active = 1;
  player.var_afe3127ca0b9e95a.var_210a06b1e0340e9f = 0;
  level.var_5dcbfe0cd9a376d0[level.var_5dcbfe0cd9a376d0.size] = player;

  if(!isDefined(level.var_481b5c4b40570bf1)) {
    level.var_481b5c4b40570bf1 = 1;
    level callback::add(#"player_death", &talkinggun_onplayerdeath);
    namespace_49cd3c04d658bc70::function_d13dd0aff56a8cab(&function_2417dd5f3232aaf4);
    namespace_49cd3c04d658bc70::function_23f91b1f576c522e(&function_2417dd5f3232aaf4);
    level callback::add(#"on_ai_killed", &function_10e3936e01d03fc9);
    level callback::add(#"player_damaged", &function_5c2d9587eb3a6cd7);
    level thread function_de4dabdbd259516d();
    level thread function_ba392768a27179a5();
    level thread function_36fa4fb1077758dd();

    if(isbrgamemode()) {
      namespace_6107ae6ec81b3c5c::function_f13d6a76e92aeee1(&function_2cb0112543a9536a);
      level thread function_697f74e9fbc2e604();
    }
  }

  player thread function_7373f5076527c4de();
  player thread function_eac79a089d874fe1();
  player thread function_f40d6717a3a7e0bb();
  player thread function_dc5c4f6406506684();
  weaponname = isnullweapon(player.currentweapon) ? undefined : getcompleteweaponname(player.currentweapon);

  if(isDefined(weaponname) && isDefined(player.tookweaponfrom[weaponname])) {
    if(player.tookweaponfrom[weaponname].var_e01941ff17446ef3 == player) {
      talkinggun_event(self, #"reunited_deploy");
    } else {
      talkinggun_event(self, #"stranger_deploy");
    }
  } else if(playdeploy) {
    player thread function_15f68c748db3d286();
  }

  assetindex = function_43b5ed5a14a56573(#"hash_ad482a5d935f9d97", bundlehash);
  player setclientomnvar("ui_talkinggun_faceid", assetindex);
}

function talkinggun_removeplayer(player) {
  if(!isDefined(player.var_afe3127ca0b9e95a)) {
    return;
  }

  player notify(#"hash_4430c72f38b9e9e5");
  player.var_afe3127ca0b9e95a.active = 0;

  for(k = 0; k < level.var_5dcbfe0cd9a376d0.size; k++) {
    if(level.var_5dcbfe0cd9a376d0[k] == player) {
      var_f453309bf0eb1b36 = level.var_5dcbfe0cd9a376d0.size - 1;
      level.var_5dcbfe0cd9a376d0[k] = level.var_5dcbfe0cd9a376d0[var_f453309bf0eb1b36];
      level.var_5dcbfe0cd9a376d0[var_f453309bf0eb1b36] = undefined;
      break;
    }
  }

  player setclientomnvar("ui_talkinggun_faceid", -1);
}

function onplayerrevived(params) {
  if(params.var_7fd1dbb779d0c734) {
    talkinggun_event(self, #"self_revive");
    return;
  }

  talkinggun_event(self, #"teammate_laststand_revived_me");
  talkinggun_event(params.reviver, #"player_laststand_revived_teammate");
}

function function_6dca985c6d9e4107() {
  talkinggun_removeplayer(self);
}

function function_36736e40b14d6fa6() {
  if(!getdvarint(@ "hash_18bf04d5c5766462")) {
    return;
  }

  function_7240e492db43ecc3(self, "announcer");
}

function function_36736d40b14d6d73() {
  if(!getdvarint(@ "hash_18bf04d5c5766462")) {
    return;
  }

  function_7240e492db43ecc3(self, "robot");
}

function function_36736c40b14d6b40() {
  if(!getdvarint(@ "hash_18bf04d5c5766462")) {
    return;
  }

  function_7240e492db43ecc3(self, "hypeman");
}

function function_36737340b14d7aa5() {
  if(!getdvarint(@ "hash_18bf04d5c5766462")) {
    return;
  }

  function_7240e492db43ecc3(self, "blackcell");
}

function function_6b2a299d4c0ef3c6() {
  function_7240e492db43ecc3(self, "announcer");
}

function function_db94b7f360ebac2d() {
  function_7240e492db43ecc3(self, "robot");
}

function function_73c9168087346b36() {
  function_7240e492db43ecc3(self, "blackcell");
}

function function_15e3538fe309e206() {
  function_7240e492db43ecc3(self, "npc");
}

function function_cd149d8fad91add9() {
  function_7240e492db43ecc3(self, "cat");
}

function function_bc4d618fa06fea5f() {
  function_7240e492db43ecc3(self, "dog");
}

function function_cecb52613c0364ba() {
  self notify(#"hash_965685986657306a");
  self endon(#"hash_965685986657306a");

  while(true) {
    eventname = getDvar(@ "hash_53cb08e924ea65a4");

    if(eventname != "<dev string:xea>") {
      eventid = self.var_afe3127ca0b9e95a.var_410cde14c45f64a7[getxhash(eventname)];
      event = self.var_afe3127ca0b9e95a.bundle.dialogevents[eventid];

      if(event) {
        thread function_9fc28abd5b88d804(self, function_2def2f1ee721a0ac(event), eventid, function_ce9747d77638fa63(event));
      }

      setDvar(@ "hash_53cb08e924ea65a4", "<dev string:xea>");
    }

    wait 0.05;
  }
}

function function_eb8115c4726caa5a() {
  setdevdvarifuninitialized(@ "hash_ed477691433d09ec", "<dev string:xea>");
  thread function_fd2e3fe7435edb71();

  function_7240e492db43ecc3(self, "doom");
  var_de9fff6aff364c71 = "ui_doomscreen_faceid";
  function_2e6782929b6e174a(#"contract_complete", 1, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"loot_found", 1, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"obj_capture", 1, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"killstreak_used", 1, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"round_won", 1, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"knocked_down_enemy", 1, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"self_apply", 1, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"war_cry", 1, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"highalert_spotted", 2, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"teammate_death_revived_me", 2, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"round_lost", 2, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"sprint", 2, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"player_knocked_down", 3, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"highalert_spotted_left", 7, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"highalert_spotted_right", 8, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"killed_enemy_multi", 9, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"killed_enemy_5x", 9, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"killed_enemy_10x", 9, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"killed_enemy_15x", 9, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"killed_enemy_20x", 9, var_de9fff6aff364c71);
  function_2e6782929b6e174a(#"nuke_earned", 9, var_de9fff6aff364c71);
}

function doomscreen_removeplayer() {
  talkinggun_removeplayer(self);

  if(isDefined(self)) {
    self notify(#"hash_7d1f09d7b48e6050");
  }
}

function function_fd2e3fe7435edb71() {
  self endon(#"hash_7d1f09d7b48e6050");

  while(true) {
    eventname = getDvar(@ "hash_ed477691433d09ec");

    if(eventname != "<dev string:xea>") {
      omnvarval = 0;

      switch (eventname) {
        case #"hash_dd65780f43656833":
          omnvarval = 1;
          break;
        case #"hash_bcd16c32933c3b91":
          omnvarval = 2;
          break;
        case #"hash_1f1d7b3efcb82111":
          omnvarval = 3;
          break;
        case #"hash_95f8d06c03be72f6":
          omnvarval = 7;
          break;
        case #"hash_ec1d2322d127982b":
          omnvarval = 8;
          break;
        case #"hash_379a17913fa2594a":
          omnvarval = 9;
          break;
      }

      self setclientomnvar("<dev string:x119>", omnvarval);
      setDvar(@ "hash_ed477691433d09ec", "<dev string:xea>");
    }

    wait 0.05;
  }
}

# /