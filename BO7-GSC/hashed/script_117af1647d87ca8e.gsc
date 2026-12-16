/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_117af1647d87ca8e.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\common\utility;

#namespace namespace_5f49e8ddde5637af;

function function_1434ac34b0a88b24(player, amount) {
  bundlenames = utility::callsharedfunc(#"game", #"hash_d401e7f98d9f9b30", "currency");

  if(!bundlenames) {
    assertmsg("<dev string:x24>");
    return;
  }

  var_80b5c5fa338fec7e = getscriptbundle(bundlenames[0]);
  item = utility::callsharedfunc(#"item", #"hash_5a146360fa1d97ab", var_80b5c5fa338fec7e, amount);
  player utility::callsharedfunc(#"game", #"hash_6a1940cb87219089", item, 0, undefined, bundlenames[0], var_80b5c5fa338fec7e);
}

function get_item(itembundle, params) {
  itemtype = utility::callsharedfunc(#"game", #"hash_dca65b23d72fe65f", itembundle);
  currentitem = utility::callsharedfunc(#"item", #"hash_d7e5d2a8b89b1a12", itemtype, params);

  if(currentitem) {
    if(!isDefined(currentitem.count)) {
      currentitem.count = function_1403fd2e6dbaa0fb(itemtype, itembundle.ref);
    }

    currentitem.type = itemtype;
  }

  return currentitem;
}

function function_9c3aba5e5f1b30c4(itembundle, params) {
  item = get_item(itembundle, params);
  return function_322b5c81a9941a9(item);
}

function function_322b5c81a9941a9(item) {
  return item.durability ?? item.count ?? 0;
}

function function_fbd90a5b84876756(var_f0cfde08205d95ae, count) {
  itembundle = utility::callsharedfunc(#"item", #"hash_21d84c663ac62eac", var_f0cfde08205d95ae);
  function_f510913b7f5822a9(itembundle, count);
}

function function_f7143f1888dba389(itembundlename, count) {
  itembundle = getscriptbundle(itembundlename);
  function_f510913b7f5822a9(itembundle, count);
}

function function_f510913b7f5822a9(itembundle, count) {
  item = utility::callsharedfunc(#"item", #"hash_5a146360fa1d97ab", itembundle, count);
  utility::callsharedfunc(#"game", #"hash_ef39da053eac5f0f", item);
}

function function_382210a9dfaa08ce() {
  utility::callsharedfunc(#"item", #"hash_b291851ae2542542");
}

function function_379674618bc153e4() {
  spawnoptions = utility::callsharedfunc(#"game", #"initspawnoptions_spawnfromposition", self.origin, self.angles);
  spawnoptions.isdeathevent = 1;
  utility::callsharedfunc(#"inventory", #"hash_5b6cd96a11db0f50", spawnoptions);
}

function function_92d66ed1629b0979(location, radius) {
  lootarray = getlootscriptablearrayinradius(undefined, undefined, location, radius);

  foreach(loot in lootarray) {
    utility::callsharedfunc(#"game", #"hash_46d169cc2f231f1b", loot);
  }
}

function function_5ac354a32140c47d(var_ee029599f431ebc, var_6f1a4a54084497c1, var_1ec26bf0bc8ee188) {
  var_72560e287bceeb86 = 1;
  var_9762422296b3a89c = getDvar(@ "hash_b4a29fd19945acf9", "");

  if(var_9762422296b3a89c && var_9762422296b3a89c != "") {
    var_da1a8e52789b93ae = undefined;
    lootoverrides = strtok(var_9762422296b3a89c, ",");

    foreach(var_cc1fdd0212b0d368 in lootoverrides) {
      if(!var_da1a8e52789b93ae) {
        var_da1a8e52789b93ae = [];
        var_72560e287bceeb86 = 0;
      }

      bundlename = utility::callsharedfunc(#"game", #"getitembundlenamefromref", var_cc1fdd0212b0d368);
      var_da1a8e52789b93ae[var_da1a8e52789b93ae.size] = bundlename;
    }
  }

  var_4dacd80f693331dd = [];

  foreach(var_72af030d02d0baa0 in var_ee029599f431ebc) {
    var_bae6352f785d7b2c = getscriptbundle(var_72af030d02d0baa0.loottype);
    var_4dacd80f693331dd[var_4dacd80f693331dd.size] = var_bae6352f785d7b2c.typeref;
  }

  bundlenames = [];
  var_634f07bdc32e184f = [];

  foreach(bundlename in var_da1a8e52789b93ae ?? level.commonitem.var_1a1b8354fa1e275c) {
    itembundle = getscriptbundle(bundlename);

    if(var_72560e287bceeb86) {
      var_2f890415f5ea8120 = 0;

      foreach(var_16097595a08c4882 in var_6f1a4a54084497c1) {
        if(var_16097595a08c4882.itemref == itembundle.ref) {
          var_2f890415f5ea8120 = 1;
          break;
        }
      }

      if(var_2f890415f5ea8120) {
        continue;
      }
    }

    itemtype = utility::callsharedfunc(#"game", #"hash_dca65b23d72fe65f", itembundle);

    if(var_72560e287bceeb86) {
      var_d004f1ff483d6641 = 0;

      foreach(var_270f4c8d117b5e90 in var_1ec26bf0bc8ee188) {
        if(var_270f4c8d117b5e90.subtype == itembundle.subtype) {
          var_d004f1ff483d6641 = 1;
          break;
        }
      }

      if(var_d004f1ff483d6641) {
        continue;
      }

      if(!arraycontains(var_4dacd80f693331dd, itemtype)) {
        continue;
      }
    }

    if(function_3f148667e2289988(itembundle.scriptable)) {
      continue;
    }

    itemref = itembundle.ref;
    bundlenamestring = autotests::function_587c2ec1cb79fa6e(bundlename);
    bundlenamestring = strtok(bundlenamestring, ":")[1];
    bundlenames[bundlenames.size] = bundlenamestring;
    var_634f07bdc32e184f[var_634f07bdc32e184f.size] = itemref;
  }

  return {
    #var_634f07bdc32e184f: var_634f07bdc32e184f, #bundlenames: bundlenames
  };
}

function private function_1403fd2e6dbaa0fb(itemtype, itemref) {
  if(itemtype == "perk") {
    return (isDefined(self.perks[itemref]) ? 1 : 0);
  } else if(itemtype == "ammo") {
    return utility::callsharedfunc(#"game", #"hash_51e235f4d43bef2d", self, itemref);
  }

  return 0;
}

function function_923f6b80a7d17409(type, index, var_e58c3fa6d542fad8) {
  var_c80738c7478ba43a = utility::callsharedfunc(#"game", #"hash_d401e7f98d9f9b30", "weapon");
  count = 0;
  projectstring = autotests_utility::function_2da7d4694fda2fdd() + "_";

  foreach(var_c218def7b6eb54ad in var_c80738c7478ba43a) {
    bundle = getscriptbundlefieldvalues(var_c218def7b6eb54ad, [#"ref", #"subtype"]);

    if(!var_e58c3fa6d542fad8 && !issubstr(bundle.ref, projectstring)) {
      continue;
    }

    if(bundle.subtype == type) {
      if(count == index) {
        return getscriptbundle(var_c218def7b6eb54ad);
      }

      count++;
    }
  }
}