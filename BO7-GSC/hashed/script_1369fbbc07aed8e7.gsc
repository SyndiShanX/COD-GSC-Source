/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1369fbbc07aed8e7.gsc
**********************************************/

#namespace ai_pickups;

function function_4bee0d4450a7939d(name, seekradius, pickupgoalradius, var_68db451932994a4a, var_b8e662437ae5df0, var_aed555f549dd22d3, canusefunc, usefunc, additionaldata) {
  if(!isDefined(level.var_635e0041bbcebce8)) {
    level.var_635e0041bbcebce8 = [];
  }

  assert(!isDefined(level.var_635e0041bbcebce8[name]));
  newpickupdef = spawnStruct();
  newpickupdef.seekradius = seekradius;
  newpickupdef.pickupgoalradius = pickupgoalradius;
  newpickupdef.var_68db451932994a4a = var_68db451932994a4a;
  newpickupdef.var_b8e662437ae5df0 = var_b8e662437ae5df0;
  newpickupdef.var_aed555f549dd22d3 = var_aed555f549dd22d3;
  newpickupdef.canusefunc = canusefunc;
  newpickupdef.usefunc = usefunc;
  newpickupdef.additionaldata = additionaldata;
  level.var_635e0041bbcebce8[name] = newpickupdef;
}

function function_9a076652fb03a42b(ent) {
  return level.var_635e0041bbcebce8[ent.aipickupname];
}

function function_ef75a31990d4e5c8(pickupname) {
  self.aipickupname = pickupname;
  pickupdef = function_9a076652fb03a42b(self);
  assert(isDefined(pickupdef), "<dev string:x24>");
  addaipickup(self, pickupdef.seekradius);
}

function function_4f30cff20917300e(taskid) {
  pickups = getaipickups();
  pickupssorted = sortbydistance(pickups, self.origin);

  foreach(pickup in pickupssorted) {
    pickupdef = function_9a076652fb03a42b(pickup);

    if([[pickupdef.var_68db451932994a4a]](self, pickup)) {
      self.bt.pickupitem = pickup;
      return anim.success;
    }
  }

  return anim.failure;
}

function SeekPickupItem_SetGoal(taskid) {
  if(!isDefined(self.bt.pickupitem)) {
    return anim.failure;
  }

  pickupdef = function_9a076652fb03a42b(self.bt.pickupitem);
  self setbtgoalpos(3, self.bt.pickupitem.origin);
  self setbtgoalRadius(3, pickupdef.pickupgoalradius);
  var_b8e662437ae5df0 = pickupdef.var_b8e662437ae5df0;
  [[var_b8e662437ae5df0]](self, self.bt.pickupitem);
  return anim.success;
}

function SeekPickupItem_Update(taskid) {
  if(!isDefined(self.bt.pickupitem)) {
    return anim.failure;
  }

  pickupdef = function_9a076652fb03a42b(self.bt.pickupitem);
  var_aed555f549dd22d3 = pickupdef.var_aed555f549dd22d3;

  if([[var_aed555f549dd22d3]](self, self.bt.pickupitem)) {
    return anim.failure;
  }

  if(isDefined(self.var_9ba1d2db6b92df1)) {
    [[self.var_9ba1d2db6b92df1]](self, self.bt.pickupitem);
  }

  canusefunc = pickupdef.canusefunc;

  if([[canusefunc]](self, self.bt.pickupitem)) {
    usefunc = pickupdef.usefunc;
    [[usefunc]](self, self.bt.pickupitem);
    self clearbtgoal(3);
    return anim.success;
  }

  return anim.running;
}