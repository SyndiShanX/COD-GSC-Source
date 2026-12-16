/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\ob\points.gsc
**************************************/

#using scripts\mp\ai\ai_category.gsc;
#using scripts\mp\cash.gsc;
#using scripts\mp\currency.gsc;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\ob;
#using scripts\mp\rank;
#using scripts\mp\supers;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\player;
#using scripts\mp\utility\points;

#namespace points;

function init() {
  utility::registersharedfunc(#"points", #"get_points", &function_dcd33ad493bf320e);
  utility::registersharedfunc(#"points", #"set_points", &function_5ec07217e48081ca);
  utility::registersharedfunc(#"points", #"take_points", &function_da2d936f7db411e1);
  utility::registersharedfunc(#"points", #"add_points", &function_92bed85d036b006f);
  utility::registersharedfunc(#"ob", #"hash_250fa03936c80f39", &function_bd2542bccc765ca);
  level.modifyunifiedpointscallback = &function_499cfc2c62d87384;
  level.var_2365b76f19ea37ea = &function_92b70ecfc2f8e086;
  level callback::add(#"on_ai_killed", &function_9f76c0ef4d4d868d);
  level callback::add("zombie_score_event", &function_fa4b4a64a89d5c01);
  level callback::add(#"player_connect", &on_player_connect);
  level callback::add(#"player_damaged", &on_player_damaged);
  level callback::add("lootcache_looted", &function_6906f3d3b1760c59);
  level callback::add(#"hash_5f04bed91965f0ec", &function_32f6d601e5c468c4);
}

function function_6906f3d3b1760c59(params) {
  if(isDefined(params.cacheinstance) && isDefined(params.cacheinstance.type) && !params.cacheinstance.openedbefore) {
    function_8f8d3922cb0eaa5b(#"container_looted");
  }
}

function on_player_damaged(params) {
  if(isPlayer(params.victim)) {
    if(!isDefined(params.victim.var_26eefbe9f275b844)) {
      params.victim.var_26eefbe9f275b844 = 0;
    }

    params.victim.var_26eefbe9f275b844 = 0;
  }
}

function on_player_connect(params) {
  var_d78b30af2dfb0c8b = currency::function_ad84292aa04c4412(#"essence") ?? 0;
  currency::init_player_currency(#"essence", var_d78b30af2dfb0c8b);
  callback::add("safe_opened_nearby", &function_5639eeb7622665fe);
}

function function_5639eeb7622665fe(sparams) {
  function_8f8d3922cb0eaa5b(#"dmz_safe_opened");
}

function function_1ed7743cfc45bc90(eventstring, sweapon) {
  if(!isxhash(eventstring)) {
    eventstring = getxhash(eventstring);
  }

  xp = rank::getscoreinfoxp(eventstring);

  if(isDefined(xp) && isDefined(self.var_cbb73538dc6fd584)) {
    xp = int(xp * self.var_cbb73538dc6fd584);
  }

  if(isDefined(xp) && xp != 0) {}

  return xp;
}

function function_499cfc2c62d87384(points, event, player, objweapon, eventinfo) {
  return points * player function_15cce31ab56e45a4();
}

function function_8f8d3922cb0eaa5b(scoreevent, sweapon, var_f7625c598d91b359 = 0, reason = #"none", var_6e4cf71db6f03963 = undefined, var_e2f650bcd8419ea7 = undefined, victim = undefined) {
  var_56af95c2bb8c7c4e = ob::function_8e85a31e9afefe86();

  if(!isPlayer(self) || !var_56af95c2bb8c7c4e.var_3f60cda910ca643f && player::isinlaststand(self) && !var_f7625c598d91b359) {
    return;
  }

  if(!isDefined(var_e2f650bcd8419ea7)) {
    var_e2f650bcd8419ea7 = function_1ed7743cfc45bc90(scoreevent, sweapon);
  }

  doscoreevent(scoreevent, sweapon, var_6e4cf71db6f03963, var_e2f650bcd8419ea7, victim, undefined, undefined, undefined, undefined, 1);
  var_135043cb60f357c0 = function_dcd33ad493bf320e();
  currency::set_currency_amount(#"essence", var_135043cb60f357c0, reason);
  self setclientomnvar("zm_essence", var_135043cb60f357c0);
}

function function_d051d6a3c9860cc9(eventstring, points, victim) {
  if(!isPlayer(self) || player::isinlaststand(self)) {
    return;
  }

  doscoreevent(eventstring, undefined, points, undefined, victim, undefined, undefined, undefined, undefined, 1);
  var_135043cb60f357c0 = function_dcd33ad493bf320e();
  self.currency[#"essence"] = var_135043cb60f357c0;
  self setclientomnvar("zm_essence", var_135043cb60f357c0);
}

function function_da2d936f7db411e1(points) {
  currentpoints = gamescore::getplayerscore(self);
  points = currentpoints - points;

  if(points < 0) {
    points = 0;
  }

  gamescore::setplayerscore(self, points);
  var_135043cb60f357c0 = function_dcd33ad493bf320e();
  self.currency[#"essence"] = var_135043cb60f357c0;
  self setclientomnvar("zm_essence", var_135043cb60f357c0);
}

function function_66253092b6523c6d() {
  self.var_533b3f9efca831cd = gamescore::getplayerscore(self);
  function_5ec07217e48081ca(0);
}

function function_3d419d8542442d64() {
  if(!isDefined(self.var_533b3f9efca831cd)) {
    return;
  }

  function_5ec07217e48081ca(self.var_533b3f9efca831cd);
}

function function_dcd33ad493bf320e() {
  currentpoints = gamescore::getplayerscore(self);
  cash::function_eb5a5549b0c6ecde(currentpoints);
  return currentpoints;
}

function function_92bed85d036b006f(points) {
  currentpoints = gamescore::getplayerscore(self);
  totalpoints = currentpoints + points;
  function_5ec07217e48081ca(totalpoints);
}

function function_5ec07217e48081ca(points) {
  if(points > 999999) {
    println("<dev string:x24>" + points + "<dev string:x48>" + 999999 + "<dev string:x8c>");
    points = 999999;
  }

  gamescore::setplayerscore(self, points);
  var_135043cb60f357c0 = function_dcd33ad493bf320e();
  self.currency[#"essence"] = var_135043cb60f357c0;
  self setclientomnvar("zm_essence", var_135043cb60f357c0);
}

function function_39510422a7587608(value) {
  assert(isPlayer(self), "<dev string:x8e>");
  self.zombie_point_scalar = value;
}

function function_15cce31ab56e45a4() {
  assert(isPlayer(self), "<dev string:xbb>");

  if(isnumber(self.zombie_point_scalar)) {
    return self.zombie_point_scalar;
  }

  return 1;
}

function function_47dc9b24caa6ae1f(var_5637108e39544d53, var_9b672797eb3d6743) {
  switch (var_5637108e39544d53) {
    case #"hash_12321caf6868c4":
    case #"hash_e1bee4c99e310fb":
    case #"zombie_kia_special":
    case #"vermin_kia":
    case #"mangler_kia":
    case #"rusher_kia":
    case #"mimic_kia":
    case #"armoredzombie_kia":
    case #"sniper_kia":
    case #"mannequin_kia":
    case #"zombie_kia":
    case #"hellhound_kia":
    case #"shielded_kia":
    case #"grenadier_kia":
    case #"ghoul_kia":
    case #"parasite_kia":
    case #"shocktroop_kia":
    case #"zombie_kia_elite":
    case #"soldier_kia":
    case #"disciple_kia":
    case #"hash_f723bebcd7a6dbc7":
      var_afdd7c74e32f8475 = hashcat(var_5637108e39544d53, var_9b672797eb3d6743);
      break;
    default:
      var_afdd7c74e32f8475 = var_5637108e39544d53;
      break;
  }

  var_afdd7c74e32f8475 = getxhash(var_afdd7c74e32f8475);

  if(!isDefined(level.scoreinfo[var_afdd7c74e32f8475])) {
    var_afdd7c74e32f8475 = var_5637108e39544d53;
  }

  return var_afdd7c74e32f8475;
}

function function_9567f8294193ad4b(weapon) {
  if(isDefined(weapon) && isDefined(weapon.basename)) {
    switch (weapon.basename) {
      case #"hash_99a952a970bfa5e4":
      case #"hash_e69f44ae97e8fc97":
        return "_monkeybomb";
      case #"hash_3e6715cf4cbc46d0":
        return "_turret_trap";
      case #"hash_15f465447f809c29":
      case #"hash_b527a878a1d900a3":
        return "_kazimir";
      case #"hash_3188799009d92bfe":
        return "_rcxd";
      default:
        return;
    }
  }
}

function private function_5a9ad0e34e4ab14(player) {
  if(!isPlayer(player)) {
    return level.weaponnone;
  }

  playerid = player getentitynumber();

  if(!self.var_d4b7ed447e2bf50c[playerid]) {
    return level.weaponnone;
  }

  return self.var_d4b7ed447e2bf50c[playerid];
}

function private function_1e4288657bbba2e8() {
  if(isPlayer(self.var_bd22ba6c600a23a3)) {
    return self.var_bd22ba6c600a23a3;
  }

  if(isstruct(self.last_dmg_struct) && isPlayer(self.last_dmg_struct.var_bd22ba6c600a23a3)) {
    return self.last_dmg_struct.var_bd22ba6c600a23a3;
  }
}

function function_92b70ecfc2f8e086(victim, eattacker, einflictor, smeansofdeath, sweapon, shitloc, typestring, kiastring) {
  var_bd22ba6c600a23a3 = victim function_1e4288657bbba2e8();

  if(var_bd22ba6c600a23a3) {
    var_265515a8d689cc3e = function_bd686ffa524f4c4e(var_bd22ba6c600a23a3, undefined, kiastring, victim);

    if(var_265515a8d689cc3e) {
      var_bd22ba6c600a23a3 thread function_9abc0979fe0e4e0(var_265515a8d689cc3e, undefined, victim, kiastring);
      var_bd22ba6c600a23a3 function_244d8307381c0f44(victim, smeansofdeath, undefined);
    }

    return;
  }

  var_bd22ba6c600a23a3 = eattacker function_1e4288657bbba2e8();

  if(var_bd22ba6c600a23a3) {
    victim.var_e797f68de73ece4e = "_brot";
    eattacker = var_bd22ba6c600a23a3;
    sweapon = undefined;
  }

  var_7912b7fee009f972 = kiastring;
  eliminationscoreevent = function_b908e47ab1e62455(kiastring, victim) ?? var_7912b7fee009f972;

  if(eliminationscoreevent) {
    foreach(player in self.var_57700436ec65d38c) {
      if(eattacker == player) {
        continue;
      }

      var_af019b261d1e4ac3 = victim function_5a9ad0e34e4ab14(player);
      player thread function_9abc0979fe0e4e0(eliminationscoreevent, var_af019b261d1e4ac3, victim, kiastring);
    }
  }

  var_265515a8d689cc3e = function_bd686ffa524f4c4e(einflictor, sweapon, kiastring, victim);

  if(var_265515a8d689cc3e) {
    eattacker thread function_9abc0979fe0e4e0(var_265515a8d689cc3e, sweapon, victim, kiastring);
    eattacker function_244d8307381c0f44(victim, smeansofdeath, sweapon);
    return;
  }

  if(var_bd22ba6c600a23a3) {
    return;
  }

  var_a4bfb989b0ab5ef = function_fd9ce781e6a270ba(kiastring, eattacker);

  if(var_a4bfb989b0ab5ef) {
    eattacker thread function_9abc0979fe0e4e0(var_a4bfb989b0ab5ef, sweapon, victim, kiastring);
    eattacker function_244d8307381c0f44(victim, smeansofdeath, sweapon);
    return;
  }

  var_a40e5c2f5d6a110f = function_c65b5d87ddbf42d7(einflictor, sweapon, kiastring, victim);

  if(var_a40e5c2f5d6a110f) {
    eattacker thread function_9abc0979fe0e4e0(var_a40e5c2f5d6a110f, sweapon, victim, kiastring);
    eattacker function_244d8307381c0f44(victim, smeansofdeath, sweapon);
    return;
  }

  var_bc5a54acc5ab2339 = function_6c5bf3cc96e093d5(einflictor, sweapon, victim);

  if(var_bc5a54acc5ab2339) {
    eattacker thread function_9abc0979fe0e4e0(var_bc5a54acc5ab2339, sweapon, victim, kiastring);
    eattacker function_244d8307381c0f44(victim, smeansofdeath, sweapon);
    return;
  }

  var_674f73ee32a53ba8 = function_79b8c0b28a16a73c(smeansofdeath, kiastring, victim);

  if(var_674f73ee32a53ba8) {
    eattacker thread function_9abc0979fe0e4e0(var_674f73ee32a53ba8, sweapon, victim, kiastring);
    eattacker function_244d8307381c0f44(victim, smeansofdeath, sweapon);
    return;
  }

  var_4a889c940fcc8655 = function_cf457fa5aaa1b729(eattacker, kiastring, victim);

  if(var_4a889c940fcc8655) {
    eattacker thread function_9abc0979fe0e4e0(var_4a889c940fcc8655, sweapon, victim, kiastring);
    eattacker function_244d8307381c0f44(victim, smeansofdeath, sweapon);
    return;
  }

  var_f818472fc91d9c70 = function_e9c6162765f78d4(sweapon, kiastring, victim);

  if(var_f818472fc91d9c70) {
    eattacker thread function_9abc0979fe0e4e0(var_f818472fc91d9c70, sweapon, victim, kiastring);
    eattacker function_244d8307381c0f44(victim, smeansofdeath, sweapon);
    return;
  }

  var_abfacaf919b9a6f6 = function_f826d498352b0d0a(einflictor, sweapon, kiastring, victim);

  if(var_abfacaf919b9a6f6) {
    eattacker thread function_9abc0979fe0e4e0(var_abfacaf919b9a6f6, sweapon, victim, kiastring);
    eattacker function_244d8307381c0f44(victim, smeansofdeath, sweapon);
    return;
  }

  var_efcd3c6186bc0de4 = function_5090f3ec0ba26c38(einflictor, kiastring, victim);

  if(var_efcd3c6186bc0de4) {
    eattacker thread function_9abc0979fe0e4e0(var_efcd3c6186bc0de4, sweapon, victim, kiastring);
    eattacker function_244d8307381c0f44(victim, smeansofdeath, sweapon);
    return;
  }

  var_b1aa1e478fe2b20 = function_9567f8294193ad4b(sweapon);

  if(isDefined(var_b1aa1e478fe2b20)) {
    kiastring = function_47dc9b24caa6ae1f(kiastring, var_b1aa1e478fe2b20);
  } else if(isDefined(einflictor.weapon_name) && isDefined(level.killstreakweaponmap[einflictor.weapon_name])) {
    end_string = "_" + level.killstreakweaponmap[einflictor.weapon_name];
    kiastring = function_47dc9b24caa6ae1f(kiastring, end_string);
  } else if(eattacker killstreak::isjuggernaut()) {
    kiastring = function_47dc9b24caa6ae1f(kiastring, "_juggernaut");
  } else if(weapon::iskillstreakweapon(sweapon)) {
    end_string = "_" + level.killstreakweaponmap[sweapon.basename];
    kiastring = function_47dc9b24caa6ae1f(kiastring, end_string);
  } else if(einflictor.weapon_name == "hellhound_molotov") {
    end_string = "_hellhound_flame";
    kiastring = function_47dc9b24caa6ae1f(kiastring, end_string);
  } else {
    binvehicle = 0;

    if(isDefined(einflictor.vehicletype)) {
      if(einflictor.streakname == "rcxd") {
        kiastring = function_47dc9b24caa6ae1f(kiastring, "_rcxd");
      } else {
        kiastring = function_47dc9b24caa6ae1f(kiastring, "_vehicle");
      }
    }

    if(smeansofdeath == "MOD_MELEE") {
      kiastring = function_47dc9b24caa6ae1f(kiastring, "_melee");
    }

    if(isDefined(self.last_dmg_struct) && self.last_dmg_struct.biscritical) {
      kiastring = function_47dc9b24caa6ae1f(kiastring, "_critical");
    }
  }

  if(isDefined(self.var_5d3022108c155ed4)) {
    kiastring = self.var_5d3022108c155ed4;
  }

  if(smeansofdeath == "MOD_EXECUTION" && self.unittype == "zombie") {
    kiastring = #"zombie_kia_executed";
  }

  if(eliminationscoreevent && !function_e63b3413758b4e5e(kiastring)) {
    eattacker thread function_9abc0979fe0e4e0(eliminationscoreevent, sweapon, victim, kiastring);
  } else {
    eattacker thread function_9abc0979fe0e4e0(kiastring, sweapon, victim, kiastring);
  }

  eattacker function_244d8307381c0f44(victim, smeansofdeath, sweapon);
}

function private function_fd9ce781e6a270ba(kiastring, eattacker) {
  assert(isDefined(kiastring), "<dev string:xe8>");
  scoreevent = "";
  var_3c813deb43ff4ee7 = level.scoreeventglobals.var_3c813deb43ff4ee7 ?? 5;

  if(isDefined(eattacker.rapidkill_data["general"]) && eattacker.rapidkill_data["general"].rapidkill_count != 0) {
    if(eattacker.rapidkill_data["general"].rapidkill_count % var_3c813deb43ff4ee7 == 0) {
      scoreevent = #"rapid_kills";

      if(function_e63b3413758b4e5e(scoreevent)) {
        eattacker setclientomnvar("ui_num_rapid_kills", clampint(eattacker.rapidkill_data["general"].rapidkill_count, 1, 100));
        return scoreevent;
      }

      return;
    }
  }
}

function private function_79b8c0b28a16a73c(meansofdeath, kiastring, enemy) {
  assert(isDefined(kiastring), "<dev string:xe8>");

  if(meansofdeath != "MOD_MELEE" || self.last_dmg_struct.biscritical) {
    return;
  }

  scoreevent = hashcat(#"melee", "_kill");
  scoreevent = function_41e7b7e813d58123(scoreevent, enemy);
  return function_e63b3413758b4e5e(scoreevent) ? scoreevent : undefined;
}

function private function_e63b3413758b4e5e(scoreevent) {
  return rank::getscoreinfovalue(scoreevent) > 0;
}

function private function_cf457fa5aaa1b729(attacker, kiastring, enemy) {
  assert(isDefined(kiastring), "<dev string:xe8>");

  if(!self.last_dmg_struct.biscritical) {
    return;
  }

  if(self.last_dmg_struct.eattacker != attacker && self.var_1480bf6f03b7e0be.eattacker != attacker) {
    return;
  }

  scoreevent = hashcat(#"critical", "_kill");
  scoreevent = function_41e7b7e813d58123(scoreevent, enemy);
  return function_e63b3413758b4e5e(scoreevent) ? scoreevent : undefined;
}

function private function_5090f3ec0ba26c38(inflictor, kiastring, enemy) {
  assert(isDefined(kiastring), "<dev string:xe8>");

  if(!inflictor.vehicletype || inflictor function_a7378c4908103226()) {
    return;
  }

  scoreevent = hashcat(#"vehicle", "_kill");
  scoreevent = function_41e7b7e813d58123(scoreevent, enemy);
  return function_e63b3413758b4e5e(scoreevent) ? scoreevent : undefined;
}

function private function_b908e47ab1e62455(kiastring, enemy) {
  assert(isDefined(kiastring), "<dev string:xe8>");

  if(!isDefined(self.var_57700436ec65d38c) || self.var_57700436ec65d38c.size <= 0) {
    return;
  }

  scoreevent = hashcat(#"elimination", "_kill");
  scoreevent = function_41e7b7e813d58123(scoreevent, enemy);
  return function_e63b3413758b4e5e(scoreevent) ? scoreevent : undefined;
}

function private function_58567342b275d71(weapon, inflictor) {
  superref = supers_mp::getsuperrefforsuperweapon(weapon);

  if(superref) {
    return superref;
  }

  if(inflictor.superref) {
    return inflictor.superref;
  }
}

function private function_c65b5d87ddbf42d7(inflictor, weapon, kiastring, enemy) {
  assert(isDefined(kiastring), "<dev string:xe8>");
  superref = function_58567342b275d71(weapon, inflictor);

  if(!superref) {
    return;
  }

  scoreevent = hashcat(getxhash(superref), "_kill");
  scoreevent = function_41e7b7e813d58123(scoreevent, enemy);
  return function_e63b3413758b4e5e(scoreevent) ? scoreevent : undefined;
}

function private function_6c5bf3cc96e093d5(inflictor, weapon, enemy) {
  skillref = inflictor utility::callsharedfunc(#"skills", #"hash_d1b0a8ba618e0ca8", weapon);

  if(!skillref) {
    return;
  }

  scoreevent = hashcat(getxhash(skillref), "_kill");
  scoreevent = function_41e7b7e813d58123(scoreevent, enemy);
  return function_e63b3413758b4e5e(scoreevent) ? scoreevent : undefined;
}

function private function_bd686ffa524f4c4e(inflictor, weapon, kiastring, enemy) {
  assert(isDefined(kiastring), "<dev string:xe8>");
  var_36d219cff553c6cd = enemy.var_e797f68de73ece4e ?? enemy.var_bb4d607514eb37ce;

  if(!var_36d219cff553c6cd) {
    return;
  }

  if(var_36d219cff553c6cd == "_cfreeze" && enemy.var_e957ff879042cc5f != inflictor) {
    return;
  }

  scoreevent = hashcat(#"ammo_mod", var_36d219cff553c6cd, "_kill");
  scoreevent = function_41e7b7e813d58123(scoreevent, enemy);
  return function_e63b3413758b4e5e(scoreevent) ? scoreevent : undefined;
}

function private function_f826d498352b0d0a(inflictor, weapon, kiastring, enemy) {
  assert(isDefined(kiastring), "<dev string:xe8>");
  killstreakref = function_f3125e3865021c1c(inflictor, weapon);

  if(!killstreakref) {
    return;
  }

  scoreevent = hashcat(getxhash(killstreakref), "_kill");
  scoreevent = function_41e7b7e813d58123(scoreevent, enemy);
  return function_e63b3413758b4e5e(scoreevent) ? scoreevent : undefined;
}

function private function_f3125e3865021c1c(inflictor, weapon) {
  if(killstreak::getkillstreaknamefromweapon(weapon)) {
    return killstreak::getkillstreaknamefromweapon(weapon);
  }

  if(isDefined(level.killstreakweaponmap[inflictor.weapon_name])) {
    return level.killstreakweaponmap[inflictor.weapon_name];
  }

  if(inflictor.streakinfo.streakname) {
    return inflictor.streakinfo.streakname;
  }

  if(inflictor.streakname) {
    return inflictor.streakname;
  }
}

function private function_41e7b7e813d58123(scoreevent, enemy) {
  var_341278e375769ff6 = ai_category::function_e6e323e14b12152e(enemy);

  switch (var_341278e375769ff6) {
    case #"normal":
      return hashcat(scoreevent, "_normal");
    case #"advanced":
      return hashcat(scoreevent, "_advanced");
    case #"special":
      return hashcat(scoreevent, "_special");
    case #"hvt":
    case #"elite":
      return hashcat(scoreevent, "_elite");
    case #"boss":
      return hashcat(scoreevent, "_boss");
    default:
      assertmsg("<dev string:xfd>" + enemy.subclass);
      return;
  }
}

function private function_bd412cac7e05f642(weapon) {
  equipmentref = equipment_mp::function_fdc4a655fbde0dec(getweaponbasename(weapon));

  if(equipmentref) {
    return equipmentref;
  }

  if(weapon.equipmentref) {
    return weapon.equipmentref;
  }
}

function private function_e9c6162765f78d4(weapon, kiastring, enemy) {
  assert(isDefined(kiastring), "<dev string:xe8>");
  equipmentref = function_bd412cac7e05f642(weapon);

  if(!equipmentref) {
    return;
  }

  scoreevent = hashcat(getxhash(equipmentref), "_kill");
  scoreevent = function_41e7b7e813d58123(scoreevent, enemy);
  return function_e63b3413758b4e5e(scoreevent) ? scoreevent : undefined;
}

function function_9abc0979fe0e4e0(var_7912b7fee009f972, sweapon, victim, kiastring) {
  var_c237037189ce2bf0 = 0;

  if(isDefined(victim) && victim.var_2364be08b6facb67) {
    var_c237037189ce2bf0 = 1;
  }

  if(utility::ent_flag("powerup_insta_kill_active")) {
    var_c237037189ce2bf0 = 1;
  }

  if(!isDefined(level.var_4c2a082c6908aefb)) {
    level.var_4c2a082c6908aefb = throttle::throttle_initialize("ob_killing_score_event", 2, level.framedurationseconds);
  }

  var_1819ea4dc4ef3a41 = spawnStruct();
  throttle::throttle_wait_in_queue(level.var_4c2a082c6908aefb, var_1819ea4dc4ef3a41);

  if(var_7912b7fee009f972 == "zombie_kia_executed") {
    wait 1;
  }

  if(isDefined(self)) {
    if(var_c237037189ce2bf0) {
      val::set("zm_allow_give_super_point", "allow_give_super_point", 0);
    }

    xp = rank::getscoreinfoxp(var_7912b7fee009f972) ?? 0;

    if(ai_category::function_4c80eeabb07939c1(kiastring)) {
      self.pers["telemetry"].var_20493845b7cc4a40++;
      self.pers["telemetry"].var_5307e3cf16a5bdad = self.pers["telemetry"].var_5307e3cf16a5bdad + xp;
    } else if(ai_category::function_76252ef8d8fa6517(kiastring)) {
      self.pers["telemetry"].var_4b94a5f78a1af15c++;
      self.pers["telemetry"].var_37f0effd5b074179 = self.pers["telemetry"].var_37f0effd5b074179 + xp;
    } else {
      self.pers["telemetry"].eliminations++;
      self.pers["telemetry"].var_33ee29ad0a6e1b2d = self.pers["telemetry"].var_33ee29ad0a6e1b2d + xp;
    }

    function_8f8d3922cb0eaa5b(var_7912b7fee009f972, sweapon, 0, #"kill", undefined, undefined, victim);
    val::reset_all("zm_allow_give_super_point");
    ob::function_7684428f2ac101cb();
  }
}

function function_244d8307381c0f44(victim, smeansofdeath, sweapon) {
  if(isDefined(self.var_26eefbe9f275b844) && self.var_26eefbe9f275b844 != 0 && self.var_26eefbe9f275b844 % 20 == 0) {
    function_8f8d3922cb0eaa5b(#"medal_jackrabbit");
  }

  if(!isDefined(self.rapidkill_data)) {
    return;
  }

  if(isDefined(self.rapidkill_data["MOD_MELEE"]) && self.rapidkill_data["MOD_MELEE"].rapidkill_count != 0) {
    if(self.rapidkill_data["MOD_MELEE"].rapidkill_count % 15 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_934604e5ebee53a5");
    } else if(self.rapidkill_data["MOD_MELEE"].rapidkill_count % 10 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_9345ffe5ebee4b26");
    } else if(self.rapidkill_data["MOD_MELEE"].rapidkill_count % 5 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_d586c80f3dbf32a6");
    }
  }

  if(isDefined(self.rapidkill_data["primary"]) && self.rapidkill_data["primary"].rapidkill_count != 0) {
    if(self.rapidkill_data["primary"].rapidkill_count % 20 == 0) {
      function_8f8d3922cb0eaa5b(#"medal_rapidkill_20");
    } else if(self.rapidkill_data["primary"].rapidkill_count % 15 == 0) {
      function_8f8d3922cb0eaa5b(#"medal_rapidkill_15");
    } else if(self.rapidkill_data["primary"].rapidkill_count % 10 == 0) {
      function_8f8d3922cb0eaa5b(#"medal_rapidkill_10");
    }
  }

  if(isDefined(self.rapidkill_data["vehicle_crush_or_kill"]) && self.rapidkill_data["vehicle_crush_or_kill"].rapidkill_count != 0) {
    if(self.rapidkill_data["vehicle_crush_or_kill"].rapidkill_count % 20 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_2ff2bec46b4deb91");
    } else if(self.rapidkill_data["vehicle_crush_or_kill"].rapidkill_count % 15 == 0) {
      function_8f8d3922cb0eaa5b(#"medal_rapidkill_vehicle_15");
    } else if(self.rapidkill_data["vehicle_crush_or_kill"].rapidkill_count % 10 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_2ff644c46b51051a");
    }
  }

  if(isDefined(self.rapidkill_data["single_explosive_kill"]) && self.rapidkill_data["single_explosive_kill"].rapidkill_count != 0) {
    if(self.rapidkill_data["single_explosive_kill"].rapidkill_count % 20 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_54f28fa9ddf9b769");
    } else if(self.rapidkill_data["single_explosive_kill"].rapidkill_count % 15 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_54f592a9ddfbf259");
    } else if(self.rapidkill_data["single_explosive_kill"].rapidkill_count % 10 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_54f595a9ddfbf772");
    }
  }

  if(isDefined(self.rapidkill_data["killstreak_kill"]) && self.rapidkill_data["killstreak_kill"].rapidkill_count != 0) {
    if(self.rapidkill_data["killstreak_kill"].rapidkill_count % 20 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_6ded9a614605c2b0");
    } else if(self.rapidkill_data["killstreak_kill"].rapidkill_count % 15 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_6df7af61460e3ae4");
    } else if(self.rapidkill_data["killstreak_kill"].rapidkill_count % 10 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_6df7ac61460e35cb");
    }
  }

  if(isDefined(self.rapidkill_data["elemental_kill_fire"]) && self.rapidkill_data["elemental_kill_fire"].rapidkill_count != 0) {
    if(self.rapidkill_data["elemental_kill_fire"].rapidkill_count % 10 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_1d16a90346898202");
    }
  }

  if(isDefined(self.rapidkill_data["elemental_kill_cold"]) && self.rapidkill_data["elemental_kill_cold"].rapidkill_count != 0) {
    if(self.rapidkill_data["elemental_kill_cold"].rapidkill_count % 10 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_a12b45eb4f1d0138");
    }
  }

  if(isDefined(self.rapidkill_data["elemental_kill_electrical"]) && self.rapidkill_data["elemental_kill_electrical"].rapidkill_count != 0) {
    if(self.rapidkill_data["elemental_kill_electrical"].rapidkill_count % 10 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_deefad4fef3853c");
    }
  }

  if(isDefined(self.rapidkill_data["elemental_kill_toxic"]) && self.rapidkill_data["elemental_kill_toxic"].rapidkill_count != 0) {
    if(self.rapidkill_data["elemental_kill_toxic"].rapidkill_count % 10 == 0) {
      function_8f8d3922cb0eaa5b(#"hash_2d04f4b7c3b707");
    }
  }
}

function function_fa4b4a64a89d5c01(sparams) {
  if(isPlayer(self) && isDefined(sparams.scoreevent)) {
    scoreevent = sparams.scoreevent;
    function_8f8d3922cb0eaa5b(scoreevent);
  }
}

function function_bd2542bccc765ca(objweapon, eattacker, smeansofdeath) {
  element = "none";
  var_5a2a4c223665c4a5 = objweapon.var_1616e6fbba9a722d;
  var_24ffca185370b163 = level.sharedfuncs[#"zombie"][#"has_ammo_mod"];

  if(isPlayer(eattacker) && level.var_63141d9a04f77f16 && isDefined(var_24ffca185370b163) && eattacker[[var_24ffca185370b163]](objweapon)) {
    var_95914f71978ab591 = level.sharedfuncs[#"zombie"][#"get_ammo_mod_name"];

    if(isDefined(var_95914f71978ab591)) {
      ammomod_name = eattacker[[var_95914f71978ab591]](objweapon);

      if(isDefined(level.ammo_mods[ammomod_name].element)) {
        element = level.ammo_mods[ammomod_name].element;
      }
    }
  } else {
    weaponbundle = undefined;

    if(isDefined(level.weaponmetadata)) {
      weaponbundle = level.weaponmetadata[var_5a2a4c223665c4a5];
    }

    if(isDefined(weaponbundle) && isDefined(weaponbundle.elementdamagetype)) {
      element = weaponbundle.elementdamagetype;
    }
  }

  if(isDefined(smeansofdeath)) {
    if(smeansofdeath == "MOD_FIRE" || smeansofdeath == "MOD_ELEMENTAL_FIRE") {
      element = "fire";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_ELEC") {
      element = "electrical";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_COLD") {
      element = "cold";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_TOXIC") {
      element = "toxic";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_DARK") {
      element = "dark";
    }

    if(smeansofdeath == "MOD_ELEMENTAL_LIGHT") {
      element = "light";
    }
  }

  return element;
}

function function_9f76c0ef4d4d868d(sparams) {
  if(self.var_b6fba264632f0984 == "despawn") {
    return;
  }

  var_bd22ba6c600a23a3 = self.var_bd22ba6c600a23a3;
  elementalweakness = self.elementalweakness;

  if(!isDefined(level.ob_ai_killed_points_throttle)) {
    level.ob_ai_killed_points_throttle = throttle::throttle_initialize("ob_ai_killed_points_throttle", 1, level.framedurationseconds);
  }

  ai_killed_event = spawnStruct();
  throttle::throttle_wait_in_queue(level.ob_ai_killed_points_throttle, ai_killed_event);

  if(isDefined(sparams.eattacker) && isPlayer(sparams.eattacker.var_bd22ba6c600a23a3)) {
    player = sparams.eattacker.var_bd22ba6c600a23a3;
    player function_8f8d3922cb0eaa5b(#"brainrot_kill", undefined, 0, #"kill");
  }

  if(isPlayer(var_bd22ba6c600a23a3)) {
    var_bd22ba6c600a23a3 function_8f8d3922cb0eaa5b(#"brainrot_kill", undefined, 0, #"kill");
  }

  if(isPlayer(sparams.eattacker)) {
    if(!isDefined(sparams.eattacker.rapidkill_data)) {
      sparams.eattacker.rapidkill_data = [];
    }

    sparams.eattacker function_87a12dac23c58910("general");

    if(isDefined(sparams.smeansofdeath)) {
      sparams.eattacker function_87a12dac23c58910(sparams.smeansofdeath);
    }

    var_1094dbbac3e0a166 = function_c743e3e3e524fc08(sparams);
    is_killstreak = function_84b164d87263af(sparams.sweapon);

    if(isDefined(sparams.sweapon) && isDefined(sparams.smeansofdeath) && sparams.sweapon.classname != "turret" && sparams.sweapon.inventorytype == "primary" && sparams.smeansofdeath != "MOD_MELEE" && !var_1094dbbac3e0a166) {
      sparams.eattacker function_87a12dac23c58910("primary");
    }

    if(isDefined(sparams.smeansofdeath) && !is_killstreak && !var_1094dbbac3e0a166 && sparams.smeansofdeath == "MOD_EXPLOSIVE" || sparams.smeansofdeath == "MOD_PROJECTILE" || sparams.smeansofdeath == "MOD_PROJECTILE_SPLASH" || sparams.smeansofdeath == "MOD_GRENADE_SPLASH") {
      sparams.eattacker function_87a12dac23c58910("single_explosive_kill", sparams.sweapon);
    }

    if(isDefined(sparams.eattacker.vehicle) && sparams.eattacker.currentweapon.classname == "turret") {
      sparams.eattacker function_87a12dac23c58910("vehicle_crush_or_kill");
    }

    if(sparams.eattacker killstreak::isjuggernaut() || is_killstreak) {
      sparams.eattacker function_87a12dac23c58910("killstreak_kill");
    }

    if(!isDefined(sparams.eattacker.var_26eefbe9f275b844)) {
      sparams.eattacker.var_26eefbe9f275b844 = 0;
    }

    sparams.eattacker.var_26eefbe9f275b844++;
  }

  if(isDefined(sparams.eattacker) && isPlayer(sparams.eattacker.owner)) {
    if(!isDefined(sparams.eattacker.owner.rapidkill_data)) {
      sparams.eattacker.owner.rapidkill_data = [];
    }

    if(sparams.eattacker.streakname == "sentry_turret") {
      sparams.eattacker.owner function_87a12dac23c58910("killstreak_kill");
    }

    if(sparams.eattacker.classname == "script_vehicle") {
      sparams.eattacker.owner function_87a12dac23c58910("vehicle_crush_or_kill");
    }
  }

  if(isDefined(sparams.sweapon) && isDefined(sparams.smeansofdeath) && isPlayer(sparams.eattacker)) {
    var_5e5a2456deacd236 = function_bd2542bccc765ca(sparams.sweapon, sparams.eattacker, sparams.smeansofdeath);
    var_12f86adcdc0f31a4 = "none";

    if(var_5e5a2456deacd236 == "fire" || sparams.smeansofdeath == "MOD_ELEMENTAL_FIRE") {
      if(!isDefined(sparams.einflictor) || sparams.einflictor.weapon_name != "hellhound_molotov") {
        sparams.eattacker function_87a12dac23c58910("elemental_kill_fire");
        var_12f86adcdc0f31a4 = #"fire_damage_weakness_kill";
      }
    } else if(var_5e5a2456deacd236 == "cold" || sparams.smeansofdeath == "MOD_ELEMENTAL_COLD") {
      sparams.eattacker function_87a12dac23c58910("elemental_kill_cold");
      var_12f86adcdc0f31a4 = #"cold_damage_weakness_kill";
    } else if(var_5e5a2456deacd236 == "electrical" || sparams.smeansofdeath == "MOD_ELEMENTAL_ELEC") {
      sparams.eattacker function_87a12dac23c58910("elemental_kill_electrical");
      var_12f86adcdc0f31a4 = #"electric_damage_weakness_kill";
    } else if(var_5e5a2456deacd236 == "toxic" || sparams.smeansofdeath == "MOD_ELEMENTAL_TOXIC") {
      sparams.eattacker function_87a12dac23c58910("elemental_kill_toxic");
      var_12f86adcdc0f31a4 = #"toxic_damage_weakness_kill";
    }

    if(isarray(elementalweakness) && elementalweakness[var_5e5a2456deacd236] && var_12f86adcdc0f31a4 != "none") {
      sparams.eattacker function_8f8d3922cb0eaa5b(var_12f86adcdc0f31a4, undefined, 0, #"kill");
    }
  }

  if(isPlayer(sparams.eattacker) && isDefined(sparams.einflictor) && sparams.einflictor.weapon_name == "hellhound_molotov") {
    einflictor = sparams.einflictor;

    if(isDefined(einflictor.var_d7594a5edcf54e30)) {
      einflictor[[einflictor.var_d7594a5edcf54e30]]();
    }
  }

  if(isDefined(sparams.eattacker) && sparams.eattacker.var_43d79e31059e0e5b) {
    if(isPlayer(sparams.eattacker.var_476adfa55ff0b2bb)) {
      sparams.eattacker.var_476adfa55ff0b2bb function_8f8d3922cb0eaa5b(#"pet_dog_kill", undefined, 0, #"kill");
    }
  }
}

function function_e636c39be3e6160a(var_21a2c50f743c2799) {
  self notify(var_21a2c50f743c2799 + "recent_zombie_rapid_kill");
  self endon(var_21a2c50f743c2799 + "recent_zombie_rapid_kill");
  level endon(#"game_ended");
  wait 2;

  if(isDefined(self.rapidkill_data[var_21a2c50f743c2799]) && isPlayer(self)) {
    self.rapidkill_data[var_21a2c50f743c2799].rapidkill_count = 0;
  }
}

function function_87a12dac23c58910(var_21a2c50f743c2799, sweapon) {
  if(!isDefined(self.rapidkill_data[var_21a2c50f743c2799])) {
    self.rapidkill_data[var_21a2c50f743c2799] = spawnStruct();
  }

  if(!isDefined(self.rapidkill_data[var_21a2c50f743c2799].rapidkill_count)) {
    self.rapidkill_data[var_21a2c50f743c2799].rapidkill_count = 0;
  }

  if(isDefined(sweapon)) {
    if(!isDefined(self.rapidkill_data[var_21a2c50f743c2799].weapon)) {
      self.rapidkill_data[var_21a2c50f743c2799].weapon = sweapon;
    } else if(self.rapidkill_data[var_21a2c50f743c2799].weapon != sweapon) {
      self.rapidkill_data[var_21a2c50f743c2799].rapidkill_count = 0;
      return;
    }
  }

  self.rapidkill_data[var_21a2c50f743c2799].rapidkill_count++;
  thread function_e636c39be3e6160a(var_21a2c50f743c2799);
}

function function_84b164d87263af(sweapon) {
  return isDefined(sweapon) && isDefined(sweapon.basename) && issubstr(sweapon.basename, "cluster_spike") || issubstr(sweapon.basename, "toma_proj") || issubstr(sweapon.basename, "artillery_mp");
}

function function_c743e3e3e524fc08(sparams) {
  var_24b1dba23ae30495 = [%"energy_mine", %"tesla_storm", %"frost_blast"];

  if(isDefined(sparams.sweapon)) {
    foreach(var_9ab797085ae4e901 in var_24b1dba23ae30495) {
      if(isDefined(level.weaponmetadata[var_9ab797085ae4e901]) && level.weaponmetadata[var_9ab797085ae4e901].weaponobj == sparams.sweapon) {
        return true;
      }
    }
  }

  return false;
}

function private function_32f6d601e5c468c4(sparams) {
  foreach(player in self.var_57700436ec65d38c) {
    if(player != sparams.attacker) {
      player thread doscoreevent(#"hash_4701720c90b3b4dc");
    }
  }
}