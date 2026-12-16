/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\riotshield.gsc
**************************************/

#using script_5560f3066718e34c;

#namespace riotshield;

function function_1d321a5b69a36090() {
  weaponlist = self getweaponslistprimaries();
  shieldweapon = undefined;
  assert(!riotshield_hastwo(), "<dev string:x24>");

  foreach(weapon in weaponlist) {
    if(weapon_utility::isriotshield(weapon)) {
      shieldweapon = weapon;
      break;
    }
  }

  return shieldweapon;
}

function riotshield_hasweapon() {
  weaponlist = self getweaponslistprimaries();

  foreach(weapon in weaponlist) {
    if(weapontype(weapon) == "riotshield") {
      return true;
    }
  }

  return false;
}

function riotshield_hastwo() {
  count = 0;
  weapons = self getweaponslistprimaries();

  foreach(weapon in weapons) {
    if(weapontype(weapon) == "riotshield") {
      count++;
    }

    if(count == 2) {
      return true;
    }
  }

  return false;
}

function riotshield_attach(onarm, modelshield) {
  tagattach = undefined;

  if(onarm) {
    assert(!isDefined(self.riotshieldmodel), "<dev string:x8a>");
    self.riotshieldmodel = modelshield;
    tagattach = "j_shield_ri";
  } else {
    assert(!isDefined(self.riotshieldmodelstowed), "<dev string:xd4>");
    self.riotshieldmodelstowed = modelshield;
    tagattach = "tag_shield_back";
  }

  self.hasriotshield = riotshield_hasweapon();
}

function riotshield_detach(onarm) {
  modelshield = undefined;
  tagdetach = undefined;

  if(onarm) {
    assert(isDefined(self.riotshieldmodel), "<dev string:x11a>");
    modelshield = self.riotshieldmodel;
    tagdetach = "j_shield_ri";
  } else {
    assert(isDefined(self.riotshieldmodelstowed), "<dev string:x160>");
    modelshield = self.riotshieldmodelstowed;
    tagdetach = "tag_shield_back";
  }

  if(onarm) {
    self.riotshieldmodel = undefined;
  } else {
    self.riotshieldmodelstowed = undefined;
  }

  self.hasriotshield = riotshield_hasweapon();
}

function riotshield_move(fromarm) {
  tagstart = undefined;
  tagend = undefined;
  modelshield = undefined;

  if(fromarm) {
    assert(isDefined(self.riotshieldmodel), "<dev string:x1a6>");
    modelshield = self.riotshieldmodel;
    tagstart = "j_shield_ri";
    tagend = "tag_shield_back";
  } else {
    assert(isDefined(self.riotshieldmodelstowed), "<dev string:x1ea>");
    modelshield = self.riotshieldmodelstowed;
    tagstart = "tag_shield_back";
    tagend = "j_shield_ri";
  }

  if(fromarm) {
    self.riotshieldmodelstowed = modelshield;
    self.riotshieldmodel = undefined;
    return;
  }

  self.riotshieldmodel = modelshield;
  self.riotshieldmodelstowed = undefined;
}

function riotshield_clear() {
  self.hasriotshield = 0;
  self.riotshieldmodelstowed = undefined;
  self.riotshieldmodel = undefined;
}

function riotshield_getmodel() {
  weaponlist = self getweaponslistprimaries();

  foreach(weapon in weaponlist) {
    if(weapon_utility::isriotshield(weapon)) {
      return function_f470dac2408978f1(weapon);
    }
  }

  assertmsg("<dev string:x22e>");
  return "empty_model";
}

function setignoreriotshieldxp() {
  self.ignoreriotshieldxp = 1;
}

function clearignoreriotshieldxp() {
  self.ignoreriotshieldxp = undefined;
}