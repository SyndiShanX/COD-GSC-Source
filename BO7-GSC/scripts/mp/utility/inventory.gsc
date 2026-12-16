/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\inventory.gsc
********************************************/

#using scripts\mp\juggernaut;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak;

#namespace inventory;

function getlastweapon() {
  assert(isDefined(self.lastnormalweaponobj));
  return self.lastnormalweaponobj;
}

function switchtolastweapon() {
  if(!isai(self)) {
    lastweaponobj = getlastweapon();

    if(killstreak::isjuggernaut()) {
      lastweaponobj = juggernaut::jugg_getminigunweapon();
    } else if(!self hasweapon(lastweaponobj)) {
      lastweaponobj = getfirstprimaryweapon();
    }

    if(isDefined(lastweaponobj)) {
      inventory_utility::_switchtoweapon(lastweaponobj);
    }

    return;
  }

  inventory_utility::_switchtoweapon("none");
}

function getfirstprimaryweapon() {
  weaponslist = self getweaponslistprimaries();

  if(isDefined(self.pers["altStates"]) && weaponslist.size > 0) {
    var_bda53394c108f2e = getcompleteweaponname(weaponslist[0]);

    if(self.pers["altStates"][var_bda53394c108f2e]) {
      return weaponslist[0] getaltweapon();
    }
  }

  return weaponslist[0];
}

function registerweaponchangecallback(callbackfunc, isoneshot, var_abb0840fbf1202e0) {
  data = self.weaponchangecallbacks;

  if(!isDefined(data)) {
    data = spawnStruct();
    self.weaponchangecallbacks = data;
    data.nextid = 1;
    data.nextoneshotid = -1;
    data.callbacks = [];
    data.oneshotcallbacks = [];
    data.persistentcallbacks = [];
  }

  id = undefined;

  if(isoneshot) {
    foreach(oneshotcallback in data.oneshotcallbacks) {
      assert(oneshotcallback != callbackfunc, "<dev string:x24>");
    }

    id = data.nextoneshotid;
    data.nextoneshotid--;
    data.oneshotcallbacks[id] = callbackfunc;
  } else {
    foreach(othercallback in data.callbacks) {
      assert(othercallback != callbackfunc, "<dev string:x6f>");
    }

    id = data.nextid;
    data.nextid++;
    data.callbacks[id] = callbackfunc;
  }

  if(var_abb0840fbf1202e0) {
    data.persistentcallbacks[id] = id;
  }

  return id;
}

function unregisterweaponchangecallback(id) {
  data = self.weaponchangecallbacks;
  assert(isDefined(data));

  if(id < 0) {
    data.oneshotcallbacks[id] = undefined;
    return;
  }

  data.callbacks[id] = undefined;
}

function handleweaponchangecallbacksondeath() {
  data = self.weaponchangecallbacks;

  if(!isDefined(data)) {
    return;
  }

  foreach(id, callback in data.callbacks) {
    if(!isDefined(data.persistentcallbacks[id])) {
      data.callbacks[id] = undefined;
    }
  }

  foreach(id, callback in data.oneshotcallbacks) {
    if(!isDefined(data.persistentcallbacks[id])) {
      data.oneshotcallbacks[id] = undefined;
    }
  }
}