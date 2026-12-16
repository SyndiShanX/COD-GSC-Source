/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_159e727e83aed322.gsc
**********************************************/

#namespace bundle_rewardcache;

function function_9b30144f35838d02(bundlestruct_rewardcache) {
  parent = function_e6494ea48f4d2307(bundlestruct_rewardcache);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.objectivemarkerbundle;
    }

    return parent.objectivemarkerbundle;
  }
}

function function_d5b246809c38148a(bundlestruct_rewardcache) {
  parent = function_e6494ea48f4d2307(bundlestruct_rewardcache);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.zoffset;
    }

    return parent.zoffset;
  }
}

function function_e260208d36d45f87(bundlestruct_rewardcache) {
  parent = function_bff54f621dc35e57(bundlestruct_rewardcache);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.var_877b28953f0274d2;
    }

    return parent.var_877b28953f0274d2;
  }
}

function function_23fc4be9b3177424(bundlestruct_rewardcache) {
  parent = function_bff54f621dc35e57(bundlestruct_rewardcache);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.interactionpointscriptable;
    }

    return parent.interactionpointscriptable;
  }
}

function function_37b8aee93c29abec(bundlestruct_rewardcache) {
  parent = function_bff54f621dc35e57(bundlestruct_rewardcache);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.lootcachescriptable;
    }

    return parent.lootcachescriptable;
  }
}

function private function_816ce78a48aea648(bundlestruct_rewardcache) {
  return bundlestruct_rewardcache;
}

function private function_e6494ea48f4d2307(bundlestruct_rewardcache) {
  parent = function_816ce78a48aea648(bundlestruct_rewardcache);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.objectivemarkersettings;
    }

    return parent.objectivemarkersettings;
  }
}

function private function_bff54f621dc35e57(bundlestruct_rewardcache) {
  parent = function_816ce78a48aea648(bundlestruct_rewardcache);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.scriptables;
    }

    return parent.scriptables;
  }
}

#namespace namespace_8e6ef44222999fac;

function function_a5de17fb37fe8a9e(var_bcf1771c5e3ca245) {
  parent = function_33f07f07642c2d0a(var_bcf1771c5e3ca245);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.despawndistance;
    }

    return parent.despawndistance;
  }
}

function function_f831b0d8640be65b(var_bcf1771c5e3ca245) {
  parent = function_33f07f07642c2d0a(var_bcf1771c5e3ca245);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.despawntimerseconds;
    }

    return parent.despawntimerseconds;
  }
}

function function_f276f67dab4c31a3(var_bcf1771c5e3ca245) {
  parent = function_33f07f07642c2d0a(var_bcf1771c5e3ca245);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.despawntriggerdelayseconds;
    }

    return parent.despawntriggerdelayseconds;
  }
}

function function_eaca57655e891af6(var_bcf1771c5e3ca245) {
  parent = function_33f07f07642c2d0a(var_bcf1771c5e3ca245);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.despawnwhenempty;
    }

    return parent.despawnwhenempty;
  }
}

function function_a37a850d9f190f59(var_bcf1771c5e3ca245) {
  parent = function_33f07f07642c2d0a(var_bcf1771c5e3ca245);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.objectivemarkervisibilitydistance;
    }

    return parent.objectivemarkervisibilitydistance;
  }
}

function function_f06d205ee72b25bc(var_bcf1771c5e3ca245) {
  parent = function_33f07f07642c2d0a(var_bcf1771c5e3ca245);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.spawndelayseconds;
    }

    return parent.spawndelayseconds;
  }
}

function private function_4d0a6568b2e9b9c2(var_bcf1771c5e3ca245) {
  return var_bcf1771c5e3ca245;
}

function private function_33f07f07642c2d0a(var_bcf1771c5e3ca245) {
  parent = function_4d0a6568b2e9b9c2(var_bcf1771c5e3ca245);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.behaviorsettings;
    }

    return parent.behaviorsettings;
  }
}