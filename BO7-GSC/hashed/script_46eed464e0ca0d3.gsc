/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_46eed464e0ca0d3.gsc
*********************************************/

#using scripts\common\math;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;

#namespace throwstar;

function autoexec throwstar_init() {
  utility::flag_wait("equipment_initialized");
  level.var_b0769ddce23ca4cd = getdvarfloat(@ "hash_378f4895fd171e8", 12);
  level.var_4cd421496c0ccb4d = getdvarfloat(@ "hash_85766dcc125edac", 20);
  level._effect["thorwstar_impact_stick"] = loadfxasset("vfx_iw9_core_equip_throwstar_impact_stick");
  level._effect["thorwstar_impact_reflect"] = loadfxasset("vfx_iw9_core_equip_throwstar_impact_reflect");
  level._effect["thorwstar_impact_flesh"] = loadfxasset("vfx_iw9_core_equip_throwstar_impact_flesh");
  level._effect["thorwstar_impact_water"] = loadfxasset("vfx_iw9_core_equip_throwstar_impact_water");
  setdvarifuninitialized(@ "hash_e34dbb045ad712e7", 0);
  utility::callsharedfunc(#"throwstar", #"init");
  equipment_mp::registercallback("equip_throwstar", "onGive", &function_425e24f366c2fcbf);
  equipment_mp::registercallback("equip_throwstar", "onTake", &function_9f84d794ed9a2895);
  equipment_mp::registercallback("equip_mutation_throwstar", "onGive", &function_425e24f366c2fcbf);
  equipment_mp::registercallback("equip_mutation_throwstar", "onTake", &function_9f84d794ed9a2895);
}

function function_425e24f366c2fcbf(equipmentref, equipmentslot, variantid, attachments) {
  utility::callsharedfunc(#"throwstar", #"ongive");
}

function function_9f84d794ed9a2895(equipmentref, equipmentslot) {
  utility::callsharedfunc(#"throwstar", #"onTake");
}

function throwstar_used(grenade) {
  grenade endon(#"death");
  grenade.bwasunderwater = player_utility::isswimmingunderwater();
  grenade thread function_13ef5d16758bb598();
  grenade makeunusable();
  var_89bb0d1336abd402 = grenade.angles;
  grenade endon(#"hash_267eb02053fcfe0f");
  grenade waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, hitvelocity, position, hitnormal);

  if(getdvarint(@ "hash_e34dbb045ad712e7")) {
    grenade setscriptablepartstate("showLocation", "active", 0);
    grenade function_c9edb40ba3443439();
    return;
  }

  thread throwstar_impact(stuckto, stuckpart, var_89bb0d1336abd402, surfacetype, hitvelocity, position, hitnormal);
  grenade delete();
}

function function_c9edb40ba3443439() {
  self makeunusable();
  trigger = spawn("trigger_radius", self.origin, 0, 64, 64);
  trigger enablelinkTo();
  trigger linkTo(self);
  self.throwstar_trigger = trigger;

  if(!isDefined(level.var_1efb0519d589b2a7)) {
    level.var_1efb0519d589b2a7 = [];
  }

  temparr = [self];

  foreach(throwstar in level.var_1efb0519d589b2a7) {
    if(temparr.size >= level.var_b0769ddce23ca4cd) {
      if(isDefined(throwstar)) {
        throwstar function_9db1748f3d6466bc();
      }

      continue;
    }

    if(isDefined(throwstar)) {
      temparr[temparr.size] = throwstar;
    }
  }

  level.var_1efb0519d589b2a7 = temparr;
  thread throwstar_watchpickup();
  thread function_57b5f23cdc8c05f1();
}

function private throwstar_watchpickup() {
  self endon(#"death");
  isbackpackinventoryenabled = 0;

  if(utility::issharedfuncdefined(#"inventory", #"isbackpackinventoryenabled")) {
    isbackpackinventoryenabled = [[utility::getsharedfunc(#"inventory", #"isbackpackinventoryenabled")]]();
  }

  while(true) {
    self.throwstar_trigger waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    if(!player player::isreallyalive()) {
      continue;
    }

    if(isDefined(self.owner) && self.owner != player) {
      continue;
    }

    if(!player hasweapon(self.weapon_object) && !isbackpackinventoryenabled) {
      continue;
    }

    if(player function_13908e022ebac73d(self.equipmentref)) {
      thread function_9db1748f3d6466bc();
    }
  }
}

function private function_13908e022ebac73d(equipmentref) {
  if(utility::issharedfuncdefined(#"throwstar", #"trytopickup")) {
    pickupsuccessful = self[[utility::getsharedfunc(#"throwstar", #"trytopickup")]](equipmentref);
    assert(isDefined(pickupsuccessful), "<dev string:x24>");
    return pickupsuccessful;
  }

  return 1;
}

function private function_9db1748f3d6466bc() {
  if(isDefined(self.throwstar_trigger)) {
    self.throwstar_trigger delete();
  }

  self delete();
}

function private function_57b5f23cdc8c05f1() {
  self endon(#"death");
  wait level.var_4cd421496c0ccb4d;
  thread function_9db1748f3d6466bc();
}

function private function_13ef5d16758bb598() {
  self endon(#"explode");
  self endon(#"death");
  self endon(#"missile_stuck");

  if(self.inert) {
    return 0;
  }

  self waittill(#"missile_water_impact", impactdata);
  self.bwasunderwater = 1;
  thread function_bc6cae8891566c13();
}

function private function_bc6cae8891566c13() {
  level endon(#"game_end");
  self endon(#"missile_stuck");
  owner = self.owner;
  newspawnpos = self.origin;
  var_49e5d2d92b07bfb = self.weapon_object;
  var_89bb0d1336abd402 = self.angles;
  inertweapon = "throwstar_mp_inert";
  self waittill(#"missile_change_to_dud", dudpos);
  owner notify(#"hash_267eb02053fcfe0f");

  if(getdvarint(@ "hash_e34dbb045ad712e7")) {
    if(isDefined(dudpos)) {
      newspawnpos = dudpos;
      replacementstar = owner launchgrenade(inertweapon, newspawnpos, (0, 0, 0), undefined, undefined);
      replacementstar.inert = 1;
      replacementstar.var_49e5d2d92b07bfb = var_49e5d2d92b07bfb;
      replacementstar.angles = var_89bb0d1336abd402;
    }

    return;
  }

  if(isDefined(dudpos)) {
    newspawnpos = dudpos;
    function_f2c847f9c158dd0d(newspawnpos, var_89bb0d1336abd402);
  }
}

function function_958668cc77ccb4af(einflictor, victim, idamage, partname) {
  if(damage_utility::function_5d1c04cbc4da6bc4(partname)) {
    idamage = 250;

    if(isDefined(victim)) {
      victim.var_49082f50a1e5e854 = 1;
    }
  } else if(isDefined(victim)) {
    victim.var_49082f50a1e5e854 = undefined;
  }

  if(einflictor.bwasunderwater) {
    idamage = function_617e5c47c9930a56(victim);
  }

  if(isDefined(victim) && victim.inlaststand) {
    if(!isDefined(victim.perks["specialty_close_quarter"])) {
      idamage = victim.health;
    } else {
      idamage = victim.health <= idamage ? victim.health : idamage;
    }
  }

  return idamage;
}

function function_2e8bc5f09830ff4a() {
  return 130;
}

function function_617e5c47c9930a56(victim) {
  outdmg = 45;
  var_a0be4a2063c309d5 = victim.health - 45 <= 0;

  if(var_a0be4a2063c309d5) {
    outdmg = int(max(victim.health - 1, 1));
  }

  return outdmg;
}

function throwstar_impact(stuckto, stuckpart, grenadeangles, surfacetype, hitvelocity, position, hitnormal) {
  if(function_8b152304c1c742fc(stuckto)) {
    function_5f802b98ed6485ba(grenadeangles, position, hitnormal);
    return;
  }

  if(function_a843457905417d2(stuckto, stuckpart, surfacetype)) {
    function_723ff5d66ac43cbc(grenadeangles, hitvelocity, position);
    return;
  }

  if(function_719fd243ffad6435(position)) {
    function_f2c847f9c158dd0d(position, grenadeangles);
    return;
  }

  function_c1accd79ec1fd58f(grenadeangles, hitvelocity, position, hitnormal);
}

function private function_8b152304c1c742fc(stuckto) {
  if(isDefined(stuckto) && (isPlayer(stuckto) || isbot(stuckto) || isagent(stuckto))) {
    return 1;
  }

  return 0;
}

function private function_a843457905417d2(stuckto, stuckpart, surfacetype) {
  if(isDefined(stuckto) || isDefined(stuckpart)) {
    return 0;
  }

  if(!isDefined(surfacetype)) {
    return 0;
  }

  switch (surfacetype) {
    case #"hash_41e04530b0d1a782":
    case #"hash_51929a2eb8e4f743":
    case #"hash_590687995d01030e":
    case #"hash_60c926590a0f6396":
    case #"hash_87a0a54672bcf62d":
    case #"hash_8dede5336d28890d":
    case #"hash_94fae4c6dd8b1184":
    case #"hash_a13dd2b8b51545eb":
    case #"hash_a195e7e44c7eb519":
    case #"hash_c05d848a0e130e97":
    case #"hash_d7db938a07617552":
      return 1;
    default:
      return 0;
  }
}

function private function_719fd243ffad6435(position) {
  if(utility::ispointinwater(position)) {
    return true;
  }

  return false;
}

function private function_5f802b98ed6485ba(grenadeangles, position, hitnormal) {
  playFX(level._effect["thorwstar_impact_flesh"], position, hitnormal, anglestoup(grenadeangles));
}

function private function_723ff5d66ac43cbc(grenadeangles, hitvelocity, position) {
  forward = vectorNormalize(hitvelocity);
  playFX(level._effect["thorwstar_impact_stick"], position, forward, anglestoup(grenadeangles));
}

function private function_f2c847f9c158dd0d(position, grenadeangles) {
  playFX(level._effect["thorwstar_impact_water"], position, anglesToForward(grenadeangles), anglestoup(grenadeangles));
}

function private function_c1accd79ec1fd58f(grenadeangles, hitvelocity, position, hitnormal) {
  reflectvec = math::vector_reflect(hitvelocity, hitnormal);
  playFX(level._effect["thorwstar_impact_reflect"], position, reflectvec, anglestoup(grenadeangles));
}