/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4bcf78b337139620.gsc
**********************************************/

#using script_54e6d1e4fb728cb8;

#namespace namespace_185c11f9de294b4c;

function function_3c9f746f062dba86(delta, maxdist, callback) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  crate = undefined;

  while(true) {
    crate = function_4369cfd4ebf3bbd(delta, maxdist);

    if(isDefined(crate)) {
      break;
    }

    waitframe();
  }

  self[[callback]](crate);
}

function function_663ccb5308be0bab(delta, maxdist) {
  return isDefined(function_4369cfd4ebf3bbd(delta, maxdist));
}

function function_85e5174946c90517(params) {
  assert(isDefined(params));
  angle = params.angle;
  maxdistance = params.maxdistance;
  assert(isDefined(angle));
  assert(isDefined(maxdistance));
  return function_663ccb5308be0bab(angle, maxdistance);
}

function function_4369cfd4ebf3bbd(delta, maxdist) {
  assert(delta);
  assert(maxdist);
  var_dec8a38453275dcb = ["br_loot_cache", "br_loot_cache_lege"];

  foreach(var_2c67cce493677bbe in var_dec8a38453275dcb) {
    lootcaches = getlootscriptablearrayinradius(var_2c67cce493677bbe, undefined, self.origin, maxdist);

    foreach(lootcache in lootcaches) {
      if(!isDefined(lootcache.itemsdropped) && ftue_camera::function_9e46e8b4ec3a1434(lootcache, delta)) {
        return lootcache;
      }
    }
  }
}

function function_1d5a83b08f74c9cc(params) {
  assert(isDefined(params));
  maxdist = params.maxdistance;
  assert(isDefined(maxdist));
  lootcache = function_e46704b4fc80a964(maxdist);
  self.var_11133cb0607b498f.var_2bf76723b5fff76 = lootcache;
  return isDefined(lootcache);
}

function function_e46704b4fc80a964(maxdist) {
  var_dec8a38453275dcb = ["br_loot_cache", "br_loot_cache_lege"];
  closestdist = maxdist * maxdist;
  closestcache = undefined;

  foreach(var_2c67cce493677bbe in var_dec8a38453275dcb) {
    lootcaches = getlootscriptablearrayinradius(var_2c67cce493677bbe, undefined, self.origin, maxdist);

    foreach(lootcache in lootcaches) {
      if(!isDefined(lootcache.itemsdropped)) {
        checkdist = distancesquared(lootcache.origin, self.origin);

        if(!isDefined(closestcache) || checkdist < closestdist) {
          currentstate = lootcache getscriptablepartstate("body", 1);

          if(currentstate == #"closed_usable" || currentstate == #"closed_usable_no_collision") {
            closestcache = lootcache;
            closestdist = checkdist;
          }
        }
      }
    }
  }

  return closestcache;
}

function function_3b56b334d053def5(maxdist) {
  assert(maxdist);
  var_dec8a38453275dcb = ["br_loot_cache", "br_loot_cache_lege"];
  var_d0e118fca4e319ac = [];

  foreach(var_2c67cce493677bbe in var_dec8a38453275dcb) {
    lootcaches = [];
    lootcaches = getlootscriptablearrayinradius(var_2c67cce493677bbe, undefined, self.origin, maxdist);
    var_d0e118fca4e319ac = arraycombine(lootcaches, var_d0e118fca4e319ac);
  }

  return var_d0e118fca4e319ac;
}