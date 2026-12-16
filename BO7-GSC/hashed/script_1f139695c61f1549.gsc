/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1f139695c61f1549.gsc
**********************************************/

#namespace namespace_191965e8dea0924e;

function function_b493dffc6327a910(var_6bfba741713ac7c4) {
  if(isDefined(var_6bfba741713ac7c4)) {
    if(isDefined(var_6bfba741713ac7c4.variant_object)) {
      return var_6bfba741713ac7c4.variant_object.activityrewardcaches;
    }

    return var_6bfba741713ac7c4.activityrewardcaches;
  }
}

function function_7c46a45e35ee81c(var_6bfba741713ac7c4) {
  if(!isDefined(var_6bfba741713ac7c4)) {
    return;
  }

  sharingsettings = var_6bfba741713ac7c4.sharingsettings;

  if(!isDefined(sharingsettings)) {
    return;
  }

  if(!isDefined(sharingsettings.var_bf1e12453e0fd495)) {
    return;
  }

  var_bf1e12453e0fd495 = sharingsettings.var_bf1e12453e0fd495.variant_object;
  return var_bf1e12453e0fd495;
}

function function_1fac541a92b053dc(var_6bfba741713ac7c4) {
  parent = function_7c46a45e35ee81c(var_6bfba741713ac7c4);

  if(isDefined(parent)) {
    return parent.activitycategory;
  }
}

function function_8eed7508d9aa91e8(var_6bfba741713ac7c4) {
  parent = function_7c46a45e35ee81c(var_6bfba741713ac7c4);

  if(isDefined(parent)) {
    return parent.sharingtype;
  }
}

#namespace namespace_548228027aad4e18;

function function_9cb4a154d3957d83(var_548228027aad4e18) {
  parent = function_1016d02ec576b8bf(var_548228027aad4e18);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.rewardcacheassetname;
    }

    return parent.rewardcacheassetname;
  }
}

function function_15f3f29887361cad(var_548228027aad4e18) {
  parent = function_1016d02ec576b8bf(var_548228027aad4e18);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.var_4b2c3f9949122eea;
    }

    return parent.var_4b2c3f9949122eea;
  }
}

function function_21cd9567e49d3263(var_548228027aad4e18) {
  parent = function_de0d087d486b0aad(var_548228027aad4e18);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.perplayerloot;
    }

    return parent.perplayerloot;
  }
}

function function_834a856f1f56abad(var_548228027aad4e18) {
  parent = function_cb8127f1a981fbfd(var_548228027aad4e18);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.rewardgrouptype;
    }

    return parent.rewardgrouptype;
  }
}

function function_9355d86d3e5d7b2(var_548228027aad4e18) {
  parent = function_e82d6313fc6d644a(var_548228027aad4e18);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.rewardspawnlocationtype;
    }

    return parent.rewardspawnlocationtype;
  }
}

function function_cd1c6dd1f011d236(var_548228027aad4e18) {
  parent = function_bd138940db55c1ed(var_548228027aad4e18);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.activationname;
    }

    return parent.activationname;
  }
}

function function_d94eefd0faaae460(var_548228027aad4e18) {
  parent = function_bd138940db55c1ed(var_548228027aad4e18);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.activitymoment;
    }

    return parent.activitymoment;
  }
}

function private function_1016d02ec576b8bf(var_548228027aad4e18) {
  return var_548228027aad4e18;
}

function private function_de0d087d486b0aad(var_548228027aad4e18) {
  parent = function_1016d02ec576b8bf(var_548228027aad4e18);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.rewardgroupoptions;
    }

    return parent.rewardgroupoptions;
  }
}

function private function_cb8127f1a981fbfd(var_548228027aad4e18) {
  parent = function_de0d087d486b0aad(var_548228027aad4e18);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.rewardgroupselection;
    }

    return parent.rewardgroupselection;
  }
}

function private function_a33596e61444779b(var_548228027aad4e18) {
  parent = function_1016d02ec576b8bf(var_548228027aad4e18);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.spawnlocationoptions;
    }

    return parent.spawnlocationoptions;
  }
}

function private function_e82d6313fc6d644a(var_548228027aad4e18) {
  parent = function_a33596e61444779b(var_548228027aad4e18);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.rewardspawnlocation;
    }

    return parent.rewardspawnlocation;
  }
}

function private function_d8aaf7a9a511f96(var_548228027aad4e18) {
  parent = function_1016d02ec576b8bf(var_548228027aad4e18);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.spawnoptions;
    }

    return parent.spawnoptions;
  }
}

function private function_bd138940db55c1ed(var_548228027aad4e18) {
  parent = function_d8aaf7a9a511f96(var_548228027aad4e18);

  if(isDefined(parent)) {
    if(isDefined(parent.variant_object)) {
      return parent.variant_object.spawnactivitymoment;
    }

    return parent.spawnactivitymoment;
  }
}