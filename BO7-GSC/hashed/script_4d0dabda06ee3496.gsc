/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d0dabda06ee3496.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using script_3c8ea7f78632414c;
#using script_4d4114209b393d5;
#using scripts\asm\asm;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\challenges;
#using scripts\mp\gamelogic;
#using scripts\mp\gametypes\common;
#using scripts\mp\playerhealth;
#using scripts\mp\rank;
#using scripts\mp\supers;
#using scripts\mp\telemetry_mp;
#using scripts\mp\weapons;

#namespace rallying_cry;

function autoexec preinit() {
  level callback::add(#"register_super", &function_5f2e8952886be3);
}

function function_5f2e8952886be3(params) {
  staticdata = level.superglobals.staticsuperdata["super_rallying_cry"];

  if(!isDefined(staticdata)) {
    level callback::remove(#"player_spawned", &function_4f2a15c8d5fd6100);
    return;
  }

  bundle = staticdata.bundle;

  if(!isDefined(bundle)) {
    level callback::remove(#"player_spawned", &function_4f2a15c8d5fd6100);
    return;
  }

  level callback::add(#"player_laststand", &onplayerlaststand);
  level callback::add(#"hash_244314ef9125e636", &function_8314535b81f548e);
  level callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);

  if(isDefined(params.var_a3817c24c60dccd2)) {
    level[[params.var_a3817c24c60dccd2]]("super_rallying_cry", undefined, undefined, &rallying_cry_used, undefined, undefined, &function_a522999c70d5a73a, undefined);
    supers_mp::function_19492daedcf2689a("super_rallying_cry", &function_2fce8aef8488612);
  }

  level callback::add(#"player_spawned", &function_9676078fc207461c);
  callback::add(#"hash_6a8a551945faab9", &function_95cb9e3e72df4d3b);
  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #customhit: 1, #var_b130132e5ed6d96a: 1, #var_5552a43f1597f9ff: 1, #equipref: "equip_rallying_cry"});
}

function function_2fce8aef8488612(superinfo) {
  return superinfo.staticdata.usetime;
}

function function_a522999c70d5a73a() {
  thread function_9676078fc207461c();
}

function function_9676078fc207461c(params) {
  childthread function_4f2a15c8d5fd6100();
  utility::waittill_any("remove_super", "rallying_cry_used");
  function_54797a5c1d8855d3();
}

function onplayerlaststand(deathdata) {
  attacker = deathdata.attacker;
  victim = deathdata.victim;
  weapon = deathdata.objweapon;

  if(!function_446659c5043033e6(attacker, victim, weapon)) {
    return;
  }

  superinfo = attacker.var_86dd4266dc52e57f.owningplayer supers_mp::getcurrentsuper();
  var_62d269d354455ad6 = superinfo.staticdata.objweapon;
  setweaponstats(deathdata, var_62d269d354455ad6);
  function_c8f6b367de2fa2b3(attacker);

  if(attacker.var_23b91e6cf935149b == 3) {
    if(!isDefined(deathdata.callbackeventdata)) {
      deathdata.callbackeventdata = [];
    }

    var_ed62234e40def633 = {};
    var_ed62234e40def633.istriplekill = 1;
    var_ed62234e40def633.var_62d269d354455ad6 = superinfo.staticdata.objweapon;
    deathdata.callbackeventdata["super_rallying_cry"] = var_ed62234e40def633;
    attacker.var_21877673ec5d4c6f = 1;
  }
}

function function_8314535b81f548e(deathdata) {
  attacker = deathdata.attacker;
  victim = deathdata.victim;
  weapon = deathdata.objweapon;

  if(victim.inlaststand) {
    var_ed62234e40def633 = victim.laststanddowneddata.callbackeventdata["super_rallying_cry"];

    if(var_ed62234e40def633.istriplekill) {
      victim.laststanddowneddata.attacker thread namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"rally_triple", var_ed62234e40def633.var_62d269d354455ad6);
    }

    return;
  }

  if(!function_446659c5043033e6(attacker, victim, weapon)) {
    return;
  }

  superinfo = attacker.var_86dd4266dc52e57f.owningplayer supers_mp::getcurrentsuper();
  var_62d269d354455ad6 = superinfo.staticdata.objweapon;
  setweaponstats(deathdata, var_62d269d354455ad6);
  function_c8f6b367de2fa2b3(attacker);

  if(attacker.var_23b91e6cf935149b == 3) {
    attacker thread namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"rally_triple", var_62d269d354455ad6);
    attacker.var_21877673ec5d4c6f = 1;
  }
}

function private function_446659c5043033e6(attacker, victim, weapon) {
  if(!(isDefined(attacker.var_86dd4266dc52e57f.owningplayer) && isDefined(victim) && isDefined(weapon)) || weapon::iskillstreakweapon(weapon)) {
    return false;
  }

  if(isDefined(attacker.perks["specialty_explosivebullets"])) {
    return false;
  }

  return true;
}

function private setweaponstats(deathdata, var_747d03e20f618b43) {
  attacker = deathdata.attacker;
  owner = attacker.var_86dd4266dc52e57f.owningplayer;

  if(attacker == attacker.var_86dd4266dc52e57f.owningplayer) {
    attacker thread gamelogic_mp::threadedsetweaponstatbyname(var_747d03e20f618b43, 1, "kills");
    attacker thread telemetry_mp::function_89a5d8fb8ed3a4fe(deathdata, attacker, attacker.var_86dd4266dc52e57f.starttime, var_747d03e20f618b43);
    attacker function_fe706e38d7ba8fd3(var_747d03e20f618b43);
    return;
  }

  attacker.var_86dd4266dc52e57f.owningplayer thread gamelogic_mp::threadedsetweaponstatbyname(var_747d03e20f618b43, 1, "kill_assists");
  attacker.var_86dd4266dc52e57f.owningplayer thread namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"rallying_cry_assist", var_747d03e20f618b43);
}

function private function_c8f6b367de2fa2b3(attacker) {
  if(!isDefined(attacker.var_23b91e6cf935149b)) {
    attacker.var_23b91e6cf935149b = 0;
  }

  attacker.var_23b91e6cf935149b += 1;
}

function function_4f2a15c8d5fd6100() {
  self notify(#"hash_10c799e727e831d");
  self endon(#"hash_10c799e727e831d");
  self endon(#"death_or_disconnect");
  self endon(#"remove_super");
  self endon(#"rallying_cry_used");
  var_12e2707d89474d8a = supers_mp::function_d46fc482bb0d0edd("super_rallying_cry");
  super_name = supers_mp::getcurrentsuperref(var_12e2707d89474d8a);

  if(super_name != "super_rallying_cry" || !supers_mp::issuperready(undefined, var_12e2707d89474d8a)) {
    function_54797a5c1d8855d3();
    return;
  }

  staticdata = level.superglobals.staticsuperdata["super_rallying_cry"];
  assert(staticdata.usetime > 0, "<dev string:x24>");
  self.var_7479f7eb16096b39 = {
    #duration: staticdata.usetime ?? 30, #starttime: gettime(), #owningplayer: self, #bundle: staticdata.bundle
  };
  buffradius = staticdata.bundle.var_8c8cad243a75c4f6 ?? 700;
  super_name = undefined;
  var_599699c746ab6584 = [];
  var_599699c746ab6584[var_599699c746ab6584.size] = self;
  function_ea63c818cabf59c3(var_599699c746ab6584);

  if(level.teambased) {
    while(true) {
      var_599699c746ab6584 = getplayersandaiarrayinradius(self.origin, buffradius, self.team);
      function_ea63c818cabf59c3(var_599699c746ab6584);
      wait 0.2;
    }
  }
}

function function_ea63c818cabf59c3(nearbyplayers) {
  self.var_8632596103a12398 = nearbyplayers;
  self setclientomnvar("ui_rallying_cry_target_detector_on_give_widget", int(min(nearbyplayers.size, 8)));
}

function rallying_cry_used() {
  self endon(#"death_or_disconnect");
  self notify(#"rallying_cry_used");
  thread utility::callsharedfunc(#"analytics", #"hash_22a37c3ed1cf5035", {
    #owner: self, #equipref: "equip_rallying_cry", #ent: self.offhandweapon
  });

  if(isbrgamemode()) {
    buffcount = function_e8410ef487bfccb1();

    if(buffcount > 0) {
      thread function_de78dba94d41ce60();
    }
  } else {
    thread function_de78dba94d41ce60();
  }

  childthread function_d3f4bc4ee980e4d3();
  thread utility::callsharedfunc(#"analytics", #"hash_e348d92f8fdade0c", {
    #position: self.origin, #owner: self, #equipref: "equip_rallying_cry", #ent: self.offhandweapon
  });
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_rallying_cry");

  if(bundle.var_8b9eade13fbfb044) {
    assert(!callback::exists(#"hash_c01295ba6fceedef", &cancel));
    callback::add(#"hash_c01295ba6fceedef", &cancel);
  }

  return true;
}

function function_d3f4bc4ee980e4d3() {
  wait 3;
  battlechatter_mp::function_f3ffc3fa6aa3a992();
}

function private cancel(params) {
  if(isDefined(self.var_8632596103a12398)) {
    foreach(ent in self.var_8632596103a12398) {
      if(!isPlayer(ent)) {
        ent notify(#"cancel_rallying_cry");
      }
    }
  }

  self notify(#"cancel_rallying_cry");
}

function function_54797a5c1d8855d3() {
  waitframe();

  if(isDefined(self)) {
    self setclientomnvar("ui_rallying_cry_target_detector_on_give_widget", 0);
  }
}

function function_de78dba94d41ce60() {
  self endon(#"death");
  self endon(#"disconnect");
  players = [];
  ai = [];

  foreach(ent in self.var_8632596103a12398) {
    if(ent) {
      if(isPlayer(ent)) {
        players[players.size] = ent;
        continue;
      }

      ai[ai.size] = ent;
    }
  }

  durationms = int(getrallyingcryduration(self.offhandweapon.basename) * 1000);
  function_601be88f42e6cc7(players, durationms);
  function_d48b832af26f7e39(ai, durationms);
}

function private function_601be88f42e6cc7(players, durationms) {
  if(players.size == 0) {
    return;
  }

  foreach(player in players) {
    function_2fde932c91c4e0d6(player, durationms);
    waitframe();
  }

  var_d052b32e8e02410b = players.size - 1;

  if(var_d052b32e8e02410b > 0) {
    var_ce85253276f1221c = rank::getscoreinfovalue(#"rallying_cry_support") ?? 0;
    pointsoverride = var_d052b32e8e02410b * var_ce85253276f1221c;
    thread points::doscoreevent(#"rallying_cry_support", undefined, pointsoverride);
    challenges::function_a0936b0e5b4550f3("super_rallying_cry", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"), var_d052b32e8e02410b);
  }
}

function private function_d48b832af26f7e39(aiarray, durationms) {
  if(aiarray.size == 0) {
    return;
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_rallying_cry");
  durationseconds = durationms * 0.001;

  foreach(ai in aiarray) {
    if(!ai.var_7d107b7503b87ff5) {
      ai thread function_932d50ea16c39661(durationseconds, bundle);
    }
  }

  function_ca8aa285f747978e(aiarray.size, bundle);
}

function function_e8410ef487bfccb1() {
  buffradius = self.var_7479f7eb16096b39.bundle.var_8c8cad243a75c4f6 ?? 700;

  if(isbrgamemode()) {
    ents = teams::getteamdata(self.team, "players");
    var_adbeb64b518b0bc = [];

    if(level.teambased) {
      foreach(ent in ents) {
        if(!isDefined(ent)) {
          continue;
        }

        if(isagent(ent) || isPlayer(ent) && lengthsquared(ent.origin - self.origin) <= squared(buffradius)) {
          var_adbeb64b518b0bc[var_adbeb64b518b0bc.size] = ent;
        }
      }
    }
  } else {
    ents = level.players;
    var_adbeb64b518b0bc = [];

    if(level.teambased) {
      foreach(ent in ents) {
        if(!isDefined(ent)) {
          continue;
        }

        if(isDefined(ent.team) && self.team != ent.team) {
          continue;
        }

        if(isagent(ent) || isPlayer(ent) && lengthsquared(ent.origin - self.origin) <= squared(buffradius)) {
          var_adbeb64b518b0bc[var_adbeb64b518b0bc.size] = ent;
        }
      }
    }
  }

  self.var_8632596103a12398 = var_adbeb64b518b0bc;

  if(isDefined(var_adbeb64b518b0bc)) {
    return var_adbeb64b518b0bc.size;
  }

  return 0;
}

function private function_2fde932c91c4e0d6(player, durationms) {
  player.var_86dd4266dc52e57f = self.var_7479f7eb16096b39;

  if(player != self) {
    player.var_bdaa634108312f20[self getentitynumber()] = self.var_7479f7eb16096b39;
  } else {
    player challenges::tracksuper(self, "super_rallying_cry");
  }

  if(!player.var_7d107b7503b87ff5) {
    player thread function_a4eeae22a5580705(durationms);
  }
}

function private function_932d50ea16c39661(durationseconds, superbundle) {
  self.var_7d107b7503b87ff5 = 1;
  thread function_55528e8d406c7d1c(superbundle);
  thread function_9407a559bb8f52b3(superbundle);
  results = utility::function_61754ffd8e0a4959(durationseconds, "death", "cancel_rallying_cry");
  result = results["message"];

  if(result == "timeout") {
    self notify(#"rallying_cry_expired");
  }

  self.var_7d107b7503b87ff5 = undefined;
}

function private function_55528e8d406c7d1c(superbundle) {
  var_992deb085c5d1272 = superbundle.var_a37a0aac1a7e8cea && !self.var_71690721303970f4 && gettime() > self.birthtime;

  if(!var_992deb085c5d1272) {
    return;
  }

  var_e93cd6d9b14201b8 = asm::function_27be172b46a89235();
  var_14f85b5f911198aa = var_e93cd6d9b14201b8 * superbundle.var_a760800c5d3d3eb2;
  asm::function_d82cb83c9c260d49(var_14f85b5f911198aa);
  asm::function_24133a663bba593c();
  utility::waittill_any("death", "rallying_cry_expired");
  asm::function_d82cb83c9c260d49(var_e93cd6d9b14201b8);
}

function private function_9407a559bb8f52b3(superbundle) {
  self endon(#"death");
  self endon(#"rallying_cry_expired");
  var_50acf0dea2a82e8e = superbundle.var_67c4331b884d86f9;

  if(!var_50acf0dea2a82e8e) {
    return;
  }

  while(true) {
    var_d1632f21496367ab = int(self.maxhealth * superbundle.var_19a86db7deea2fba);
    self.health = minint(self.health + var_d1632f21496367ab, self.maxhealth);
    wait superbundle.var_100a90c82c8a9d1e;
  }
}

function private function_ca8aa285f747978e(var_f636ac0cf3dbcaa3, superbundle) {
  if(!superbundle.var_8ff9c7b316352cea) {
    return;
  }

  var_477fe5d1800c300d = rank::getscoreinfovalue(superbundle.var_8ff9c7b316352cea);
  assert(var_477fe5d1800c300d, "<dev string:x50>" + getxhashsourcename(superbundle.var_8ff9c7b316352cea));
  var_abd90b988dc21c27 = var_f636ac0cf3dbcaa3 * var_477fe5d1800c300d;
  thread points::doscoreevent(superbundle.var_8ff9c7b316352cea, undefined, var_abd90b988dc21c27);
}

function private function_a20326d82dcb1a92(values) {
  values = arraysort(values, undefined, undefined, 1);
  return values[0];
}

function private function_384f4d1f7f62b68a(bundle) {
  var_8e4e717e87db1458 = {
    #var_573411214273393f: function_a20326d82dcb1a92([bundle.var_a1016b2effb79514, 1]), #var_6c924da5ba3b9ef1: function_a20326d82dcb1a92([bundle.var_af835eda8a6b3cfe, 1.1]), #var_e1f486c6b3b8552f: function_a20326d82dcb1a92([bundle.var_d488490b3a0fa6d3, 1.1]), #var_2b84f9e86f67b65d: function_a20326d82dcb1a92([bundle.var_fcbebaabf3e04081, 1.05]), #sprintmultiplier: function_a20326d82dcb1a92([bundle.var_e7a13c1f55c216c2, 1.1])
  };
  return var_8e4e717e87db1458;
}

function private function_a1c0897a380f58d3(bundle) {
  return bundle.var_8a4da34680427da1 ?? % "cer_mp_rallyingcry";
}

function function_a4eeae22a5580705(durationms) {
  self notify(#"hash_7c9ee74d6e618f22");
  self endon(#"hash_7c9ee74d6e618f22");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self.var_7d107b7503b87ff5 = 1;
  bundle = level.superglobals.staticsuperdata["super_rallying_cry"].bundle;
  var_fb39ba9cda5de54f = istrue(bundle.var_143f55191ca463e7);
  var_9ca2f3f1b1b7274b = function_a1c0897a380f58d3(bundle);
  function_349b49faccd2f539(var_9ca2f3f1b1b7274b);
  function_6693aad77cf5906e(bundle);
  playerhealth::function_fd91e6d94cab77e7(#"hash_ca9d09570c35092c", bundle.var_4fe3631ac477634b ?? 0.6);
  var_d5483ff9a4fbbd29 = bundle.var_de54c497072f8bbf;

  if(var_d5483ff9a4fbbd29) {
    var_2fe7f9c8243845d4 = bundle.var_203538c714aaa5cb;

    if(var_2fe7f9c8243845d4 || self == self.var_86dd4266dc52e57f.owningplayer) {
      function_349b49faccd2f539(var_d5483ff9a4fbbd29);
    }
  }

  buffendtime = gettime() + durationms;
  self function_6a5ef3f0bfda9f86(durationms);

  if(bundle.var_9802200f05c442d6) {
    var_34b74e00f3a88450 = bundle.var_bd65ea09c65de234;
    var_45effadc98bcab0e = bundle.var_1a1e0c3a81a6f4a8;
    validdata = isDefined(var_34b74e00f3a88450) && isDefined(var_45effadc98bcab0e);
    assert(validdata, "<dev string:x6c>");

    if(validdata) {
      thread function_e925e63d15da0315(buffendtime, var_9ca2f3f1b1b7274b, var_34b74e00f3a88450, var_45effadc98bcab0e);
    }
  }

  var_d6f645db07b18371 = bundle.var_7700f7e607a7c791;

  while(gettime() < buffendtime) {
    results = utility::function_61754ffd8e0a4959(0.5, "death", "cancel_rallying_cry");
    result = results["message"];

    if(result == "death" || result == "cancel_rallying_cry") {
      break;
    }

    if(var_fb39ba9cda5de54f) {
      self refreshsprinttime();
    }

    if(self.var_fff20d0e22e94e9c) {
      continue;
    }

    speedmultiplier = function_3e85bd23460c12eb(bundle);

    if(var_d6f645db07b18371) {
      self setmovespeedscale(speedmultiplier);
      continue;
    }

    common::function_1f09590404e452e4("rallying_cry", speedmultiplier);
    weapons::function_4512b7715789e4cf("rallying_cry", speedmultiplier);
    weapons::updatemovespeedscale();
  }

  if(isPlayer(self)) {
    if(self.var_86dd4266dc52e57f.owningplayer == self) {
      challenges::function_ead174660f144273(self, "super_rallying_cry");
    }

    if(!self.var_fff20d0e22e94e9c) {
      if(var_d6f645db07b18371) {
        self setmovespeedscale(1);
      } else if(common::function_8ff835bf23198a0("rallying_cry")) {
        common::function_d85a92c557ea5a52("rallying_cry");
        weapons::function_986fc44dada307f4("rallying_cry");
        weapons::updatemovespeedscale();
      }
    }

    playerhealth::function_b1fb4d148779580e(#"hash_ca9d09570c35092c");
    function_c42b55e111075196(var_9ca2f3f1b1b7274b);
    function_27391b56e7b0a959(bundle);
  }

  self.var_bdaa634108312f20 = undefined;
  self.var_86dd4266dc52e57f = undefined;
  self.var_7d107b7503b87ff5 = undefined;
  self.var_23b91e6cf935149b = undefined;

  if(bundle.var_8b9eade13fbfb044) {
    assert(callback::exists(#"hash_c01295ba6fceedef", &cancel));
    callback::remove(#"hash_c01295ba6fceedef", &cancel);
  }

  self notify(#"rallying_cry_expired");
}

function private function_e925e63d15da0315(buffendtime, overlayasset, duration, frequency) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"death");
  self endon(#"rallying_cry_expired");
  var_719a7307afbe507 = (buffendtime - gettime()) * 0.001 - duration;
  wait var_719a7307afbe507;
  var_a92bfb378bec6b23 = frequency * 0.5;
  doingfadeout = 0;

  while(true) {
    if(doingfadeout) {
      function_349b49faccd2f539(overlayasset);
    } else {
      function_c42b55e111075196(overlayasset);
    }

    doingfadeout = !doingfadeout;
    wait var_a92bfb378bec6b23;
  }
}

function function_349b49faccd2f539(overlayasset) {
  utility::callsharedfunc(#"fullscreenfx", #"hash_382df7654f0561bd", {
    #postfxbundlename: overlayasset
  }, 1, 1);
}

function function_c42b55e111075196(overlayasset) {
  utility::callsharedfunc(#"fullscreenfx", #"hash_494b07757cd511a5", {
    #postfxbundlename: overlayasset
  });
}

function private function_6693aad77cf5906e(bundle) {
  var_f9a2c4d46e592dae = bundle.var_d42f375a239392d2 ?? #"hash_ccbac74c3dda9fb0";
  self playsoundtoplayer(var_f9a2c4d46e592dae, self);

  if(bundle.var_374c8a05218f928a) {
    self playsoundtoplayer(bundle.var_374c8a05218f928a, self);
  }
}

function private function_27391b56e7b0a959(bundle) {
  var_c3845cbc058b7d46 = bundle.var_7fee0b63d72b8d77 ?? #"hash_f9d0f7eca43e9cf4";
  self playsoundtoplayer(var_c3845cbc058b7d46, self);
}

function function_95cb9e3e72df4d3b(params) {
  if(!self.var_63490a14ef1618a3 && self.var_7d107b7503b87ff5) {
    var_460fc0104e7978de = self.var_86dd4266dc52e57f.bundle.var_e55bd260780df3c4 ?? 1.5;
    params.var_2b32a8de075bfd54 *= var_460fc0104e7978de;
  }
}

function private function_8c5e06ee1e60aeb7(params) {
  if(isDefined(params.eattacker.var_86dd4266dc52e57f)) {
    superinfo = params.eattacker.var_86dd4266dc52e57f.owningplayer supers_mp::getcurrentsuper();
    var_62d269d354455ad6 = superinfo.staticdata.objweapon;
    setweaponstats(params.eattacker, var_62d269d354455ad6);
  }
}

function private function_fe706e38d7ba8fd3(weapon) {
  thread namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"super_rallying_cry_kill", weapon);
}

function private function_3e85bd23460c12eb(bundle) {
  var_8e4e717e87db1458 = function_384f4d1f7f62b68a(bundle);

  if(self ismeatshieldattacker()) {
    return var_8e4e717e87db1458.var_573411214273393f;
  }

  if(self crouchbuttonPressed()) {
    return var_8e4e717e87db1458.var_e1f486c6b3b8552f;
  }

  if(self issupersprinting()) {
    return var_8e4e717e87db1458.var_2b84f9e86f67b65d;
  }

  if(self issprinting()) {
    return var_8e4e717e87db1458.sprintmultiplier;
  }

  return var_8e4e717e87db1458.var_6c924da5ba3b9ef1;
}