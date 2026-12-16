/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_fdd8ac7015d0006.gsc
*********************************************/

#using scripts\mp\spawnlogic;

#namespace spawnutils;

function spawnarray_contains(array, spawnpoint) {
  foreach(item in array) {
    if(item.index == spawnpoint.index) {
      return true;
    }
  }

  return false;
}

function function_268776511d6464f2(array1, ...) {
  foreach(temparray in vararg) {
    foreach(item in temparray) {
      if(spawnarray_contains(array1, item)) {
        continue;
      }

      array1[array1.size] = item;
    }
  }

  return array1;
}

function spawnarray_difference(array1, ...) {
  result = [];

  foreach(item in array1) {
    additem = 1;

    foreach(temparray in vararg) {
      if(spawnarray_contains(temparray, item)) {
        additem = 0;
        break;
      }
    }

    if(additem) {
      result[result.size] = item;
    }
  }

  return result;
}

function function_82a709daf1f7a2d5(spawnpoints, spawnkey, spawnvalue) {
  spawnarrays = [];
  spawnarrays["remainder"] = [];
  spawnarrays[spawnvalue] = [];

  foreach(spawnpoint in spawnpoints) {
    if(function_a7814f6d26155db9(spawnpoint.index, spawnkey, spawnvalue)) {
      spawnarrays[spawnvalue][spawnarrays[spawnvalue].size] = spawnpoint;
      continue;
    }

    spawnarrays["remainder"][spawnarrays["remainder"].size] = spawnpoint;
  }

  return spawnarrays;
}

function function_2e4d707ad64f0c63(spawnkey, spawnvalue, valuekeys, spawnset, setkeys, instanceid) {
  assert(setkeys.size == valuekeys.size);
  spawnpoints = spawnlogic::getspawnpointarray("mp_spawn_point", spawnkey, spawnvalue, instanceid);

  if(!spawnpoints.size) {
    return;
  }

  mainset = {
    #points: [], #name: spawnset, #value: spawnvalue
  };
  spawnsets = [];

  foreach(index, value in valuekeys) {
    setkey = setkeys[index];
    set = {
      #points: [], #name: setkey, #value: value
    };
    spawnsets[setkey] = set;
  }

  foreach(spawnpoint in spawnpoints) {
    setfound = 0;

    foreach(set in spawnsets) {
      if(function_a7814f6d26155db9(spawnpoint.index, spawnkey, set.value)) {
        set.points[set.points.size] = spawnpoint;
        setfound = 1;
      }
    }

    if(setfound == 0) {
      mainset.points[mainset.points.size] = spawnpoint;
    }
  }

  spawnsets[spawnset] = mainset;
  return spawnsets;
}