/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\loot\common_item_database.gsc
****************************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_1ade2fa7cae9593d;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace common_item_database;

function private autoexec __init__system__() {
  system::register(#"common_item_database", #"common_item", undefined, &items_database_init);
}

function private items_database_init() {
  if(!common_item::items_isenabled()) {
    return;
  }

  utility::registersharedfunc(#"game", #"hash_35447656b103dd34", &function_db2360bc1c33f6f9);
  utility::registersharedfunc(#"game", #"hash_2d6603ce4710caa8", &function_ca9ca606e66b5911);
  utility::registersharedfunc(#"game", #"getitembundlenamefromref", &function_a4f0a21951180013);
  utility::registersharedfunc(#"game", #"hash_d401e7f98d9f9b30", &function_eb5323bad2b41c84);
  level.commonitem.var_47078f33898179f4 = [];
  level.commonitem.var_1a1b8354fa1e275c = [];
  level.commonitem.var_4d60369c227dcd1e = [];
  level.commonitem.var_10dd9382f338e3e0 = [];
  var_b9af18a63e8b59d3 = getscriptbundlenames(#"itemspawnentry");

  foreach(itembundlename in var_b9af18a63e8b59d3) {
    itembundle = getscriptbundlefieldvalues(itembundlename, [#"lootitemtype", #"hash_b9a3752dc7a3d626", #"scriptable", #"perplayerscriptable", #"ref", #"pingvo", #"hash_3b8e9a2077424ab8"]);
    itemtype = common_item::function_16e8c106491eeaca(itembundle);

    if(isDefined(itembundle)) {
      var_bb4f2f9c57088ad4 = common_item::function_c6f3ef3dcb4c55c0(itemtype, #"hash_3483a973fd1fe5b8");

      if(isDefined(var_bb4f2f9c57088ad4)) {
        [[var_bb4f2f9c57088ad4]](itembundlename);
      } else {
        common_item::function_d211b8a8f539dff2(itembundlename);
      }
    }

    var_47c9eb2097781ff8 = common_item::function_c6f3ef3dcb4c55c0(itemtype, #"database_additem");

    if(var_47c9eb2097781ff8) {
      [[var_47c9eb2097781ff8]](itembundlename);
    }

    callback::callback(#"hash_91012fd98c668c5f", {
      #itembundlename: itembundlename
    });

    if(itembundle.var_74421e5967d993a3) {
      continue;
    }

    var_50a70553dc1ffbce = [itembundle.scriptable, itembundle.perplayerscriptable];

    foreach(var_d9de565385a73372 in var_50a70553dc1ffbce) {
      if(var_d9de565385a73372) {
        if(isDefined(level.commonitem.var_1a1b8354fa1e275c[var_d9de565385a73372])) {
          if(getdvarint(@ "hash_11a180966b9141dd") > 1) {
            print("<dev string:x24>" + getxhashsourcename(level.commonitem.var_1a1b8354fa1e275c[var_d9de565385a73372]) + "<dev string:x5f>" + getxhashsourcename(itembundlename) + "<dev string:x67>" + getxhashsourcename(var_d9de565385a73372) + "<dev string:x73>");
          }
        }

        if(!isDefined(level.commonitem.var_1a1b8354fa1e275c[var_d9de565385a73372])) {
          level.commonitem.var_1a1b8354fa1e275c[var_d9de565385a73372] = itembundlename;
        }
      }
    }

    if(itembundle.ref) {
      if(!level.commonitem.var_4d60369c227dcd1e[itembundle.ref]) {
        var_ea9275e365a250ae = [" "];

        foreach(character in var_ea9275e365a250ae) {
          if(issubstr(itembundle.ref, character)) {
            assertmsg("<dev string:xd1>" + getxhashsourcename(itembundlename) + "<dev string:xe4>" + character + "<dev string:x114>");
          }
        }

        level.commonitem.var_4d60369c227dcd1e[itembundle.ref] = itembundlename;
        lootidtype = common_item::function_c973dc1cb0ad3375(itembundle);

        if(!isDefined(lootidtype)) {
          assertmsg("<dev string:x117>" + getxhashsourcename(itembundlename) + "<dev string:x129>");
          continue;
        }

        lootid = common_item::items_getlootidfromref(itembundle.ref);

        if(isDefined(lootid)) {
          level.commonitem.var_47078f33898179f4[lootid] = itembundlename;
        }

        if(!isDefined(level.commonitem.var_10dd9382f338e3e0[itemtype])) {
          level.commonitem.var_10dd9382f338e3e0[itemtype] = [];
        }

        level.commonitem.var_10dd9382f338e3e0[itemtype][level.commonitem.var_10dd9382f338e3e0[itemtype].size] = itembundlename;
      } else {
        if(getdvarint(@ "hash_11a180966b9141dd") > 1) {
          print("<dev string:x24>" + getxhashsourcename(level.commonitem.var_4d60369c227dcd1e[itembundle.ref]) + "<dev string:x5f>" + getxhashsourcename(itembundlename) + "<dev string:x67>" + itembundle.ref + "<dev string:x148>");
        }
      }

      continue;
    }

    if(common_inventory::inventory_isenabled() && common_item::function_5cf4e552f9e871f1(itembundle)) {
      assertmsg("<dev string:x117>" + getxhashsourcename(itembundlename) + "<dev string:x18b>");
    }
  }

  function_bb8519086922ab67();
  function_c011bfa5eb68f626();
  utility::flag_set("items_database_init");
}

function function_c011bfa5eb68f626() {
  var_d38ff638b3800677 = level.gametypebundle.var_3842463aacfdc5ca;
  var_f4b7731809d459f2 = level.gametypebundle.var_f1c87cb6c2385550;

  foreach(entry in var_f4b7731809d459f2) {
    if(isDefined(entry.map)) {
      mapinfobundle = getmapinfobundle(entry.map);

      if(mapinfobundle.mapname == level.mapname) {
        var_d38ff638b3800677 = entry.zones;
        break;
      }
    }
  }

  if(!isDefined(var_d38ff638b3800677)) {
    return;
  }

  level.commonitem.raritydefs = function_75ab90a1d95beb88();
  level.commonitem.var_1df326001ae22d9f = [];

  for(i = 0; i < level.commonitem.raritydefs.size; i++) {
    raritydef = level.commonitem.raritydefs[i];

    if(raritydef.rarityref) {
      level.commonitem.var_1df326001ae22d9f[raritydef.rarityref] = i;
    }
  }
}

function function_bb8519086922ab67() {
  var_d38ff638b3800677 = level.gametypebundle.var_3842463aacfdc5ca;
  var_f4b7731809d459f2 = level.gametypebundle.var_f1c87cb6c2385550;

  foreach(entry in var_f4b7731809d459f2) {
    if(isDefined(entry.map)) {
      mapinfobundle = getmapinfobundle(entry.map);

      if(mapinfobundle.mapname == level.mapname) {
        var_d38ff638b3800677 = entry.zones;
        break;
      }
    }
  }

  if(!isDefined(var_d38ff638b3800677)) {
    logstring("<dev string:x1f9>");

    return;
  }

  var_c1be14654061530c = getscriptbundlefieldvalues(var_d38ff638b3800677, [#"zonedefs"]);

  if(!isDefined(var_c1be14654061530c.zonedefs)) {
    logstring("<dev string:x238>" + getxhashsourcename(var_d38ff638b3800677));

    return;
  }

  foreach(entry in var_c1be14654061530c.zonedefs) {
    if(entry.zonename == "global") {
      level.commonitem.var_f4a0cd0e44af4832 = entry.zonedef;

      logstring("<dev string:x261>" + entry.zonedef);

      return;
    }
  }

  logstring("<dev string:x284>" + getxhashsourcename(var_d38ff638b3800677));
}

function function_9eeb5b816d2c20c0(scriptablename) {
  if(!common_item::items_isenabled()) {
    return false;
  }

  if(!isDefined(scriptablename)) {
    return false;
  }

  if(isstring(scriptablename)) {
    scriptablename = getxhashasset(scriptablename);
  }

  return isDefined(function_c1ead8fef1e8da23(scriptablename));
}

function function_db2360bc1c33f6f9(lootid) {
  lootidtype = loot::function_52cf8374c44a4ff5(lootid);

  if(isDefined(lootidtype)) {
    funcoverride = common_item::function_c6f3ef3dcb4c55c0(lootidtype, #"bundlenamefromlootid");

    if(isDefined(funcoverride)) {
      return [[funcoverride]](lootid);
    }
  }

  return function_697f4e30c025bf6c(lootid);
}

function function_ca9ca606e66b5911(scriptablename) {
  if(isstring(scriptablename)) {
    scriptablename = getxhashasset(scriptablename);
  }

  if(isDefined(scriptablename)) {
    return function_c1ead8fef1e8da23(scriptablename);
  }
}

function function_a4f0a21951180013(ref) {
  return function_ad2a5237ae8ed35e(ref);
}

function function_eb5323bad2b41c84(itemtype) {
  return function_b79f7feabd9df55d(itemtype);
}