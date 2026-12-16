/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\heavyarmor.gsc
**************************************/

#using script_2b51dca51198db31;
#using script_353e34c229ca1589;
#using script_734dce84c468439b;

#namespace heavyarmor;

function addheavyarmor(value) {
  if(!isDefined(self.heavyarmor)) {
    self.heavyarmor = spawnStruct();
    self.heavyarmor.player = self;
    self.heavyarmor.hp = value;
    self notify(#"hash_935f1ed61dba0a1a");
    return;
  }

  self.heavyarmor.hp += value;
}

function subtractheavyarmor(value) {
  assert(isDefined(self.heavyarmor) && self.heavyarmor.hp > 0);
  struct = self.heavyarmor;

  if(struct.immunityframe) {
    return;
  }

  if(struct.hp > 0) {
    struct.hp = max(0, struct.hp - value);

    if(struct.hp <= 0) {
      thread heavyarmor_break();
    }
  }
}

function removeheavyarmor() {
  assert(isDefined(self.heavyarmor));
  self notify(#"hash_6b17f1856b0713bc");
  self.heavyarmor = undefined;
}

function heavyarmormodifydamage(victim, attacker, damage, damageadd, smeansofdeath, sweapon, impactpoint, impactdir, shitloc, inflictor, query) {
  if(damage <= 0 && damageadd <= 0) {
    return [0, damage, damageadd];
  }

  if(smeansofdeath == "MOD_SUICIDE") {
    return [0, damage, damageadd];
  }

  if(isDefined(attacker) && (attacker.classname == "trigger_hurt" || attacker.classname == "worldspawn")) {
    return [0, damage, damageadd];
  }

  if(!victim hasheavyarmor()) {
    return [0, damage, damageadd];
  }

  if(weapon::isbombsiteweapon(sweapon)) {
    return [0, damage, damageadd];
  }

  if(victim hasheavyarmorinvulnerability()) {
    return [1, 1, 0];
  }

  var_b108ae86e81917c3 = victim getheavyarmor();
  modifier = heavyarmor_getdamagemodifier(victim, attacker, damage, damageadd, smeansofdeath, sweapon, impactpoint, impactdir, shitloc, inflictor, query);
  modifieddamage = damage * modifier;
  modifieddamageadd = damageadd * modifier;
  modifieddamageblocked = modifieddamage + modifieddamageadd;

  if(!query) {
    victim subtractheavyarmor(modifieddamageblocked);
  }

  if(victim hasheavyarmorinvulnerability()) {
    return [var_b108ae86e81917c3, 1, 0];
  }

  return [damage + damageadd, 1, 0];
}

function getheavyarmor() {
  if(!hasheavyarmor()) {
    return 0;
  }

  return self.heavyarmor.hp;
}

function hasheavyarmor() {
  return self.heavyarmor.hp > 0 || self.heavyarmor.invulnerabilityframe;
}

function hasheavyarmorinvulnerability() {
  return istrue(self.heavyarmor.invulnerabilityframe);
}

function heavyarmor_break() {
  self endon(#"disconnect");
  self endon(#"hash_6b17f1856b0713bc");

  if(!game_utility_mp::isanymlgmatch()) {
    self.heavyarmor.invulnerabilityframe = 1;
  }

  self notify(#"hash_5386fc03ede6952d");
  waittillframeend();
  thread removeheavyarmor();
}

function heavyarmor_getdamagemodifier(victim, attacker, damage, damageadd, smeansofdeath, sweapon, impactpoint, impactdir, shitloc, inflictor, query) {
  modifiers = [];

  if(weapon::issuperweapon(sweapon)) {
    modifiers[modifiers.size] = 1.33;
  }

  if(isexplosivedamagemod(smeansofdeath)) {
    modifiers[modifiers.size] = 1.5;
  }

  if(smeansofdeath == "MOD_MELEE") {
    modifiers[modifiers.size] = 1.5;
  }

  if(damage_utility::isheadshot(shitloc, smeansofdeath, attacker)) {
    modifiers[modifiers.size] = 1.5;
  }

  bestmodifier = 1;

  foreach(modifier in modifiers) {
    if(modifier > bestmodifier) {
      modifier = bestmodifier;
    }
  }

  return bestmodifier;
}