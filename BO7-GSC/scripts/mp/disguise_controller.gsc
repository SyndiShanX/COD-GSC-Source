/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\disguise_controller.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_gametype_dmz.gsc;
#using scripts\mp\common\equipment\disguise.gsc;
#using script_4f9ce8d249a99f4a;
#using script_63a08d721a3267bc;
#using scripts\common\utility;

#namespace disguise_controller;

function function_eb742d3b36f4ccf1(var_1f88345b6ac6ff1a) {
  thread function_8fc2d2561ce91039();
  thread function_be1291282fdc5175();
  thread function_8817bc2a53d21f2a();

  if(!isDefined(var_1f88345b6ac6ff1a.execution)) {
    thread function_3a3b52241719e76a();
  }
}

function function_3601ee2e43fa5779(var_3961c21bd8aa49ae) {
  thread disguise::function_f7776d7012343e70(var_3961c21bd8aa49ae);
}

function function_5a4052b50f6dd35c() {
  if(!self.var_aea9c1f9cbb526f1) {
    br_gametype_dmz::showdmzsplash("dmz_disguise_destroyed", [self]);
  }

  self.var_aea9c1f9cbb526f1 = undefined;
}

function function_8fc2d2561ce91039() {
  level endon(#"game_ended");
  self endon(#"hash_28c0da9a31c62665");
  self endon(#"disconnect");
  self waittill(#"death");
  self notify(#"hash_8801689096d5cb4d", "death");
}

function function_be1291282fdc5175() {
  level endon(#"game_ended");
  self endon(#"hash_28c0da9a31c62665");
  self endon(#"death_or_disconnect");
  childthread function_25d681aacdd7708a();
}

function function_17158d7964b0f9de() {
  level endon(#"game_ended");
  self endon(#"hash_28c0da9a31c62665");
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"weapon_fired");

    if(function_79aa305d29025cb5()) {
      self notify(#"hash_8801689096d5cb4d", "combat");
      break;
    }

    waitframe();
  }
}

function function_79aa305d29025cb5() {
  var_1d20ee25e9a541fe = disguise::function_353f336a0e9e77c2();

  foreach(agent in var_1d20ee25e9a541fe) {
    if(agent cansee(self)) {
      agent setthreatsight(self, 1);
      agent setpatrolreact(self.origin, "med");

      if(agent.stealth_enabled) {
        agent setstealthstate("combat");
      }

      return true;
    }
  }

  return false;
}

function function_25d681aacdd7708a() {
  level endon(#"game_ended");
  self endon(#"hash_28c0da9a31c62665");
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"grenade_thrown", grenade);
    weaponrootname = getweaponrootstring(grenade.weapon_object);
    shouldnotify = 1;

    if(function_cdeaa3a81c939e69(weaponrootname)) {
      shouldnotify = 0;
    } else {
      shouldnotify = function_79aa305d29025cb5();
    }

    if(shouldnotify) {
      self notify(#"hash_8801689096d5cb4d", "combat");
      break;
    }

    waitframe();
  }
}

function function_7f6fe31e8ead7333(weaponrootname) {
  switch (weaponrootname) {
    case #"hash_11a03a12f93f62b2":
    case #"hash_1ff8309cfb0a09c5":
    case #"hash_2ab98cab4066a74e":
    case #"hash_333525cef39d0c66":
    case #"hash_36b7174a04de8799":
    case #"hash_3c2d21aea30374d4":
    case #"hash_3cc897796b318cd9":
    case #"hash_42dcb6ce7ecb709c":
    case #"hash_8670ac083666f3a4":
    case #"hash_8747706404533493":
    case #"hash_9d57562863499a06":
    case #"hash_b7f5380094623046":
    case #"hash_b97f84c02b147504":
    case #"hash_e1f6f84e4cd950eb":
    case #"hash_fa1e80f6bd5b8e72":
    case #"hash_fb36696c0708bf42":
      return 1;
    default:
      return 0;
  }
}

function function_cdeaa3a81c939e69(weaponrootname) {
  switch (weaponrootname) {
    case #"hash_7a494a6441a8df6":
    case #"hash_e61f1a05dec2770":
    case #"hash_13d1f84d0ae96a5f":
    case #"hash_17d5fde761fc574b":
    case #"hash_22dbe57b7df54899":
    case #"hash_26f2bb279cde043f":
    case #"hash_444e24c19329aec0":
    case #"hash_526718f50b85440e":
    case #"hash_64358af9c6c1edea":
    case #"hash_6bc36a1e4f485a79":
    case #"hash_72d6951f1472c8b3":
    case #"hash_7983828e72e83a3e":
    case #"hash_7e0a03ed7c4c87be":
    case #"hash_85d7e1863dca54c4":
    case #"hash_8ae2b02f9a08357a":
    case #"hash_a68928468343f517":
    case #"hash_c03ed6f6f4fe9dad":
    case #"hash_c749c88b18be256f":
    case #"hash_d197e38e5fa659dd":
    case #"hash_e5163523e542c46c":
    case #"hash_f219d5163a73c117":
      return 1;
    default:
      return 0;
  }
}

function function_8817bc2a53d21f2a() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_28c0da9a31c62665");

  while(true) {
    self waittill(#"hash_8801689096d5cb4d", statechange);

    if(function_563eebb62e85fb89(statechange)) {
      var_3961c21bd8aa49ae = statechange == "damaged";

      if(statechange == "damaged" || statechange == "combat") {
        thread function_a2b9617f4c0353bc();
      }

      function_3601ee2e43fa5779(var_3961c21bd8aa49ae);
      break;
    }

    wait 0.1;
  }
}

function function_563eebb62e85fb89(disguisestate) {
  if(!isDefined(disguisestate)) {
    return 0;
  }

  switch (disguisestate) {
    case #"hash_62ff127829215ed0":
    case #"hash_f3194deac31f2ae6":
      return 1;
    default:
      return 0;
  }
}

function function_c0504b97209f6146() {
  if(!isDefined(self)) {
    return 0;
  }

  if(isnullweapon(self.currentweapon) || !isDefined(self.currentweapon)) {
    return 0;
  }

  if(player::isincombat()) {
    return 0;
  }

  if(!player::isreallyalive(self)) {
    return 0;
  }

  if(player::isinlaststand(self)) {
    return 0;
  }

  return function_da5fe9800abc67ee();
}

function function_9b4a3491d0fde433() {
  if(isnullweapon(self.currentweapon) || !isDefined(self.currentweapon)) {
    return false;
  }

  return true;
}

function function_e55cff6322653311(damage) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_28c0da9a31c62665");
  thread function_a2b9617f4c0353bc();
  var_8d50e50be7ca218f = function_4129496151a49c1d(damage);
  var_f2ee834629c13a05 = disguise::function_8d106ba9f2beec05();

  if(var_f2ee834629c13a05.var_d260fc4aa8c9fdef) {
    return;
  }

  curhealth = var_f2ee834629c13a05.health;
  newhealth = curhealth - damage;
  newhealth = int(clamp(newhealth, 0, 108));
  var_f2ee834629c13a05.health = newhealth;

  if(isDefined(var_f2ee834629c13a05.backpackslot)) {
    namespace_b89e5a196c93a093::function_d625d28b11a26654(self, var_f2ee834629c13a05.backpackslot, newhealth, 0);
  }

  statemsg = newhealth == 0 ? "end_disguise" : "damaged";
  self notify(#"hash_8801689096d5cb4d", statemsg);

  if(statemsg == "end_disguise") {
    utility::delaythread(getdvarfloat(@ "hash_307d1884bcaef28f", 0.45), &function_5a4052b50f6dd35c);
  }
}

function function_4129496151a49c1d(damage) {
  return damage;
}

function function_a2b9617f4c0353bc(cooldowntime) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"killed_player");
  self notify(#"hash_32e35e95d48a614d");
  self notify(#"hash_32e35e95d48a614d");

  if(!isDefined(cooldowntime)) {
    cooldowntime = 5;
  }

  self.var_2c295eef90cc7c48 = 1;
  counter = 0;

  while(counter < cooldowntime) {
    if(player::isincombat()) {
      counter = 0;
    } else {
      counter += level.framedurationseconds;
    }

    waitframe();
  }

  self.var_2c295eef90cc7c48 = undefined;
}

function function_da5fe9800abc67ee() {
  if(!isDefined(self.lastdamagedtime)) {
    return 1;
  }

  currenttime = gettime();
  var_13413661eaf5079f = (currenttime - self.lastdamagedtime) / 1000;

  if(var_13413661eaf5079f <= 5) {
    return 0;
  }

  return 1;
}

function function_3a3b52241719e76a() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_28c0da9a31c62665");

  while(true) {
    self waittill(#"execution_begin");
    disguise::function_6c48f27f6e373236();
  }
}